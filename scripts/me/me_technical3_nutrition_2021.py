"""ME Technical Paper III (Subject Specialisation Paper), Nutrition and Dietetics, BCSE 2021 - real paper (PDF sent by the
founder, 30 Nov 2026). Re-laid to the 2025 layout (the latest): 30 MCQs; Part II short answers as one 20-mark set;
Section B two compulsory case questions x 25. It is ADDED to the pattern.
Re-layout: the 2021 paper had 4 short answers x 5 and Case I OR Case II x 50. Part II is kept as one 20-mark set. Both
cases are kept as the two compulsory questions, each re-marked from 50 to 25: Case I questions 5/10/10/5/10/10 ->
3/5/5/2/5/5; Case II 10/8/5/2/10/5/10 -> 5/4/3/1/5/2/5.
Repeats (already in the bank; recorded as 2021 appearances, not loaded again): short answer 1 a) ("Explain what GI is a
measure of" = 2023 Part II question 1 a, "Explain glycemic index"). The rest of short answer 1 is kept and re-marked so
it still carries 5 marks: b) GI ratings and the two fruits 2 -> 3 marks (now a), c) two groups of people 1 -> 2 marks
(now b). Case I Q1 asks the same thing as 2022 Case I Q1 (BMI and cut-off categories) but for a different patient
(obese, not underweight), so it is kept.
Replaced by new MCQs (marked new): 2 (energy of 1 g glucose - 3.75 kcal by combustion, none of the options is exact),
3 (share of energy from carbohydrate "in most of our diets" - depends on the population; no single right option),
7 ("acidic base"/ "alkaline base" - flawed options), 8 (starch, cellulose and glycogen are all condensation products of
glucose - three right options), 11 (fresh milk does contain small amounts of vitamin C and vitamin K - no option is
fully right), 15 ("all proteins contain the same 20 amino acids" is not literally true), 16 (kwashiorkor shows oedema,
muscle wasting, anaemia and mental changes - the EXCEPT option is unclear), 22 ("propene units" should be isoprene;
"soluble in alcohol" - the intended "all of the above" is not reliable), 25 (alpha-amylase is activated by chloride
ions; calcium is a structural cofactor - the intended option is uncertain), 30 (body water is regulated by ADH, which
is not an option).
MCQ tidy-ups: 9 ("Lysome" -> "Lysosome"), 21 ("Chylomicron bond" -> "Chylomicron").
No figures (the fruit GI table in short answer 1 is given as text).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2021, batch 1"
GROUP_TAG = "nutri2021"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "nutrition-dietetics"
ADDS_TO_PAPER = True  # 2025 is the latest Nutrition paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2021 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Nutrition and Dietetics"

MCQ = r"""[
{
"n": 1,
"stem": "Which of the following is called Metabolic regulators?",
"opts": [
"Vitamins and Minerals",
"Vitamins and Water",
"Minerals and Roughage",
"Carbohydrates and Vitamins"
]
},
{
"n": 2,
"stem": "How much energy will you get from one gram of glucose?",
"opts": [
"3.8 kilocalories",
"4.2 kilocalories",
"4.8 kilocalories",
"5.2 kilocalories"
]
},
{
"n": 3,
"stem": "What percent of calories are contributed by carbohydrates in most of our diets?",
"opts": [
"45%",
"48%",
"50%",
"40%"
]
},
{
"n": 4,
"stem": "Oligosaccharides are formed by how many sugar molecules?",
"opts": [
"2 to 5 monosugars",
"3 to 6 monosugars",
"2 to 10 monosugars",
"5 to 10 monosugars"
]
},
{
"n": 5,
"stem": "In which form does our body stores glucose?",
"opts": [
"Cellulose",
"Starch",
"Glycogen and cellulose",
"Glycogen"
]
},
{
"n": 6,
"stem": "If a person has not consumed food for a period of time, then the blood glucose levels starts decreasing. Which organ of body release glucose into the bloodstream to maintain healthy levels?",
"opts": [
"Liver",
"Heart",
"Muscles",
"Heart and Liver"
]
},
{
"n": 7,
"stem": "Starch (C6H10O5)n is broken down to form glucose (C6H12O6) units when hydrolysed by",
"opts": [
"Alkaline base",
"Acidic base",
"Neutral base",
"Salty base"
]
},
{
"n": 8,
"stem": "Condensation of glucose molecules (C6H12O6) results in",
"opts": [
"Starch",
"Cellulose",
"Glycogen",
"Glucagon"
]
},
{
"n": 9,
"stem": "The digestive enzymes of cellular compounds are confined to",
"opts": [
"Ribosome",
"Polysomes",
"Lysosome",
"Peroxisome"
]
},
{
"n": 10,
"stem": "The most active site of protein synthesis is",
"opts": [
"Cell sap",
"Ribosome",
"Nucleus",
"Mitochondrion"
]
},
{
"n": 11,
"stem": "Which of the vitamins is not present in the milk?",
"opts": [
"Vitamin C",
"Vitamin A",
"Vitamin B2",
"Vitamin K"
]
},
{
"n": 12,
"stem": "HDL is synthesized and secreted from",
"opts": [
"Pancreas",
"Liver",
"Kidney",
"Muscle"
]
},
{
"n": 13,
"stem": "Which of the following is a reducing sugar?",
"opts": [
"Sucrose",
"Agar",
"Trehalose",
"Isomaltose"
]
},
{
"n": 14,
"stem": "Which of the following enzymes is not involved in HMP shunt?",
"opts": [
"Glyceraldehyde-3-p dehydrogenase",
"Glucose-6-p-dehydrogenase",
"Transketolase",
"Phosphogluconate dehydrogenase"
]
},
{
"n": 15,
"stem": "All proteins contain the",
"opts": [
"same 20 amino acids.",
"different amino acids.",
"300 amino acids occurring in nature.",
"only few amino acids."
]
},
{
"n": 16,
"stem": "Clinical features of Kwashiorkor include all of the following, EXCEPT",
"opts": [
"Mental retardation",
"Muscle wasting",
"Oedema",
"Anaemia"
]
},
{
"n": 17,
"stem": "In case of severe denaturation of protein, there is",
"opts": [
"reversible denaturation.",
"moderate reversible denaturation.",
"irreversible denaturation.",
"None of the above"
]
},
{
"n": 18,
"stem": "The milk protein in the stomach in an adult is digested by",
"opts": [
"Pepsin",
"HCl",
"Rennin",
"Chymotrypsinogen"
]
},
{
"n": 19,
"stem": "Deterioration of food (rancidity) is due to presence of",
"opts": [
"Cholesterol",
"Vitamin E",
"Peroxidation of lipids",
"Phenolic compounds"
]
},
{
"n": 20,
"stem": "A fatty acid which is not synthesized in human body and has to be supplied in the diet is",
"opts": [
"Palmitic acid",
"Oleic acid",
"Linoleic acid",
"Stearic acid"
]
},
{
"n": 21,
"stem": "In the type II (a) hyper lipoproteinemia, there is an increase in",
"opts": [
"Chylomicron",
"β",
"Pre beta",
"α"
]
},
{
"n": 22,
"stem": "Fat soluble vitamins are",
"opts": [
"soluble in alcohol.",
"one or more propene units.",
"stored in liver.",
"All of the above"
]
},
{
"n": 23,
"stem": "During deficiency of thiamine, the concentration of which of the following compound rises in blood and intracellular fluid?",
"opts": [
"Glycogen",
"Sugar",
"Amino acids",
"Pyruvic acid"
]
},
{
"n": 24,
"stem": "Pyridoxine deficiency leads to",
"opts": [
"Megaloblastic anemia",
"Aplastic anemia",
"Hypochromic microcytic anemia",
"Pernicious anemia"
]
},
{
"n": 25,
"stem": "The pancreatic amylase activity is increased in the presence of",
"opts": [
"Hydrochloric acid",
"Bile salts",
"Thiocyanate ions",
"Calcium ions"
]
},
{
"n": 26,
"stem": "The enzyme used in Polymerase Chain Reaction (PCR) is",
"opts": [
"Taq polymerase",
"Ribonuclease",
"RNA polymerase",
"Endonuclease"
]
},
{
"n": 27,
"stem": "A rise in blood calcium may indicate",
"opts": [
"Paget’s disease",
"Rickets",
"Osteomalacia",
"Hypervitaminosis D"
]
},
{
"n": 28,
"stem": "BMR is increased in all of the following, EXCEPT",
"opts": [
"Hyperthyroidism",
"Anaemia",
"Addison’s disease",
"Pregnancy"
]
},
{
"n": 29,
"stem": "Selenium is a constituent of the enzyme______________________.",
"opts": [
"glutathione peroxidase",
"homogentisate oxidase",
"tyrosine hydroxylase",
"phenylalanin hydroxylase"
]
},
{
"n": 30,
"stem": "Body water is regulated by which of the following hormone?",
"opts": [
"Oxytocin",
"ACTH",
"FSH",
"Epinephrine"
]
}
]"""

KEY = {
    1: ("a", "Vitamins and minerals are the regulatory (protective) nutrients that control metabolic reactions."),
    4: ("c", "Oligosaccharides contain a small number of monosaccharide units, usually given as 2 to 10."),
    5: ("d", "Glucose is stored in the body as glycogen, mainly in the liver and muscles."),
    6: ("a", "During fasting the liver releases glucose by glycogenolysis and gluconeogenesis; muscle lacks glucose-6-phosphatase."),
    9: ("c", "Lysosomes contain the hydrolytic (digestive) enzymes of the cell."),
    10: ("b", "Ribosomes are the site of protein synthesis."),
    12: ("b", "HDL is synthesised and secreted mainly by the liver (and the intestine)."),
    13: ("d", "Isomaltose has a free anomeric carbon and is reducing; sucrose and trehalose are non-reducing; agar is a polysaccharide."),
    14: ("a", "Glyceraldehyde-3-phosphate dehydrogenase belongs to glycolysis, not the HMP shunt."),
    17: ("c", "Severe denaturation unfolds the protein so far that it cannot refold - it is irreversible."),
    18: ("a", "In adults milk protein (casein) is digested in the stomach by pepsin; rennin acts in infants."),
    19: ("c", "Oxidative rancidity is caused by peroxidation of unsaturated lipids."),
    20: ("c", "Linoleic acid (omega-6) is an essential fatty acid; humans cannot make it."),
    21: ("b", "Type IIa hyperlipoproteinaemia is a rise in LDL (beta-lipoprotein)."),
    23: ("d", "Thiamine (TPP) is needed by pyruvate dehydrogenase, so pyruvate (and lactate) accumulate in deficiency."),
    24: ("c", "Pyridoxal phosphate is needed for haem synthesis (ALA synthase): deficiency gives hypochromic microcytic (sideroblastic) anaemia."),
    26: ("a", "PCR uses heat-stable Taq DNA polymerase."),
    27: ("d", "Vitamin D excess raises intestinal calcium absorption and causes hypercalcaemia."),
    28: ("c", "BMR is lowered in Addison's disease (adrenal insufficiency); it rises in hyperthyroidism, anaemia and pregnancy."),
    29: ("a", "Selenium is part of the antioxidant enzyme glutathione peroxidase."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "Using the Atwater factors, how much energy does 1 g of dietary carbohydrate provide?",
            ["4 kcal", "7 kcal", "9 kcal", "2 kcal"], "a",
            "Atwater factors: carbohydrate and protein 4 kcal/g, alcohol 7 kcal/g, fat 9 kcal/g."),
    new_mcq(2, T, "WHO recommends that free sugars should provide less than what share of total energy intake?",
            ["5% as the only limit", "10%", "20%", "30%"], "b",
            "WHO (2015): free sugars below 10% of total energy, with a further reduction to below 5% for added benefit."),
    new_mcq(3, T, "Complete hydrolysis of starch yields",
            ["glucose only", "glucose and fructose", "glucose and galactose", "maltose and sucrose"], "a",
            "Starch (amylose and amylopectin) is a polymer of glucose only, so complete hydrolysis gives glucose."),
    new_mcq(4, T, "The branch points in glycogen and amylopectin are formed by which glycosidic bonds?",
            ["alpha-1,4 bonds", "alpha-1,6 bonds", "beta-1,4 bonds", "beta-1,6 bonds"], "b",
            "Chains are joined by alpha-1,4 bonds; branches are attached by alpha-1,6 bonds."),
    new_mcq(5, T, "Cow's milk is a poor source of which of the following nutrients?",
            ["Calcium", "Riboflavin", "Iron", "Protein"], "c",
            "Milk is rich in calcium, riboflavin and good-quality protein but is a poor source of iron (and vitamin C)."),
    new_mcq(6, T, "Which of the following is an essential (indispensable) amino acid for adults?",
            ["Lysine", "Alanine", "Glycine", "Serine"], "a",
            "Lysine must come from the diet; alanine, glycine and serine can be made in the body."),
    new_mcq(7, T, "Which clinical feature is found in kwashiorkor but NOT in marasmus?",
            ["Severe loss of subcutaneous fat", "Bilateral pitting oedema", "Very low weight-for-age", "Muscle wasting"], "b",
            "Bilateral pitting oedema defines kwashiorkor (oedematous malnutrition); marasmus is severe wasting without oedema."),
    new_mcq(8, T, "Which of the following groups contains ONLY fat-soluble vitamins?",
            ["A, D, E and K", "A, C, D and E", "B1, B2, D and K", "C, E, K and folate"], "a",
            "Vitamins A, D, E and K are fat-soluble; vitamin C and the B vitamins (including folate) are water-soluble."),
    new_mcq(9, T, "Salivary and pancreatic alpha-amylase are activated by which ion?",
            ["Chloride", "Sodium", "Potassium", "Magnesium"], "a",
            "Alpha-amylase is a chloride-activated enzyme (calcium stabilises its structure)."),
    new_mcq(10, T, "Which hormone increases water reabsorption in the collecting ducts of the kidney to regulate body water?",
            ["Antidiuretic hormone (vasopressin)", "Oxytocin", "Follicle-stimulating hormone", "Adrenocorticotropic hormone"], "a",
            "ADH from the posterior pituitary inserts aquaporins in the collecting ducts, conserving water."),
]
GI = """The two fruits in the table below contain carbohydrate and therefore have a Glycaemic Index (GI) rating.
Orange: GI = 42; sugar content = 8 g/100 g
Watermelon: GI = 72; sugar content = 6.4 g/100 g"""
SA = [
    ("S1a", f"Part II, question 1. {GI}\n\na) What are the three GI ratings? How would you categorise the two fruits in the table? (3 marks)", 3,
     [("a) Three GI ratings: low GI 55 or less; medium (moderate) GI 56-69; high GI 70 or more (glucose = 100)", 1.5),
      ("a) Orange (GI 42) is a low-GI fruit; watermelon (GI 72) is a high-GI fruit, even though it has less sugar per 100 g (its glycaemic load per serving is low)", 1.5)],
     "a) GI ratings (glucose = 100): low GI - 55 or less; medium (moderate) GI - 56 to 69; high GI - 70 or more. Orange, with a GI of 42, is a low-GI food: its carbohydrate is digested and absorbed slowly and raises blood glucose gradually. Watermelon, with a GI of 72, is a high-GI food: its sugar raises blood glucose quickly. Note that GI describes the quality of the carbohydrate, not the amount - watermelon has less sugar per 100 g (6.4 g) than orange (8 g), so a normal serving of watermelon has a low glycaemic load."),
    ("S1b", f"Part II, question 1. {GI}\n\nb) List two groups of people for whom a knowledge of GI is useful. Explain why. (2 marks)", 2,
     [("b) Group 1 with reason, e.g. people with diabetes or prediabetes - low-GI foods give smaller blood glucose rises and better control (HbA1c)", 1),
      ("b) Group 2 with reason, e.g. athletes (high-GI for quick recovery, low-GI before endurance events); people managing weight/ obesity, insulin resistance, PCOS or heart disease risk (low-GI foods keep them full longer and improve lipids)", 1)],
     "b) 1. People with diabetes, prediabetes or gestational diabetes: choosing low-GI foods (red rice, whole grains, legumes, most fruits) gives smaller and slower rises in blood glucose after meals, helping glycaemic control and reducing the risk of hypoglycaemia and hyperglycaemia swings. 2. Athletes and sports people: high-GI foods are useful for rapid glycogen refuelling during and after exercise, while low-GI meals before long events give sustained energy. (Other acceptable groups: people trying to lose weight or with obesity, insulin resistance or PCOS - low-GI foods are more satisfying and reduce insulin demand; people at risk of heart disease.)"),
    ("S2", "Part II, question 2. Classify amino acids according to their structure and give one example of each class. (5 marks)", 5,
     [("Aliphatic (non-polar side chain): glycine, alanine, valine, leucine, isoleucine; imino acid: proline", 1),
      ("Hydroxyl-containing: serine, threonine (tyrosine); sulphur-containing: cysteine, methionine", 1),
      ("Acidic (dicarboxylic) and their amides: aspartic acid, glutamic acid; asparagine, glutamine", 1),
      ("Basic: lysine, arginine, histidine", 1),
      ("Aromatic: phenylalanine, tyrosine, tryptophan (heterocyclic: histidine, tryptophan, proline)", 1)],
     """Amino acids are classified by the structure of their side chain (R group):
