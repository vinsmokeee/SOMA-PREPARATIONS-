"""ME Technical Paper III (Subject Specialisation Paper), Nutrition and Dietetics, BCSE 2015 (11 October 2015) - real paper
(PDF sent by the founder). Re-laid to the 2025 layout (the latest): 30 MCQs; Part II short answers as one 20-mark set;
Section B two compulsory case questions x 25. It is ADDED to the pattern.
Re-layout: the 2015 paper had 4 short answers x 5 = 20 marks, kept as the one 20-mark Part II set; short answer 1
(Dukan's diet, DASH: 2.5 + 2.5) is split into one item per part, as in the 2016/2018 modules. Section B had Case 1 OR
Case 2 x 50; both cases are kept as the two compulsory questions, each re-marked from 50 to 25 by halving: Case 1
3/5/15/2/5/20 -> 1.5/2.5/7.5/1/2.5/10; Case 2 10/15/5/3/5/5/7 -> 5/7.5/2.5/1.5/2.5/2.5/3.5.
Wording tidied: short answers 2-4 print 'Explain the following ...' with the topic missing; the topic (food record/diary,
food frequency questionnaire, 24-hour recall) is written in. Case 1 f) printed 'FAO's conceptual farm work': written as
'conceptual framework' (the standard causal framework of malnutrition, UNICEF 1990, used by FAO/WHO). Case 2 b) 'Plan a
meal taking into consideration the following:' - the list that should follow is missing from the printed paper, so the
question is completed as 'her diabetes, overweight and raised blood lipids'; the patient's name is printed both
'Phum Maya' and 'Phul Maya': written 'Phum Maya'. Case 2 lab units are printed in mg/dl and kept.
Repeats: none found (hash check and near-match check against live Nutrition stems; the live 2025 SAQ 'Explain the
rationale behind the DASH diet' is a different question from 'Describe DASH' and was kept).
Replaced by new MCQs (marked new): 3 (garbled; 'protein requirement falls and nitrogen balance remains balanced/ positive':
both defensible), 4 (trans + saturated fat '<7%' or '<10%': WHO says saturated <10% and trans <1%, AHA says <5-6% - no
single key), 7 (both E. coli and Clostridium perfringens are normal gut organisms that cause food poisoning), 21
('cholesterol free' on a vegetable food: options are claims, none is a clear fact), 22 (BMR variation 'by 30%' not
confirmed), 25 (Bhutan micronutrient of public health concern: NNS 2015 reports anaemia 42% of children, 29% of
adolescent girls (Campbell et al., Matern Child Nutr 2018, https://pmc.ncbi.nlm.nih.gov/articles/PMC6948218); iodine
and vitamin A figures could not be confirmed on the web, so no single key), 27 (photosensitive dermatitis = pellagra
= niacin; option 'tryptophan deficiency' is the intended but loose key), 30 (macronutrient split for healthy weight:
WHO/US ranges allow more than one of the listed splits). Part I therefore has 22 real + 8 new MCQs.
MCQ keys checked: 9 (US FDA 21 CFR 101.62: 'fat free' = less than 0.5 g per serving), 10 (ASPEN/ESPEN: enteral feeding
for burns over 20% TBSA), 12 (TPN is given by a central vein; a peripheral vein is used for dilute PPN), 13 (expected gain
in the 2nd and 3rd trimester is about 0.4-0.5 kg per week, so under 1 kg in a trimester is inadequate).
Case 1: TB nutrition - WHO, 'Nutritional care and support for patients with tuberculosis' (2013),
https://www.who.int/publications/i/item/9789241506410 (patients starting TB treatment often have low vitamins A, D, E,
iron, zinc, selenium; TB patients get the same care as others of their nutritional status). Energy 35-40 kcal/kg and
protein 1.2-1.5 g/kg are textbook/ESPEN values: flag for the expert. The meal plan values are approximate (standard
food composition tables); flag for the dietitian.
No figures.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2015, batch 1"
GROUP_TAG = "nutri2015"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "nutrition-dietetics"
ADDS_TO_PAPER = True  # 2025 is the latest Nutrition paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2015 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Nutrition and Dietetics"

MCQ = r"""[
{
"n": 1,
"stem": "Although the dietary recommendation are nutrients levels recommended per person per day, in practice these levels are achieved",
"opts": [
"As a average over a year",
"As an average within twenty four hours",
"As an average by a reference population",
"As an average over a period of time (days, weeks or month)"
]
},
{
"n": 2,
"stem": "Which of the following mineral is the most abundant in the human body?",
"opts": [
"Iron",
"Sodium",
"Calcium",
"Magnesium"
]
},
{
"n": 3,
"stem": "When calorie ingested exceed required need, protein requirement falls and",
"opts": [
"Nitrogen remains balanced",
"There is no nitrogen requirement",
"Nitrogen balance remains positive",
"Nitrogen balance becomes negative"
]
},
{
"n": 4,
"stem": "The recommended energy from trans and saturated fatty acid is less than _______of the total energy intake",
"opts": [
"5%",
"7%",
"10%",
"20%"
]
},
{
"n": 5,
"stem": "National Dietary Guidelines that are commonly represented as food pyramids serves as",
"opts": [
"Guidelines to treat malnutrition",
"Meal plans for patients admitted in the hospital",
"Meal plans for individuals to meet their daily requirements",
"Guideline to choose foods from various food groups to promote health and prevent diseases"
]
},
{
"n": 6,
"stem": "The four building block of anthropometry in children are",
"opts": [
"Height, length, age and sex",
"Length, birth weight, age and sex",
"Stature, weight, age and sex",
"Height, weight, length and age"
]
},
{
"n": 7,
"stem": "Which of the following germs normally present in the gut of the human being as a can cause food poisoning if present in food?",
"opts": [
"Salmonella",
"Escherichia coli",
"Campylobacter",
"Clostridium perfringes"
]
},
{
"n": 8,
"stem": "Wernicke-Korsakoff syndrome is associated with",
"opts": [
"Perinatal infection due to bacterial food poisoning",
"Liver damage due to alcohol consumption",
"Nerve damage involving CNS due to deficiency of thiamin",
"Metabolic disorder due to deficiency of hormones and their receptors"
]
},
{
"n": 9,
"stem": "The term ‘fat free’ in the food label indicates",
"opts": [
"That there is no fat in the food",
"That the fat contain of the food is < 0.1 gram per serving",
"That the fat contain of the food is < 0.5 grams per serving",
"That the fat contain of the food is < 5.0 grams per serving"
]
},
{
"n": 10,
"stem": "In patients with severe burn injury involving ___________ surface area eternal feeding should be established to prevent risk of post burn malnutrition",
"opts": [
"≤ 20%",
"≥20%",
"9 - 10%",
"10 - 15%"
]
},
{
"n": 11,
"stem": "The two micronutrients that must be supplemented with the diet of a post burn patient for regaining tissue are",
"opts": [
"Iron and B complex",
"Biotin and folic acid",
"Ascorbic acid and Zinc",
"Magnesium and tryptophan"
]
},
{
"n": 12,
"stem": "Indication for Total Parenteral Nutrition includes all of the following except",
"opts": [
"Hypertonic solution is used",
"Is administered through a peripheral vein",
"Long-term nutritional support is needed for patients",
"Intravenous infusions are indented for nutrients completely"
]
},
{
"n": 13,
"stem": "Maternal weight gain of < 1 kg during the second and third trimester of pregnancy is considered as",
"opts": [
"Adequate nutrition",
"Inadequate nutrition",
"Appropriate during that time of pregnancy",
"Excessive weight gain risking the life of mother and child"
]
},
{
"n": 14,
"stem": "Human milk is appropriate as the sole source of infant nutrition for up to _____months of life",
"opts": [
"4 months",
"6 months",
"12 months",
"24 months"
]
},
{
"n": 15,
"stem": "The statement ‘ 1750 civil servants above the age of 45 years were being treated for Type II diabetes in March 2001’, is a statement of",
"opts": [
"Mortality",
"Morbidity",
"Incidence",
"Prevalence"
]
},
{
"n": 16,
"stem": "Which of the following statement is not true about insulin",
"opts": [
"Is a hormone",
"Promotes gluconeogenesis in liver",
"Promotes up take of glucose by cells",
"Stimulates synthesis of lipoprotein lipase"
]
},
{
"n": 17,
"stem": "An average level of blood glucose of an individual over the past three months can be detected through",
"opts": [
"HbA1C",
"Fasting blood sugar",
"Glucose tolerance test",
"Post prandial blood test"
]
},
{
"n": 18,
"stem": "The micronutrient potassium is abundant in which of the following food groups?",
"opts": [
"Cereals and grains",
"Legumes and beans",
"Fruits and vegetables",
"Animal source proteins"
]
},
{
"n": 19,
"stem": "It is evident that dietary modification that result in ___________________and ______________ lowers blood pressure",
"opts": [
"Increase sodium and reduce potassium intake",
"Increase calcium intake and reduce sodium intake",
"Increase Vitamin D intake and reduce sodium intake",
"Increase potassium intake and reduce sodium intake"
]
},
{
"n": 20,
"stem": "The WHO definition of low Height– for – Age Z score defines ___________ in children",
"opts": [
"Obesity",
"Wasting",
"Stunting",
"Under weight"
]
},
{
"n": 21,
"stem": "Processed foods from vegetables sources with the label ‘cholesterol free’ is",
"opts": [
"A claim made by the food company",
"Information to consumers that it is free of fats",
"Cholesterol present in the food is less than 5%",
"Advertisement to distract the consumers from the fat content of the processed food"
]
},
{
"n": 22,
"stem": "In a weight loss program diet and exercise regime should be individualized because",
"opts": [
"You want to keep a record of each patient",
"You want to satisfy each individual patient",
"You want to achieve an energy expenditure of 500 – 600 KCL/day",
"There is an individual variation of BMR by 30% with comparable lean body mass"
]
},
{
"n": 23,
"stem": "The macronutrients of interest that are thought to influence brain development and vision acuity in infants are",
"opts": [
"Hemoglobin",
"Essential amino acids",
"High-density lipoprotein",
"Long-chain polyunsaturated fatty acids"
]
},
{
"n": 24,
"stem": "A low weight-for height index in children indicate",
"opts": [
"Obesity",
"Stunting",
"Acute malnutrition",
"Chronic malnutrition"
]
},
{
"n": 25,
"stem": "Which of the following micronutrient deficiency is a public health concern in Bhutan",
"opts": [
"Iron deficiency",
"Calcium deficiency",
"Vitamin A deficiency",
"Iodine deficiency disorder"
]
},
{
"n": 26,
"stem": "The essential amino acid tryptophan is a substrate of",
"opts": [
"Folate",
"Niacin",
"Thiamine",
"Riboflavin"
]
},
{
"n": 27,
"stem": "Photosensitive dermatitis, like sever sunburn is a characteristic deficiency signs of",
"opts": [
"Folate",
"Thiamine",
"Riboflavin",
"Tryptophan"
]
},
{
"n": 28,
"stem": "The pathogenesis of dental carries is basically as a result of",
"opts": [
"Bone resorption",
"Diet deficient in vitamin D",
"Diet deficient in calcium and vitamin D",
"Resident bacterial that ferments carbohydrate to acid"
]
},
{
"n": 29,
"stem": "Which of the following is used to calculate a recipe",
"opts": [
"Food diaries",
"Food guide pyramid",
"Food composition table",
"Twenty-four hour food frequency table"
]
},
{
"n": 30,
"stem": "To maintain a healthful body weight among the general population the a general dietary guideline is recommends with regards to macronutrient consumption",
"opts": [
"30% from carbohydrate, 30% from fat and 40% from protein",
"40% from carbohydrate, 30 % from fat and 30% from protein",
"50% from carbohydrate, 30%, from fat and 20% from protein",
"60 % from carbohydrate, 30% from fat and 10% from protein"
]
}
]"""
FIX = {
    1: {"stem": "Although dietary recommendations are nutrient levels recommended per person per day, in practice these levels are achieved", "opts": ["As an average over a year", "As an average within twenty-four hours", "As an average by a reference population", "As an average over a period of time (days, weeks or months)"]},
    6: {"stem": "The four building blocks of anthropometry in children are"},
    9: {"stem": "The term 'fat free' on a food label indicates", "opts": ["That there is no fat in the food", "That the fat content of the food is < 0.1 gram per serving", "That the fat content of the food is < 0.5 gram per serving", "That the fat content of the food is < 5.0 grams per serving"]},
    10: {"stem": "In patients with severe burn injury involving ___________ of body surface area, enteral feeding should be established to prevent the risk of post-burn malnutrition"},
    12: {"stem": "Total Parenteral Nutrition has all of the following features EXCEPT", "opts": ["A hypertonic solution is used", "It is administered through a peripheral vein", "It is used when long-term nutritional support is needed", "Intravenous infusions are intended to provide all nutrients"]},
    20: {"stem": "A low Height-for-Age Z score by the WHO definition indicates ___________ in children"},
    28: {"stem": "The pathogenesis of dental caries is basically a result of"},
}
KEY = {
    1: ("d", "Recommended intakes are per-day targets, but a person's intake varies day to day, so they are met as an average over a period of days or weeks."),
    2: ("c", "Calcium is the most abundant mineral in the body (about 1-1.5 kg, 99% in bones and teeth)."),
    5: ("d", "Food-based dietary guidelines and food pyramids guide food choices from the food groups to promote health and prevent disease; they are not therapeutic or individual meal plans."),
    6: ("c", "Child anthropometry rests on stature (length or height), weight, age and sex; the indices are made from these."),
    8: ("c", "Wernicke-Korsakoff syndrome is brain (CNS) damage from thiamine (vitamin B1) deficiency, typically in alcohol dependence."),
    9: ("c", "'Fat free' means less than 0.5 g of fat per serving (US FDA labelling rule, 21 CFR 101.62)."),
    10: ("b", "Burns of 20% or more of total body surface area cause marked hypermetabolism; early enteral feeding is started to prevent malnutrition."),
    11: ("c", "Vitamin C (collagen synthesis) and zinc (protein synthesis, cell division) are the key micronutrients for wound and tissue healing."),
    12: ("b", "TPN uses a hypertonic solution that must go through a central vein; a peripheral vein can only take dilute solutions."),
    13: ("b", "Normal gain in the 2nd and 3rd trimesters is about 0.4-0.5 kg a week; less than 1 kg is inadequate."),
    14: ("b", "WHO: exclusive breastfeeding for the first 6 months; breast milk alone is enough until then."),
    15: ("d", "Prevalence = all existing cases (old and new) at a point in time; incidence counts only new cases."),
    16: ("b", "Insulin inhibits gluconeogenesis in the liver; it promotes glucose uptake and stimulates lipoprotein lipase."),
    17: ("a", "Glycated haemoglobin (HbA1c) reflects average blood glucose over the previous 2-3 months."),
    18: ("c", "Fruits and vegetables (banana, orange, potato, leafy greens) are the richest sources of potassium."),
    19: ("d", "A higher potassium intake and lower sodium intake lower blood pressure (the basis of the DASH diet)."),
    20: ("c", "Height-for-age Z score below -2 SD of the WHO standard defines stunting (chronic undernutrition)."),
    23: ("d", "Long-chain polyunsaturated fatty acids (DHA, arachidonic acid) support infant brain development and visual acuity."),
    24: ("c", "Low weight-for-height is wasting, a sign of acute malnutrition; stunting is low height-for-age."),
    26: ("b", "Tryptophan is converted in the body to niacin (about 60 mg tryptophan = 1 mg niacin equivalent)."),
    28: ("d", "Plaque bacteria (e.g. Streptococcus mutans) ferment dietary carbohydrate to acid, which dissolves enamel."),
    29: ("c", "Recipes are calculated by adding up the nutrient values of the ingredients from a food composition table."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "When energy intake is adequate, the body's need for dietary protein for tissue building is lower because carbohydrate and fat supply the energy. This effect is called",
            ["Protein sparing", "Protein denaturation", "Protein turnover", "Specific dynamic action"], "a",
            "When enough non-protein energy is eaten, dietary protein is not burnt for energy but used for tissue synthesis: carbohydrate and fat 'spare' protein."),
    new_mcq(2, T, "WHO recommends that saturated fatty acids should provide less than ______ of total energy intake in adults",
            ["10%", "30%", "20%", "40%"], "a",
            "WHO (2023 guideline): saturated fat under 10% and trans fat under 1% of total energy."),
    new_mcq(3, T, "Which of the following is a normal inhabitant of the human gut that causes food poisoning mainly when food is kept warm for long, after cooking?",
            ["Clostridium perfringens", "Vibrio cholerae", "Shigella dysenteriae", "Salmonella typhi"], "a",
            "C. perfringens spores survive cooking in meat dishes and multiply when the food is cooled slowly or kept warm; V. cholerae, Shigella and S. typhi are not normal gut flora."),
    new_mcq(4, T, "Which of the following foods is a rich source of potassium?",
            ["Banana", "Refined sugar", "Cooking oil", "White rice"], "a",
            "Bananas, along with other fruits, vegetables and pulses, are rich in potassium; sugar and oil contain almost none."),
    new_mcq(5, T, "Pellagra, with dermatitis on sun-exposed skin, diarrhoea and dementia, is caused by deficiency of",
            ["Niacin", "Thiamine", "Vitamin C", "Vitamin D"], "a",
            "Pellagra ('three Ds': dermatitis, diarrhoea, dementia) is due to niacin deficiency, as in diets based mainly on maize."),
    new_mcq(6, T, "According to WHO, the weight-for-height Z score below -3 SD in a child 6-59 months old indicates",
            ["Severe acute malnutrition", "Moderate stunting", "Overweight", "Normal nutrition"], "a",
            "Weight-for-height below -3 SD (or MUAC under 115 mm, or oedema) defines severe acute malnutrition."),
    new_mcq(7, T, "The body mass index (BMI) is calculated as",
            ["Weight in kg divided by height in metres squared", "Height in metres divided by weight in kg", "Weight in kg divided by height in centimetres", "Weight in kg multiplied by height in metres"], "a",
            "BMI = weight (kg) / height (m)^2; WHO adult normal range is 18.5-24.9 kg/m2."),
    new_mcq(8, T, "Which of the following is the most reliable way to prevent iodine deficiency in a population?",
            ["Universal salt iodisation", "Eating more fruit", "Giving iron tablets", "Drinking boiled water"], "a",
            "Universal salt iodisation is the WHO-recommended, cost-effective strategy against iodine deficiency disorders."),
]
SA = [
    ("S1a", "Part II, question 1. Describe the following diets:\n\na) Dukan's diet (2.5 marks)", 2.5,
     [("a) What it is: a high-protein, very low-carbohydrate, low-fat weight-loss diet in four phases (attack, cruise, consolidation, stabilisation), with oat bran", 1.5),
      ("a) Phases and limits: attack (pure protein, a few days), cruise (alternate protein and protein + non-starchy vegetables), consolidation (adds fruit, bread, cheese), stabilisation (lifelong, one protein day a week); criticisms: ketosis, constipation, kidney strain, nutrient gaps, weight regain, not recommended long term", 1)],
     "a) Dukan's diet is a popular high-protein, very low-carbohydrate and low-fat diet for weight loss, devised by a French doctor. It has four phases. 1. Attack: a few days of unlimited lean protein (lean meat, fish, egg white, fat-free dairy) with oat bran and plenty of water, for fast early loss. 2. Cruise: alternating pure-protein days with protein plus non-starchy vegetables until the target weight is reached. 3. Consolidation: fruit, wholemeal bread, cheese and starchy meals are added slowly, for a set number of days per kilogram lost. 4. Stabilisation: lifelong rules such as one pure-protein day a week, oat bran daily and regular walking. Because it is very low in carbohydrate and fibre it can cause ketosis, bad breath, constipation, tiredness and vitamin and mineral gaps, can strain the kidneys, and weight is often regained; dietitians do not recommend it for long-term use."),
    ("S1b", "Part II, question 1. Describe the following diets:\n\nb) DASH (2.5 marks)", 2.5,
     [("b) DASH = Dietary Approaches to Stop Hypertension: rich in fruit, vegetables, whole grains, low-fat dairy, nuts, pulses, fish and poultry; low in salt/ sodium, saturated fat, red meat, sweets", 1.5),
      ("b) Features and effect: high potassium, calcium, magnesium and fibre; sodium 2300 mg (standard) or 1500 mg (lower) a day; lowers blood pressure; also helps weight, lipids, diabetes; used for hypertension and prevention", 1)],
     "b) DASH stands for Dietary Approaches to Stop Hypertension. It is a balanced eating pattern shown in trials to lower blood pressure. It is rich in fruits, vegetables, whole grains, low-fat milk products, nuts, seeds and pulses, with fish and poultry in moderation, and low in saturated fat, red meat, sweets and sugary drinks. It therefore provides plenty of potassium, calcium, magnesium and fibre, and limits sodium to 2300 mg a day (the standard DASH) or 1500 mg (the lower-sodium version). In trials it lowered systolic blood pressure by several mmHg, more when combined with salt reduction, and it also helps weight control, blood lipids and diabetes risk. It is recommended for people with high blood pressure and for the general public to prevent it."),
    ("S2", "Part II, question 2. Explain food records (food diary) and write at least two advantages and two disadvantages. (5 marks)", 5,
     [("Explanation: the person (or a carer) records all foods and drinks, with amounts (weighed or household measures), as they are eaten, usually for 3-7 days including a weekend day", 2),
      ("Advantages (any two): does not rely on memory; detailed intake, meals, timing and methods of cooking; weighed records are accurate; can show day-to-day variation; no interviewer bias", 1.5),
      ("Disadvantages (any two): needs literate, motivated people; burden causes under-reporting or change in usual diet; takes time to code and analyse; not for children, elderly or illiterate people without help", 1.5)],
     """A food record (food diary) is a prospective method in which the person writes down every food and drink consumed, with the amount (weighed on a scale, or in household measures such as cups and spoons) at the time of eating, usually for 3 to 7 days including at least one weekend day.
