"""ME Technical Paper III (Subject Specialisation Paper), Medical Laboratory Technology, BCSE 2019 - real paper (PDF sent by
the founder; exam 13 October 2019). Standard pattern, the same as the 2025 MLT paper (the latest), so it is ADDED to the
pattern (30 MCQ, 4 short answers x 5, two 50-mark cases, answer one). Section A already has the latest layout.
Repeats (already in the bank; recorded as 2019 appearances, NOT loaded and not padded):
- MCQ 1 (fat-soluble vitamins = MLT 2020 MCQ), 4 (pair of ions for osmosis/ homeostasis = MLT 2022 MCQ, same options),
  6 (molarity = MLT 2023 MCQ 18), 7 (purpose of EDTA = MLT 2023 MCQ 19), 14 (EQA by an outside agency = MLT 2022 MCQ,
  same options), 15 (random errors EXCEPT = MLT 2025 MCQ 26), 16 (lyophilised serum advantage = MLT 2023 MCQ 3, same
  options), 17 (definition of calibration = MLT 2023 MCQ 4 asked the other way round, same wording), 18 (kinetic method =
  MLT 2025 MCQ 27).
- Short answer 1 (principle, procedure and interpretation of Ziehl-Neelsen staining = MLT 2025 short answer 2).
  So Part I has 21 MCQs (12 real + 9 new) and Part II 3 short answers.
Similar topics kept (not the same question): MCQ 12 (sensitivity; MLT 2020 asked specificity), MCQ 29 (fixation EXCEPT -
other options and answer than MLT 2025 MCQ 12), short answer 2 (reference ranges: glucose, creatinine, urea, AST, ALT,
ALP, bilirubin, total protein - another live question asks ranges of a different list with indications), short answer 3
(anticoagulants - MLT 2025 Case I Q3 asks about coloured vials; an expert may treat it as a repeat), Case I (IQC for AST
with new data and a new chart; MLT 2025 Case II uses other data and another chart).
Replaced by new MCQs (marked new): 3 (bone matrix, ATP and DNA all contain phosphate - no correct option), 5 (bilirubin:
"produced by liver" (a) and "breakdown of WBCs" (d) are both wrong), 8 (moderate anaemia: none of the options matches the
WHO band of 8.0-10.9 g/dL), 13 (dispersion from the mean: standard deviation and variance both fit), 19 (normal flora:
commensalism and mutualism both given in textbooks), 20 (Koch's postulates: all four statements are correct), 21
(heat-labile solutions: filtration, the right answer, is not offered), 24 (blood and urine are both normally sterile),
25 (risk group 2: Class I and Class II cabinets are both acceptable).
Tidy-ups: MCQ 11 "Transferin" -> "Transferrin". MCQ 2 and 11 stems reworded slightly (word order) because the same
wording is already live in another paper (Technical Paper II) and stems must be unique. Short answer 2 lists its eight tests in one line (the builder would read
a)-h) as separate parts). Case I table heading "Xi (g/dl)" corrected to IU/L (AST, as on the chart).
Re-layout: neither case printed marks. Case I marked 20 + 10 + 10 + 10 = 50 (Q1 parts a-f shown as (i)-(vi));
Case II marked 25 + 15 + 10 = 50 (Q1 points a-e shown as (i)-(v)).
Figure from the paper: Case I Q2 (Levey-Jennings chart, AST level I, days 1-24) - public/papers/me/tech3-mlt-2019-lj-chart.png.
Lines read from the chart match the 11 table values without trimming (mean 10.9, SD 0.94: +3SD 13.7, +2SD 12.8, +1SD 11.9,
-1SD 10.0, -2SD 9.0, -3SD 8.1). Points read: day 6 about 14.5; days 8-15 between 12.4 and 13.4; days 18-24 falling from
12.6 to 8.0 (day 24 on or just below -3SD). An expert should check the readings.
Case II Q2 (rapid dengue tests "currently used in Bhutan"): the answer describes NS1 antigen and IgM/IgG combination
lateral-flow tests (e.g. SD Bioline Dengue Duo) in general; a 2013-2014 Bhutan study reports NS1 and IgM ELISA at the
Public Health Laboratory and rapid tests in a few places (https://pmc.ncbi.nlm.nih.gov/articles/PMC4546418/; background:
"Diversity and Origin of Dengue Virus Serotypes 1, 2, and 3, Bhutan", Emerg Infect Dis 2009,
https://wwwnc.cdc.gov/eid/article/15/10/09-0123 ; MoH Bhutan Dengue Clinical Guideline,
https://moh.gov.bt/wp-content/uploads/2025/01/Dengue-Clinical-Guideline-Final.pdf). The exact kit brand now in use
could not be confirmed: an expert should check it.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1"
GROUP_TAG = "mlt2019"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "medical-laboratory-technology"
ADDS_TO_PAPER = True  # 2025 is the latest MLT paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Medical Laboratory Technology"

MCQ = r"""[
{
"n": 1,
"stem": "All of the following are fat soluble vitamins EXCEPT",
"opts": [
"Vitamin A",
"Vitamin D",
"Vitamin E",
"Vitamin C"
]
},
{
"n": 2,
"stem": "Which of these functions is the least important for proteins?",
"opts": [
"Become blood osmotic proteins.",
"Convert to enzymes.",
"Utilization for energy.",
"Component of structures."
]
},
{
"n": 3,
"stem": "From the following, which does not require Phosphate group of compounds?",
"opts": [
"Bone matrix",
"ATP",
"DNA",
"All of the above."
]
},
{
"n": 4,
"stem": "Which of the following pairs of ion is most important for maintenance of osmosis?",
"opts": [
"K++Na+",
"Na+ + Fe+",
"K++ Cu+",
"Na++Mn+"
]
},
{
"n": 5,
"stem": "All the following are correct for bilirubin EXCEPT",
"opts": [
"It is a yellow pigment produced by liver.",
"It is increased in patients with liver diseases.",
"It is measured using Jendrassic Groff Method.",
"It is released by the breakdown of WBCs."
]
},
{
"n": 6,
"stem": "Molarity of the solution is defined as",
"opts": [
"the number of moles of a substance per liter of solution.",
"the number of moles of solute per kilogram of solvent.",
"number of grams of substance per liter of solution.",
"number of grams of solute per kilogram of solvent."
]
},
{
"n": 7,
"stem": "The purpose of EDTA in the blood collection is",
"opts": [
"to prevent clotting of blood in the vial.",
"to prevent bacterial action.",
"to prevent chemical reaction.",
"to inhibit glycolytic enzyme to reduce glucose degradation."
]
},
{
"n": 8,
"stem": "Moderate anemia has hemoglobin concentration of",
"opts": [
"8-12gm%",
"5-8gm%",
"4-10gm%",
"<5gm%"
]
},
{
"n": 9,
"stem": "Which of the following anemia is not a microcytic hypochromic?",
"opts": [
"Iron deficiency anemia",
"Thalassemia",
"Anemia of chronic disease",
"Megaloblastic anemia"
]
},
{
"n": 10,
"stem": "The formula used to calculate Absolute Reticulocyte count is",
"opts": [
"Reticulocyte% x HCT.",
"Reticulocyte% x Hb.",
"Reticulocyte% x Total red blood cell count (TRBC).",
"Reticulocyte% x Reticulocyte production index (RPI)."
]
},
{
"n": 11,
"stem": "What is the major metabolically available storage form of iron in the body?",
"opts": [
"Hemosiderin",
"Ferritin",
"Transferin",
"Haemoglobin"
]
},
{
"n": 12,
"stem": "The ability of the test to identify affected individuals correctly is",
"opts": [
"sensitivity of the test.",
"specificity of the test.",
"positive predictive value.",
"negative predictive value."
]
},
{
"n": 13,
"stem": "A measure of the dispersion of a set of data from its mean is",
"opts": [
"standard deviation.",
"coefficient of variation.",
"variance.",
"bias."
]
},
{
"n": 14,
"stem": "Assessment of laboratory performance by an outside agency focusing on performance assessment and improvement is",
"opts": [
"external quality assessment scheme.",
"proficiency testing.",
"internal audit.",
"performance survey."
]
},
{
"n": 15,
"stem": "All the following cause random errors in analytical process, EXCEPT",
"opts": [
"Electric fluctuation.",
"Inappropriate pipetting.",
"Change in laboratory personnel.",
"Expiring of reagents."
]
},
{
"n": 16,
"stem": "Lyophilized serum is advantageous as quality control material because",
"opts": [
"it is in liquid form which is ready made to be used.",
"it can be stored at room temperature.",
"it is stable for longer period.",
"it is not affected by the light."
]
},
{
"n": 17,
"stem": "Calibration is defined as the process of",
"opts": [
"measurement of carry-over of the analyser.",
"setting the equipments to generate results in reportable range.",
"setting the wavelength and measurement units.",
"analyzing quality control material to validate daily results."
]
},
{
"n": 18,
"stem": "Kinetic method of measurement involves",
"opts": [
"recording of absorbance at the certain interval of time during the reactions.",
"recording of absorbance at the fixed time when the reaction is about to be completed.",
"recording of absorbance at the fixed time when the reaction is completed.",
"recording of absorbance at the beginning of the reaction."
]
},
{
"n": 19,
"stem": "Normal flora would typically have what type of relationship with its host?",
"opts": [
"Mutualism",
"Commensalism",
"Parasitism",
"Antagonism"
]
},
{
"n": 20,
"stem": "Choose the INCORRECT Koch's Postulates:",
"opts": [
"Bacteria are present in a diseased animal but not in healthy animals.",
"Bacteria can be isolated from the diseased animal and grown in pure culture.",
"Inoculation of another healthy animal with cultured bacteria causes the same disease.",
"The same bacteria can again be isolated from the inoculated diseased animal."
]
},
{
"n": 21,
"stem": "Which of the following is best to sterilize heat labile solutions?",
"opts": [
"Incineration",
"Autoclave",
"Boiling water",
"Pasteurization"
]
},
{
"n": 22,
"stem": "Which of the following does not kill endospores?",
"opts": [
"Autoclave",
"Incineration",
"Hot air sterilization",
"Free flowing steam"
]
},
{
"n": 23,
"stem": "Which is not an immune cell?",
"opts": [
"Lymphocyte",
"Erythrocyte",
"Monocyte",
"Neutrophil"
]
},
{
"n": 24,
"stem": "One would expect microbes to be found in each of the following areas, EXCEPT",
"opts": [
"Large intestine",
"Oral cavity",
"Blood",
"Urine"
]
},
{
"n": 25,
"stem": "Which type of biological safety cabinet must be used when handling risk group-2 organisms?",
"opts": [
"Class I biological safety cabinet.",
"Class III biological safety cabinet.",
"Class II biological safety cabinet.",
"Clean bench (Laminar flow)."
]
},
{
"n": 26,
"stem": "Which of the following statement is FALSE regarding benign tumors?",
"opts": [
"They never metastasise.",
"Usually do not require treatment.",
"They are always harmless.",
"They grow slowly."
]
},
{
"n": 27,
"stem": "Primarily Role of Cytotechnician in the Cytopathology laboratory is",
"opts": [
"diagnostic interpretation.",
"specimen processing.",
"screening abnormalities.",
"specimen processing and screening cytological abnormalities."
]
},
{
"n": 28,
"stem": "All the following are correct description of exofoliative cytology, EXCEPT",
"opts": [
"Does not need biopsy for sampling.",
"Use PAP staining technique for examination.",
"Body fluids can be used for examination.",
"Important only for detecting benign tumor."
]
},
{
"n": 29,
"stem": "All of these factors described are characteristics of fixation, EXCEPT",
"opts": [
"Arrests autolysis.",
"Activates bacterial decomposition.",
"Minimises loss of soluble cytoplasmic components.",
"Stabilises tissue for further processing and treatment."
]
},
{
"n": 30,
"stem": "The most common of all histological stains is hematoxylin and eosin (H&E). If a tissue is stained using H&E, the cell nucleus would appear dark blue/purple because",
"opts": [
"the nucleus is an acidophilic organelle which reacts strongly with eosin.",
"the nucleus is an acidophilic organelle which reacts strongly with hematoxylin.",
"the nucleus is a basophilic organelle which reacts strongly with hematoxylin.",
"the nucleus is a basophilic organelle which reacts strongly with eosin."
]
}
]"""

FIX = {2: {"stem": "Which of these functions of proteins is the least important?"},
       11: {"stem": "Which is the major metabolically available storage form of iron in the body?", "opts": ["Hemosiderin", "Ferritin", "Transferrin", "Haemoglobin"]}}
KEY = {
    2: ("c", "Proteins are mainly structural, enzymes and plasma (osmotic) proteins; they are used for energy only when carbohydrate and fat are short."),
    9: ("d", "Megaloblastic anaemia (vitamin B12/ folate deficiency) is macrocytic; iron deficiency, thalassaemia and (often) chronic disease are microcytic hypochromic."),
    10: ("c", "Absolute reticulocyte count = reticulocyte % x total red cell count."),
    11: ("b", "Ferritin is the main readily available storage form of iron; haemosiderin is a less available form."),
    12: ("a", "Sensitivity is the ability of a test to detect those who have the condition (true positive rate)."),
    22: ("d", "Free-flowing steam at 100 °C kills vegetative cells but not spores (it needs repeated cycles - Tyndallisation); autoclaving, incineration and hot air kill spores."),
    23: ("b", "Erythrocytes carry oxygen; lymphocytes, monocytes and neutrophils are white cells of the immune system."),
    26: ("c", "Benign tumours are not always harmless: by their size or site (e.g. in the brain) or hormone secretion they can cause serious illness."),
    27: ("d", "The cytotechnician processes specimens and screens slides for abnormal cells; the final diagnostic interpretation is the pathologist's."),
    28: ("d", "Exfoliative cytology (e.g. Pap smear, fluids) is used mainly to detect malignant and pre-malignant cells, not only benign tumours."),
    29: ("b", "Fixation prevents autolysis AND bacterial decomposition (putrefaction); it does not activate it."),
    30: ("c", "Nuclear DNA/ RNA are acidic, so the nucleus is basophilic and binds the basic dye haematoxylin (blue-purple); eosin stains the cytoplasm pink."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Which ion combines with calcium to form hydroxyapatite, the main mineral of bone matrix?", ["Phosphate", "Sodium", "Chloride", "Iron"], "a",
            "Bone mineral is hydroxyapatite, a calcium phosphate, Ca10(PO4)6(OH)2."),
    new_mcq(2, T, "Most of the bilirubin in the body comes from the breakdown of", ["Haemoglobin from old red blood cells", "Nuclei of white blood cells", "Bile salts in the intestine", "Plasma albumin"], "a",
            "About 80% of bilirubin comes from haem of senescent red cells broken down in the reticulo-endothelial system (spleen); the liver conjugates and excretes it."),
    new_mcq(3, T, "According to the WHO, anaemia in an adult man is classed as moderate when the haemoglobin concentration is", ["8.0-10.9 g/dL", "11.0-12.9 g/dL", "Below 8.0 g/dL", "13.0-17.0 g/dL"], "a",
            "WHO bands for men: mild 11.0-12.9, moderate 8.0-10.9, severe below 8.0 g/dL (non-pregnant women: mild 11.0-11.9)."),
    new_mcq(4, T, "Which measure of spread is expressed in the same units as the measured results?", ["Standard deviation", "Variance", "Coefficient of variation", "Chi-square value"], "a",
            "SD has the units of the data (e.g. IU/L); variance is in squared units and the CV is a percentage."),
    new_mcq(5, T, "Which of the following is a benefit of the normal intestinal flora to the host?", ["Synthesis of vitamin K", "Production of exotoxins", "Invasion of the intestinal wall", "Suppression of antibody production"], "a",
            "Gut bacteria make vitamin K and some B vitamins and compete with pathogens (colonisation resistance)."),
    new_mcq(6, T, "Which of the following is NOT one of Koch's postulates?", ["The organism must be found in every case of the disease", "The organism must be isolated and grown in pure culture",
            "The pure culture must cause the same disease when inoculated into a healthy susceptible animal", "The organism must stain Gram-positive"], "d",
            "Koch's postulates say nothing about Gram reaction; the fourth postulate is re-isolation of the same organism from the inoculated animal."),
    new_mcq(7, T, "The method of choice for sterilising heat-labile solutions such as serum or antibiotic solutions is", ["Membrane filtration (0.22 µm)", "Autoclaving", "Hot air oven", "Incineration"], "a",
            "Filtration through a 0.22 µm membrane removes bacteria without heat, so heat-labile solutions are not damaged."),
    new_mcq(8, T, "Which of the following body sites normally carries a resident microbial flora?", ["Large intestine", "Blood", "Cerebrospinal fluid", "Urinary bladder"], "a",
            "The colon has the largest normal flora; blood, CSF and bladder urine are normally sterile."),
    new_mcq(9, T, "Which type of biological safety cabinet protects the worker, the environment and the specimen (product)?", ["Class II", "Class I", "Clean bench (horizontal laminar flow)", "Chemical fume hood"], "a",
            "Class II cabinets have an inward airflow (worker) and HEPA-filtered downflow and exhaust (product and environment); Class I protects only the worker and environment; a clean bench protects only the product."),
    saq(2, T, "Write down the normal reference ranges, with units, for the following test parameters in adults: fasting glucose; creatinine; urea; AST; ALT; ALP; bilirubin (total); total protein.",
        [("Fasting glucose 70-100 mg/dL (3.9-5.6 mmol/L); creatinine about 0.6-1.2 mg/dL (53-106 µmol/L), lower in women", 1.5),
         ("Urea 15-40 mg/dL (2.5-6.7 mmol/L) (BUN 7-20 mg/dL); AST up to about 40 IU/L; ALT up to about 40 IU/L (method dependent, 37 °C)", 1.5),
         ("ALP about 40-130 IU/L in adults (higher in children, pregnancy); total bilirubin 0.2-1.2 mg/dL (3-21 µmol/L), direct up to 0.3 mg/dL", 1.5),
         ("Total protein 6.0-8.0 g/dL (60-80 g/L), albumin 3.5-5.0 g/dL; note ranges vary with method and laboratory", 0.5)],
        """Adult reference ranges (they vary slightly with the method, analyser and population; each laboratory should verify its own):
