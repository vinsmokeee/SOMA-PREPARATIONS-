"""ME Technical Paper III (Subject Specialisation Paper), Nutrition and Dietetics, BCSE 2016 (2 October 2016) - real paper
(PDF sent by the founder). Re-laid to the 2025 layout (the latest): 30 MCQs; Part II short answers as one 20-mark set;
Section B two compulsory case questions x 25. It is ADDED to the pattern.
Re-layout: the 2016 paper had 4 short answers x 5 = 20 marks, kept as the one 20-mark Part II set; short answer 1
(necrosis, dysphagia: 2.5 + 2.5) is split into one item per part, as in the 2018 module. Section B had Case 1 OR Case 2
x 50; both cases are kept as the two compulsory questions, each re-marked from 50 to 25 by halving: Case 1
5/5/5/5/10/5/10/5 -> 2.5/2.5/2.5/2.5/5/2.5/5/2.5; Case 2 2/15/5/20/8 -> 1/7.5/2.5/10/4.
Repeats (dropped, not padded): MCQ 25 ('In a normal diet, the total fat intake should be') is the same question as 2018
MCQ 27 ('What percentage of calories should come from fat?'); its options (20-30% and 15-25%) also both sit inside the
WHO 15-30% range. Part I therefore has 29 MCQs (21 real + 8 new).
Similar topics kept as different questions: MCQ 9 (protein % of an 1800 kcal diet with 90 g) beside 2018 MCQ 13 (2000
kcal with 40 g) - different numbers; MCQ 10 ('cholesterol free') beside 2018 MCQ 6 ('sugar free'); MCQ 13 (gluten-free
diet for coeliac disease) beside 2025 MCQ 5 (asked the other way round); MCQ 15 (glossitis = name of the sign) beside
live 'angular stomatitis and glossitis are symptoms of deficiency of'; MCQ 16 (gastrin) beside 2018 MCQ 7 (CCK); MCQ 22
(kwashiorkor case) beside live kwashiorkor feature/biochemistry MCQs; Case 2 Q1 (WHO sodium/salt) beside a live MCQ on
the WHO salt limit (case question, also asks the sodium content).
Replaced by new MCQs (marked new): 5 (hyperosmolar solution = peritoneal dialysis, but 'filtering the blood
artificially' = haemodialysis: two defensible keys), 11 (high-protein diet g/kg - textbooks differ between 1.2-1.5 and
1.5-2.0; no standard definition found: web check, 'High-protein diet', https://en.wikipedia.org/wiki/High-protein_diet),
14 (yellow carotenoid of tomato, papaya, mango - tomatoes are red from lycopene, mango/papaya yellow-orange from
beta-carotene; no single key), 17 (avoid dried beans and lentils for high uric acid - out of date: current gout advice
does not restrict purine-rich vegetables and pulses), 23 (weaning 'false' statement - the intended key b agrees with
current WHO advice not to give fruit juice, so no option is clearly false), 26 (BMIS 2010 underweight: the survey
reports 12.7%, which is not among the options - NSB, 'Bhutan Multiple Indicator Survey 2010',
https://aidsdatahub.org/sites/default/files/resource/bhutan-mics-2010.pdf), 27 (high RBC with very low haemoglobin
does not fit any listed anaemia; 'MCVC' is garbled), 30 (NNS 2015 anaemia in children 6-59 months - published figures
are 42% (Campbell et al., Matern Child Nutr 2018, https://pmc.ncbi.nlm.nih.gov/articles/PMC6948218) and 'over 44%'
(MoH/UNICEF), none clearly matching the options).
MCQ keys checked: 3 (clear liquid diet described as residue-free, non-irritating, non-stimulating), 10 (US FDA 21 CFR
101.62: 'cholesterol free' = less than 2 mg per serving), 21 (sorbitol about 2.6 kcal/g vs 4 kcal/g for glucose).
MCQ tidy-ups: 6 organism names spelt correctly; 9 '1800 kcal', '90 g'; 19 'weight-for-height'; 22 'paediatric'.
Case 1 lab units: the paper prints potassium 8.8, sodium 135 and chloride 96 in 'mg/dl'; these values only make sense
in mEq/L (8.8 mg/dL potassium would be about 2.3 mmol/L, LOW, while Q8 asks about high potassium), so they are written
as mEq/L; RBC 3 million/uL and haematocrit 30% are written with units. Flag for the expert.
Case 2: the passage's figure (average salt intake 9 g per person per day, WHO STEPS survey Bhutan 2014) is confirmed:
secondary analysis of the STEPS 2014 survey, BMC Public Health 2017, https://link.springer.com/10.1186/s12889-017-4989-x
(the 2019 STEPS survey estimated 8.3 g/day by a different method). WHO: less than 2 g sodium (5 g salt) per day.
Flag for the expert: Case 1 is calculated with IBW 67 kg (BMI 22 method; Tannhauser (height - 100) - 10% gives 67.5 kg),
energy 27.5 kcal/kg IBW = 1850 kcal, protein 0.6 g/kg IBW = 40 g, fluid = urine output + 500 mL = 1400 mL; Cockcroft-
Gault with actual weight gives about 9 mL/min (stage 5). With eGFR about 9 and potassium 8.8 the patient would in
practice need urgent dialysis (then protein 1.0-1.2 g/kg) - the model answer says so.
No figures.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2016, batch 1"
GROUP_TAG = "nutri2016"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "nutrition-dietetics"
ADDS_TO_PAPER = True  # 2025 is the latest Nutrition paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2016 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Nutrition and Dietetics"

MCQ = r"""[
{
"n": 1,
"stem": "Non-digestible food products that stimulate the growth of symbiotic bacterial species, already in the colon, that improves the health of the host are called",
"opts": [
"Probiotics",
"Prebiotics",
"Antibiotics",
"Nitrogenous wastes"
]
},
{
"n": 2,
"stem": "Which of the following vegetarian diet, allows the use of egg(s) in their diet?",
"opts": [
"VEGAN diet",
"Lacto-vegetarian diet",
"Ovo-Vegetarian Diet",
"Zen Macrobiotic Diet"
]
},
{
"n": 3,
"stem": "This diet is also known as non-residue diet, the foods allowed, leaves no residue in the gastrointestinal tract. Therefore it is non-distending, non-irritating, and non-stimulating to peristaltic action.",
"opts": [
"Soft Diet",
"Bland Diet",
"Full Liquid Diet",
"Clear Liquid Diet"
]
},
{
"n": 4,
"stem": "The deficiency of this nutrient is associated with impaired immune function, anorexia, dysgeusia, delayed wound healing and pressure sores.",
"opts": [
"Zinc",
"Calcium",
"Folic Acid",
"Ascorbic Acid"
]
},
{
"n": 5,
"stem": "Process of removing excess fluid and metabolic waste products from the body by filtering the blood artificially using a hyperosmolar solution is termed as",
"opts": [
"Osmosis",
"Diffusion",
"Hemodialysis",
"Peritoneal Dialysis"
]
},
{
"n": 6,
"stem": "Characterized by hematuria, edema, proteinuria, hypertension and immune complex, glomerulonephritis is caused by",
"opts": [
"Salmonellatyphosa",
"Entamoebahystolytica",
"Streptococcal infection",
"Myobacterium tuberculosis"
]
},
{
"n": 7,
"stem": "Which of the following is not a soluble fiber?",
"opts": [
"Gums",
"Pectin",
"Cellulose",
"Mucilages"
]
},
{
"n": 8,
"stem": "Originally known as the “antisterility vitamin,” it is known for its antioxidative properties. It also appears to be important for the development and maintenance of nerve and muscle function.",
"opts": [
"Thiamine",
"Vitamin D",
"Vitamin E",
"Ascorbic acid"
]
},
{
"n": 9,
"stem": "In a 1800 kCal diet, 90g was allotted for Protein alone. Thus, what percentage of the total energy makes up the protein distribution?",
"opts": [
"15%",
"20%",
"10%",
"25%"
]
},
{
"n": 10,
"stem": "If a product is said to be “Cholesterol Free”. It contains how much cholesterol?",
"opts": [
"None",
"Less than 0.5g",
"less than 2 mg",
"less than 5 mg"
]
},
{
"n": 11,
"stem": "A high protein diet is an allowance of food and drinks which provides______ protein per kg Body Weight",
"opts": [
"1.2-1.5 g",
"1.5g-2.0g",
"0.8-1.0g",
"0.5-0.8g"
]
},
{
"n": 12,
"stem": "It is a potentially life-threatening complication seen in Type 1 DM. It occurs when blood glucose cannot get into the body cells or when not enough insulin is available to utilize glucose.",
"opts": [
"Diabetic Nephropathy",
"Diabetic Retinopathy",
"Diabetic Neuropathy",
"Diabetic Ketoacidosis"
]
},
{
"n": 13,
"stem": "This type of diet is given to those patients suffering from Celiac Disease, wherein wheat, oats, rye, barley and cereals containing these are eliminated.",
"opts": [
"Ketogenic Diet",
"Gluten-free Diet",
"Acid-ASH Diet",
"Mediterranean Diet"
]
},
{
"n": 14,
"stem": "A phytochemical; one of the carotenoids that gives yellow colouring to certain fruits such as tomatoes, papaya and mango is",
"opts": [
"Lutein",
"Lycopene",
"Glutathione",
"Beta-carotene"
]
},
{
"n": 15,
"stem": "Inflammation of the tongue, maybe a symptom of a gastrointestinal disorder or a nutritional deficiency (deficiencies in niacin, riboflavin, vitamin B12, folic acid or iron).",
"opts": [
"Pellagra",
"Glossitis",
"Cheilosis",
"Gingivitis"
]
},
{
"n": 16,
"stem": "Hormone that is secreted by the pyloric mucosa that stimulates hydrochloric acid secretion by the parietal cells.",
"opts": [
"Gastrin",
"Pepsin",
"Insulin",
"Thyroxine"
]
},
{
"n": 17,
"stem": "In the OPD (out-patient clinic), say a patient with an abnormally high uric acid level has come to seek dietary advice. Which of the following food items would you tell the patient to avoid?",
"opts": [
"Dried beans & lentils",
"Green leafy vegetables",
"Rice& rice alternatives",
"Fruits (eg. Banana, apple, mango etc)"
]
},
{
"n": 18,
"stem": "Artificially created form of fat that occurs when an unsaturated fat is hydrogenated, a process that makes the fat solid and spreadable.",
"opts": [
"Trans Fats",
"Saturated Fatty Acids",
"Polyunsaturated Fatty Acids",
"Monounsaturated Fatty Acids"
]
},
{
"n": 19,
"stem": "This is one of the interpretation of growth problems in children, indicated by low weight- for-height and is often termed as acute malnutrition.",
"opts": [
"Obesity",
"Stunting",
"Wasting",
"Low birth weight"
]
},
{
"n": 20,
"stem": "The process that explains the swelling and increase in viscosity of the starch molecule due to absorption of water on heating is",
"opts": [
"Osmosis",
"Diffusion",
"Imbibition",
"Gelatinization"
]
},
{
"n": 21,
"stem": "A sugar alcohol found in fruits and is poorly digested yielding about half as much calories as glucose.",
"opts": [
"Sorbitol",
"Inositol",
"Maltitol",
"Mannitol"
]
},
{
"n": 22,
"stem": "A 3-year-old baby girl with a body weight of 7 kg is referred to the Pediatric Ward in your respective hospital. The child has oedema on her face and lower limbs and appears to have flaky paint appearance with sparse, soft and thin hair. The child is also suffering from loose bowel motion, anemia and has bleeding gums. What is the child suffering from?",
"opts": [
"Marasmus",
"Kwashiorkor",
"Underweight",
"Failure to thrive"
]
},
{
"n": 23,
"stem": "Which of the following statement is false about weaning?",
"opts": [
"Breastmilk alone is not able to provide sufficient amount of all the nutrients needed to maintain growth after the first six months.",
"Breastmilk is a good source of vitamin C, thus supplementation with fruit juices is not needed.",
"Introduction of weaning food too late can lead to under nutrition and increased diarrheal morbidity.",
"Weaning begins from the moment supplementary food is started, continues till the child is taken off the breast completely."
]
},
{
"n": 24,
"stem": "This diet is a high fat, low carbohydrate and adequate protein diet. This diet is suggested for seizure control",
"opts": [
"Atkins diet",
"DASH diet",
"Kempner`s diet",
"Ketogenic diet"
]
},
{
"n": 25,
"stem": "In a normal diet, the total fat intake should be",
"opts": [
"10-15 % of total calories",
"20-30% of total calories",
"30-45% of total calories",
"15-25% of total calories"
]
},
{
"n": 26,
"stem": "According to the Bhutan Multiple Indicator Survey (BMIS) conducted in 2010, the figures for the children under the age of five who were found to be underweight is",
"opts": [
"37 %",
"4.3%",
"10.5%",
"15%"
]
},
{
"n": 27,
"stem": "A female student visits the clinic with chief complaints of weakness, dizziness, pale complexion and shortness of breath. Upon laboratory investigations, it has been noted that her RBC, MCV and MCVC are elevated, while hemoglobin is very low. What type of anemia is she suffering from?",
"opts": [
"Thalassemia",
"Pernicious Anemia",
"Sickle cell Anemia",
"Macrocytic Anemia"
]
},
{
"n": 28,
"stem": "Prescribing a proper and accurate progressive diet is very vital especially if the patient is bound for an operation or has already undergone operation (post op). Which of the following is the right progressive diet for a post-op?",
"opts": [
"NPO -Full Liquid – Bland - Normal Diet",
"Liquid Diet -Soft Diet -Low Protein – Normal Diet",
"NPO- Clear Liquid- Full Liquid- Soft Diet –Normal Diet",
"NPO- Soft Diet - Clear Liquid - Full Liquid – Normal Diet"
]
},
{
"n": 29,
"stem": "Inflammation of the gall bladder without infection is",
"opts": [
"Cholangitis",
"Cholecystitis",
"Cholecystolithiasis",
"Choledocolithiasis"
]
},
{
"n": 30,
"stem": "According to the National Nutrition Survey 2015, anemia prevalence in children (6 -59 months) is",
"opts": [
"43.5 %",
"40.5 %",
"42.8 %",
"43.8 %"
]
}
]"""

FIX = {
    6: {"opts": ["Salmonella typhi", "Entamoeba histolytica", "Streptococcal infection", "Mycobacterium tuberculosis"]},
    9: {"stem": "In an 1800 kcal diet, 90 g was allotted for protein alone. What percentage of the total energy makes up the protein distribution?"},
    19: {"stem": "This is one of the interpretations of growth problems in children, indicated by low weight-for-height and often termed acute malnutrition."},
    22: {"stem": "A 3-year-old girl with a body weight of 7 kg is referred to the paediatric ward of your hospital. The child has oedema on her face and lower limbs, a flaky-paint appearance of the skin and sparse, soft, thin hair. She also has loose bowel motions, anaemia and bleeding gums. What is the child suffering from?"},
}
KEY = {
    1: ("b", "Prebiotics are non-digestible food components (e.g. inulin, oligosaccharides) that feed beneficial colon bacteria; probiotics are the live bacteria themselves."),
    2: ("c", "Ovo-vegetarians eat eggs but no meat, fish or dairy; lacto-vegetarians eat dairy but no eggs; vegans eat no animal foods."),
    3: ("d", "The clear liquid diet (water, clear broth, strained juice, plain gelatin) leaves almost no residue, so it does not distend or stimulate the bowel."),
    4: ("a", "Zinc deficiency impairs immunity, taste (dysgeusia), appetite and wound healing."),
    6: ("c", "Post-streptococcal (immune-complex) glomerulonephritis follows group A streptococcal throat or skin infection."),
    7: ("c", "Cellulose is an insoluble fibre; gums, pectin and mucilages are soluble."),
    8: ("c", "Vitamin E (tocopherol, 'anti-sterility vitamin' in rats) is the main fat-soluble antioxidant and protects nerves and muscles."),
    9: ("b", "90 g x 4 kcal = 360 kcal; 360 / 1800 = 20%."),
    10: ("c", "'Cholesterol free' means less than 2 mg cholesterol per serving (US FDA labelling rule, 21 CFR 101.62)."),
    12: ("d", "Diabetic ketoacidosis: without insulin, cells cannot use glucose, fat is broken down and ketones cause acidosis."),
    13: ("b", "Coeliac disease is treated with a lifelong gluten-free diet (no wheat, barley, rye; oats only if uncontaminated)."),
    15: ("b", "Glossitis is inflammation of the tongue, seen in deficiencies of niacin, riboflavin, B12, folate and iron."),
    16: ("a", "Gastrin from G cells of the pyloric antrum stimulates HCl secretion by the parietal cells."),
    18: ("a", "Partial hydrogenation of unsaturated oils produces trans fats."),
    19: ("c", "Wasting = low weight-for-height (acute malnutrition); stunting = low height-for-age."),
    20: ("d", "Starch granules absorb water and swell on heating, thickening the mixture: gelatinisation."),
    21: ("a", "Sorbitol occurs in fruits (apples, pears, prunes), is slowly absorbed and gives about 2.6 kcal/g."),
    22: ("b", "Oedema, flaky-paint dermatosis and sparse, soft hair are signs of kwashiorkor."),
    24: ("d", "The ketogenic diet (high fat, very low carbohydrate, adequate protein) is used to control epilepsy."),
    28: ("c", "Post-operative diet progresses NPO -> clear liquid -> full liquid -> soft -> normal diet as tolerated."),
    29: ("b", "Cholecystitis is inflammation of the gallbladder; cholangitis is infection of the bile ducts."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "In peritoneal dialysis, waste products and excess fluid pass from the blood into the dialysis solution across the",
            ["Peritoneal membrane", "Artificial membrane of a dialyser", "Glomerular basement membrane", "Pleural membrane"], "a",
            "Peritoneal dialysis uses the patient's own peritoneum as the membrane; haemodialysis uses an artificial dialyser outside the body."),
    new_mcq(2, T, "The Recommended Dietary Allowance (RDA) of protein for a healthy adult is about",
            ["0.8 g per kg body weight per day", "0.4 g per kg body weight per day", "2.0 g per kg body weight per day", "3.0 g per kg body weight per day"], "a",
            "The adult protein RDA is about 0.8 g/kg/day (ICMR-NIN suggests about 0.83 g/kg); illness, burns and surgery need more."),
    new_mcq(3, T, "The carotenoid mainly responsible for the red colour of tomatoes and watermelon is",
            ["Lycopene", "Lutein", "Zeaxanthin", "Chlorophyll"], "a",
            "Lycopene is the red carotenoid of tomato and watermelon; lutein and zeaxanthin are yellow pigments; chlorophyll is not a carotenoid."),
    new_mcq(4, T, "A patient with gout and a high uric acid level should limit which food most, because it is very high in purines?",
            ["Organ meats such as liver and kidney", "Low-fat milk and curd", "Eggs", "Rice"], "a",
            "Organ meats, some seafood and meat extracts are very high in purines; low-fat dairy, eggs and cereals are suitable."),
    new_mcq(5, T, "According to WHO, complementary foods should be introduced, while breastfeeding continues, at the age of",
            ["6 months", "2 months", "4 months", "12 months"], "a",
            "WHO: exclusive breastfeeding for the first 6 months, then safe, adequate complementary foods with continued breastfeeding to 2 years or beyond."),
    new_mcq(6, T, "Under the WHO child growth standards, a child whose weight-for-age is below -2 SD of the median is classified as",
            ["Underweight", "Stunted", "Wasted", "Overweight"], "a",
            "Low weight-for-age = underweight; low height-for-age = stunting; low weight-for-height = wasting."),
    new_mcq(7, T, "Pernicious anaemia is a macrocytic (megaloblastic) anaemia caused by poor absorption of vitamin B12 due to lack of",
            ["Intrinsic factor", "Gastrin", "Bile salts", "Lactase"], "a",
            "Autoimmune loss of gastric parietal cells removes intrinsic factor, which B12 needs for absorption in the terminal ileum; treatment is B12 injections."),
    new_mcq(8, T, "Which of the following, taken with a meal, REDUCES the absorption of non-haem iron?",
            ["Tea (tannins)", "Orange juice", "Meat", "Fish"], "a",
            "Tannins in tea and coffee (and phytates, calcium) inhibit non-haem iron absorption; vitamin C and meat/fish enhance it."),
]
SA = [
    ("S1a", "Part II, question 1. Explain the following conditions:\n\na) Necrosis (2.5 marks)", 2.5,
     [("a) Definition: death of cells or tissue in a living body caused by injury (ischaemia, infection, toxins, trauma, burns), unregulated, with inflammation (unlike apoptosis)", 1.5),
      ("a) Types/ examples and relevance: coagulative (infarct), liquefactive (abscess, brain), caseous (TB), fat necrosis (pancreatitis), gangrene; pressure sores; raises energy/ protein needs, delays healing", 1)],
     "a) Necrosis is the death of cells or tissue in a living body after severe injury - loss of blood supply (ischaemia), infection, toxins, trauma, burns or pressure. Unlike apoptosis (programmed cell death), it is uncontrolled: cells swell and burst, releasing their contents and causing inflammation. Types include coagulative necrosis (myocardial infarction), liquefactive necrosis (abscess, brain infarct), caseous necrosis (tuberculosis), fat necrosis (acute pancreatitis) and gangrene (e.g. diabetic foot). In nutrition care, necrotic wounds and pressure sores increase protein and energy needs and need adequate protein, zinc and vitamin C for healing."),
    ("S1b", "Part II, question 1. Explain the following conditions:\n\nb) Dysphagia (2.5 marks)", 2.5,
     [("b) Definition: difficulty in swallowing; oropharyngeal (stroke, Parkinson's, head and neck cancer) or oesophageal (stricture, cancer, achalasia); signs - coughing/ choking, wet voice, food sticking, weight loss", 1.5),
      ("b) Risks and management: aspiration pneumonia, dehydration, malnutrition; swallow assessment (speech therapist), texture-modified diet and thickened fluids (IDDSI), upright posture, tube feeding if unsafe", 1)],
     "b) Dysphagia is difficulty in swallowing food or liquid. Oropharyngeal dysphagia (trouble starting a swallow) follows stroke, Parkinson's disease, dementia or head and neck cancer; oesophageal dysphagia (food sticking in the chest) is due to strictures, tumours or achalasia. Signs are coughing or choking while eating, a wet voice, drooling, food sticking and weight loss. Complications are aspiration pneumonia, dehydration and malnutrition. Management: a swallowing assessment, texture-modified foods and thickened fluids (IDDSI levels), sitting upright for meals, small mouthfuls and supervision, and nasogastric or PEG tube feeding when oral intake is unsafe or not enough."),
    ("S2", "Part II, question 2. What are some of the feeding problems faced by school children? (5 marks)", 5,
     [("Meal patterns: skipping breakfast, irregular meals, inadequate packed lunch/ school meals, long distances to school", 1.5),
      ("Food choices: fussy/ faddy eating, junk food, sweets and sugary drinks, low fruit and vegetable intake, influence of peers, advertising and screens", 1.5),
      ("Health-related: poor appetite from illness or worm infestation, dental caries, micronutrient deficiencies (iron, iodine, vitamin A), undernutrition (thinness, stunting) and overweight/ obesity, eating disorders in adolescents", 1.5),
      ("Others: food insecurity/ poverty, poor hygiene and food safety, lack of nutrition knowledge of parents", 0.5)],
     """1. Skipping breakfast and irregular meals - children leave early or walk long distances, so concentration and learning suffer.
