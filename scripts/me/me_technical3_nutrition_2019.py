"""ME Technical Paper III (Subject Specialisation Paper), Nutrition and Dietetics, BCSE 2019 (13 October 2019) - real paper
(PDF sent by the founder). Re-laid to the 2025 layout (the latest): 30 MCQs; Part II short answers as one 20-mark set;
Section B two compulsory case questions x 25. It is ADDED to the pattern.
Re-layout: the 2019 paper had 3 short answers (5 + 5 + 10 = 20 marks), kept as the one 20-mark Part II set with their
own marks. Section B had Case I OR Case II x 50; both cases are kept as the two compulsory questions, each re-marked
from 50 to 25: Case I questions 2.5/10/10/2.5/5/20 -> 1/5/5/1/3/10; Case II 20/15/15 -> 10/7/8. Case II Q3 parts
a)-c) are written (i)-(iii) inside the case.
Repeats: none found. Similar topics kept as different questions: Case I Q5 (counselling instructions) and Q3 (day's
menu) ask the same kind of task as 2021 Case I Q5/Q6, but for a different patient (alcoholic cirrhosis with ascites,
not obesity); Case I Q2 (nutritional management of this cirrhosis patient) beside 2025 Part II Q5 (liver disease in
general); Part II Q3 (ways to assess nutritional status with cut-offs) beside 2025 Part II Q6 (steps in assessing a
client's needs and restrictions); Part II Q2 (enteral vs parenteral) beside the MCQs on enteral/parenteral nutrition;
MCQ 26 (feature NOT seen in marasmus = oedema) beside the 2021 new MCQ on kwashiorkor vs marasmus; MCQ 5 (why we need
vitamins and minerals) beside 2021 MCQ 1 ('metabolic regulators').
Replaced by new MCQs (marked new): 7 ('degenerative diseases are closely associated to' - affluent lifestyle is
intended but heredity is also a real association, two defensible options), 14 (limiting amino acid in green vegetables
- not firmly established; sulphur amino acids/methionine are usually low in leaves but sources differ: web check,
'Protein combining', https://en.wikipedia.org/wiki/Protein_combining and FAO leafy-vegetable amino acid data, not
conclusive), 22 (protein restriction in hepatic encephalopathy is out of date - ESPEN guideline on clinical nutrition in
liver disease 2019 advises against restricting protein:
https://www.espen.org/files/ESPEN-Guidelines/ESPEN_guideline_on_clinical_nutrition_in_liver_disease.pdf), 23 (cause of
fatty liver in kwashiorkor - apo B deficiency is the textbook answer but more mobilisation and more hepatic synthesis
are also proposed, so 'all of the above' is arguable), 27 (succinate -> fumarate: FADH2 gives 1.5 ATP by current P/O
ratios; the intended '2 ATP' uses the old value).
MCQ tidy-ups: 2 'serving' -> 'servings'; 9 'Mold' -> 'mould'; 12 'degree' -> '°C'; 17 'Lois' -> 'Louis';
18 grammar; 19 options written as cell - hormone pairs (meaning unchanged) and spelling 'somostatin' -> somatostatin;
20 'Somastatin' -> 'Somatostatin'; 28 'vitamin I' -> 'vitamin'; 29 grammar.
MCQ keys checked: 2 (3-5 vegetable servings: USDA Food Guide Pyramid 1992), 4 (calcium is listed on food labels as a
nutrient people often lack), 8 (jams about 65% sugar/ soluble solids), 12 (HTST 72 °C/15 s), 17 (Pasteur 1857 - souring
of milk, as in Jay's Modern Food Microbiology).
Case I text kept as printed, including 'hypernatremia' (cirrhosis with ascites more often shows hyponatraemia; the model
answer works with the sodium restriction either way).
Flag for the expert: Case I energy/protein figures use ESPEN 2019 liver guidance (35 kcal/kg, 1.2-1.5 g protein/kg,
dry weight estimated from ascites); Case II burn feed uses the Curreri formula (capped at 50% TBSA) and a home-made
blenderised feed for a low-income patient - food values are approximate.
No figures.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2019, batch 1"
GROUP_TAG = "nutri2019"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "nutrition-dietetics"
ADDS_TO_PAPER = True  # 2025 is the latest Nutrition paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Nutrition and Dietetics"

MCQ = r"""[
{
"n": 1,
"stem": "Which of the following nutrients is needed for making hormones, healthier skin and to make cell membrane?",
"opts": [
"Fat",
"Carbohydrate",
"Fiber",
"Vitamin B12"
]
},
{
"n": 2,
"stem": "How many servings of vegetables do we need each day?",
"opts": [
"6-11",
"2-3",
"3-5",
"1-2"
]
},
{
"n": 3,
"stem": "Foods from meat, poultry, fish, dry beans, eggs and nuts group are an important source of",
"opts": [
"Iron",
"Fiber",
"Beta carotene",
"Calcium"
]
},
{
"n": 4,
"stem": "Which of the following is added to food label because people sometimes do not eat enough of this?",
"opts": [
"Fat",
"Calcium",
"Sodium",
"Cholesterol"
]
},
{
"n": 5,
"stem": "Your body needs vitamins and minerals because",
"opts": [
"they give the body energy.",
"they help carry out metabolic reactions.",
"they insulate the body’s organs.",
"they withdraw the heat from the body."
]
},
{
"n": 6,
"stem": "Amylases in saliva begins the breakdown of carbohydrate into",
"opts": [
"Fatty acid",
"Polypeptide",
"Amino acid",
"Simple sugar"
]
},
{
"n": 7,
"stem": "Degenerative diseases are closely associated to",
"opts": [
"diet deficient in protein.",
"affluent lifestyle.",
"hereditary.",
"All of the above."
]
},
{
"n": 8,
"stem": "Jam, jellies and preserves can be preserved by adding sugar at a concentration of",
"opts": [
"65%",
"75%",
"40%",
"30%"
]
},
{
"n": 9,
"stem": "The mould inhibitor used in bread is",
"opts": [
"Calcium carbonate",
"Sodium chloride",
"Sodium/calcium propionate",
"None of the above."
]
},
{
"n": 10,
"stem": "Who developed the process of canning?",
"opts": [
"Nicolas Appert",
"Louis Pasteur",
"Norman Borlaug",
"Walter Hasse"
]
},
{
"n": 11,
"stem": "The first synthetic sweetening agent used was",
"opts": [
"Saccharine",
"Cyclamate",
"Aspartame",
"Sucralose"
]
},
{
"n": 12,
"stem": "In high temperature, short time method of pasteurization, milk is heated at a temperature of",
"opts": [
"72 °C for 15 seconds",
"62 °C for 15 seconds",
"72 °C for 30 seconds",
"62 °C for 30 seconds"
]
},
{
"n": 13,
"stem": "Butylated hydroxy anisole (BHA) is",
"opts": [
"Chelating agent",
"Antioxidant",
"Stabilizer",
"Emulsion"
]
},
{
"n": 14,
"stem": "The limiting amino acid in green vegetable is",
"opts": [
"Arginine",
"Lysine",
"Methionine",
"Tryptophan"
]
},
{
"n": 15,
"stem": "Yellow coloured vegetables are rich sources of",
"opts": [
"Vitamin A",
"Vitamin B",
"Vitamin C",
"Vitamin D"
]
},
{
"n": 16,
"stem": "Vitamin D is chemically known as",
"opts": [
"Retinol",
"Cobalamin",
"Calciferol",
"Tocopherol"
]
},
{
"n": 17,
"stem": "Louis Pasteur established the modern era of food microbiology in 1857 when he showed that microorganisms cause ____________ spoilage.",
"opts": [
"Beer",
"Wine",
"Juice",
"Milk"
]
},
{
"n": 18,
"stem": "Which gastrointestinal hormone stimulates insulin secretion?",
"opts": [
"GIP",
"CCK",
"Gastrin",
"Secretin"
]
},
{
"n": 19,
"stem": "What do the endocrine cells of the pancreas secrete? Choose the correct cell - hormone pair.",
"opts": [
"Omega cells - growth hormone",
"Beta cells - somatostatin",
"Delta cells - insulin",
"Alpha cells - glucagon"
]
},
{
"n": 20,
"stem": "What do the delta cells of the pancreas secrete?",
"opts": [
"Cortisol",
"Glucose",
"Pancreatic enzymes",
"Somatostatin"
]
},
{
"n": 21,
"stem": "Choose the incorrect statement about BMR from the following:",
"opts": [
"BMR is directly related to surface area.",
"BMR is inversely proportional to the age.",
"BMR is increased in warm climate.",
"Males have higher BMR than age matched females."
]
},
{
"n": 22,
"stem": "A 72-year-old male has been bought to the emergency in a state of coma. The patient is a known alcoholic for the past 10 years. A diagnosis of hepatic encephalopathy has been made. Which of the following nutrient should be avoided so as to reduce the ammonia formation in the body?",
"opts": [
"Protein",
"Carbohydrate",
"Fats",
"Minerals"
]
},
{
"n": 23,
"stem": "Which of the following is a correct statement to justify the cause of fatty liver in kwashiorkor?",
"opts": [
"There is more mobilization of lipids from adipose mass.",
"There is more synthesis of lipids in the liver.",
"There is deficiency of apo B100 protein.",
"All of the above."
]
},
{
"n": 24,
"stem": "Which of the following has the highest glycemic index?",
"opts": [
"Ice cream",
"Cucumber",
"Bread",
"Dextrose"
]
},
{
"n": 25,
"stem": "A 34-year-old female has reported with a history of forgetfulness, loss of hair and cold intolerance. She has been diagnosed with hypothyroidism. What would be the effect of this disease on BMR?",
"opts": [
"BMR remains unaltered.",
"BMR increases.",
"BMR goes down.",
"There is initial rise with a subsequent fall."
]
},
{
"n": 26,
"stem": "In a child suffering from marasmus, which of the following clinical manifestation is NOT observed?",
"opts": [
"Watery diarrhea with acid stools.",
"Subnormal temperature.",
"Visible peristalsis from thin abdominal wall.",
"Generalized edema."
]
},
{
"n": 27,
"stem": "The energy yield during the conversion of succinate to fumarate is",
"opts": [
"2ATP",
"1ATP",
"3ATP",
"No ATP"
]
},
{
"n": 28,
"stem": "Which vitamin is required for almost all aspects of protein and amino acid metabolism?",
"opts": [
"Vitamin B6",
"Vitamin B12",
"Vitamin C",
"Vitamin B3"
]
},
{
"n": 29,
"stem": "Cholesterol is a precursor of all of the following EXCEPT",
"opts": [
"Bile salt",
"Bilirubin",
"Steroids",
"Vitamin D"
]
},
{
"n": 30,
"stem": "The disease caused due to deficiency of iodine is",
"opts": [
"Anemia",
"Goiter",
"Chicken pox",
"Swine flu"
]
}
]"""

KEY = {
    1: ("a", "Fats (lipids) form cell membranes (phospholipids, cholesterol), are precursors of steroid hormones and keep skin healthy (essential fatty acids)."),
    2: ("c", "The Food Guide Pyramid recommends 3-5 servings of vegetables a day (6-11 is for the bread/cereal group)."),
    3: ("a", "The meat, poultry, fish, beans, eggs and nuts group is an important source of iron (with protein and zinc)."),
    4: ("b", "Calcium is listed on food labels because many people do not get enough of it."),
    5: ("b", "Vitamins and minerals give no energy; they act as coenzymes and cofactors that help carry out metabolic reactions."),
    6: ("d", "Salivary amylase breaks starch into smaller sugars (maltose, dextrins) - the 'simple sugar' option."),
    8: ("a", "Jams, jellies and preserves keep because of a high sugar (soluble solids) content of about 65% or more."),
    9: ("c", "Sodium or calcium propionate is the usual mould inhibitor in bread."),
    10: ("a", "Nicolas Appert developed canning (preserving food in sealed, heated containers) in about 1809."),
    11: ("a", "Saccharin (discovered 1879) was the first synthetic sweetener."),
    12: ("a", "HTST pasteurisation heats milk to about 72 °C (161 °F) for 15 seconds."),
    13: ("b", "BHA is a synthetic antioxidant that prevents rancidity of fats."),
    15: ("a", "Yellow and orange vegetables are rich in beta-carotene, the precursor of vitamin A."),
    16: ("c", "Vitamin D is chemically calciferol (ergocalciferol D2, cholecalciferol D3)."),
    17: ("d", "In 1857 Pasteur showed that the souring (spoilage) of milk is caused by microorganisms."),
    18: ("a", "GIP (glucose-dependent insulinotropic peptide) is an incretin that stimulates insulin secretion."),
    19: ("d", "Alpha cells secrete glucagon; beta cells insulin; delta cells somatostatin."),
    20: ("d", "Delta cells of the islets of Langerhans secrete somatostatin."),
    21: ("c", "BMR rises in cold, not warm, climates; the other statements are correct."),
    24: ("d", "Dextrose (glucose) is the reference food with a GI of 100."),
    25: ("c", "Thyroid hormone deficiency lowers the BMR."),
    26: ("d", "Generalised oedema is a feature of kwashiorkor, not marasmus."),
    28: ("a", "Vitamin B6 (pyridoxal phosphate) is the coenzyme of transamination, decarboxylation and most amino acid reactions."),
    29: ("b", "Bilirubin comes from haem breakdown, not cholesterol; bile salts, steroid hormones and vitamin D come from cholesterol."),
    30: ("b", "Iodine deficiency causes goitre (and other iodine deficiency disorders)."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "Which of the following is a MODIFIABLE risk factor for type 2 diabetes?",
            ["Physical inactivity", "Increasing age", "Family history of diabetes", "Ethnic background"], "a",
            "Physical inactivity (like unhealthy diet and obesity) can be changed; age, family history and ethnicity cannot."),
    new_mcq(2, T, "The limiting amino acid in most cereal grains such as rice and wheat is",
            ["Lysine", "Methionine", "Tryptophan only in rice", "Leucine"], "a",
            "Cereals are low in lysine; pulses are low in methionine, so cereal-pulse mixtures (rice and dal) complement each other."),
    new_mcq(3, T, "Current ESPEN guidance for adults with liver cirrhosis recommends a daily protein intake of about",
            ["0.5 g/kg body weight", "0.8 g/kg body weight", "1.2-1.5 g/kg body weight", "3.0 g/kg body weight"], "c",
            "ESPEN (2019): 1.2-1.5 g protein/kg/day; protein should not be restricted, even in hepatic encephalopathy."),
    new_mcq(4, T, "Which biochemical finding is characteristic of kwashiorkor?",
            ["Low serum albumin", "Raised serum albumin", "Raised blood glucose", "Raised serum cholesterol"], "a",
            "Kwashiorkor shows marked hypoalbuminaemia, which contributes to the oedema."),
    new_mcq(5, T, "Which enzyme converts succinate to fumarate in the citric acid (TCA) cycle?",
            ["Succinate dehydrogenase", "Fumarase", "Malate dehydrogenase", "Aconitase"], "a",
            "Succinate dehydrogenase (FAD-linked, also complex II of the respiratory chain) oxidises succinate to fumarate."),
]
SA = [
    ("S1", "Part II, question 1. What are the methods and principles of food preservation? (5 marks)", 5,
     [("Principles: prevent/ delay microbial spoilage (remove, kill or inhibit microbes - asepsis, removal, anaerobic conditions), prevent/ delay self-decomposition (destroy/ inactivate enzymes, prevent chemical reactions such as oxidation), prevent damage by insects, rodents and physical causes", 2),
      ("Methods by heat: pasteurisation, sterilisation, canning, blanching; by low temperature: refrigeration, freezing", 1),
      ("Removal of water: drying/ dehydration (sun drying, e.g. dried chilli, beef/ yak meat), freeze-drying, concentration; high osmotic pressure: sugar (jam 65%), salt (pickling)", 1),
      ("Chemical preservatives (benzoate, propionate, sulphites, antioxidants), acid/ fermentation (pickles, curd), smoking, irradiation, modified atmosphere/ vacuum packaging, filtration", 1)],
     """Principles: (1) prevent or delay microbial decomposition - by keeping microbes out (asepsis, hygienic handling, packaging), removing them (filtration, washing), killing them (heat, irradiation) or hindering their growth (cold, drying, salt or sugar, acids, chemicals, removal of air); (2) prevent or delay self-decomposition of the food - by destroying or inactivating its enzymes (blanching) and preventing chemical reactions such as oxidation and rancidity (antioxidants, airtight packing); (3) prevent damage by insects, rodents and mechanical causes.