- Fasting plasma glucose: 70-100 mg/dL (3.9-5.6 mmol/L); 100-125 mg/dL is impaired fasting glucose and 126 mg/dL or more suggests diabetes.
- Creatinine (serum): men about 0.7-1.2 mg/dL (62-106 µmol/L), women about 0.5-1.0 mg/dL (44-88 µmol/L).
- Urea (serum): about 15-40 mg/dL (2.5-6.7 mmol/L); expressed as blood urea nitrogen, 7-20 mg/dL.
- AST (aspartate aminotransferase): about 5-40 IU/L at 37 °C.
- ALT (alanine aminotransferase): about 5-40 IU/L at 37 °C (upper limit often a little lower in women).
- ALP (alkaline phosphatase): about 40-130 IU/L in adults; higher in growing children and in pregnancy (placental ALP).
- Bilirubin: total 0.2-1.2 mg/dL (3-21 µmol/L); direct (conjugated) up to 0.3 mg/dL (5 µmol/L).
- Total protein (serum): 6.0-8.0 g/dL (60-80 g/L), of which albumin is 3.5-5.0 g/dL and globulin 2.0-3.5 g/dL."""),
    saq(3, T, "Name at least four important anticoagulants used in the clinical laboratory and write their functions with actions.",
        [("EDTA (K2/K3) - chelates calcium irreversibly; preserves cell morphology - CBC, blood film, HbA1c, blood grouping", 1.25),
         ("Trisodium citrate 3.2% (1:9 for coagulation, 1:4 for ESR) - binds calcium reversibly so clotting can be restarted with calcium - PT/ INR, APTT, ESR", 1.25),
         ("Heparin (lithium/ sodium) - activates antithrombin, which inactivates thrombin and factor Xa - plasma chemistry, electrolytes, blood gases, ammonia", 1.25),
         ("Sodium fluoride with potassium oxalate - oxalate precipitates calcium; fluoride inhibits enolase (glycolysis) - glucose, lactate (also ACD/ CPDA-1 for blood bags)", 1.25)],
        """1. EDTA (ethylenediaminetetra-acetic acid, as dipotassium or tripotassium salt; lavender/ purple top, about 1.5-2 mg per mL of blood): it chelates (binds) calcium ions firmly, so calcium is not available for the coagulation cascade and blood does not clot. It preserves the shape and staining of blood cells best, so it is used for complete blood count, blood films, reticulocyte count, HbA1c and blood grouping/ cross-matching. Not suitable for coagulation tests or calcium/ potassium estimation.
