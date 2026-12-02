"""ME Technical Paper III (Subject Specialisation Paper), Nutrition and Dietetics, BCSE 2018 (7 October 2018) - real paper
(PDF sent by the founder). Re-laid to the 2025 layout (the latest): 30 MCQs; Part II short answers as one 20-mark set;
Section B two compulsory case questions x 25. It is ADDED to the pattern.
Re-layout: the 2018 paper had 4 short answers x 5 = 20 marks, kept as the one 20-mark Part II set. Short answer 1
(DRV, FTT: 2.5 + 2.5) and short answer 4 (eGFR, stage: marked 5 in total on the paper, given 3 + 2 here) are split into
one item per part, as in the 2021 module. Section B had Case I OR Case II x 50; both cases are kept as the two
compulsory questions, each re-marked from 50 to 25 by halving: Case I 5/10/5/10/10/10 -> 2.5/5/2.5/5/5/5; Case II
5/5/5/10/10/5/10 -> 2.5/2.5/2.5/5/5/2.5/5. Case II Q5 parts a)-f) are written (i)-(vi) inside the case.
Repeats: none found (t3check: no exact clashes, no NEAR matches; checked by hand too). Similar topics kept as
different questions: MCQ 2 (name of the process of adding micronutrients = fortification) beside 2025 MCQ 'best defines
food fortification' (asked the other way round); MCQ 7 (which hormone does these things = CCK) beside 2024 MCQ 'main
function of CCK'; MCQ 9 (vitamin preventing spina bifida) beside 2025 MCQ 'mineral critical in preventing neural tube
defects'; MCQ 30 (most accurate description of marasmus) beside 2019 MCQ 26 (feature NOT seen in marasmus); Case I Q5/Q6
(types of malnutrition, sub-forms of undernutrition) beside 2022 Part II question 5 (double burden of malnutrition);
Case II Q4 (gout diet) beside 2023 Case I Q4/Q6 (PES statement and two changes for gout in a CKD patient).
Replaced by new MCQs (marked new): 12 (constipation EXCEPT - soluble fibre such as psyllium also relieves constipation and
warm drinks are commonly advised, so no option is clearly wrong), 15 (hot food for anorexia / cold for bulimia - not a
recognised standard; no source found), 17 (B12 'naturally available EXCEPT' - fortified cereals are not a natural source
either, two defensible options), 19 (2/3 HBV in a 30 g low-protein diet - not confirmed; current guidance says at least
50% HBV: web check, 'Low-protein diet', https://en.wikipedia.org/wiki/Low-protein_diet and PMC4310428,
https://pmc.ncbi.nlm.nih.gov/articles/PMC4310428), 22 (predominant microorganisms in frozen foods - textbooks differ
between psychrotrophic bacteria and yeasts/moulds), 25 (protein restriction in liver disease is out of date - ESPEN
guideline on clinical nutrition in liver disease 2019:
https://www.espen.org/files/ESPEN-Guidelines/ESPEN_guideline_on_clinical_nutrition_in_liver_disease.pdf).
MCQ tidy-ups: 4 'Ptalquilosides' -> 'Ptaquilosides'; 10 'Both A and B' -> 'Both a and b'; 11 BMI written as
'BMI < 18.5 kg/m²'; 13 '2000 kCal' -> '2000 kcal'.
MCQ keys checked: 6 (US FDA 21 CFR 101.60: 'sugar free' = less than 0.5 g sugars per serving), 18 (WHO/FAO TRS 916, 2003:
protein 10-15% of energy), 27 (WHO/FAO TRS 916: total fat 15-30% of energy), 4 (ptaquiloside is the bracken carcinogen).
MCQ 13 is kept as a calculation (40 g x 4 = 160 kcal = 8% of 2000 kcal); the explanation notes that patients on
haemodialysis actually need more protein (about 1.0-1.2 g/kg).
Flag for the expert: short answer 4 uses Cockcroft-Gault (weight given) with CKD-EPI 2021 and MDRD as checks - all give
stage 4; Case II calculations follow the paper's reminders (IBW at BMI 22, 30 kcal/kg IBW, minus 500 kcal, rounding)
with a 60:15:25 carbohydrate:protein:fat split chosen by Claude; gout food lists follow current advice (high-purine
vegetables are not restricted).
No figures.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2018, batch 1"
GROUP_TAG = "nutri2018"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "nutrition-dietetics"
ADDS_TO_PAPER = True  # 2025 is the latest Nutrition paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2018 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Nutrition and Dietetics"

MCQ = r"""[
{
"n": 1,
"stem": "The primary organ of nutrient and water absorption is",
"opts": [
"Stomach",
"Small intestine",
"Large Intestine",
"Kidneys"
]
},
{
"n": 2,
"stem": "The process of adding micronutrients (essential trace elements and vitamins) to food is called",
"opts": [
"Food Adulteration",
"Food Purification",
"Food Fortification",
"Food Nourishment"
]
},
{
"n": 3,
"stem": "A fatty acid with the first double bond located at the third carbon from the methyl end (e.g., eicosapentaenoic acid) is",
"opts": [
"Omega-6-Fatty Acids",
"Polyunsaturated Fatty Acids",
"Oligosaccharides",
"Omega-3-Fatty Acids"
]
},
{
"n": 4,
"stem": "Consumption of Bracken Fern Pteridium aquilinum is known to be carcinogenic. The carcinogen present is",
"opts": [
"Aflatoxins",
"Ptalquilosides",
"Dichlorodiphenyltrichloroethane (DDT)",
"Acetaldehyde"
]
},
{
"n": 5,
"stem": "The BRAT diet was once a staple of most pediatricians' recommendations for children with an upset stomach. This diet comprises of",
"opts": [
"(Bananas, Rice, Applesauce, Toast)",
"(Bananas, Rice, Apricot, Toast)",
"(Bread, Raisins, Apple, Tea)",
"(Buckwheat, Raisins, Applesauce, Toast)"
]
},
{
"n": 6,
"stem": "If a product is said to be “Sugar Free”, it contains how much sugar?",
"opts": [
"None",
"Less than 0.5g",
"Less than 2 mg",
"Less than 5 mg"
]
},
{
"n": 7,
"stem": "Hormone that is secreted by the proximal small bowel, which stimulates the pancreas to secrete enzymes, stimulates gallbladder contraction, slows gastric emptying, stimulates colonic activity, and may regulate appetite is",
"opts": [
"Gastrin",
"Pepsin",
"Cholecystokinin (CCK)",
"Thyroxine"
]
},
{
"n": 8,
"stem": "Iron supplements are frequently recommended for all of the following EXCEPT:",
"opts": [
"Women who are pregnant",
"Infants and toddlers",
"Teenage girls",
"Post-menopausal women"
]
},
{
"n": 9,
"stem": "Which vitamin is needed to prevent a birth defect called Spina Bifida?",
"opts": [
"Vitamin A",
"Vitamin E",
"Folate",
"Vitamin D"
]
},
{
"n": 10,
"stem": "Which of the following is/are symptom(s) of toxicity from excessive intake of iron supplements?",
"opts": [
"Constipation",
"Nausea",
"Anemia",
"Both A and B"
]
},
{
"n": 11,
"stem": "Aum Zekom, 68y/female is admitted in Oncology Ward, diagnosed with Laryngeal Cancer. Her anthropometric assessment concludes that she is severely malnourished (<18.5 kg BMI). She cannot eat orally but has a functional GUT. Which is the best nutrition support for Aum Zekom?",
"opts": [
"Naso-gastric Enteral Feeding",
"Parenteral Feeding",
"Jejunal Enteral Feeding",
"All of the above"
]
},
{
"n": 12,
"stem": "During Constipation, one needs to comply to the following instructions EXCEPT:",
"opts": [
"Drink Hot Beverages",
"Increase Insoluble fiber consumption",
"Increase soluble fiber consumption",
"Incorporate physical activity as permitted by physician"
]
},
{
"n": 13,
"stem": "For a patient with Chronic Kidney Disease (CKD on HD), a diet prescription of 2000 kCal was made with 40g Protein allotment. What percentage of the total energy makes up the protein distribution?",
"opts": [
"10%",
"8%",
"16%",
"20%"
]
},
{
"n": 14,
"stem": "Condition resulting from alteration, removal or bypass of pyloric sphincter is",
"opts": [
"Metabolic syndrome",
"Dumping Syndrome",
"Gastric Outlet Obstruction",
"Gastrectomy"
]
},
{
"n": 15,
"stem": "Eating disorders are serious and often fatal that cause severe disturbances to person`s eating habits. Common eating disorders include anorexia nervosa and bulimia nervosa. Give ____food to anorexia, and _____food to bulimia.",
"opts": [
"Hot, Cold",
"Cold, Hot",
"Cold, Luke Warm",
"Hot, Luke Warm"
]
},
{
"n": 16,
"stem": "The presence of gallstones in the common bile duct that obstructs the flow of bile from the gall bladder to the intestine is known as",
"opts": [
"Cholecystitis",
"Cholecystolithiasis",
"Choledocholithiasis",
"Cholangitis"
]
},
{
"n": 17,
"stem": "Cobalamin deficiency causes neurological (decreased ability to think, depression) and hematology (anemia) conditions. It is naturally available in the following EXCEPT:",
"opts": [
"Meat",
"Fruits",
"Milk",
"Fortified breakfast cereals"
]
},
{
"n": 18,
"stem": "In a normal diet, the total Protein intake should be",
"opts": [
"10-15 % of total calories",
"20-30% of total calories",
"30-45% of total calories",
"15-25% of total calories"
]
},
{
"n": 19,
"stem": "For a Low Protein Diet, which provides about 30 grams of protein per day, _____is high biological value (HBV) and _____ low biological value (LBV)",
"opts": [
"¼, ½",
"2/3 , 1/3",
"1/3, 2/3",
"½, ¼"
]
},
{
"n": 20,
"stem": "All of the following are needed for strong bones EXCEPT:",
"opts": [
"Thiamine",
"Calcium",
"Magnesium",
"Vitamin D"
]
},
{
"n": 21,
"stem": "Yeast cells prefer aerobic conditions to multiply in number?",
"opts": [
"True",
"False",
"All of the above",
"None of the above"
]
},
{
"n": 22,
"stem": "The predominant microorganism in frozen foods are:",
"opts": [
"Bacteria",
"Micro-cocus",
"Yeast and moulds",
"None of the above"
]
},
{
"n": 23,
"stem": "The Primary Milk carbohydrate is",
"opts": [
"Sucrose",
"Leucine",
"Arginine",
"Lactose"
]
},
{
"n": 24,
"stem": "What happens to the excess carbohydrates when the body meets its need for energy?",
"opts": [
"Remain as carbohydrate",
"Converted to Protein",
"Converted to Fat",
"None of the above"
]
},
{
"n": 25,
"stem": "Who would be on Protein Restricted Diet?",
"opts": [
"Liver Disease",
"Impaired Renal function",
"Both (a) & (b)",
"None of the above"
]
},
{
"n": 26,
"stem": "Which vitamins can be destroyed by heat?",
"opts": [
"Vitamin D",
"Vitamin C & Vitamin B",
"Vitamin B",
"Vitamin K"
]
},
{
"n": 27,
"stem": "What percentage of calories should come from fat?",
"opts": [
"10-20%",
"15-30%",
"20-30%",
"40-50%"
]
},
{
"n": 28,
"stem": "All of the following are true about dietary fiber EXCEPT:",
"opts": [
"Not digestible",
"Digestible",
"Remains undigested in the GI tract and provides bulk to diet",
"Cellulose"
]
},
{
"n": 29,
"stem": "What state are polyunsaturated fats in at room temperature?",
"opts": [
"Liquid",
"Solid",
"Semi-solid",
"Viscous"
]
},
{
"n": 30,
"stem": "Which description of marasmus is the most accurate?",
"opts": [
"Starvation from food deprivation, with a decrease in somatic and visceral proteins stores, but subcutaneous fat stores are preserved.",
"Severe malnutrition, with loss of subcutaneous fat and depletion of muscle mass, followed by a breakdown in lean body mass.",
"A form of malnutrition mainly seen in the United States, due to limited access to food.",
"Protein deprivation, with adequate calories from carbohydrates and depletion of visceral protein stores, but preservation of somatic stores."
]
}
]"""

FIX = {
    4: {"opts": ["Aflatoxins", "Ptaquilosides", "Dichlorodiphenyltrichloroethane (DDT)", "Acetaldehyde"]},
    10: {"opts": ["Constipation", "Nausea", "Anemia", "Both a and b"]},
    11: {"stem": "Aum Zekom, 68y/female is admitted in Oncology Ward, diagnosed with Laryngeal Cancer. Her anthropometric assessment concludes that she is severely malnourished (BMI < 18.5 kg/m²). She cannot eat orally but has a functional GUT. Which is the best nutrition support for Aum Zekom?"},
    13: {"stem": "For a patient with Chronic Kidney Disease (CKD on HD), a diet prescription of 2000 kcal was made with 40g Protein allotment. What percentage of the total energy makes up the protein distribution?"},
}
KEY = {
    1: ("b", "The small intestine (with its villi) absorbs most nutrients and most of the water."),
    2: ("c", "Adding vitamins and minerals to food is food fortification."),
    3: ("d", "A first double bond at carbon 3 from the methyl (omega) end defines omega-3 fatty acids such as EPA; 'polyunsaturated' is the broader class, not this definition."),
    4: ("b", "Ptaquiloside, a norsesquiterpene glycoside in bracken fern, is the carcinogen."),
    5: ("a", "BRAT = Bananas, Rice, Applesauce, Toast (no longer routinely recommended)."),
    6: ("b", "'Sugar free' means less than 0.5 g of sugars per serving (US FDA labelling rule)."),
    7: ("c", "Cholecystokinin from the duodenum/jejunum stimulates pancreatic enzymes and gallbladder contraction and slows gastric emptying."),
    8: ("d", "Post-menopausal women no longer lose menstrual iron, so routine iron supplements are not recommended."),
    9: ("c", "Folate (folic acid) before conception and in early pregnancy prevents neural tube defects such as spina bifida."),
    10: ("d", "Iron supplements commonly cause gastrointestinal effects such as constipation and nausea; anaemia is what iron treats."),
    11: ("a", "With a working gut, enteral feeding is preferred; she cannot eat by mouth, so nasogastric (gastric) tube feeding is the first choice over parenteral or jejunal feeding."),
    13: ("b", "40 g x 4 kcal = 160 kcal; 160/2000 = 8%. (In practice haemodialysis patients need more protein, about 1.0-1.2 g/kg/day.)"),
    14: ("b", "Altering, removing or bypassing the pylorus lets food enter the small bowel rapidly: dumping syndrome."),
    16: ("c", "Choledocholithiasis = stones in the common bile duct."),
    18: ("a", "WHO/FAO: protein about 10-15% of total energy in a normal diet."),
    20: ("a", "Thiamine is not a bone nutrient; calcium, magnesium and vitamin D are."),
    21: ("a", "Yeasts multiply (bud) best with oxygen; without oxygen they ferment and grow slowly."),
    23: ("d", "Lactose is the main carbohydrate of milk."),
    24: ("c", "Once glycogen stores are full, excess carbohydrate is converted to fat (lipogenesis) and stored."),
    26: ("b", "Vitamin C and several B vitamins (thiamine, folate) are destroyed by heat."),
    27: ("b", "WHO/FAO: total fat 15-30% of energy."),
    28: ("b", "Dietary fibre is not digested by human enzymes, so 'digestible' is false."),
    29: ("a", "Polyunsaturated fats (vegetable oils) are liquid at room temperature."),
    30: ("b", "Marasmus: severe energy deficiency with loss of subcutaneous fat and muscle wasting; no oedema."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Which dietary advice is MOST appropriate for a person with simple constipation?",
            ["Increase dietary fibre gradually together with plenty of fluids", "Follow a low-residue diet", "Restrict fluids to 1 litre a day", "Avoid fruits and vegetables"], "a",
            "More fibre (whole grains, pulses, fruits, vegetables) with enough fluid and activity softens and bulks the stool."),
    new_mcq(2, T, "Bulimia nervosa is BEST described as",
            ["Recurrent binge eating followed by compensatory behaviours such as self-induced vomiting or laxative misuse",
             "Persistent refusal to maintain a minimally normal body weight with amenorrhoea", "Eating non-food substances such as soil or chalk",
             "Avoidance of foods because of their colour or texture without concern about body shape"], "a",
            "Bulimia: binge eating with compensatory purging; weight is often near normal (refusal to keep a normal weight is anorexia nervosa)."),
    new_mcq(3, T, "Vitamin B12 (cobalamin) occurs naturally in which group of foods?",
            ["Foods of animal origin such as meat, eggs and milk", "Green leafy vegetables", "Fresh fruits", "Whole-grain cereals"], "a",
            "B12 is made by microorganisms and found naturally only in animal foods; strict vegetarians need fortified foods or supplements."),
    new_mcq(4, T, "In a low-protein diet for chronic kidney disease, a large share of the protein is given as high biological value (HBV) protein because HBV protein",
            ["Supplies all essential amino acids, so needs are met with less total protein and less nitrogen waste", "Is lower in energy than plant protein",
             "Contains no phosphorus or potassium", "Is absorbed more slowly than plant protein"], "a",
            "HBV protein (egg, milk, meat, fish) provides essential amino acids efficiently, so the restricted protein still maintains body protein while urea production stays low."),
    new_mcq(5, T, "Which food-borne pathogen is of special concern in refrigerated ready-to-eat foods because it can multiply at refrigeration temperatures?",
            ["Listeria monocytogenes", "Clostridium perfringens", "Staphylococcus aureus", "Bacillus cereus"], "a",
            "Listeria is psychrotrophic and grows slowly even at about 4 °C; the others need warmer temperatures to multiply."),
    new_mcq(6, T, "Which patient generally needs a protein-restricted diet (about 0.6-0.8 g protein/kg/day)?",
            ["An adult with stage 4 chronic kidney disease not on dialysis", "An adult on maintenance haemodialysis", "An adult with liver cirrhosis", "An adult with 40% burns"], "a",
            "Protein is limited in non-dialysis advanced CKD; dialysis, cirrhosis (ESPEN 2019) and burns all need normal or high protein."),
]
SA = [
    ("S1a", "Part II, question 1. Give the full name and definition of the following:\n\na) DRV (2.5 marks)", 2.5,
     [("a) Full name: Dietary Reference Values", 1),
      ("a) Definition: a set of reference values for energy and nutrient intakes of healthy population groups (e.g. EAR/ average requirement, RNI/ population reference intake, LRNI, safe intake), used to plan and assess diets", 1.5)],
     "a) DRV = Dietary Reference Values. They are a set of estimates of the energy and nutrient intakes needed by healthy groups of people, by age, sex and physiological state (e.g. pregnancy). In the UK (COMA 1991) and EU (EFSA) system they include the Estimated Average Requirement (meets the needs of half the group), the Reference Nutrient Intake/ Population Reference Intake (mean + 2 SD, enough for about 97.5% of people), the Lower Reference Nutrient Intake (enough only for 2.5%) and safe intakes. They are used to plan diets and food supplies, assess the adequacy of intakes and set nutrition labelling values."),
    ("S1b", "Part II, question 1. Give the full name and definition of the following:\n\nb) FTT (2.5 marks)", 2.5,
     [("b) Full name: Failure to Thrive (faltering growth)", 1),
      ("b) Definition: inadequate weight gain/ growth in an infant or young child for age and sex - e.g. weight below the 3rd-5th centile or crossing down two major centile lines; due to inadequate intake, absorption or increased needs (organic/ non-organic causes)", 1.5)],
     "b) FTT = Failure to Thrive (now often called faltering growth). It describes an infant or young child whose weight gain (and later height) is significantly less than expected for age and sex - for example weight below the 3rd-5th centile on a growth chart, weight-for-length below the 5th centile, or weight dropping across two or more major centile lines. It results from inadequate energy intake (feeding problems, poverty, neglect), poor absorption (e.g. coeliac disease, cystic fibrosis) or increased needs (chronic infection, heart disease)."),
    ("S2", "Part II, question 2. What is Nutrition Support? List the types of nutrition support with proper description for each. (5 marks)", 5,
     [("Definition: providing nutrients (food, supplements, tube or intravenous feeds) to patients who cannot meet their needs by usual diet, to prevent or treat malnutrition", 1),
      ("Oral nutrition support: modified/ fortified diet, extra snacks, oral nutritional supplements (sip feeds), texture modification", 1.5),
      ("Enteral tube feeding: into the gut via nasogastric, nasoduodenal/ nasojejunal tube, or gastrostomy (PEG)/ jejunostomy; for functioning gut but inadequate oral intake", 1.5),
      ("Parenteral nutrition: intravenous nutrients (dextrose, amino acids, lipid, electrolytes, vitamins, trace elements) via peripheral (PPN) or central vein (TPN) when the gut cannot be used", 1)],
     """Nutrition support is the provision of nutrients by special means - fortified food, oral supplements, tube feeding or intravenous feeding - to people who cannot meet their nutritional needs from their usual diet, in order to prevent or correct malnutrition and support recovery.
