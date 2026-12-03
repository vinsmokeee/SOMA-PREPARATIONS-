"""ME Technical Paper III (Subject Specialisation Paper), Food and Nutrition, BCSE 2012 - real paper (PDF sent by the founder;
exam held 14 October 2012). The PDF is a scan with no text layer: every question, option and table was typed from the page
images. All 10 pages are present.
FIRST Paper III module for the specialisation `food-and-nutrition` (it had no Paper III questions or pattern). The paper's
instruction page sets the standard layout (30 MCQ x 1, four short answers x 5, Section B one of two 50-mark questions),
which is STANDARD, so this module SETS this specialisation's Paper III pattern (ADDS_TO_PAPER = False). The build only
deletes and re-inserts paper_blueprint_sections rows for paper me-technical-3 WHERE subject_group_id IS NULL AND
specialisation_id = food-and-nutrition; no GROUP_TIMING, so paper_group_settings (the paper's shared timing) is not touched.
Repeats: none (no live questions for this specialisation).
Re-layout: the printed Part II (20 marks) is Q1 'Explain the following' five diets (2 marks each = 10) and five 2-mark
questions (Q2-Q6), not the four 5-mark questions its own instructions promise. Re-laid into four 5-mark short answers, the
wording kept: SA 1 = Q1 a-e (fad, DASH, Atkins, renal, carbohydrate-restricted diet; 1 mark each); SA 2 = Q2 omega-3
benefits (2) + Q3 regular vs soft diet (3); SA 3 = Q4 COPD explained (2) + nutrition care guidelines (3); SA 4 = Q5
metabolic syndrome (3) + Q6 define obesity (2). Section B as printed: Question 1 = Case I (i Mr Tenzin NG feed 20; ii Mr
Sonam a-e 1+3+1+2+3 = 10 grouped as one question with (i)-(v); f day's diet 20), Question 2 = Case II (a 15, b 10 - the
printed '5 marks' is crossed out and '10 marks' handwritten on the scan, which makes the case total 50 -, c 15, d 10).
Replaced by new MCQs (marked new): 1 (excess protein 'leaches calcium from bones' - out of date: newer reviews find
adequate protein does not harm bone), 5 (dialysis indicated by low GFR or hyperkalaemia - refractory hyperkalaemia is also a
dialysis indication, two options defensible), 14 (low-carbohydrate client: the nutrients 'most likely lacking' - no option
fits her stated diet well, she eats cheese), 16 (stem flawed: cells oxidise fatty acids, the liver makes ketones; 'RBC' and
'A and B' both defended), 17 (Food Guide Pyramid servings - the 1992 pyramid was replaced by MyPyramid 2005 and MyPlate
2011), 18 (diabetes glucose targets 'FBS 90-130' - the ADA pre-meal target is now 80-130 mg/dl, so the keyed option is out
of date), 26 (anorexia nervosa - no option is a clear feature: binge eating belongs to the binge-purge type, amenorrhoea not
'regular cycles').
Kept with notes: MCQ 6 keyed weight loss (ADA Standards of Care: weight loss of at least 5% is a primary goal for overweight/
obese type 2 diabetes); MCQ 23 keyed b (saturated fat should not predominate) - statement a (cholesterol < 300 mg/day) was
the guideline in 2012; the US Dietary Guidelines dropped the numeric limit in 2015 but still advise eating as little as
possible, so b remains the only false statement; MCQ 25 keyed c (morbid/ class III obesity = BMI 40 or more).
Case notes FLAGGED for an expert: Case I Mr Sonam's 'caloric intake of approximately 235 kcals/day' typed as printed
(possibly a misprint); weight not given - ideal body weight about 62 kg (BMI 22 at 168 cm) is used; the exchange table prints
the Fat list as 5 g CHO, 0 fat, 20 kcal - the standard fat exchange is 5 g fat, 45 kcal and that is used in the model answer
(noted in the stem). Case II food composition table: the item 'Sac' (vitamin A 10481 IU) is read as saag (leafy greens);
the RDA row gives vitamin A as 900 IU (the adult male RDA is 900 micrograms RAE, about 3000 IU) - typed as printed and used
as printed; school rice taken as polished rice. Orong Higher Secondary School (Dec 2011) outbreak: thiamine (vitamin B1)
deficiency was reported as the cause of the two deaths (Kuensel report, March 2012, reproduced at
https://bhutannews.blogspot.com/2012/03/students-die-from-malnutrition-in-gnh.html ; thiamine deficiency in Bhutanese boarding
schoolchildren: Bhutan Health Journal cohort study, https://imsear.searo.who.int/items/883372ac-07e5-418d-84a0-8abbc70f66eb).
Government programmes in Case II d: WFP 'Overview of nutrition activities in Bhutan' (fortified rice in school meals from
2017, fortified oil), https://docs.wfp.org/api/documents/WFP-0000109859/download ; FAO nutrition country profile (salt
iodisation, vitamin A supplementation from the late 1980s); UNICEF Bhutan (IFA supplementation, micronutrient powders for
6-23 months).
MCQ 11 stem is word for word a live Nutrition & Dietetics 2013 MCQ (another specialisation): the short tag 'Plant foods:' was
added so the stems differ.
Figures: none (both tables are typed into the case text).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Food & Nutrition): BCSE 2012, batch 1"
GROUP_TAG = "foodnut2012"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "food-and-nutrition"
MIN_WORDS = 0
ADDS_TO_PAPER = False  # first Paper III batch of this specialisation: sets its pattern (STANDARD), touches no other
SOURCE = {"title": "BCSE 2012 Main Examination, Technical Paper III, Food and Nutrition", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Food & Nutrition"

MCQ = r"""[
{"n": 1, "stem": "An excess of which one of the following can leach calcium from bones?", "opts": ["carbohydrates", "protein", "trans fat", "saturated fat"]},
{"n": 2, "stem": "Which one of the following groups of nutrients do products in the Dairy group primarily provide?", "opts": ["calcium, potassium, vitamin D", "dietary fibre, vitamin A, vitamin E", "folate, dietary fibre, vitamin C", "protein, B vitamins, iron"]},
{"n": 3, "stem": "When treating a patient who has been diagnosed with milk allergy, which one of the following should be done FIRST?", "opts": ["Eliminate all dairy products from the patient's diet, and add a calcium supplement.", "Try small amounts of lactose-containing foods, and gradually increase them.", "Have the patient consume dairy foods separately from other foods.", "Prescribe only fat-free dairy products."]},
{"n": 4, "stem": "A tube feeding with 1.2 kcal/cc is to run at 100 cc q hr at full strength for 12 hours. How many calories will it provide?", "opts": ["1200", "1440", "1640", "1800"]},
{"n": 5, "stem": "After review of his lab work, a patient was informed that his renal failure had progressed to the point where he now needed dialysis treatment. Which lab results would have indicated this?", "opts": ["Hyperkalemia", "Elevated GFR", "Low GFR", "Hypokalemia"]},
{"n": 6, "stem": "A patient with type 2 diabetes is obese and has persistent hyperglycemia. The priority for nutrition counseling should be:", "opts": ["weight loss", "control of serum glucose levels", "consumption of a low-fat diet", "consumption of a low-protein diet"]},
{"n": 7, "stem": "Which of the following is NOT a contraindication for enteral nutrition?", "opts": ["Complete bowel obstruction or severe bowel ileus", "Intractable vomiting or major UGI hemorrhage", "Complete inability to absorb nutrients through the GI tract", "Inadequate oral intake"]},
{"n": 8, "stem": "Fat in the intestine triggers the release of _____, which then signals the gallbladder to send bile.", "opts": ["Cholecystokinin (CCK)", "Citric acid", "Glucose 6 phosphate", "Glucagon"]},
{"n": 9, "stem": "A deficiency of thiamine (vitamin B1) in the diet causes:", "opts": ["Osteopenia", "Beri-beri", "Protein malnutrition", "Scurvy"]},
{"n": 10, "stem": "All of the following statements about omega-3 fatty acids are true EXCEPT:", "opts": ["They help to maintain healthy triglyceride and high-density lipoprotein", "They have significantly contributed to the obesity epidemic", "They are necessary for healthy infant growth and development", "They play an important role in the production of hormones that govern numerous metabolic and biological processes"]},
{"n": 11, "stem": "Plant foods: fruits, vegetables and cereals are potent sources of:", "opts": ["Antioxidants", "Unsaturated fat", "Saturated fat", "Free radicals"]},
{"n": 12, "stem": "Products that contain live microorganisms in sufficient numbers to alter intestinal microflora and promote intestinal microbial balance are known as:", "opts": ["Antibiotics", "Probiotics", "Fruits and vegetables", "Digestive enzymes"]},
{"n": 13, "stem": "To improve the absorption of calcium you should have all the following except:", "opts": ["acid medium", "take calcium supplement with a meal", "include lactose", "include oxalic acid"]},
{"n": 14, "stem": "A client comes to you on a low carbohydrate diet. She reports having one serving of carbohydrate per meal, 3-5 oz of meat each meal, no milk but eats cheese, and 2 vegetables. What nutrients will she most likely be lacking?", "opts": ["vitamin C, thiamine, calcium", "zinc, iron, calcium", "folic acid, potassium, vitamin A", "vitamin D, vitamin C, vitamin A"]},
{"n": 15, "stem": "In a 2000 kcal diet with an energy distribution of carbohydrate 50%, fat 30% and protein 20%, the total amount of the carbohydrate, fat and protein you will get is:", "opts": ["100 g, 70 g, 20 g", "250 g, 66.7 g, 100 g", "130.3 g, 56.5 g, 25 g", "200 g, 65 g, 96.8 g"]},
{"n": 16, "stem": "In the absence of dietary carbohydrate all body cells can oxidize fatty acids into ketones for energy EXCEPT:", "opts": ["RBC", "Neuron", "Nephron", "A and B"]},
{"n": 17, "stem": "In the Food Guide Pyramid the recommended amount of fruits per day is:", "opts": ["6-11 servings", "1 serving", "2-4 servings", "3 servings"]},
{"n": 18, "stem": "In a type 2 diabetic patient the blood glucose targets should be:", "opts": ["FBS: 90-130 mg/dl; PPBS: more than 200 mg/dl", "FBS: 90-130 mg/dl; PPBS: less than 180 mg/dl", "FBS: more than 126 mg/dl; PPBS: less than 180 mg/dl", "FBS: more than 126 mg/dl; PPBS: more than 200 mg/dl"]},
{"n": 19, "stem": "A dietary deficiency of the following factor can lead to Wernicke-Korsakoff syndrome:", "opts": ["Niacin", "Biotin", "Thiamine", "Riboflavin"]},
{"n": 20, "stem": "A 5-year-old child develops gradual loss of vision over the past 2 years resulting in blindness. On physical examination there is bilateral keratomalacia and corneal scarring. This child's blindness is most likely to have been prevented by adequate dietary intake of which of the following vitamins?", "opts": ["A", "B6", "B12", "K"]},
{"n": 21, "stem": "A food contains 5 grams of carbohydrate, 10 grams of fat and 5 grams of protein. How many Calories (kcal) does this food provide?", "opts": ["150", "200", "130", "20"]},
{"n": 22, "stem": "Dietary fibre:", "opts": ["Is digested in similar fashion to that of dietary carbohydrates", "Enhances triglyceride formation in the liver", "Is found primarily in animal products", "Enhances the rate at which chyme moves through the intestine"]},
{"n": 23, "stem": "All are true EXCEPT:", "opts": ["Dietary cholesterol intake should be less than 300 mg/day", "Saturated fat should predominate over unsaturated fat in diet", "Arachidonic acid can be synthesized from linoleic acid", "All of the above"]},
{"n": 24, "stem": "Which one of the following fatty acids is considered essential from a nutritional point of view?", "opts": ["docosahexaenoic acid (22:6)", "linoleic acid (18:2)", "palmitic acid (16:0)", "palmitoleic acid (16:1)"]},
{"n": 25, "stem": "Morbidly obese people are characterized by:", "opts": ["less lean body mass and more fat mass than people at ideal body weight", "a body weight which is less than 120% of the ideal body weight", "a body mass index of 40-49.9", "a thyroid disorder"]},
{"n": 26, "stem": "Which of the following is most likely to be associated with anorexia nervosa?", "opts": ["regular menstrual cycles at widely spaced intervals, such as every three months", "Binge eating", "BMI of 22", "Kwashiorkor"]},
{"n": 27, "stem": "An essential amino acid:", "opts": ["Forms a complete protein.", "Is needed only by growing infants and children.", "May prevent dermatitis.", "Cannot be synthesized by the body in sufficient amounts to meet the body's needs."]},
{"n": 28, "stem": "What is common in the management of patients with cardiac, renal & hepatic failure?", "opts": ["Protein and fluid restriction", "Na and K restriction", "K and fluid restriction", "Na and fluid restriction"]},
{"n": 29, "stem": "BMR is elevated in which of the following conditions?", "opts": ["Hyperthyroidism", "ESRD", "Hypothyroidism", "Starvation"]},
{"n": 30, "stem": "Aspartame is NOT SAFE for:", "opts": ["T1DM", "T2DM", "Bulimics", "Phenylketonurics"]}
]"""

KEY = {
    2: ("a", "Dairy foods mainly supply calcium, potassium and vitamin D (with protein); fibre, vitamin C and iron come from other groups."),
    3: ("a", "Milk allergy is an immune reaction to milk protein: remove all dairy and replace the calcium (gradual lactose trials are for lactose intolerance)."),
    4: ("b", "100 ml/h x 12 h = 1200 ml; 1200 x 1.2 kcal/ml = 1440 kcal."),
    6: ("a", "For obese type 2 diabetes, modest weight loss (at least 5%) improves insulin resistance and glucose control - the counselling priority."),
    7: ("d", "Poor oral intake with a working gut is an indication for enteral feeding; obstruction, intractable vomiting/ GI bleeding and total malabsorption are contraindications."),
    8: ("a", "Fat and protein in the duodenum release cholecystokinin, which contracts the gallbladder to release bile."),
    9: ("b", "Thiamine deficiency causes beriberi (dry - neuropathy; wet - heart failure)."),
    10: ("b", "Omega-3 fatty acids lower triglycerides and support infant brain and eye development and eicosanoid production; they did not cause the obesity epidemic."),
    11: ("a", "Plant foods supply antioxidants: vitamin C, carotenoids, vitamin E, polyphenols."),
    12: ("b", "Probiotics are live micro-organisms that, in adequate amounts, benefit the host's gut flora."),
    13: ("d", "Oxalic acid binds calcium as insoluble calcium oxalate and reduces absorption; acid, lactose and taking it with food help."),
    15: ("b", "Carbohydrate 1000 kcal / 4 = 250 g; fat 600 / 9 = 66.7 g; protein 400 / 4 = 100 g."),
    19: ("c", "Wernicke-Korsakoff syndrome is caused by thiamine deficiency (often with alcoholism)."),
    20: ("a", "Keratomalacia and corneal scarring are late signs of vitamin A deficiency (xerophthalmia)."),
    21: ("c", "5 x 4 + 10 x 9 + 5 x 4 = 20 + 90 + 20 = 130 kcal."),
    22: ("d", "Fibre is not digested by human enzymes, comes from plants, adds bulk and speeds transit through the intestine."),
    23: ("b", "Saturated fat should NOT predominate - it should be under 10% of energy and replaced by unsaturated fat; a and c are true statements."),
    24: ("b", "Linoleic acid (omega-6, 18:2) cannot be made by humans and is essential (with alpha-linolenic acid)."),
    25: ("c", "Morbid (class III) obesity is a BMI of 40 or more (the printed range 40-49.9; 50+ is 'super obesity')."),
    27: ("d", "Essential amino acids cannot be made by the body in sufficient amounts and must come from food."),
    28: ("d", "Heart, kidney and liver failure all cause fluid retention, so sodium and fluid are restricted in all three."),
    29: ("a", "Excess thyroid hormone raises BMR; hypothyroidism and starvation lower it."),
    30: ("d", "Aspartame releases phenylalanine, which people with phenylketonuria cannot metabolise."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "Which vitamin is needed for the active absorption of calcium from the intestine?", ["Vitamin D", "Vitamin C", "Vitamin B12", "Vitamin E"], "a",
            "Calcitriol (active vitamin D) increases the intestinal calcium-binding protein and calcium absorption."),
    new_mcq(2, T, "Chronic kidney disease stage 5 (kidney failure), when dialysis or a transplant is usually needed, is defined by an eGFR below", ["15 ml/min/1.73 m²", "30 ml/min/1.73 m²", "60 ml/min/1.73 m²", "90 ml/min/1.73 m²"], "a",
            "KDIGO staging: G5 (kidney failure) is an eGFR below 15 ml/min/1.73 m²."),
    new_mcq(3, T, "A very low-carbohydrate diet that leaves out fruits, whole grains and pulses is most likely to be low in", ["dietary fibre", "protein", "saturated fat", "vitamin B12"], "a",
            "Fibre comes from fruits, vegetables, whole grains and pulses; protein, saturated fat and B12 come with the meat and cheese such diets favour."),
    new_mcq(4, T, "Which cells depend entirely on glucose for energy because they have no mitochondria?", ["Red blood cells", "Liver cells", "Skeletal muscle cells", "Heart muscle cells"], "a",
            "Mature red blood cells lack mitochondria, so they cannot use fatty acids or ketones and rely on anaerobic glycolysis."),
    new_mcq(5, T, "MyPlate (USDA, 2011), which replaced the Food Guide Pyramid, advises filling half of the plate with", ["fruits and vegetables", "grains", "protein foods", "dairy foods"], "a",
            "MyPlate: half the plate fruits and vegetables, the other half grains and protein foods, with dairy on the side."),
    new_mcq(6, T, "For most non-pregnant adults with diabetes, the commonly recommended HbA1c target is", ["less than 7%", "less than 9%", "less than 5%", "less than 10%"], "a",
            "ADA Standards of Care: an HbA1c below 7% for most adults, individualised for each patient."),
    new_mcq(7, T, "Which feature is typical of anorexia nervosa?", ["Intense fear of gaining weight with a significantly low body weight", "A BMI above 30", "Recurrent binge eating at normal body weight as the main feature", "A raised basal metabolic rate"], "a",
            "Anorexia nervosa (DSM-5): restriction of intake leading to significantly low weight, intense fear of weight gain and distorted body image."),
]
Q += [
    saq(1, T, """Explain the following diets.