2. Trisodium citrate (3.2%, light blue top, 1 part citrate to 9 parts blood; black top 1:4 for ESR): it binds calcium in a soluble, reversible complex; clotting can be started again in the test by adding calcium. It is the anticoagulant for coagulation tests (PT/ INR, APTT, fibrinogen) and for the Westergren ESR; citrate (with dextrose, as ACD or CPDA-1) is also used in blood bags.
3. Heparin (lithium or sodium heparin, green top, about 15-20 IU per mL): it works with antithrombin III, greatly speeding the inactivation of thrombin and factor Xa, so fibrin does not form. It does not remove calcium, so it is used for plasma biochemistry, electrolytes, arterial blood gases and ammonia; it is not used for blood films (blue background) or coagulation tests.
4. Sodium fluoride with potassium oxalate (grey top): potassium oxalate precipitates calcium as calcium oxalate (anticoagulant), and sodium fluoride inhibits the glycolytic enzyme enolase, so cells do not use up glucose. It is used for glucose and lactate (and blood alcohol) estimation."""),
    saq(4, T, "Write down the differences between serum grouping and cell grouping.",
        [("Cell (forward) grouping: patient's red cells tested with known antisera anti-A, anti-B (anti-AB, anti-D) - detects antigens on red cells", 1.5),
         ("Serum (reverse) grouping: patient's serum/ plasma tested with known A1 and B reagent red cells (O cells as control) - detects the naturally occurring antibodies", 1.5),
         ("Other differences: reactions strong (3-4+) in cell grouping vs weaker in serum grouping; serum grouping not reliable in newborns (<4-6 months) and elderly/ immunodeficient; Rh D typed only by cell grouping; results must agree - discrepancy investigated before issuing blood", 2)],
        """Cell grouping (forward grouping) and serum grouping (reverse grouping) are the two halves of ABO grouping; both are done and must agree.