1. Aliphatic (simple, non-polar) amino acids - glycine, alanine, and the branched-chain valine, leucine and isoleucine. Example: alanine.
2. Hydroxyl (alcohol)-containing amino acids - serine, threonine. Example: serine.
3. Sulphur-containing amino acids - cysteine, methionine. Example: methionine.
4. Acidic (dicarboxylic) amino acids and their amides - aspartic acid, glutamic acid; asparagine, glutamine. Example: glutamic acid.
5. Basic amino acids - lysine, arginine, histidine. Example: lysine.
6. Aromatic amino acids - phenylalanine, tyrosine, tryptophan. Example: phenylalanine.
7. Imino acid (secondary amine, ring structure) - proline. Example: proline.
(Heterocyclic amino acids - tryptophan, histidine, proline - are sometimes listed as a separate class.)"""),
    ("S3", "Part II, question 3. Discuss the functions of PUFA and MUFA. (5 marks)", 5,
     [("Definitions/ sources: MUFA one double bond (oleic acid; olive, mustard, groundnut oil, nuts, avocado); PUFA two or more (linoleic n-6, alpha-linolenic n-3, EPA/ DHA; soybean, sunflower oils, walnuts, flaxseed, fish)", 1),
      ("Lower LDL cholesterol when they replace saturated fat; MUFA keep HDL; n-3 PUFA lower triglycerides - reduce CVD risk", 1.5),
      ("PUFA supply essential fatty acids; part of cell membranes (fluidity); DHA for brain and retina development (pregnancy, infants)", 1),
      ("PUFA are precursors of eicosanoids (prostaglandins, thromboxanes, leukotrienes) - n-3 anti-inflammatory, anti-thrombotic, anti-arrhythmic, lower BP", 1),
      ("Energy (9 kcal/g), carriers of fat-soluble vitamins; MUFA improve insulin sensitivity; note PUFA oxidise easily (need vitamin E; avoid reheating)", 0.5)],
     "MUFA (monounsaturated fatty acids) have one double bond - mainly oleic acid - and are found in olive, mustard, groundnut and rapeseed oils, nuts and avocado. PUFA (polyunsaturated fatty acids) have two or more double bonds - the omega-6 linoleic acid (soybean, sunflower, corn oil) and the omega-3 alpha-linolenic acid (flaxseed, walnuts, soybean) and EPA/DHA (fish). Functions: 1. Heart health - replacing saturated fat with MUFA or PUFA lowers total and LDL cholesterol; MUFA maintain HDL; omega-3 PUFA lower triglycerides, reduce blood clotting and irregular heart rhythms and slightly lower blood pressure, so both reduce cardiovascular risk. 2. Essential fatty acids - linoleic and alpha-linolenic acids cannot be made in the body and must come from PUFA in the diet; deficiency causes scaly dermatitis and poor growth. 3. Structural - PUFA are built into the phospholipids of cell membranes, keeping them fluid; DHA is concentrated in the brain and retina and is vital for foetal and infant development. 4. Regulatory - PUFA are precursors of eicosanoids (prostaglandins, thromboxanes, leukotrienes); omega-3-derived eicosanoids are less inflammatory and less thrombotic. 5. Other - both supply energy (9 kcal/g) and help absorb fat-soluble vitamins; MUFA improve insulin sensitivity. Because PUFA oxidise easily (rancidity), they need antioxidants such as vitamin E and oils should not be reheated repeatedly."),
    ("S4", "Part II, question 4. What are the steps of glycogenesis? (5 marks)", 5,
     [("Definition: synthesis of glycogen from glucose, mainly in liver and muscle (cytosol), after meals; stimulated by insulin", 0.5),
      ("1. Glucose -> glucose-6-phosphate by glucokinase (liver)/ hexokinase (muscle), using ATP", 1),
      ("2. Glucose-6-phosphate -> glucose-1-phosphate by phosphoglucomutase", 0.5),
      ("3. Glucose-1-phosphate + UTP -> UDP-glucose + PPi by UDP-glucose pyrophosphorylase (PPi hydrolysed, making it irreversible)", 1),
      ("4. Primer: glycogenin attaches the first glucose residues to itself (or an existing glycogen chain); glycogen synthase adds glucose from UDP-glucose by alpha-1,4 bonds (rate-limiting, activated by insulin)", 1),
      ("5. Branching enzyme (amylo-alpha(1,4)->(1,6)-transglucosidase) moves a block of 6-8 residues to form alpha-1,6 branches every 8-10 residues", 1)],
     """Glycogenesis is the formation of glycogen from glucose. It takes place in the cytosol, mainly in liver and skeletal muscle, after a meal when blood glucose and insulin are high.