a) Fad diet (1 mark)
b) DASH diet (1 mark)
c) Atkins diet (1 mark)
d) Renal diet (1 mark)
e) Carbohydrate restricted diet (1 mark)""",
        [("a) Fad diet: popular, short-lived diet promising quick weight loss, often cutting out food groups; little scientific support, unbalanced, weight regained", 1),
         ("b) DASH (Dietary Approaches to Stop Hypertension): rich in fruits, vegetables, low-fat dairy, whole grains, nuts; low in sodium, saturated fat and sugar; lowers blood pressure", 1),
         ("c) Atkins: very low-carbohydrate, high-protein, high-fat diet (induction ~20 g carbohydrate/day) causing ketosis and weight loss", 1),
         ("d) Renal diet: diet for kidney disease - controlled protein, restricted sodium, potassium, phosphorus and fluid, adequate energy", 1),
         ("e) Carbohydrate restricted diet: limits total carbohydrate (e.g. < 130 g/day, or counted/ exchanged) - for diabetes, weight loss, dumping syndrome; emphasises low-GI, complex carbohydrates", 1)],
        """a) A fad diet is a popular diet that promises rapid weight loss or health benefits with little scientific evidence, often by cutting out whole food groups or using one 'magic' food (cabbage soup, grapefruit, detox diets); it is nutritionally unbalanced, hard to follow and the weight is usually regained.
