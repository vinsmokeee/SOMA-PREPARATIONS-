"""ME Technical Paper III (Subject Specialisation Paper), Nutrition and Dietetics, BCSE 2013 (exam held 14 October 2013) -
real paper (PDF sent by the founder). Re-laid to the 2025 Nutrition and Dietetics layout (the latest): 30 MCQs; Part II
short answers as one 20-mark set; Section B two compulsory case questions x 25. It is ADDED to the pattern. No figures.
Re-layout: Part II printed 1 a)-d) 2.5 each + 2 (5) + 3 (5) = 20: kept as the one 20-mark set, one item per part as in the
2015 module. Section B printed Case 1 OR Case 2 x 50, each case made of two separate questions. Both cases are kept as the
two compulsory 25-mark questions. Case 2 is halved: Q1 a) 10, b) 10, Q2 a) 5, b) 5, c) 5, d) 15 -> 5/5/2.5/2.5/2.5/7.5.
Case 1 Question 2 (pros and cons of food frequency questionnaires, food records and 24-hour recalls, 30 marks) repeats
the live 2015 short answers 2-4, so it is left out; Case 1 Question 1 a) 5, b) 10, c) 5 = 20 is re-marked 6/13/6 = 25.
Repeats (already live; recorded as 2013 appearances, not loaded again and not padded):
- MCQ 26 (hypothyroidism with forgetfulness, hair loss and cold intolerance - effect on BMR) = live Nutrition 2019 'A
  34-year-old female has reported with a history of forgetfulness ...' (the 2013 paper says a 20-year-old girl).
- Case 1 Question 2 = live 2015 Part II questions 2, 3 and 4 (food records, FFQ, 24-hour recall; 3 rows).
So Part I has 29 MCQs here (24 real + 5 new).
Similar topics kept (different questions): MCQ 2 (margarine is made by hydrogenation) beside the live 'The process of
adding hydrogen across the unsaturated fatty acid double bond ...'; MCQ 18 (the pair of essential fatty acids) beside the
live single-answer EFA MCQ; MCQ 19 (kwashiorkor vignette with ascites and pigment changes) beside the live 2016 vignette
(flaky-paint skin, bleeding gums); short answer 1 c) (explain trans fat) beside the live 2025 compare-and-contrast fats
short answer; Case 2 Question 1 (failure to thrive) beside the live 'Give the full name and definition of FTT'.
Replaced by new MCQs (marked new):
- 6 (BMIS 2010 'severely stunted' figure: the web confirms 33.5% for all stunting (moderate + severe; e.g. 'Reducing
  stunting in Bhutan: an achievable national goal', BMJ 2016, https://www.ncbi.nlm.nih.gov/pmc/articles/PMC5084760/ and
  NSB BMIS 2010 summary), but the severe-only figure (option 13.3%?) could not be confirmed - the stem says 'severely' while
  33.5% is total stunting: no single safe key);
- 21 (NPC:N 100:1 with '2200 kcal/day': if 2200 kcal is the total, protein = 110 g (option c); if it is the non-protein
  energy, protein = 137.5 g (option a) - both options are present);
- 22 (saturated fat share of energy: WHO and dietary guidelines say under 10%, the American Heart Association says 5-6%
  for people who need to lower LDL - options c and d both defensible);
- 28 (more than 1.0 g protein/kg: haemodialysis (KDOQI 2020: 1.0-1.2 g/kg), many hospitalised patients (1.2-1.5 g/kg)
  and cirrhosis with encephalopathy (ESPEN 2019: 1.2-1.5 g/kg) all qualify - several right answers);
- 29 (protein restriction in hepatic encephalopathy is out of date: ESPEN 2019 liver disease guideline advises against
  restricting protein, https://www.espen.org/files/ESPEN-Guidelines/ESPEN_Guideline_on_clinical_nutrition_in_liver_disease.pdf).
Keys noted: MCQ 1 (130 g/day is the RDA for carbohydrate, set from the brain's glucose needs; low intakes lead to ketosis -
intended key a); MCQ 12 ('pre-hypertension' is the JNC 7 (2003) category 120-139/80-89 mmHg; the ACC/AHA 2017 guideline
now calls these 'elevated' and 'stage 1' - the explanation says so); MCQ 7 (25% fat = 500 kcal / 9 = 55.6 g).
Small fixes to the printed wording: 'Marasmas' -> 'Marasmus'; MCQ 9 options 'Globular Filtration Rate' -> 'Glomerular';
MCQ 12 option c 'Diastolic less than 180mmHg' -> 'less than 80 mmHg' (typing error); MCQ 18 'alpha-linoleic' ->
'alpha-linolenic', 'Gamma-linoleic' -> 'Gamma-linolenic'; MCQ 24 options 'Single / Two Double bounds / More than one
double bonds' -> 'One / Two / More than two'; MCQ 25 'Hypovolumic' -> 'Hypovolaemic'; MCQ 30 'kcal/gram consumed' ->
'kcal/gram'.
Case 1: HbA1c 6.6% is in the diabetes range (6.5% or more, to be confirmed by a repeat test - WHO 2011 / ADA); BMI 27.1
kg/m2 is overweight by WHO, at the top of the Asian 'overweight' band (23-27.4); BP 140/100 mmHg is stage 2 hypertension
(JNC 7 and ACC/AHA 2017). Case 2 Q1 follows WHO complementary feeding guidance (Guiding principles for complementary
feeding of the breastfed child, PAHO/WHO 2003; WHO guideline on complementary feeding 2023).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1"
GROUP_TAG = "nutri2013"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "nutrition-dietetics"
ADDS_TO_PAPER = True  # 2025 is the latest Nutrition paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Nutrition and Dietetics"

MCQ = r"""[
{
"n": 1,
"stem": "Consuming fewer than 130 grams of carbohydrate per day may lead to:",
"opts": [
"Ketosis",
"Hypoglycemia",
"Marasmus",
"Kwashiorkor"
]
},
{
"n": 2,
"stem": "Margarine is produced by the process of:",
"opts": [
"Dehydrogenation",
"Chlorination",
"Emulsifying",
"Hydrogenation"
]
},
{
"n": 3,
"stem": "The statement 'approximately 12.7 % of Bhutanese children under the age of five were found to be underweight in the year 2010' is a statement of:",
"opts": [
"Mortality",
"Incidence",
"Prevalence",
"Morbidity"
]
},
{
"n": 4,
"stem": "Easily pluckable hair is a symptom of deficiency of which nutrient?",
"opts": [
"Protein",
"Calcium",
"Fats",
"Omega 3 fatty acids"
]
},
{
"n": 5,
"stem": "A 49-year-old man has a 20 year history of chronic alcohol abuse. He has had worsening problems with ambulation for the past year. On physical examination his gait is ataxic. He is most likely to have a deficiency of which of the following vitamins?",
"opts": [
"A",
"B1",
"E",
"D"
]
},
{
"n": 6,
"stem": "The Bhutan Multiple Indicator Survey (BMIS) of 2010 updated the nutrition status of the children and women. According to the survey the figures for children under the age of five who were severely stunted is:",
"opts": [
"33.5%",
"37%",
"13.3%",
"46.5%"
]
},
{
"n": 7,
"stem": "The amount of fat in a 2000 kcal diet providing 55% of energy from carbohydrates and 20% from protein is:",
"opts": [
"55.6 g",
"60 g",
"115 g",
"17 g"
]
},
{
"n": 8,
"stem": "Weight-for-height is one of the most common anthropometric indices used to assess the growth status of children. A child with a weight-for-height below -2 SD of the median would be classified as:",
"opts": [
"Stunted",
"Chronically malnourished",
"Moderate to severe wasted",
"Moderate to severe stunted"
]
},
{
"n": 9,
"stem": "The Harris-Benedict equation is a method used to estimate an individual's:",
"opts": [
"Basal metabolic rate (BMR)",
"Presence of sugars in urine",
"Glomerular filtration rate (GFR)",
"Serum osmolality"
]
},
{
"n": 10,
"stem": "The RDAs for nutrients generally are:",
"opts": [
"Designed to be adequate for almost all healthy individuals",
"More than twice the requirement",
"The minimum amounts the average adult male requires",
"Designed to prevent deficiency disease in half the population"
]
},
{
"n": 11,
"stem": "Acquiring sufficient vitamin B12 from the diet may be a problem for vegans because",
"opts": [
"Phytic acid in vegetable proteins may inhibit its absorption",
"It is only found in animal products",
"They lack R-protein in the stomach",
"Deficiency may result from high intakes of legumes"
]
},
{
"n": 12,
"stem": "Pre-hypertension is defined by:",
"opts": [
"Systolic of 140-159 mmHg and/or diastolic of 90-99 mmHg",
"Systolic of 120-139 mmHg and/or diastolic of 80-89 mmHg",
"Systolic less than 120 mmHg and diastolic less than 80 mmHg",
"Systolic of 160 mmHg and/or diastolic of 100 mmHg"
]
},
{
"n": 13,
"stem": "This vitamin, when consumed during pregnancy, can help prevent neural tube defects like spina bifida",
"opts": [
"B6",
"Niacin",
"Riboflavin",
"Folate/folic acid"
]
},
{
"n": 14,
"stem": "Calories are a measure of",
"opts": [
"Sugar and fats in food",
"Nutrients in foods",
"Fat in food",
"Heat energy"
]
},
{
"n": 15,
"stem": "Which of the following is a characteristic of lipids?",
"opts": [
"Supply 4 kcal per gram",
"Supply concentrated form of fuel for the body",
"Add structural strength to bones and muscles",
"Add sweetness to foods"
]
},
{
"n": 16,
"stem": "The vitamins involved in red blood cell synthesis are",
"opts": [
"Vitamin B 12 and folate",
"Folate and thiamine",
"Folate and pantothenic acid",
"Thiamine and niacin"
]
},
{
"n": 17,
"stem": "Fruits, vegetables and cereals are potent sources of:",
"opts": [
"Antioxidants",
"Unsaturated fat",
"Saturated fat",
"Free radicals"
]
},
{
"n": 18,
"stem": "The essential fatty acids that must be derived from the diet are:",
"opts": [
"Stearidonic acid and eicosatetraenoic acid",
"Eicosapentaenoic acid and docosapentaenoic acid",
"Linoleic acid and alpha-linolenic acid",
"Gamma-linolenic acid and arachidonic acid"
]
},
{
"n": 19,
"stem": "A 4-year-old child was born at term, with no congenital anomalies. She is now only 70% of normal body weight. On examination she shows dependent edema of the lower extremities as well as an enlarged abdomen with palpable fluid wave. Her skin shows irregular areas of de-pigmentation, and hyper-pigmentation. Which of the following nutritional problems is most likely present in this child?",
"opts": [
"Marasmus",
"Scurvy",
"Kwashiorkor",
"Niacin toxicity"
]
},
{
"n": 20,
"stem": "Blood sugar is well controlled when haemoglobin A1c (HbA1c) is:",
"opts": [
"Below 7%",
"Between 12%-15%",
"Less than 180 mg/dL",
"Between 90 and 130 mg/dL"
]
},
{
"n": 21,
"stem": "A patient who was admitted in the ward with 15 % burn injury was given a 2200 kcal/day. The non protein kcalorie to nitrogen ratio (NPC:N) was 100:1. How much protein would the patient get?",
"opts": [
"137.5 g",
"60 g",
"110 g",
"80 g"
]
},
{
"n": 22,
"stem": "It is recommended that 30% of the total daily calories should come from fat. Which one of the following is the recommended percentage that should come from saturated fats?",
"opts": [
"20%",
"15%",
"10%",
"5%"
]
},
{
"n": 23,
"stem": "Which one of the following best describes parenteral feeding?",
"opts": [
"Feeding administered via a naso-gastric tube",
"Feeding administered intravenously",
"Feeding administered directly into the stomach",
"Feeding administered subcutaneously"
]
},
{
"n": 24,
"stem": "Saturated fats contain how many double bonds?",
"opts": [
"Zero",
"One",
"Two",
"More than two"
]
},
{
"n": 25,
"stem": "Plasma loss resulting from a massive burn injury can cause what type of shock?",
"opts": [
"Septic",
"Neurogenic",
"Cardiogenic",
"Hypovolaemic"
]
},
{
"n": 26,
"stem": "A 20 year old girl reported with a history of forgetfulness, hair loss and intolerance to cold. She had been diagnosed with hypothyroidism. What would the effect of this disease on BMR?",
"opts": [
"BMR remains unchanged",
"BMR increases",
"BMR goes down",
"There is an initial rise and subsequent fall"
]
},
{
"n": 27,
"stem": "Which food group is the body’s best source of energy?",
"opts": [
"Meat group",
"Fats, sweets and oils",
"Breads and cereals",
"Milk and cheese"
]
},
{
"n": 28,
"stem": "In which of the following clinical situations should >1.0g protein per kg body weight be provided in nutrition support?",
"opts": [
"Patients with renal failure on hemodialysis",
"Hospitalized patients",
"Obese patients",
"Cirrhosis with hepatic encephalopathy"
]
},
{
"n": 29,
"stem": "A 58 year old man has been brought to the emergency in a state of coma. The patient is a known alcoholic. A diagnosis of hepatic encephalopathy has been made. Which of the following nutrient should be restricted in order to improve his condition",
"opts": [
"Proteins",
"Carbohydrates",
"Fats",
"Vitamins"
]
},
{
"n": 30,
"stem": "Which of the following statements regarding macronutrient energy value is TRUE?",
"opts": [
"Carbohydrates provide 9 kcal/gram",
"Protein provides 2 kcal/gram",
"Fat provides 9 kcal/gram",
"Protein provides 7 kcal/gram"
]
}
]"""

KEY = {
    1: ("a", "130 g/day is the carbohydrate RDA (brain glucose needs); with too little carbohydrate, fat breakdown produces ketone bodies - ketosis."),
    2: ("d", "Margarine is made by (partial) hydrogenation of vegetable oils, which hardens them."),
    3: ("c", "The proportion of a population with a condition at one point in time is prevalence."),
    4: ("a", "Sparse, easily pluckable hair is a sign of protein deficiency (kwashiorkor)."),
    5: ("b", "Chronic alcohol use causes thiamine (B1) deficiency: Wernicke's encephalopathy and cerebellar ataxia."),
    7: ("a", "Fat = 100 - 55 - 20 = 25% of 2000 kcal = 500 kcal; 500 / 9 = 55.6 g."),
    8: ("c", "Low weight-for-height (below -2 SD) is wasting (acute malnutrition); stunting is low height-for-age."),
    9: ("a", "The Harris-Benedict equation estimates basal energy expenditure (BMR) from weight, height, age and sex."),
    10: ("a", "RDAs are set to meet the needs of nearly all (97-98%) healthy people."),
    11: ("b", "Vitamin B12 occurs naturally only in animal foods, so vegans need fortified foods or supplements."),
    12: ("b", "JNC 7 'pre-hypertension' is 120-139 systolic and/or 80-89 diastolic (now called elevated BP/stage 1 by ACC/AHA 2017)."),
    13: ("d", "Folic acid before conception and in early pregnancy prevents neural tube defects."),
    14: ("d", "A calorie is a unit of heat energy."),
    15: ("b", "Lipids give 9 kcal/g - a concentrated energy store and fuel."),
    16: ("a", "Vitamin B12 and folate are needed for DNA synthesis in red cell formation; lack of either causes megaloblastic anaemia."),
    17: ("a", "Fruits, vegetables and whole cereals are rich in antioxidants (vitamins C, E, carotenoids, polyphenols)."),
    18: ("c", "Linoleic (omega-6) and alpha-linolenic (omega-3) acids cannot be made by the body."),
    19: ("c", "Oedema, ascites and pigment changes in a child with 70% of expected weight point to kwashiorkor."),
    20: ("a", "An HbA1c below 7% is the usual target for good control in adults."),
    23: ("b", "Parenteral nutrition is given intravenously, bypassing the gut."),
    24: ("a", "Saturated fatty acids have no carbon-carbon double bonds."),
    25: ("d", "Loss of plasma from burns reduces circulating volume: hypovolaemic (burn) shock."),
    27: ("c", "Breads and cereals (starchy carbohydrates) are the main source of energy in the diet."),
    30: ("c", "Fat gives 9 kcal/g; carbohydrate and protein give 4 kcal/g."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "In the WHO Child Growth Standards, severe stunting in a child under five is a height-for-age Z-score of:",
            ["Below -1 SD", "Below -2 SD", "Below -3 SD", "Above +2 SD"], "c",
            "Stunting is height-for-age below -2 SD of the WHO median; severe stunting is below -3 SD."),
    new_mcq(2, T, "A patient receives 1500 non-protein kcal a day with a non-protein calorie to nitrogen ratio (NPC:N) of 150:1. How much protein does the patient get?",
            ["62.5 g", "100 g", "150 g", "40 g"], "a",
            "Nitrogen = 1500 / 150 = 10 g; protein = 10 x 6.25 = 62.5 g."),
    new_mcq(3, T, "WHO recommends that industrially produced and other trans fats provide less than what share of total energy intake?",
            ["1%", "5%", "10%", "15%"], "a",
            "WHO advises trans fat below 1% of total energy (and saturated fat below 10%)."),
    new_mcq(4, T, "According to the KDOQI 2020 nutrition guideline, the recommended protein intake for a metabolically stable adult on maintenance haemodialysis is about:",
            ["0.3-0.4 g/kg/day", "0.6-0.8 g/kg/day", "1.0-1.2 g/kg/day", "2.0-2.5 g/kg/day"], "c",
            "Dialysis removes amino acids, so KDOQI 2020 recommends 1.0-1.2 g protein/kg/day on haemodialysis (0.55-0.8 g/kg before dialysis)."),
    new_mcq(5, T, "Which dietary advice is recommended for a patient with cirrhosis who has had an episode of hepatic encephalopathy?",
            ["Strict protein restriction below 0.5 g/kg/day", "Normal protein intake (about 1.2-1.5 g/kg/day) in small frequent meals with a late-evening carbohydrate snack", "Avoid all fat", "Avoid all vegetable protein"], "b",
            "Protein restriction worsens muscle loss; ESPEN advises normal protein intake, frequent meals and a late-evening snack, treating encephalopathy with drugs (lactulose)."),
]
SA = [
    ("S1a", "Part II, question 1. Explain the following:\n\na) Dyslipidaemia (2.5 marks)", 2.5,
     [("a) Definition: abnormal blood lipid levels - raised total/ LDL cholesterol and/ or triglycerides and/ or low HDL", 1), ("a) Causes/ significance: diet high in saturated/ trans fat, obesity, inactivity, diabetes, genetics, alcohol; main risk factor for atherosclerosis, heart disease and stroke; managed by diet (less saturated fat, more fibre), exercise, weight loss, statins", 1.5)],
     "a) Dyslipidaemia is an abnormal amount of lipids in the blood: raised total cholesterol (above about 200 mg/dL), raised LDL cholesterol, raised triglycerides (above 150 mg/dL) and/or low HDL cholesterol. It may be primary (genetic, such as familial hypercholesterolaemia) or secondary to a diet high in saturated and trans fats and refined sugar, obesity, physical inactivity, diabetes, hypothyroidism, kidney disease or alcohol. It is a major risk factor for atherosclerosis, heart attack and stroke. Management: a diet low in saturated and trans fat with more fibre, fruit, vegetables and unsaturated oils, weight loss, regular exercise, less alcohol, and lipid-lowering drugs (statins) when needed."),
    ("S1b", "Part II, question 1. Explain the following:\n\nb) Exclusive breastfeeding (2.5 marks)", 2.5,
     [("b) Definition: infant receives only breast milk (no other food or drink, not even water) except ORS, drops/ syrups of vitamins, minerals, medicines", 1), ("b) Recommended from birth (within 1 hour) to 6 months, then complementary foods with breastfeeding to 2 years or more; benefits: complete nutrition, antibodies, fewer diarrhoea/ pneumonia, bonding, maternal benefits (LAM, less cancer)", 1.5)],
     "b) Exclusive breastfeeding means the infant receives only breast milk - no other liquids or solids, not even water - except oral rehydration salts and drops or syrups of vitamins, minerals or medicines. WHO and UNICEF recommend starting breastfeeding within the first hour of birth and breastfeeding exclusively for the first six months, then adding safe, adequate complementary foods while breastfeeding continues to two years or beyond. Benefits: breast milk meets all the baby's needs, is clean and free, contains antibodies that protect against diarrhoea and pneumonia, supports growth and brain development and bonding; for the mother it delays pregnancy (lactational amenorrhoea) and lowers the risk of breast and ovarian cancer."),
    ("S1c", "Part II, question 1. Explain the following:\n\nc) Trans fat (2.5 marks)", 2.5,
     [("c) Definition: unsaturated fatty acids with at least one double bond in the trans configuration; mainly from partial hydrogenation of vegetable oils (vanaspati, margarine, bakery, fried snacks), small amounts naturally in ruminant meat/ dairy", 1.25), ("c) Health effects: raise LDL and lower HDL, increase heart disease risk more than saturated fat; WHO: below 1% of energy, aims to eliminate industrial trans fat", 1.25)],
     "c) Trans fats are unsaturated fatty acids in which at least one double bond has the hydrogen atoms on opposite sides (trans configuration), making them straight and solid like saturated fats. Most come from partial hydrogenation of vegetable oils to make vanaspati, hard margarine and shortenings used in biscuits, bakery products and fried snacks (also from repeatedly reheated frying oil); small amounts occur naturally in meat and milk of ruminants. They raise LDL ('bad') cholesterol and lower HDL ('good') cholesterol and promote inflammation, so they increase the risk of heart disease more than any other fat. WHO recommends less than 1% of energy from trans fat and has called for industrial trans fats to be removed from the food supply."),
    ("S1d", "Part II, question 1. Explain the following:\n\nd) Macronutrients (2.5 marks)", 2.5,
     [("d) Definition: nutrients needed in large amounts (grams) that supply energy and building material: carbohydrates, proteins, fats (water sometimes included)", 1), ("d) Energy values and functions: carbohydrate 4 kcal/g main energy; protein 4 kcal/g growth and repair; fat 9 kcal/g energy store, fat-soluble vitamins, EFA; typical share 45-65/10-35/20-35% of energy; contrast micronutrients", 1.5)],
     "d) Macronutrients are nutrients that the body needs in large amounts (grams a day) to supply energy and materials for growth and body functions: carbohydrates, proteins and fats (water is sometimes included). Carbohydrates (4 kcal/g; rice, wheat, maize, potatoes) are the main source of energy, especially for the brain. Proteins (4 kcal/g; pulses, meat, fish, eggs, milk) provide amino acids for growth, repair, enzymes, hormones and antibodies. Fats (9 kcal/g; oils, butter, nuts) are a concentrated energy store and supply essential fatty acids and help absorb vitamins A, D, E and K. A balanced diet gives about 45-65% of energy from carbohydrate, 10-35% from protein and 20-35% from fat. By contrast, micronutrients (vitamins and minerals) are needed in milligrams or micrograms."),
    ("S2", "Part II, question 2. Differentiate between marasmus and kwashiorkor. (5 marks)", 5,
     [("Cause/ age: marasmus - severe deficit of energy (and protein), often under 1 year/ early weaning; kwashiorkor - mainly protein deficit with relatively adequate energy, often 1-3 years after weaning, often triggered by infection", 1), ("Oedema: absent in marasmus; present (pitting, feet/ face) in kwashiorkor - defining sign", 1), ("Appearance: marasmus severe wasting, 'skin and bones', old man face, no subcutaneous fat; kwashiorkor less wasting (masked by oedema), moon face, fatty liver/ enlarged liver", 1), ("Skin/ hair: marasmus dry, wrinkled skin, hair thin; kwashiorkor flaky-paint dermatosis, depigmented hair (flag sign), easily pluckable", 1), ("Behaviour/ appetite/ biochemistry: marasmus alert, hungry; kwashiorkor apathetic, irritable, anorexia; serum albumin very low in kwashiorkor, near normal in marasmus; prognosis", 1)],
     """Marasmus vs kwashiorkor:
