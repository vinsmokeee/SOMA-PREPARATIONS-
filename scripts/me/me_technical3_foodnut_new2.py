"""ME Technical Paper III (Subject Specialisation Paper), Food and Nutrition: NEW questions, batch 2 (non-MCQ).
Written by Claude (not from a real paper) to give the specialisation `food-and-nutrition` more fresh mocks of Section A Part II
and Section B. 32 short-answer questions (5 marks each, 2-3 parts, in the style of the 2010/2012 papers) and 4 case studies of
4 questions each (16 case questions, 10 + 15 + 15 + 10 = 50 marks per case, the layout of the 2012 paper). Calculations
(BMI, energy, retention, attack rates, exchange plans, anaemia prevalence) are produced by python3 inside this module from the
data in the stem. Facts were checked by web search summaries only (pages could not all be opened): WHO BMI classes, WHO
healthy-diet limits (free sugars, salt), WHO ORS composition, WHO MUAC and wasting/stunting definitions, WHO infant-feeding
recommendations, FDA pasteurisation times, CDC staphylococcal food poisoning, Codex labelling and HACCP; sources are in each
question's ai_review.issues. Where a figure could not be confirmed (e.g. exchange values, reference medians) it is given in the
stem as an assumption of the question. Everything is in Claude's own words. Every item is marked new and flagged for the
Nutrition expert; no past-paper appearance (SOURCE year None). Answer keys and model answers: please check before publishing.
"""
import os, runpy, math, re
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, saq_new, case_new = _c["RUBRIC"], _c["STANDARD"], _c["saq_new"], _c["case_new"]

BATCH = "ME Paper III (Technical, Food and Nutrition): new questions, batch 2"
GROUP_TAG = "foodnew2"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "food-and-nutrition"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Food & Nutrition"
T = TOPIC

S_BMI = "Source: WHO, Obesity and overweight fact sheet (overweight BMI 25 or more, obesity 30 or more) https://www.who.int/news-room/fact-sheets/detail/obesity-and-overweight ; WHO NLiS (underweight below 18.5) https://www.who.int/data/nutrition/nlis/info/malnutrition-in-women (search summaries only)"
S_SUG = "Source: WHO, Healthy diet fact sheet (free sugars below 10% of energy; salt below 5 g/day, iodised) https://www.who.int/news-room/fact-sheets/detail/healthy-diet"
S_ORS = "Source: WHO reduced-osmolarity ORS (sodium 75, glucose 75, potassium 20, chloride 65 mmol/L; osmolarity 245) as tabulated in https://pmc.ncbi.nlm.nih.gov/articles/PMC7487149/table/table-4 and UNICEF supply specification https://supply.unicef.org/s1561143.html (search summaries only)"
S_MUAC = "Source: WHO eLENA, Identification of severe acute malnutrition (MUAC below 115 mm, weight-for-height below -3 SD, bilateral pitting oedema) https://www.who.int/tools/elena/interventions/sam-identification (search summary only)"
S_NLIS = "Source: WHO NLiS, Malnutrition in children (stunting, wasting, underweight at or below -2 SD of the WHO Child Growth Standards median) https://www.who.int/data/nutrition/nlis/info/malnutrition-in-children (search summary only)"
S_IYCF = "Source: WHO, Infant and young child feeding fact sheet (exclusive breastfeeding for 6 months; complementary foods from about 6 months) https://www.who.int/news-room/fact-sheets/detail/infant-and-young-child-feeding ; WHO Guideline for complementary feeding 6-23 months (2023) https://www.who.int/publications-detail-redirect/9789240081864"
S_LBW = "Source: low birth weight = birth weight under 2500 g (Cochrane review definition, search summary; WHO definition) https://pmc.ncbi.nlm.nih.gov/articles/PMC6572871/"
S_PAST = "Source: US FDA / 21 CFR 1240.61 pasteurisation of milk: 63 C for 30 minutes or 72 C for 15 seconds https://www.law.cornell.edu/cfr/text/21/1240.61 (search summary only)"
S_STAPH = "Source: CDC, About Staph food poisoning (preformed enterotoxin, onset 30 minutes to 8 hours, about 3 hours on average, food handlers as source) https://www.cdc.gov/staph-food-poisoning/about/index.html (search summary only)"
S_COD = "Source: Codex Alimentarius, General Standard for the Labelling of Prepackaged Foods (CXS 1-1985) https://www.fao.org/fao-who-codexalimentarius (search summary only: section 4 mandatory labelling)"
S_HACCP = "Source: Codex Alimentarius, General Principles of Food Hygiene and HACCP annex (CXC 1-1969) https://doi.org/10.4060/cc6125en (search summary only: seven principles)"
S_WHOHB = "Source: WHO, Haemoglobin concentrations for the diagnosis of anaemia and assessment of severity (2011) https://iris.who.int/handle/10665/85839 ; WHO 2024 Guideline on haemoglobin cutoffs https://www.who.int/publications-detail-redirect/9789240088542 (2024 values not opened: the 2011 cut-off is used and the case states the cut-off)"
S_WHOFS = "Source: WHO, Five keys to safer food manual https://www.who.int/publications/i/item/9789241594639 (search summary only)"
S_FAOFS = "Source: FAO, Food security concept note (availability, access, utilisation, stability) https://www.fao.org/fileadmin/templates/faoitaly/documents/pdf/pdf_Food_Security_Cocept_Note.pdf"
S_WHOGS = "Source: WHO Child Growth Standards https://www.who.int/tools/child-growth-standards"
S_WHOI = "Source: WHO/UNICEF/ICCIDD, Assessment of iodine deficiency disorders and monitoring their elimination https://iris.who.int/handle/10665/43781"
S_WHOBF = "Source: WHO, Breastfeeding fact sheet https://www.who.int/health-topics/breastfeeding"
def sp(t): return re.sub(r"(?<=\d),(?=\d{3}(?!\d))", " ", t)