b) The DASH diet (Dietary Approaches to Stop Hypertension) is rich in fruits, vegetables, whole grains, low-fat dairy, fish, poultry, nuts and pulses, and low in sodium (1500-2300 mg/day), saturated fat, red meat and sugar; it is high in potassium, calcium, magnesium and fibre and lowers blood pressure.
c) The Atkins diet is a very low-carbohydrate, high-protein and high-fat diet (about 20 g carbohydrate a day in the induction phase, slowly increased) that causes ketosis and weight loss.
d) A renal diet is used in kidney disease: adequate energy with controlled protein (low before dialysis, higher on dialysis) and restricted sodium, potassium, phosphorus and fluid, according to blood results and urine output.
e) A carbohydrate-restricted diet limits the amount of carbohydrate (counted by grams or exchanges, e.g. under about 130 g a day) and favours complex, high-fibre, low-glycaemic-index carbohydrates; it is used in diabetes, weight reduction and dumping syndrome."""),
    saq(2, T, """Answer the following.
a) Give two benefits of consuming omega-3 fatty acids in the diet. (2 marks)
b) Differentiate between a regular and a soft diet. Give examples. (3 marks)""",
        [("a) Any two: lower triglycerides/ heart disease risk, anti-inflammatory, brain and retina development (DHA) in infants, lower blood pressure, reduce clotting/ arrhythmias", 2),
         ("b) Regular: normal balanced diet with no restriction of foods or texture (rice, curries, meat, salads) for patients without special needs; soft: soft-textured, low-fibre, easily chewed and digested, mildly spiced, no fried/ raw/ hard foods (porridge, khichdi, mashed potato, soft eggs, custard) - used after surgery, illness, chewing problems", 3)],
        """a) Benefits of omega-3 fatty acids (EPA, DHA, alpha-linolenic acid): (1) they lower blood triglycerides and reduce the risk of heart disease and sudden cardiac death (anti-arrhythmic, less clotting, slight fall in blood pressure); (2) DHA is needed for the development of the brain and retina in the fetus and infant; they also have anti-inflammatory effects (helpful in arthritis).