2. Inadequate lunches - packed lunches or school meals that lack variety, protein, fruits and vegetables.
3. Faddy (fussy) eating and food dislikes, often refusing vegetables or pulses.
4. Frequent snacking on junk food - chips, instant noodles, sweets, biscuits and sugary drinks from shops near the school - encouraged by peers, advertising and screen time; this displaces nutritious food.
5. Poor appetite due to illness, worm infestation or emotional stress.
6. Dental caries from sweets, causing pain when eating.
7. Nutritional problems: thinness and stunting, iron-deficiency anaemia, iodine or vitamin A deficiency, and growing overweight and obesity; eating disorders and dieting among adolescent girls.
8. Food insecurity in poor households, poor hygiene and unsafe food (diarrhoea), and parents' limited knowledge of a balanced diet."""),
    ("S3", "Part II, question 3. Enumerate the non-pharmacological management of the feeding problems (of school children). (5 marks)", 5,
     [("Nutrition education for children, parents and teachers; regular meal pattern with a healthy breakfast; balanced packed lunches", 1.5),
      ("School measures: school feeding/ healthy school meals, healthy canteens, restricting junk food and sugary drinks near schools, school gardens, safe water and hand washing", 1.5),
      ("Feeding approach: variety, attractive small portions, involving children in preparing food, family meals, role modelling, no forcing/ rewarding with sweets, limit screen time, physical activity", 1.5),
      ("Follow-up: growth monitoring, counselling (eating disorders), dental hygiene, referral when needed", 0.5)],
     """1. Nutrition education for children, parents, cooks and teachers on a balanced diet, using local foods.
2. A regular meal pattern: a healthy breakfast every day, planned packed lunches and healthy snacks (fruits, boiled eggs, roasted maize or soybeans) instead of junk food.
3. School-based measures: nutritious school meals (school feeding programme), healthy canteen rules, limiting the sale of junk food and sugary drinks in and around schools, school agriculture/ kitchen gardens, safe drinking water and hand washing before meals.
4. Positive feeding practices: offer a variety of foods in small, attractive portions, involve children in choosing and preparing food, eat family meals together, parents as role models, avoid forcing food or using sweets as rewards, and introduce disliked foods repeatedly.
5. Lifestyle: limit screen time and encourage daily physical activity to improve appetite and prevent obesity.
6. Follow-up: regular growth monitoring (height, weight, BMI-for-age), dental hygiene, counselling for children with eating disorders or emotional problems, and referral to a dietitian or doctor when needed."""),
    ("S4", "Part II, question 4. What type of diet will you prescribe to a cancer patient? List some of the objectives of a cancer treatment diet. (5 marks)", 5,
     [("Diet: high-energy, high-protein, nutrient-dense diet (about 25-30 kcal/kg, protein 1.0-1.5 g/kg), small frequent meals, oral supplements; texture and content modified for symptoms (soft, bland, cold foods), food safety; tube/ parenteral feeding if intake inadequate", 2.5),
      ("Objectives: prevent or correct malnutrition and weight loss (cachexia), preserve lean body mass, help tolerate treatment (surgery, chemo, radiotherapy), manage side effects (nausea, mucositis, taste changes, diarrhoea), support immunity and healing, improve quality of life", 2.5)],
     """Diet: a high-energy, high-protein, nutrient-dense diet - about 25-30 kcal/kg/day and 1.0-1.5 g protein/kg/day (ESPEN) - given as small, frequent meals and snacks with fortified foods (milk powder, eggs, oil added to porridge and dal) and oral nutritional supplements. It is modified for symptoms: soft or liquid, bland, cool foods for mouth ulcers (mucositis); dry, starchy foods for nausea; low-fibre for diarrhoea; extra fluids; strict food hygiene when white cells are low. If intake stays inadequate, use tube feeding (or parenteral nutrition if the gut cannot be used).
Objectives:
1. Prevent or correct malnutrition and weight loss (cancer cachexia).
2. Preserve lean body mass and strength.
3. Help the patient tolerate treatment (surgery, chemotherapy, radiotherapy) with fewer interruptions.
4. Manage side effects such as nausea, vomiting, taste changes, mouth ulcers and diarrhoea.
5. Support immune function and wound healing, and reduce infection.
6. Improve quality of life and well-being."""),
]
for i, (k, s, mk, kp, mod) in enumerate(SA):
    Q.append(dict(key=k, real=True, type="short_answer", marks=mk, topic=T, group="me-technical-3-nutri2016-part2", pos=i + 1,
                  stem=s, key_points=kp, model=mod))