Types:
1. Oral nutrition support - the first step when the patient can eat: food fortification (adding milk powder, oil, eggs to porridge or dal), extra snacks, small frequent meals, texture-modified diets, and oral nutritional supplements (sip feeds).
2. Enteral (tube) nutrition - when the gut works but oral intake is inadequate or unsafe (unconsciousness, dysphagia after stroke, head and neck cancer): feeds are given through a nasogastric or nasoduodenal/nasojejunal tube for short-term use, or a gastrostomy (PEG) or jejunostomy for long-term use, as bolus, intermittent or continuous feeds of standard, blenderised or special formulas.
3. Parenteral nutrition - when the gut cannot be used or cannot absorb enough (obstruction, ileus, short bowel, severe malabsorption): sterile solutions of dextrose, amino acids, lipid emulsion, electrolytes, vitamins and trace elements given into a peripheral vein (PPN, short-term, lower concentration) or a central vein (TPN, complete nutrition)."""),
    ("S3", "Part II, question 3. What are the complications associated with enteral feeding? (5 marks)", 5,
     [("Mechanical: tube blockage, displacement/ misplacement (into lungs), nasal/ oesophageal erosion, sinusitis, tube site leakage/ infection", 1.5),
      ("Gastrointestinal: diarrhoea, nausea, vomiting, abdominal distension, cramps, high gastric residuals, constipation", 1.5),
      ("Metabolic: refeeding syndrome (low phosphate, potassium, magnesium), hyperglycaemia, dehydration/ fluid overload, electrolyte imbalance, drug-nutrient interactions", 1.5),
      ("Infective/ pulmonary: aspiration pneumonia, contaminated feeds (prevent by head elevation 30-45°, hygiene)", 0.5)],
     """1. Mechanical: blocked tube (thick feeds, crushed medicines, poor flushing); tube displacement or misplacement into the airway; nasal, pharyngeal or oesophageal irritation and erosion; sinusitis; leakage, irritation or infection at a gastrostomy site.