SA = []
def sa(stem, kp, model, issues=()):
    assert abs(sum(m for _, m in kp)-5) < 1e-9, (stem[:40], sum(m for _, m in kp))
    SA.append((stem, kp, model, list(issues)))

# ---- 1-8
bmi = 62/1.58**2
sa(f"""Answer the following on body mass index.
a) A woman weighs 62 kg and is 1.58 m tall. Calculate her BMI and classify it using the WHO adult categories. (3 marks)
b) State two limitations of BMI as an indicator of nutritional status. (2 marks)""",
   [("a) BMI = weight (kg)/height (m)^2 (1 mark)", 1), (f"a) BMI = 62/1.58^2 = {bmi:.1f} kg/m2; normal range 18.5-24.9, so she is of normal weight (but near the upper limit) (2 marks)", 2), ("b) Any two limitations: does not tell fat from muscle or fat distribution; not valid for athletes, oedema, pregnancy, children (need z-scores), older people with shrinking height; different cut-offs may be needed for different populations (1 mark each)", 2)],
   f"a) BMI = weight in kg divided by the square of height in metres = 62/(1.58 x 1.58) = 62/2.496 = {bmi:.1f} kg/m2. WHO adult categories: below 18.5 underweight; 18.5 to 24.9 normal; 25.0 to 29.9 overweight (pre-obese); 30 or more obese. Her BMI of {bmi:.1f} falls in the normal range, close to the upper limit.\nb) BMI cannot distinguish fat from muscle or show where fat is stored, so a muscular person may be classed overweight and an older person with little muscle may look normal; it is not valid in pregnancy, in the presence of oedema or in growing children (who need growth-chart z-scores). It also gives no information on diet quality or micronutrient status.", [S_BMI])
fat_e = 6*9; e = 12*4+6*9+70*4
sa(f"""A 100 g sample of a ready-to-eat biscuit contains 12 g protein, 6 g fat and 70 g carbohydrate.
a) Calculate its energy value in kcal and in kJ using the Atwater general factors. (3 marks)
b) What percentage of its energy comes from fat? (2 marks)""",
   [("a) Atwater factors: protein 4, carbohydrate 4, fat 9 kcal/g (1 mark)", 1), (f"a) Energy = 12 x 4 + 6 x 9 + 70 x 4 = {e} kcal = {e*4.184:.0f} kJ (1 kcal = 4.184 kJ) (2 marks)", 2), (f"b) Fat energy = 54 kcal; 54/{e} x 100 = {54/e*100:.1f}% (2 marks)", 2)],
   f"a) The general Atwater factors are 4 kcal per gram of protein, 4 kcal per gram of carbohydrate and 9 kcal per gram of fat. Energy = (12 x 4) + (6 x 9) + (70 x 4) = 48 + 54 + 280 = {e} kcal. Since 1 kcal = 4.184 kJ, the energy is {e} x 4.184 = {e*4.184:.0f} kJ.\nb) Energy from fat = 6 x 9 = 54 kcal, so the share of energy from fat is 54/{e} x 100 = {54/e*100:.1f}%. Protein gives {48/e*100:.1f}% and carbohydrate {280/e*100:.1f}%.")