C1 = """Question 1: Kidney failure with uncontrolled diabetes
Mr Namgay Tshering, a 55-year-old contractor, was admitted on 22 August 2016 with fatigue, nausea, abdominal pain, headache and vomiting. Endoscopy last July was positive for H. pylori. He does not smoke or drink alcohol, but has a family history of diabetes and cardiovascular disease. He has a very poor appetite, usually prefers to eat instant noodles (koka) even at regular meals and often drinks a lot of fruit juice. He says he weighed about 65 kg six months ago; he now weighs 50 kg at 175 cm height. Physical examination shows a pale complexion and pedal oedema.
Laboratory results: CBC - RBC 3 million/µL, haematocrit 30%, haemoglobin 10 g/dL. RFT - urea 55 mg/dL, creatinine 6.5 mg/dL, potassium 8.8 mEq/L, sodium 135 mEq/L, chloride 96 mEq/L. BP 160/100 mmHg. Blood sugar - FBS 350 mg/dL, PPBS 300 mg/dL. Urine output 900 mL over 24 hours.
Reminders: physical activity (bed rest) = 27.5 kcal/kg; protein allowance = 0.6 g/kg. Round protein to the nearest 5 g and calories to the nearest 50 kcal."""
C2 = """Question 2: Salt reduction and non-communicable diseases
According to the World Health Organization (WHO), non-communicable diseases (NCDs) are the leading cause of death, accounting for more deaths than all other causes combined. NCDs hit low- and middle-income populations hardest, which carry nearly 80% of NCD deaths. To reduce the growing burden, WHO recommends reducing salt intake in the general population as a cost-effective strategy. A STEPS survey conducted by WHO in Bhutan reported an average salt intake of 9 g per person per day - an alarmingly high intake. Here, salt is the common name for sodium chloride."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("nutri2016", 1, T, C1, items=[
    it("1. What is the primary diagnosis of the patient?", 2.5,
       [("Chronic kidney disease stage 5 / end-stage kidney disease (creatinine 6.5, urea 55, eGFR about 9)", 1.5),
        ("Most likely diabetic nephropathy (uncontrolled diabetes, family history) with hypertension", 1)],
       "Chronic kidney disease, stage 5 (end-stage kidney disease/ kidney failure): creatinine 6.5 mg/dL, raised urea, eGFR about 9 mL/min, oedema, anaemia, high potassium and symptoms of uraemia (fatigue, nausea, vomiting, headache). The most likely cause is diabetic nephropathy from uncontrolled diabetes mellitus (FBS 350 mg/dL), worsened by hypertension."),
    it("2. What are the underlying complications?", 2.5,
       [("Any five: uncontrolled diabetes/ hyperglycaemia; hypertension (160/100); hyperkalaemia (8.8); anaemia (Hb 10, Hct 30); fluid retention/ oedema; uraemia (nausea, vomiting); severe weight loss/ malnutrition (BMI 16.3); H. pylori infection (gastritis/ peptic ulcer, abdominal pain)", 2.5)],
       "Uncontrolled diabetes mellitus (FBS 350, PPBS 300 mg/dL); hypertension (160/100 mmHg); dangerous hyperkalaemia (potassium 8.8 mEq/L); anaemia of kidney disease (Hb 10 g/dL, haematocrit 30%, pale); fluid retention with pedal oedema; uraemic symptoms (nausea, vomiting, fatigue, headache); severe unintentional weight loss and malnutrition (BMI 16.3); and H. pylori infection (gastritis or peptic ulcer) causing abdominal pain and poor appetite."),
    it("3. Show the Cockcroft-Gault calculation to assess the stage of kidney disease. Interpret what stage he is in.", 2.5,
       [("Formula: CrCl = (140 - age) x weight (kg) / (72 x serum creatinine mg/dL)", 1),
        ("Working: (140 - 55) x 50 / (72 x 6.5) = 4250 / 468 ≈ 9 mL/min", 1),
        ("Interpretation: below 15 mL/min = stage 5 CKD (kidney failure); needs dialysis/ transplant", 0.5)],
       "Cockcroft-Gault: creatinine clearance = (140 - age) x weight (kg) / (72 x serum creatinine in mg/dL) = (140 - 55) x 50 / (72 x 6.5) = 4250 / 468 ≈ 9 mL/min. An eGFR below 15 mL/min is stage 5 CKD (kidney failure) under the KDIGO classification (stage 1 ≥ 90, 2: 60-89, 3a: 45-59, 3b: 30-44, 4: 15-29, 5: < 15), so he needs renal replacement therapy (dialysis or transplant)."),
    it("4. What is the nutritional status of the patient (use the WHO BMI cut-offs)? What is the other name for BMI?", 2.5,
       [("BMI = 50 / 1.75² = 16.3 kg/m² - underweight (moderate thinness, 16.0-16.99; < 18.5 underweight); malnourished with 23% weight loss", 1.5),
        ("Other name: Quetelet index", 1)],
       "BMI = weight / height² = 50 / (1.75 x 1.75) = 50 / 3.06 = 16.3 kg/m². By the WHO cut-offs (< 18.5 underweight; 17.0-18.49 mild, 16.0-16.99 moderate, < 16 severe thinness) he is underweight with moderate thinness - malnourished, also shown by the large recent weight loss (note that oedema may hide some loss). The other name for BMI is the Quetelet index."),
    it("5. What is the ideal body weight? What is the % weight loss? Calculate the total energy requirement, total protein needs and total fluid requirement.", 5,
       [("IBW: BMI 22 x 1.75² ≈ 67 kg (or Tannhauser (175 - 100) - 10% = 67.5 kg)", 1),
        ("% weight loss = (65 - 50) / 65 x 100 ≈ 23% in six months - severe (> 10% in 6 months)", 1),
        ("Energy = 67 x 27.5 = 1842.5 → 1850 kcal/day", 1),
        ("Protein = 67 x 0.6 = 40.2 → 40 g/day (mostly HBV)", 1),
        ("Fluid = previous day's urine output + 500 mL insensible loss = 900 + 500 = 1400 mL/day", 1)],
       """Ideal body weight (BMI 22): 22 x 1.75² = 22 x 3.06 = 67.4 → 67 kg (Tannhauser method: (175 - 100) - 10% = 67.5 kg, about the same).