1. Cause: marasmus is severe lack of energy and nutrients overall (starvation); kwashiorkor is mainly a lack of protein with relatively adequate energy (starchy diet), often set off by infection.
2. Age: marasmus is common in infants under 1 year (early weaning, diluted feeds); kwashiorkor usually at 1-3 years, after weaning from the breast.
3. Oedema: absent in marasmus; present in kwashiorkor (pitting oedema of the feet, legs and face) - its defining sign.
4. Body appearance: marasmus shows extreme wasting of muscle and fat ('skin and bones', wrinkled 'old man' face, weight below 60% of expected); in kwashiorkor wasting is hidden by oedema, the face is round (moon face) and the liver is enlarged and fatty.
5. Skin and hair: in marasmus the skin is dry and loose and the hair thin; in kwashiorkor there is flaky-paint dermatosis with patches of de- and hyperpigmentation, and the hair is sparse, discoloured (flag sign) and easily plucked.
6. Behaviour and appetite: the marasmic child is usually alert and hungry; the child with kwashiorkor is apathetic, irritable and has a poor appetite.
7. Biochemistry: serum albumin is very low in kwashiorkor and near normal in marasmus. Both need careful WHO-protocol refeeding; mixed forms (marasmic kwashiorkor) occur."""),
    ("S3", "Part II, question 3. Explain the food guide pyramid. (5 marks)", 5,
     [("Definition/ purpose: a graphic nutrition education tool (USDA 1992) showing kinds and proportions of foods for a healthy diet - variety, proportion, moderation", 1), ("Levels with servings: base bread, cereal, rice, pasta 6-11; vegetables 3-5; fruits 2-4; milk, yoghurt, cheese 2-3; meat, poultry, fish, beans, eggs, nuts 2-3; tip fats, oils, sweets use sparingly", 2.5), ("Use and limits: eat more from the base, less from the top; servings depend on energy needs; later MyPyramid (2005), MyPlate (2011); national food-based dietary guidelines adapt it to local foods", 1.5)],
     """The food guide pyramid is a picture used in nutrition education (first published by the US Department of Agriculture in 1992) to show what kinds of food, and in what proportions, make up a healthy daily diet. It teaches variety (eat from all groups), proportion (more from the bottom, less from the top) and moderation.