sa("""Answer the following on protein quality.
a) What is a limiting amino acid? Name the limiting amino acid in cereals and in pulses. (2 marks)
b) Explain protein complementation with one example from a Bhutanese-type diet. (3 marks)""",
   [("a) The essential amino acid present in the lowest amount compared with the requirement/ reference pattern; it limits use of the other amino acids (1 mark); cereals - lysine; pulses - methionine (with cysteine) (1 mark)", 2), ("b) Eating two proteins together whose limiting amino acids differ so each supplies what the other lacks and the mixture has better quality (1.5 marks)", 1.5), ("b) Example: rice with dal (cereal + pulse), maize with beans, or rice with egg/ cheese (1.5 marks)", 1.5)],
   "a) The limiting amino acid is the essential amino acid that is present in the smallest amount relative to the body's need (the reference pattern); the body can use the other amino acids for protein synthesis only up to the level allowed by this one. In cereals the limiting amino acid is lysine, and in pulses (legumes) it is the sulphur-containing amino acids methionine and cysteine.\nb) Protein complementation is the combination of foods whose limiting amino acids are different, so that the weakness of one is made up by the other and the biological value of the mixture is better than that of either alone. Rice (low in lysine, rich in methionine) eaten with dal or beans (rich in lysine, low in methionine) is a good example; maize with beans or rice with an egg or cheese works the same way.", [])
sa("""Answer the following on dietary fibre.
a) Differentiate soluble from insoluble fibre, with one food source of each. (3 marks)
b) State two health benefits of an adequate fibre intake. (2 marks)""",
   [("a) Soluble: dissolves/ forms gel in water, slows glucose absorption and lowers blood cholesterol; sources oats, barley, pulses, apple (1.5 marks)", 1.5), ("a) Insoluble: does not dissolve, adds bulk, speeds transit; sources whole wheat bran, vegetables, whole grains (1.5 marks)", 1.5), ("b) Any two: prevents constipation, helps control blood glucose, lowers blood cholesterol, gives satiety (weight control), lowers risk of colon disorders (1 mark each)", 2)],
   "a) Soluble fibre (pectins, gums, beta-glucans) dissolves or swells in water and forms a gel; it slows stomach emptying and glucose absorption and helps to lower blood cholesterol. Good sources are oats, barley, pulses and fruits such as apple. Insoluble fibre (cellulose, hemicellulose, lignin) does not dissolve; it holds water, increases the bulk of stool and speeds its passage through the gut. Sources are whole-grain cereals, bran and the skins and stalks of vegetables.\nb) An adequate fibre intake prevents constipation and helps in the control of blood glucose and blood cholesterol; it also gives a feeling of fullness, which helps weight control, and is associated with a lower risk of diverticular disease and colon cancer.")
sa("""Answer the following on vitamins.
a) Differentiate fat-soluble from water-soluble vitamins in two ways, naming the vitamins in each group. (3 marks)
b) Why does a diet rich in polished rice cause thiamine deficiency? (2 marks)""",
   [("a) Fat-soluble A, D, E, K; water-soluble B-complex and C (1 mark)", 1), ("a) Any two differences: absorbed with fat versus directly; stored in liver/ fat versus little storage; toxicity with excess possible versus rare; need regular supply (excretion in urine) (2 marks)", 2), ("b) Thiamine is concentrated in the bran/ germ removed by polishing; the body needs more thiamine with a high-carbohydrate diet; washing and discarding the cooking water lose more (2 marks)", 2)],
   "a) The fat-soluble vitamins are A, D, E and K; the water-soluble vitamins are the B-complex vitamins and vitamin C. Fat-soluble vitamins need fat for absorption and are stored in the liver and body fat, so excess intake can cause toxicity; water-soluble vitamins are absorbed directly, are stored only in small amounts and excess is lost in the urine, so a regular supply is needed.\nb) Thiamine (vitamin B1) is present mostly in the outer bran layers and the germ of the rice grain; polishing removes these layers and with them most of the thiamine. A diet in which polished rice is the main food is high in carbohydrate, which increases the need for thiamine, while washing the rice and throwing away the cooking water loses more thiamine, so beriberi can result.")
sa("""Answer the following on iron.
a) Differentiate haem iron from non-haem iron with one food source of each. (2 marks)
b) State two dietary factors that increase and two that decrease the absorption of non-haem iron. (3 marks)""",
   [("a) Haem iron: from meat, fish, liver, absorbed well (about 15-35%); non-haem: from plant foods and eggs/ dairy, absorbed poorly (a few percent) (2 marks)", 2), ("b) Enhancers (two): vitamin C, meat/ fish/ poultry factor, fermentation, acids (1.5 marks)", 1.5), ("b) Inhibitors (two): phytates (cereals, pulses), polyphenols/ tannins (tea, coffee), calcium, oxalates (1.5 marks)", 1.5)],
   "a) Haem iron is part of haemoglobin and myoglobin and is found in meat, liver and fish; it is absorbed efficiently and is little affected by other foods. Non-haem iron is found in plant foods such as green leafy vegetables, pulses and cereals (and in eggs); it is absorbed poorly and its absorption depends strongly on what else is eaten.\nb) Absorption of non-haem iron is increased by vitamin C (for example, fruit or vegetables with the meal), by meat, fish or poultry eaten with it, and by fermentation or soaking that reduces phytate. It is decreased by phytates in unrefined cereals and pulses, by tannins and polyphenols in tea and coffee taken with meals, and by high calcium and oxalates. So tea should not be taken with meals by people who are anaemic.")