% weight loss = (usual weight - present weight) / usual weight x 100 = (65 - 50) / 65 x 100 = 23% in six months - severe weight loss (more than 10% in 6 months).
Total energy requirement = IBW x activity factor = 67 x 27.5 = 1842.5 → 1850 kcal/day.
Total protein = 67 x 0.6 g = 40.2 → 40 g/day, at least half from high biological value protein (egg white, milk, fish, chicken).
Total fluid = previous 24-hour urine output + 500 mL (insensible loss) = 900 + 500 = 1400 mL/day, including all liquids (tea, soups, dal water).
(Note: with an eGFR of about 9 mL/min and potassium 8.8 mEq/L he needs urgent dialysis; once on dialysis protein rises to about 1.0-1.2 g/kg.)"""),
    it("6. What are some of the complications of diabetes mellitus?", 2.5,
       [("Acute: hypoglycaemia, diabetic ketoacidosis, hyperosmolar hyperglycaemic state, infections", 1),
        ("Chronic microvascular: nephropathy, retinopathy, neuropathy (diabetic foot); macrovascular: coronary heart disease, stroke, peripheral arterial disease; others - gastroparesis, poor wound healing", 1.5)],
       "Acute complications: hypoglycaemia, diabetic ketoacidosis, hyperosmolar hyperglycaemic state and frequent infections. Chronic microvascular complications: diabetic nephropathy (as in this patient), retinopathy (blindness) and neuropathy (numbness, diabetic foot ulcers, amputation, gastroparesis). Macrovascular complications: coronary heart disease (heart attack), stroke and peripheral arterial disease. Others: poor wound healing, erectile dysfunction and depression."),
    it("7. What is the diet prescription of the patient? List the foods allowed and not allowed based on food groups.", 5,
       [("Prescription: about 1850 kcal, 40 g protein (≥ 50% HBV), low sodium (< 2 g Na), low potassium (about 2 g/ 50 mEq), low phosphorus, fluid 1400 mL; diabetic - controlled complex carbohydrate, no sugar/ juice; small frequent soft meals", 2),
        ("Foods allowed by group: cereals (white rice, refined flour, semolina in measured amounts), limited HBV protein (egg white, small portions of chicken/ fish), low-potassium vegetables (leached: cabbage, cauliflower, bottle gourd, beans), low-potassium fruits in small amounts (apple, pear), unsalted fats/ oils", 1.5),
        ("Not allowed: salt, salty tea, pickles, dried/ processed meat, instant noodles (koka), chips; high-potassium foods (banana, orange, potato, tomato, dried fruit, fruit juice, dal in large amounts); sugar, sweets, sugary drinks; high-phosphorus foods (organ meats, colas, whole pulses), excess milk", 1.5)],
       """Diet prescription: about 1850 kcal, 40 g protein (at least 50% high biological value), carbohydrate about 285 g and fat about 60 g (about 30% of energy), sodium below 2 g (no added salt), potassium restricted (about 2 g/day, about 50 mEq), phosphorus restricted (800-1000 mg), fluid 1400 mL/day; a diabetic pattern with consistent, measured complex carbohydrate and no added sugar; small, frequent, soft and bland meals because of nausea and gastritis.