Methods: 1. High temperature - pasteurisation (e.g. milk at 72 °C for 15 s), sterilisation, canning, blanching, boiling. 2. Low temperature - refrigeration (0-5 °C), freezing (-18 °C or below). 3. Drying/ dehydration - sun drying (dried chilli, dried yak or beef meat, dried vegetables), mechanical drying, freeze-drying, evaporation/ concentration. 4. High osmotic pressure - sugar (jams and jellies, about 65% sugar), salt (salted meat, fish, pickles). 5. Fermentation and acids - curd, cheese, vinegar pickles. 6. Chemical preservatives - sodium benzoate, potassium metabisulphite, sodium/calcium propionate, antioxidants (BHA, BHT). 7. Smoking. 8. Irradiation. 9. Packaging - vacuum, modified atmosphere and airtight canning."""),
    ("S2", "Part II, question 2. Differentiate between enteral and parenteral feeding. (5 marks)", 5,
     [("Definition/ route: enteral - nutrients into the GI tract (oral supplements or tube: NG, NJ, PEG, jejunostomy); parenteral - nutrients directly into the bloodstream (peripheral or central vein, TPN/ PPN), bypassing the gut", 1.5),
      ("Indications: enteral - functioning gut but unable to eat enough (stroke, coma, burns, head and neck cancer); parenteral - gut not working or not usable (obstruction, ileus, short bowel, severe malabsorption, high-output fistula)", 1),
      ("Composition: enteral - standard/ blenderised/ specialised formulas, whole or partly digested nutrients; parenteral - sterile solutions of dextrose, amino acids, lipid emulsion, electrolytes, vitamins, trace elements", 1),
      ("Advantages and complications: enteral - physiological, keeps gut integrity and immunity, cheaper, safer; diarrhoea, aspiration, tube blockage/ displacement; parenteral - expensive, needs sterile technique; catheter sepsis, thrombosis, hyperglycaemia, fluid/ electrolyte imbalance, liver dysfunction, gut atrophy, refeeding syndrome", 1.5)],
     """Enteral feeding delivers nutrition into the gastrointestinal tract - orally (supplements) or by tube (nasogastric, nasoduodenal/ nasojejunal, gastrostomy such as PEG, or jejunostomy). Parenteral feeding delivers nutrients directly into the blood through a vein - a peripheral vein (PPN, short-term, lower concentration) or a central vein (total parenteral nutrition, TPN) - bypassing the gut.