sa("""Answer the following on iodine.
a) List four iodine deficiency disorders (IDD). (2 marks)
b) Why is salt chosen as the vehicle for iodine fortification and what should consumers check on the packet? (3 marks)""",
   [("a) Any four: goitre, hypothyroidism, cretinism, stillbirths/ abortions, mental retardation/ reduced IQ, deaf-mutism, hyperthyroidism in older people (0.5 mark each)", 2), ("b) Salt is eaten by everybody in fairly constant amounts through the year, cheap, easy to fortify with iodate/ iodide (2 marks)", 2), ("b) Check that the pack says iodised salt, with the date of manufacture/ expiry and a closed container (store away from heat, moisture, light) (1 mark)", 1)],
   "a) Iodine deficiency disorders include goitre (enlarged thyroid), hypothyroidism, cretinism (severe physical and mental retardation from deficiency in pregnancy), miscarriages and stillbirths, reduced intelligence in children, and deaf-mutism.\nb) Salt is used because every household eats it daily in roughly the same small quantity throughout the year, it is cheap, and adding potassium iodate or iodide to it is simple and does not change its taste or colour. Consumers should buy only salt labelled as iodised, check the date and the closed packet, and store it in a covered container away from heat, moisture and sunlight so that the iodine is not lost; salt should be added toward the end of cooking.", [S_WHOI, S_SUG])
sa("""Answer the following on vitamin A.
a) List three clinical signs of vitamin A deficiency. (2 marks)
b) Name three foods rich in vitamin A or carotene and two public health measures to prevent its deficiency. (3 marks)""",
   [("a) Any three: night blindness, conjunctival xerosis, Bitot's spots, corneal xerosis/ ulcers (keratomalacia), follicular hyperkeratosis (0.7 mark each rounded to 2 marks)", 2), ("b) Foods: liver, egg yolk, milk/ butter, green leafy vegetables, carrots/ pumpkin/ papaya/ mango (1 mark)", 1), ("b) Two measures: periodic high-dose supplementation of young children, dietary diversification/ kitchen gardens, fortification, nutrition education, treating infections (2 marks)", 2)],
   "a) Signs of vitamin A deficiency appear first in the eye: night blindness (the earliest symptom), dryness of the conjunctiva (conjunctival xerosis), foamy white patches called Bitot's spots, dryness and ulceration of the cornea (corneal xerosis, keratomalacia) which can lead to blindness, and rough dry skin (follicular hyperkeratosis).\nb) Rich food sources: liver, egg yolk, whole milk and butter (retinol), and green leafy vegetables, carrots, pumpkin, papaya and mango (carotenoids). Prevention: periodic supplementation of young children with vitamin A, according to the national programme; and dietary diversification through kitchen gardens, nutrition education and fortification (for example of oil), together with prompt treatment of measles and diarrhoea.", ["Source: WHO, Vitamin A deficiency (NLiS) https://www.who.int/data/nutrition/nlis/info/vitamin-a-deficiency"])
sa("""Answer the following on infant feeding.
a) State the WHO recommendation on exclusive breastfeeding. (1 mark)
b) State four principles of good complementary feeding. (4 marks)""",
   [("a) Exclusive breastfeeding (only breast milk, no water/ other foods) for the first six months (1 mark)", 1), ("b) Any four principles: start at about 6 months with continued breastfeeding; give a variety of foods including animal foods, fruits and vegetables; thick, energy-dense with age-appropriate texture; increase amount and frequency as the child grows; hygienic preparation and feeding; responsive feeding (patience, encouragement) (1 mark each)", 4)],
   "a) WHO recommends that infants be exclusively breastfed for the first six months of life, that is, given only breast milk with no other food, water or liquid except medicines, oral rehydration solution or vitamin and mineral drops.\nb) Principles of good complementary feeding: (1) start safe, nutritious complementary foods at about six months of age and continue breastfeeding; (2) give a variety of foods daily, including animal-source foods, eggs, pulses, fruits and vegetables; (3) make the food thick enough and of a texture suited to the child's age, increasing the amount and the number of meals as the child grows; (4) prepare and store food hygienically, washing hands of the carer and the child; and feed responsively, with patience, encouragement and no force.", [S_IYCF])