1. Phosphorylation: glucose + ATP -> glucose-6-phosphate, by glucokinase (liver) or hexokinase (muscle).
2. Isomerisation: glucose-6-phosphate -> glucose-1-phosphate, by phosphoglucomutase.
3. Activation: glucose-1-phosphate + UTP -> UDP-glucose + pyrophosphate, by UDP-glucose pyrophosphorylase; pyrophosphate is hydrolysed to 2 Pi, which drives the reaction forward.
4. Initiation and elongation: the protein glycogenin acts as a primer, attaching a few glucose units to itself; glycogen synthase (the rate-limiting, regulated enzyme - activated by insulin through dephosphorylation and inhibited by glucagon and adrenaline) then transfers glucose from UDP-glucose to the non-reducing end of the chain, forming alpha-1,4 glycosidic bonds.
5. Branching: when a chain is about 11 residues long, the branching enzyme (amylo-alpha(1,4)->(1,6)-transglucosidase) transfers a block of 6-8 glucose residues to a neighbouring position, forming an alpha-1,6 bond. Branches every 8-10 residues make glycogen compact, soluble and quick to break down."""),
]
for i, (k, s, mk, kp, mod) in enumerate(SA):
    Q.append(dict(key=k, real=True, type="short_answer", marks=mk, topic=T, group="me-technical-3-nutri2021-part2", pos=i + 1,
                  stem=s, key_points=kp, model=mod))
C1 = """Question 1: Obesity in a retired man
Ap Dawala, 58 years old, from Paro, has a height of 5 ft and weighs 96 kg. Since his retirement he has been leading a sedentary lifestyle. With a backache recently, he decided to visit Paro Hospital, where the doctor referred him to the dietitian. As the dietitian, answer the following questions."""
C2 = """Question 2: Gastric ulcer in an underweight woman
Aum Peday, a 45-year-old woman, visited the hospital, where the nurse recorded her height (158 cm) and weight (45 kg) and referred her to the doctor. After thorough investigation, she was diagnosed with a gastric ulcer. Taking this scenario, answer the following questions."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("nutri2021", 1, T, C1, items=[
    it("1. Calculate his BMI and explain the severity of his condition based on the cut-off categories.", 3,
       [("Height 5 ft = 152.4 cm = 1.524 m; BMI = 96 / 1.524² = 96 / 2.32 = 41.3 kg/m²", 1.5),
        ("WHO: obese class III (BMI 40 or more; 'morbid'/ very severe obesity); also far above the Asian cut-off (27.5); very high risk of diabetes, hypertension, CVD, OA/ back pain, sleep apnoea", 1.5)],
       "Height 5 ft = 60 inches x 2.54 = 152.4 cm = 1.524 m. BMI = weight / height² = 96 / (1.524)² = 96 / 2.32 = 41.3 kg/m². WHO cut-offs: underweight below 18.5; normal 18.5-24.9; overweight (pre-obese) 25-29.9; obese class I 30-34.9; class II 35-39.9; class III 40 or more (for Asians, overweight from 23 and obesity from 27.5). Ap Dawala is in obese class III (severe or 'morbid' obesity). This carries a very high risk of type 2 diabetes, hypertension, dyslipidaemia, heart disease and stroke, sleep apnoea, fatty liver, and osteoarthritis and back pain - his backache is probably made worse by the excess weight on his spine. He needs urgent but realistic weight management."),
    it("2. Explain the ways you would assess such a condition in general.", 5,
       [("Anthropometry: weight, height, BMI; waist circumference (men > 90 cm Asian/ > 102 cm WHO), waist-hip ratio, waist-height ratio; skinfold thickness", 1.5),
        ("Body composition: bioelectrical impedance, DEXA, underwater weighing/ air displacement (research)", 1),
        ("Biochemical: fasting glucose/ HbA1c, lipid profile, liver and kidney function, thyroid function (TSH), uric acid", 1),
        ("Clinical and dietary: BP, comorbidities (back pain, OA, sleep apnoea), medicines, family history, weight history; diet history/ 24-h recall/ food frequency, physical activity, alcohol, readiness to change", 1.5)],
       "Obesity is assessed by: (1) Anthropometry - weight, height and BMI; waist circumference for central (abdominal) obesity (cut-offs for Asian men above 90 cm, WHO men above 102 cm, women above 80/88 cm); waist-hip ratio (men above 0.90-1.0) and waist-to-height ratio (above 0.5); skinfold thickness (triceps, subscapular) with callipers. (2) Body composition - bioelectrical impedance analysis, DEXA, and in research settings underwater weighing or air displacement, to measure body fat percentage (men above 25% = obese). (3) Biochemical - fasting blood glucose or HbA1c, lipid profile, liver function (fatty liver), kidney function, uric acid and thyroid function to exclude hypothyroidism. (4) Clinical - blood pressure, medical and weight history, comorbidities such as back pain, osteoarthritis, sleep apnoea, medicines that cause weight gain, family history, and secondary causes (Cushing's, hypothyroidism). (5) Dietary and lifestyle - diet history, 24-hour recall or food frequency questionnaire (portion sizes, oil, sugar, alcohol, eating out), physical activity and sitting time, sleep, stress, and readiness to change."),
    it("3. Explain the aetiology of such a condition in general.", 5,
       [("Basic cause: positive energy balance - energy intake more than expenditure over a long time", 1),
        ("Diet: energy-dense foods, fat, sugar, refined cereals, large portions, sweet drinks, alcohol, frequent snacking/ eating out", 1),
        ("Low physical activity: sedentary work/ retirement, TV, motor transport; ageing lowers BMR and muscle mass", 1),
        ("Genetic/ familial, endocrine (hypothyroidism, Cushing's, PCOS), drugs (steroids, antipsychotics, insulin), psychological (stress, emotional eating), poor sleep, smoking cessation", 1.5),
        ("Socio-economic/ environmental: urbanisation, affluence, cultural foods (butter tea, oil, rice), obesogenic environment", 0.5)],
       "Obesity results from a long-term positive energy balance - eating more energy than the body uses - stored as fat. Contributing factors: (1) Dietary - energy-dense foods high in fat and sugar, refined cereals (large helpings of white rice), fried snacks, sweet drinks, butter tea and alcohol, big portions and frequent eating out or snacking. (2) Physical inactivity - sedentary occupations, retirement (as for Ap Dawala), motor transport, TV and phones; ageing also reduces muscle mass and BMR, so needs fall while intake often does not. (3) Genetic and familial factors - obesity runs in families through genes (e.g. FTO) and shared habits. (4) Endocrine and medical causes - hypothyroidism, Cushing's syndrome, PCOS, hypothalamic lesions; drugs such as steroids, some antidepressants and antipsychotics, insulin. (5) Psychological - stress, depression, boredom and emotional eating; poor sleep alters appetite hormones (leptin, ghrelin). (6) Socio-economic and environmental - urbanisation, rising income, easy access to cheap processed food, and cultural practices around food and hospitality. Stopping smoking can also cause weight gain."),
    it("4. Write down the principles of nutrition (diet therapy) given the severity of his condition.", 2,
       [("Low-calorie diet: deficit of about 500-1000 kcal/day (about 1200-1500 kcal for him) for a slow loss of 0.5-1 kg/week; aim 5-10% loss in 6 months", 1),
        ("Adequate protein (1-1.2 g/kg ideal weight), high fibre, complex carbohydrates, low fat (< 25-30%, little saturated fat), restrict sugar, alcohol and salt; adequate vitamins, minerals and fluid; small regular meals; with activity and behaviour change", 1)],
       "Diet therapy for severe obesity: a low-calorie, balanced diet giving an energy deficit of about 500-1000 kcal a day (about 1200-1500 kcal for him), for a slow, steady loss of 0.5-1 kg a week, aiming first for a 5-10% weight loss over 6 months. Normal to slightly high protein (about 1-1.2 g/kg of ideal body weight) to preserve muscle; high fibre and complex carbohydrates (vegetables, whole grains, pulses) for fullness; low fat (below 25-30% of energy, little saturated fat - less butter, cheese and fatty meat) and minimal sugar and alcohol; less salt; adequate vitamins, minerals and water; three regular meals with planned snacks; combined with increased physical activity and behaviour change."),
    it("5. What instructions will you give him during counselling?", 5,
       [("Set realistic goals (lose 0.5-1 kg/week, first 5-10%) and explain the health benefits (back pain, BP, diabetes risk)", 1),
        ("Food advice: smaller rice portions, half plate vegetables, less oil/ butter/ cheese, no fried snacks, sweets, sugary drinks, sweetened tea; limit alcohol (ara); more pulses, lean meat, fruit; regular meals, no skipping", 1.5),
        ("Activity: start with walking 10-15 minutes and build to 150-300 minutes/week of moderate activity, back-safe exercises (with physiotherapist), reduce sitting time", 1),
        ("Behaviour: self-monitoring (food diary, weekly weight), eat slowly, avoid eating while watching TV, plan meals, involve family; manage stress, sleep 7-8 h", 1),
        ("Follow-up every 2-4 weeks; screen for and manage comorbidities; avoid crash diets and slimming pills", 0.5)],
       "1. Explain his BMI (41.3, severe obesity) and how losing even 5-10% of his weight (5-10 kg) will ease his back pain and lower his risk of diabetes, high blood pressure and heart disease; agree a realistic goal of 0.5-1 kg a week. 2. Food: eat three regular meals and do not skip meals; reduce the rice portion (use a smaller plate; half the plate vegetables, a quarter rice - preferably red rice - and a quarter protein such as dal, eggs, fish or lean meat); use less oil and butter, and limit cheese-rich curries such as ema datshi; avoid fried snacks, sweets, biscuits, sweetened tea and soft drinks; limit alcohol (ara, beer); choose fruit and vegetables for snacks; drink water. 3. Physical activity: start with gentle walking for 10-15 minutes a day and build up to 30 minutes on most days (150-300 minutes a week), plus back-strengthening and stretching exercises guided by a physiotherapist; reduce sitting time and stay active in daily chores and gardening. 4. Behaviour: keep a food and activity diary, weigh weekly, eat slowly and without TV, plan meals and shopping, involve his family, manage stress, sleep 7-8 hours. 5. Avoid crash diets and slimming pills. 6. Review every 2-4 weeks, and check blood pressure, blood sugar and lipids."),
    it("6. Plan a day's menu for him based on his BMI.", 5,
       [("Energy target about 1200-1500 kcal (deficit of 500-1000 kcal), protein about 60-70 g, fat < 30%; states the calculation/ assumption", 1.5),
        ("Breakfast, mid-morning, lunch, evening snack and dinner with portions using local foods (red rice, dal, vegetables, eggs/ lean meat, low-fat milk, fruit)", 2.5),
        ("High fibre, low oil (about 3-4 tsp/day), no sugar/ fried foods, adequate water; total adds up to the target", 1)],
       """Energy target: his estimated need (sedentary man, about 1900-2000 kcal) minus 500-750 kcal = about 1400 kcal a day; protein about 65 g (about 1.1 g/kg of his ideal weight of about 55-58 kg); fat below 30% of energy (about 3-4 teaspoons of oil a day); high fibre.
Early morning (6.30 am): 1 cup tea with low-fat milk, no sugar - 40 kcal.
Breakfast (8 am): 1 cup cooked buckwheat or oat porridge with low-fat milk (or 2 small roti), 1 boiled egg, ½ cup sauteed vegetables - 300 kcal.
Mid-morning (10.30 am): 1 apple or orange - 70 kcal.
Lunch (1 pm): 1 cup cooked red rice, 1 cup dal, 1 cup mixed vegetable curry with little oil and a little cheese, cucumber/ tomato salad - 420 kcal.
Evening (4.30 pm): 1 cup unsweetened tea + a handful of roasted soybeans or 1 small bowl of curd (low fat) - 120 kcal.
Dinner (7.30 pm): ¾ cup red rice, 60 g chicken or fish curry (or a bowl of beans), 1 cup green leafy vegetables (saag), clear vegetable soup - 400 kcal.
Bedtime (optional): ½ cup warm low-fat milk - 50 kcal.
Total about 1400 kcal, 65 g protein, about 40 g fat. Use 3-4 teaspoons of oil for the whole day, no sugar, fried foods or alcohol, and drink 8-10 glasses of water."""),
])
Q += case("nutri2021", 2, T, C2, items=[
    it("1. Write down the aetiology of gastric ulcer in general.", 5,
       [("Helicobacter pylori infection - the commonest cause (breaks mucosal defence, inflammation)", 1.5),
        ("NSAIDs and aspirin (block prostaglandins that protect the mucosa); steroids with NSAIDs", 1),
        ("Imbalance of aggressive factors (acid, pepsin, bile reflux) and protective factors (mucus, bicarbonate, blood flow, prostaglandins)", 1),
        ("Contributing: smoking, alcohol, stress/ critical illness (stress ulcers), Zollinger-Ellison syndrome, gastric cancer, family history, blood group O, irregular meals", 1.5)],
       "A gastric ulcer forms when the balance between aggressive factors (acid, pepsin, bile reflux) and protective factors (mucus-bicarbonate layer, mucosal blood flow, prostaglandins, cell renewal) is upset. Causes: (1) Helicobacter pylori infection - the most common cause; the bacterium damages the mucosa and causes chronic gastritis. (2) NSAIDs and aspirin - they block prostaglandin synthesis, weakening mucosal defence (risk higher with steroids, anticoagulants and old age). (3) Smoking - impairs healing and blood flow. (4) Alcohol - irritates the mucosa. (5) Physiological stress - severe burns, trauma, sepsis and ICU stay cause stress ulcers. (6) Hypersecretion of acid - Zollinger-Ellison syndrome (gastrinoma). (7) Others - bile reflux, gastric cancer presenting as an ulcer, genetic predisposition (family history, blood group O), and irregular eating habits. Spicy food and psychological stress may worsen symptoms but are not proven causes."),
    it("2. Describe the symptoms and clinical findings.", 4,
       [("Epigastric burning/ gnawing pain, typically soon after meals (food may worsen gastric ulcer pain); periodic, may wake at night", 1.5),
        ("Nausea, vomiting, bloating, belching, early satiety, loss of appetite, fear of eating -> weight loss (her BMI 18)", 1.5),
        ("Signs/ complications: epigastric tenderness; anaemia/ pallor, haematemesis, melaena (bleeding), perforation (sudden severe pain, rigid abdomen), gastric outlet obstruction (vomiting)", 1)],
       "Symptoms: burning or gnawing pain in the epigastrium, often starting soon after meals (in gastric ulcer food tends to bring on the pain, unlike duodenal ulcer, where food relieves it); pain may be periodic and may wake her at night. Nausea, vomiting, bloating, belching, heartburn, early fullness and loss of appetite; patients often avoid food for fear of pain, leading to weight loss - Aum Peday's BMI is 45 / 1.58² = 18.0 kg/m², underweight. Clinical findings: epigastric tenderness; pallor and fatigue from iron-deficiency anaemia due to slow bleeding; with complications - haematemesis or coffee-ground vomitus and black tarry stools (melaena) from bleeding, sudden severe pain with a rigid abdomen (perforation), or repeated vomiting of undigested food (gastric outlet obstruction)."),
    it("3. Explain the ways to diagnose such a disease.", 3,
       [("Upper GI endoscopy (oesophagogastroduodenoscopy) - gold standard; biopsy of gastric ulcer to exclude cancer and test for H. pylori (rapid urease test, histology)", 1.5),
        ("Non-invasive H. pylori tests: urea breath test, stool antigen, serology; barium meal if endoscopy unavailable", 1),
        ("Supporting: history, CBC (anaemia), stool occult blood, serum gastrin if Zollinger-Ellison suspected", 0.5)],
       "1. History and examination (pain pattern, NSAID use, smoking, alcohol, alarm signs such as weight loss, bleeding, vomiting). 2. Upper GI endoscopy - the gold standard: it shows the ulcer directly, and biopsies are taken from a gastric ulcer to exclude cancer and to test for H. pylori (rapid urease test, histology, culture); repeat endoscopy confirms healing. 3. Non-invasive H. pylori tests - urea breath test, stool antigen test, serology (antibodies). 4. Barium meal X-ray where endoscopy is not available. 5. Blood tests - complete blood count for anaemia, iron studies, stool for occult blood, and fasting serum gastrin if Zollinger-Ellison syndrome is suspected."),
    it("4. Given her condition, what would be some of the treatment objectives?", 1,
       [("Relieve pain and promote ulcer healing, eradicate H. pylori/ remove the cause, prevent complications and recurrence, and restore nutritional status (weight gain to BMI 18.5 or more)", 1)],
       "To relieve pain and symptoms, heal the ulcer and remove its cause (eradicate H. pylori, stop NSAIDs, alcohol and smoking), prevent complications (bleeding, perforation) and recurrence, and correct her undernutrition - gain weight to a BMI of at least 18.5 and correct any anaemia."),
    it("5. Explain the dietary management in detail.", 5,
       [("Liberal, individualised, well-balanced diet - no strict bland diet needed; adequate energy (about 35 kcal/kg ≈ 1600-1800 kcal) and protein (1-1.2 g/kg ≈ 50-55 g) for healing and weight gain", 1.5),
        ("Small, frequent meals at regular times (5-6/day), eat slowly, chew well, avoid large meals and eating 2-3 h before bed", 1),
        ("Avoid/ limit what increases acid or irritates: alcohol, smoking, coffee/ strong tea/ cola, very spicy food (chilli), pepper, foods that individually cause pain; milk is not a treatment (only temporary relief, then acid rebound)", 1.5),
        ("Include fibre-rich foods, fruits/ vegetables, iron, vitamin C, zinc, vitamin A for healing; probiotics (curd); adequate fluids; with medicines (PPI, H. pylori therapy)", 1)],
       "1. Liberal, individualised, well-balanced diet - modern management does not need a strict bland or milk-only diet; foods are restricted only if they cause discomfort. 2. Energy and protein: she is underweight (BMI 18.0), so give about 35-40 kcal/kg of her weight (about 1600-1800 kcal) and protein 1-1.2 g/kg (about 50-55 g) to heal the ulcer and gain weight. 3. Meal pattern: small, frequent meals (5-6 a day) at regular times; avoid long gaps and large meals that distend the stomach; eat slowly and chew well; do not eat for 2-3 hours before bed. 4. Avoid or limit: alcohol and smoking; coffee, strong tea and cola (they stimulate acid); very spicy foods such as chilli-rich dishes, black pepper, and very hot or acidic foods if they cause pain; fried and fatty foods if they cause discomfort. Milk gives only short relief and later stimulates acid, so it is not a treatment. 5. Include: high-fibre foods, fruits and vegetables, curd (probiotics), and nutrients for healing - protein, vitamin C, vitamin A, zinc and iron (correct anaemia). 6. Adequate fluids between meals. 7. Diet works alongside medical treatment - proton pump inhibitors and H. pylori eradication therapy, and avoiding NSAIDs."),
    it("6. List the foods that are to be included and excluded in this condition.", 2,
       [("Include: soft cooked rice/ porridge, roti, bread, eggs, fish, chicken, dal, tofu, low-fat milk/ curd, cooked vegetables, non-acidic fruits (banana, papaya), small amounts of oil", 1),
        ("Exclude/ limit: alcohol, coffee, strong tea, cola, chilli and black pepper, very spicy/ fried/ fatty foods, pickles, citrus/ tomato if they cause pain, very hot foods; NSAIDs", 1)],
       "Include: soft cooked rice, rice or wheat porridge, roti and bread; eggs, fish, chicken, dal, beans and tofu; low-fat milk and curd; cooked vegetables (pumpkin, carrot, potato, beans, leafy greens) and soups; non-acidic fruits such as banana, papaya and apple; moderate amounts of oil and butter. Exclude or limit: alcohol (ara, beer), coffee, strong tea, cola and other caffeinated drinks; chilli (e.g. ema datshi), black pepper and very spicy curries; fried and very fatty foods; pickles; citrus fruits and tomato if they cause pain; very hot foods; and painkillers such as NSAIDs without medical advice."),
    it("7. Plan a day's menu for her condition.", 5,
       [("Energy about 1700-1800 kcal (35-40 kcal/kg, for weight gain) and protein about 55-60 g; states the target", 1.5),
        ("5-6 small meals at regular times with portions and local foods, bland-to-moderate seasoning, no chilli/ coffee/ alcohol", 2.5),
        ("Protein/ iron/ vitamin C sources, adequate fluids, last meal 2-3 h before bed", 1)],
       """Target: about 1750 kcal (about 39 kcal/kg, to heal the ulcer and gain weight) and 55-60 g protein, in 6 small meals with mild seasoning (no chilli, coffee or alcohol).
7 am: 1 cup light tea with milk + 2 plain biscuits - 150 kcal.
8.30 am (breakfast): 1 cup rice or wheat porridge made with milk, 1 boiled egg, 1 banana - 350 kcal.
11 am: 1 cup curd (low fat) with 1 slice of bread or 2 small rice cakes - 200 kcal.
1 pm (lunch): 1 cup soft rice, 1 cup dal, 60 g chicken or fish stew (not spicy), 1 cup cooked pumpkin and green leafy vegetables - 500 kcal.
4 pm: 1 cup milk (or soy milk) + 1 papaya slice or apple - 180 kcal.
7 pm (dinner, at least 2-3 hours before bed): 1 cup soft rice or noodles, egg or paneer curry (mild), vegetable soup with carrot and spinach - 370 kcal.
Total about 1750 kcal and about 58 g protein. Eat slowly, drink water between meals, and avoid lying down soon after eating."""),
])
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (6 questions)", "type": "short_answer", "count": 1, "marks_each": 20, "answer_any": None},
    {"title": "Section B: Two compulsory case questions", "type": "passage", "count": 2, "marks_each": 25, "answer_any": None},
]