Advantages: 1. It does not depend on memory, so it is less affected by recall error. 2. It gives detailed information on amounts, meal timing, cooking methods and brands, and several days show day-to-day variation (so it can estimate usual intake). 3. Weighed records are among the most accurate methods.
Disadvantages: 1. It needs a literate, motivated and trained person, so it is unsuitable for illiterate people, young children and the elderly without help. 2. Recording is a burden, so people eat less, choose simpler foods or under-report, which changes the usual diet. 3. It is costly and slow to code and analyse."""),
    ("S3", "Part II, question 3. Explain the food frequency questionnaire (FFQ) and write at least two advantages and two disadvantages. (5 marks)", 5,
     [("Explanation: a list of foods/ food groups; the person says how often each is eaten (per day, week, month, year) over a past period; may be qualitative or semi-quantitative (portion sizes); suited to long-term usual intake and diet-disease studies", 2),
      ("Advantages (any two): quick, cheap, easy to give to large groups; self-administered; reflects usual long-term intake; low respondent burden; ranks people by intake", 1.5),
      ("Disadvantages (any two): relies on memory and perception of portion size; fixed food list may miss foods and must be adapted to the culture; less accurate for absolute amounts; over- or under-reporting; must be validated", 1.5)],
     """A food frequency questionnaire (FFQ) is a list of foods or food groups on which the person reports how often each is usually eaten (per day, week, month or year) over a stated period such as the past month or year. It may be qualitative (frequency only) or semi-quantitative (with standard portion sizes), and it is mainly used to describe usual long-term diet and to link diet with disease in large studies.