b) A regular (normal/ general) diet is a balanced diet with no restriction of type of food, texture or seasoning, given to patients who need no therapeutic change - e.g. rice, dal, meat or fish curry, vegetables, salad, fruit. A soft diet is a modification of texture: foods that are soft, easy to chew and digest, low in fibre and mildly seasoned, without fried, raw, tough or highly spiced foods; it is used after surgery or acute illness, for weak, elderly or patients with chewing or swallowing problems, as a step between liquid and regular diet - e.g. porridge, khichdi, soft rice with dal, mashed potato, boiled or scrambled eggs, steamed fish, custard, stewed fruit, bread with milk."""),
    saq(3, T, """Answer the following on COPD.
a) Explain COPD. (2 marks)
b) Give the nutrition care guidelines for a patient with COPD. (3 marks)""",
        [("a) COPD: chronic, progressive, not fully reversible airflow limitation (chronic bronchitis, emphysema), mainly from smoking/ indoor smoke; breathlessness, cough, high energy cost of breathing, weight loss/ muscle wasting", 2),
         ("b) Guidelines: adequate energy (avoid both under- and overweight) and high protein (1.2-1.5 g/kg) to keep muscle; small frequent energy-dense meals, rest before meals, use oxygen while eating; moderate carbohydrate/ higher fat if CO2 retention; calcium, vitamin D, antioxidants; adequate fluids; avoid gas-forming foods; oral supplements", 3)],
        """a) Chronic obstructive pulmonary disease (COPD) is a chronic, progressive lung disease with airflow limitation that is not fully reversible, including chronic bronchitis and emphysema. It is caused mainly by tobacco smoke and indoor smoke from cooking fires and dust. Patients have breathlessness, cough and sputum; the work of breathing raises energy needs, while breathlessness and fatigue reduce intake, so many lose weight and muscle (pulmonary cachexia), which worsens outcomes.
b) Nutrition care: assess weight, BMI and muscle mass regularly; provide enough energy to reach and keep a healthy weight (often 1.2-1.4 x REE; avoid overfeeding, which raises CO2 production) and high protein (about 1.2-1.5 g/kg) to preserve respiratory and skeletal muscle; give small, frequent, energy-dense meals and oral supplements, rest before meals and use oxygen during meals; moderate carbohydrate and relatively more fat if CO2 retention is a problem; adequate fluid to thin secretions (unless restricted), enough calcium and vitamin D (steroid use, osteoporosis), and fruits and vegetables for antioxidants; avoid gas-forming foods and large meals that press on the diaphragm; stop smoking."""),
    saq(4, T, """Answer the following.
a) What is metabolic syndrome? (3 marks)
b) Define obesity. (2 marks)""",
        [("a) A cluster of risk factors for heart disease and type 2 diabetes, with insulin resistance and central obesity; diagnosed when 3 of 5 are present: raised waist circumference, triglycerides >= 150 mg/dl, low HDL (< 40 men, < 50 women), BP >= 130/85, fasting glucose >= 100 mg/dl", 3),
         ("b) Obesity: abnormal or excessive fat accumulation that may impair health; adults BMI >= 30 kg/m² (WHO; lower Asian cut-offs, BMI >= 25 or 27.5); or > 120% of ideal body weight", 2)],
        """a) Metabolic syndrome is a cluster of related metabolic risk factors, linked to insulin resistance and abdominal (central) obesity, that greatly raises the risk of cardiovascular disease and type 2 diabetes. By the harmonised (IDF/AHA) criteria it is present when any three of these five occur: raised waist circumference (population-specific, e.g. 90 cm or more in Asian men, 80 cm or more in Asian women); triglycerides 150 mg/dl or more; low HDL cholesterol (under 40 mg/dl in men, under 50 mg/dl in women); blood pressure 130/85 mmHg or more; fasting blood glucose 100 mg/dl or more (or treatment for any of these).
