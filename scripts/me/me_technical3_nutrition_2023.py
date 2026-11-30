"""ME Technical Paper III (Subject Specialisation Paper), Nutrition and Dietetics, BCSE 2023 - real paper (PDF sent by the founder, 30 Nov 2026).
Same layout as the 2025 paper (the latest): 30 MCQs; Part II short answers totalling 20 marks as one set (question 1's four
terms shown as separate items); Section B two compulsory case questions x 25.
Replaced by new MCQs (marked new): 3 (fibre recommendations - no option matches common guidelines of 25 g women/ 38 g men),
30 (vitamins D and K are both fat-soluble).
Repeat (already in the bank; recorded as a 2023 appearance): MCQ 26 (energy per gram).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2023, batch 1"
GROUP_TAG = "nutri2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "nutrition-dietetics"
ADDS_TO_PAPER = True  # 2025 is the latest Nutrition paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Nutrition and Dietetics"

MCQ = r"""[
{
"n": 1,
"stem": "Which of the following is an essential fatty acid that must be obtained from the diet?",
"opts": [
"Linoleic acid",
"Oleic acid",
"Stearic acid",
"Palmitic acid"
]
},
{
"n": 2,
"stem": "Which of the following nutrients is primarily responsible for forming connective tissues, such as tendons and ligaments?",
"opts": [
"Vitamin C",
"Vitamin D",
"Vitamin K",
"Vitamin A"
]
},
{
"n": 3,
"stem": "What is the recommended daily intake of dietary fiber for adult men and women, respectively?",
"opts": [
"20g, 30g",
"25g, 35g",
"30g, 40g",
"35g, 45g"
]
},
{
"n": 4,
"stem": "Which of the following is a water-soluble antioxidant vitamin?",
"opts": [
"Vitamin A",
"Vitamin C",
"Vitamin D",
"Vitamin E"
]
},
{
"n": 5,
"stem": "In the context of nutrition labeling, what does \"DV\" stand for?",
"opts": [
"Daily Vitamin",
"Dietary Value",
"Daily Value",
"Dietetic Variation"
]
},
{
"n": 6,
"stem": "Which of the following minerals is a critical component of hemoglobin, responsible for transporting oxygen in the blood?",
"opts": [
"Zinc",
"Magnesium",
"Iron",
"Calcium"
]
},
{
"n": 7,
"stem": "Which of the following nutrients plays a crucial role in maintaining bone health and reducing the risk of osteoporosis?",
"opts": [
"Vitamin D",
"Vitamin B12",
"Vitamin K",
"Vitamin E"
]
},
{
"n": 8,
"stem": "Which of the following dietary patterns is associated with reduced risk of heart disease and emphasizes consuming fish, fruits, vegetables, and whole grains?",
"opts": [
"Ketogenic diet",
"Mediterranean diet",
"Atkins diet",
"Paleo diet"
]
},
{
"n": 9,
"stem": "Which of the following hormones is primarily responsible for regulating hunger and satiety?",
"opts": [
"Leptin",
"Insulin",
"Glucagon",
"Estrogen"
]
},
{
"n": 10,
"stem": "What is the main function of cholecystokinin (CCK) in the digestive process?",
"opts": [
"Emulsify fats",
"Stimulate hunger",
"Promote insulin release",
"Trigger gallbladder contraction"
]
},
{
"n": 11,
"stem": "Which of the following vitamins is crucial for vision and is found in high amounts in carrots and sweet potatoes?",
"opts": [
"Vitamin A",
"Vitamin B6",
"Vitamin C",
"Vitamin E"
]
},
{
"n": 12,
"stem": "Which of the following fatty acids is considered heart-healthy and is abundant in olive oil and avocados?",
"opts": [
"Saturated fat",
"Trans fat",
"Monounsaturated fat",
"Polyunsaturated fat"
]
},
{
"n": 13,
"stem": "Which of the following minerals is a major component of bones and teeth, and is essential for muscle function and nerve transmission?",
"opts": [
"Zinc",
"Magnesium",
"Calcium",
"Potassium"
]
},
{
"n": 14,
"stem": "Which of the following is a good source of complete protein for vegetarians?",
"opts": [
"Lentils",
"Chickpeas",
"Soya Beans",
"Brown rice"
]
},
{
"n": 15,
"stem": "What is the primary function of lipase in the digestive process?",
"opts": [
"Break down proteins into amino acids",
"Convert carbohydrates into glucose",
"Emulsify fats for better absorption",
"Hydrolyze fats into fatty acids and glycerol"
]
},
{
"n": 16,
"stem": "Which of the following micronutrients is essential for the synthesis of thyroid hormones and is found in iodized salt and seafood?",
"opts": [
"Zinc",
"Iron",
"Iodine",
"Selenium"
]
},
{
"n": 17,
"stem": "Which of the following vitamins is necessary for the synthesis of collagen and is found in citrus fruits and bell peppers?",
"opts": [
"Vitamin C",
"Vitamin D",
"Vitamin K",
"Vitamin B12"
]
},
{
"n": 18,
"stem": "Which of the following food items is a good source of omega- 3 fatty acids, beneficial for heart health?",
"opts": [
"Butter",
"Chia seeds",
"Red meat",
"Processed cheese"
]
},
{
"n": 19,
"stem": "Which of the following health conditions is characterized by an immune system response to gluten, leading to intestinal damage and malabsorption of nutrients?",
"opts": [
"Diabetes mellitus",
"Celiac disease",
"Hypertension",
"Gout"
]
},
{
"n": 20,
"stem": "What is the primary function of bile in the digestive process?",
"opts": [
"Break down proteins into amino acids",
"Neutralize stomach acid",
"Emulsify fats for better absorption",
"Convert carbohydrates into glucose"
]
},
{
"n": 21,
"stem": "Which of the following nutrients is essential for the production of red blood cells and is found in foods like beef, spinach, and lentils?",
"opts": [
"Vitamin B12",
"Folic acid (folate)",
"Vitamin D",
"Vitamin K"
]
},
{
"n": 22,
"stem": "Which of the following is a type of soluble fiber that helps lower cholesterol levels and is found in oats and barley?",
"opts": [
"Cellulose",
"Lignin",
"Pectin",
"Beta-glucan"
]
},
{
"n": 23,
"stem": "Which of the following minerals is important for nerve transmission, muscle function, and maintaining fluid balance in the body?",
"opts": [
"Zinc",
"Magnesium",
"Iron",
"Sodium"
]
},
{
"n": 24,
"stem": "Which of the following health conditions is associated with excessive sodium intake and is a risk factor for heart disease and stroke?",
"opts": [
"Anemia",
"Osteoporosis",
"Hypertension",
"Diabetes mellitus"
]
},
{
"n": 25,
"stem": "What is the recommended daily intake of fruits and vegetables for adults?",
"opts": [
"1 serving",
"2 servings",
"5 servings",
"10 servings"
]
},
{
"n": 26,
"stem": "Which of the following nutrients provides the most energy per gram?",
"opts": [
"Protein",
"Carbohydrates",
"Fiber",
"Fats"
]
},
{
"n": 27,
"stem": "Which of the following blood pressure readings indicates hypertension?",
"opts": [
"120/80 mmHg",
"130/85 mmHg",
"135/90 mmHg",
"140/95 mmHg"
]
},
{
"n": 28,
"stem": "What is the desirable range for LDL cholesterol levels according to current guidelines?",
"opts": [
"Less than 100 mg/dL",
"100-129 mg/dL",
"130-159 mg/dL",
"160-189 mg/dL"
]
},
{
"n": 29,
"stem": "BMI of 29.1 kg/m2 falls into which category according to the World Health Organization (WHO) classification?",
"opts": [
"Normal weight",
"Overweight",
"Obese class I",
"Obese class II"
]
},
{
"n": 30,
"stem": "Which of the following vitamins is fat-soluble?",
"opts": [
"Vitamin C",
"Vitamin B12",
"Vitamin D",
"Vitamin K"
]
}
]"""
FIX = {}
KEY = {
    1: ("a", "Linoleic acid (omega-6) is essential."), 2: ("a", "Vitamin C is required to form collagen in connective tissue."), 4: ("b", "Vitamin C."),
    5: ("c", "Daily Value."), 6: ("c", "Iron is part of haem."), 7: ("a", "Vitamin D helps calcium absorption and bone health."), 8: ("b", "Mediterranean diet."),
    9: ("a", "Leptin signals satiety (energy stores) to the brain."), 10: ("d", "CCK triggers gallbladder contraction and pancreatic enzyme release."),
    11: ("a", "Vitamin A (beta-carotene)."), 12: ("c", "Monounsaturated fat."), 13: ("c", "Calcium."), 14: ("c", "Soya beans contain all essential amino acids."),
    15: ("d", "Lipase hydrolyses fats to fatty acids and glycerol."), 16: ("c", "Iodine."), 17: ("a", "Vitamin C."), 18: ("b", "Chia seeds (ALA omega-3)."),
    19: ("b", "Coeliac disease."), 20: ("c", "Bile emulsifies fats."), 21: ("b", "Folate (in spinach, lentils, liver/ beef)."), 22: ("d", "Oat and barley beta-glucan."),
    23: ("d", "Sodium is central to nerve impulses, muscle function and fluid balance."), 24: ("c", "Hypertension."), 25: ("c", "At least 5 servings (400 g) a day."),
    27: ("d", "140/90 mmHg or above is hypertension."), 28: ("a", "LDL below 100 mg/dL is desirable."), 29: ("b", "25.0-29.9 is overweight."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "WHO recommends that adults consume at least how much dietary fibre per day (from foods)?", ["5 g", "10 g", "25 g", "75 g"], "c",
            "WHO (2023) recommends at least 25 g naturally occurring dietary fibre per day for adults."),
    new_mcq(2, T, "Night blindness is an early sign of deficiency of", ["vitamin A", "vitamin K", "vitamin B12", "vitamin D"], "a",
            "Vitamin A is needed for rhodopsin in the retina; deficiency first causes night blindness."),
    new_mcq(3, T, "Alcohol provides approximately how many kilocalories per gram?", ["4", "7", "9", "0"], "b",
            "Alcohol gives about 7 kcal/g (fat 9, protein and carbohydrate 4)."),
]
SA = [
    ("1. Explain the following: a) Glycemic index (GI)", 2.5,
     [("Ranking (0-100) of carbohydrate foods by how fast they raise blood glucose compared with glucose/ white bread; low ≤55, high ≥70; examples", 2.5)],
     "The glycaemic index ranks carbohydrate-containing foods (0-100) by how quickly they raise blood glucose after eating compared with a reference (glucose = 100). Low-GI foods (55 or less - e.g. lentils, oats, red rice) raise glucose slowly; high-GI foods (70 or more - e.g. white bread, polished rice) raise it quickly. Low-GI diets help control diabetes and appetite."),
    ("1. Explain the following: b) Essential amino acids", 2.5,
     [("Amino acids the body cannot synthesise; must come from diet; nine: histidine, isoleucine, leucine, lysine, methionine, phenylalanine, threonine, tryptophan, valine; complete vs incomplete proteins", 2.5)],
     "Essential amino acids are those the body cannot make (or not in sufficient amounts) and must obtain from food: histidine, isoleucine, leucine, lysine, methionine, phenylalanine, threonine, tryptophan and valine. Animal proteins and soya provide all of them (complete proteins); cereals and pulses combined (e.g. rice with dal) complement each other."),
    ("1. Explain the following: c) Antioxidants", 2.5,
     [("Substances that prevent/ reduce oxidative damage by neutralising free radicals/ reactive oxygen species; examples vitamin C, E, beta-carotene, selenium, polyphenols; protect against chronic disease", 2.5)],
     "Antioxidants are substances that protect cells from damage by neutralising free radicals and reactive oxygen species produced during metabolism and by pollution or smoking. Dietary antioxidants include vitamins C and E, beta-carotene, selenium and plant polyphenols and flavonoids (fruits, vegetables, tea). Adequate intake may reduce the risk of heart disease, some cancers and ageing-related damage."),
    ("1. Explain the following: d) Recommended Dietary Allowance (RDA)", 2.5,
     [("Average daily intake sufficient to meet the nutrient needs of nearly all (97-98%) healthy people in a specific age/ sex/ life-stage group; based on EAR + 2 SD; used for planning diets", 2.5)],
     "The Recommended Dietary Allowance is the average daily intake of a nutrient that meets the requirements of nearly all (97-98%) healthy individuals of a given age, sex and life stage (e.g. pregnancy). It is set at the Estimated Average Requirement plus two standard deviations and is used to plan diets and assess adequacy."),
    ("2. Define basal metabolic rate (BMR) and explain its significance in weight management.", 5,
     [("Definition: energy expended at complete rest, post-absorptive, thermoneutral, awake, for vital functions; ~60-70% of total energy expenditure", 2), ("Significance: basis for calculating energy needs (BMR × activity factor), deficit for weight loss, factors (lean mass, age, sex), dieting lowers BMR, exercise/ muscle increases it", 3)],
     "BMR is the energy the body uses at complete rest - awake, lying down, after a 12-hour fast, in a comfortable temperature - to maintain vital functions such as breathing, circulation, temperature and cell activity; it makes up about 60-70% of daily energy expenditure. In weight management it is the starting point for calculating energy needs (BMR × physical activity level); a diet providing less energy than total expenditure causes weight loss. BMR is higher with more lean muscle and in men, and falls with age and with severe dieting (adaptive slowing), so strength training and moderate, not crash, diets help maintain it."),
    ("3. Compare and contrast saturated fats, unsaturated fats, and trans fats, and discuss their impact on heart health.", 5,
     [("Saturated: no double bonds, solid, animal fats/ ghee/ coconut oil - raise LDL", 1.5), ("Unsaturated (MUFA/ PUFA): double bonds, liquid oils, nuts, fish - lower LDL, omega-3 protective", 1.5), ("Trans: partially hydrogenated oils (vanaspati, bakery, fried snacks) - raise LDL and lower HDL, most harmful; recommendations (limit SFA <10% energy, avoid trans)", 2)],
     "Saturated fats have no double bonds and are usually solid at room temperature - butter, ghee, fatty meat, coconut and palm oil; high intake raises LDL cholesterol and heart disease risk. Unsaturated fats (monounsaturated - olive, mustard oil, avocado; polyunsaturated - sunflower, soybean oil, nuts, fish with omega-3) have one or more double bonds and are liquid; replacing saturated fat with them lowers LDL and heart disease risk, and omega-3s reduce triglycerides. Trans fats are mostly made by partial hydrogenation of oils (vanaspati, margarine, bakery and fried snacks); they raise LDL and lower HDL and are the most harmful, so should be avoided. Advice: saturated fat below 10% of energy, trans fat as low as possible (below 1%), choose unsaturated oils in moderation."),
]
for i, (s, mk, kp, mod) in enumerate(SA):
    Q.append(dict(key=f"S{i + 1}", real=True, type="short_answer", marks=mk, topic=T, group="me-technical-3-nutri2023-part2", pos=i + 1,
                  stem=f"Part II, question {s} ({mk} marks)", key_points=kp, model=mod))
C1 = """Question 1
A 50-year-old male presents with a body weight of 85 kg and a height of 175 cm. He is concerned about his recent weight gain and is experiencing symptoms of fatigue and shortness of breath during physical activity. His blood pressure is elevated at 150/95 mmHg, and blood tests reveal elevated fasting blood glucose levels of 160 mg/dL and triglycerides of 200 mg/dL."""
C2 = """Question 2
You are assigned to provide nutrition counselling to a 30-year-old female athlete who is preparing for a bodybuilding competition. She weighs 60 kg and is 165 cm tall. Her goal is to reduce body fat while maintaining muscle mass and strength."""
Q += case("nutri2023", 1, T, C1, items=[
    ("1. Based on the provided information, what are the possible health conditions the patient might be at risk for?", 5,
     [("Overweight (BMI 27.8; obese by Asian cut-off ≥27.5), hypertension (150/95), type 2 diabetes (FBG 160 ≥126), hypertriglyceridaemia - metabolic syndrome", 3), ("Risks: cardiovascular disease/ stroke, fatty liver, CKD, sleep apnoea", 2)],
     "BMI = 85/1.75² = 27.8 kg/m² - overweight (WHO) and obese by the Asian cut-off of 27.5. Blood pressure 150/95 mmHg indicates hypertension; fasting glucose 160 mg/dL (126 or more) indicates diabetes mellitus (to be confirmed by a repeat test or HbA1c); triglycerides 200 mg/dL show hypertriglyceridaemia. Together with likely central obesity these suggest metabolic syndrome, putting him at high risk of coronary heart disease, stroke, fatty liver, kidney disease and sleep apnoea (fatigue and breathlessness)."),
    ("2. Describe the nutritional assessment process for this patient, including relevant assessments and measurements.", 5,
     [("ABCD: Anthropometry (weight, height, BMI, waist circumference/ waist-hip ratio, body fat)", 1.5), ("Biochemical (FBG, HbA1c, lipid profile, liver/ kidney function, urine albumin)", 1), ("Clinical (BP, symptoms, medical/ drug history, physical signs)", 1), ("Dietary (24-h recall, food frequency, alcohol, eating pattern), plus physical activity and lifestyle", 1.5)],
     "Use the ABCD approach: Anthropometry - weight, height, BMI, waist circumference (high risk above 90 cm in Asian men), waist-hip ratio and body fat; Biochemical - fasting glucose, HbA1c, full lipid profile, liver and kidney function, uric acid, urine albumin; Clinical - blood pressure, history of symptoms, family history, medicines, smoking, examination for signs of complications; Dietary - 24-hour recall and food frequency (rice portion, sugar in suja/ tea, fried foods, alcohol, salt, fruit and vegetable intake), meal timing; plus physical activity level, sleep, stress and readiness to change."),
    ("3. Develop a comprehensive nutrition and lifestyle intervention plan to address the patient's health concerns.", 15,
     [("Goals: 5-10% weight loss (~0.5 kg/week), BP <140/90 (130/80), HbA1c <7%, TG <150", 2), ("Energy: deficit ~500 kcal/day (~1,800 kcal), balanced macros - complex low-GI carbs 45-55%, protein 15-20%, fat <30% (SFA <7-10%, no trans)", 4),
      ("Food choices: portion control (smaller rice, red rice/ whole grains), vegetables/ fruits, pulses, lean protein/ fish, limit sugar/ sweet drinks/ alcohol (TG), salt <5 g (DASH), cooking methods, regular meals", 4), ("Lifestyle: physical activity 150 min/week + resistance, stop smoking, sleep/ stress, self-monitoring", 3), ("Follow-up/ monitoring, medical treatment adherence, education, family involvement", 2)],
     "Goals: lose 5-10% of body weight (about 0.5 kg per week), bring BP below 140/90 (ideally 130/80), HbA1c below 7% and triglycerides below 150 mg/dL. Diet: an energy deficit of about 500 kcal/day (around 1,700-1,800 kcal), with 45-55% energy from complex, low-GI carbohydrates (red rice, whole wheat, millet, smaller portions of white rice), 15-20% protein (pulses, fish, lean meat, eggs, low-fat dairy) and less than 30% fat (saturated fat under 7-10%, no trans fat); at least 5 servings of vegetables and fruit, 25-30 g fibre; avoid sugar, sweet drinks and sweets; limit alcohol (it raises triglycerides); salt below 5 g/day - less salt in ema datshi, pickles and processed foods (DASH principles); grill, boil or steam instead of deep frying; regular meals without skipping. Lifestyle: at least 150 minutes per week of moderate activity such as brisk walking, building up gradually because of breathlessness, plus resistance exercise twice weekly; stop smoking; adequate sleep and stress management; self-monitoring of weight, glucose and BP. Follow-up every 2-4 weeks initially, adjust the plan, take prescribed medicines, and involve family members who cook."),
])
Q += case("nutri2023", 2, T, C2, items=[
    ("1. Calculate the athlete's BMI and classify it into the appropriate category.", 5,
     [("BMI = 60/1.65² = 22.0 kg/m²", 3), ("Normal weight (18.5-24.9; Asian 18.5-22.9); note BMI does not distinguish muscle from fat - body composition needed", 2)],
     "BMI = weight/height² = 60/(1.65)² = 60/2.72 = 22.0 kg/m² - normal weight (WHO 18.5-24.9; also normal by Asian cut-offs 18.5-22.9). For athletes BMI does not distinguish muscle from fat, so body composition (skinfolds, bioimpedance) should also be measured."),
    ("2. Assess the athlete's energy and macronutrient needs based on her bodybuilding goals and training regimen.", 5,
     [("Energy: BMR (Mifflin: 10×60 + 6.25×165 - 5×30 - 161 ≈ 1,320 kcal) × activity (1.6-1.8) ≈ 2,100-2,400 kcal; moderate deficit 300-500 kcal → ~1,800-2,000 kcal", 2), ("Protein high 1.6-2.2 g/kg (~100-130 g)", 1.5), ("Fat 20-30% energy (≥0.5-1 g/kg), carbohydrates remainder ~3-5 g/kg around training; hydration, micronutrients", 1.5)],
     "Energy: BMR (Mifflin-St Jeor) = 10 × 60 + 6.25 × 165 - 5 × 30 - 161 ≈ 1,320 kcal; with heavy training (activity factor about 1.6-1.8) maintenance is about 2,100-2,400 kcal; a moderate deficit of 300-500 kcal gives about 1,800-2,000 kcal/day for fat loss while preserving muscle. Protein: high, 1.6-2.2 g/kg (about 100-130 g/day) to maintain muscle. Fat: 20-30% of energy (at least 0.5-1 g/kg) for hormones. Carbohydrate: the rest, about 3-5 g/kg, concentrated around training to fuel workouts. Fluids at least 2.5-3 L/day plus sweat losses; adequate iron, calcium and vitamin D."),
    ("3. Design a meal plan that meets the athlete's nutritional needs, focusing on nutrient timing and food choices.", 10,
     [("Plan of 5-6 meals with portions providing ~1,800-2,000 kcal and ~110-130 g protein spread (20-40 g each meal)", 4), ("Nutrient timing: pre-workout carbs + protein (1-3 h before), post-workout protein (20-40 g) + carbs within ~1-2 h, protein before bed", 3), ("Food choices: lean proteins (eggs, chicken, fish, dal, paneer, soy), whole grains/ red rice, vegetables/ fruits, healthy fats, hydration; limit sugar/ alcohol/ fried food", 3)],
     "Example (about 1,900 kcal, 120 g protein): Breakfast (7 am) - 3 egg whites + 1 whole egg omelette with vegetables, 1 cup oats with milk, 1 fruit. Mid-morning - Greek yoghurt/ dahi with a handful of nuts. Lunch - 1 cup red rice, 120 g grilled chicken or fish (or paneer/ tofu for vegetarians), dal, large serving of vegetables/ salad. Pre-workout (1-2 h before evening training) - banana with peanut butter on whole-grain toast. Post-workout (within 1-2 h) - whey or milk shake (25-30 g protein) with fruit, or rice with lean meat. Dinner - 120 g fish or chicken, vegetables, small portion of whole-grain roti; before bed - milk or cottage cheese (casein). Spread protein evenly (20-40 g per meal), time carbohydrates around training, include healthy fats (nuts, seeds, olive/ mustard oil), drink water throughout, and limit sugary foods, alcohol and fried snacks; adjust weekly according to body composition and performance."),
    ("4. Discuss the potential risks of excessive dieting and restrictive eating behaviors in bodybuilding and provide recommendations for a balanced approach to nutrition.", 5,
     [("Risks: muscle loss, low energy availability/ RED-S (menstrual disturbance, bone loss), micronutrient deficiencies, fatigue/ poor performance, dehydration/ diuretic misuse, eating disorders, metabolic adaptation/ rebound weight gain", 3), ("Recommendations: gradual fat loss (0.5-1% body weight/week), adequate protein/ energy, no extreme cuts, diet breaks, professional guidance, monitoring health/ menstrual function, psychological support", 2)],
     "Risks: loss of muscle and strength; low energy availability (RED-S/ female athlete triad) with menstrual disturbances and bone loss; deficiencies of iron, calcium and vitamins; fatigue, poor recovery, injury and weakened immunity; dangerous dehydration and misuse of diuretics or laxatives before competition; disordered eating and body-image problems; metabolic slowdown and rebound weight gain after the competition. Recommendations: aim for gradual fat loss of about 0.5-1% of body weight per week, keep protein high and energy deficit moderate, avoid extreme cuts and water manipulation, include diet breaks and refeeds, eat varied whole foods, monitor health and menstrual function, and work with a qualified dietitian and seek psychological support if needed."),
])
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (6 questions)", "type": "short_answer", "count": 1, "marks_each": 20, "answer_any": None},
    {"title": "Section B: Two compulsory case questions", "type": "passage", "count": 2, "marks_each": 25, "answer_any": None},
]