Advantages: 1. It is quick, cheap and easy to give to large numbers of people, and can be self-administered or machine-read. 2. It reflects usual intake over a long period, not just a few days, and ranks people by intake. 3. It places a small burden on the respondent.
Disadvantages: 1. It depends on memory and on the person's judgement of portion sizes. 2. The food list is fixed, so foods may be missed and the list must be adapted to local foods and validated. 3. It gives less accurate absolute amounts of energy and nutrients, with over- or under-reporting."""),
    ("S4", "Part II, question 4. Explain the 24-hour dietary recall and write at least two advantages and two disadvantages. (5 marks)", 5,
     [("Explanation: a trained interviewer asks the person to recall all foods and drinks consumed in the previous 24 hours (or previous day), with amounts, using probes, food models/ cups/ photographs; repeated on several days for usual intake", 2),
      ("Advantages (any two): quick (20-30 min); low burden; suitable for illiterate people; does not change the diet because it is retrospective; cheap; good for group averages", 1.5),
      ("Disadvantages (any two): depends on memory and honesty; one day does not show usual intake (day-to-day variation); portion size errors; needs a trained interviewer; under-reporting (obese) and omission of snacks", 1.5)],
     """The 24-hour dietary recall is a retrospective interview in which a trained interviewer asks the person to recall everything eaten and drunk in the previous 24 hours (or the previous day), including the time, amount, preparation and brand, using probing questions, household measures, food models or photographs. It is repeated on different days, including a weekend, to estimate usual intake.
Advantages: 1. It is quick (20-30 minutes) and cheap, and the respondent burden is low. 2. It can be used with illiterate people and does not alter the usual diet, because the eating has already taken place. 3. It gives detailed intake data and a good estimate of the average intake of a group.
Disadvantages: 1. It depends on memory and honesty, with omission of snacks and under-reporting. 2. One day does not show usual intake because of day-to-day variation, so repeated recalls are needed. 3. Estimating portion sizes is difficult and a trained interviewer is needed."""),
]
for i, (k, s, mk, kp, mod) in enumerate(SA):
    Q.append(dict(key=k, real=True, type="short_answer", marks=mk, topic=T, group="me-technical-3-nutri2015-part2", pos=i + 1,
                  stem=s, key_points=kp, model=mod))