Allowed (in measured amounts): cereals - rice, semolina, refined wheat flour (low in potassium and phosphorus), small portions spread through the day; protein - egg white, small portions of chicken or fish (counted in the 40 g); vegetables - low-potassium ones such as cabbage, cauliflower, bottle gourd, beans and cucumber, leached and boiled; fruits - small portions of low-potassium fruit such as apple or pear; fats - vegetable oil in cooking, unsalted butter in small amounts.
Not allowed: salt and salty foods - salt in tea (suja), pickles, dried meat and fish, instant noodles (koka) with their seasoning, chips, processed foods; high-potassium foods - bananas, oranges, dried fruits, fruit juices, potatoes, tomatoes, large portions of pulses and green leafy vegetables, salt substitutes (potassium chloride); sugar, sweets, honey and sugary drinks; high-phosphorus foods - organ meats, colas, processed cheese, large amounts of milk and nuts."""),
    it("8. Name the condition in which potassium in the blood is higher than normal. List some food items that should be avoided. Mention a method that can reduce the potassium levels of food.", 2.5,
       [("Hyperkalaemia (serum potassium above about 5.0-5.5 mEq/L)", 0.5),
        ("Avoid: banana, orange, dried fruits, coconut water, fruit juices, potato, tomato, spinach, pulses in large amounts, salt substitutes (KCl)", 1),
        ("Method: leaching - peel, cut into small pieces, soak in plenty of warm water (2 hours or more) and/ or boil in a large amount of water, discard the water", 1)],
       "The condition is hyperkalaemia (serum potassium above the normal 3.5-5.0 mEq/L; 8.8 mEq/L is life-threatening and can cause cardiac arrest). Avoid high-potassium foods: bananas, oranges, dried fruits, coconut water, fruit juices, potatoes, tomatoes, spinach and other green leafy vegetables in large amounts, pulses and nuts, chocolate, and salt substitutes containing potassium chloride. Method: leaching - peel and cut vegetables into small pieces, soak them in a large amount of warm water for at least 2 hours (or boil them in plenty of water), discard the water and then cook; this removes a good part of the potassium."),
])
Q += case("nutri2016", 2, T, C2, items=[
    it("1. According to WHO, what is the daily recommended sodium intake for an adult? What is the amount of sodium in that recommended amount of salt?", 1,
       [("WHO: less than 2 g sodium per day, i.e. less than 5 g salt (about one teaspoon) per day", 0.5),
        ("5 g salt contains about 2 g sodium (salt is about 40% sodium: 5 x 0.39 ≈ 1.97 g)", 0.5)],
       "WHO recommends that adults consume less than 2 g of sodium a day, which is less than 5 g of salt (about one level teaspoon). Salt (NaCl) is about 39-40% sodium by weight, so 5 g of salt contains about 5 x 0.39 ≈ 2 g of sodium."),
    it("2. What is the relationship between high salt intake and NCDs? Explain in detail.", 7.5,
       [("Hypertension: sodium retention increases extracellular fluid and blood volume, raises vascular resistance, stiffens arteries; BP rises with salt intake (dose-response)", 2.5),
        ("Cardiovascular disease and stroke: hypertension is the main risk factor for stroke, heart attack, heart failure; salt also causes left ventricular hypertrophy independently", 2),
        ("Kidney disease: high BP and salt damage kidneys, proteinuria, CKD progression", 1),
        ("Others: stomach cancer (with H. pylori), osteoporosis (urinary calcium loss), fluid retention/ heart failure; evidence: reducing salt lowers BP and CVD deaths, cost-effective 'best buy'", 2)],
       """High salt intake is a major cause of NCDs, mainly through raised blood pressure.
