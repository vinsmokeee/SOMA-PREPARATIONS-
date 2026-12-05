"""ME Technical Paper III (Subject Specialisation Paper), Food and Nutrition: NEW questions, batch 1.
Written by Claude (not from a real paper) to fill the bank for specialisation `food-and-nutrition` (live: the 2010 and 2012
papers plus a few new items). 240 new MCQs (4 options, one answer, one-line explanation), spread evenly over: human nutrition
(macro/micronutrients, vitamins, minerals, water, fibre); energy metabolism and requirements (worked with python3); nutritional
assessment; life-cycle nutrition; malnutrition and micronutrient deficiencies; diet therapy and clinical nutrition; public
health nutrition and programmes; food science; processing and preservation; food microbiology and food-borne disease; food
safety and HACCP; food law, standards and labelling (Codex, Bhutan Food Act 2005, BAFRA); food analysis; meal planning and
exchange lists; cooking and nutrient retention; community nutrition and counselling; food security; Bhutan context (only facts
confirmed: Food Act 2005 / BAFRA, National Nutrition Survey 2015). Every item is marked new, flagged for the editors, and records
no past-paper appearance (SOURCE year None). The Bhutan survey figures are rounded and quoted as 'about'. Sources (WHO/FAO/
Codex/ICMR-NIN and the Bhutan sources found by web search; full texts of standards/textbooks were NOT opened, search summaries
and well-established reference values were used) are recorded in each question's ai_review.issues. All wording is Claude's own.
Answer keys: please check before publishing (Nutrition expert).
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, new_mcq = _c["RUBRIC"], _c["STANDARD"], _c["new_mcq"]

BATCH = "ME Paper III (Technical, Food and Nutrition): new questions, batch 1"
GROUP_TAG = "fnnew1"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "food-and-nutrition"
MIN_WORDS = 0
ADDS_TO_PAPER = True  # 2012 set this specialisation's pattern; this batch only adds questions
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Food & Nutrition"
T = TOPIC

S_FAOE = "Source: FAO/WHO/UNU, Human energy requirements (2001) https://www.fao.org/4/y5686e/y5686e00.htm"
S_FAOF = "Source: FAO, Fats and fatty acids in human nutrition (2010) https://www.fao.org/3/i1953e/i1953e00.pdf"
S_FAOP = "Source: WHO/FAO/UNU, Protein and amino acid requirements in human nutrition (2007) https://iris.who.int/handle/10665/43411"
S_WHOGS = "Source: WHO Child Growth Standards https://www.who.int/tools/child-growth-standards"
S_WHOHB = "Source: WHO, Haemoglobin concentrations for the diagnosis of anaemia (2011) https://iris.who.int/handle/10665/85839"
S_WHOSAM = "Source: WHO, Guideline: updates on the management of severe acute malnutrition in infants and children (2013) https://www.who.int/publications/i/item/9789241506328"
S_WHOBF = "Source: WHO, Breastfeeding and infant and young child feeding fact sheets https://www.who.int/health-topics/breastfeeding"
S_WHOSUG = "Source: WHO, Guideline: sugars intake for adults and children (2015) https://www.who.int/publications/i/item/9789241549028"
S_WHONA = "Source: WHO, Guideline: sodium intake for adults and children (2012) https://www.who.int/publications/i/item/9789241504836"
S_WHOVA = "Source: WHO, Global prevalence of vitamin A deficiency / Vitamin A supplementation guideline https://www.who.int/data/nutrition/nlis/info/vitamin-a-deficiency"
S_WHOI = "Source: WHO/UNICEF/ICCIDD, Assessment of iodine deficiency disorders and monitoring their elimination https://iris.who.int/handle/10665/43781"
S_NIN = "Source: ICMR-NIN, Nutrient Requirements for Indians (2020) https://www.nin.res.in/RDA_Full_Report_2020.html"
S_COD = "Source: Codex Alimentarius, General Standard for the Labelling of Prepackaged Foods (CXS 1-1985) https://www.fao.org/fao-who-codexalimentarius"
S_HACCP = "Source: Codex Alimentarius, General Principles of Food Hygiene and HACCP annex (CXC 1-1969) https://www.fao.org/fao-who-codexalimentarius"
S_5K = "Source: WHO, Five keys to safer food manual https://www.who.int/publications/i/item/9789241594639"
S_ACT = "Source: Food Act of Bhutan 2005 (FAOLEX) https://faolex.fao.org/docs/pdf/bhu62978.pdf ; Food Rules and Regulations of Bhutan 2007/2017 (UNEP LEAP) https://leap.unep.org/en/countries/bt/national-legislation/food-act-2005"
S_NNS = "Source: Bhutan National Nutrition Survey 2015, summarised in Maternal & Child Nutrition 2018 https://pmc.ncbi.nlm.nih.gov/articles/PMC6587444 ; MoH NNS report https://moh.gov.bt/wp-content/uploads/2025/08/NNS-Book.pdf"
S_ESPEN = "Source: ESPEN guidelines on clinical nutrition https://www.espen.org/guidelines-home/espen-guidelines"
S_ADA = "Source: American Diabetes Association, Standards of Care in Diabetes https://diabetesjournals.org/care/issue"
S_KDIGO = "Source: KDIGO CKD guideline (2012/2024) https://kdigo.org/guidelines/ckd-evaluation-and-management/"
S_WHOEX = "Source: WHO, Guideline on use of ready-to-use therapeutic foods / SAM; WHO-UNICEF joint statement on community-based management https://www.who.int/publications/i/item/9789241506328"
S_WHOPA = "Source: WHO, Healthy diet fact sheet https://www.who.int/news-room/fact-sheets/detail/healthy-diet"
S_WHOFE = "Source: WHO, Guideline: daily iron and folic acid supplementation in pregnant women (2012) https://www.who.int/publications/i/item/9789241501996"

# (stem, options (correct first), correct letter "a", explanation, issues)
_M = []
def m(stem, ok, w1, w2, w3, exp, *iss):
    _M.append((stem, [ok, w1, w2, w3], "a", exp, list(iss)))

# ---- chunk 1: macronutrients, micronutrients, vitamins, minerals, water, fibre, energy
m("Which fatty acid is an omega-6 essential fatty acid?", "Linoleic acid", "Alpha-linolenic acid", "Oleic acid", "Palmitic acid",
  "Linoleic acid (18:2 n-6) cannot be made by humans and is essential; alpha-linolenic acid is the essential omega-3, oleic is monounsaturated omega-9 and palmitic is saturated.", S_FAOF)
m("Which one of these vitamins dissolves in water and is not stored much in the body?", "Pyridoxine", "Retinol", "Tocopherol", "Phylloquinone",
  "Pyridoxine (B6) dissolves in water; retinol (A), tocopherol (E) and phylloquinone (K1) are fat-soluble.", S_NIN)
m("Rickets in children is mainly the result of a deficiency of", "vitamin D", "vitamin C", "vitamin K", "niacin",
  "Lack of vitamin D (and calcium) prevents proper mineralisation of growing bone, causing soft, bowed bones.", S_NIN)
m("The amino acid from which the body can make niacin is", "tryptophan", "lysine", "methionine", "leucine",
  "About 60 mg of dietary tryptophan can yield 1 mg of niacin, so diets adequate in tryptophan protect against pellagra.", S_NIN)
m("Which mineral is a component of the thyroid hormones?", "Iodine", "Zinc", "Selenium", "Copper",
  "Thyroxine (T4) and triiodothyronine (T3) contain iodine; selenium only supports the deiodinase enzymes.", S_WHOI)
m("Which vitamin is needed for the gamma-carboxylation of clotting factors II, VII, IX and X?", "Vitamin K", "Vitamin E", "Vitamin A", "Vitamin B12",
  "Vitamin K is a cofactor for gamma-glutamyl carboxylase, which activates these clotting proteins in the liver.", S_NIN)
m("Which one of the following is a trace element (needed in amounts below 100 mg a day)?", "Zinc", "Calcium", "Sodium", "Phosphorus",
  "Calcium, sodium and phosphorus are macrominerals; iron, zinc, iodine and copper are trace elements.", S_NIN)
m("Insoluble dietary fibre is best known for", "increasing stool bulk and speeding transit", "lowering blood LDL cholesterol the most", "slowing glucose absorption the most", "being completely digested in the small intestine",
  "Cellulose and lignin hold water and add bulk, preventing constipation; the cholesterol and glucose effects are typical of soluble fibre such as pectin and beta-glucan.", S_WHOPA)
m("Which vitamin helps in the absorption of non-haem iron when eaten in the same meal?", "Vitamin C", "Vitamin D", "Vitamin E", "Vitamin K",
  "Ascorbic acid reduces ferric to ferrous iron and forms a soluble complex, raising non-haem iron absorption.", S_NIN)
m("Which of the following is the richest source of vitamin B12?", "Liver", "Spinach", "Orange", "Rice",
  "Vitamin B12 occurs in animal foods (liver, meat, fish, eggs, milk); plant foods contain none unless fortified.", S_NIN)
m("Normal body water is closest to what proportion of the body weight of a healthy adult man?", "55-60%", "20-25%", "85-90%", "30-35%",
  "Total body water is about 60% of weight in men and slightly less in women, who carry more fat.", S_FAOE)
m("Pellagra is characterised by the '3 Ds', which are", "dermatitis, diarrhoea and dementia", "dermatitis, dryness and dwarfism", "diarrhoea, deafness and debility", "dementia, dropsy and dyspnoea",
  "Niacin deficiency produces sun-sensitive dermatitis, diarrhoea and dementia (and death if untreated).", S_NIN)
m("The biologically active form of vitamin D made in the kidney is", "1,25-dihydroxycholecalciferol (calcitriol)", "7-dehydrocholesterol", "25-hydroxycholecalciferol", "ergosterol",
  "Skin makes cholecalciferol, the liver converts it to 25-OH D and the kidney to the active 1,25-(OH)2 D.", S_NIN)
m("Biotin deficiency can be caused by eating large amounts of raw egg white because it contains", "avidin", "phytic acid", "oxalic acid", "trypsin inhibitor",
  "Avidin binds biotin tightly in the gut; cooking denatures avidin.", S_NIN)
m("Which of the following proteins is the reference for judging protein quality in the PDCAAS method?", "The amino acid requirement pattern of a pre-school child", "Egg albumin alone", "Casein of milk alone", "Wheat gluten",
  "PDCAAS compares the limiting amino acid of a food protein with the FAO/WHO reference pattern (pre-school child) and corrects for digestibility.", S_FAOP)
m("The limiting amino acid in most cereals such as rice and wheat is", "lysine", "methionine", "tryptophan", "leucine",
  "Cereals are low in lysine; pulses are low in methionine, so a cereal-pulse mix complements the amino acids.", S_FAOP)
m("Which of the following is a function of dietary fat?", "Carrying fat-soluble vitamins", "Main source of calcium", "Carrying oxygen in blood", "Neutralising stomach acid",
  "Fat helps the absorption and transport of vitamins A, D, E and K, and supplies essential fatty acids and 9 kcal per gram.", S_FAOF)
m("Which fatty acid is a long-chain omega-3 fatty acid found in oily fish?", "Docosahexaenoic acid (DHA)", "Linoleic acid", "Arachidonic acid", "Stearic acid",
  "DHA (22:6 n-3) and EPA (20:5 n-3) come from fish and algae; arachidonic acid is n-6 and stearic acid is saturated.", S_FAOF)
m("A diet very low in vitamin C most directly leads to", "scurvy", "beriberi", "xerophthalmia", "rickets",
  "Vitamin C is needed for collagen synthesis; its lack gives bleeding gums, poor wound healing and bruising (scurvy).", S_NIN)
m("Which mineral is the main cation of the extracellular fluid?", "Sodium", "Potassium", "Magnesium", "Iron",
  "Sodium is the major extracellular cation; potassium is the major intracellular cation.", S_WHONA)
m("The Atwater general factors for protein, fat and carbohydrate in kcal per gram are, respectively,", "4, 9 and 4", "4, 4 and 9", "9, 4 and 4", "3, 9 and 6",
  "Atwater values: protein 4, fat 9, carbohydrate (available) 4 kcal/g; alcohol is about 7.", S_FAOE)
m("A food has 10 g protein, 20 g fat and 15 g available carbohydrate. Its energy value by Atwater factors is", "280 kcal", "220 kcal", "320 kcal", "180 kcal",
  "(10 x 4) + (20 x 9) + (15 x 4) = 40 + 180 + 60 = 280 kcal.", S_FAOE)
m("The energy from 25 g of protein, 10 g of fat and 8 g of carbohydrate is", "222 kcal", "180 kcal", "275 kcal", "322 kcal",
  "(25 x 4) + (10 x 9) + (8 x 4) = 100 + 90 + 32 = 222 kcal.", S_FAOE)
m("Which of the following describes the thermic effect of food?", "The rise in energy expenditure after eating, about 10% of intake in a mixed diet", "The energy needed to keep the heart beating at rest", "The energy lost in stool", "The energy used in sports",
  "Diet-induced thermogenesis (the cost of digestion, absorption and storage) is about 10% of energy intake in mixed diets; protein has the highest effect.", S_FAOE)
m("Basal metabolic rate is measured under which conditions?", "Post-absorptive (after 10-12 hours of fasting), rested, awake, at thermoneutral temperature", "Immediately after a meal", "After heavy exercise", "During sleep only",
  "BMR is the minimum energy for vital functions in a rested, fasting, awake person in a comfortable environment.", S_FAOE)
m("Using the Mifflin-St Jeor equation for men (10 x weight kg + 6.25 x height cm - 5 x age + 5), the BMR of a 30-year-old man weighing 70 kg and 175 cm tall is about", "1649 kcal/day", "1500 kcal/day", "1800 kcal/day", "1949 kcal/day",
  "10x70 = 700; 6.25x175 = 1093.75; 5x30 = 150; 700 + 1093.75 - 150 + 5 = 1648.75 kcal.", "Source: Mifflin MD et al., Am J Clin Nutr 1990;51:241-247 https://doi.org/10.1093/ajcn/51.2.241 (equation); arithmetic checked with python3.")
m("A woman's BMR is 1400 kcal and her physical activity level (PAL) is 1.75. Her total energy expenditure is", "2450 kcal", "2100 kcal", "1575 kcal", "3150 kcal",
  "TEE = BMR x PAL = 1400 x 1.75 = 2450 kcal.", S_FAOE)
m("In the FAO/WHO/UNU 2001 classification, a PAL of 1.40-1.69 describes", "a sedentary or light-activity lifestyle", "a vigorous lifestyle", "extremely active, heavy work", "an infant",
  "PAL 1.40-1.69 = sedentary/light; 1.70-1.99 = active/moderately active; 2.00-2.40 = vigorous.", S_FAOE)
m("A diet gives 2000 kcal with 55% from carbohydrate. How many grams of carbohydrate is this?", "275 g", "1100 g", "220 g", "330 g",
  "55% of 2000 = 1100 kcal; 1100 / 4 = 275 g.", S_FAOE)
m("If 30% of the energy of a 2000 kcal diet is fat, the grams of fat are about", "67 g", "600 g", "30 g", "120 g",
  "30% of 2000 = 600 kcal; 600 / 9 = 66.7 g.", S_FAOE)
m("The respiratory quotient (RQ) of pure carbohydrate oxidation is", "1.0", "0.7", "0.8", "0.5",
  "Carbohydrate oxidation gives equal volumes of CO2 and O2 (RQ 1.0); fat about 0.7 and protein about 0.8.", S_FAOE)
m("Which tissue has the highest metabolic activity per kg of body weight at rest?", "Liver and brain", "Skeletal muscle at rest", "Adipose tissue", "Bone",
  "Liver, brain, heart and kidney together account for most of BMR; fat and bone have low rates.", S_FAOE)
m("The body store of carbohydrate in liver and muscle is called", "glycogen", "amylose", "cellulose", "inulin",
  "Glycogen is the branched animal storage polysaccharide; liver glycogen maintains blood glucose.", S_FAOE)
m("The main purpose of the pentose phosphate pathway in cells is to produce", "NADPH and ribose-5-phosphate", "large amounts of ATP", "cholesterol only", "urea",
  "It supplies NADPH for fatty acid synthesis and antioxidant defence, and ribose for nucleotides.", "Source: standard biochemistry (Lehninger Principles of Biochemistry); no web page opened.")
m("Which hormone lowers blood glucose after a meal?", "Insulin", "Glucagon", "Adrenaline", "Cortisol",
  "Insulin from the beta cells promotes uptake of glucose and its storage as glycogen and fat.", S_ADA)
m("Gluconeogenesis means", "making glucose from non-carbohydrate sources such as amino acids and glycerol", "breakdown of glycogen", "oxidation of glucose to CO2", "conversion of glucose to fat",
  "During fasting the liver (and kidney) make glucose from lactate, glycerol and glucogenic amino acids.", "Source: standard biochemistry (Lehninger); no web page opened.")
m("Which of the following is the main product of fat oxidation in the liver during prolonged fasting that the brain can use as fuel?", "Ketone bodies", "Urea", "Lactic acid", "Cholesterol",
  "Acetyl-CoA from beta-oxidation forms acetoacetate and beta-hydroxybutyrate, which partly replace glucose for the brain.", "Source: standard biochemistry (Lehninger); no web page opened.")
m("Which nutrient has the highest specific dynamic (thermic) effect?", "Protein", "Fat", "Carbohydrate", "Water",
  "Protein raises energy expenditure by about 20-30% of its energy, compared with 5-10% for carbohydrate and 0-3% for fat.", S_FAOE)
m("Which of the following carries cholesterol from the liver to peripheral tissues and is called 'bad cholesterol'?", "LDL", "HDL", "Chylomicron remnants", "Albumin",
  "LDL delivers cholesterol to tissues; high LDL raises the risk of atherosclerosis, while HDL carries it back to the liver.", S_FAOF)
m("Which nutrient deficiency causes a megaloblastic anaemia together with neural tube defects in the offspring when it occurs in early pregnancy?", "Folate", "Iron", "Vitamin K", "Copper",
  "Folate is needed for DNA synthesis; low folate before and during early pregnancy raises the risk of neural tube defects.", S_WHOFE)
m("The mineral that is a part of the enzyme glutathione peroxidase is", "selenium", "manganese", "sodium", "fluoride",
  "Selenium is in selenocysteine at the active site of glutathione peroxidase, an antioxidant enzyme.", S_NIN)
m("Menkes disease and Wilson disease are disorders of the metabolism of", "copper", "iodine", "zinc", "chromium",
  "Menkes disease is copper deficiency from defective absorption; Wilson disease is copper overload.", "Source: standard clinical nutrition texts (Krause's Food & the Nutrition Care Process); NIH Office of Dietary Supplements copper fact sheet https://ods.od.nih.gov/factsheets/Copper-HealthProfessional/")
m("Which of the following foods is a good plant source of calcium?", "Ragi (finger millet)", "Polished rice", "Sugar", "Cooking oil",
  "Ragi has about 340-350 mg calcium per 100 g, much more than rice or wheat.", S_NIN)
m("Which of these is a rich source of beta-carotene?", "Dark green leafy vegetables and orange fruits", "White sugar", "Refined flour", "Butter-free biscuits",
  "Beta-carotene is the plant pigment that the body converts to retinol; it is abundant in spinach, carrot, papaya and mango.", S_NIN)
m("Oxalic acid in spinach reduces the absorption of", "calcium", "sodium", "vitamin C", "potassium",
  "Oxalate binds calcium (and iron) in the gut to form insoluble salts.", S_NIN)
m("Which vitamin acts as a coenzyme in transamination and decarboxylation of amino acids?", "Vitamin B6 (pyridoxal phosphate)", "Vitamin C", "Vitamin A", "Vitamin D",
  "Pyridoxal phosphate is the coenzyme for most amino acid reactions.", S_NIN)
m("A person who eats only plant foods (a strict vegan) should be advised to take a supplement or fortified food for", "vitamin B12", "vitamin C", "vitamin K", "dietary fibre",
  "B12 occurs essentially only in animal foods, so vegans need fortified foods or supplements.", S_NIN)
m("The ratio of kcal per gram of alcohol is about", "7", "4", "9", "2",
  "Ethanol provides about 7 kcal per gram.", S_FAOE)
m("The dietary fibre fraction that is fermented by colonic bacteria to short-chain fatty acids is mostly", "soluble and fermentable fibre such as pectin and resistant starch", "lignin", "cellulose in wood", "protein",
  "Short-chain fatty acids (butyrate, acetate, propionate) from fermentation feed colon cells.", S_WHOPA)
m("WHO recommends that adults eat at least how many grams of fruit and vegetables a day?", "400 g", "100 g", "200 g", "1 kg",
  "WHO advises at least 400 g (five portions) of fruit and vegetables a day (excluding starchy tubers).", S_WHOPA)
m("According to EFSA (2010), the adequate total water intake (drinks plus food) for adult men is about", "2.5 L", "0.5 L", "5 L", "8 L",
  "Total water intake (drinks plus food) of about 2.5 L for men and 2.0 L for women is the commonly used adequate intake.", "Source: EFSA Dietary Reference Values for water (2010) https://www.efsa.europa.eu/en/efsajournal/pub/1459")

# ---- chunk 2: nutritional assessment, life cycle, malnutrition
m("A child aged 12 months has a mid-upper-arm circumference (MUAC) of 112 mm. According to WHO/UNICEF cut-offs this child has", "severe acute malnutrition", "moderate acute malnutrition", "normal nutritional status", "overweight",
  "MUAC below 115 mm in a child aged 6-59 months defines SAM; 115 to below 125 mm is moderate acute malnutrition.", S_WHOSAM)
m("MUAC in a child aged 6-59 months of 118 mm indicates", "moderate acute malnutrition", "severe acute malnutrition", "stunting", "normal status",
  "115 mm to below 125 mm = MAM; below 115 mm = SAM; 125 mm or more = normal.", S_WHOSAM)
m("According to WHO, severe acute malnutrition in a child 6-59 months is diagnosed by any one of", "weight-for-height below -3 Z-score, MUAC below 115 mm, or bilateral pitting oedema", "height-for-age below -2 Z-score only", "BMI above 25", "haemoglobin below 110 g/L",
  "These three signs define SAM; height-for-age is used for stunting.", S_WHOSAM)
m("A child's weight is 7.2 kg; the WHO median weight for the same age and sex is 9.0 kg with a SD of 0.9 kg. The weight-for-age Z-score is", "-2.0", "-1.0", "-0.2", "+2.0",
  "Z = (observed - median) / SD = (7.2 - 9.0) / 0.9 = -2.0, so the child is at the underweight cut-off.", S_WHOGS)
m("A woman weighs 72 kg and is 160 cm tall. Her BMI is about", "28.1 kg/m2", "45 kg/m2", "22.5 kg/m2", "33.1 kg/m2",
  "BMI = 72 / (1.60 x 1.60) = 28.1 kg/m2, in the overweight (pre-obese) range 25-29.9.", "Source: WHO, Body mass index classification https://www.who.int/data/gho/data/themes/topics/topic-details/GHO/body-mass-index ; arithmetic checked with python3")
m("According to the WHO international classification, an adult with BMI 18.0 kg/m2 is", "underweight", "normal weight", "pre-obese", "obese class I",
  "BMI below 18.5 is underweight; 18.5-24.9 normal; 25-29.9 pre-obese; 30 or more obese.", "Source: WHO, Body mass index classification https://www.who.int/data/gho/data/themes/topics/topic-details/GHO/body-mass-index")
m("The WHO expert consultation (2004) suggested that for Asian populations, BMI of 27.5 kg/m2 or more represents", "high risk of type 2 diabetes and cardiovascular disease", "normal weight", "underweight", "no extra risk",
  "Asians develop metabolic risk at lower BMI; the consultation proposed 23.0-27.4 as increased risk and 27.5 or more as high risk.", "Source: WHO Expert Consultation, Appropriate body-mass index for Asian populations, Lancet 2004;363:157-163 https://doi.org/10.1016/S0140-6736(03)15268-3")
m("Waist-to-hip ratio above which abdominal obesity is defined by WHO in men is", "0.90", "0.70", "1.20", "0.60",
  "WHO defines abdominal obesity as waist-hip ratio above 0.90 in men and above 0.85 in women.", "Source: WHO, Waist circumference and waist-hip ratio: report of a WHO expert consultation (2008) https://iris.who.int/handle/10665/44583")
m("Which anthropometric index reflects long-term (chronic) undernutrition in children?", "Height-for-age", "Weight-for-height", "MUAC", "Weight-for-age on one visit",
  "Low height-for-age (stunting) results from prolonged or repeated deprivation; weight-for-height shows recent wasting.", S_WHOGS)
m("The 'road to health' growth chart used in many clinics mainly plots", "weight against age", "BMI against income", "head size against weight", "height against weight of parents",
  "The chart records the child's weight at each visit to show the growth curve.", S_WHOGS)
m("A flat growth curve (no weight gain) over two consecutive visits in an infant should be", "treated as a warning sign needing assessment and counselling", "ignored if the child looks cheerful", "regarded as normal", "treated by stopping breastfeeding",
  "Growth faltering is an early warning and calls for checking feeding, illness and care.", S_WHOGS)
m("Head circumference at birth of a healthy term infant is about", "34-35 cm", "20 cm", "45 cm", "28 cm",
  "Mean head circumference of a term newborn is near 34 cm, and chest circumference is about the same by 1 year.", S_WHOGS)
m("Which method assesses the usual food intake of an individual over a long period using a list of foods and how often each is eaten?", "Food frequency questionnaire", "24-hour recall", "Weighed food record", "Duplicate diet analysis",
  "An FFQ asks about the frequency and often the portion of foods over weeks or months.", "Source: Gibson RS, Principles of Nutritional Assessment, 2nd ed., Oxford University Press (standard reference); no web page opened.")
m("The main weakness of the 24-hour dietary recall for describing a person's usual intake is that", "one day does not represent day-to-day variation", "it needs a laboratory", "it cannot be used in adults", "it measures only vitamins",
  "A single recall reflects only one day; repeated recalls are needed to estimate usual intake.", "Source: Gibson RS, Principles of Nutritional Assessment (standard reference); no web page opened.")
m("Which biochemical indicator best reflects the body's iron stores?", "Serum ferritin", "Serum albumin", "Blood urea", "Serum calcium",
  "Ferritin falls first when stores are depleted; below 15 microgram/L in adults indicates iron deficiency.", "Source: WHO guideline on use of ferritin concentrations to assess iron status (2020) https://www.who.int/publications/i/item/9789240000124")
m("According to WHO, the haemoglobin below which a non-pregnant woman aged 15 years or older is classed as anaemic is", "120 g/L", "100 g/L", "130 g/L", "110 g/L",
  "WHO cut-offs: children 6-59 months 110; pregnant women 110; non-pregnant women 120; men 130 g/L.", S_WHOHB)
m("Under WHO cut-offs, a pregnant woman with haemoglobin 95 g/L has", "moderate anaemia", "severe anaemia", "mild anaemia", "no anaemia",
  "In pregnancy: mild 100-109, moderate 70-99, severe below 70 g/L.", S_WHOHB)
m("Which serum protein, because of its short half-life of about 2 days, is a sensitive marker of recent protein status?", "Transthyretin (prealbumin)", "Albumin", "Immunoglobulin G", "Haemoglobin",
  "Prealbumin has a half-life of 2-3 days, transferrin about 8 days and albumin about 20 days.", S_ESPEN)
m("The conversion factor from nitrogen to protein for most foods is", "6.25", "4.0", "9.0", "1.25",
  "Protein is about 16% nitrogen, so protein = N x 100/16 = N x 6.25. A diet with 12 g N has 75 g protein.", "Source: FAO, Food energy - methods of analysis and conversion factors (2003) https://www.fao.org/4/y5022e/y5022e00.htm")
m("Night blindness is an early clinical sign of", "vitamin A deficiency", "iodine deficiency", "vitamin D deficiency", "zinc excess",
  "Vitamin A is needed for rhodopsin, the visual pigment of rods used in dim light.", S_WHOVA)
m("Bitot's spots are a sign of", "vitamin A deficiency", "iron deficiency", "iodine deficiency", "vitamin C deficiency",
  "They are foamy patches of keratinised conjunctiva, typical of xerophthalmia.", S_WHOVA)
m("The WHO recommended vitamin A supplementation for children aged 12-59 months in areas where deficiency is a public health problem is", "200,000 IU every 4-6 months", "50,000 IU every day", "1,000,000 IU once", "10,000 IU every week",
  "WHO advises 100,000 IU for infants 6-11 months and 200,000 IU for 12-59 months every 4-6 months.", "Source: WHO, Guideline: vitamin A supplementation in infants and children 6-59 months of age (2011) https://www.who.int/publications/i/item/9789241501767")
m("Exclusive breastfeeding means that the infant receives", "only breast milk (with drops of vitamins, minerals or medicines if needed) and no water or other foods", "breast milk and water", "breast milk and cow's milk", "breast milk and a little rice",
  "WHO definition: no other food or drink, not even water.", S_WHOBF)
m("WHO recommends starting complementary feeding at", "6 months of age", "2 months", "4 months", "12 months",
  "Breast milk alone no longer meets all needs after 6 months, so safe, nutritious complementary foods are added while breastfeeding continues to 2 years or more.", S_WHOBF)
m("The first milk produced in the first few days after delivery, rich in antibodies, is called", "colostrum", "foremilk", "hindmilk", "formula",
  "Colostrum is thick, yellow and rich in IgA, protein and vitamin A.", S_WHOBF)
m("Which of the following is the main carbohydrate in human milk?", "Lactose", "Sucrose", "Maltose", "Fructose",
  "Human milk has about 7 g lactose per 100 ml.", S_WHOBF)
m("Which hormone causes the let-down (milk ejection) reflex?", "Oxytocin", "Prolactin", "Insulin", "Thyroxine",
  "Suckling releases oxytocin from the posterior pituitary which contracts myoepithelial cells; prolactin makes milk.", S_WHOBF)
m("For a breastfed child aged 6-8 months, the minimum meal frequency of complementary food is", "2 times a day", "6 times a day", "once a week", "10 times a day",
  "WHO/UNICEF indicators: 2 feeds for breastfed 6-8 months, 3 feeds for 9-23 months, plus snacks as needed.", "Source: WHO/UNICEF, Indicators for assessing infant and young child feeding practices (2021) https://www.who.int/publications/i/item/9789240018389")
m("The WHO/UNICEF indicator 'minimum dietary diversity' for children aged 6-23 months means the child ate foods from at least", "5 of 8 food groups", "2 of 8 food groups", "8 of 8 food groups", "3 of 4 food groups",
  "Since 2021 the indicator needs 5 or more of 8 groups (breast milk, grains/roots/tubers, legumes/nuts, dairy, flesh foods, eggs, vitamin A-rich fruits and vegetables, other fruits and vegetables).", "Source: WHO/UNICEF, Indicators for assessing infant and young child feeding practices (2021) https://www.who.int/publications/i/item/9789240018389")
m("According to WHO, daily iron and folic acid supplementation for pregnant women is", "30-60 mg elemental iron and 400 micrograms folic acid", "5 mg iron and 5 mg folic acid", "200 mg iron and 4 mg folic acid", "no iron, only calcium",
  "The 2012 WHO guideline recommends this daily dose to prevent anaemia and low birth weight.", S_WHOFE)
m("Extra energy needed by a well-nourished woman in the third trimester of pregnancy, according to FAO/WHO/UNU (2004), is about", "475 kcal a day", "85 kcal a day", "1000 kcal a day", "no extra energy",
  "Extra energy is about 85 (1st), 285 (2nd) and 475 kcal/day (3rd trimester).", "Source: FAO/WHO/UNU, Human energy requirements (2004 report) https://www.fao.org/4/y5686e/y5686e00.htm")
m("Recommended total weight gain in pregnancy for a woman with a normal pre-pregnancy BMI (IOM 2009) is", "11.5-16 kg", "5-6 kg", "20-25 kg", "no gain",
  "IOM: underweight 12.5-18 kg, normal 11.5-16 kg, overweight 7-11.5 kg, obese 5-9 kg.", "Source: Institute of Medicine, Weight Gain During Pregnancy: Reexamining the Guidelines (2009) https://www.ncbi.nlm.nih.gov/books/NBK32813/")
m("Which nutrient, taken in excess as retinol in early pregnancy, may cause birth defects?", "Vitamin A", "Vitamin C", "Dietary fibre", "Vitamin B1",
  "High intakes of preformed vitamin A (retinol) are teratogenic; beta-carotene is not.", "Source: WHO, Guideline: vitamin A supplementation in pregnant women (2011) https://www.who.int/publications/i/item/9789241501781")
m("Low birth weight is defined by WHO as birth weight below", "2500 g", "1500 g", "3000 g", "1000 g",
  "LBW is under 2500 g; very low birth weight under 1500 g.", "Source: WHO, Low birth weight https://www.who.int/data/nutrition/nlis/info/low-birth-weight")
m("In the Wellcome classification, a child at 60-80% of the expected weight for age with oedema is classified as", "kwashiorkor", "marasmus", "marasmic kwashiorkor", "normal",
  "60-80% with oedema = kwashiorkor; under 60% without oedema = marasmus; under 60% with oedema = marasmic kwashiorkor.", "Source: Wellcome Trust Working Party, Lancet 1970;2:302 (classification); WHO SAM guideline https://www.who.int/publications/i/item/9789241506328")
m("Which of the following is characteristic of kwashiorkor but not of marasmus?", "Bilateral pitting oedema", "Severe loss of body fat and muscle", "Wizened old-man face", "Voracious appetite and wasting only",
  "Kwashiorkor shows pitting oedema, flaky-paint skin and sparse hair; marasmus shows extreme wasting without oedema.", S_WHOSAM)
m("The WHO starter therapeutic milk (F-75) provides", "75 kcal per 100 ml", "7.5 kcal per 100 ml", "750 kcal per 100 ml", "175 kcal per 100 ml",
  "F-75 (75 kcal and 0.9 g protein per 100 ml) is used in the stabilisation phase; F-100 (100 kcal/100 ml) in rehabilitation.", S_WHOSAM)
m("A child with SAM and good appetite and no medical complication is treated according to WHO as", "an outpatient with ready-to-use therapeutic food", "an inpatient on IV fluids", "with a low-calorie diet", "with only vitamin A",
  "Community-based management gives RUTF at home with weekly or fortnightly follow-up when appetite is good and there are no complications.", S_WHOEX)
m("The recommended WHO low-osmolarity oral rehydration solution has an osmolarity of", "245 mOsm/L", "311 mOsm/L", "500 mOsm/L", "100 mOsm/L",
  "Reduced-osmolarity ORS contains sodium 75 mmol/L and glucose 75 mmol/L (245 mOsm/L) and reduces stool volume.", "Source: WHO/UNICEF, Oral rehydration salts: production of the new ORS (2006) https://iris.who.int/handle/10665/69227")
m("For a child over six months with diarrhoea, WHO recommends zinc supplementation of", "20 mg a day for 10-14 days", "1 mg a day for 3 days", "200 mg a day for 1 day", "100 mg once a month",
  "Zinc 20 mg daily (10 mg under 6 months) for 10-14 days reduces duration and recurrence of diarrhoea.", "Source: WHO/UNICEF joint statement, Clinical management of acute diarrhoea (2004) https://iris.who.int/handle/10665/68627")
m("Which of the following is NOT a feature of iron deficiency anaemia?", "Macrocytic red cells with high MCV", "Pallor", "Koilonychia", "Low serum ferritin",
  "Iron deficiency gives microcytic, hypochromic anaemia (low MCV); macrocytosis suggests B12 or folate deficiency.", S_WHOHB)
m("A goitre rate of 5% or more in school-age children (6-12 years) shows that iodine deficiency is", "a public health problem", "absent", "eliminated", "limited to adults only",
  "Total goitre rate of 5% or higher defines a public health problem in that age group.", S_WHOI)
m("According to WHO, a median urinary iodine of 150-249 micrograms per litre in pregnant women indicates", "adequate iodine intake", "severe deficiency", "excessive intake", "mild deficiency",
  "Pregnant women: below 150 insufficient; 150-249 adequate; 250-499 above requirements; 500 or more excessive.", S_WHOI)
m("Cretinism results from severe iodine deficiency occurring", "during fetal life and early infancy", "only in old age", "caused by excess iodine", "unrelated to the thyroid",
  "Lack of thyroid hormone damages brain development, giving mental retardation, deaf-mutism and short stature.", S_WHOI)
m("Stunting in children under five is defined as height-for-age below", "-2 Z-scores of the WHO median", "-1 Z-score", "+2 Z-scores", "-5 Z-scores",
  "Below -2 SD is stunting (moderate and severe); below -3 SD is severe stunting.", S_WHOGS)
m("The most critical period for preventing stunting, called the first 1000 days, runs from", "conception to the child's second birthday", "birth to age 10", "age 5 to 10 years", "adolescence to marriage",
  "About 270 days of pregnancy plus 730 days of the first two years.", "Source: WHO, Stunting policy brief (2014) https://www.who.int/publications/i/item/WHO-NMH-NHD-14.3")
m("Which of the following is the best measure of acute malnutrition for a quick community screening in the field?", "MUAC", "Serum albumin", "Skinfold with calipers", "Bone age X-ray",
  "MUAC needs only a colour-coded tape and is simple and quick.", S_WHOSAM)
m("In adolescent girls, the main reason for a high risk of iron deficiency anaemia is", "growth spurt and menstrual blood loss with low iron intake", "high intake of meat", "low energy expenditure", "excess vitamin C",
  "Rapid growth and menstruation raise iron needs, while diets often lack absorbable iron.", S_NIN)
m("For healthy older adults, ESPEN recommends a protein intake of at least", "1.0-1.2 g per kg body weight per day", "0.2 g per kg", "3.0 g per kg", "0.5 g per kg",
  "Older people have anabolic resistance and need more protein per kg than the 0.8 g/kg of younger adults to preserve muscle.", "Source: Deutz NE et al. / ESPEN expert group, Clin Nutr 2014;33:929-936 https://doi.org/10.1016/j.clnu.2014.04.007")
m("Sarcopenia in elderly people refers to", "loss of muscle mass and strength", "excess body fat", "loss of bone mineral", "loss of appetite only",
  "It is a progressive loss of skeletal muscle mass and function with age.", S_ESPEN)

# ---- chunk 3: diet therapy, public health nutrition, food science
m("For diagnosing diabetes, a fasting plasma glucose of at least", "126 mg/dL (7.0 mmol/L)", "100 mg/dL", "90 mg/dL", "160 mg/dL",
  "WHO/ADA criteria: fasting plasma glucose 7.0 mmol/L or more, 2-hour OGTT 11.1 mmol/L or more, or HbA1c 6.5% or more.", S_ADA, "Source: WHO, Definition and diagnosis of diabetes mellitus (2006) https://iris.who.int/handle/10665/43588")
m("A person with diabetes who is conscious and has a blood glucose of 55 mg/dL should first take about", "15 g of fast-acting carbohydrate such as glucose tablets or juice", "a large fatty meal", "an extra dose of insulin", "a cup of black tea without sugar",
  "The 'rule of 15': 15 g of quick carbohydrate, recheck in 15 minutes and repeat if still low.", S_ADA)
m("Which food has the lowest glycaemic index?", "Boiled chickpeas (bengal gram)", "White bread", "Cornflakes", "Boiled potato (mashed)",
  "Pulses are low GI (about 28-35) because of intact structure, protein and fibre.", "Source: Atkinson FS et al., International tables of glycemic index and glycemic load values 2021, Am J Clin Nutr https://doi.org/10.1093/ajcn/nqab233")
m("The DASH diet that lowers blood pressure emphasises", "fruits, vegetables, low-fat dairy and whole grains with less salt and saturated fat", "high-protein, very low-carbohydrate meals", "only liquid meals", "high salt and processed meat",
  "DASH (Dietary Approaches to Stop Hypertension) is rich in potassium, calcium, magnesium and fibre.", "Source: NHLBI, DASH eating plan https://www.nhlbi.nih.gov/education/dash-eating-plan")
m("WHO recommends that adults consume less than how many grams of salt a day?", "5 g (about 2 g sodium)", "10 g", "1 g", "15 g",
  "WHO advises under 5 g salt (2 g sodium) daily to lower blood pressure and cardiovascular risk.", S_WHONA)
m("WHO recommends that free sugars supply less than what percentage of total energy intake?", "10%", "40%", "30%", "25%",
  "A strong recommendation of under 10%, and a conditional suggestion of under 5% for additional benefit.", S_WHOSUG)
m("WHO advises that trans fatty acids should provide less than what percentage of total energy?", "1%", "10%", "5%", "15%",
  "Industrially produced trans fat raises LDL and lowers HDL; the limit is under 1% of energy.", "Source: WHO, Healthy diet fact sheet https://www.who.int/news-room/fact-sheets/detail/healthy-diet ; REPLACE action package https://www.who.int/teams/nutrition-and-food-safety/replace-trans-fat")
m("A tube feed of 1.5 kcal/ml is given at 80 ml per hour for 16 hours. The energy supplied is", "1920 kcal", "1200 kcal", "960 kcal", "2400 kcal",
  "80 ml x 16 h = 1280 ml; 1280 x 1.5 = 1920 kcal.", S_ESPEN)
m("The preferred route of feeding a patient who cannot eat enough but has a working gut is", "enteral (oral supplements or tube)", "parenteral", "no feeding for a week", "rectal feeding",
  "'If the gut works, use it': enteral feeding keeps gut integrity and has fewer complications than parenteral nutrition.", S_ESPEN)
m("Dextrose provides about how many kilocalories per gram in parenteral nutrition?", "3.4", "4.0", "9.0", "7.0",
  "Hydrated dextrose (glucose monohydrate) gives 3.4 kcal/g; amino acids 4 kcal/g; lipid emulsion 20% about 2 kcal/ml.", S_ESPEN)
m("The most important electrolyte disturbance in refeeding syndrome is", "low phosphate (hypophosphataemia)", "high sodium", "high calcium", "low chloride only",
  "Insulin surge on refeeding drives phosphate, potassium and magnesium into cells; thiamine should be given before feeding in at-risk patients.", "Source: NICE CG32 Nutrition support for adults https://www.nice.org.uk/guidance/cg32 ; ESPEN https://www.espen.org/guidelines-home/espen-guidelines")
m("For a stable adult with chronic kidney disease not on dialysis and GFR below 30 mL/min, KDIGO suggests a protein intake of about", "0.8 g/kg/day", "2.0 g/kg/day", "0.1 g/kg/day", "3.0 g/kg/day",
  "KDIGO suggests avoiding high protein intake above 1.3 g/kg and lowering to 0.8 g/kg in adults with GFR under 30.", S_KDIGO)
m("Patients on maintenance haemodialysis generally need", "more protein (about 1.0-1.2 g/kg/day) because of losses during dialysis", "very little protein", "no potassium control", "unlimited fluid",
  "Dialysis removes amino acids and causes catabolism, so protein is not restricted.", "Source: KDOQI Clinical Practice Guideline for Nutrition in CKD 2020 https://www.kidney.org/professionals/guidelines/guidelines_commentaries/nutrition-in-ckd")
m("Which food should a patient with hyperkalaemia from kidney failure limit?", "Banana and coconut water", "White rice", "Apple", "Boiled egg white",
  "Bananas, coconut water, potato, tomato and dried fruit are rich in potassium.", S_KDIGO)
m("Hepatic encephalopathy patients with cirrhosis are advised by ESPEN to", "continue adequate protein of 1.2-1.5 g/kg without long-term restriction", "avoid all protein", "eat only fat", "fast overnight",
  "Protein restriction worsens malnutrition and sarcopenia; late-evening snacks help prevent overnight catabolism.", "Source: EASL Clinical Practice Guidelines on nutrition in chronic liver disease, J Hepatol 2019;70:172-193 https://doi.org/10.1016/j.jhep.2018.06.024")
m("In phenylketonuria the diet must restrict", "phenylalanine", "lactose", "gluten", "iron",
  "PKU is a lack of phenylalanine hydroxylase; a low-phenylalanine diet with a special formula prevents brain damage.", "Source: NIH, Phenylketonuria: screening and management consensus (2000) https://www.ncbi.nlm.nih.gov/books/NBK1504/")
m("A person with coeliac disease should avoid", "wheat, barley and rye", "rice and maize", "milk and curd", "fruits",
  "Gluten-containing grains trigger immune injury of the small intestine in coeliac disease.", "Source: WHO/FAO Codex Standard for gluten-free foods (CXS 118-1979) https://www.fao.org/fao-who-codexalimentarius")
m("Lactose intolerance is due to a deficiency of", "lactase", "sucrase", "amylase", "lipase",
  "Without lactase, lactose reaches the colon and ferments, causing bloating and diarrhoea; curd or yoghurt is often tolerated.", "Source: NIH NIDDK, Lactose intolerance https://www.niddk.nih.gov/health-information/digestive-diseases/lactose-intolerance")
m("A diet for gout should limit", "purine-rich foods such as organ meats and alcohol (beer)", "water", "low-fat dairy", "vegetables",
  "Purines are broken down to uric acid; organ meats, some seafood and beer raise uric acid.", "Source: American College of Rheumatology gout guideline https://www.rheumatology.org/Practice-Quality/Clinical-Support/Clinical-Practice-Guidelines/Gout")
m("A person keeps energy intake 1000 kcal a day below energy expenditure. About how much body fat is lost in a week (7700 kcal is about 1 kg of body fat)?", "0.9 kg", "3 kg", "0.1 kg", "5 kg",
  "7 x 1000 = 7000 kcal; 7000 / 7700 = 0.91 kg a week.", "Source: Hall KD et al., Quantification of the effect of energy imbalance on bodyweight, Lancet 2011;378:826-837 https://doi.org/10.1016/S0140-6736(11)60812-X ; arithmetic checked with python3")
m("Which dietary approach is the cornerstone of treating most cases of obesity?", "Reduced energy intake with increased physical activity and behaviour change", "Skipping breakfast daily", "Very low protein diet", "Only vitamin supplements",
  "A sustained energy deficit combined with exercise and behavioural support is the standard first-line treatment.", "Source: WHO, Obesity and overweight fact sheet https://www.who.int/news-room/fact-sheets/detail/obesity-and-overweight")
m("Metabolic syndrome (IDF) in South Asian men requires central obesity defined by waist circumference of at least", "90 cm", "102 cm", "80 cm", "110 cm",
  "IDF: waist 90 cm or more for South Asian men and 80 cm or more for women, plus two other factors.", "Source: International Diabetes Federation, The IDF consensus worldwide definition of the metabolic syndrome (2006) https://idf.org/media/uploads/2023/05/attachments-30.pdf")
m("Which type of fat is advised to replace saturated fat to help lower LDL cholesterol?", "Polyunsaturated and monounsaturated fat", "Trans fat", "Palm kernel oil", "Butter",
  "Replacing saturated fat with unsaturated fat lowers LDL; WHO advises saturated fat below 10% of energy.", "Source: WHO, Saturated fatty acid and trans-fatty acid intake for adults and children: guideline (2023) https://www.who.int/publications/i/item/9789240073630")
m("A patient with dysphagia who aspirates thin fluids is usually given", "thickened fluids and texture-modified food", "only clear water", "fried foods", "dry biscuits",
  "Thickening slows the bolus and reduces aspiration; assessment by a speech therapist guides the texture level.", S_ESPEN)
m("The Baby-Friendly Hospital Initiative is based on", "the Ten Steps to Successful Breastfeeding", "the Five Keys to Safer Food", "the DASH diet", "the Codex general standard",
  "WHO/UNICEF initiative: maternity facilities follow ten steps to protect, promote and support breastfeeding.", "Source: WHO/UNICEF, Implementation guidance: protecting, promoting and supporting breastfeeding (2018) https://www.who.int/publications/i/item/9789241513807")
m("The International Code of Marketing of Breast-milk Substitutes was adopted by the World Health Assembly in", "1981", "1948", "1995", "2010",
  "WHA34.22 of May 1981; it bans advertising of infant formula to the public and free samples to mothers.", "Source: WHO, International Code of Marketing of Breast-milk Substitutes (1981) https://www.who.int/publications/i/item/9241541601")
m("Universal salt iodisation as a strategy aims to", "prevent iodine deficiency disorders", "prevent anaemia", "reduce hypertension", "improve vitamin A",
  "Adding iodine to all edible salt is the main long-term strategy to control IDD in a population.", S_WHOI)
m("Which strategy is the long-term, sustainable approach to controlling micronutrient deficiencies in a community?", "Dietary diversification", "Only high-dose supplements for life", "Imports of canned food", "Reducing food intake",
  "Supplementation, fortification and diversification are the three approaches; diversification is the most sustainable.", "Source: FAO/WHO, Guidelines on food fortification with micronutrients (2006) https://www.who.int/publications/i/item/9241594012")
m("Double-fortified salt contains", "iodine and iron", "iodine and vitamin A", "zinc and fluoride", "iron and calcium",
  "Developed in India (NIN) to tackle both iodine deficiency and iron deficiency anaemia.", "Source: ICMR-NIN, Double fortified salt https://www.nin.res.in")
m("Which indicator is used to show stunting prevalence trends at national level?", "Percentage of under-five children with height-for-age below -2 SD", "Number of hospital beds", "Rice production", "Mean BMI of adults",
  "Prevalence is the share of children below the cut-off in a survey.", S_WHOGS)
m("The Sustainable Development Goal related to ending hunger and all forms of malnutrition is", "SDG 2", "SDG 1", "SDG 6", "SDG 13",
  "SDG 2 'Zero hunger'; target 2.2 ends all forms of malnutrition by 2030.", "Source: UN, Sustainable Development Goal 2 https://sdgs.un.org/goals/goal2")
m("The Maillard reaction is a browning reaction between", "amino groups of proteins and reducing sugars", "fat and water", "vitamins and minerals", "starch and iodine only",
  "It gives the colour and flavour of baked bread, roasted meat and toasted foods, and can lower lysine availability.", "Source: standard food chemistry (Belitz, Grosch & Schieberle, Food Chemistry); no web page opened.")
m("Gelatinisation of starch occurs when starch granules are heated in", "water, swelling and thickening the mixture", "dry air only", "oil only", "cold water",
  "Heated starch granules absorb water, swell, lose crystallinity and thicken; cooling may then cause retrogradation (staling).", "Source: standard food chemistry (Belitz et al.); no web page opened.")
m("The staling of bread and hardening of cooked rice on cooling is mainly due to", "retrogradation of starch", "gelatinisation", "caramelisation", "protein hydrolysis",
  "Amylose and amylopectin re-associate into crystalline structures on cooling.", "Source: standard food chemistry (Belitz et al.); no web page opened.")
m("The wheat proteins that form gluten when mixed with water are", "gliadin and glutenin", "albumin and globulin", "casein and whey", "collagen and elastin",
  "Gliadin gives extensibility and glutenin gives elasticity to dough.", "Source: standard food chemistry (Belitz et al.); no web page opened.")
m("Milk proteins coagulate to form curd when pH falls to about", "4.6", "7.4", "9.0", "6.7",
  "Casein is at its isoelectric point near pH 4.6; lactic acid bacteria make curd this way.", "Source: standard dairy chemistry (Walstra et al., Dairy Science and Technology); no web page opened.")
m("Water activity (aw) of pure water is", "1.0", "0.0", "0.5", "10.0",
  "aw = vapour pressure of food / vapour pressure of pure water; pure water has aw 1.0.", "Source: standard food science (Fennema's Food Chemistry); no web page opened.")
m("Below approximately which water activity does growth of most food-spoilage bacteria stop?", "0.91", "0.99", "0.50", "0.30",
  "Most bacteria need aw above about 0.91, yeasts above 0.88 and moulds above 0.80.", "Source: standard food microbiology (Jay, Modern Food Microbiology); no web page opened.")
m("Rancidity caused by oxidation of unsaturated fats is called", "oxidative rancidity", "hydrolytic rancidity only", "ketonic caramelisation", "fermentation",
  "Oxygen attacks double bonds, forming peroxides then aldehydes and ketones with off flavours; antioxidants (tocopherols, BHA, BHT) slow it.", "Source: standard food chemistry (Belitz et al.); no web page opened.")
m("The peroxide value of an oil is used to measure", "the degree of early oxidative rancidity", "its melting point", "its vitamin E", "its water content",
  "A rising peroxide value shows primary oxidation; it is a standard quality test in oil specifications.", "Source: Codex Standard for Named Vegetable Oils (CXS 210-1999) https://www.fao.org/fao-who-codexalimentarius")
m("Hydrogenation of vegetable oils is done to", "raise melting point and stability, with possible formation of trans fats", "increase vitamin C", "reduce protein", "make oil more unsaturated",
  "Hydrogen is added to double bonds, giving a solid fat like vanaspati; partial hydrogenation yields trans isomers.", "Source: WHO, REPLACE trans fat https://www.who.int/teams/nutrition-and-food-safety/replace-trans-fat")
m("Pectin forms a gel in jam when it is boiled with", "sufficient sugar and acid", "salt and alkali", "protein and fat", "water only",
  "A gel needs about 60-65% sugar, pH about 3.0-3.4 and pectin of 1% or so.", "Source: standard food science (Potter & Hotchkiss, Food Science); no web page opened.")
m("Enzymic browning of cut apple and potato is caused by", "polyphenol oxidase", "amylase", "lipase", "pepsin",
  "The enzyme oxidises phenols to quinones in the presence of oxygen; lemon juice (acid, vitamin C) slows it.", "Source: standard food science (Potter & Hotchkiss); no web page opened.")
m("An emulsifier such as lecithin in egg yolk works by", "holding oil and water droplets together in an emulsion", "removing all water", "killing bacteria", "adding sweetness",
  "Lecithin has water-loving and oil-loving ends and stabilises mayonnaise.", "Source: standard food chemistry (Belitz et al.); no web page opened.")
m("The iodine value of a fat indicates its", "degree of unsaturation", "acidity", "water content", "colour",
  "Grams of iodine absorbed per 100 g of fat; higher value means more double bonds (liquid oils).", "Source: standard food analysis (Pearson's Composition and Analysis of Foods); no web page opened.")

# ---- chunk 4: processing and preservation, food microbiology, safety and HACCP, food law and labelling, analysis
S_FM = "Source: standard food microbiology (Jay, Modern Food Microbiology); WHO Food safety fact sheet https://www.who.int/news-room/fact-sheets/detail/food-safety ; no textbook opened."
S_FP = "Source: standard food processing texts (Potter & Hotchkiss, Food Science; Fellows, Food Processing Technology); no web page opened."
S_AN = "Source: AOAC / standard food analysis (Nielsen, Food Analysis; Pearson's Composition and Analysis of Foods); no web page opened."
m("Pasteurisation of milk by the high-temperature short-time (HTST) method uses", "72 degrees C for 15 seconds", "63 degrees C for 30 minutes", "135 degrees C for 2 seconds", "100 degrees C for 1 hour",
  "HTST is 72 C for at least 15 s; the holder (LTLT) method is 63 C for 30 min; UHT is 135-150 C for a few seconds.", "Source: Codex Code of Hygienic Practice for Milk and Milk Products (CXC 57-2004) https://www.fao.org/fao-who-codexalimentarius ; FDA Pasteurized Milk Ordinance")
m("The alkaline phosphatase test is used to show that milk has been", "adequately pasteurised", "adulterated with water", "fermented", "sterilised at 121 degrees C",
  "Phosphatase is destroyed at pasteurisation temperatures; a positive test means under-heating or raw milk contamination.", S_FP)
m("UHT milk is heated to about", "135-150 degrees C for a few seconds", "63 degrees C for 30 min", "50 degrees C for 1 min", "100 degrees C for 24 h",
  "Ultra-high temperature treatment with aseptic packaging gives milk that is stable for months without refrigeration.", S_FP)
m("Canned low-acid foods are processed to destroy spores of", "Clostridium botulinum", "Lactobacillus", "Saccharomyces", "Penicillium",
  "C. botulinum is the most heat-resistant dangerous spore-former in low-acid canned foods; the '12D' botulinum cook is applied.", "Source: US FDA, Low-acid canned foods regulations (21 CFR 113) https://www.ecfr.gov/current/title-21/chapter-I/subchapter-B/part-113")
m("Foods with pH above which value are called 'low-acid foods' in canning?", "4.6", "7.0", "2.0", "5.8",
  "Below pH 4.6 C. botulinum cannot grow or produce toxin, so acid foods need less severe heating.", "Source: US FDA, Acidified foods (21 CFR 114) https://www.ecfr.gov/current/title-21/chapter-I/subchapter-B/part-114")
m("The purpose of blanching vegetables before freezing is to", "inactivate enzymes and reduce microbial load", "increase vitamin C", "make them sweet", "remove all fibre",
  "Brief heating (boiling water or steam) stops enzymes causing off-flavour, colour and nutrient loss.", S_FP)
m("The usual temperature for frozen storage of foods is", "-18 degrees C or below", "+4 degrees C", "0 degrees C", "-2 degrees C",
  "Codex and IIR recommend -18 C; at this temperature microbial growth stops.", "Source: Codex Recommended International Code of Practice for the Processing and Handling of Quick Frozen Foods (CXC 8-1976) https://www.fao.org/fao-who-codexalimentarius")
m("Freeze-drying (lyophilisation) removes water by", "sublimation of ice under vacuum", "boiling at normal pressure", "adding salt", "pressing",
  "Frozen food is placed under a vacuum so that ice turns directly to vapour, keeping structure and nutrients.", S_FP)
m("Which preservative is permitted for use in acidic foods such as pickles and fruit drinks?", "Sodium benzoate", "Formalin", "Boric acid", "Borax",
  "Benzoic acid is effective at pH below 4.5 against yeasts and moulds; formalin and boric acid are not permitted food additives.", "Source: Codex General Standard for Food Additives (CXS 192-1995) https://www.fao.org/gsfaonline/")
m("Jam, jelly and squash are preserved mainly by", "high sugar concentration lowering water activity", "radiation", "canning in vacuum", "freeze-drying",
  "A concentration of about 65% sugar reduces aw and prevents microbial growth.", S_FP)
m("The radura symbol on food packages denotes that the food has been", "treated by ionising radiation", "genetically modified", "organically produced", "pasteurised",
  "The Radura is the international symbol for irradiated food (Codex General Standard for Irradiated Foods).", "Source: Codex General Standard for Irradiated Foods (CXS 106-1983) https://www.fao.org/fao-who-codexalimentarius")
m("In the hurdle technology approach to preservation, food stability is achieved by", "combining several mild preserving factors", "using only one very strong method", "storing at room temperature", "removing all packaging",
  "Mild combined hurdles (aw, pH, temperature, preservatives) inhibit microbes with less quality loss.", S_FP)
m("Fermentation of milk to curd is mainly due to", "Lactobacillus (lactic acid bacteria)", "Salmonella", "Aspergillus", "Clostridium",
  "Lactic acid bacteria turn lactose to lactic acid, lowering pH and curdling the casein.", S_FP)
m("Which food-borne illness has a short incubation period of 1-6 hours caused by a heat-stable preformed toxin?", "Staphylococcus aureus food poisoning", "Typhoid fever", "Hepatitis A", "Listeriosis",
  "S. aureus enterotoxin is not destroyed by cooking; handlers with skin infections or nasal carriage contaminate cooked food.", S_FM)
m("Fried rice left at room temperature for long may cause emetic illness due to", "Bacillus cereus", "Vibrio cholerae", "Taenia solium", "Entamoeba histolytica",
  "B. cereus spores survive boiling; the heat-stable emetic toxin (cereulide) forms when cooked rice is held warm.", S_FM)
m("Which organism can multiply at refrigerator temperatures and is a special risk for pregnant women eating soft cheese?", "Listeria monocytogenes", "Clostridium perfringens", "Salmonella Typhi", "Rotavirus",
  "Listeria grows at 0-45 C and can cause miscarriage and stillbirth.", S_FM)
m("Aflatoxins that contaminate stored groundnuts and maize are produced by", "Aspergillus flavus", "Penicillium camemberti", "Rhizopus", "Saccharomyces cerevisiae",
  "Aflatoxin B1 is a potent liver carcinogen (IARC Group 1) favoured by warm humid storage.", "Source: WHO, Aflatoxins fact sheet / IARC Monographs https://www.who.int/news-room/fact-sheets/detail/aflatoxins")
m("Cysticercosis and taeniasis in people can be transmitted by eating undercooked", "pork", "fish", "milk", "eggs",
  "Taenia solium cysticerci in pork; Taenia saginata is in beef.", "Source: WHO, Taeniasis/cysticercosis fact sheet https://www.who.int/news-room/fact-sheets/detail/taeniasis-cysticercosis")
m("The temperature range known as the 'danger zone' for bacterial growth in food is about", "5 to 60 degrees C", "-20 to 0 degrees C", "70 to 100 degrees C", "100 to 150 degrees C",
  "Between 5 and 60 C many pathogens multiply; WHO advises keeping food hot above 60 C and cold below 5 C.", S_5K)
m("The WHO Five Keys to Safer Food include", "keep clean; separate raw and cooked; cook thoroughly; keep food at safe temperatures; use safe water and raw materials", "boil, bake, fry, grill, steam", "buy, store, cook, serve, discard", "wash, rinse, dry, label, pack",
  "These five key messages are the basis of food-safety education.", S_5K)
m("WHO advises cooking food, such as soups and stews of meat, until it reaches a temperature of at least", "70 degrees C", "40 degrees C", "50 degrees C", "30 degrees C",
  "Reaching 70 C throughout kills most non-spore-forming pathogens.", S_5K)
m("Cross-contamination in a kitchen is best prevented by", "using separate boards and knives for raw meat and ready-to-eat foods", "washing meat with a cloth used for vegetables", "storing cooked food under raw meat", "using one towel for everything",
  "Raw and cooked foods must be kept apart in preparation and in the refrigerator.", S_5K)
m("The number of principles of HACCP in the Codex system is", "7", "5", "12", "3",
  "Hazard analysis; determine CCPs; set critical limits; monitoring; corrective actions; verification; documentation and record keeping.", S_HACCP)
m("A critical control point (CCP) is a step at which", "control can be applied to prevent, eliminate or reduce a hazard to an acceptable level", "the food is sold", "the cost is calculated", "the product is labelled only",
  "A CCP is essential to food safety, with a measurable critical limit.", S_HACCP)
m("In HACCP, the first principle is to", "conduct a hazard analysis", "verify the system", "keep records", "set corrective actions",
  "A team lists hazards at each step of the flow diagram before identifying CCPs.", S_HACCP)
m("For cooking chicken, a critical limit at a CCP is best stated as", "a core temperature of 74 degrees C or more reached", "cook until it looks done", "cook for as long as possible", "use a clean pan",
  "A critical limit must be measurable (e.g. temperature, time); 74 C (or 70 C for 2 minutes) is a typical limit.", "Source: US FDA Food Code (2022) https://www.fda.gov/food/retail-food-protection/fda-food-code ; WHO Five Keys https://www.who.int/publications/i/item/9789241594639")
m("Which of the following is a chemical hazard in food?", "Pesticide residue", "Salmonella", "Piece of glass", "Norovirus",
  "Biological hazards are microbes and parasites; chemical hazards include residues, toxins and additives in excess; physical hazards are foreign bodies.", S_HACCP)
m("A piece of metal found in a packaged biscuit is a", "physical hazard", "biological hazard", "chemical hazard", "nutritional hazard",
  "Foreign objects such as metal, glass and stones are physical hazards.", S_HACCP)
m("GMP and GHP prerequisite programmes are needed", "before HACCP is applied", "after a food poisoning outbreak only", "instead of HACCP", "only for exporters",
  "Good manufacturing and hygiene practices create the basic conditions on which HACCP works.", S_HACCP)
m("The Codex Alimentarius Commission was established in 1963 by", "FAO and WHO", "UNICEF and WFP", "WTO and IMF", "UNESCO and UNDP",
  "Codex sets international food standards to protect consumers' health and ensure fair practice in food trade.", "Source: FAO/WHO, About Codex Alimentarius https://www.fao.org/fao-who-codexalimentarius/about-codex/en/")
m("Under the Food Act of Bhutan 2005, the Codex Contact Point is designated within", "the Bhutan Agriculture and Food Regulatory Authority (BAFRA)", "the Ministry of Education", "the Royal Monetary Authority", "the Election Commission",
  "Section 9 of the Act has the Minister designate a Codex Contact Point within BAFRA, which serves the National Codex Committee.", S_ACT)
m("The Food Rules and Regulations of Bhutan were framed under", "the Food Act of Bhutan 2005", "the Penal Code only", "the Companies Act 2000", "the Tourism Levy Act",
  "The 2007 (revised 2017) Rules operationalise the Food Act, including BAFRA's mandate.", S_ACT)
m("Which body in Bhutan is responsible for food inspection and food control?", "Bhutan Agriculture and Food Regulatory Authority (BAFRA)", "Bhutan Chamber of Commerce", "Royal University of Bhutan", "Druk Green Power",
  "BAFRA, under the Ministry of Agriculture and Forests, implements the Food Act, including food safety and inspection.", S_ACT)
m("According to Codex general labelling rules, the list of ingredients on a prepackaged food is given in", "descending order of weight (initial weight at manufacture)", "alphabetical order", "ascending order of weight", "order of price",
  "Ingredients must be listed in decreasing order of their share by weight.", S_COD)
m("Which of these is a mandatory item of labelling a prepackaged food under the Codex general standard?", "Net contents and the name and address of the manufacturer or packer", "Price of the raw materials", "Photograph of the factory", "The name of the retailer's mother",
  "Mandatory: name of food, ingredients, net contents, name and address, country of origin, lot identification, date marking, storage instructions.", S_COD)
m("A 'best before' date on a label tells the consumer", "the date until which the food keeps its expected quality when properly stored", "the day the food turns toxic", "when to start eating it", "its price",
  "Best before concerns quality, whereas 'use by' relates to safety for highly perishable foods.", S_COD)
m("Which of these is among the eight major allergens that Codex asks to be declared on labels?", "Peanuts", "Banana", "Rice", "Tomato",
  "Codex lists cereals containing gluten, crustaceans, eggs, fish, peanuts, soybeans, milk and tree nuts (plus sulphite at 10 mg/kg or more).", S_COD)
m("A food may carry the claim 'high in protein' only when", "it meets the defined minimum protein content in the regulations", "the manufacturer thinks it is tasty", "it contains meat", "it is expensive",
  "Nutrition claims must follow set criteria, e.g. Codex Guidelines for Use of Nutrition and Health Claims.", "Source: Codex Guidelines for Use of Nutrition and Health Claims (CAC/GL 23-1997) https://www.fao.org/fao-who-codexalimentarius")
m("In Kjeldahl analysis, the nitrogen content of a food is determined after digestion with", "concentrated sulphuric acid with a catalyst", "hydrochloric acid only", "ethanol", "ether",
  "Organic nitrogen is converted to ammonium sulphate, released as ammonia by alkali and titrated; protein = N x factor.", S_AN)
m("A cereal flour has 2.4% nitrogen by Kjeldahl analysis. Using the factor 5.7 for wheat, its protein is about", "13.7%", "15.0%", "10.0%", "17.0%",
  "2.4 x 5.7 = 13.68%. (The general factor 6.25 would give 15%.)", "Source: FAO, Food energy - methods of analysis and conversion factors (2003) https://www.fao.org/4/y5022e/y5022e00.htm ; arithmetic checked with python3")
m("Total fat in a food can be extracted using", "the Soxhlet method with petroleum ether", "Kjeldahl method", "Karl Fischer titration", "muffle furnace at 550 C",
  "Soxhlet continuous extraction with a solvent removes fat, which is weighed after the solvent evaporates.", S_AN)
m("The ash content of a food is determined by", "burning the sample in a muffle furnace at about 550 degrees C", "drying at 105 degrees C", "titrating with iodine", "extracting with ether",
  "Ash is the inorganic residue and represents the total mineral content.", S_AN)
m("In a proximate analysis a food contains moisture 12 g, protein 10 g, fat 2 g and ash 1.5 g per 100 g. The carbohydrate by difference is", "74.5 g", "75.5 g", "26 g", "85 g",
  "100 - (12 + 10 + 2 + 1.5) = 74.5 g.", "Source: FAO, Food energy - methods of analysis and conversion factors (2003) https://www.fao.org/4/y5022e/y5022e00.htm ; arithmetic checked with python3")
m("The moisture content of a food is commonly measured by", "oven drying at about 105 degrees C to constant weight", "Soxhlet", "Kjeldahl", "spectroscopy for vitamins",
  "The loss in weight on drying is moisture (not suitable for foods with volatile components).", S_AN)
m("The Gerber method is used to estimate the", "fat in milk", "protein in meat", "iodine in salt", "fibre in grains",
  "Sulphuric acid dissolves the proteins and amyl alcohol helps separate the fat, which is read in the butyrometer after centrifuging.", S_AN)
m("A refractometer is used to measure", "total soluble solids (degrees Brix) in fruit juice or jam", "protein in milk", "fat in butter", "calcium in water",
  "It measures refractive index related to sugar concentration as degrees Brix.", S_AN)
m("The instrument used to find mineral elements such as iron and zinc in food ashes by their absorption of light is the", "atomic absorption spectrophotometer", "polarimeter", "viscometer", "colorimeter for pH",
  "AAS atomises the sample and measures light absorbed at the element's characteristic wavelength.", S_AN)
m("The Beer-Lambert law states that absorbance is directly proportional to", "the concentration of the absorbing substance", "the temperature", "the pH", "the colour of the cuvette only",
  "A = epsilon x c x l, the basis of colorimetric and spectrophotometric analysis.", S_AN)
m("The sensory test in which the panel is asked which of three samples is different (two are alike) is called", "the triangle test", "the hedonic scale", "the ranking test", "the duo-trio test only",
  "A triangle test checks for a perceptible difference between two products.", "Source: ISO 4120:2021 Sensory analysis - Triangle test https://www.iso.org/standard/76669.html")
m("The 9-point hedonic scale in sensory evaluation measures", "the degree of liking", "the amount of vitamin", "the pH", "food colour in nm",
  "It runs from 'dislike extremely' to 'like extremely' and measures consumer acceptance.", S_AN)

# ---- chunk 5: meal planning, cooking, community nutrition, food security, Bhutan context
S_WHO916 = "Source: WHO/FAO, Diet, nutrition and the prevention of chronic diseases, TRS 916 (2003) https://iris.who.int/handle/10665/42665"
S_COOK = "Source: standard food science texts (Potter & Hotchkiss, Food Science; Bender, Nutrition and Food Science); no web page opened."
S_FS = "Source: FAO, Rome Declaration and World Food Summit Plan of Action (1996); FAO Policy brief on food security (2006) https://www.fao.org/fileadmin/templates/faoitaly/documents/pdf/pdf_Food_Security_Cocept_Note.pdf"
m("According to WHO/FAO (2003), the population goal for total fat intake is", "15-30% of total energy", "5-10% of energy", "45-60% of energy", "70% of energy",
  "Total fat 15-30%, protein 10-15%, total carbohydrate 55-75% of energy; free sugars below 10%.", S_WHO916)
m("A balanced diet is one that", "gives all nutrients in the right proportions to meet the body's needs", "has only high-protein foods", "contains only fruits", "is the most expensive",
  "It supplies adequate energy and all essential nutrients from a variety of food groups.", S_NIN)
m("In planning meals for a family, the first step is usually to", "work out the nutritional needs of each member by age, sex and activity", "buy the costliest foods", "decide the colour of plates", "choose only fried dishes",
  "Needs are used to decide food amounts from food groups, then meals are distributed over the day and costed.", S_NIN)
m("Food exchange lists group foods that give nearly the same amount of", "energy, carbohydrate, protein and fat per portion", "colour and shape", "price", "preparation time",
  "Any food in a list can be swapped for another in the same list for variety without changing the plan's nutrient content.", S_ADA)
m("In the carbohydrate-counting approach for people with diabetes, one carbohydrate choice usually equals", "15 g of carbohydrate", "100 g of carbohydrate", "1 g of carbohydrate", "50 g of carbohydrate",
  "One carbohydrate exchange (choice) is about 15 g carbohydrate, e.g. a small slice of bread.", S_ADA)
m("The EAR of a nutrient is 40 g and its coefficient of variation is 10%. The RDA, taken as EAR + 2 SD, is", "48 g", "44 g", "40 g", "60 g",
  "SD = 10% of 40 = 4; RDA = 40 + 2 x 4 = 48 g (1.2 x EAR).", "Source: ICMR-NIN Nutrient Requirements for Indians (2020) https://www.nin.res.in/RDA_Full_Report_2020.html ; Institute of Medicine DRI concept")
m("The best combination to improve the protein quality of a vegetarian meal is", "rice with dal", "rice with rice", "bread with sugar", "tea with biscuits",
  "Cereals are low in lysine and rich in methionine; pulses are the reverse, so together they complement.", S_FAOP)
m("Which of the following is most helpful when planning a school lunch for children aged 6-12 years?", "A meal with cereal, pulses or egg, vegetables and fruit", "Only instant noodles", "Only sweet drinks", "Biscuits and chips",
  "A mix of food groups gives energy, protein, iron, vitamin A and fibre.", S_WHOPA)
m("Boiling vegetables in a large volume of water and discarding the water mostly causes loss of", "water-soluble vitamins and minerals", "fat-soluble vitamins", "dietary fibre only", "protein only",
  "Vitamin C and the B vitamins leach into the water and are partly destroyed by heat.", S_COOK)
m("Which cooking method generally retains most vitamin C of vegetables?", "Steaming or microwaving with little water", "Prolonged boiling in much water", "Deep frying", "Cooking with baking soda",
  "Short time, little water and low contact with oxygen keep the vitamin.", S_COOK)
m("Adding baking soda to dal or vegetables while cooking destroys", "thiamine and vitamin C", "calcium", "vitamin A", "dietary fibre",
  "Thiamine and ascorbic acid are unstable in alkaline medium.", S_COOK)
m("Parboiling of paddy results in rice that has", "higher retention of B vitamins because they move into the endosperm", "no starch", "lower protein", "no fibre",
  "Steaming before milling pushes thiamine and niacin inward so less is lost when the bran is removed.", S_COOK)
m("Repeated washing of rice before cooking and discarding the cooking water causes loss of", "B vitamins and minerals", "carbohydrate only", "fat", "all protein",
  "Water-soluble thiamine, niacin and some minerals are lost; the practice is advised against.", S_COOK)
m("Sprouting of pulses increases the content of", "vitamin C", "saturated fat", "cholesterol", "vitamin D",
  "Germination synthesises ascorbic acid and improves mineral availability through phytase action.", S_COOK)
m("Soaking and fermenting cereals and pulses improves mineral absorption because it", "reduces phytic acid", "adds oxalate", "removes all protein", "increases tannins",
  "Phytase activity breaks down phytate that binds iron and zinc.", S_COOK)
m("Riboflavin is sensitive to", "light", "freezing", "acid", "salt",
  "Milk in clear bottles loses riboflavin when exposed to sunlight.", S_COOK)
m("The true retention of a nutrient after cooking is calculated as nutrient in cooked food (total) divided by nutrient in raw food (total) x 100. If 100 g raw spinach has 40 mg vitamin C and the cooked portion made from it has 18 mg in all, the true retention is", "45%", "18%", "22%", "55%",
  "18 / 40 x 100 = 45%.", "Source: USDA table of nutrient retention factors https://www.ars.usda.gov/ARSUserFiles/80400525/Data/retn/retn06.pdf ; arithmetic checked with python3")
m("Deep-frying oil that is reheated many times develops", "harmful polar compounds and trans fats", "more vitamin E", "more omega-3", "less colour",
  "Repeated heating oxidises and polymerises oil; reuse should be limited and the oil discarded when dark or foaming.", "Source: WHO/FAO, Fats and oils in human nutrition (1994); WHO Healthy diet https://www.who.int/news-room/fact-sheets/detail/healthy-diet")
m("Pressure cooking of pulses and meat saves", "time and fuel, with good nutrient retention", "fibre only", "water only", "none of the above",
  "Higher temperature shortens cooking and reduces total exposure of heat-sensitive vitamins.", S_COOK)
m("Nutrition counselling is most effective when the counsellor", "listens, assesses the client's practices and agrees on small achievable actions", "lectures for an hour", "only distributes leaflets", "criticises the client",
  "Counselling is a two-way, client-centred process with goal setting and follow-up.", "Source: WHO/UNICEF, Infant and young child feeding counselling: an integrated course (2006) https://www.who.int/publications/i/item/9789241594745")
m("Behaviour change communication (BCC) in nutrition programmes aims to", "change knowledge, attitudes and practices using targeted messages", "increase food prices", "change laws", "supply seeds",
  "BCC uses interpersonal communication, media and community mobilisation to adopt healthy practices.", "Source: UNICEF, Communication for development in nutrition programming https://www.unicef.org/nutrition")
m("A KAP survey assesses", "knowledge, attitudes and practices of a community", "kilocalories, amino acids and proteins", "key action plans", "kitchen area per person",
  "KAP surveys guide the design of nutrition education.", "Source: FAO, Guidelines for assessing nutrition-related knowledge, attitudes and practices (2014) https://www.fao.org/3/i3545e/i3545e.pdf")
m("In growth monitoring and promotion, the most important part is", "counselling the mother after plotting the child's weight on the chart", "just weighing the child", "keeping the chart secret", "referring every child to hospital",
  "The chart is a tool for discussion and action on feeding and care.", S_WHOGS)
m("The WHO 30-cluster survey design of the Expanded Programme on Immunization is also used for", "rapid assessment of coverage and nutritional status in a community", "testing water purity", "industrial inspection", "calculating RDAs",
  "Thirty clusters of seven children each (30 x 7) give a quick estimate of coverage with acceptable precision.", "Source: WHO, Immunization coverage cluster survey - reference manual (2018) https://www.who.int/publications/i/item/WHO-IVB-18.09")
m("Positive deviance in community nutrition means", "finding and spreading good practices from poor families whose children are well nourished", "punishing families", "using only imported foods", "ignoring local practices",
  "The approach identifies uncommon practices of 'positive deviants' that others can adopt.", "Source: Save the Children / CORE, Positive Deviance Hearth approach https://www.positivedeviance.org")
m("The FAO definition of food security includes four dimensions. They are", "availability, access, utilisation and stability", "production, price, packaging and promotion", "sowing, harvesting, storing and selling", "protein, fat, carbohydrate and vitamins",
  "Food security exists when all people always have physical, social and economic access to sufficient, safe and nutritious food (World Food Summit 1996).", S_FS)
m("Which indicator is NOT a component of the Global Hunger Index?", "Adult obesity", "Undernourishment", "Child stunting", "Child mortality",
  "GHI uses undernourishment, child wasting, child stunting and child mortality.", "Source: Global Hunger Index methodology https://www.globalhungerindex.org/about.html")
m("The Food Insecurity Experience Scale (FIES) measures food insecurity by", "asking people about their own experiences of difficulty in obtaining food", "weighing grain stores", "counting livestock", "measuring rainfall",
  "FAO's FIES uses eight questions on experiences such as skipping meals or running out of food; it feeds SDG indicator 2.1.2.", "Source: FAO, Voices of the Hungry - FIES https://www.fao.org/in-action/voices-of-the-hungry/fies/en/")
m("Food loss and waste reduction contributes to food security mainly by", "increasing the amount of food available for people", "increasing import duties", "reducing nutrition education", "banning storage",
  "Reducing post-harvest losses and waste increases effective availability.", "Source: FAO, The State of Food and Agriculture 2019 https://www.fao.org/state-of-food-agriculture/2019/en/")
m("Which of the following is a sign of household food insecurity coping behaviour?", "Reducing the number or size of meals", "Buying more fruits", "Eating out", "Storing extra grain",
  "Coping strategies index includes eating less preferred foods, limiting portions, borrowing food and skipping meals.", "Source: WFP, Coping Strategies Index https://www.wfp.org/publications/coping-strategies-index-field-methods-manual")
m("In the 2015 Bhutan National Nutrition Survey, approximately what share of children under five were stunted?", "about 21%", "about 5%", "about 50%", "about 75%",
  "Reported values are 21-22%, about one in five children, much lower than in 2008 (about 35%).", S_NNS)
m("Compared with the 2008 survey, stunting among Bhutanese children under five in the 2015 National Nutrition Survey", "had fallen substantially", "had doubled", "was unchanged", "was not measured",
  "Stunting fell from about 35% in 2008 to about 21% in 2015.", S_NNS)
m("Anaemia in Bhutanese children aged 6-59 months in the 2015 National Nutrition Survey affected roughly", "two in five children (about 44%)", "one in a hundred", "nine in ten", "none",
  "Anaemia prevalence was over 44%, about half the level in 2003, but remained a public health problem.", S_NNS)
m("Which agency supported school feeding in Bhutan for more than four decades before handing over operations to the Government?", "World Food Programme", "World Bank", "International Monetary Fund", "UNESCO",
  "WFP, which arrived in Bhutan in 1974, handed the programme over to the Ministry of Education (2018-2019), and the National School Feeding and Nutrition Programme continues.", "Source: WFP, Bhutan: how school meals are nourishing futures https://www.wfp.org/stories/bhutan-how-school-meals-are-nourishing-futures ; WFP, Overview of nutrition activities in Bhutan https://docs.wfp.org/api/documents/WFP-0000109859/download (search summaries only; handover date 2018 or 2019 differs between sources, so it is left out of the options)")
m("Buckwheat, a staple grain in the higher valleys of Bhutan, is suitable for people with coeliac disease because it", "contains no gluten", "contains gliadin", "is a type of wheat", "is rich in barley protein",
  "Buckwheat is a pseudocereal related to rhubarb, not wheat, and is naturally gluten-free (cross-contamination in milling should be avoided).", "Source: Celiac Disease Foundation, Gluten-free grains https://celiac.org/gluten-free-living/gluten-free-foods/ ; botanical fact")
m("Fresh chilli, a daily ingredient of Bhutanese dishes such as ema datshi, is a good source of", "vitamin C", "vitamin D", "vitamin B12", "iodine",
  "Fresh chillies contain more vitamin C than citrus per 100 g; drying and long cooking reduce it.", "Source: ICMR-NIN, Nutritive Value of Indian Foods (Gopalan et al.) https://www.nin.res.in ; USDA FoodData Central https://fdc.nal.usda.gov")
m("Dried dark green leafy vegetables, widely eaten in Bhutan in winter, will, compared with fresh, usually have", "lower vitamin C and carotene because of drying losses", "much more vitamin C", "more water", "no minerals",
  "Drying concentrates minerals per gram but sun-drying loses vitamin C and carotenoids.", S_COOK)
m("Under the Food Act of Bhutan 2005, which other body is set up to deal with Codex matters alongside the Codex Contact Point?", "The National Codex Committee", "The Judicial Service Council", "The Anti-Corruption Commission", "The Bhutan Olympic Committee",
  "The Act has the Codex Contact Point in BAFRA act as secretariat for the Commission and the National Codex Committee.", S_ACT)
m("Which statement about the WHO child growth standards of 2006 is correct?", "They were based on healthy breastfed children raised in good conditions in six countries", "They were based only on formula-fed US children", "They apply to adults", "They have no cut-offs",
  "The Multicentre Growth Reference Study used children from Brazil, Ghana, India, Norway, Oman and the USA.", S_WHOGS)
m("A child is classed as overweight under the WHO 2006 standard (under five years) when the weight-for-height Z-score is above", "+2", "+1", "0", "+5",
  "Above +2 SD is overweight and above +3 SD is obesity in children under five.", S_WHOGS)
m("In school-age children and adolescents (5-19 years), WHO classes obesity as BMI-for-age above", "+2 SD", "+1 SD", "+3 SD only", "-2 SD",
  "WHO 2007 reference: overweight above +1 SD; obesity above +2 SD; thinness below -2 SD.", "Source: de Onis M et al., Development of a WHO growth reference for school-aged children and adolescents, Bull WHO 2007;85:660-667 https://doi.org/10.2471/BLT.07.043497")
m("The recommended adult iodine intake (WHO/UNICEF/ICCIDD) is", "150 micrograms a day", "15 micrograms a day", "1500 micrograms a day", "5 mg a day",
  "RNI is 150 ug for adults, 250 ug for pregnant and lactating women, 90 ug for children 1-5 years.", S_WHOI)
m("Human milk is low in", "iron and vitamin D", "lactose", "whey protein", "antibodies",
  "Breast milk iron is well absorbed but small in amount; infants need iron-rich complementary foods from 6 months, and vitamin D from sun or supplements.", S_WHOBF)
m("Which of the following nutrients are ADDED in many countries to refined wheat flour as mandatory fortification?", "Iron and folic acid", "Vitamin C and sodium", "Fibre and fat", "Vitamin K and chloride",
  "Flour fortification with iron and folic acid is a common public health measure against anaemia and neural tube defects.", "Source: Food Fortification Initiative, Global progress https://www.ffinetwork.org/global-progress")


assert len(_M) == 240, len(_M)


def _rot(i, o, l):
    """Move the correct option (listed first above) to a varied position (A-D used about equally)."""
    k = (i * 3 + i // 4) % 4
    ok = o[0]; rest = o[1:]
    return rest[:k] + [ok] + rest[k:], "abcd"[k]


Q = []
for i, (s, o, l, e, iss) in enumerate(_M):
    o2, l2 = _rot(i, list(o), l)
    Q.append(new_mcq(i + 1, T, s, o2, l2, e, issues=iss))

PATTERN = STANDARD