b) Obesity is a chronic condition of abnormal or excessive accumulation of body fat that may impair health (WHO). In adults it is defined as a body mass index (weight in kg / height in m²) of 30 or more (overweight 25-29.9); lower cut-offs are suggested for Asian populations (public-health action points 27.5, or 25 in some guidelines). It is also described as body weight more than 20% above ideal body weight."""),
]

C1 = """QUESTION 1
Answer the questions on the two patients below.
(i) Mr Tenzin had accidental second-degree burns due to a gas cylinder burst. He has not been able to eat orally for the past 8 days, so a nasogastric (NG) tube has been passed. Age: 35 years; weight: 57 kg; height: 157 cm. Total protein: 4.8 g%; albumin: 1.5 g%; RBS: 156 mg/dl.
(ii) 48-year-old Mr Sonam was admitted with uraemic symptoms with fluid overload. His caloric intake was approximately 235 kcal/day, which continued to deteriorate. His urine output is 700 ml/day. Height 168 cm; BUN 77 mg/dl; serum creatinine 6.9 mg/dl; serum albumin 2.2 g/dl; serum sodium 148 mEq/l; serum potassium 5.8 mEq/l; eGFR < 15 ml/min; blood pressure 180/110 mmHg.
Food Exchange Table (per exchange: CHO g, protein g, fat g, kcal): Starch 15, 2, 0, 80; Vegetable 5, 2, 0, 25; Fruit 15, 0, 0, 60; Milk - skim 12, 8, 0-3, 90; low-fat 12, 8, 5, 120; whole 12, 8, 8, 150; Meat - very lean 0, 7, 0-1, 35; lean 0, 7, 3, 55; medium fat 0, 7, 5, 75; high fat 0, 7, 8, 100; Egg 0, 6, 6, 75; Fat 5, 0, 0, 20 [as printed; the standard fat exchange is 0 g CHO, 0 g protein, 5 g fat, 45 kcal]."""
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("Plan an NG feed for Mr Tenzin. You can use kitchen feed alone or in combination with a suitable formula.", 20,
     [("Assessment: BMI 23.1 (normal), severe hypoalbuminaemia (1.5 g%) and low total protein - protein depletion from burns hypermetabolism and 8 days without food; mild stress hyperglycaemia (RBS 156)", 4),
      ("Requirements with reasons: energy ~ 2000-2300 kcal (35-40 kcal/kg, or Curreri if %TBSA known); protein 1.5-2 g/kg ~ 90-115 g; fluid ~ 2-2.5 l plus burn losses; vitamin C, zinc, vitamin A; moderate simple sugars, monitor glucose", 5),
      ("Feed composition: kitchen blend (milk, skim milk powder, cereal flour, dal, oil, sugar, fruit) with/without high-protein formula/ protein powder; calculated kcal and protein close to requirements", 6),
      ("Administration: volume ~ 2 l in 6-8 feeds of 200-250 ml every 2-3 h (or continuous), start slowly and build up over 2-3 days, head raised 30-45°, flush with water, check residuals, hygiene (fresh, strained, used within hours); monitoring weight, glucose, albumin, wound healing, tolerance", 5)],
     """Assessment: BMI = 57 / 1.57² = 23.1 kg/m² (normal), but serum albumin 1.5 g% and total protein 4.8 g% show severe protein depletion caused by the hypermetabolism and protein losses of burns and 8 days without food; RBS 156 mg/dl is mild stress hyperglycaemia. Aims: meet the raised energy and protein needs, promote wound healing, prevent infection and muscle loss, correct fluid losses and keep blood glucose controlled.