Levels (daily servings for adults):
- Base: bread, cereals, rice and pasta - 6-11 servings (the main energy source; whole grains preferred).
- Second level: vegetables 3-5 servings and fruits 2-4 servings (vitamins, minerals, fibre).
- Third level: milk, yoghurt and cheese 2-3 servings (protein, calcium) and meat, poultry, fish, dry beans, eggs and nuts 2-3 servings (protein, iron, zinc).
- Tip: fats, oils and sweets - use sparingly (high energy, few nutrients).
The number of servings depends on age, sex and activity. The pyramid was replaced in the USA by MyPyramid (2005) and MyPlate (2011), and many countries use their own food-based dietary guidelines (pyramids or plates) built on local foods - in Bhutan, for example, red rice, buckwheat, maize, dal, vegetables, ema and dairy."""),
]
for i, (k, s, mk, kp, mod) in enumerate(SA):
    Q.append(dict(key=k, real=True, type="short_answer", marks=mk, topic=T, group="me-technical-3-nutri2013-part2", pos=i + 1,
                  stem=s, key_points=kp, model=mod))
C1 = """Question 1: Hypertension, raised HbA1c and raised blood lipids
A 40-year-old woman with a body weight of 65 kg and a height of 155 cm is referred to you after her annual health check-up. Her blood pressure is 140/100 mmHg. Blood tests show HbA1c 6.6%, blood cholesterol 260 mg/dL and triglycerides 265 mg/dL."""
C2 = """Question 2: Failure to thrive and malnutrition risk in an older woman
Part A: An eight-month-old girl is referred to you with a diagnosis of failure to thrive (FTT). After a thorough medical examination she was not found to have any other medical condition.
Part B: Mrs Tenzin, a 70-year-old retired schoolteacher, is admitted to hospital with pneumonia. She has a history of chronic heart failure. She routinely takes several medications and the physician has also ordered antibiotics for the pneumonia. At the initial nutrition screening she says she has been eating very poorly for the past two weeks. She usually weighs about 55 kg. She feels she has been losing weight but does not know how much or since when. She now weighs 51 kg and is 155 cm tall. Physical examination shows oedema, and tests confirm that she is retaining fluid. After screening she is referred to you for a complete nutrition assessment."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("nutri2013", 1, T, C1, items=[
    it("a) What are the possible medical conditions the patient suffers from?", 6,
       [("BMI = 65 / 1.55² = 27.1 kg/m²: overweight (WHO 25-29.9; Asian cut-offs: high end of overweight, near obese at 27.5)", 1.5), ("Hypertension: 140/100 mmHg = stage 2 (diastolic ≥ 100; JNC 7), to confirm with repeated readings", 1.5), ("Diabetes mellitus (type 2): HbA1c 6.6% ≥ 6.5% (confirm with repeat test/ fasting glucose)", 1.5), ("Dyslipidaemia: hypercholesterolaemia (260 ≥ 240 high) and hypertriglyceridaemia (265, high 200-499); together = metabolic syndrome, high cardiovascular risk", 1.5)],
       "1. Overweight: BMI = 65 / (1.55 x 1.55) = 65 / 2.40 = 27.1 kg/m² - overweight by WHO (25-29.9), and at the top of the Asian overweight band (23-27.4), close to obesity; a waist measurement would show central obesity. 2. Hypertension: 140/100 mmHg is stage 2 hypertension (diastolic 100 or more), to be confirmed by repeated readings. 3. Type 2 diabetes mellitus: HbA1c 6.6% is at or above the diagnostic cut-off of 6.5% (to be confirmed by a repeat HbA1c or fasting glucose). 4. Dyslipidaemia: high total cholesterol (260 mg/dL; desirable below 200, high 240 or more) and high triglycerides (265 mg/dL; normal below 150). Together - central obesity, raised BP, raised glucose and high triglycerides - she has the metabolic syndrome and a high risk of heart disease and stroke."),
    it("b) Describe the nutrition care process for this patient.", 13,
       [("Step 1 Nutrition assessment (ABCD): anthropometry (weight, height, BMI 27.1, waist), biochemical (HbA1c, lipids, glucose, renal), clinical (BP, history, medications, family history), dietary (24-h recall, FFQ - salt, fat, sugar, alcohol, activity)", 4), ("Step 2 Nutrition diagnosis with PES statements, e.g. excessive fat/ sodium/ energy intake related to ... as evidenced by BMI, BP, lipids, HbA1c", 3), ("Step 3 Nutrition intervention: goals and prescription (energy deficit ~500 kcal, carbohydrate control, sodium < 2 g, saturated fat < 7-10%, fibre), education and counselling, coordination with doctor", 4), ("Step 4 Monitoring and evaluation: weight, BP, HbA1c, lipids, diet adherence at follow-up, adjust plan", 2)],
       """The Nutrition Care Process (Academy of Nutrition and Dietetics) has four steps:
1. Nutrition assessment (ABCD): Anthropometry - weight 65 kg, height 155 cm, BMI 27.1 kg/m², waist circumference, weight history. Biochemistry - HbA1c 6.6%, cholesterol 260 mg/dL, triglycerides 265 mg/dL; also fasting glucose, LDL, HDL, kidney function, urine albumin. Clinical - BP 140/100 mmHg, symptoms, family history, medicines, smoking. Dietary - 24-hour recall and food frequency (rice portions, oil, butter, cheese, salt and ezay, sugar in tea, sweets, alcohol, fruit and vegetables), meal pattern, physical activity, knowledge and readiness to change.
2. Nutrition diagnosis (PES statements), e.g. 'Excessive energy and saturated fat intake related to frequent fried and fatty foods and large rice portions, as evidenced by BMI 27.1 kg/m² and cholesterol 260 mg/dL'; 'Excessive sodium intake related to salty foods, as evidenced by BP 140/100 mmHg'; 'Altered nutrition-related laboratory values (glucose) related to high refined carbohydrate intake, as evidenced by HbA1c 6.6%'.
3. Nutrition intervention: set goals (lose 5-10% of weight - about 3-6 kg in 6 months; BP below 130-140/80-90; HbA1c below 7%; lower LDL and triglycerides). Prescription: about 1300-1500 kcal (a 500 kcal deficit); carbohydrate 45-55% mainly from whole grains (red rice, buckwheat) in controlled portions spread through the day; protein 15-20%; fat 25-30% with saturated fat below 7-10%, no trans fat; sodium below 2 g (salt below 5 g); fibre 25-30 g; limit sugar and alcohol; DASH-style diet. Education and counselling with her family, written meal plan, and coordination with the doctor (medicines).
4. Monitoring and evaluation: follow up every 2-4 weeks at first - weight and waist, BP, diet records, physical activity; HbA1c every 3 months, lipids after 3 months; compare with goals and adjust the plan."""),
    it("c) What would you recommend to the patient?", 6,
       [("Weight loss 5-10% by energy reduction (smaller rice portions, less oil/ butter/ cheese/ fried food) and physical activity 150 min/ week", 2), ("DASH-type diet: more vegetables, fruit, pulses, whole grains, low-fat dairy; salt < 5 g/day (less ezay, pickles, processed food, salt in suja)", 1.5), ("Diabetes and lipids: limit sugar, sweets, sugary drinks; regular meals, controlled carbohydrate; replace saturated fat with unsaturated oils; avoid trans fat; fibre; limit alcohol, stop smoking", 1.5), ("Follow-up: medicines as prescribed, monitor BP/ glucose, regular review", 1)],
       "1. Lose weight gradually (5-10% over 6 months) by eating smaller portions - for example one cup of rice per meal instead of two, preferably red rice - and less oil, butter, cheese and fried foods. 2. Be active for at least 30 minutes on most days (150 minutes a week of brisk walking or similar). 3. Follow a DASH-type diet: half the plate vegetables, more fruit, pulses and whole grains, low-fat milk and curd. 4. Cut salt to less than 5 g a day: less salt in curries and suja, fewer pickles, ezay, instant noodles and processed snacks. 5. Control blood sugar: avoid sugar in tea, sweets, soft drinks and juice; eat regular meals with controlled carbohydrate. 6. Lower cholesterol and triglycerides: replace butter and fatty meat with small amounts of vegetable oil, fish or pulses; avoid vanaspati and bakery fats; eat more fibre (oats, beans, vegetables); limit or stop alcohol; do not smoke or chew tobacco. 7. Take prescribed medicines and return for follow-up of weight, BP, HbA1c and lipids."),
])
Q += case("nutri2013", 2, T, C2, items=[
    it("Part A (a) What tools would you use to confirm the girl's malnutrition status? Are there any factors you should consider when you do the dietary assessment?", 5,
       [("Tools: WHO growth standards/ charts - weight-for-age, length-for-age, weight-for-length Z-scores, growth trajectory (serial weights); MUAC (6-59 months: < 115 mm severe, 115-125 mm moderate); bilateral pitting oedema; head circumference; clinical signs; simple labs (Hb)", 2.5), ("Dietary assessment factors: breastfeeding frequency/ duration (hard to measure), complementary foods - age started, frequency, consistency, energy density, diversity, portion; feeding practices (responsive feeding, who feeds), appetite, illness/ diarrhoea, hygiene, caregiver recall bias, food security, mother's health, culture/ beliefs", 2.5)],
       "Tools: weigh and measure the child accurately (length on a length board) and plot on the WHO Child Growth Standards - weight-for-age, length-for-age and weight-for-length Z-scores (below -2 SD moderate, below -3 SD severe), and look at serial weights to see the growth curve falling; measure mid-upper arm circumference (from 6 months: below 115 mm severe acute malnutrition, 115-125 mm moderate); check for bilateral pitting oedema; measure head circumference; look for clinical signs (wasting, skin and hair changes, pallor) and check haemoglobin. Factors in the dietary assessment: breast milk intake is hard to measure - ask about the number and length of feeds; when complementary foods began, how often she is fed, the consistency (watery or thick), energy density, variety and amount at each meal; who feeds her and whether feeding is responsive; appetite, illnesses such as diarrhoea; hygiene and water; the family's food security, the mother's health and workload; cultural beliefs about foods for infants; and the limits of the mother's recall (use a 24-hour recall with household measures and repeat it)."),
    it("Part A (b) What would you recommend if you find that her intake is less than 80% of her needs? Give the recommendations based on the guidelines for her age.", 5,
       [("Continue frequent on-demand breastfeeding (day and night)", 1), ("Complementary feeding for 6-8 months (WHO): 2-3 meals a day plus 1-2 snacks, starting 2-3 spoonfuls increasing gradually to about half a cup (125 mL), thick mashed/ pureed consistency, energy-dense (add oil/ ghee, milk), increase to 3-4 meals at 9-11 months", 2), ("Quality: diverse foods - animal-source food (egg, meat, fish, milk) daily, pulses, vitamin A-rich fruits and vegetables; fortified foods/ micronutrient powders; avoid tea, sugary drinks, juice", 1), ("Responsive feeding, hygiene, feeding during and after illness, monitor weight every 1-2 weeks, catch-up energy", 1)],
       "1. Continue breastfeeding often, on demand, day and night. 2. Complementary feeding according to WHO guidance for 6-8 months: 2-3 meals a day plus 1-2 nutritious snacks, starting with 2-3 spoonfuls and increasing gradually to about half a cup (125 mL) per meal; thick, mashed or pureed food (porridge that stays on the spoon), made energy-dense by adding a teaspoon of oil or ghee, milk or ground nuts; increase to 3-4 meals at 9-11 months. 3. Make meals diverse: an animal-source food every day (egg, minced meat, fish, milk or cheese), mashed pulses, and vitamin A-rich fruits and vegetables (pumpkin, carrot, green leaves, papaya); use iron-fortified foods or micronutrient powders if available; avoid tea, sweet drinks and juices that replace food. 4. Responsive feeding - feed patiently, encourage her, use her own bowl, minimise distractions. 5. Good hygiene in preparing food; extra fluids and food during and after illness. 6. Monitor weight every 1-2 weeks and aim for catch-up growth (energy above the normal 80 kcal/kg/day); refer if there is no improvement."),
    it("Part B (a) From the brief description provided, what factors in Mrs Tenzin's health, medication, personal and diet histories might put her at risk of malnutrition?", 2.5,
       [("Health: age 70, chronic heart failure (cardiac cachexia, fatigue, breathlessness, gut oedema/ early satiety), acute pneumonia (raised needs, poor appetite, fever)", 1), ("Medications: several drugs (polypharmacy) - diuretics (electrolyte loss, taste), digoxin (anorexia, nausea), antibiotics (GI upset, taste change)", 0.5), ("Personal and diet: poor intake for 2 weeks, unintentional weight loss (55 -> 51 kg), possibly living alone/ retired, restrictive salt/ fluid diet unpalatable", 1)],
       "Health: she is 70 years old; chronic heart failure causes fatigue, breathlessness when eating, early satiety from gut and liver congestion and muscle wasting (cardiac cachexia); acute pneumonia increases energy and protein needs and reduces appetite. Medication: she takes several medicines - diuretics (loss of potassium and magnesium, dry mouth), possibly digoxin (anorexia, nausea) - and now antibiotics, which can cause nausea, diarrhoea and changes in taste. Personal and diet: very poor eating for two weeks, unintentional weight loss she cannot quantify, a low-salt (and perhaps fluid-restricted) diet that may taste bland, and as a retired older woman she may live alone or have difficulty shopping and cooking."),
    it("Part B (b) Identify a desirable body weight for Mrs Tenzin. What do the results reveal? What effect does fluid retention have on Mrs Tenzin's weight?", 2.5,
       [("Desirable weight: BMI 22 x 1.55² ≈ 53 kg (healthy range 44-60 kg for BMI 18.5-24.9); or Hamwi 45.5 + 2.3 kg per inch over 5 ft ≈ 48 kg", 1), ("Results: current 51 kg, BMI 21.2 (normal); usual 55 kg - loss of 4 kg = 7.3% (significant if over weeks/ 1-3 months)", 0.75), ("Fluid retention: oedema adds water weight, so true (dry) weight is lower, weight loss and malnutrition are underestimated", 0.75)],
       "Desirable body weight: using a BMI of 22, 22 x 1.55² = 22 x 2.40 = about 53 kg (healthy BMI range 18.5-24.9 = about 44-60 kg); the Hamwi formula (45.5 kg for 5 feet plus 2.3 kg per inch; 155 cm is about 61 inches) gives about 48 kg. Results: her present weight of 51 kg gives a BMI of 21.2 kg/m² (normal) and is about 96% of 53 kg, but compared with her usual weight of 55 kg she has lost 4 kg = 7.3% - a significant unintentional loss (more than 5% in about a month suggests malnutrition). Fluid retention: the oedema fluid adds weight, so her true (dry) weight is lower than 51 kg; her actual loss of body tissue and her malnutrition are therefore worse than the scale suggests, and weight changes from day to day mostly reflect fluid."),
    it("Part B (c) What tools would you use to estimate what and how much Mrs Tenzin has been eating, and why?", 2.5,
       [("Diet history / 24-hour recall (repeated) - quick, does not need literacy, shows recent intake pattern; ask family/ carer if memory poor", 1), ("Food frequency questionnaire / usual intake history - pattern over past weeks", 0.5), ("In hospital: food record/ calorie count, plate waste chart for 3 days - accurate current intake; compare with needs", 1)],
       "1. A diet history and 24-hour recall (repeated on different days) - quick, suitable for an older person who may not write, and they show what she usually ate and how intake has dropped over the past two weeks; her family can help if her memory is poor. 2. A short food frequency questionnaire - shows the usual pattern of foods (protein foods, fruit and vegetables, salty foods) over the past weeks. 3. In hospital, a food intake record or calorie count (plate waste chart) for 3 days - measures what she actually eats now, so intake can be compared with her needs and support (supplements) started early. Recall depends on memory and portions are hard to estimate, so methods are combined."),
    it("Part B (d) Estimate Mrs Tenzin's nutrient needs and plan her diet.", 7.5,
       [("Energy: 25-30 kcal/kg (current/ estimated dry weight about 50 kg) ≈ 1400-1600 kcal (e.g. 1500 kcal); protein 1.0-1.5 g/kg ≈ 55-75 g (illness, older age)", 2.5), ("Sodium < 2 g/day (no added salt, avoid ezay, pickles, processed food); fluid about 1.5 L/day if ordered; potassium/ magnesium monitored with diuretics; micronutrients (multivitamin, vitamin D/ calcium)", 2), ("Plan: 5-6 small, soft, energy- and protein-dense meals (porridge with milk, egg, dal, fish/ chicken, curd, vegetables, fruit), oral supplements if intake < 75%, sample day menu with portions", 2.5), ("Monitoring: weight daily (fluid) and intake chart, adjust", 0.5)],
       """Needs (using about 50 kg, her weight allowing for fluid): energy 25-30 kcal/kg = about 1300-1500 kcal, increased to about 1500-1600 kcal for the pneumonia and to reverse weight loss; protein 1.2 g/kg = about 60-65 g (older age and infection; 1.0-1.5 g/kg); fat about 30% of energy, mostly unsaturated; sodium below 2 g a day (about 5 g salt); fluid about 1.5 L a day if the doctor restricts it; potassium and magnesium checked because of diuretics; a multivitamin with vitamin D and calcium if intake stays poor.
Diet plan (soft, low-salt, energy- and protein-dense, six small meals because large meals worsen breathlessness):
- 7 am: rice or wheat porridge made with milk (1 cup) + 1 boiled egg.
- 10 am: oral nutritional supplement or a glass of milk with 2 biscuits; 1 banana.
- 1 pm: soft rice (3/4 cup) + dal (1 bowl) + fish or chicken stew (60 g) cooked with little salt + cooked green vegetables + curd (1/2 cup).
- 4 pm: milk tea without salt or butter + roasted flour (tsampa) porridge or a small sandwich with cheese/egg.
- 7 pm: soft rice or noodles + egg curry or minced meat + vegetable soup (no added salt) + stewed fruit.
- 9 pm: warm milk (1/2 cup).
This gives about 1500-1600 kcal and 60-65 g protein. Avoid added salt, ezay, pickles, instant noodles and processed foods; use herbs, ginger, garlic and lemon for flavour; count all drinks in the fluid allowance. Monitor daily weight (fluid), food intake chart and blood results, and add supplements if she eats less than 75% of the plan."""),
])
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (6 questions)", "type": "short_answer", "count": 1, "marks_each": 20, "answer_any": None},
    {"title": "Section B: Two compulsory case questions", "type": "passage", "count": 2, "marks_each": 25, "answer_any": None},
]