1. Hypertension: when sodium intake is high, the kidneys retain sodium and water to keep its concentration normal, so extracellular fluid and blood volume rise; sodium also increases the stiffness and resistance of the arteries (through the nervous system and hormones). Blood pressure rises in proportion to salt intake, and lowering salt lowers it, especially in older people, people with hypertension and those sensitive to salt.
2. Cardiovascular disease: raised blood pressure is the leading risk factor for stroke and an important cause of coronary heart disease, heart attack and heart failure. High salt also thickens the heart muscle (left ventricular hypertrophy) and damages blood vessel linings independently of blood pressure. About 1.9 million deaths a year worldwide are attributed to excess sodium (WHO).
3. Chronic kidney disease: high blood pressure and salt damage the small vessels of the kidney, increase protein in the urine and speed the progression of kidney disease, which then raises blood pressure further.
4. Stomach cancer: high intake of salty and salt-preserved foods (dried meat and fish, pickles) damages the stomach lining and, with H. pylori, increases the risk of gastric cancer.
5. Others: more calcium lost in the urine (osteoporosis), fluid retention in heart and kidney failure, and possibly obesity through more sugary drinks.
Because reducing salt from about 9 g to 5 g a day lowers blood pressure and the number of strokes and heart attacks at very low cost, WHO lists salt reduction as a 'best buy' for NCD prevention."""),
    it("3. What are the other risk factors for NCDs?", 2.5,
       [("Behavioural (modifiable): tobacco use, harmful use of alcohol (ara, beer), unhealthy diet (low fruits/ vegetables, high fat, sugar), physical inactivity", 1.5),
        ("Metabolic: overweight/ obesity, raised blood glucose, raised blood lipids, raised BP; others - air pollution (indoor smoke), stress; non-modifiable: age, sex, genetics/ family history", 1)],
       "Behavioural (modifiable) risk factors: tobacco use (smoking, chewing doma with tobacco), harmful use of alcohol (ara, beer), unhealthy diet (low fruit and vegetable intake, high saturated fat, trans fat and sugar) and physical inactivity. Metabolic risk factors: overweight and obesity, raised blood pressure, raised blood glucose (diabetes) and raised blood lipids. Environmental: household and outdoor air pollution (indoor wood smoke). Non-modifiable: increasing age, sex and family history (genetics). Stress and poor sleep also contribute."),
    it("4. In line with the WHO recommendation, the Ministry of Health has asked you to develop a salt reduction strategy. Design an appropriate plan on salt reduction: be clear in your objective, identify partners and stakeholders, and mention the outcomes.", 10,
       [("Goal and SMART objectives: e.g. reduce average population salt intake from 9 g to below 5 g/day (or a 30% relative reduction by 2025, WHO global target); raise awareness; reduce salt in processed and served foods", 2),
        ("Strategies/ activities: awareness and behaviour change (suja, ezay, pickles, dried meat, koka), education in schools, health facilities and communities; reformulation and salt targets with food industry/ importers; front-of-pack labelling, regulation; salt reduction in school, hospital, institutional meals (setting-based); measurement and monitoring (urinary sodium, STEPS)", 3.5),
        ("Partners and stakeholders: MoH (nutrition, NCD, health promotion), Bhutan Food and Drug Authority (formerly BAFRA)/ standards bureau, Ministry of Education (school feeding), agriculture, trade/ economic affairs, food industry, importers and shopkeepers, restaurants/ hoteliers, local governments, media, religious bodies, CSOs, WHO/ UNICEF; keep salt iodisation adequate", 2.5),
        ("Outcomes and monitoring: reduced mean salt intake (24-h urine sodium), lower BP/ hypertension prevalence, fewer strokes/ CVD; process indicators (campaigns, reformulated products, labelling law); timeline and evaluation", 2)],
       """Plan: National Salt Reduction Strategy (for example 5 years).