2. Gastrointestinal: diarrhoea (fast infusion, hyperosmolar feed, contamination, antibiotics), nausea and vomiting, abdominal distension and cramps, high gastric residual volumes, constipation (low fibre, poor fluid).
3. Metabolic: refeeding syndrome in starved patients (falls in phosphate, potassium and magnesium), hyperglycaemia, dehydration or fluid overload, electrolyte imbalances, and drug-nutrient interactions (e.g. phenytoin, warfarin).
4. Infective and pulmonary: aspiration of feed causing aspiration pneumonia, and infection from contaminated feeds or equipment.
Prevention: check tube position before feeding, keep the head raised 30-45°, start slowly and build up, flush the tube regularly, prepare feeds hygienically, and monitor fluids, glucose and electrolytes."""),
    ("S4a", "Part II, question 4. Cheychey, a 34-year-old male, has been admitted in the medical ward with Chronic Kidney Disease. His renal function test reveals serum creatinine 4.0 mg/dL. He weighs about 50 kg and stands at 163 cm height. Calculate the following:\n\na) eGFR (3 marks)", 3,
     [("a) Correct formula stated, e.g. Cockcroft-Gault: (140 - age) x weight (kg) / (72 x serum creatinine mg/dL) (x 0.85 for women)", 1),
      ("a) Working: (140 - 34) x 50 / (72 x 4.0) = 5300 / 288", 1),
      ("a) Answer: about 18 mL/min (CKD-EPI 2021 about 19, MDRD about 17 mL/min/1.73 m² also accepted)", 1)],
     "a) Using the Cockcroft-Gault equation (body weight is given): eGFR (creatinine clearance) = (140 - age) x weight in kg / (72 x serum creatinine in mg/dL) = (140 - 34) x 50 / (72 x 4.0) = 5300 / 288 ≈ 18.4 mL/min (about 21 mL/min/1.73 m² when corrected for his body surface area of about 1.5 m²). Check with other equations: CKD-EPI 2021 gives about 19 mL/min/1.73 m² and MDRD about 17 mL/min/1.73 m² - all in the same range."),
    ("S4b", "Part II, question 4. Cheychey, a 34-year-old male, has been admitted in the medical ward with Chronic Kidney Disease. His renal function test reveals serum creatinine 4.0 mg/dL. He weighs about 50 kg and stands at 163 cm height. Calculate the following:\n\nb) Stage (2 marks)", 2,
     [("b) Stage 4 CKD (GFR 15-29 mL/min/1.73 m²)", 1),
      ("b) Meaning: severely decreased kidney function; prepare for renal replacement therapy; low-protein diet (0.6-0.8 g/kg), control sodium, potassium, phosphate", 1)],
     "b) An eGFR of about 18 mL/min falls in the 15-29 range, so Cheychey has CKD stage 4 (severely decreased kidney function) under the KDIGO classification (stage 1 ≥ 90, stage 2 60-89, stage 3a 45-59, stage 3b 30-44, stage 4 15-29, stage 5 < 15). At this stage he needs preparation for dialysis or transplant and a renal diet: protein about 0.6-0.8 g/kg with mostly high biological value protein, adequate energy, and control of sodium, potassium, phosphate and fluid as his results require."),
]
for i, (k, s, mk, kp, mod) in enumerate(SA):
    Q.append(dict(key=k, real=True, type="short_answer", marks=mk, topic=T, group="me-technical-3-nutri2018-part2", pos=i + 1,
                  stem=s, key_points=kp, model=mod))
C1 = """Question 1: Infant and young child feeding
According to the World Health Organization (WHO), adequate nutrition during infancy is essential for lifelong health and wellbeing. Infants should be exclusively breastfed to achieve optimal growth, development and health. Thereafter, to meet their evolving nutritional requirements, infants should receive nutritionally adequate and safe complementary foods, while continuing to breastfeed. Virtually all mothers can breastfeed, provided they have accurate information, and the support of their family, the health care system and society at large."""
C2 = """Question 2: Gallstones, gout and obesity
Mrs Dorji Choden, a 40-year-old office receptionist, is admitted in the surgical ward following a cholecystectomy procedure. Upon being assessed by the ER physician, she showed symptoms of epigastric pain in the right upper quadrant of her abdomen and hence was referred to a surgeon. She was diagnosed with cholelithiasis. Her usual food intake comprises high-fat food and she lacks physical activity. Her medical history states that she often gets headaches. According to her post-operation reports, her wounds show normal healing. However, she has been complaining about swelling and pain in the joints of her foot, particularly her big toe. After assessing her laboratory results, the cause of swelling is detected to be due to high uric acid (formation of urate crystals). She is bound for discharge. As her dietitian, investigate and plan her nutrition management accordingly.
Laboratory report: lipid profile - total cholesterol 350 mg/dL, triglyceride 300 mg/dL, LDL 180 mg/dL, HDL 30 mg/dL. BP 144/95 mmHg. Renal function test - urea 18 mg/dL, creatinine 1.0 mg/dL, sodium 148 mEq/L, chloride 112 mEq/L, uric acid 9 mg/dL.
Reminders: height 155 cm; weight 85 kg; physical activity = 30 (kcal/kg); BMI used for the ideal body weight (IBW) standard = 22. Round off protein, carbohydrate and fat to the nearest 5 g, calories to the nearest 50 kcal, and weight to the nearest whole kg."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("nutri2018", 1, T, C1, items=[
    it("1. What is this yellowish, sticky breast milk produced at the end of pregnancy recommended by WHO? Why is it important?", 2.5,
       [("Colostrum (first milk), given by early initiation of breastfeeding within 1 hour of birth", 1),
        ("Importance: rich in antibodies (secretory IgA), white cells and anti-infective factors - 'first immunisation'; high protein, vitamin A, zinc; laxative - passes meconium, reduces jaundice; growth factors mature the gut; small volume suits the newborn", 1.5)],
       "It is colostrum, the first milk, which WHO recommends giving by starting breastfeeding within one hour of birth (no prelacteal feeds). It is important because it is rich in antibodies (especially secretory IgA), white blood cells and other anti-infective factors, so it acts as the baby's first immunisation against infections such as diarrhoea and pneumonia; it is high in protein, vitamin A and zinc; its mild laxative effect helps pass meconium and reduces neonatal jaundice; its growth factors help the gut mature and prevent allergy; and its small volume matches the newborn's small stomach."),
    it("2. What is the importance of optimal infant and young child feeding?", 5,
       [("Optimal IYCF practices (WHO): early initiation within 1 hour, exclusive breastfeeding for 6 months, adequate safe complementary foods from 6 months, continued breastfeeding to 2 years or beyond, responsive feeding", 1.5),
        ("Child survival: prevents infections (diarrhoea, pneumonia) and reduces infant and under-five deaths", 1.5),
        ("Growth and development: prevents stunting, wasting, underweight and micronutrient deficiencies; supports brain and cognitive development, school performance", 1),
        ("Long term and society: lower risk of overweight/ obesity and NCDs later; benefits for mothers; economic productivity and national development; breaks intergenerational malnutrition", 1)],
       """Optimal infant and young child feeding (IYCF) means early initiation of breastfeeding within one hour of birth, exclusive breastfeeding for the first six months, then nutritionally adequate and safe complementary foods from six months, with continued breastfeeding up to two years or beyond, given responsively.
Importance: (1) Survival - it protects against diarrhoea, pneumonia and other infections and is one of the most effective ways to reduce infant and under-five deaths. (2) Growth - the first 1000 days are the window when stunting, wasting, underweight and micronutrient deficiencies (iron, vitamin A, iodine, zinc) are prevented; damage after this is largely irreversible. (3) Development - good nutrition supports brain growth, cognitive and motor development, school performance and later earning capacity. (4) Long-term health - breastfed and well-fed children have lower risk of overweight, obesity, type 2 diabetes and other NCDs later in life. (5) Mothers and families - breastfeeding protects the mother's health, spaces births and saves money. (6) Society - healthier, more productive people, lower health costs and breaking the intergenerational cycle of malnutrition (as targeted in Bhutan's maternal and child health programmes)."""),
    it("3. What are the benefits of breastfeeding for mothers?", 2.5,
       [("Health benefits: oxytocin contracts the uterus - less postpartum bleeding, faster involution; lactational amenorrhoea - birth spacing; lower risk of breast and ovarian cancer, type 2 diabetes, CVD", 1.5),
        ("Other: helps return to pre-pregnancy weight; bonding and emotional wellbeing; convenient, free, always at the right temperature; saves family money", 1)],
       "Breastfeeding releases oxytocin, which contracts the uterus, reducing postpartum bleeding and helping it return to normal size; exclusive breastfeeding delays the return of ovulation (lactational amenorrhoea), which helps space births; it lowers the mother's long-term risk of breast and ovarian cancer, type 2 diabetes and heart disease; it uses about 500 kcal a day and helps her lose pregnancy weight; it strengthens mother-baby bonding and may reduce postnatal depression; and it is free, always available at the right temperature and needs no preparation, saving the family money and time."),
    it("4. When breast milk is no longer enough to meet the nutritional needs of the infant, complementary foods should be added to the diet of the child. What factors should be considered in the preparation of complementary feeding? What are the risks of poor complementary food?", 5,
       [("Factors: timely (from 6 months, not before); adequate - energy, protein and micronutrients (iron, zinc, vitamin A), dietary diversity (at least 5 of 8 food groups, animal-source foods), thick consistency, correct amount and frequency for age (2-3 meals at 6-8 months, 3-4 at 9-23 months plus snacks)", 1.5),
        ("Safe and hygienic preparation and storage (clean hands, utensils, boiled water, fresh food, no bottles); responsive feeding; continue breastfeeding; local, affordable foods; no added salt/ sugar", 1.5),
        ("Risks of poor complementary food: too early - diarrhoea, less breast milk; too late/ poor quality - growth faltering, stunting, wasting, underweight, micronutrient deficiencies (iron-deficiency anaemia, vitamin A), poor brain development; contaminated - diarrhoea and infections; malnutrition-infection cycle, death", 2)],
       """Factors in preparing complementary foods:
- Timely: start at six months - not earlier (risk of infection, displacing breast milk) and not later (growth faltering).
- Adequate: enough energy, protein and micronutrients - iron, zinc, vitamin A, calcium; a diverse diet with at least five of the eight food groups, including animal-source foods (egg, meat, fish, milk), pulses, and vitamin-A-rich fruits and vegetables; thick consistency (porridge that stays on the spoon), adding a little oil or butter for energy.
- Frequency and amount by age: about 2-3 meals a day at 6-8 months, 3-4 meals at 9-23 months, plus 1-2 snacks, increasing the amount and texture (mashed, then finely chopped, then family foods).
- Safe: wash hands and utensils, use clean water, prepare fresh food, store safely, avoid feeding bottles.
- Responsive feeding, patience and encouragement; continue breastfeeding on demand; use local affordable foods (e.g. rice or maize porridge with egg, dal and mashed vegetables); avoid added salt, sugar, sweets and junk foods.
Risks of poor complementary feeding: introduced too early - more diarrhoea and infections, less breast milk; too late, too little or poor quality - growth faltering, stunting, wasting, underweight and micronutrient deficiencies such as iron-deficiency anaemia and vitamin A deficiency, delayed brain and motor development; unhygienic food - diarrhoea and infections, starting the malnutrition-infection cycle that increases the risk of death."""),
    it("5. Define malnutrition. Explain the three types of malnutrition.", 5,
       [("Definition (WHO): deficiencies, excesses or imbalances in a person's intake of energy and/ or nutrients", 2),
        ("Undernutrition: wasting, stunting, underweight", 1),
        ("Micronutrient-related malnutrition: deficiencies (iodine, vitamin A, iron) or excess of vitamins and minerals", 1),
        ("Overweight, obesity and diet-related noncommunicable diseases (heart disease, stroke, diabetes, some cancers)", 1)],
       """Malnutrition (WHO) refers to deficiencies, excesses or imbalances in a person's intake of energy and/or nutrients.
The three broad groups are:
1. Undernutrition - wasting (low weight-for-height), stunting (low height-for-age) and underweight (low weight-for-age), caused by inadequate food intake and/or repeated infections.
2. Micronutrient-related malnutrition - deficiency of important vitamins and minerals (e.g. iodine, vitamin A, iron, zinc, folate) or, less often, excess of them.
3. Overweight, obesity and diet-related noncommunicable diseases - excess body fat from energy intake above expenditure, and the related heart disease, stroke, type 2 diabetes and some cancers.
Several forms can exist together in one country, household or person (the double burden of malnutrition)."""),
    it("6. There are four broad sub-forms of undernutrition. List and explain each form of undernutrition.", 5,
       [("Wasting: low weight-for-height (< -2 SD); recent, severe weight loss from acute food shortage or illness (e.g. diarrhoea); high risk of death; SAM < -3 SD/ MUAC < 115 mm/ oedema", 1.25),
        ("Stunting: low height-for-age (< -2 SD); chronic or recurrent undernutrition from poor maternal nutrition, poor IYCF and infections; holds back physical and cognitive potential", 1.25),
        ("Underweight: low weight-for-age (< -2 SD); may be stunted, wasted or both", 1.25),
        ("Micronutrient deficiencies: lack of vitamins and minerals (iodine, vitamin A, iron, zinc) - goitre/ cretinism, night blindness, anaemia, poor immunity", 1.25)],
       """1. Wasting - low weight-for-height (below -2 SD of the WHO standard; severe below -3 SD, MUAC below 115 mm or bilateral oedema). It shows recent and severe weight loss because of acute food shortage and/or illness such as diarrhoea; a severely wasted child has a high risk of death but can recover with treatment.
2. Stunting - low height-for-age (below -2 SD). It results from chronic or recurrent undernutrition, usually linked to poor maternal health and nutrition, poor infant feeding and frequent infections in the first 1000 days; it keeps children from reaching their physical and cognitive potential.
3. Underweight - low weight-for-age (below -2 SD). An underweight child may be stunted, wasted or both, so it is a composite indicator.
4. Micronutrient deficiencies (hidden hunger) - inadequate intake of vitamins and minerals needed for growth and development: iodine (goitre, cretinism, poor brain development), vitamin A (night blindness, xerophthalmia, poor immunity) and iron (anaemia, poor cognition and work capacity), also zinc and folate."""),
])
Q += case("nutri2018", 2, T, C2, items=[
    it("1. Which organ is removed in the operation? What is the function of the organ?", 2.5,
       [("Gallbladder (cholecystectomy)", 1),
        ("Function: stores and concentrates bile made by the liver; contracts (CCK stimulated by fat in the duodenum) to release bile into the duodenum to emulsify fats and help absorb fat and fat-soluble vitamins", 1.5)],
       "The gallbladder is removed (cholecystectomy). It stores bile made by the liver and concentrates it 5-10 times by absorbing water. When fatty food enters the duodenum, cholecystokinin makes the gallbladder contract and release bile through the common bile duct; bile salts emulsify fat for digestion by lipase and help absorb fat and fat-soluble vitamins (A, D, E, K). Bile also excretes cholesterol and bilirubin. After removal, bile drips continuously from the liver into the intestine."),
    it("2. What is cholelithiasis? List some of the causes of cholelithiasis.", 2.5,
       [("Definition: formation/ presence of stones (cholesterol, pigment or mixed) in the gallbladder", 1),
        ("Causes/ risk factors: bile supersaturated with cholesterol; female sex, age > 40, obesity, multiparity/ pregnancy, oestrogen/ contraceptive pills ('fat, female, forty, fertile'); high-fat, low-fibre diet; rapid weight loss/ fasting; gallbladder stasis; diabetes, dyslipidaemia; haemolysis (pigment stones), cirrhosis; family history", 1.5)],
       "Cholelithiasis is the formation or presence of stones (calculi) in the gallbladder - mostly cholesterol stones, also pigment (bilirubin) or mixed stones. Causes and risk factors: bile supersaturated with cholesterol with poor gallbladder emptying (stasis); female sex, age over 40, obesity, pregnancy and multiple pregnancies, oestrogen or contraceptive pills (the classic 'fat, female, forty, fertile'); a diet high in fat and refined carbohydrate and low in fibre; rapid weight loss or prolonged fasting; diabetes and high triglycerides; haemolytic disorders and cirrhosis (pigment stones); and family history."),
    it("3. What are the underlying complications?", 2.5,
       [("Obesity (BMI 35.4, class II) with sedentary lifestyle and high-fat diet", 0.5),
        ("Dyslipidaemia: high total cholesterol 350, TG 300, LDL 180 mg/dL, low HDL 30 mg/dL - atherosclerosis/ CVD risk", 0.75),
        ("Hypertension (144/95 mmHg) - possibly the cause of her headaches", 0.5),
        ("Hyperuricaemia (9 mg/dL) with gout; mild hypernatraemia (148) and hyperchloraemia (112) - dehydration/ high salt; together metabolic syndrome risk; kidney function normal", 0.75)],
       "Mrs Dorji Choden has: (1) obesity - BMI 35.4 kg/m² (obese class II), with a sedentary lifestyle and a high-fat diet; (2) mixed dyslipidaemia - total cholesterol 350 mg/dL (desirable < 200), triglycerides 300 mg/dL (< 150), LDL 180 mg/dL (< 100-130) and low HDL 30 mg/dL (women > 50), increasing the risk of atherosclerosis, heart attack and stroke; (3) hypertension - 144/95 mmHg (stage 1 by JNC 7 or WHO; stage 2 by ACC/AHA 2017), which may explain her frequent headaches; (4) hyperuricaemia (9 mg/dL; normal for women about 2.4-6.0) with gout; (5) mildly raised sodium (148 mEq/L) and chloride (112 mEq/L), suggesting low fluid intake/ dehydration (and a high-salt diet should be reviewed). Together these features (central obesity, high triglycerides, low HDL, high BP) suggest metabolic syndrome and a high cardiovascular risk. Urea and creatinine are normal."),
    it("4. What is the disease condition for swelling and pain in the joints (accumulation of urate crystals)? What type of diet is recommended for this particular condition? List the foods allowed and not allowed.", 5,
       [("Gout (gouty arthritis; podagra when the big toe is affected) due to hyperuricaemia and monosodium urate crystals", 1),
        ("Diet: low-purine diet with gradual weight loss, plenty of fluids (2-3 L/day), no alcohol, limit fructose/ sugary drinks; not crash dieting", 1),
        ("Foods allowed: low-fat milk and curd, eggs, cereals (rice, wheat, bread), most vegetables and fruits (cherries, citrus/ vitamin C), plant oils in moderation, water, moderate pulses and vegetables even if higher purine", 1.5),
        ("Foods not allowed/ limited: organ meats (liver, kidney, brain), red meat and meat extracts/ gravies, some seafood (sardines, anchovies, shellfish, mackerel), yeast extracts, alcohol especially beer and spirits (ara), sugary drinks and high-fructose foods; limit fatty fried foods (also for gallbladder and lipids)", 1.5)],
       """The condition is gout (gouty arthritis) - inflammation caused by deposits of monosodium urate crystals in joints because of hyperuricaemia; when it affects the big toe it is called podagra.
Recommended diet: a low-purine diet combined with gradual weight loss (avoid crash diets and fasting, which raise uric acid), plenty of fluids (2-3 litres of water a day to help excrete uric acid), no alcohol, and limited sugar-sweetened drinks and fructose. A low-fat, high-fibre pattern also suits her lipids and recent cholecystectomy.
Foods allowed: low-fat milk, curd and cheese (dairy protein lowers uric acid), eggs, cereals and bread (preferably whole grain such as red rice), most vegetables and fruits including cherries and vitamin-C-rich fruits (oranges, guava, amla), moderate amounts of pulses and vegetables even those with more purine (spinach, mushrooms, peas - plant purines do not raise gout risk much), nuts and vegetable oils in moderation, water, and coffee/tea in moderation.
Foods not allowed or strictly limited: organ meats (liver, kidney, brain, tripe), red meat (beef, pork, mutton) and meat extracts, broths and gravies, dried meat (sikam, shakam) in large amounts, some fish and seafood (sardines, anchovies, mackerel, prawns, shellfish), yeast extracts, alcohol - especially beer, spirits and ara - and sugary soft drinks and juices high in fructose; also avoid fried and fatty foods."""),
    it("5. Calculate the following: (i) BMI and classification (use the WHO cut-off as the marker for BMI); (ii) ideal body weight; (iii) total energy requirement (subtract 500 kcal); (iv) % distribution into CPF (carbohydrate, protein, fat) and translation into grams; (v) how much weight Mrs Dorji needs to lose to reach her ideal body weight; (vi) how much weight she should lose every month to achieve her target in a healthy manner.", 5,
       [("(i) BMI = 85 / (1.55)² = 85 / 2.40 = 35.4 kg/m² - obese class II (WHO 35.0-39.9)", 1),
        ("(ii) IBW = 22 x (1.55)² = 52.9 ≈ 53 kg", 0.5),
        ("(iii) TER = 53 x 30 = 1590 ≈ 1600 kcal; minus 500 = 1100 kcal/day", 1),
        ("(iv) e.g. carbohydrate 60% = 660 kcal ÷ 4 = 165 g; protein 15% = 165 kcal ÷ 4 ≈ 40 g; fat 25% = 275 kcal ÷ 9 ≈ 30 g (other sensible splits, e.g. 55:20:25, accepted with correct working)", 1.5),
        ("(v) 85 - 53 = 32 kg to lose", 0.5),
        ("(vi) About 2 kg per month (0.5 kg/week from a 500 kcal/day deficit; up to 1 kg/week = 4 kg/month is the safe maximum)", 0.5)],
       """(i) BMI = weight / height² = 85 / (1.55 x 1.55) = 85 / 2.4025 = 35.4 kg/m². WHO classification: obese class II (35.0-39.9 kg/m²).
(ii) Ideal body weight (BMI 22) = 22 x 2.4025 = 52.9 kg ≈ 53 kg.
(iii) Total energy requirement = IBW x activity factor = 53 x 30 = 1590 kcal ≈ 1600 kcal. Subtracting 500 kcal for weight loss: 1600 - 500 = 1100 kcal/day.
(iv) Distribution (carbohydrate 60% : protein 15% : fat 25%):
- Carbohydrate: 60% of 1100 = 660 kcal ÷ 4 = 165 g
- Protein: 15% of 1100 = 165 kcal ÷ 4 = 41 g ≈ 40 g (about 0.75 g/kg IBW - suitable with gout)
- Fat: 25% of 1100 = 275 kcal ÷ 9 = 30.6 g ≈ 30 g (low fat after cholecystectomy and for her lipids)
(v) Weight to lose = 85 - 53 = 32 kg.
(vi) A healthy rate is 0.5-1 kg per week. A 500 kcal/day deficit = 3500 kcal/week ≈ 0.5 kg/week, so about 2 kg per month (not more than about 4 kg per month). At 2 kg/month she would reach her IBW in about 16 months; a first goal of 5-10% loss (4-8 kg) in 3-6 months already improves BP, lipids and uric acid."""),
    it("6. What would be her diet prescription upon discharge?", 2.5,
       [("Energy and macronutrients: about 1100 kcal; carbohydrate 165 g, protein 40 g, fat 30 g", 1),
        ("Modifications: low fat (post-cholecystectomy), low saturated fat (< 7% energy) and cholesterol (< 200 mg), no trans fat; low purine; sodium-restricted (< 2 g sodium/ 5 g salt); high fibre (25-30 g); fluids 2.5-3 L; small frequent meals, no alcohol", 1.5)],
       "A 1100 kcal, low-fat (30 g; saturated fat under 7% of energy, cholesterol under 200 mg/day, no trans fat), low-purine, moderate-protein (40 g), sodium-restricted (under 2 g sodium, about 5 g salt) and high-fibre (25-30 g) diet with 165 g carbohydrate mainly from complex, whole-grain sources, fluids 2.5-3 litres a day, given as 5-6 small meals, with no alcohol - i.e. a low-calorie, low-fat, low-purine, low-salt (DASH-type) diet for weight reduction, dyslipidaemia, hypertension and gout after cholecystectomy."),
    it("7. As her dietitian, what would be your dietary recommendation that she can follow after being discharged from the hospital? (Consider her diagnosis and other underlying complications as well.)", 5,
       [("Weight reduction: 1100 kcal plan, portion control, regular meals, avoid crash diets; physical activity gradually to 150 min/week (walking)", 1),
        ("After cholecystectomy: small frequent low-fat meals, reintroduce fat gradually, avoid fried and fatty foods (pork fat, butter, cheese-rich datshi), increase fibre slowly to manage bile-acid diarrhoea", 1),
        ("Dyslipidaemia: limit saturated/ trans fat and cholesterol (organ meats, butter, ghee, fatty meat, bakery), use small amounts of vegetable oil, more soluble fibre (oats, pulses, fruits, vegetables), whole grains, avoid sugar and refined carbohydrates to lower TG", 1),
        ("Gout: low-purine choices, avoid organ meats, red meat, some seafood, alcohol (beer, ara), sugary drinks; low-fat dairy and eggs as protein; 2-3 L water", 1),
        ("Hypertension and sodium: DASH diet, less than 5 g salt (less suja, pickles, processed food, dried salted meat), potassium-rich vegetables and fruits; follow-up, food diary, monitoring weight, BP, lipids, uric acid", 1)],
       """1. Weight reduction: follow the 1100 kcal plan with measured portions and three meals plus 2-3 small snacks at regular times; avoid skipping meals, crash diets and fasting (they can trigger gout and gallstone-like symptoms); increase physical activity gradually (e.g. brisk walking 30 minutes, 5 days a week) once her wound has healed, and reduce sitting time at work.
2. After cholecystectomy: eat small, frequent, low-fat meals; reintroduce fat slowly; avoid fried foods, fatty pork and beef, butter, cream, rich cheese dishes and bakery products; increase fibre gradually, which also helps bile-acid-related loose stools.
3. Dyslipidaemia: cut saturated and trans fats and cholesterol (organ meats, ghee, butter, fatty meat, fried snacks, biscuits), use small amounts of vegetable oil (mustard, sunflower), eat more soluble fibre (oats, barley, pulses, fruits, vegetables) and whole grains such as red rice and buckwheat, and avoid sugar, sweets and sugary drinks to lower triglycerides.
4. Gout: choose low-purine protein - low-fat milk and curd, eggs, pulses in moderate amounts; avoid organ meats, large amounts of red meat and dried meat, some seafood, meat soups and gravies; no alcohol (beer, ara); drink 2-3 litres of water a day; cherries and vitamin-C-rich fruits are helpful.
5. Hypertension: follow the DASH pattern with less than 5 g salt a day - less salt in tea (suja) and curries, no pickles, instant noodles, chips or salted dried meat; plenty of potassium-rich vegetables and fruits.
Follow-up: keep a food and activity diary, weigh weekly, and review weight, BP, lipids and uric acid with the dietitian and doctor every 1-3 months; take prescribed medicines."""),
])
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (6 questions)", "type": "short_answer", "count": 1, "marks_each": 20, "answer_any": None},
    {"title": "Section B: Two compulsory case questions", "type": "passage", "count": 2, "marks_each": 25, "answer_any": None},
]