Requirements: energy about 35-40 kcal/kg = 2000-2300 kcal (if the % body surface burnt is known, Curreri: 25 x 57 + 40 x %TBSA); protein 1.5-2.0 g/kg = about 90-115 g (about 20% of energy); fluid about 2-2.5 litres a day plus extra for burn losses (as advised by the doctor); extra vitamin C (about 500 mg), zinc and vitamin A for healing; carbohydrate mainly complex, little added sugar because of the high RBS.
Plan (about 2,050 kcal and 97 g protein, 1.7 g/kg) - kitchen feed with formula:
- Kitchen blend: whole milk 1000 ml (670 kcal, 32 g protein); skimmed milk powder 40 g (143 kcal, 15 g); rice/ wheat flour cooked as gruel 60 g (207 kcal, 4 g); dal, well cooked and strained, 40 g (134 kcal, 9 g); vegetable oil 20 g (180 kcal); sugar 20 g (80 kcal); ripe banana or strained fruit juice 100 g (about 90 kcal, 1 g) - about 1,500 kcal and 61 g protein.
- Plus a high-protein polymeric formula 500 ml (1 kcal/ml, about 500 kcal and 22-25 g protein) and protein (whey) powder 15 g (57 kcal, 12 g).
Administration: total volume about 2 litres given as 8 feeds of about 250 ml every 2 hours from 6 am to 8 pm (or by pump), starting with about 100 ml per feed (or half strength) and increasing over 2-3 days as tolerated; patient's head raised 30-45° during and for 30 minutes after feeds; flush with 30 ml clean boiled water before and after each feed and medicines; check tube position and gastric residuals. Hygiene: prepare fresh, blend and strain well so it passes the tube, keep covered in the refrigerator and use within 4-6 hours (never raw egg). Give a multivitamin-mineral supplement with vitamin C and zinc. Monitor: daily weight, intake/output, blood glucose (aim 140-180 mg/dl in hospital), albumin/ prealbumin weekly, electrolytes, diarrhoea or distension, and wound healing; start oral feeds as soon as he can swallow."""),
    ("For Mr Sonam: (i) Write the diagnosis. (1 mark) (ii) Write the normal values. (3 marks) (iii) How will you prevent tissue catabolism? (1 mark) (iv) How will you correct the fluid overload through MNT? (2 marks) (v) Write the nutritional management and objectives. (3 marks)", 10,
     [("(i) Chronic kidney disease stage 5/ end-stage renal disease with uraemia, fluid overload, hyperkalaemia, hypernatraemia, hypoalbuminaemia and severe hypertension", 1),
      ("(ii) Normal values: BUN 7-20 mg/dl; creatinine 0.6-1.2 mg/dl; albumin 3.5-5.0 g/dl; sodium 135-145 mEq/l; potassium 3.5-5.0 mEq/l; eGFR > 90 ml/min; BP < 120/80 mmHg", 3),
      ("(iii) Adequate energy (30-35 kcal/kg) from carbohydrate and fat so protein is not burnt for energy; protein of high biological value in prescribed amount", 1),
      ("(iv) Fluid = urine output + 500 ml (~1200 ml/day, counting all liquids and liquid foods); sodium < 2 g/day, no added salt/ pickles/ processed foods; daily weight", 2),
      ("(v) Objectives: maintain nutrition, minimise uraemia, control fluid/ electrolytes and BP, delay progression, prepare for dialysis; management: energy 30-35 kcal/kg, protein 0.6-0.8 g/kg (1.0-1.2 g/kg once on dialysis) mostly HBV, Na < 2 g, K ~ 2 g (40-50 mEq), phosphorus 800-1000 mg, fluid restriction, vitamin supplements", 3)],
     """(i) Diagnosis: chronic kidney disease stage 5 (end-stage renal disease, eGFR < 15 ml/min) with uraemia, fluid overload, hyperkalaemia, hypernatraemia, hypoalbuminaemia/ protein-energy wasting (very poor intake) and severe hypertension - he needs dialysis.
(ii) Normal values: BUN 7-20 mg/dl; serum creatinine 0.6-1.2 mg/dl; serum albumin 3.5-5.0 g/dl; serum sodium 135-145 mEq/l; serum potassium 3.5-5.0 mEq/l; eGFR 90 ml/min/1.73 m² or more; blood pressure below 120/80 mmHg; urine output about 1-1.5 l/day.
(iii) Tissue catabolism is prevented by giving enough energy (30-35 kcal/kg/day) from carbohydrates and fats - sugar, glucose, honey, low-protein cereals, oils - so that body and dietary protein are spared for tissue repair, together with the prescribed amount of high-biological-value protein and small, frequent meals.
(iv) Fluid overload: restrict fluid to the previous day's urine output plus about 500 ml for insensible loss = about 1,200 ml/day, counting all drinks, milk, tea, soups, dal water and juicy foods; restrict sodium to under 2 g/day (no added salt, pickles, papad, processed or canned foods, salty cheese, ezay with salt) to reduce thirst and fluid retention; use small cups, ice chips or sour sweets for thirst; weigh daily.
(v) Objectives: maintain good nutritional status and prevent protein-energy wasting; reduce the build-up of urea and other waste products (fewer uraemic symptoms); control fluid, sodium, potassium and phosphorus and blood pressure; slow progression and prepare him for dialysis or transplant. Management: energy 30-35 kcal/kg ideal weight (about 1,900-2,100 kcal for about 62 kg); protein 0.6-0.8 g/kg (about 40-50 g) before dialysis, at least half of high biological value (egg, milk, meat, fish), increased to 1.0-1.2 g/kg once dialysis starts; sodium under 2 g; potassium about 2 g (40-50 mEq) - leach vegetables, avoid potassium-rich fruits, dried fruits and salt substitutes; phosphorus 800-1000 mg (limit milk, cola, processed foods; binders as prescribed); fluid about 1,200 ml; water-soluble vitamin supplement (B complex, vitamin C), iron/ EPO as prescribed; small frequent meals and monitoring of weight, BUN, creatinine, electrolytes and albumin."""),
    ("Plan and calculate a day's diet for Mr Sonam. Use the Food Exchange Table to plan the meals.", 20,
     [("Prescription stated: about 1,850-2,000 kcal (30 kcal/kg of ~62 kg IBW), protein ~ 45-50 g (0.7-0.8 g/kg) with > 50% HBV, Na < 2 g, K ~ 2 g, fluid ~ 1,200 ml", 5),
      ("Exchange calculation table correct (e.g. starch 7, vegetable 3, fruit 2, skim milk 1, lean meat 2, egg 1, fat 13, sugar/ glucose 70 g) with totals of CHO, protein, fat and kcal", 8),
      ("Distribution into meals (breakfast, mid-morning, lunch, tea, dinner, bedtime) with suitable low-potassium, low-salt Bhutanese foods and portion sizes; fluid counted", 5),
      ("Notes: leaching of vegetables, no added salt, avoid high-K/ high-P foods, adjust protein when dialysis starts", 2)],
     """Prescription: ideal body weight about 62 kg (BMI 22 at 168 cm); energy about 30 kcal/kg = about 1,900 kcal; protein 0.7-0.8 g/kg = about 48 g (more than half from egg, milk and meat); sodium under 2 g; potassium about 2 g; phosphorus 800-1000 mg; fluid about 1,200 ml.
Exchange calculation (fat exchange taken as 5 g fat, 45 kcal):
- Starch 7: CHO 105 g, protein 14 g, 560 kcal
- Vegetables (low-potassium, leached) 3: CHO 15 g, protein 6 g, 75 kcal
- Fruit (low-potassium: apple, pear, pineapple, guava) 2: CHO 30 g, 120 kcal
- Skim milk 1 (200 ml): CHO 12 g, protein 8 g, fat about 1 g, 90 kcal
- Lean meat/ fish/ chicken 2: protein 14 g, fat 6 g, 110 kcal
- Egg 1: protein 6 g, fat 6 g, 75 kcal
- Fat (oil, unsalted butter) 13: fat 65 g, 585 kcal
- Sugar, glucose, honey, jaggery-free sweets 70 g (free energy): CHO 70 g, 280 kcal
Totals: CHO 232 g, protein 48 g (28 g high biological value), fat 78 g, energy about 1,895 kcal by exchanges (about 1,820 kcal from 4/4/9 factors) - CHO about 50%, protein about 10%, fat about 37-38% of energy.
Meal plan (no added salt; all liquids counted within 1,200 ml):
- Early morning (6 am): tea with a little skim milk and sugar (100 ml).
- Breakfast (8 am): 2 starch (2 slices bread or 1 cup cooked rice/ porridge), 1 egg (boiled or scrambled in 1 tsp oil), 2 fat, 1 tbsp honey/ jam.
- Mid-morning (10.30 am): 1 fruit (1 small apple), glucose biscuits or sugar-boiled sweets.
- Lunch (1 pm): 2 starch (1 cup rice), 1 meat exchange (30 g chicken or fish), 1.5 vegetables (leached cabbage or beans cooked without salt), 3 fat, sugar in a dessert (e.g. sago or semolina pudding made with water and part of the milk).
- Tea (4 pm): rest of the skim milk as tea, 1 starch (2 plain biscuits/ 1 roti), 1 fat, sugar.
- Dinner (7.30 pm): 2 starch (rice), 1 meat exchange, 1.5 vegetables (leached), 3 fat.
- Bedtime: 1 fruit (pear or pineapple slices), glucose/ sugar drink within the fluid allowance.
Notes: leach vegetables and potatoes (peel, cut, soak in warm water for 2 hours, discard water, boil in fresh water); avoid potassium-rich foods (bananas, oranges, dried fruits, tomatoes, potatoes unless leached, coconut water, salt substitutes) and high-phosphorus foods (extra milk, cheese/ datshi, cola, processed meats); no added salt, pickles, ezay with salt or stock cubes; use herbs, lemon, garlic and onion for flavour; weigh daily; when dialysis starts, protein is raised to 1.0-1.2 g/kg and fluid and potassium are adjusted to the dialysis schedule."""),
])