C1 = """Question 1: Pulmonary tuberculosis in a young vegetarian nun
Nim Dem is a 22-year-old nun diagnosed with pulmonary TB. She is a vegetarian: she does not eat any meat but eats eggs and dairy products. She weighs 45 kg and is 154 cm tall. She is on anti-TB drugs and comes for a weekly follow-up at your clinic for dietary consultation."""
C2 = """Question 2: Poorly controlled type 2 diabetes
Mrs Phum Maya is a 60-year-old woman with known type 2 diabetes for the last 8 years. She has not had a medical check-up for the last 6 months. She is now admitted to the medical ward with fatigue, blurred vision, urinary incontinence and bouts of giddiness. Her laboratory results: fasting blood glucose 200 mg/dl, post-prandial glucose 400 mg/dl, HbA1c 8%, serum cholesterol 214 mg/dl and triglyceride 275 mg/dl. Her weight is 80 kg and height 160 cm. She says she did not come for follow-up because she was always told to reduce weight and stop eating sweets and fats, and she could not comply."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("nutri2015", 1, T, C1, items=[
    it("a) Calculate and interpret her nutritional status.", 1.5,
       [("BMI = 45 / (1.54 x 1.54) = 45 / 2.37 = 19.0 kg/m2", 0.75),
        ("Interpretation: normal range (18.5-24.9) but at the low end; with active TB she is at risk of undernutrition, so monitor weight (and MUAC)", 0.75)],
       "BMI = weight (kg) / height (m)^2 = 45 / (1.54 x 1.54) = 45 / 2.37 = 19.0 kg/m2. By the WHO adult cut-offs (< 18.5 underweight, 18.5-24.9 normal, 25-29.9 overweight, 30 or more obese) she is in the normal range, but at the lower end; TB raises energy needs and causes weight loss, so she is at high risk of becoming underweight. Her usual weight and recent weight loss should be asked, and her weight, BMI and mid-upper-arm circumference followed at each visit."),
    it("b) What type of dietary guidance will you offer Nim Dem?", 2.5,
       [("Energy- and protein-rich balanced diet (about 35-40 kcal/kg, protein 1.2-1.5 g/kg) in small frequent meals; lacto-ovo foods, pulses, soy, nuts as protein sources", 1),
        ("Micronutrient-rich foods (green leafy vegetables, fruit, vitamin C with iron foods), adequate fluids; vitamin B6 with isoniazid; supplements as prescribed", 0.75),
        ("Advice on drug side effects, taking drugs, food hygiene, avoiding alcohol/ tobacco, rest/ light activity; counselling, family support, weekly follow-up", 0.75)],
       "1. A high-energy, high-protein, balanced diet: about 35-40 kcal/kg a day (about 1600-1800 kcal) and 1.2-1.5 g protein/kg (about 55-70 g), to prevent wasting and help healing.\n2. Because she eats no meat, protein should come from eggs, milk, curd, cheese, pulses, soybean and nuts, combining cereals and pulses.\n3. Small, frequent meals and snacks if her appetite is poor; add milk powder, eggs or oil to porridge and soups.\n4. Micronutrient-rich foods: green leafy vegetables, orange and yellow vegetables and fruit, vitamin C foods with iron-rich foods; dairy for calcium; iron, vitamin B12 and zinc need attention in a vegetarian diet.\n5. Vitamin B6 (pyridoxine) is given with isoniazid to prevent neuropathy; other supplements only as prescribed.\n6. Explain the importance of taking all TB drugs regularly, managing side effects (nausea, loss of appetite - take as advised, small meals), safe food and water, no alcohol or tobacco, and rest. Counselling and family or community support, with weekly follow-up."),
    it("c) Plan a one-day meal for Nim Dem that would at least meet the average daily requirement of all nutrients.", 7.5,
       [("Energy and protein target stated (about 1800-2000 kcal, 55-75 g protein) and meals planned across the day (early tea, breakfast, mid-morning, lunch, evening, dinner)", 2),
        ("Food groups: cereals (red rice, chapati), pulses/ dal, milk/ curd/ cheese, egg, vegetables including green leafy, fruit, nuts/ soybean, oil: with amounts", 3),
        ("Nutrient adequacy checked: protein, iron (dal, leafy vegetables + vitamin C), calcium (milk, cheese), vitamin A (orange fruit, greens), vitamin B12 (milk, egg); approximate totals; local foods and acceptable to a vegetarian", 2.5)],
       """Target: about 1800-2000 kcal and 55-75 g protein (lacto-ovo vegetarian, local foods). Approximate one-day plan:
