"""ME Technical Paper III (Subject Specialisation Paper), Nutrition and Dietetics, BCSE 2022 - real paper (PDF sent by the
founder, 30 Nov 2026). Re-laid to the 2025 layout (the latest): 30 MCQs; Part II short answers as one 20-mark set;
Section B two compulsory case questions x 25. It is ADDED to the pattern.
Re-layout: the 2022 paper had 4 short answers x 5 and Case I OR Case II x 50. Part II is kept as one set (short answer
2's calculation is shown as two items, a) 3 marks and b) 2 marks). Both cases are kept as the two compulsory questions,
each re-marked from 50 to 25: Case I questions 5/10/15/10/10 -> 3/5/7/5/5; Case II 5/5/10/5/10/15 -> 3/2/5/3/5/7.
Case I Q3 "Draw the food guide pyramid" now reads "draw or describe" (typed answers); Q5 "Arthrometry" fixed to
"Anthropometry". Typos fixed in MCQ 3, 18, 19, 21, 28 options.
Repeats (already in the bank; recorded as 2022 appearances, not loaded again): MCQ 1 (definition of fortification -
2025 MCQ 25), MCQ 9 (folate and neural tube defects - 2025 MCQ 7), MCQ 23 (vitamin C/ citrus improves iron absorption -
2025 MCQ 21), short answer 1 (steps of the Nutrition Care Process - 2024 Part II question 6). So this paper loads
27 MCQs; Part II keeps the latest layout's 20 marks with one new short answer (marked new) in place of the repeat.
Replaced by a new MCQ (marked new): 22 (metabolic syndrome criteria - no option is correct: FBS criterion is >= 100,
HDL criterion is LOW HDL, LDL is not a criterion).
MCQ 27: WHO 2009 SAM criteria are weight-for-height < -3 SD OR MUAC < 115 mm (either one); option c is the intended answer.
No figures (the juice nutrition panel in short answer 2 is given as text).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1"
GROUP_TAG = "nutri2022"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "nutrition-dietetics"
ADDS_TO_PAPER = True  # 2025 is the latest Nutrition paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Nutrition and Dietetics"

MCQ = r"""[
{
"n": 1,
"stem": "The process by which nutrients are added to foods to improve the quality of the food is:",
"opts": [
"Enrichment",
"Fermentation",
"Fortification",
"Radiation"
]
},
{
"n": 2,
"stem": "Indicator of iron deficiency anaemia for pregnant women is:",
"opts": [
"Hemoglobin < 11g/100 ml",
"Hemoglobin < 12g/100 ml",
"Hemoglobin < 13g/100 ml",
"Hemoglobin < 14g/100 ml"
]
},
{
"n": 3,
"stem": "Fatty acids with 4 to 6 carbon atoms, produced in the human colon are:",
"opts": [
"Non-essential fatty acids",
"Medium-chain fatty acids",
"Short-chain fatty acids",
"Long-chain fatty acids"
]
},
{
"n": 4,
"stem": "Thiamine deficiency causes:",
"opts": [
"Night blindness",
"Arthritis",
"Wernicke’s Encephalopathy",
"Scurvy"
]
},
{
"n": 5,
"stem": "The primary emphasis in the dietary management of gas production in the colon is to reduce the intake of carbohydrates like:",
"opts": [
"Yoghurt",
"Legumes and fermentable starches",
"Wheat",
"Rice"
]
},
{
"n": 6,
"stem": "__________ refers to the growth of malignant tissue that spreads to surrounding tissues or organs.",
"opts": [
"Neutropenia",
"Metastasis",
"Cachexia",
"Neoplasm"
]
},
{
"n": 7,
"stem": "A cluster of metabolic disorders, including type 2 diabetes mellitus, hypertension, and dyslipidemia, that is characterized by insulin resistance is:",
"opts": [
"Caplan’s syndrome",
"Babinski syndrome",
"Diploid syndrome",
"Metabolic syndrome"
]
},
{
"n": 8,
"stem": "A malabsorption syndrome resulting from major resections of the small bowel; characterized by diarrhea, steatorrhea, and malnutrition is:",
"opts": [
"Crohn’s disease",
"Diverticulitis",
"Short bowel syndrome",
"Sprue"
]
},
{
"n": 9,
"stem": "Developmental anomaly, related to a folic acid deficiency in infants is:",
"opts": [
"Neural crest defect",
"Encephalopathy",
"Neural tube defects",
"Neonatal Jaundice"
]
},
{
"n": 10,
"stem": "The complex of symptoms that involve weight loss and lessening of the body’s fat and muscle stores that accompany advanced cancer is:",
"opts": [
"Cachexia",
"Hypogeusia",
"Dysgeusia",
"Ageusia"
]
},
{
"n": 11,
"stem": "Gathering and evaluating a patient’s medical, nutritional, physical examination, laboratory data, and medication history is:",
"opts": [
"Nutritional assessment",
"Nutrition intervention",
"Nutrition screening",
"Nutrition diagnosis"
]
},
{
"n": 12,
"stem": "The process of adding hydrogen across the unsaturated fatty acid double bond of oil to increase saturation is:",
"opts": [
"Emulsification",
"Deamination",
"Hydrogenation",
"Transamination"
]
},
{
"n": 13,
"stem": "The android obesity is most commonly found in:",
"opts": [
"Elderly",
"Male",
"Female",
"Children"
]
},
{
"n": 14,
"stem": "Which one of the following is the symptom of goiters disease?",
"opts": [
"Very short",
"Swelling in the neck",
"Swelling in both hands",
"Extremely Tall"
]
},
{
"n": 15,
"stem": "Example of non-communicable disease is:",
"opts": [
"Cancer",
"Enteritis",
"Diarrhea",
"Tuberculosis"
]
},
{
"n": 16,
"stem": "An abnormal accumulation of fluid in the intercellular tissue spaces or body cavities is known as:",
"opts": [
"Alkalosis",
"Edema",
"Acidosis",
"Intoxication"
]
},
{
"n": 17,
"stem": "A complication caused by both enteral and parenteral feeding is:",
"opts": [
"Tube obstruction",
"Thrombophlebitis",
"Refeeding syndrome",
"Aspiration"
]
},
{
"n": 18,
"stem": "Provision of nutrients into the gastrointestinal tract through a tube or catheter when oral intake is inadequate:",
"opts": [
"Parenteral nutrition",
"Nasal feeding",
"Transitional nutrition",
"Enteral nutrition"
]
},
{
"n": 19,
"stem": "Pregnancy-induced hypertension with proteinuria developing after the 20th week of gestation is:",
"opts": [
"Gestational diabetes",
"Hyperemesis gravidarum",
"Preeclampsia",
"Ptyalism"
]
},
{
"n": 20,
"stem": "Bitots Spot is a deficiency symptom caused by:",
"opts": [
"Vitamin A",
"Vitamin D",
"Vitamin K",
"Vitamin E"
]
},
{
"n": 21,
"stem": "Which of the following hormones controls a hyperglycemic state?",
"opts": [
"Cortisol",
"Glucagon",
"Epinephrine",
"Insulin"
]
},
{
"n": 22,
"stem": "Following are the criteria for diagnosis of metabolic syndrome:\ni. Abdominal obesity\nii. Fasting blood sugar < 100 mg/dl\niii. Elevated blood pressure\niv. High HDL cholesterol level\nv. High LDL cholesterol level",
"opts": [
"Correct options are i, iii, iv",
"Correct options are ii, iii, & v",
"Correct options are i, ii & iii",
"Correct options are i, iii & v"
]
},
{
"n": 23,
"stem": "Adding __________ to a breakfast of cereal will help your body to absorb iron.",
"opts": [
"milk",
"orange juice",
"coffee",
"water"
]
},
{
"n": 24,
"stem": "A diet high in Saturated Fat can be linked to which of the following?",
"opts": [
"Cholera",
"Anorexia",
"Cardiovascular disease",
"Kidney Failure"
]
},
{
"n": 25,
"stem": "Angular stomatitis and glossitis are characteristic symptoms of deficiency of:",
"opts": [
"Niacin",
"Folic acid",
"Thiamin",
"Riboflavin"
]
},
{
"n": 26,
"stem": "Parenteral Nutrition involves provision of nutritional support through:",
"opts": [
"Mouth",
"Nose",
"Gastro Intestinal tract",
"Veins"
]
},
{
"n": 27,
"stem": "Cut off for severe acute malnutrition in children (6-60 months) as recommended by WHO (2009) are:",
"opts": [
"Weight for height between –3SD and -2SD and MUAC <110mm",
"Weight for height <-2SD and MUAC <115mm",
"Weight for height<-3SD and MUAC <115mm",
"Weight for height<-3SD and MUAC <110mm"
]
},
{
"n": 28,
"stem": "1 Kcal is equivalent to:",
"opts": [
"4184 KJ",
"4.184 MJ",
"4.184 KJ",
"4.4184 MJ"
]
},
{
"n": 29,
"stem": "The RDA of a nutrient is usually set at what level above the estimated average requirement?",
"opts": [
"1 SD",
"2 SD",
"Between 1 SD and 2 SD",
"Between 2 SD and 3 SD"
]
},
{
"n": 30,
"stem": "B12 deficiency can result in:",
"opts": [
"Pernicious anemia",
"Neural Tube defects",
"Night blindness",
"Beri Beri"
]
}
]"""

KEY = {
    2: ("a", "WHO: anaemia in pregnancy is haemoglobin below 11 g/dL."), 3: ("c", "Colonic bacteria ferment fibre to short-chain fatty acids (acetate, propionate, butyrate)."),
    4: ("c", "Thiamine (B1) deficiency causes beriberi and Wernicke's encephalopathy."), 5: ("b", "Legumes and fermentable starches/ oligosaccharides are fermented in the colon, producing gas."),
    6: ("b", "Metastasis is the spread of malignant tissue to other tissues or organs."), 7: ("d", "Metabolic syndrome clusters insulin resistance, central obesity, hypertension, dyslipidaemia and hyperglycaemia."),
    8: ("c", "Short bowel syndrome follows major small-bowel resection."), 10: ("a", "Cancer cachexia is loss of fat and muscle with advanced cancer."),
    11: ("a", "Nutrition assessment collects and interprets medical, dietary, physical, laboratory and medication data."), 12: ("c", "Hydrogenation adds hydrogen to double bonds, making oils more saturated."),
    13: ("b", "Android (apple-shaped, central) obesity is typical of men."), 14: ("b", "Goitre is an enlarged thyroid, seen as a swelling in the neck."),
    15: ("a", "Cancer is a non-communicable disease."), 16: ("b", "Oedema is abnormal fluid accumulation in tissue spaces or body cavities."),
    17: ("c", "Refeeding syndrome can occur with oral, enteral or parenteral feeding of a malnourished patient."), 18: ("d", "Enteral nutrition delivers nutrients into the GI tract by tube."),
    19: ("c", "Pre-eclampsia: new hypertension with proteinuria after 20 weeks of gestation."), 20: ("a", "Bitot's spots are a sign of vitamin A deficiency (xerophthalmia)."),
    21: ("d", "Insulin lowers blood glucose; cortisol, glucagon and adrenaline raise it."), 24: ("c", "High saturated fat raises LDL cholesterol and cardiovascular disease risk."),
    25: ("d", "Angular stomatitis, cheilosis and glossitis are classic signs of riboflavin (B2) deficiency."), 26: ("d", "Parenteral nutrition is given intravenously."),
    27: ("c", "WHO 2009: severe acute malnutrition = weight-for-height below -3 SD or MUAC below 115 mm (or bilateral oedema)."), 28: ("c", "1 kcal = 4.184 kJ."),
    29: ("b", "RDA = EAR + 2 SD, covering 97-98% of healthy people."), 30: ("a", "Vitamin B12 deficiency (lack of intrinsic factor) causes pernicious (megaloblastic) anaemia."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "Which of the following is one of the diagnostic criteria for metabolic syndrome (NCEP ATP III/ IDF)?",
            ["Low HDL cholesterol", "High LDL cholesterol", "Fasting blood sugar below 100 mg/dL", "Low serum triglycerides"], "a",
            "Criteria: central obesity, raised triglycerides, LOW HDL, raised BP and fasting glucose of 100 mg/dL or more; LDL is not a criterion."),
]
JUICE = """Many Bhutanese today believe that juice is a healthy drink. The nutrition information panel for 1000 mL of fresh fruit juice (one serving) is:
Energy: 1440 kcal
Protein: 10 g
Total fat: 0.9 g (saturated fat 0.2 g)
Total carbohydrate: 300 g (sugars 70 g)
Sodium: 19 mg"""
SA = [
    ("S2a", f"Part II, question 2. {JUICE}\n\na) Carbohydrates provide 4 kcal of energy per gram. Calculate the proportion (%) of the total energy of one serving of juice that comes from carbohydrates. Show your calculations and round your answer to the nearest whole number. (3 marks)", 3,
     [("Energy from carbohydrate = 300 g x 4 kcal/g = 1200 kcal", 1.5), ("Proportion = 1200/1440 x 100 = 83.3% ≈ 83%", 1.5)],
     "Energy from carbohydrate = 300 g x 4 kcal/g = 1200 kcal. Proportion of total energy = (1200 ÷ 1440) x 100 = 83.3%, which rounds to 83%. So most of the juice's energy comes from carbohydrate (sugar), which is why juice is not as healthy as people think - whole fruit is better."),
    ("S2b", f"Part II, question 2. {JUICE}\n\nb) Calculate the total calories provided by protein and the proportion (%) it contributes to the total energy. Show your calculations and round your answer to the nearest whole number. (2 marks)\n(i) Calories from protein = ? kcal (1 mark)\n(ii) Proportion = ? % (1 mark)", 2,
     [("(i) Protein energy = 10 g x 4 kcal/g = 40 kcal", 1), ("(ii) Proportion = 40/1440 x 100 = 2.8% ≈ 3%", 1)],
     "(i) Calories from protein = 10 g x 4 kcal/g = 40 kcal.\n(ii) Proportion = (40 ÷ 1440) x 100 = 2.78%, which rounds to 3% of the total energy - juice is a very poor source of protein."),
    ("S3", "Part II, question 3. Explain vitamin D. (5 marks)", 5,
     [("Nature and sources: fat-soluble; D3 (cholecalciferol) made in skin by UVB sunlight and from fish liver oils, oily fish, egg yolk, fortified foods; D2 (ergocalciferol) from plants/ mushrooms", 1),
      ("Metabolism: hydroxylated in the liver to 25-hydroxyvitamin D (status marker), then in the kidney to active 1,25-dihydroxyvitamin D (calcitriol), regulated by PTH", 1),
      ("Functions: increases intestinal calcium and phosphate absorption, bone mineralisation, calcium homeostasis; muscle, immune and cell functions", 1.5),
      ("Deficiency: rickets (children), osteomalacia (adults), osteoporosis/ fractures, hypocalcaemia/ tetany; risk groups (little sun, dark skin, elderly, breastfed infants, covering clothing)", 1),
      ("Requirement and toxicity: about 400-600 IU (10-15 µg)/day (800 IU elderly); excess causes hypercalcaemia, kidney stones, calcification", 0.5)],
     "Vitamin D is a fat-soluble vitamin that acts like a hormone. Sources: vitamin D3 (cholecalciferol) is made in the skin when it is exposed to ultraviolet-B sunlight and is found in fish liver oils, oily fish, egg yolk, liver and fortified milk; vitamin D2 (ergocalciferol) comes from plants and UV-exposed mushrooms. Metabolism: it is converted in the liver to 25-hydroxyvitamin D (the form measured to assess status) and in the kidney to the active form 1,25-dihydroxyvitamin D (calcitriol), under the control of parathyroid hormone. Functions: increases absorption of calcium and phosphate from the gut, helps mineralise bones and teeth, maintains blood calcium levels (with PTH), and supports muscle function, immunity and cell growth. Deficiency causes rickets in children (bowed legs, delayed growth), osteomalacia in adults (bone pain, weakness) and contributes to osteoporosis and fractures; at-risk groups are breastfed infants, elderly people, people with dark skin or little sun exposure, and those with fat malabsorption or kidney/liver disease. Requirement: about 400 IU (10 µg) a day for infants and 600 IU (15 µg) for most adults (800 IU over 70). Excess from supplements is toxic - hypercalcaemia, nausea, kidney stones and calcification of soft tissues."),
    ("S4", "Part II, question 4. What are the functions of protein? (5 marks)", 5,
     [("Growth, maintenance and repair of body tissues (muscle, skin, organs); structural proteins - collagen, keratin, actin/ myosin", 1),
      ("Enzymes and hormones (e.g. digestive enzymes, insulin, growth hormone)", 1), ("Immunity: antibodies (immunoglobulins); blood clotting (fibrinogen)", 1),
      ("Transport and storage (haemoglobin, albumin, transferrin, lipoproteins, ferritin); fluid balance (oncotic pressure) and acid-base buffering", 1),
      ("Energy source (4 kcal/g) when carbohydrate/ fat is insufficient; gluconeogenesis; neurotransmitters/ other compounds", 1)],
     "1. Growth, maintenance and repair: protein builds and replaces body tissues - muscle, skin, organs, bone matrix - and structural proteins such as collagen, keratin, actin and myosin give strength and allow movement. 2. Enzymes and hormones: all enzymes (e.g. digestive enzymes) and many hormones (insulin, glucagon, growth hormone) are proteins that control body reactions. 3. Immunity and clotting: antibodies (immunoglobulins) fight infection; fibrinogen and other clotting factors stop bleeding. 4. Transport, storage and balance: haemoglobin carries oxygen, albumin, transferrin and lipoproteins carry nutrients and drugs, ferritin stores iron; plasma proteins maintain fluid balance (oncotic pressure - low protein causes oedema) and act as acid-base buffers. 5. Energy: protein provides 4 kcal/g and can be used for energy and glucose (gluconeogenesis) when carbohydrate and fat intake is inadequate; amino acids also form neurotransmitters and other compounds."),
]
for i, (k, s, mk, kp, mod) in enumerate(SA):
    Q.append(dict(key=k, real=True, type="short_answer", marks=mk, topic=T, group="me-technical-3-nutri2022-part2", pos=i + 1,
                  stem=s, key_points=kp, model=mod))
# New (marked new): short answer 1 repeated a live question, so this keeps Part II at the latest layout's 20 marks.
Q.append(dict(key="SN1", real=False, new=True, type="short_answer", marks=5, topic=T, group="me-technical-3-nutri2022-part2", pos=len(SA) + 1,
              stem="Part II, question 5. What is meant by the \"double burden of malnutrition\"? Give two ways it can appear in a population and two actions a dietitian can take to address it. (5 marks)",
              key_points=[("Definition: undernutrition (stunting, wasting, micronutrient deficiency) and overweight/ obesity or diet-related NCDs occurring together", 1),
                          ("Can appear in the same population, the same household or the same person over the life course", 1),
                          ("Two examples, e.g. a stunted child with an overweight mother; anaemia alongside rising obesity/ diabetes in adults", 1),
                          ("Two actions, e.g. promote breastfeeding and diverse diets; limit sugary drinks and processed foods; growth and BMI monitoring; school meal and nutrition education", 2)],
              model="The double burden of malnutrition is the presence of undernutrition (stunting, wasting, underweight or micronutrient deficiencies such as anaemia) together with overweight, obesity or diet-related non-communicable diseases (such as diabetes and hypertension). It can occur within the same population, the same household (for example a stunted child living with an overweight mother) or even the same person at different stages of life (a child stunted in early life who later becomes obese). Another example is a community where many women are anaemic while adult obesity and diabetes are rising. A dietitian can address both sides at once with 'double-duty' actions: promoting exclusive breastfeeding and diverse, nutrient-rich diets; counselling families to limit sugary drinks, refined snacks and highly processed foods; monitoring children's growth and adults' BMI and waist circumference; and supporting school meals and nutrition education that improve diet quality rather than just calories."))
C1 = """Question 1: Nutrition assessment in a man with COPD
Tenzin is a 42-year-old man with severe chronic obstructive pulmonary disease (COPD). He has been referred to your clinic for a nutrition assessment. Tenzin looks pale and has very little energy. His health affects his day-to-day functions and he is very limited in what he is able to do. He has never seen a dietitian before.
Weight history: height 168 cm; current weight 49 kg; usual weight 62 kg. The weight loss has occurred gradually over the last 6 years. Tenzin has had 5 hospital admissions this year. To feel much better, Tenzin must reach a goal weight of 62 kg.
Diet history:
Breakfast: 1 slice of bread and 1 cup of tea.
Lunch: 1 small bowl of rice.
Dinner: ½ cup of soup, a small amount of rice with 2 eggs and ½ cup of vegetables (sometimes too tired to eat).
Snacks: rarely."""
C2 = """Question 2: Weight management for a mother with obesity
Pema is a 43-year-old mother who has gained 24 kg since the birth of her youngest child 5 years ago. She is 163 cm tall and weighs 82 kg, with a BMI of 30.9 kg/m². Her waist circumference is 37 inches. She eats very little during the day when she is busy with her work, but she has cravings for sweets late into the night. She has a family history of diabetes and is worried that she may get the disease. Her recent medical check-up showed mildly elevated blood pressure, but all her blood tests were normal, including blood glucose and cholesterol. She loves to cook for her family, none of whom are overweight. She has started walking early in the mornings in a renewed effort to lose weight and get back in shape."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("nutri2022", 1, T, C1, items=[
    it("1. Calculate Tenzin's BMI and explain the severity of his condition based on the cut-off categories.", 3,
       [("BMI = 49 / 1.68² = 49 / 2.82 = 17.4 kg/m²", 1.5), ("Underweight (< 18.5; 17.0-18.4 = mild/ grade 1 thinness); with 21% loss of usual weight, low BMI in COPD (< 21) means malnutrition and poor prognosis", 1.5)],
       "BMI = weight (kg) / height (m)² = 49 / (1.68)² = 49 / 2.82 = 17.4 kg/m². By WHO cut-offs (underweight below 18.5; 17.0-18.4 mild, 16.0-16.9 moderate, below 16 severe thinness) he is underweight (grade 1 thinness). The severity is greater than the BMI alone suggests: he has lost 13 kg, 21% of his usual weight, and in COPD a BMI below about 21 kg/m² and weight loss are linked with muscle wasting, more exacerbations and admissions, and higher mortality - he is malnourished."),
    it("2. Provide a summary nutrition assessment for Tenzin, based on his weight and activity status, noting any assumptions made.", 5,
       [("Weight status: 49 kg, 79% of usual weight, 13 kg (21%) loss, BMI 17.4 - chronic disease-related malnutrition; pale (possible anaemia), low energy", 1.5),
        ("Activity: very limited/ sedentary but high energy cost of breathing in COPD; needs: ~35-40 kcal/kg ≈ 1,700-2,000 kcal and protein 1.2-1.5 g/kg ≈ 60-75 g/day for repletion", 1.5),
        ("Intake estimate (stating assumptions: tea with milk and sugar, small bowl ≈ 1 cup rice): about 650-800 kcal and 25 g protein/day - < 50% of needs; low fruit, vegetables, dairy, protein", 1.5),
        ("Nutrition diagnosis/ PES: inadequate energy-protein intake related to dyspnoea and fatigue, as evidenced by intake and weight loss; refeeding risk; need for biochemistry (Hb, albumin)", 0.5)],
       "Weight status: current weight 49 kg is 79% of his usual 62 kg - a loss of 13 kg (21%) over 6 years - with BMI 17.4 kg/m²: chronic disease-related (COPD) malnutrition with likely loss of muscle mass; he looks pale (possible anaemia) and has little energy. Activity status: his daily activity is very limited (sedentary, activity factor about 1.2), but breathing in severe COPD costs extra energy and the five admissions this year (infections, steroids) raise needs further. Estimated needs for repletion: about 35-40 kcal/kg = 1,700-2,000 kcal/day (Harris-Benedict BMR about 1,300 kcal x activity 1.2 x stress 1.3 ≈ 2,000 kcal), protein 1.2-1.5 g/kg = 60-75 g/day, fluid about 1.5-2 L. Estimated intake (assumptions: the tea has milk and sugar, a 'small bowl' of rice is about 1 cup cooked, soup is clear vegetable soup, no snacks, and some dinners are missed): bread 70 kcal + tea 60 kcal + rice at lunch about 200 kcal + dinner (soup 30, rice 150, 2 eggs 150, vegetables 25) ≈ 650-700 kcal and about 25 g protein - well under half his needs, with almost no fruit, dairy or extra protein. Nutrition diagnosis: inadequate energy and protein intake related to breathlessness, fatigue and poor appetite, as evidenced by intake of about 40% of needs, 21% weight loss and BMI 17.4. Further data needed: haemoglobin, albumin, electrolytes (refeeding risk), medications (steroids) and any swallowing or chewing problems."),
    it("3. Compare the diet history against the recommendations of the core food groups in the Food Guide Pyramid. Draw (or describe layer by layer) the food guide pyramid and indicate the adequacy of each core food group.", 7,
       [("Pyramid layers: base grains/ cereals (6-11 servings); vegetables (3-5) and fruits (2-4); milk/ dairy (2-3) and meat, eggs, legumes, nuts (2-3); top fats, oils, sweets (use sparingly)", 2),
        ("Grains: about 3-4 servings (1 bread, 2-3 rice) - inadequate", 1), ("Vegetables: ½ cup ≈ 1 serving, irregular - inadequate; fruits: none - inadequate", 1.5),
        ("Dairy: only a little milk in tea (if any) - inadequate", 1), ("Meat/ eggs/ legumes: 2 eggs ≈ 1 serving - inadequate; fats/ oils: very low - could add for energy", 1.5)],
       """Food Guide Pyramid (from base to top): (1) base - bread, cereals, rice and pasta, 6-11 servings a day; (2) vegetables 3-5 servings and fruits 2-4 servings; (3) milk, yoghurt and cheese 2-3 servings and meat, poultry, fish, dry beans, eggs and nuts 2-3 servings; (4) top - fats, oils and sweets, use sparingly.
Comparison with Tenzin's diet:
Grains: 1 slice of bread + 1 small bowl of rice + a small amount of rice ≈ 3-4 servings - inadequate (below 6).
Vegetables: ½ cup at dinner ≈ 1 serving, and missed when too tired - inadequate (below 3).
Fruits: none - inadequate (0 of 2-4).
Milk group: only milk in tea, if any - inadequate (below 2).
Meat, eggs and legumes: 2 eggs ≈ 1 serving - inadequate (below 2), so protein is low.
Fats, oils and sweets: very little (sugar in tea) - not excessive; in his case extra healthy fats are useful to raise energy.
Overall every core food group is below recommendations, explaining his low energy, protein, iron and micronutrient intake."""),
    it("4. Identify and justify the optimal clinical goals and objectives of dietary management for Tenzin, in order of priority. Include quantifiable goals.", 5,
       [("1. Stop further weight loss and meet needs: within 2 weeks reach ~1,800-2,000 kcal and 60-75 g protein/day (increase gradually - refeeding risk)", 1.5),
        ("2. Gradual weight gain 0.5-1 kg/month (0.25 kg/week) towards 62 kg; first BMI ≥ 18.5 (≥ 52 kg) in about 3-6 months", 1.5),
        ("3. Preserve/ build muscle and improve strength and breathing function (with pulmonary rehabilitation/ exercise); fewer admissions", 1),
        ("4. Correct micronutrient deficits (anaemia, vitamin D/ calcium if on steroids) and make eating easier (small frequent energy-dense meals, eat when least breathless, oral supplements)", 1)],
       "1. Stop weight loss by meeting energy and protein needs (highest priority - ongoing loss worsens breathing muscles and immunity): increase intake step by step to about 1,800-2,000 kcal and 60-75 g protein a day within 2 weeks, using six small, energy- and protein-dense meals plus oral nutritional supplements; start gradually and check electrolytes because of refeeding risk. 2. Restore weight gradually: gain about 0.25 kg a week (1 kg a month), first reaching BMI 18.5 (about 52 kg) in 3-6 months, then working towards his goal of 62 kg over 12 months or more - realistic for someone with severe COPD. 3. Preserve and rebuild muscle mass and function: adequate protein spread through the day with light resistance exercise or pulmonary rehabilitation, aiming to improve handgrip strength and walking distance and reduce admissions (for example fewer than 2 next year). 4. Correct micronutrient deficiencies and support symptom control: treat anaemia (iron, folate, B12 as indicated), adequate calcium and vitamin D (osteoporosis risk with steroids), avoid large meals that cause bloating and breathlessness, rest before meals and use oxygen while eating if prescribed."),
    it("5. Prepare a plan to evaluate the effectiveness of your intervention in terms of Anthropometry, Biochemistry, Clinical and Dietary (ABCD) measures.", 5,
       [("A: weight every 1-2 weeks (target 0.25 kg/week), BMI, MUAC/ triceps skinfold, handgrip strength", 1.5), ("B: Hb, albumin/ prealbumin, electrolytes (phosphate, K, Mg in first week - refeeding), vitamin D/ glucose as needed", 1),
        ("C: energy level, breathlessness, appetite, functional capacity (6-minute walk, daily activities), infections/ hospital admissions, GI tolerance", 1.5), ("D: food diary/ 24-h recall, calorie and protein counts vs targets, supplement intake; review monthly and adjust", 1)],
       "Anthropometry: weigh every 1-2 weeks (same scale, same time) aiming for about 0.25 kg/week; recalculate BMI monthly; measure mid-upper arm circumference and triceps skinfold for muscle and fat stores; handgrip strength as a functional measure of muscle. Biochemistry: haemoglobin (pallor/ anaemia), serum albumin or prealbumin, electrolytes including phosphate, potassium and magnesium daily for the first few days of increased feeding (refeeding syndrome), and vitamin D, blood glucose and arterial gases as needed. Clinical: energy level, breathlessness during meals, appetite, bowel habits and tolerance of supplements, functional capacity (6-minute walk test, ability to do daily activities), number of chest infections and hospital admissions, and use of steroids. Dietary: 3-day food diary or 24-hour recall at each visit, calorie and protein counts compared with targets (1,800-2,000 kcal, 60-75 g protein), amount of supplement taken and food group servings. Review every 2-4 weeks, compare with the goals and adjust the plan."),
])
Q += case("nutri2022", 2, T, C2, items=[
    it("1. Based on her health history and physical measurements, describe how you would determine the seriousness of Pema's weight in relation to her health.", 3,
       [("BMI 30.9 = obese class I (WHO ≥ 30; obese by Asian cut-off ≥ 27.5)", 1), ("Waist 37 in ≈ 94 cm > 80 cm (Asian/ IDF women) and > 88 cm (WHO) - central obesity, high risk", 1),
        ("Comorbidities/ risk factors: mildly raised BP, family history of diabetes, 24 kg gain in 5 years, night eating; normal glucose/ lipids - high risk but no disease yet (e.g. Edmonton stage 1)", 1)],
       "Use BMI, waist circumference and the presence of risk factors or disease. BMI 30.9 kg/m² is obesity class I by WHO (30-34.9) and obese by the Asian cut-off (27.5 or more). Her waist of 37 inches (about 94 cm) is above 80 cm (Asian/IDF cut-off for women) and above 88 cm (WHO), showing central (abdominal) obesity, which carries the greatest metabolic risk. Risk factors: mildly raised blood pressure, family history of diabetes, rapid gain of 24 kg in 5 years, and a pattern of night-time sweet eating; her blood glucose and cholesterol are still normal. So her weight carries a high risk of type 2 diabetes, hypertension and heart disease, but she has no established complications yet (for example Edmonton Obesity Staging stage 1) - an ideal time to intervene."),
    it("2. What would be a reasonable amount of weight for Pema to lose over the next three months?", 2,
       [("About 0.5 kg/week → about 5-6 kg in 3 months (up to 1 kg/week ≈ 12 kg maximum); i.e. 5-10% of body weight (4-8 kg) as the first goal; justified by health benefits and sustainability", 2)],
       "A safe, sustainable rate is about 0.5 kg (up to 1 kg) per week, from an energy deficit of about 500 kcal/day. Over 3 months that is about 5-6 kg (no more than 12 kg). A first goal of 5-10% of her body weight (4-8 kg, i.e. down to about 74-78 kg) is reasonable, because even this amount lowers blood pressure and the risk of diabetes, and gradual loss is easier to maintain."),
    it("3. What meal timing strategies could help Pema's night-time food cravings?", 5,
       [("Eat a regular breakfast and do not skip lunch - spread intake through the day (3 meals + 1-2 planned snacks, no gaps > 4-5 h)", 1.5), ("Planned healthy mid-afternoon/ evening snack (protein + fibre, e.g. fruit with curd, roasted nuts, boiled egg)", 1),
        ("Protein and fibre at each meal for satiety; eat dinner at a regular time, not too late; one small planned dessert portion if needed", 1), ("Stop eating after a set time (close the kitchen, brush teeth), keep sweets out of the house, adequate sleep, manage stress/ boredom, drink water/ herbal tea", 1.5)],
       "Her cravings come mainly from eating too little during the day. Strategies: eat breakfast within 1-2 hours of waking and never skip lunch, even when busy - pack a lunch box; spread food over three meals and one or two planned snacks so there are no gaps longer than 4-5 hours, taking more of the day's calories earlier; include protein and fibre at each meal (eggs, dal, beans, curd, vegetables, red rice) to keep her full; have a planned healthy afternoon snack (fruit with curd, roasted soybeans or nuts, a boiled egg) so she is not over-hungry at dinner; eat dinner at a regular, reasonable time with family, then 'close the kitchen' and brush her teeth; if she wants something sweet, plan a small portion (a piece of fruit or a small dessert) after dinner rather than unplanned snacking; keep sweets out of the house; drink water or herbal tea in the evening; and get enough sleep and manage stress, since tiredness increases cravings."),
    it("4. What are some advantages of Pema keeping a record of her food and exercise? What other habits besides food intake and physical activity may be useful for Pema to record?", 3,
       [("Advantages: awareness of what/ when/ how much she eats (hidden calories, sweets), identifies patterns and triggers (night cravings), accountability/ motivation, tracks progress, gives the dietitian data to tailor advice", 1.5),
        ("Other habits: time and place of eating, hunger/ fullness level, mood/ stress/ emotions, sleep duration and quality, drinks (water, sugary tea, alcohol), weekly weight/ waist, screen time, menstrual cycle/ medicines", 1.5)],
       "Advantages: self-monitoring makes her aware of what, when and how much she actually eats and drinks (including hidden calories such as sweets, sugary tea and tasting while cooking); it reveals patterns and triggers such as skipping meals followed by night-time cravings; it increases accountability and motivation, lets her see progress in activity, and gives the dietitian accurate information to tailor advice - people who keep records lose more weight. Other habits worth recording: the time and place of eating and who she eats with; hunger and fullness ratings; mood, stress, boredom or tiredness when eating; sleep duration and quality; drinks (water, tea with sugar, alcohol); weekly weight and waist circumference; screen time; and any medicines or menstrual cycle changes that affect appetite."),
    it("5. Why might strength training be an important addition to Pema's exercise regimen?", 5,
       [("Preserves/ builds lean muscle during weight loss, so resting metabolic rate is maintained (more fat lost, less muscle)", 1.5), ("Improves insulin sensitivity and glucose uptake by muscle - helps prevent type 2 diabetes (family history); helps lower BP", 1.5),
        ("Bone density (approaching menopause), strength, posture, joint support and fewer injuries; better body composition/ waist", 1), ("Mood, confidence and adherence; recommended 2-3 sessions/week of major muscle groups alongside walking", 1)],
       "Walking alone burns calories, but strength (resistance) training adds benefits: (1) it preserves and builds lean muscle while she is in an energy deficit, so more of the weight lost is fat and her resting metabolic rate does not fall as much, which helps prevent weight regain; (2) muscle is the main site of glucose uptake, so resistance training improves insulin sensitivity and blood glucose control - important given her family history of diabetes - and it helps lower blood pressure; (3) at 43 and approaching menopause, it strengthens bones (preventing osteoporosis), improves posture and joint support and reduces injuries; (4) it improves body shape and waist circumference even when weight changes slowly, and improves mood, energy and confidence, which help her keep going. Guidelines recommend muscle-strengthening activities for all major muscle groups on 2 or more days a week (body-weight exercises, resistance bands, carrying loads), in addition to 150-300 minutes of moderate aerobic activity such as her walking."),
    it("6. Prepare a 1500 kcal meal plan for Pema with a ratio of 50% carbohydrate : 30% fat : 20% protein.", 7,
       [("Carbohydrate 50% = 750 kcal ÷ 4 = about 188 g", 1), ("Fat 30% = 450 kcal ÷ 9 = 50 g", 1), ("Protein 20% = 300 kcal ÷ 4 = 75 g", 1),
        ("Meal plan of 3 meals + 2 snacks with portions/ local foods adding up to about 1500 kcal, more food earlier in the day, planned evening snack; fibre, vegetables, limited sugar/ salt", 4)],
       """Calculations: carbohydrate 50% of 1500 = 750 kcal ÷ 4 kcal/g = about 188 g; fat 30% = 450 kcal ÷ 9 kcal/g = 50 g; protein 20% = 300 kcal ÷ 4 kcal/g = 75 g.
Sample one-day plan (approximate):
Breakfast (7.30 am): 2 slices whole-wheat bread or 1 cup cooked oats/ buckwheat porridge with ½ cup low-fat milk, 1 boiled egg, 1 cup tea with little or no sugar - about 350 kcal.
Mid-morning (10.30 am): 1 apple or orange - about 70 kcal.
Lunch (1 pm): 1 cup cooked red rice, 1 cup dal, 1 cup mixed vegetable curry (little oil, a little cheese), salad - about 450 kcal.
Afternoon (4.30 pm): ½ cup curd with a handful of roasted soybeans or peanuts - about 180 kcal.
Dinner (7.30 pm): ¾ cup cooked red rice, 60-90 g chicken or fish curry (or paneer/ beans), 1 cup green leafy vegetables (saag), clear soup - about 400 kcal.
After dinner if craving (8.30 pm): 1 small fruit or a cup of warm low-fat milk - about 50 kcal.
Total about 1,500 kcal with roughly 185-190 g carbohydrate, 50 g fat (about 4 teaspoons of oil for cooking plus the fat in foods) and 75 g protein. Use little oil and salt, avoid sweets, sweetened drinks and fried snacks, and drink plenty of water."""),
])
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (6 questions)", "type": "short_answer", "count": 1, "marks_each": 20, "answer_any": None},
    {"title": "Section B: Two compulsory case questions", "type": "passage", "count": 2, "marks_each": 25, "answer_any": None},
]