C2 = """QUESTION 2
In December 2011, 23 boarding students from Orong Higher Secondary School had been hospitalised. Two had died and the rest were admitted with an illness characterised by acute onset of peripheral oedema, tingling sensation and numbness of the feet, and difficulty in walking. On medical examination, all the patients were found to have lower-extremity oedema and paraesthesia, weakness, and some in addition complained of dyspnoea, chest pain, difficulty walking and tachycardia. It was assumed that the probable cause of their hospitalisation could be multi-vitamin deficiency.
School meals: Breakfast: 'channa fried rice' - rice (160 g), channa (80 g), oil (15 g). Lunch and Dinner (each): 'rice and potato curry with dal' - rice (240 g), potatoes (120 g), oil (10 g), dal (60 g), cheese (15 g).
Food Composition Table (per 100 g: iron mg, B1 mg, B6 mg, folate µg, B12 µg, vitamin A IU):
RDA 8, 1.2, 1.3, 400, 2.4, 900; Lentils 3.33, 0.12, 0.18, 181, 0.00, 8; Maize 7, 0.39, 0.62, 19, 0.00, 214; Polished rice 0.14, 0.02, 0.03, 1, 0.00, 0; Parboiled rice 1.81, 0.212, 0.16, 81, 0.00, 0; Potatoes 0.31, 0.01, 0.027, 9, 0.00, 3; Beef 2.81, 0.07, 0.3, 11, 2.24, 0; Pork 1.97, 0.74, 0.34, 4, 1.77, 0; Dry fish 1.91, 0.09, 0.14, 17, 2.31, 115; Eggs 1.19, 0.07, 0.12, 44, 1.11, 520; Cheese 0.14, 0.02, 0.07, 12, 0.63, 41; Sac (saag, leafy greens) 3.57, 0.09, 0.2, 146, 0.00, 10481; Cabbage 0.17, 0.06, 0.11, 30, 0.00, 80; Dal 3.33, 0.17, 0.18, 181, 0.00, 8; Channa 2.89, 0.12, 0.14, 172, 0.00, 27; Vegetable oil 0.05, 0.00, 0.00, 0.00, 0.00, 0.00."""
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("a. Estimate and compare with the RDA the amount of iron, B1, B6, B12, vitamin A and folate from their school meals by using the food composition table provided.", 15,
     [("Daily food totals: rice 640 g (polished), channa 80 g, potatoes 240 g, dal 120 g, cheese 30 g, oil 35 g", 3),
      ("Correct calculation per food (amount x value / 100) for each nutrient", 6),
      ("Totals and % RDA: iron ~ 8.0 mg (100%), B1 ~ 0.46 mg (38%), B6 ~ 0.61 mg (47%), folate ~ 386 µg (97%), B12 ~ 0.19 µg (8%), vitamin A ~ 51 IU (6%)", 4),
      ("Interpretation: severe shortfall of thiamine, B6, B12 and vitamin A; iron and folate only just adequate (non-haem, poorly absorbed); diet based on polished rice", 2)],
     """Daily intake per student (breakfast + 2 x lunch/dinner): polished rice 160 + 480 = 640 g; channa 80 g; potatoes 240 g; dal 120 g; cheese 30 g; oil 35 g.
Calculation (amount/100 x value):
- Rice 640 g: iron 0.90 mg, B1 0.13 mg, B6 0.19 mg, folate 6.4 µg, B12 0, vitamin A 0
- Channa 80 g: iron 2.31, B1 0.10, B6 0.11, folate 137.6, B12 0, vitamin A 21.6 IU
- Potatoes 240 g: iron 0.74, B1 0.02, B6 0.06, folate 21.6, B12 0, vitamin A 7.2
- Dal 120 g: iron 4.00, B1 0.20, B6 0.22, folate 217.2, B12 0, vitamin A 9.6
- Cheese 30 g: iron 0.04, B1 0.01, B6 0.02, folate 3.6, B12 0.19, vitamin A 12.3
- Oil 35 g: iron 0.02, others 0
Totals vs RDA: iron 8.0 mg vs 8 (about 100%); thiamine (B1) 0.46 mg vs 1.2 (38%); B6 0.61 mg vs 1.3 (47%); folate 386 µg vs 400 (97%); B12 0.19 µg vs 2.4 (8%); vitamin A 51 IU vs 900 (6%).
Interpretation: the diet is monotonous and based on polished rice, with almost no animal foods, fruits or green leafy vegetables. Thiamine is severely deficient (about one third of the RDA) - and actual intake is even lower because washing rice and discarding cooking water, and long cooking, destroy thiamine; B6, B12 and vitamin A are also grossly deficient; iron and folate appear just adequate on paper but the iron is non-haem iron from pulses with poor absorption. (If parboiled rice had been used, the rice alone would give about 1.36 mg thiamine.)"""),
    ("b. What is the most probable cause of the two deaths? Explain.", 10,
     [("Cause: thiamine (vitamin B1) deficiency - wet (cardiac) beriberi, possibly acute fulminant (shoshin) beriberi, leading to heart failure", 4),
      ("Explanation: symptoms match - oedema, paraesthesia/ numbness and weakness (dry beriberi/ peripheral neuropathy), dyspnoea, chest pain, tachycardia (high-output heart failure); diet gives only ~0.46 mg B1 (38% RDA) from polished rice; thiamine needed for carbohydrate metabolism (TPP); high-carbohydrate diet raises need; losses in washing/ cooking; reported cause of the Orong outbreak", 6)],
     """The most probable cause is thiamine (vitamin B1) deficiency - beriberi - and the two deaths were most likely due to wet (cardiac) beriberi, possibly the acute fulminant form (shoshin beriberi), which causes heart failure and death if thiamine is not given quickly.
Explanation: (1) The signs fit beriberi: peripheral oedema, tingling, numbness, weakness and difficulty in walking are the peripheral neuropathy of dry beriberi; breathlessness, chest pain, tachycardia and oedema are signs of the high-output heart failure of wet beriberi. (2) The school diet supplied only about 0.46 mg thiamine a day (38% of the RDA of 1.2 mg), because it was based on highly polished rice, which loses the thiamine-rich bran and germ; washing the rice and discarding the cooking water and long cooking destroy even more. (3) Thiamine, as thiamine pyrophosphate, is a coenzyme for pyruvate dehydrogenase and alpha-ketoglutarate dehydrogenase in carbohydrate metabolism; a high-carbohydrate (rice) diet increases the need, so nerves and heart muscle, which depend on glucose energy, fail first. (4) Adolescents in boarding schools have high needs and no other food sources. The investigation at the time reported vitamin B1 deficiency as the cause of the deaths. Thiamine injections bring rapid improvement, which also confirms the diagnosis."""),
    ("c. Plan a diet for the school correcting the micronutrient deficiencies that you found in your calculation.", 15,
     [("Principles: replace polished with parboiled/ fortified rice or add maize; daily pulses; add animal foods (egg, dry fish, meat) for B12/ B1; green leafy vegetables (saag) and yellow vegetables/ fruits for vitamin A/ folate; vitamin C for iron absorption; correct cooking (don't discard rice water, don't overwash)", 5),
      ("Day's menu for three meals (and snack) with quantities using the table foods", 6),
      ("Calculation showing RDA met: e.g. parboiled rice 450 g, maize 50 g, dal 60 g, channa 40 g, 2 eggs, dry fish 30 g, saag 100 g, pork 50 g, cabbage 100 g, potato 100 g, cheese 15 g -> iron ~ 22 mg, B1 ~ 1.9 mg, B6 ~ 1.9 mg, folate ~ 790 µg, B12 ~ 2.8 µg, vitamin A > 11,000 IU", 4)],
     """Principles: (1) replace polished rice with parboiled rice (or vitamin-fortified rice) and add maize; (2) keep pulses (dal, channa) daily; (3) add animal foods - eggs, dry fish, meat (pork is very rich in thiamine) - for B1, B12 and vitamin A; (4) add green leafy vegetables (saag) and other vegetables daily for vitamin A and folate, and fruits for vitamin C (better iron absorption); (5) cook correctly - do not over-wash rice, cook with just enough water (do not drain the starch water), avoid baking soda, cook vegetables briefly.
Day's plan per student:
- Breakfast: maize/ parboiled-rice porridge or kharang (maize 50 g, parboiled rice 100 g) with 1 boiled egg; channa curry 40 g; tea.
- Lunch: parboiled rice 175 g; dal 30 g; saag (leafy greens) curry 100 g; potato and cabbage curry (potato 50 g, cabbage 50 g) with 7 g cheese; 1 boiled egg.
- Dinner: parboiled rice 175 g; dal 30 g; pork curry 50 g or dry-fish curry 30 g (rotate, or small amounts of both); cabbage and potato curry (50 g each) with 8 g cheese.
- A seasonal fruit (orange, guava, banana) when available.
Calculation from the table (parboiled rice 450 g, maize 50 g, dal 60 g, channa 40 g, eggs 100 g, dry fish 30 g, saag 100 g, pork 50 g, cabbage 100 g, potato 100 g, cheese 15 g): iron about 21.6 mg (270% RDA); B1 about 1.93 mg (160%); B6 about 1.87 mg (144%); folate about 790 µg (197%); B12 about 2.8 µg (116%); vitamin A about 11,250 IU (well above the RDA). All deficiencies are corrected; where pork or fish is not served every day, give eggs daily and use fortified rice, and give thiamine supplements as advised by the health ministry."""),
    ("d. Explain the government programmes we have for some of the micronutrients.", 10,
     [("Iodine: universal salt iodisation (since the 1980s), monitoring of iodised salt and urinary iodine - IDD control", 2),
      ("Vitamin A: supplementation of children (6-59 months) and post-partum mothers; promotion of vitamin A-rich foods", 2),
      ("Iron/ folic acid: IFA tablets for pregnant and lactating women, weekly IFA for adolescents/ schoolchildren, deworming; anaemia control", 2),
      ("School and child nutrition: school feeding programme guidelines/ menus, fortified rice (from 2017) and fortified oil in school meals, vitamin B1/ B-complex supplementation in boarding schools after the neuropathy outbreaks, micronutrient powders for 6-23 month-old children", 2),
      ("Nutrition education, kitchen gardens and growth monitoring; programme run by the Ministry of Health (Nutrition Programme) with Ministry of Education, partners WFP/ UNICEF", 2)],
     """Bhutan's main micronutrient programmes (Ministry of Health Nutrition Programme, with the Ministry of Education, WFP and UNICEF):
1. Iodine deficiency disorders control - universal salt iodisation since the 1980s (only iodised salt is allowed for sale), with monitoring of salt iodine at production, shops and households and urinary iodine surveys; goitre fell sharply as a result.
2. Vitamin A - supplementation of children aged 6-59 months every six months and of mothers after delivery, with promotion of vitamin A-rich foods (green leafy vegetables, eggs, yellow fruits).
3. Anaemia control - iron and folic acid tablets for pregnant and lactating women, weekly iron-folic acid supplementation for adolescent schoolchildren, and regular deworming in schools and communities.
4. School nutrition - the school feeding programme with menus and guidelines for boarding schools; fortified rice (vitamins and minerals, including B1) introduced in school meals from 2017, and fortified oil (vitamins A and D); following the peripheral neuropathy outbreaks, vitamin B1 (thiamine) supplementation was given in affected boarding schools and cooking practices were corrected [FLAGGED - expert to confirm current scheme].
5. Young children - micronutrient powders (multiple micronutrient sachets) for children 6-23 months, breastfeeding and complementary feeding promotion, growth monitoring.
6. Nutrition education and support for school agriculture and kitchen gardens to diversify diets."""),
])
PATTERN = STANDARD