Indications: enteral when the gut works but the patient cannot eat enough (unconsciousness, stroke with dysphagia, head and neck cancer, severe burns, anorexia); parenteral when the gut cannot be used or cannot absorb enough (intestinal obstruction, prolonged ileus, short bowel syndrome, severe malabsorption, high-output fistula, severe pancreatitis not tolerating enteral feeds).
Composition: enteral - standard polymeric formulas, blenderised home-made feeds, or specialised (peptide, diabetic, renal) formulas; parenteral - sterile solutions of dextrose, amino acids and lipid emulsion with electrolytes, vitamins and trace elements.
Advantages and risks: enteral feeding is more physiological, maintains gut mucosa and immunity (less bacterial translocation), is cheaper and safer, but can cause diarrhoea, nausea, aspiration, and tube blockage or displacement. Parenteral feeding is expensive and needs strict asepsis and monitoring, with risks of catheter infection/ sepsis, thrombosis, pneumothorax at insertion, hyperglycaemia, electrolyte imbalance, refeeding syndrome, liver dysfunction and gut atrophy. Rule: 'If the gut works, use it.'"""),
    ("S3", "Part II, question 3. What are the different ways to assess the nutritional status? Elaborate with their cut-off levels. (10 marks)", 10,
     [("Anthropometry with cut-offs: BMI (WHO adults: <18.5 underweight, 18.5-24.9 normal, 25-29.9 overweight, >=30 obese; Asian 23/27.5); waist circumference (men >90/102 cm, women >80/88 cm), waist-hip ratio (men >0.9, women >0.85)", 2),
      ("Child anthropometry: WHO growth standards Z-scores - weight-for-age (underweight), height-for-age (stunting), weight-for-height (wasting) below -2 SD moderate, below -3 SD severe; MUAC 6-59 months <115 mm SAM, 115-124 mm MAM; bilateral oedema = SAM; BMI-for-age > +2 SD obese", 2),
      ("Biochemical with cut-offs: haemoglobin (anaemia <13 g/dL men, <12 non-pregnant women, <11 children 6-59 months and pregnant women), serum ferritin (<15 µg/L iron deficiency), serum albumin (<3.5 g/dL), serum retinol (<0.70 µmol/L), urinary iodine (<100 µg/L), fasting glucose (>=126 mg/dL diabetes), lipids", 2.5),
      ("Clinical examination: signs of deficiency (Bitot's spots, angular stomatitis, goitre, pallor, oedema, hair/ skin changes) and medical history", 1.5),
      ("Dietary assessment: 24-hour recall, food frequency questionnaire, diet history, weighed food records, compared with RDA; plus screening tools (MUST, SGA) and ecological/ vital statistics", 2)],
     """Nutritional status is assessed by the ABCD methods (with screening tools and vital statistics at population level).