Early morning: milk tea (100 mL milk, 1 tsp sugar) - 85 kcal, 3 g protein.
Breakfast: 2 chapati (200 kcal, 6 g), 1 egg omelette in 1 tsp oil (125 kcal, 6.5 g), 1 cup stir-fried vegetables (60 kcal, 2 g).
Mid-morning: 1 banana and 15 g roasted soybean (155 kcal, 6.5 g).
Lunch: 1 cup red rice (200 kcal, 4 g), 1/2 cup dal (115 kcal, 8 g), 1/2 cup vegetables with 20 g cheese (110 kcal, 5 g), 1/2 cup cooked green leafy vegetables (40 kcal, 3 g), 3/4 cup curd (75 kcal, 4 g).
Evening: milk tea (85 kcal, 3 g) with 1 boiled potato or maize cob (80 kcal, 2 g).
Dinner: 1 cup red rice (200 kcal, 4 g), 40 g paneer with vegetables (160 kcal, 8 g), 1/2 cup dal (115 kcal, 8 g), 1 fruit such as apple or orange (55 kcal). 
Total about 1850 kcal and 75 g protein (cooking oil about 3 teaspoons for the day is included approximately). Dal, leafy greens and soybean give iron (taken with the vitamin C of fruit and vegetables); milk, curd and cheese give calcium and vitamin B12; egg gives B12 and zinc; orange and green vegetables give vitamin A. If appetite is poor, split the plan into 6 small meals. (Values are approximate, from standard food composition tables.)"""),
    it("d) Nim Dem is at risk of developing deficiency of which micronutrients?", 1,
       [("Any four: vitamin B6 (isoniazid), vitamin B12 (vegetarian), iron, zinc, vitamin D, vitamin A, calcium, selenium", 1)],
       "She is at risk of deficiency of vitamin B6 (pyridoxine) because isoniazid blocks it, vitamin B12 and iron and zinc (vegetarian diet with phytates, and TB itself), vitamin D (TB, little sun in a monastery and rifampicin effect), vitamin A and calcium. People starting TB treatment often have low vitamins A, D and E and low iron, zinc and selenium (WHO)."),
    it("e) How would you monitor nutrition adequacy for Nim Dem?", 2.5,
       [("Anthropometry: weight at every weekly visit, BMI, MUAC; target gain of about 0.5 kg a week/ no loss", 1),
        ("Diet: 24-hour recall or food diary, appetite, meal pattern, intake against the plan", 0.5),
        ("Clinical and laboratory: signs of deficiency, haemoglobin, albumin where available, drug side effects (nausea, jaundice, neuropathy), TB treatment response and adherence", 1)],
       "Weekly at each visit: (1) Anthropometry - body weight (the key indicator; a loss or no gain in a month is a warning sign), BMI and MUAC; (2) Dietary intake - a 24-hour recall or food diary checked against the plan, appetite, vomiting or nausea; (3) Clinical - signs of anaemia and vitamin deficiencies (pallor, glossitis, cheilosis, numbness of feet), general condition, side effects of drugs; (4) Laboratory when available - haemoglobin, serum albumin, liver function; (5) TB treatment progress - sputum conversion, adherence. Revise the diet according to the findings."),
    it("f) Malnutrition has a multifactorial aetiology. Explain the causes of malnutrition in the developing world using the conceptual framework for malnutrition (UNICEF/ FAO), with a focus on the relationship between nutrition and infection.", 10,
       [("Framework: immediate causes - inadequate dietary intake and disease; underlying causes - household food insecurity, inadequate maternal and child care, unhealthy environment and poor health services; basic causes - resources, economic, political and social structure, poverty", 4),
        ("Nutrition-infection cycle: infection lowers appetite, increases losses (diarrhoea, vomiting), reduces absorption, raises metabolic needs, nutrient losses; malnutrition weakens immunity, so infections are more frequent, longer and more severe", 4),
        ("Example and breaking the cycle: diarrhoea, measles, TB, worms, HIV; interventions - breastfeeding, immunisation, ORS/ zinc, deworming, WASH, food security, education, health services", 2)],
       """The conceptual framework of the causes of malnutrition (UNICEF 1990, used by FAO and WHO) has three levels.