Goal: reduce NCDs (hypertension, stroke, heart and kidney disease) by reducing population salt intake.
Objectives (SMART): (1) reduce the average salt intake of Bhutanese adults from about 9 g to below 5 g per day (at least a 30% relative reduction, the WHO global target) within the plan period; (2) raise public awareness so that most people know the WHO limit and the main sources of salt; (3) reduce the salt content of processed, imported and institutional foods; (4) set up monitoring of salt intake.
Strategies and activities (WHO SHAKE approach):
- Surveillance: measure salt intake by 24-hour urine sodium in STEPS surveys and the salt content of common foods.
- Awareness and behaviour change: mass media, social media and community campaigns ('Less salt in suja, ezay and curries'), counselling in BHUs and hospitals, school lessons, use of measuring spoons, using herbs and spices for taste.
- Settings: reduce salt in school feeding, monastic institutions, hospitals, armed forces and office canteens; train cooks; healthy-school and healthy-workplace policies.
- Industry and trade: salt targets and reformulation of processed foods (instant noodles, chips, sauces, pickles, cheese); work with importers on lower-salt products.
- Regulation and labelling: front-of-pack labelling of sodium and warning labels, restrictions on marketing of salty snacks to children, standards for salt content.
- Keep iodised salt: reduce salt but keep the iodine level adequate (adjust iodisation) so iodine deficiency does not return.
Partners and stakeholders: Ministry of Health (nutrition, NCD and health promotion programmes) as lead; Bhutan Food and Drug Authority (formerly BAFRA) and the standards bureau (standards, labelling, inspection); Ministry of Education (school feeding, curriculum); agriculture and trade ministries; food industry, importers, shopkeepers, restaurants and hotels; local governments (dzongkhag and gewog), religious bodies and monastic institutions; media; civil society; development partners (WHO, UNICEF, WFP).
Outcomes: short term - more people aware and using less salt, salt-reduction guidelines in institutions, labelling rules adopted; medium term - lower salt content of foods and fall in average salt intake measured by urine sodium; long term - lower average blood pressure and hypertension prevalence, fewer strokes, heart attacks and kidney failures, and lower health care costs. Monitoring and evaluation through baseline and follow-up surveys, process indicators and a mid-term review."""),
    it("5. You have developed a salt reduction strategy for Bhutan. Identify at least four important risk factors that could impede your strategy and what can be done to address them.", 4,
       [("Four barriers with solutions (1 mark each): cultural taste/ habits (suja, ezay, dried meat) - gradual reduction, alternatives (spices, herbs), community leaders; low awareness/ hidden salt - campaigns, labelling; imported processed foods/ weak regulation and industry resistance - regulation, dialogue with importers, incentives; limited funding/ staff/ monitoring capacity - integrate into existing programmes, partners; iodine deficiency concern - adjust iodisation; low priority/ coordination - multisectoral committee", 4)],
       """1. Strong taste preferences and cultural habits (salty suja, ezay, pickles, dried meat and fish): reduce salt gradually (taste adapts in a few weeks), promote herbs, spices, chilli and lemon for flavour, and use religious and community leaders as role models.
2. Low awareness and hidden salt in processed foods: run sustained campaigns, teach people to read labels, and make sodium labelling compulsory.
3. Heavy reliance on imported processed foods and weak regulation, with resistance from traders and the food industry: introduce standards and labelling rules, engage importers and producers early, and give recognition or incentives for low-salt products.
4. Limited funding, trained staff and monitoring capacity: integrate salt reduction into existing NCD, school and health-promotion programmes, seek support from WHO and other partners, and use simple monitoring tools.
5. Fear of iodine deficiency returning: monitor iodine status and adjust the iodine content of salt.
6. Poor coordination between sectors: set up a multisectoral steering committee with clear roles and regular review."""),
])
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (6 questions)", "type": "short_answer", "count": 1, "marks_each": 20, "answer_any": None},
    {"title": "Section B: Two compulsory case questions", "type": "passage", "count": 2, "marks_each": 25, "answer_any": None},
]