A. Anthropometry - Adults: BMI = weight (kg)/height (m)². WHO cut-offs: below 18.5 underweight (below 16 severe thinness), 18.5-24.9 normal, 25-29.9 overweight, 30 or more obese (classes I 30-34.9, II 35-39.9, III 40+); for Asian populations, public-health action points of 23 (increased risk) and 27.5 (high risk). Waist circumference: increased risk above 94 cm in men and 80 cm in women (WHO; substantially increased above 102/88 cm; Asian cut-offs 90/80 cm). Waist-hip ratio above 0.90 (men) or 0.85 (women). Children: WHO Child Growth Standards Z-scores - weight-for-age below -2 SD underweight; height/length-for-age below -2 SD stunting (below -3 SD severe); weight-for-height below -2 SD wasting (below -3 SD severe wasting/ SAM); above +2 SD overweight. MUAC (6-59 months): below 115 mm severe acute malnutrition, 115-124 mm moderate acute malnutrition; bilateral pitting oedema = SAM. Others - skinfold thickness, growth monitoring charts, weight change (unintentional loss above 5% in 1 month or 10% in 6 months is significant).
B. Biochemical tests - haemoglobin (anaemia: below 13 g/dL in men, below 12 in non-pregnant women, below 11 in pregnant women and children 6-59 months); serum ferritin below 15 µg/L = depleted iron stores; serum albumin below 3.5 g/dL (low protein status/ illness; also prealbumin); serum retinol below 0.70 µmol/L = vitamin A deficiency; median urinary iodine below 100 µg/L = insufficient iodine intake in a population; fasting plasma glucose 126 mg/dL (7.0 mmol/L) or more = diabetes; HbA1c 6.5% or more; total cholesterol above 200 mg/dL, LDL above 130 mg/dL; serum vitamin D, B12, folate.
C. Clinical examination - medical history and physical signs of malnutrition: wasting and oedema (kwashiorkor), pale conjunctiva (anaemia), Bitot's spots and night blindness (vitamin A), angular stomatitis and glossitis (riboflavin), bleeding gums (vitamin C), goitre (iodine), hair changes (flag sign), dermatosis, rickets.
D. Dietary assessment - 24-hour recall, food frequency questionnaire, diet history, weighed food records/ food diaries; intakes are compared with recommended dietary allowances (energy, protein, micronutrients) and food-group guidance; household food security.
Also: nutrition screening tools such as MUST, NRS-2002 and Subjective Global Assessment in hospitals; and at population level, vital and health statistics (infant and under-five mortality) and ecological factors (food production, prices, infections)."""),
]
for i, (k, s, mk, kp, mod) in enumerate(SA):
    Q.append(dict(key=k, real=True, type="short_answer", marks=mk, topic=T, group="me-technical-3-nutri2019-part2", pos=i + 1,
                  stem=s, key_points=kp, model=mod))
C1 = """Question 1: Abdominal swelling in a man who drinks alcohol
Mr Penjor, aged 43 years, started noticing his abdomen growing larger, with dyspnoea, oliguria, dysgeusia, nausea and GI discomfort. On consultation, he was advised to undergo a blood test and ultrasonography. The blood test revealed abnormal SGOT, SGPT and GGT, and hypernatraemia. Ultrasound revealed distended hepatic veins, fibrous hepatocytes and reduced liver size with mild necrosis of the parenchymal liver cells, along with abundant fluid collection in the peritoneal cavity. He was strictly advised to abstain from alcohol and continue the prescribed medications. His height is 5 ft 8 in and he weighs 75 kg."""
C2 = """Question 2: Tube feeding after major burns
A 39-year-old woman from a low-income family has 60% burns. Her height is 5 ft 2 in and her weight is 50 kg. She is unable to eat orally, and Ryles tube (RT, nasogastric) feeding has been suggested."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("nutri2019", 1, T, C1, items=[
    it("1. Diagnose the case.", 1,
       [("Alcoholic liver cirrhosis (decompensated) with ascites (portal hypertension) - shrunken fibrotic liver, raised liver enzymes/ GGT, alcohol history", 1)],
       "Alcoholic liver cirrhosis, decompensated, with ascites (portal hypertension): a small, fibrotic liver with necrosis, abnormal liver enzymes with raised GGT (alcohol), a large abdomen with free peritoneal fluid, breathlessness and reduced urine output."),
    it("2. Write the nutritional management of the patient.", 5,
       [("Aims: stop alcohol, prevent/ correct malnutrition and muscle loss, control ascites, prevent encephalopathy and complications", 1),
        ("Energy about 35 kcal/kg dry body weight (dry weight estimated by subtracting ascites, about 10-15%) ≈ 2200-2300 kcal; protein 1.2-1.5 g/kg (not restricted, even with encephalopathy; vegetable and dairy protein, BCAA if intolerant)", 1.5),
        ("Sodium restriction about 2 g sodium (about 5 g salt)/day for ascites; fluid restriction only if serum sodium is very low; no added salt, pickles, processed foods", 1),
        ("Meal pattern: small frequent meals, late-evening carbohydrate snack, avoid fasting > 6 h; moderate fat (medium-chain fats if steatorrhoea), adequate carbohydrate; soft food if varices", 1),
        ("Micronutrients: thiamine, folate, B vitamins, zinc, fat-soluble vitamins, magnesium; monitor weight, girth, electrolytes; tube feeding if intake is inadequate", 0.5)],
       """Aims: total abstinence from alcohol, correct and prevent malnutrition and muscle wasting, control ascites, prevent hepatic encephalopathy and other complications, and support liver regeneration.
Energy: about 35 kcal/kg of estimated dry weight. With abundant ascites his weight (75 kg) is inflated; subtracting about 10-15% gives a dry weight of about 65 kg, so energy is about 2200-2300 kcal/day.
Protein: 1.2-1.5 g/kg (about 80-95 g/day) of good-quality protein - protein is NOT restricted, even if encephalopathy develops; if he becomes intolerant, use more vegetable and dairy protein, spread it through the day, or add branched-chain amino acids.
Carbohydrate: the main energy source (about 50-60% of energy), with complex carbohydrates; check blood glucose (cirrhosis often causes glucose intolerance).
Fat: moderate (about 25-30% of energy); use medium-chain triglycerides if there is fat malabsorption.
Sodium: moderate restriction to about 2 g sodium (about 5 g salt) a day to control ascites with diuretics - no added salt, no pickles, salted dried meat, processed or packaged foods; fluid restriction only if serum sodium falls very low.
Meal pattern: 4-6 small, frequent meals (ascites causes early fullness) with a late-evening carbohydrate-rich snack to shorten the overnight fast; soft, well-cooked foods if oesophageal varices are present.
Micronutrients: thiamine (to prevent Wernicke's encephalopathy), folate, other B vitamins, zinc, magnesium and vitamins A, D, E, K as needed.
Monitoring: weight (dry weight), abdominal girth, intake, electrolytes, albumin and mental state; use oral supplements or tube feeding if intake stays below needs."""),
    it("3. Plan and calculate a day's menu for him.", 5,
       [("Calculation stated: height 172.7 cm; dry weight about 65 kg; energy 35 kcal/kg ≈ 2250 kcal; protein 1.2-1.5 g/kg ≈ 80-95 g; sodium about 2 g", 2),
        ("6 small meals including a late-evening snack, with portions and local foods (rice, roti, dal, egg, chicken/ fish, milk/ curd, vegetables, fruit), low salt", 2),
        ("Totals add up to the targets (about 2200-2300 kcal and 85-90 g protein); no alcohol, no added salt/ pickles", 1)],
       """Calculation: height 5 ft 8 in = 172.7 cm. Weight 75 kg includes ascites; estimated dry weight about 65 kg (BMI about 21.8). Energy = 35 x 65 ≈ 2250 kcal/day. Protein = 1.2-1.5 x 65 = 78-98 g → about 85-90 g/day. Sodium about 2 g/day (no added salt). Fat about 25-30% of energy.
Early morning (6.30 am): tea with 150 mL milk + 2 plain biscuits - about 170 kcal, 5 g protein.
Breakfast (8.30 am): wheat porridge (40 g broken wheat cooked in 200 mL milk) + 1 boiled egg - about 355 kcal, 16 g protein.
Mid-morning (11 am): 1 banana + 100 g curd - about 160 kcal, 4 g protein.
Lunch (1 pm): rice (75 g raw, about 1½ cups cooked) + dal (30 g raw) + chicken or fish curry (60 g) + 150 g mixed vegetables cooked with 2 tsp oil, no added salt - about 625 kcal, 27 g protein.
Evening (4.30 pm): 200 mL milk + 30 g roasted chana (gram) - about 240 kcal, 12 g protein.
Dinner (7.30 pm): 2 chapatis (60 g atta) + paneer or egg curry (50 g paneer, 1 tsp oil) + vegetable dish - about 430 kcal, 17 g protein.
Late-evening snack (9.30 pm): 2 slices bread with jam or a small bowl of rice porridge + 100 mL milk - about 250 kcal, 6 g protein.
Total about 2230 kcal and 87 g protein. Cook without added salt (use lemon, garlic, ginger, coriander for taste); no pickles, salted dried meat, instant noodles, cheese-heavy ema datshi or packaged snacks; no alcohol."""),
    it("4. What micronutrient deficiencies would you expect to find on assessing him?", 1,
       [("Any two or more: thiamine (B1), folate, pyridoxine (B6), B12, niacin; zinc, magnesium; fat-soluble vitamins A, D, E, K (with alcohol and liver disease)", 1)],
       "Alcoholic cirrhosis commonly causes deficiencies of thiamine (B1), folate, pyridoxine (B6), niacin and other B vitamins; zinc (which also explains his dysgeusia - altered taste), magnesium and phosphate; and fat-soluble vitamins A, D, E and K (poor intake, malabsorption and poor liver storage - vitamin K deficiency raises the bleeding risk)."),
    it("5. What instructions will you give him during counselling?", 3,
       [("Complete abstinence from alcohol (ara, beer, whisky) for life; seek support; explain why", 1),
        ("Low-salt diet: no added salt, avoid pickles, dried salted meat, processed/ packaged foods; do not restrict protein; small frequent meals and a bedtime snack; adequate energy", 1),
        ("Take medicines (diuretics) as prescribed; weigh daily/ watch abdominal girth; avoid NSAIDs and unprescribed herbal medicines; food hygiene; report confusion, black stools, vomiting blood, fever; regular follow-up", 1)],
       "1. Stop alcohol completely and permanently - it is the single most important step; involve his family and seek help (counselling, support groups) if needed. 2. Eat 5-6 small meals a day and a snack at bedtime; do not skip meals; eat enough protein (egg, dal, milk, curd, fish, chicken) - protein should not be cut down. 3. Follow a low-salt diet: no salt at the table, very little in cooking; avoid pickles, salted dried meat and fish, instant noodles, chips, packaged and processed foods. 4. Take medicines (diuretics, vitamins) exactly as prescribed; avoid painkillers such as NSAIDs and unprescribed herbal medicines. 5. Weigh himself daily (sudden gain = fluid) and report increasing swelling, breathlessness, confusion or drowsiness, black stools or vomiting blood, or fever. 6. Practise food and water hygiene; keep follow-up appointments for blood tests."),
    it("6. Explain the pathogenesis of hypertension, and the causes and types of hypertension.", 10,
       [("Definition: sustained BP >= 140/90 mmHg (or >= 130/80 by ACC/AHA 2017); BP = cardiac output x peripheral resistance", 1),
        ("Pathogenesis: increased cardiac output and/ or peripheral resistance via sympathetic overactivity, RAAS (angiotensin II vasoconstriction, aldosterone sodium/ water retention), renal sodium retention/ salt sensitivity, endothelial dysfunction (low nitric oxide, endothelin), vascular remodelling/ arterial stiffness, insulin resistance/ obesity, genetic factors", 4),
        ("Types: primary (essential) about 90-95% - no single cause, multifactorial; secondary about 5-10%; also by severity (stage 1/ 2), isolated systolic, white-coat/ masked, resistant, malignant (hypertensive emergency), pregnancy-induced", 2),
        ("Causes/ risk factors: primary - age, family history, high salt, low potassium, obesity, alcohol, physical inactivity, stress, smoking; secondary - renal parenchymal disease, renal artery stenosis, primary aldosteronism, phaeochromocytoma, Cushing's, thyroid disease, coarctation of aorta, sleep apnoea, drugs (oral contraceptives, steroids, NSAIDs), pregnancy", 3)],
       """Hypertension is a sustained rise in arterial blood pressure to 140/90 mmHg or more (WHO/ISH; the 2017 ACC/AHA guideline uses 130/80). Blood pressure = cardiac output x total peripheral resistance, so hypertension results from a rise in either.
Pathogenesis: (1) Sympathetic nervous system overactivity (stress, obesity) raises heart rate, cardiac output and vasoconstriction. (2) Renin-angiotensin-aldosterone system - angiotensin II constricts arterioles and stimulates aldosterone, which retains sodium and water and expands blood volume. (3) Kidney and sodium - impaired renal sodium excretion and salt sensitivity: high salt intake increases blood volume and pressure (pressure natriuresis is reset). (4) Endothelial dysfunction - less nitric oxide and more endothelin and other vasoconstrictors. (5) Vascular remodelling and arterial stiffness - thickening of arteriole walls and stiff large arteries (with age) keep resistance high. (6) Insulin resistance and obesity - hyperinsulinaemia increases sodium retention and sympathetic activity. (7) Genetic factors interacting with environment (salt, alcohol, weight).
Types: Primary (essential) hypertension - about 90-95% of cases; no single identifiable cause, multifactorial. Secondary hypertension - about 5-10%, due to an identifiable cause. Other descriptions: by severity (stage 1 140-159/90-99, stage 2 160+/100+ mmHg); isolated systolic hypertension (older people); white-coat and masked hypertension; resistant hypertension; malignant/ accelerated hypertension and hypertensive emergency; hypertension in pregnancy (gestational hypertension, pre-eclampsia).
Causes and risk factors: Primary - increasing age, family history, high salt and low potassium intake (e.g. salty suja, dried meat, pickles), overweight and obesity, harmful alcohol use, physical inactivity, smoking, chronic stress and unhealthy diet. Secondary - renal parenchymal disease (chronic kidney disease, glomerulonephritis), renovascular disease (renal artery stenosis), endocrine causes (primary aldosteronism/ Conn's syndrome, phaeochromocytoma, Cushing's syndrome, hyper- and hypothyroidism, hyperparathyroidism), coarctation of the aorta, obstructive sleep apnoea, pregnancy, and drugs (oral contraceptives, corticosteroids, NSAIDs, decongestants)."""),
])
Q += case("nutri2019", 2, T, C2, items=[
    it("1. Plan the diet with calculations and give the nutritional advice you would offer.", 10,
       [("Energy calculation, e.g. Curreri: 25 kcal x 50 kg + 40 kcal x %TBSA (capped at 50%) = 1250 + 2000 = 3250 kcal (or 1250 + 2400 = 3650 uncapped; Toronto/ indirect calorimetry where available) - target about 3000-3250 kcal", 2),
        ("Protein 1.5-2 g/kg = 75-100 g (20-25% of energy); fat about 20-30%; carbohydrate the rest; fluids per burn resuscitation plus feed volume; micronutrients (vitamin C, zinc, vitamin A, multivitamin)", 2),
        ("Low-cost blenderised RT feed from local foods (milk, milk powder, eggs, rice/ wheat flour, dal, sugar, oil, banana) with amounts and totals matching the targets", 3),
        ("Feeding plan: start early (within 24 h), small volumes and increase (e.g. 8 feeds of 250-300 mL every 2-3 h), head raised 30-45°, flush tube, hygiene, freshly prepared, strain", 2),
        ("Advice/ monitoring: weight, intake, wound healing, glucose, electrolytes, tolerance (diarrhoea, residuals); advise family on preparation and hygiene; move to oral diet when possible", 1)],
       """Assessment: 39-year-old woman, height 5 ft 2 in = 157.5 cm, weight 50 kg (BMI 20.2, normal), 60% TBSA burns - severe hypermetabolic state with very high energy and protein needs; cannot eat, so Ryles tube feeding is used; low income, so a home-made (blenderised) feed is needed.
Energy (Curreri formula): 25 kcal x body weight + 40 kcal x %TBSA = (25 x 50) + (40 x 60) = 1250 + 2400 = 3650 kcal. Because Curreri overestimates large burns, TBSA is usually capped at 50%: 1250 + 2000 = 3250 kcal. Target about 3000-3250 kcal/day (adjust by weight and indirect calorimetry if available).
Protein: 1.5-2.0 g/kg = 75-100 g → about 100-115 g/day (about 15-20% of energy), to limit muscle loss and help wound healing.
Fat: about 25-30% of energy; carbohydrate: the rest (about 55-60%), not more than about 5 mg/kg/min glucose.
Micronutrients: vitamin C (about 500 mg-1 g/day), zinc, vitamin A and a multivitamin-mineral supplement for wound healing.
Fluids: burn resuscitation fluids (e.g. Parkland) are given IV by the medical team; the feed plus water flushes supplies about 2.5-3 L/day afterwards.
Low-cost blenderised RT feed for one day (all cooked, blended and strained):
- Whole milk 1500 mL - about 1000 kcal, 48 g protein
- Skimmed milk powder 50 g - about 180 kcal, 17 g protein
- Eggs 4 (cooked, blended) - about 300 kcal, 24 g protein
- Rice or wheat flour 150 g (cooked as thin gruel) - about 525 kcal, 11 g protein
- Dal (lentils) 60 g, cooked and blended - about 210 kcal, 14 g protein
- Sugar 60 g - about 240 kcal
- Vegetable oil 40 g - about 360 kcal
- Bananas 2, mashed - about 200 kcal, 2 g protein
Total about 3000 kcal and 116 g protein in about 2.4-2.5 L.
Feeding plan: start early (within 24 hours of the burn); begin with small volumes (about 100 mL every 2-3 hours) and increase over 2-3 days to 8 feeds of about 300 mL every 2-3 hours by day and night; give by gravity or syringe slowly; keep the head of the bed raised 30-45° during and for 30-60 minutes after feeds; flush the tube with 30-50 mL boiled cooled water before and after each feed and medicine.
Advice: prepare each feed freshly with boiled water and clean utensils, strain to prevent tube blockage, store in a clean covered container and discard leftovers after a few hours (or refrigerate up to 24 hours); check tolerance (vomiting, distension, diarrhoea); monitor weight twice weekly, intake charts, wound healing, blood glucose, electrolytes and albumin; give the vitamin and mineral supplements; move to oral high-energy, high-protein foods as soon as she can swallow safely; teach the family to prepare the feed at low cost using milk, eggs, flour and dal."""),
    it("2. Explain the glycolysis pathway and write a note on its significance.", 7,
       [("Definition: oxidation of glucose to pyruvate (aerobic) or lactate (anaerobic) in the cytosol of all cells (Embden-Meyerhof pathway)", 1),
        ("Preparatory (energy investment) steps: glucose -> G6P (hexokinase/ glucokinase, ATP) -> F6P (phosphohexose isomerase) -> F1,6-BP (PFK-1, ATP, rate-limiting) -> DHAP + G3P (aldolase); triose phosphate isomerase", 2),
        ("Pay-off steps: G3P -> 1,3-BPG (G3P dehydrogenase, NADH) -> 3-PG (phosphoglycerate kinase, ATP) -> 2-PG (mutase) -> PEP (enolase) -> pyruvate (pyruvate kinase, ATP); pyruvate -> lactate (LDH) without oxygen", 2),
        ("Energy and regulation: net 2 ATP (anaerobic) / about 7-8 ATP aerobic with NADH shuttle (to pyruvate); irreversible steps hexokinase, PFK-1, pyruvate kinase; insulin stimulates", 1),
        ("Significance: only ATP source for RBCs, energy in hypoxia/ exercising muscle; provides intermediates (glycerol-3-P for fat, 2,3-BPG in RBC, amino acids); links to TCA cycle; Pasteur effect; clinical - lactic acidosis, pyruvate kinase deficiency, cancer cells (Warburg), fluoride inhibits enolase", 1)],
       """Glycolysis (Embden-Meyerhof pathway) is the breakdown of one glucose to two pyruvate (aerobic conditions) or two lactate (anaerobic conditions). It occurs in the cytosol of all cells.
Steps:
1. Glucose + ATP -> glucose-6-phosphate (hexokinase; glucokinase in liver) - irreversible.
2. Glucose-6-phosphate -> fructose-6-phosphate (phosphohexose isomerase).
3. Fructose-6-phosphate + ATP -> fructose-1,6-bisphosphate (phosphofructokinase-1) - irreversible, rate-limiting.
4. Fructose-1,6-bisphosphate -> dihydroxyacetone phosphate + glyceraldehyde-3-phosphate (aldolase).
5. DHAP -> glyceraldehyde-3-phosphate (triose phosphate isomerase); so 2 G3P go on.
6. G3P + NAD+ + Pi -> 1,3-bisphosphoglycerate + NADH (glyceraldehyde-3-phosphate dehydrogenase).
7. 1,3-BPG + ADP -> 3-phosphoglycerate + ATP (phosphoglycerate kinase; substrate-level phosphorylation).
8. 3-phosphoglycerate -> 2-phosphoglycerate (phosphoglycerate mutase).
9. 2-phosphoglycerate -> phosphoenolpyruvate + water (enolase; inhibited by fluoride).
10. PEP + ADP -> pyruvate + ATP (pyruvate kinase) - irreversible.
Under anaerobic conditions pyruvate is reduced to lactate by lactate dehydrogenase, regenerating NAD+. Under aerobic conditions pyruvate enters mitochondria (pyruvate dehydrogenase -> acetyl-CoA -> TCA cycle).
Energy: 2 ATP used and 4 ATP made - net 2 ATP per glucose anaerobically; aerobically the 2 NADH add about 3-5 ATP via shuttles (about 5-7 ATP to pyruvate; about 30-32 ATP for complete oxidation).
Regulation: the three irreversible enzymes - hexokinase/glucokinase, PFK-1 (activated by AMP and fructose-2,6-bisphosphate, inhibited by ATP and citrate) and pyruvate kinase; insulin stimulates and glucagon inhibits glycolysis in the liver.
Significance: (1) the only source of ATP for red blood cells (no mitochondria) and important for the lens, cornea, renal medulla and exercising muscle; (2) provides energy quickly and without oxygen (hypoxia, sprinting); (3) supplies intermediates for other pathways - DHAP to glycerol-3-phosphate for fat synthesis, 2,3-bisphosphoglycerate in red cells (oxygen release from haemoglobin), pyruvate for alanine and acetyl-CoA; (4) prepares glucose for complete oxidation in the TCA cycle; (5) clinical - lactic acidosis in shock or hypoxia, haemolytic anaemia in pyruvate kinase deficiency, high glycolysis in cancer cells (Warburg effect), fluoride used in blood glucose tubes to stop glycolysis."""),
    it("3. Discuss the hormones secreted by the adrenal cortex with respect to: (i) their actions and functions; (ii) the regulation of their synthesis; (iii) disorders associated with adrenal cortex hormones.", 8,
       [("(i) Zones/ hormones and actions: zona glomerulosa - mineralocorticoids (aldosterone: Na and water retention, K and H excretion, BP); zona fasciculata - glucocorticoids (cortisol: gluconeogenesis, raises blood glucose, protein catabolism, lipolysis/ fat redistribution, anti-inflammatory, immunosuppressive, stress response, permissive); zona reticularis - androgens (DHEA, androstenedione: pubic/ axillary hair, libido)", 3),
        ("(ii) Regulation: all made from cholesterol (StAR, side-chain cleavage); cortisol by hypothalamus CRH -> pituitary ACTH -> cortisol with negative feedback, diurnal rhythm, stress; aldosterone by renin-angiotensin II, high plasma K+ (ACTH minor); adrenal androgens by ACTH", 2),
        ("(iii) Disorders: Cushing's syndrome (excess cortisol), Addison's disease (primary adrenal insufficiency), Conn's syndrome (primary hyperaldosteronism), congenital adrenal hyperplasia (21-hydroxylase deficiency - virilisation, salt wasting), adrenal virilism/ tumours, secondary adrenal insufficiency (steroid withdrawal)", 3)],
       """(i) Actions and functions - the adrenal cortex has three zones making three groups of steroid hormones:
- Zona glomerulosa - mineralocorticoids, mainly aldosterone: acts on the distal tubule and collecting duct to retain sodium and water and excrete potassium and hydrogen ions, so it maintains blood volume, blood pressure and electrolyte balance.
- Zona fasciculata - glucocorticoids, mainly cortisol: raises blood glucose (gluconeogenesis, reduced peripheral glucose uptake), increases protein breakdown in muscle and lipolysis (with fat redistribution to the trunk and face), anti-inflammatory and immunosuppressive effects, helps the body cope with stress, has permissive effects on catecholamines and glucagon, and affects bone (reduced formation), mood and kidney water excretion.
- Zona reticularis - adrenal androgens (DHEA, DHEA-S, androstenedione): weak androgens converted in tissues; important for pubic and axillary hair and libido in women, and a source of oestrogen after menopause.
(ii) Regulation of synthesis - all are made from cholesterol (transported into mitochondria by StAR protein; side-chain cleavage to pregnenolone, then hydroxylases). Cortisol: hypothalamic CRH stimulates pituitary ACTH, which stimulates cortisol; cortisol inhibits CRH and ACTH by negative feedback; secretion follows a diurnal rhythm (highest in the early morning) and rises with physical and emotional stress, hypoglycaemia and infection. Aldosterone: mainly the renin-angiotensin system (low blood volume/ pressure or low sodium -> renin -> angiotensin II -> aldosterone) and high plasma potassium; ACTH has only a minor effect. Adrenal androgens: stimulated by ACTH (no direct feedback by androgens).
(iii) Disorders - Cushing's syndrome (excess cortisol: from steroid drugs, pituitary adenoma (Cushing's disease), adrenal tumour or ectopic ACTH - moon face, central obesity, striae, hypertension, diabetes, osteoporosis); Addison's disease (primary adrenal insufficiency, e.g. autoimmune or TB - weakness, weight loss, hypotension, hyperpigmentation, hyponatraemia, hyperkalaemia, hypoglycaemia; adrenal crisis); secondary adrenal insufficiency (pituitary disease or sudden withdrawal of long-term steroids); Conn's syndrome (primary hyperaldosteronism - hypertension, hypokalaemia); congenital adrenal hyperplasia (usually 21-hydroxylase deficiency - low cortisol and aldosterone, excess androgens - ambiguous genitalia in girls, early virilisation, salt-wasting crises); androgen-secreting adrenal tumours (virilism, hirsutism)."""),
])
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (6 questions)", "type": "short_answer", "count": 1, "marks_each": 20, "answer_any": None},
    {"title": "Section B: Two compulsory case questions", "type": "passage", "count": 2, "marks_each": 25, "answer_any": None},
]