1. Immediate causes: inadequate dietary intake (too little food or poor quality) and disease (infection). They affect each other.
2. Underlying causes: household food insecurity (poor access to enough, safe, nutritious food); inadequate maternal and child care and feeding practices; unhealthy household environment (unsafe water, poor sanitation and hygiene) and inadequate health services.
3. Basic causes: the way resources are controlled - economic, political, social and cultural structures, poverty, low education, inequality, conflict and climate - which decide the underlying causes.
Nutrition and infection: they form a vicious cycle. Infection reduces appetite and food intake, causes vomiting and diarrhoea that lose nutrients, impairs absorption, raises metabolic needs (fever) and causes nutrient losses, so it leads to malnutrition. Malnutrition weakens immunity and the gut barrier, so infections become more frequent, longer and more severe. Examples: diarrhoea, measles, pneumonia, worms, tuberculosis (as in Nim Dem, where TB causes wasting and undernutrition increases the risk of TB).
Breaking the cycle: promote breastfeeding and complementary feeding, immunisation, ORS and zinc for diarrhoea, deworming, vitamin A, clean water, sanitation and hand washing, treatment of infections, food security and nutrition education, and action on poverty and women's education."""),
])
Q += case("nutri2015", 2, T, C2, items=[
    it("a) If Mrs Phum Maya had come to the hospital for the first time, how would you have known that she was diabetic? Describe the diagnostic procedure for diabetes.", 5,
       [("Clinical suspicion: symptoms (polyuria, polydipsia, polyphagia, weight loss, fatigue, blurred vision, slow healing, infections) and risk factors (age, obesity, family history)", 1.5),
        ("Tests (WHO/ADA): fasting plasma glucose 126 mg/dl or more (after 8 h fast); 2-h OGTT (75 g) 200 mg/dl or more; HbA1c 6.5% or more; random glucose 200 mg/dl or more with symptoms", 2.5),
        ("Confirm by repeating on another day unless clear symptoms; prediabetes ranges; her values (FBG 200, PPBS 400, HbA1c 8%) are diabetic", 1)],
       "Suspect diabetes from symptoms (polyuria, polydipsia, polyphagia, unexplained weight loss, fatigue, blurred vision, recurrent infections, slow-healing wounds) and risk factors (age over 45, overweight, family history, inactivity, gestational diabetes). Diagnostic tests (WHO/ADA): (1) fasting plasma glucose 126 mg/dl (7.0 mmol/L) or more after at least 8 hours without food; (2) 2-hour plasma glucose 200 mg/dl (11.1 mmol/L) or more in an oral glucose tolerance test with 75 g glucose; (3) HbA1c 6.5% or more; (4) random plasma glucose 200 mg/dl or more with classic symptoms. Without clear symptoms, a positive result is confirmed by repeating on another day. Prediabetes: FPG 100-125 mg/dl or HbA1c 5.7-6.4%. Mrs Maya's values (fasting 200, post-prandial 400, HbA1c 8%) are all in the diabetic range."),
    it("b) Plan a meal taking into consideration her diabetes, overweight and raised blood lipids.", 7.5,
       [("Her needs: BMI 80/1.6^2 = 31.3 (obese); reduce weight - about 1400-1500 kcal (20-25 kcal/kg of ideal weight 60 kg); carbohydrate about 50-55% (complex, low GI), protein about 1 g/kg ideal weight (60 g), fat under 30% (saturated < 7%), fibre 25-30 g, low salt", 3),
        ("Meal pattern: 3 meals and 2-3 small snacks at fixed times; sample foods with amounts - cereal 5 exchanges, pulses 2, skimmed milk 2, vegetables 3 or more, fruit 2, egg/ fish 2, oil 5 tsp", 3),
        ("Avoid sugar, sweets, juices, refined cereals, fried and fatty foods, butter, red meat; use whole grains, leafy vegetables, pulses, fish, nuts in small amounts", 1.5)],
       """Her BMI is 80 / 1.6^2 = 31.3 (obese) and ideal weight is about 60 kg. Aim: weight loss, glucose and lipid control. Prescription: about 1400-1500 kcal (20-25 kcal/kg ideal weight); carbohydrate about 55% (mainly complex, high fibre, low glycaemic index), protein about 17% (about 60 g, 1 g/kg ideal weight), fat about 25% (saturated fat under 7%, no trans fat), fibre 25-30 g, salt below 5 g.
Exchange plan: cereals 5 (red rice, whole wheat or buckwheat; one exchange = 30 g raw grain), pulses 2, skimmed milk or curd 2 cups, vegetables 3 or more (green leafy and others, free), fruit 2 (apple, orange, guava; no juice), egg or fish 2, oil 5 teaspoons.
Sample day: Breakfast: 1 cup oatmeal or 2 chapati, 1 egg, vegetables, tea without sugar. Mid-morning: 1 apple. Lunch: 1 cup cooked red rice, 1 cup dal, 2 cups vegetables/ salad, 1/2 cup curd. Evening: skimmed-milk tea, roasted soybean 15 g. Dinner: 1 cup cooked rice or 2 chapati, fish or egg or paneer curry, 1 cup vegetables, 1 small fruit. Eat at regular times and do not skip meals.
Avoid: sugar, sweets, jams, sweet drinks and fruit juices, refined flour and white bread, fried and oily foods (pakoda, puri), butter, ghee, cheese in excess, fatty red meat, organ meats, processed food and salty foods. Add 30 minutes of walking daily."""),
    it("c) What are the probable symptoms she would experience with her current level of laboratory findings?", 2.5,
       [("Hyperglycaemic symptoms: polyuria (and incontinence), polydipsia, polyphagia, fatigue/ weakness, blurred vision", 1.5),
        ("Others: weight loss, dry skin, itching, recurrent infections (urinary, skin, fungal), slow wound healing, numbness/ tingling, giddiness from dehydration; high lipids usually silent", 1)],
       "With fasting glucose 200 and post-meal 400 mg/dl: frequent urination (polyuria, with urgency or incontinence), excessive thirst (polydipsia), increased hunger (polyphagia), fatigue and weakness, blurred vision, dry mouth and dry itchy skin, giddiness from dehydration, recurrent urinary, skin and fungal infections, slow wound healing and tingling or numbness of the feet. Raised cholesterol and triglyceride cause no symptoms but increase the risk of heart disease and stroke."),
    it("d) What can you infer from her HbA1c level?", 1.5,
       [("HbA1c 8% = average blood glucose about 180 mg/dl over the past 2-3 months (about 10 mmol/L): poor long-term control (target below 7%)", 1),
        ("Higher risk of complications; needs treatment review, diet, drugs, monitoring", 0.5)],
       "HbA1c reflects the average blood glucose over the past 2-3 months. 8% corresponds to an average glucose of about 180 mg/dl (10 mmol/L), well above the usual target of below 7%, so her diabetes has been poorly controlled for months. It shows poor adherence and puts her at high risk of microvascular and macrovascular complications. Her treatment, diet and monitoring need to be reviewed."),
    it("e) Write at least five complications of diabetes. Identify some of the complications from Mrs Phum Maya's history.", 2.5,
       [("Five complications: retinopathy, nephropathy, neuropathy, coronary heart disease/ stroke, peripheral vascular disease/ diabetic foot, infections, DKA/ hyperosmolar state, hypoglycaemia", 1.5),
        ("Her history: blurred vision (retinopathy or cataract), urinary incontinence (autonomic neuropathy/ neurogenic bladder), giddiness (neuropathy/ hypotension/ hypoglycaemia), fatigue (anaemia/ kidney disease); dyslipidaemia and obesity raise cardiovascular risk", 1)],
       "Complications: diabetic retinopathy (and cataract), nephropathy (kidney failure), peripheral and autonomic neuropathy, coronary heart disease, stroke, peripheral arterial disease with foot ulcers and amputation, recurrent infections, and acute complications - diabetic ketoacidosis, hyperosmolar state and hypoglycaemia. In Mrs Maya: blurred vision suggests retinopathy (or cataract), urinary incontinence may be from autonomic neuropathy (bladder), giddiness may be from neuropathy, dehydration or low blood pressure, and fatigue may reflect anaemia or early kidney disease. Her raised cholesterol and triglycerides plus obesity put her at high risk of heart disease and stroke."),
    it("f) What are the main causes of type 2 diabetes?", 2.5,
       [("Insulin resistance with relative insulin deficiency (beta-cell failure)", 1),
        ("Risk factors: obesity (central), physical inactivity, unhealthy diet, age, family history/ genetics, gestational diabetes, PCOS, hypertension, smoking, ethnicity", 1.5)],
       "Type 2 diabetes results from insulin resistance (muscle, liver and fat cells respond poorly to insulin) combined with a relative lack of insulin because the pancreatic beta cells cannot compensate. Contributing causes and risk factors: overweight and obesity (especially abdominal), physical inactivity, an unhealthy diet high in refined carbohydrate, sugar and fat, increasing age, family history and genetic factors, previous gestational diabetes, polycystic ovary syndrome, hypertension and dyslipidaemia, smoking and some ethnic groups."),
    it("g) Outline a strategy to create awareness about diabetes for the promotion of health and wellness in the community.", 3.5,
       [("Objective and target groups: raise knowledge about risk factors, early symptoms, screening, healthy diet and exercise; community, schools, workplaces, monasteries", 1),
        ("Activities: IEC/ BCC messages through media, health talks, village health workers, screening camps, school programmes, walking groups; ministry and local government partners; use local foods/ language", 1.5),
        ("Partners and evaluation: MoH, schools, dzongkhag/ gewog, religious institutions, VHWs, media; indicators - people screened, knowledge, behaviour; follow-up", 1)],
       "Objective: increase community knowledge of diabetes risk factors, symptoms, prevention and early screening, and encourage healthy diet and physical activity. Target groups: adults over 30, those with family history or overweight, schools, workplaces, monastic institutions and the general public. Activities: (1) mass media, social media and posters in local languages; (2) health talks and demonstrations of healthy local meals by health workers and village health workers; (3) screening camps (blood glucose, BMI, blood pressure) with referral; (4) school health programmes and healthy canteens; (5) community walking and exercise groups, healthy workplace and monastery policies; (6) support groups for people with diabetes and counselling on diet, foot care and medication. Partners: Ministry of Health, Ministry of Education, local governments, religious institutions, VHWs, media and civil society. Evaluation: number screened, knowledge and behaviour surveys, new cases detected early and control rates."),
])
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (6 questions)", "type": "short_answer", "count": 1, "marks_each": 20, "answer_any": None},
    {"title": "Section B: Two compulsory case questions", "type": "passage", "count": 2, "marks_each": 25, "answer_any": None},
]