- What is tested: cell grouping tests the patient's red cells; serum grouping tests the patient's serum or plasma.
- Reagent used: cell grouping uses known antisera (monoclonal anti-A, anti-B, often anti-A,B, and anti-D for Rh); serum grouping uses known reagent red cells (A1 cells and B cells, with O cells as a control for other antibodies).
- What is detected: cell grouping detects the A and B antigens on the red cells; serum grouping detects the naturally occurring anti-A and anti-B antibodies in the plasma.
- Interpretation: e.g. group A - cells agglutinate with anti-A, serum agglutinates B cells; group O - no agglutination with antisera, serum agglutinates both A1 and B cells; group AB - the reverse of O.
- Strength of reactions: cell grouping usually gives strong (3+ to 4+) agglutination; serum grouping reactions are weaker and may need incubation.
- Limits: serum grouping is not reliable in newborns and infants under about 4-6 months (antibodies not yet formed or maternal) and may be weak in the elderly, in hypogammaglobulinaemia or after bone marrow transplant; cell grouping can be affected by weak subgroups (A2, Ax), recent transfusion or acquired B antigen.
- Rh D typing is done only by cell grouping (anti-D is not naturally present).
- Use: the two act as a check on each other; any discrepancy must be resolved before blood is issued."""),
]
C1 = """CASE I
One of the laboratories at the district hospital established internal quality control for aspartate aminotransferase (AST) level I using the control results for 11 consecutive days, as shown in the table. Assayed lyophilised serum control was used for this establishment. The control results of 11 days were trimmed at ±2SD or by using the CLIA CV. Daily IQC results were plotted on an LJ chart; precision was determined using the coefficient of variation and accuracy using the manufacturer's mean. Westgard's multi-QC rules were used for detection of errors. The package insert of the control lot gives a mean of 12 IU/L.
AST control results (Xi, IU/L), days 1-11: 9, 11, 12, 11, 12, 11, 10, 12, 11, 11, 10.
The LJ chart shown was then generated using the level I quality control results plotted up to 24 days."""
C2 = """CASE II
A 25-year-old man visited Phuentsholing General Hospital with the following complaints: severe abdominal pain; persistent vomiting; bleeding from the gums or nose; blood in the urine, stools or vomit; bleeding under the skin, which might look like bruising; difficult or rapid breathing.
Looking at the clinical signs and symptoms, the doctor suspected dengue haemorrhagic fever or severe dengue."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("""1. Complete the table (Xi - X̄ and (Xi - X̄)² for each day) and calculate the following parameters using the data given. Correct steps of calculation and units must be shown for each parameter.
(i) Mean (ii) Standard deviation (SD) (iii) Coefficient of variation (CV) (iv) Mean ± 2SD (v) Mean ± 3SD (vi) Bias""", 20,
       [("Table completed: deviations 9 → -1.91 (3.65); 11 → +0.09 (0.008) x5; 12 → +1.09 (1.19) x3; 10 → -0.91 (0.83) x2; Σ(Xi - X̄)² = 8.91", 4),
        ("(i) Mean = ΣXi/n = 120/11 = 10.91 IU/L", 3),
        ("(ii) Variance = 8.91/(n - 1) = 8.91/10 = 0.891; SD = √0.891 = 0.94 IU/L", 4),
        ("(iii) CV = SD/mean x 100 = 0.94/10.91 x 100 = 8.65% (about 8.7%)", 3),
        ("(iv) Mean ± 2SD = 10.91 ± 1.89 = 9.02 to 12.80 IU/L; (v) Mean ± 3SD = 10.91 ± 2.83 = 8.08 to 13.74 IU/L", 3),
        ("(vi) Bias = (lab mean - target mean)/target x 100 = (10.91 - 12)/12 x 100 = -9.1% (results run lower than the manufacturer's mean); comment that day 1 (9) is just outside -2SD", 3)],
       """Completed table (X̄ = 10.91 IU/L):
Day 1: 9, Xi - X̄ = -1.91, (Xi - X̄)² = 3.65
Days 2, 4, 6, 9, 10: 11, +0.09, 0.008 each (total 0.04)
Days 3, 5, 8: 12, +1.09, 1.19 each (total 3.57)
Days 7, 11: 10, -0.91, 0.83 each (total 1.65)
Σ(Xi - X̄)² = 3.65 + 0.04 + 3.57 + 1.65 = 8.91
(i) Mean X̄ = ΣXi / n = 120 / 11 = 10.91 IU/L.
(ii) Variance = Σ(Xi - X̄)² / (n - 1) = 8.91 / 10 = 0.891 (IU/L)²; SD = √0.891 = 0.94 IU/L.
(iii) CV = SD / X̄ x 100 = 0.94 / 10.91 x 100 = 8.65% (about 8.7%).
(iv) Mean ± 2SD = 10.91 ± 1.89 → 9.02 to 12.80 IU/L.
(v) Mean ± 3SD = 10.91 ± 2.83 → 8.08 to 13.74 IU/L.
(vi) Bias (inaccuracy) = (laboratory mean - manufacturer's mean) / manufacturer's mean x 100 = (10.91 - 12) / 12 x 100 = -9.1%; the laboratory recovers about 9% lower than the target value.
Comment: the day 1 value (9 IU/L) lies just below the -2SD limit (9.02); strict trimming at ±2SD would exclude it and the statistics would be recalculated from the other 10 values (mean 11.1, SD 0.74). The chart limits shown use all 11 values."""),
    it("""2. Name the control rule violated on:
(i) the 6th day of the analysis;
(ii) the 8th to 15th days of the analysis;
(iii) the 18th to 24th days of the analysis.""", 10,
       [("(i) Day 6: one result (about 14.5) above +3SD (13.7) - 1-3s rule, random error, run rejected", 3),
        ("(ii) Days 8-15: eight consecutive results above +1SD (11.9), several above +2SD - 4-1s rule (systematic error, shift); results stay above the mean to day 18 (10x)", 3),
        ("(iii) Days 18-24: steady fall (trend/ drift, 7 points decreasing); days 20-23 beyond -1SD - 4-1s; days 22-23 below -2SD - 2-2s; day 24 at/ below -3SD - 1-3s; systematic error", 4)],
       """(i) Day 6: the result (about 14.5 IU/L) is above the +3SD limit (13.7 IU/L) - violation of the 1-3s rule (a rejection rule; random error).
(ii) Days 8-15: all eight results (about 12.4 to 13.4 IU/L) lie above +1SD (11.9 IU/L) on the same side of the mean - violation of the 4-1s rule (systematic error - a shift upwards); several points are also beyond +2SD (1-2s warnings), and the results stay above the mean from day 8 to day 18, so the 10x rule is also broken by day 17.
(iii) Days 18-24: the results fall steadily from about 12.6 to 8.0 IU/L - a trend (drift) showing a developing systematic error; within it days 20-23 (and 24) are below -1SD (4-1s), days 22 and 23 are both below -2SD (2-2s), and day 24 is on or just below -3SD (1-3s)."""),
    it("3. List at least three causes of the above control rule violations and the ways of rectifying the errors caused.", 10,
       [("Random error (day 6) causes: pipetting/ sampling error, air bubble or clot in probe, wrong or badly reconstituted control, electrical fluctuation, transcription error - repeat with fresh control, check pipette/ probe", 3),
        ("Shift (days 8-15) causes: new reagent or calibrator lot, wrong calibration, change of operator/ technique, change in lamp or temperature - recalibrate, verify lot, retrain", 3),
        ("Trend (days 18-24) causes: deteriorating reagent or control (storage, evaporation, expiry), ageing lamp, dirty cuvettes, temperature drift - fresh reagent/ control, maintenance; general: stop reporting, rerun patient samples, document", 4)],
       """Causes and corrective actions:
1. Random error (1-3s on day 6). Causes: pipetting or sampling error, air bubble or fibrin clot in the sample probe, control not mixed or wrongly reconstituted, wrong control vial, electrical (power) fluctuation, transcription error. Rectify: reject the run and hold patient results; repeat with a freshly mixed control; check pipettes, probe and tubing; correct the cause and document it; if the repeat is within limits, run the patient samples.
2. Systematic shift (4-1s, days 8-15). Causes: change of reagent, calibrator or control lot without verification; wrong calibration or calibrator value; change of operator or technique; replacement of the lamp or a change in incubation temperature. Rectify: stop reporting, check lot numbers and set-up values, recalibrate with fresh calibrator, verify the new lot (or establish a new mean if it is a valid new lot), retrain staff, re-run controls, re-test affected patient samples.
3. Systematic trend/ drift (days 18-24, 4-1s, 2-2s, 1-3s). Causes: gradual deterioration of reagent or control material (wrong storage temperature, evaporation, light exposure, past stability or expiry), ageing photometer lamp, dirty cuvettes or flow cell, drifting incubator temperature, overdue maintenance. Rectify: replace with fresh reagent and new control vials stored at 2-8 °C, carry out maintenance (clean cuvettes, replace lamp, check temperature), recalibrate, confirm controls return to the target range, re-test patient samples run since the trend began and issue corrected reports.
In every case the violation, cause and action are written in the QC log and the LJ chart is reviewed daily so that shifts and trends are acted on early."""),
    it("4. Lyophilised human serum is the most recommended control material in Bhutan. State the reasons for choosing lyophilised human serum.", 10,
       [("Human matrix behaves like patient samples (commutable; same proteins, enzymes, viscosity) - same reactions and interferences", 3),
        ("Stable for a long time (1-2 years unopened at 2-8 °C) - one lot can be used for a long period, fewer new lot changes", 3),
        ("Easy to store and transport (no freezer or dry ice), suitable for district laboratories; cheaper than liquid controls; assayed values for many analytes; uniform vials (small vial-to-vial variation); screened for HBV, HCV, HIV", 4)],
       """Reasons for choosing lyophilised (freeze-dried) human serum as IQC material:
1. Same matrix as patient samples: it is human serum, so it contains the same proteins, enzymes, lipids and viscosity as patient specimens and reacts with reagents and analysers in the same way (commutable), so it reflects the real performance of the test.
2. Long stability: in the dried state it is stable for one to two years at 2-8 °C (unopened), so one lot can be used for a long time, giving a stable mean and SD and fewer lot changes.
3. Easy storage and transport: it needs only a refrigerator, not a deep freezer or dry ice, and can be sent to district and BHU laboratories without a strict cold chain.
4. Uniformity: the vials of one lot are homogeneous, so vial-to-vial variation is small.
5. Assayed values: the manufacturer provides target means and ranges for many analytes at several levels, which helps assess accuracy (bias) as well as precision.
6. Multi-analyte and economical: one vial serves many tests (biochemistry, enzymes), and lyophilised controls cost less than liquid ready-to-use ones.
7. Safety: it is screened and found non-reactive for HBsAg, anti-HCV and anti-HIV.
(Its drawbacks - reconstitution errors and short stability after reconstitution - are controlled by accurate pipetting with distilled water and following the insert.)"""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("""1. Describe the laboratory diagnosis of dengue haemorrhagic fever. The description should include:
(i) causative agents; (ii) pathogenesis; (iii) mode of transmission; (iv) specimens for diagnosis of dengue; (v) methods of diagnosis.""", 25,
       [("(i) Dengue virus, a flavivirus (family Flaviviridae), single-stranded positive-sense RNA, enveloped; four serotypes DENV-1 to 4", 4),
        ("(ii) Pathogenesis: virus replicates in dendritic cells/ monocytes; secondary infection with another serotype - antibody-dependent enhancement, cytokine release, endothelial dysfunction - plasma leakage (haemoconcentration, effusions, shock), thrombocytopenia and coagulopathy - bleeding; critical phase around defervescence (days 3-7)", 6),
        ("(iii) Transmission: bite of infected female Aedes aegypti (and Aedes albopictus) mosquitoes, day-biting, breed in clean stored water; man-mosquito-man cycle, extrinsic incubation 8-12 days; rarely transfusion, vertical", 4),
        ("(iv) Specimens: venous blood - serum (plain/ SST) for NS1, IgM/ IgG and RT-PCR; EDTA blood for CBC and haematocrit; paired sera; timing - days 1-5 NS1/ PCR, after day 5 IgM; transport at 2-8 °C", 5),
        ("(v) Methods: NS1 antigen (ELISA/ RDT), RT-PCR, virus isolation; IgM capture ELISA, IgG, rapid combo tests, IgM:IgG ratio for secondary infection, HI test; supportive - platelets ≤100 000/µL, rising haematocrit ≥20%, leucopenia, albumin, LFT, tourniquet test", 6)],
       """(i) Causative agent: dengue virus, an arbovirus of the genus Flavivirus (family Flaviviridae) - a small enveloped virus with single-stranded, positive-sense RNA. There are four serotypes (DENV-1, -2, -3 and -4); infection with one gives lifelong immunity to that serotype but only short cross-protection against the others.
(ii) Pathogenesis: after the mosquito bite the virus multiplies in skin dendritic cells, then in monocytes/ macrophages in lymph nodes, and spreads in the blood (viraemia, days 1-5 of fever). Severe dengue/ DHF is most common in a second infection with a different serotype: non-neutralising antibodies from the first infection bind the new virus and help it enter monocytes (antibody-dependent enhancement), giving higher viral load, T-cell activation and release of cytokines (TNF-α, IL-6 and others) and of NS1 antigen. These damage the vascular endothelium and glycocalyx, causing increased capillary permeability and plasma leakage (rising haematocrit, pleural effusion, ascites, hypotension and dengue shock syndrome), usually in the critical phase around defervescence (days 3-7). Bone marrow suppression and immune destruction cause thrombocytopenia, and with coagulopathy and vasculopathy they cause bleeding (gums, nose, skin, gut, urine) as in this patient.
(iii) Mode of transmission: bite of an infected female Aedes mosquito - mainly Aedes aegypti, also Aedes albopictus - which bites during the day and breeds in clean water collected in containers, tyres, flower pots and tanks. The cycle is human - mosquito - human; the mosquito becomes infective about 8-12 days after biting a viraemic person and stays infective for life (transovarial transmission also occurs). Rare routes: blood transfusion, organ transplant, needle-stick and mother to baby. Phuentsholing, on the southern border, is an endemic area.
(iv) Specimens: venous blood collected aseptically - serum (plain or gel tube) for NS1 antigen, antibody (IgM/ IgG) tests and RT-PCR/ virus isolation; EDTA blood for complete blood count, platelet count and haematocrit; paired (acute and convalescent) sera 10-14 days apart when needed; in fatal cases tissue (liver, spleen). Timing: during the first 5 days of fever (viraemic phase) - NS1 antigen and RT-PCR; from day 5 onwards - IgM (and IgG). Specimens are labelled, kept at 2-8 °C and sent quickly to the laboratory with a request form giving the date of onset; serum for PCR is frozen if delayed.
(v) Methods of diagnosis: (a) virus detection - NS1 antigen by ELISA or rapid test (days 1-5), RT-PCR/ real-time PCR (confirms and identifies the serotype), virus isolation in cell culture (mosquito C6/36 cells; reference laboratories). (b) Serology - IgM capture ELISA (positive from about day 5, lasts 2-3 months), IgG ELISA (high early IgG and IgM:IgG ratio below about 1.2 suggest secondary infection), rapid combination tests, haemagglutination inhibition, a fourfold rise in paired sera. (c) Supportive laboratory findings for DHF: leucopenia, thrombocytopenia (platelets ≤100 000/µL), haemoconcentration (rise in haematocrit of 20% or more), low albumin/ protein, raised AST and ALT, prolonged APTT, positive tourniquet test; imaging shows pleural effusion or ascites. Results are interpreted with the day of illness."""),
    it("2. Describe the test principle, procedure and interpretation of the rapid test kits currently used in Bhutan for dengue.", 15,
       [("Kit type: lateral flow immunochromatographic combination test - NS1 antigen and IgM/ IgG antibody (e.g. Dengue Duo), on serum, plasma or whole blood", 2),
        ("Principle NS1: sample NS1 binds gold-labelled anti-NS1 antibody, complex captured by anti-NS1 on the test line; IgM/ IgG: patient antibody binds gold-labelled dengue antigen and is captured by anti-human IgM and anti-human IgG lines; control line captures conjugate", 5),
        ("Procedure: kit and sample at room temperature, label, add stated volume of sample (and buffer for antibody side) to the wells, read at 15-20 minutes (not after the stated time), record and use IQC", 4),
        ("Interpretation: control line must appear (else invalid - repeat); NS1 positive - early acute infection; IgM positive - recent/ primary; IgM + IgG or IgG alone with high titre - secondary/ past infection; negative early may need repeat; confirm by ELISA/ PCR; cross-reactions", 4)],
       """Dengue rapid tests used in Bhutanese hospital laboratories are lateral flow immunochromatographic cassettes; the combination ("duo") type detects dengue NS1 antigen on one strip and IgM and IgG antibodies on another (e.g. SD Bioline Dengue Duo). Separate NS1 or IgM/IgG cassettes work the same way.
Principle: NS1 strip - the nitrocellulose membrane has anti-NS1 antibody fixed at the test line and a control antibody at the control line; the conjugate pad has anti-NS1 antibody labelled with colloidal gold. NS1 in the sample binds the gold conjugate, the complex moves along the membrane by capillary action and is captured at the test line, giving a red-purple line. IgM/IgG strip - recombinant dengue envelope antigen labelled with gold binds dengue antibodies in the sample; the complexes are captured by anti-human IgM (M line) and anti-human IgG (G line) fixed on the membrane. Excess conjugate is captured at the control (C) line, which shows that the test worked.
Procedure: bring the kit and the specimen (serum, plasma or whole blood) to room temperature; check the expiry date; label the cassette with the patient ID; with the dropper add the stated volume of sample to the NS1 well (about 100 µL) and to the antibody well (about 10 µL followed by the buffer drops); keep the cassette flat; read the result at 15-20 minutes, not after the time stated in the insert; record the result and run kit controls with each new lot.
Interpretation: a test is valid only when the control line appears - no control line means invalid, repeat with a new cassette. NS1 line present - dengue antigen detected, early acute infection (days 1-5). IgM line present - recent (primary) infection. IgM and IgG lines present - acute secondary infection (or recent infection). IgG alone - past infection or late secondary infection. All test lines absent - negative; early in illness a negative antibody test does not exclude dengue, so repeat after day 5 or test NS1/ PCR. Faint lines are read as positive. Rapid tests are screening tests: positives in doubtful cases and outbreaks are confirmed by NS1/IgM ELISA or RT-PCR at the reference laboratory, and false positives can occur from other flaviviruses (cross-reactivity) and rheumatoid factor."""),
    it("3. List the dengue preventive and precautionary messages you would like to spread to the people living in endemic areas and to travellers.", 10,
       [("Eliminate breeding sites: empty, cover and clean water containers weekly, dispose of tyres, cans and coconut shells, clean drains/ gutters, change flower-vase water; community clean-up, larvicides, fogging during outbreaks", 4),
        ("Personal protection: long sleeves and trousers, mosquito repellent (DEET etc.), window/ door screens, bed nets for daytime sleepers, especially at dawn and dusk; travellers protect themselves and check local outbreaks", 3),
        ("Seek care early for fever; danger signs (abdominal pain, vomiting, bleeding, breathlessness, lethargy); avoid aspirin/ NSAIDs - use paracetamol, drink fluids; patients use bed nets to prevent spread; report cases", 3)],
       """Messages for people in endemic areas (e.g. Phuentsholing, Samtse, Gelephu) and travellers:
1. Destroy mosquito breeding places: Aedes breeds in clean standing water. Empty, scrub and cover water drums, tanks and buckets at least once a week; change water in flower vases and pet bowls; remove or puncture old tyres, cans, bottles, coconut shells and plastic; keep roof gutters and drains clear; support community clean-up campaigns; use larvicides in stored water and fogging during outbreaks as advised by health workers.
2. Protect yourself from bites: Aedes bites mostly during the day (early morning and late afternoon). Wear long-sleeved shirts and long trousers; use mosquito repellents (DEET, picaridin) on exposed skin; fit screens on windows and doors; use mosquito coils or vaporisers; sleep under insecticide-treated bed nets, including children and anyone resting during the day.
3. Travellers to dengue areas: check outbreak news before travel, carry and use repellent, stay in screened or air-conditioned rooms, and watch for fever for two weeks after return, telling the doctor about the travel.
4. Seek care early: anyone with sudden high fever, headache, pain behind the eyes, muscle and joint pain or rash should visit the nearest health centre for a test. Danger signs needing immediate hospital care: severe abdominal pain, persistent vomiting, bleeding from gums or nose, blood in vomit, stool or urine, difficult breathing, restlessness or drowsiness, cold clammy skin.
5. Treatment at home: take paracetamol only - avoid aspirin, ibuprofen and other NSAIDs (they increase bleeding); drink plenty of fluids (ORS, juices, soups); rest; follow up for platelet counts as advised.
6. Prevent spread: a person with dengue should rest under a bed net so mosquitoes do not bite and carry the virus to others; report cases so the health team can act in the neighbourhood."""),
])
for q in Q:
    if q["key"] == "C1Q2": q["image"] = "/papers/me/tech3-mlt-2019-lj-chart.png"
PATTERN = STANDARD
