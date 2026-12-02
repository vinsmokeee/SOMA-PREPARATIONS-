"""ME Technical Paper III (Subject Specialisation Paper), Medical Laboratory Technology, BCSE 2018 - real paper (PDF sent by
the founder; exam held 7 October 2018). Standard pattern, the same as the 2025 MLT paper (the latest: 30 MCQs, 4 short
answers x 5, two 50-mark cases, answer one), so it is ADDED to the pattern.
Repeats (already in the bank; recorded as 2018 appearances, NOT loaded and not padded):
- MCQ 4 (definition of molality = MLT 2020 MCQ 17), 5 (sodium fluoride in the glucose (sugar) vial - live MCQ "Blood
  glucose samples are collected in tubes containing sodium fluoride because it"), 7 (pair of parameters to calculate CV =
  MLT 2024 MCQ, same options but the last), 10 (advantage of lyophilised serum as QC material = MLT 2023 MCQ, same
  options), 18 (which does not kill endospores = MLT 2019 MCQ, same options).
- Case I (IQC for glucose level I at JDWNRH, the same 12 control results 98 ... 86 and the L-J chart) = the live MLT
  "Case II: Internal quality control for glucose" (3 questions). The whole case is dropped, so this paper has Case II only.
  So Part I has 25 MCQs (17 real + 8 new).
Similar topics kept (not the same question): MCQ 19 replacement (Class I cabinet; live MCQs ask the Class III cabinet and
the cabinet that protects worker, environment and product), short answer 1 (Gram stain - live short answers ask AFB/
Ziehl-Neelsen staining), short answer 4 (blood collection in 15 steps - a live short answer asks material requirements,
procedure and precautions of blood specimen collection, and a live case asks the blood collection procedure in detail;
an expert may treat it as a repeat), Case II (laboratory diagnosis of pulmonary TB: the live short answers on ZN staining
overlap only with the sputum-microscopy questions).
Replaced by new MCQs (marked new): 2 (bilirubin INCORRECT statement: "produced by liver" (a) and "breakdown of WBCs" (d)
are both wrong - bilirubin is made from haem in the reticulo-endothelial system), 6 (1 ml micropipette to reconstitute 5 ml
QC serum: unclear which description is meant; option c is a Bhutan supply fact that could not be confirmed), 12 (normal
haemoglobin of adult men: reference ranges differ between textbooks, 13-17 or 14-18 g/dL; options overlap), 14 (45% of
blood volume: red cells (b) and formed elements (d) both fit, as WBCs and platelets are under 1%), 17 (RBC count at birth:
textbooks give 4-6.6 or 6-7 million/µL; a and d overlap), 19 (risk group 3: WHO Laboratory Biosafety Manual allows Class I
or Class II cabinets, Class III where needed - no single "must"), 24 (first IV transfusion to man: Jean-Baptiste Denys,
1667, used lamb's blood in his first transfusion and calf's blood later; the option mixes the two), 26 (most likely
transfusion-transmitted infection in Bhutan: no Bhutan donor-screening data found on the web, so the key could not be
confirmed).
Tidy-ups: MCQ 9 option c "Probably results will remain same at the ±2 SD" reworded as "The result will probably stay
outside the ±2 SD range" (same meaning, clearer); MCQ 11 stray colon removed; MCQ 21 "Chemoautroph" -> chemoautotroph;
MCQ 29 "Perioxisome" -> peroxisome.
Re-layout: Case II printed one 50-mark question with ten points; split into five questions of 10 marks (two points each,
shown as (i) and (ii)).
No figures (the only figure, the L-J chart, is in the repeated Case I).
Web check (founder rule, 1 Dec 2026): a search for Bhutan blood-donor TTI prevalence found no Bhutan data (results were
for Pakistan, Ethiopia, Malaysia), so MCQ 26 was replaced.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1"
GROUP_TAG = "mlt2018"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "medical-laboratory-technology"
ADDS_TO_PAPER = True  # 2025 is the latest MLT paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2018 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Medical Laboratory Technology"

MCQ = r"""[
{
"n": 1,
"stem": "All the following tests are advised for monitoring the patients with renal failure EXCEPT:",
"opts": [
"Urea/Creatinine",
"Electrolytes",
"Urine 24 hours",
"HbA1C"
]
},
{
"n": 2,
"stem": "Choose the INCORRECT statement about the bilirubin:",
"opts": [
"It is a yellow pigment produced by liver.",
"It is increased in patients with liver diseases.",
"It is measured using Jendrassic Groff Method.",
"It is released by the breakdown of WBCs."
]
},
{
"n": 3,
"stem": "HbA1C is called Glycated hemoglobin because:",
"opts": [
"Albumin is conjugated with hemoglobin.",
"Carbon dioxide is attached to hemoglobin.",
"1 molecule of Amino acid is attached to hemoglobin.",
"Glucose is attached with hemoglobin."
]
},
{
"n": 4,
"stem": "Molality of the solution is defined as:",
"opts": [
"The number of moles of a substance per liter of solution.",
"The number of moles of solute per kilogram of solvent.",
"Number of grams of substance per liter of solution.",
"Number of grams of solute per kilogram of solvent."
]
},
{
"n": 5,
"stem": "Function of sodium fluoride in sugar vial is:",
"opts": [
"to clot blood in the vial.",
"to prevent bacterial action.",
"to prevent chemical reaction.",
"to inhibit glycolytic enzyme to reduce glucose degradation."
]
},
{
"n": 6,
"stem": "Choose the most appropriate description of the 1 ml Micropipette to reconstitute 5 ml of lyophilized QC serum:",
"opts": [
"It is the most accurate instrument used for reconstitution.",
"It is useful in measuring large quantity of solutions and liquids.",
"Micropipette is available in capacity up to 5 ml in Bhutan.",
"It is not recommended for multiple dispensing due to possible volume errors."
]
},
{
"n": 7,
"stem": "Choose any pair of the following parameters which can be used to calculate CV:",
"opts": [
"Variance and mean",
"Median and variance",
"Standard deviation and the mean",
"Variance and reportable range"
]
},
{
"n": 8,
"stem": "Chemistry laboratory at JDWNRH uses two different quality control sera, Level I and Level II. If their instrument is working perfectly, and results are normally distributed, what is the percentage of probability that their control values will fall within ±2 SD:",
"opts": [
"68.2%",
"95.5%",
"99.7%",
"100%"
]
},
{
"n": 9,
"stem": "If the laboratory analyzers are wrongly calibrated due to electronic or reagent drift and the control is outside of ±2 SD range, what do you expect the result of an immediate repeat of the same control?",
"opts": [
"100% chances that the result will be corrected.",
"50% probability to get the results corrected",
"Probably results will remain same at the ±2 SD",
"All the above"
]
},
{
"n": 10,
"stem": "Lyophilized serum is advantageous as quality control material because",
"opts": [
"it is in liquid form which is ready made to be used.",
"it can be stored at room temperature.",
"it is stable for longer period at 2-8oC.",
"it is not effected by light."
]
},
{
"n": 11,
"stem": "Haemostatic Process includes:",
"opts": [
"Primary hemostasis:",
"Coagulation cascade",
"Fibrinolysis",
"All of the above"
]
},
{
"n": 12,
"stem": "Normal value of hemoglobin for adult male:",
"opts": [
"14-16g/dl",
"13-15 g/dl",
"14-15 g/dl",
"13-16 g/dl"
]
},
{
"n": 13,
"stem": "The average volume of blood in adult human is:",
"opts": [
"3 liters of blood",
"10 liters of blood",
"5 liters of blood",
"15 liters of blood"
]
},
{
"n": 14,
"stem": "45% of total blood volume is made up of:",
"opts": [
"Buffy coat",
"Red blood cell",
"Plasma",
"Formed elements"
]
},
{
"n": 15,
"stem": "More than 95% of plasma proteins are synthesized by :",
"opts": [
"Liver",
"Bone marrow",
"Kidney",
"Any organ"
]
},
{
"n": 16,
"stem": "The normal average life span of RBC is:",
"opts": [
"110 days",
"80 day",
"120 days",
"It depends on individual RBC"
]
},
{
"n": 17,
"stem": "Normal range of RBC count at birth is:",
"opts": [
"6-7 million/cumm",
"5-6 million/cumm",
"4.5-5.5 million/cumm",
"5-7 million/cumm"
]
},
{
"n": 18,
"stem": "Which of the following does not kill endospores?",
"opts": [
"Autoclave",
"Incineration",
"Hot air sterilization",
"Free flowing steam"
]
},
{
"n": 19,
"stem": "Which type of biological safety cabinet must be used when handling risk group-3 organisms?",
"opts": [
"Class I biological safety cabinet",
"Class III biological safety cabinet",
"Class II biological safety cabinet",
"Clean bench (Laminar flow)"
]
},
{
"n": 20,
"stem": "All of the following are true with regard to bacteria EXCEPT",
"opts": [
"They are single-celled or prokaryotes.",
"Most have a rigid cell wall made of cellulose.",
"They multiply by binary fission.",
"Many have flagella for movement."
]
},
{
"n": 21,
"stem": "Example of Chemoautroph bacteria is:",
"opts": [
"Thiobacillus",
"E.coli",
"Klebsiella pneumoniae",
"Staphylococcus aureus"
]
},
{
"n": 22,
"stem": "The usual infective stage of malaria to man is the",
"opts": [
"gametocytes",
"sporozoites",
"schizonts",
"merozoites"
]
},
{
"n": 23,
"stem": "Which of the following animals would be most likely to serve as a source of Taenia saginata in humans?",
"opts": [
"Cattle",
"Bear",
"Sheep",
"Deer"
]
},
{
"n": 24,
"stem": "The first IV transfusion was performed",
"opts": [
"by Galen in the 3rd century AD in a gladiator.",
"from Calf to Man by Denys in the 1660s.",
"in the battle of Gettysburg in the American Civil War by the Confederates.",
"in the first Battlefield transfusion in the Boulogne Casualty Station 1870 by the French."
]
},
{
"n": 25,
"stem": "Choose the correct properties of Cryo precipitate.",
"opts": [
"It is rich in Factor IX.",
"It is rich in Fibrinogen and Factor VIII.",
"It is a pasteurized product and not made from UK plasma.",
"It is the preferred treatment for coagulation factor deficiencies."
]
},
{
"n": 26,
"stem": "The most likely transfusion transmitted infection in Bhutan is:",
"opts": [
"HIV",
"Yersinia Enterocolitica",
"Hepatitis B",
"Hepatitis C"
]
},
{
"n": 27,
"stem": "The largest cells are typically found in which of the following?",
"opts": [
"Low grade Squamous intraepithelial lesion (LSIL)",
"High grade squamous intraepithelial lesion (HSIL)",
"Squamous cell carcinoma",
"Adenocarcinoma"
]
},
{
"n": 28,
"stem": "All of following features are helpful in diagnosing dysplasia EXCEPT",
"opts": [
"Prominent nucleolus",
"Nuclear enlargement",
"Nuclear hyperchromasia",
"Coarsening and clumping of chromatin"
]
},
{
"n": 29,
"stem": "Within the cell, DNA is found in the nucleus. Which of the other structures within the cell listed below normally contains DNA as well?",
"opts": [
"Perioxisome",
"Mitochondrion",
"Golgi apparatus",
"Smooth ER"
]
},
{
"n": 30,
"stem": "Steroid synthesis occurs within which of the following structure?",
"opts": [
"Peroxisome",
"Mitochondrion",
"Golgi apparatus",
"Smooth ER"
]
}
]
"""

FIX = {
    9: {"opts": ["100% chances that the result will be corrected.", "50% probability to get the results corrected.", "The result will probably stay outside the ±2 SD range.", "All the above"]},
    11: {"opts": ["Primary hemostasis", "Coagulation cascade", "Fibrinolysis", "All of the above"]},
    21: {"stem": "An example of a chemoautotrophic bacterium is:"},
    29: {"opts": ["Peroxisome", "Mitochondrion", "Golgi apparatus", "Smooth ER"]},
}
KEY = {
    1: ("d", "Renal failure is monitored with urea/ creatinine, electrolytes and 24-hour urine (creatinine clearance, protein); HbA1c monitors diabetic glucose control."),
    3: ("d", "HbA1c is formed by non-enzymatic attachment (glycation) of glucose to the N-terminal valine of the haemoglobin β-chain; it reflects mean glucose over about 2-3 months."),
    8: ("b", "In a normal (Gaussian) distribution about 95.5% (95.45%) of values lie within mean ± 2 SD (68.3% within ±1 SD, 99.7% within ±3 SD)."),
    9: ("c", "Wrong calibration or drift is a systematic error: repeating the same control gives the same biased result, so it stays outside ±2 SD until the cause is corrected (recalibration, new reagent)."),
    11: ("d", "Haemostasis has three parts: primary haemostasis (vessel constriction, platelet plug), secondary haemostasis (coagulation cascade, fibrin) and fibrinolysis (clot removal)."),
    13: ("c", "An adult has about 5 litres of blood (about 70 mL/kg body weight)."),
    15: ("a", "The liver makes albumin, fibrinogen, most globulins and most clotting factors - the great majority of plasma proteins (immunoglobulins are made by plasma cells)."),
    16: ("c", "Red cells live about 120 days before removal by macrophages of the spleen and liver."),
    20: ("b", "Bacterial cell walls are made of peptidoglycan (murein), not cellulose (cellulose is found in plant cell walls)."),
    21: ("a", "Thiobacillus obtains energy by oxidising inorganic sulphur compounds and fixes CO₂ - a chemolithoautotroph; E. coli, Klebsiella and S. aureus are chemoheterotrophs."),
    22: ("b", "The infective stage for man is the sporozoite, injected by the bite of an infected female Anopheles mosquito."),
    23: ("a", "Taenia saginata (beef tapeworm) is acquired by eating raw or undercooked beef containing cysticerci (Cysticercus bovis)."),
    25: ("b", "Cryoprecipitate is rich in fibrinogen, factor VIII, von Willebrand factor, factor XIII and fibronectin."),
    27: ("a", "LSIL cells are mature superficial/ intermediate squamous cells (with koilocytes) - the largest cells; HSIL cells are smaller, immature cells with a high N:C ratio."),
    28: ("a", "Dysplasia shows nuclear enlargement, hyperchromasia and coarse chromatin; nucleoli are usually inconspicuous - prominent nucleoli suggest invasive carcinoma or reactive/ repair changes."),
    29: ("b", "Mitochondria contain their own circular DNA (mtDNA)."),
    30: ("d", "Steroid hormones and other lipids are synthesised in the smooth endoplasmic reticulum (with some steps in mitochondria)."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "In the Jendrassik-Grof method for serum bilirubin, caffeine-benzoate is added to", ["accelerate the coupling of unconjugated bilirubin with diazotised sulphanilic acid", "stop the diazo reaction", "precipitate the serum proteins", "remove interference from haemoglobin"], "a",
            "Caffeine-benzoate acts as an accelerator: it releases unconjugated bilirubin from albumin so that it reacts with the diazo reagent, giving total bilirubin; without it only direct (conjugated) bilirubin reacts."),
    new_mcq(2, T, "To reconstitute a lyophilised control serum with exactly 5.0 mL of diluent, the most suitable device is", ["a 5 mL class A volumetric pipette", "a 10 mL measuring cylinder", "a Pasteur pipette", "a 10 mL beaker"], "a",
            "A class A volumetric (transfer) pipette delivers one fixed volume with the highest accuracy, which is needed for reconstituting control and calibrator material."),
    new_mcq(3, T, "According to WHO, anaemia in a non-pregnant adult woman is a haemoglobin concentration below", ["11 g/dL", "12 g/dL", "13 g/dL", "14 g/dL"], "b",
            "WHO cut-offs: non-pregnant women (15 years and over) < 12 g/dL; pregnant women < 11 g/dL; men < 13 g/dL."),
    new_mcq(4, T, "The haematocrit (packed cell volume) is the", ["percentage of the blood volume occupied by red cells", "number of red cells per microlitre of blood", "average volume of one red cell", "haemoglobin content of one red cell"], "a",
            "PCV/ haematocrit = volume of packed red cells as a percentage of whole blood (about 40-50% in men); MCV is the mean cell volume and MCH the mean cell haemoglobin."),
    new_mcq(5, T, "Reticulocytes are counted after staining blood with", ["new methylene blue (a supravital stain)", "Leishman stain", "Gram stain", "Ziehl-Neelsen stain"], "a",
            "Supravital stains (new methylene blue or brilliant cresyl blue) precipitate the residual ribosomal RNA of reticulocytes as a blue reticulum; the cells must be stained while still living."),
    new_mcq(6, T, "A Class I biological safety cabinet protects", ["the worker and the environment, but not the product (specimen)", "the product only", "the worker, the environment and the product", "neither the worker nor the product"], "a",
            "Room air flows in through the front opening and is HEPA-filtered before exhaust, so the operator and environment are protected, but unfiltered room air passes over the work (no product protection); Class II cabinets protect all three."),
    new_mcq(7, T, "The ABO blood group system was discovered in 1900-1901 by", ["Karl Landsteiner", "Alexander Fleming", "Louis Pasteur", "Robert Koch"], "a",
            "Karl Landsteiner described the A, B and O groups in 1900-1901 (Nobel Prize 1930), which made safe transfusion possible."),
    new_mcq(8, T, "WHO recommends that all donated blood be screened for HIV, hepatitis B, hepatitis C and syphilis. Which of the following is NOT one of these mandatory screening tests?", ["HIV-1/2", "Hepatitis B (HBsAg)", "Hepatitis C", "Cytomegalovirus"], "d",
            "The WHO minimum is screening for HIV, HBV, HCV and syphilis; CMV, malaria, HTLV and others are screened only for selected patients or where the infection is common."),
    saq(1, T, "Describe the principle, procedure and interpretation of the Gram stain technique. (5 marks)",
        [("Principle: differences in cell wall - Gram-positive thick peptidoglycan retains crystal violet-iodine complex after alcohol/ acetone decolorisation; Gram-negative thin peptidoglycan + outer lipid membrane loses it and takes the counterstain", 1.5),
         ("Procedure: smear, air dry, heat fix; crystal violet 1 min; wash; Gram's iodine (mordant) 1 min; wash", 1),
         ("Decolorise with acetone-alcohol a few seconds until no more colour runs; wash; counterstain safranin (or dilute carbol fuchsin) 30 s-1 min; wash, dry, oil immersion", 1.5),
         ("Interpretation: Gram-positive purple/ violet (e.g. Staphylococcus, Streptococcus); Gram-negative pink/ red (e.g. E. coli, Neisseria); report shape, arrangement, pus cells", 1)],
        """Principle: The Gram stain divides bacteria into two groups by their cell wall. All cells take up the primary stain crystal violet, which forms a large crystal violet-iodine complex with the mordant (Gram's iodine). On decolorisation with acetone or alcohol, Gram-positive bacteria, with a thick, highly cross-linked peptidoglycan layer that is dehydrated by the solvent, trap the complex and stay purple. Gram-negative bacteria have a thin peptidoglycan layer and an outer lipid membrane that the solvent dissolves, so the complex washes out; they are then stained by the red counterstain.
Procedure:
1. Make a thin smear of the specimen or colony on a clean slide; air dry and fix by passing through a flame (or methanol).
2. Cover with crystal violet for about 1 minute; rinse gently with water.
3. Cover with Gram's iodine for about 1 minute; rinse.
4. Decolorise with acetone-alcohol (or 95% alcohol) for a few seconds until no more violet colour runs off; rinse immediately with water.
5. Counterstain with safranin (or dilute carbol fuchsin/ neutral red) for 30 seconds to 1 minute; rinse, blot or air dry.
6. Examine under the oil-immersion objective (100x).
Interpretation: Gram-positive organisms appear dark purple/ violet (e.g. Staphylococcus, Streptococcus, Bacillus, Clostridium); Gram-negative organisms appear pink/ red (e.g. E. coli, Klebsiella, Neisseria, Pseudomonas). The report gives the Gram reaction, shape (cocci, bacilli), arrangement (clusters, chains, pairs) and the presence of pus cells and epithelial cells. Errors: over-decolorisation makes Gram-positive cells look negative; old cultures and thick smears give false results."""),
    saq(2, T, "Define coagulation and draw a flow diagram of the coagulation cascade. (5 marks)",
        [("Definition: process by which liquid blood is changed into a gel (clot) - a cascade of clotting factor activations ending in thrombin converting fibrinogen into a stable fibrin mesh", 1),
         ("Intrinsic (contact) pathway: XII → XIIa → XI → XIa → IX → IXa (+ VIIIa, Ca²⁺, phospholipid) activates X", 1.25),
         ("Extrinsic pathway: tissue factor (III) + VII → TF-VIIa (+ Ca²⁺) activates X (and IX)", 1),
         ("Common pathway: X → Xa (+ Va, Ca²⁺, phospholipid = prothrombinase) → prothrombin (II) → thrombin (IIa) → fibrinogen (I) → fibrin → stabilised by XIIIa; tests: PT (extrinsic/ common), APTT (intrinsic/ common)", 1.75)],
        """Coagulation is the process by which blood changes from a liquid to a gel (a clot) to stop bleeding. It is a cascade of enzyme reactions in which inactive clotting factors are activated in turn, ending with thrombin converting soluble fibrinogen into an insoluble fibrin mesh that stabilises the platelet plug.
Flow diagram of the coagulation cascade (classical model):
Intrinsic (contact) pathway: contact with collagen/ negatively charged surface → Factor XII → XIIa → Factor XI → XIa → Factor IX → IXa; IXa + VIIIa + Ca²⁺ + phospholipid (tenase) → activates Factor X.
Extrinsic (tissue factor) pathway: tissue injury → tissue factor (Factor III) + Factor VII → TF-VIIa (+ Ca²⁺) → activates Factor X (and also IX).
Common pathway: Factor X → Xa; Xa + Va + Ca²⁺ + phospholipid (prothrombinase) → prothrombin (Factor II) → thrombin (IIa); thrombin → fibrinogen (Factor I) → fibrin monomers → fibrin polymer; Factor XIII → XIIIa (activated by thrombin) cross-links fibrin → stable clot.
Thrombin also feeds back to activate V, VIII, XI and platelets. Calcium (Factor IV) is needed at several steps. Laboratory tests: PT tests the extrinsic and common pathways; APTT tests the intrinsic and common pathways; the clot is later removed by fibrinolysis (plasmin)."""),
    saq(3, T, "Draw a flow chart to show the steps of blood processing for transfusion. (5 marks)",
        [("Donor selection and collection: registration, medical screening, haemoglobin check; aseptic venepuncture into a blood bag with anticoagulant (CPDA-1/ CPD-SAGM); samples in pilot tubes", 1),
         ("Testing: ABO and Rh(D) grouping, antibody screening; TTI screening - HIV, HBsAg, HCV, syphilis (malaria where needed); quarantine until results", 1.5),
         ("Component separation by centrifugation: packed red cells, platelet concentrate, fresh frozen plasma, cryoprecipitate", 1),
         ("Labelling and storage: red cells 2-6 °C (35-42 days), platelets 20-24 °C with agitation (5 days), FFP ≤ -25 °C; positive units discarded", 1),
         ("Issue: request, patient sample, grouping and cross-match (compatibility test), issue and bedside check", 0.5)],
        """Flow chart of blood processing:
Donor registration and selection (questionnaire, medical check, weight, haemoglobin, blood pressure)
↓
Blood collection - aseptic venepuncture into a sterile blood bag containing anticoagulant-preservative (CPDA-1, or CPD with SAGM additive); pilot samples taken for testing; bag labelled with a unique number
↓
Transport to the blood bank (at the right temperature) and quarantine storage
↓
Laboratory testing - ABO and Rh(D) grouping, red-cell antibody screening; screening for transfusion-transmissible infections: HIV, hepatitis B (HBsAg), hepatitis C and syphilis (malaria where relevant)
↓
Component preparation - centrifugation of whole blood within the set time, separation into packed red cells, platelet concentrate and fresh frozen plasma (cryoprecipitate from thawed FFP)
↓
Release - units with non-reactive tests labelled and released; reactive units discarded safely (and donor counselled/ referred)
↓
Storage - whole blood/ red cells 2-6 °C (35 days CPDA-1, 42 days SAGM); platelets 20-24 °C with continuous agitation (up to 5 days); FFP and cryoprecipitate at -25 °C or colder
↓
Request from ward → patient sample → grouping, antibody screen and cross-match (compatibility testing)
↓
Issue of compatible unit → bedside identity check → transfusion and monitoring for reactions."""),
    saq(4, T, "Describe the blood collection (venepuncture) procedure, breaking it down into 15 steps. (5 marks)",
        [("Preparation: check request form; assemble materials (tubes in correct order, needle/ vacutainer, tourniquet, swabs, gloves, sharps box); hand hygiene and gloves", 1),
         ("Identify patient (two identifiers), explain procedure, consent, check fasting/ allergy; position patient", 1),
         ("Select vein (median cubital), apply tourniquet 7-10 cm above (< 1 min), clean with 70% alcohol and let dry", 1),
         ("Anchor vein, insert needle bevel up at 15-30°, fill tubes in correct order of draw, invert gently, release tourniquet before removing needle", 1),
         ("Apply pressure with gauze, dispose needle in sharps box, label tubes at bedside, check patient, remove gloves/ hand hygiene, send samples with form promptly", 1)],
        """Venepuncture in 15 steps:
1. Check the request form: patient details, tests requested and any special requirements (fasting, timing).
2. Assemble the materials: correct tubes (by order of draw), needle and holder (or syringe), tourniquet, 70% alcohol swabs, gauze/ cotton, plaster, gloves, labels and a sharps container.
3. Perform hand hygiene and put on gloves.
4. Greet and identify the patient with at least two identifiers (name and date of birth/ hospital number) and match them with the form.
5. Explain the procedure and obtain consent; check fasting status, allergies (latex, alcohol) and history of fainting.
6. Position the patient comfortably, arm extended and supported.
7. Apply the tourniquet 7-10 cm above the puncture site and ask the patient to make a fist (do not pump).
8. Select a suitable vein, usually the median cubital vein in the antecubital fossa, by palpation.
9. Clean the site with 70% alcohol in a circular motion and let it air dry; do not touch it again.
10. Anchor the vein by pulling the skin taut below the site with the thumb.
11. Insert the needle, bevel up, at an angle of 15-30° in one smooth movement.
12. Fill the tubes in the correct order of draw (blood culture, citrate, plain/ serum, heparin, EDTA, fluoride), gently inverting each tube the correct number of times; release the tourniquet as soon as blood flows (within 1 minute).
13. Place gauze over the site, withdraw the needle and apply pressure (arm straight, not bent) for 2-3 minutes; apply a plaster.
14. Dispose of the needle immediately in the sharps container (no recapping) and label each tube at the bedside with patient details, date, time and collector's initials.
15. Check the patient is well, remove gloves, perform hand hygiene, and send the samples with the request form to the laboratory promptly in the right conditions."""),
]

C2 = """Case II
A 25-year-old man visited Jigme Dorji Wangchuck National Referral Hospital (JDWNRH) with the following complaints:
- coughing that lasted about 2 weeks;
- coughing up blood;
- chest pain, or pain with breathing or coughing;
- unintentional weight loss and loss of appetite;
- fatigue, fever and night sweats with chills.
The doctor suspected pulmonary tuberculosis and advised the patient to give sputum for examination. The patient is received at your laboratory unit. Describe the laboratory diagnosis of pulmonary tuberculosis."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("""1. Describe:
(i) the causative agent;
(ii) the mode of transmission.""", 10,
       [("(i) Mycobacterium tuberculosis (M. tuberculosis complex, also M. bovis, M. africanum); slender, slightly curved, non-motile, non-spore-forming, acid-fast bacillus", 3),
        ("(i) Cell wall rich in mycolic acids (acid-fast, resists drying and disinfectants); obligate aerobe; slow growing (generation time 15-20 h; colonies in 3-8 weeks on LJ medium)", 2),
        ("(ii) Airborne - droplet nuclei from coughing, sneezing, talking by a person with infectious (smear-positive) pulmonary TB, inhaled into the alveoli", 3),
        ("(ii) Risk: close/ prolonged contact, crowded, poorly ventilated rooms, HIV, diabetes, malnutrition; M. bovis by unpasteurised milk (rare); extrapulmonary TB not usually infectious", 2)],
       """(i) Causative agent: pulmonary tuberculosis is caused by Mycobacterium tuberculosis, a member of the M. tuberculosis complex (which also includes M. bovis and M. africanum). It is a slender, straight or slightly curved, non-motile, non-spore-forming, non-capsulated bacillus (about 1-4 µm long). Its cell wall is rich in lipids, especially mycolic acids, which make it acid-fast (it resists decolorisation by acid after staining with hot carbol fuchsin), resistant to drying and many disinfectants, and poorly stained by Gram stain. It is an obligate aerobe and grows very slowly (generation time about 15-20 hours), so colonies appear on Löwenstein-Jensen medium only after 3-8 weeks.
(ii) Mode of transmission: mainly airborne. A person with active pulmonary TB, especially sputum smear-positive, releases droplet nuclei (1-5 µm) when coughing, sneezing, talking or singing; these stay suspended in the air for hours and are inhaled into the alveoli of contacts. The risk is highest with close, prolonged contact in crowded, poorly ventilated rooms, and in people with weak immunity (HIV, diabetes, malnutrition, smoking, alcohol use). M. bovis can be transmitted by drinking unpasteurised milk. TB is not spread by sharing utensils or by touch; extrapulmonary TB is usually not infectious."""),
    it("""2. Describe:
(i) the specimen;
(ii) specimen collection.""", 10,
       [("(i) Sputum (not saliva): mucopurulent/ purulent, 3-5 mL; two specimens (spot + early morning, or two spot specimens 1 hour apart); other specimens if no sputum - induced sputum, gastric aspirate (children), BAL", 4),
        ("(ii) Sterile, wide-mouthed, leak-proof, screw-capped, labelled container; explain to patient; rinse mouth with water; collect in open air/ ventilated sputum area away from others", 3),
        ("(ii) Deep breaths and deep cough from the chest; close lid tightly; check quality and volume; fill request form; transport promptly (refrigerate 2-8 °C if delayed; triple packing for referral)", 3)],
       """(i) Specimen: sputum - material coughed up from deep in the lungs, not saliva or nasal secretion. A good specimen is mucoid or mucopurulent, sometimes blood-stained, and 3-5 mL in volume. For diagnosis two sputum specimens are examined - a spot specimen at the first visit and an early-morning specimen the next day, or two spot specimens collected about one hour apart on the same day, as national guidelines allow. Where the patient cannot produce sputum: induced sputum (hypertonic saline nebulisation), gastric aspirate or lavage (children), bronchoalveolar lavage or bronchial washings.
(ii) Specimen collection:
1. Give the patient a clean, sterile, wide-mouthed, leak-proof, screw-capped plastic container labelled on the body (not the lid) with name, ID and date.
2. Explain the procedure: rinse the mouth with plain water (no food, toothpaste or mouthwash just before).
3. Collect in the open air or a well-ventilated sputum-collection area, away from other people (never in the laboratory or a small room).
4. Take two or three deep breaths, hold, then cough deeply from the chest and spit the sputum into the container without soiling the outside.
5. Close the lid tightly; the health worker checks the volume and quality (repeat if only saliva).
6. Fill the request form (patient details, diagnosis or follow-up, specimen number).
7. Send to the laboratory as soon as possible; if delayed, keep at 2-8 °C away from sunlight; for referral to a culture/ molecular laboratory pack in triple packaging with a cold box."""),
    it("""3. Describe:
(i) the methods of diagnosis;
(ii) the materials and reagents needed for sputum smear microscopy.""", 10,
       [("(i) Smear microscopy - Ziehl-Neelsen (light) and auramine/ LED fluorescence microscopy", 1.5),
        ("(i) Rapid molecular tests - Xpert MTB/RIF (Ultra), Truenat, LAMP, line probe assays; culture on LJ (solid) or MGIT (liquid) medium with drug susceptibility testing; supporting - chest X-ray, histopathology, LF-LAM in HIV, TST/ IGRA (infection only)", 3.5),
        ("(ii) Materials: new clean grease-free slides, applicator sticks/ wire loop, diamond marker, slide rack, staining rack, spirit lamp/ burner, forceps, timer, wash bottle, filter paper, sputum container, gloves, N95 masks, discard jar with disinfectant, microscope with 100x oil objective, immersion oil, register", 2.5),
        ("(ii) Reagents (ZN): 1% carbol fuchsin, 25% sulphuric acid (or 3% acid alcohol) decolouriser, 0.1% methylene blue counterstain; 5% phenol/ hypochlorite disinfectant; (FM: auramine O, acid alcohol, potassium permanganate)", 2.5)],
       """(i) Methods of diagnosis of pulmonary TB:
1. Sputum smear microscopy - Ziehl-Neelsen staining with light microscopy, or auramine staining with (LED) fluorescence microscopy, to detect acid-fast bacilli (AFB); cheap and rapid but needs about 5,000-10,000 bacilli/ mL.
2. Rapid molecular tests (WHO-recommended initial tests) - Xpert MTB/RIF or Xpert MTB/RIF Ultra (cartridge-based PCR detecting M. tuberculosis and rifampicin resistance in about 2 hours), Truenat MTB/ MTB-RIF, TB-LAMP.
3. Culture - solid Löwenstein-Jensen medium (3-8 weeks) or liquid culture (MGIT 960, about 1-6 weeks) - the reference standard, more sensitive than smear, and needed for drug susceptibility testing and follow-up.
4. Line probe assays and phenotypic drug susceptibility testing for drug-resistant TB.
5. Supporting methods - chest X-ray, histopathology of biopsies (caseating granulomas), urine LF-LAM in people with advanced HIV; tuberculin skin test and interferon-gamma release assays show infection but cannot diagnose active disease.
(ii) Materials and reagents for ZN sputum smear microscopy:
Materials: new, clean, grease-free glass slides (frosted end); diamond pencil or marker; applicator sticks (or wire loops); slide rack and staining rack over a sink; spirit lamp or Bunsen burner; forceps; timer; wash bottle with clean water; filter paper or funnel; discard container with disinfectant (5% phenol or 0.5-1% hypochlorite); gloves, N95 respirator and lab coat; a binocular microscope with 100x oil-immersion objective; immersion oil; lens paper; slide box; laboratory register and report forms.
Reagents: 1% (or 0.3%) carbol fuchsin (basic fuchsin in phenol and alcohol) - primary stain; 25% sulphuric acid (or 3% hydrochloric acid in alcohol) - decolourising agent; 0.1% methylene blue - counterstain. (For fluorescence microscopy: 0.1% auramine O, 0.5% acid alcohol, 0.5% potassium permanganate.)"""),
    it("""4. Describe:
(i) the procedure for sputum smear microscopy (Ziehl-Neelsen);
(ii) the examination of the slides.""", 10,
       [("(i) Label slide; pick the purulent part with a stick, spread an even oval smear about 2 x 3 cm; air dry 15-30 min; heat fix (pass 2-3 times through flame); work in a well-ventilated area/ biosafety cabinet", 2),
        ("(i) Flood with 1% carbol fuchsin, heat gently until steam rises (do not boil/ dry), leave 5 min; rinse", 1.5),
        ("(i) Decolourise with 25% H₂SO₄ (or 3% acid alcohol) 2-3 min until pale pink; rinse; counterstain with 0.1% methylene blue 30-60 s; rinse, air dry (no blotting)", 1.5),
        ("(ii) Oil immersion (100x objective, 1000x); scan systematically along the length of the smear; examine at least 100 fields (about one length) before reporting negative; count AFB", 3),
        ("(ii) AFB: red, slender, slightly curved rods, single, pairs or clumps, on a blue background of pus cells/ debris; check quality of smear and stain; record results in register; quality assurance (rechecking)", 2)],
       """(i) Procedure (Ziehl-Neelsen hot method):
1. Label a new clean slide with the laboratory serial number.
2. Using an applicator stick, pick the thickest, purulent part of the sputum and spread it evenly in an oval smear about 2 x 3 cm in the centre of the slide (not too thick: newsprint should be just readable through it). Discard the stick in disinfectant.
3. Air dry for 15-30 minutes (never heat to dry), then heat fix by passing the slide 2-3 times through the flame, smear side up.
4. Place slides on the staining rack, flood with 1% carbol fuchsin and heat gently from below until steam rises (do not boil or let it dry); leave for 5 minutes, re-flooding if needed.
5. Rinse gently with clean water.
6. Decolourise with 25% sulphuric acid (or 3% acid alcohol) for 2-3 minutes until the smear is pale pink; rinse well.
7. Counterstain with 0.1% methylene blue for 30-60 seconds; rinse and let the slide air dry in a rack (do not blot).
Biosafety: smears are prepared in a well-ventilated area or biosafety cabinet, wearing gloves and a respirator, with all waste disinfected or autoclaved.
(ii) Examination of slides:
1. Place a drop of immersion oil on the smear (without touching the dropper to the slide) and examine with the 100x oil-immersion objective (1000x magnification).
2. Scan systematically along the long axis of the smear, field by field; examine at least 100 fields (about one length of a 2 cm smear) before reporting a smear negative, and count the AFB seen.
3. AFB appear as bright red, slender, straight or slightly curved rods, sometimes beaded, single, in pairs or small clumps, against a blue background of pus cells, epithelial cells and other bacteria.
4. Clean the oil objective between slides (to avoid carry-over of AFB), record results in the laboratory register, and keep slides for external quality assessment (blinded rechecking)."""),
    it("""5. Describe:
(i) the interpretation (grading) of the results;
(ii) other methods for confirmation of TB and MDR-TB.""", 10,
       [("(i) WHO/ IUATLD grading (ZN, 1000x): no AFB in 100 fields = negative; 1-9 AFB in 100 fields = scanty (record the number); 10-99 AFB in 100 fields = 1+; 1-10 AFB per field (at least 50 fields) = 2+; more than 10 AFB per field (at least 20 fields) = 3+", 3),
        ("(i) Positive patient: at least one positive smear (per national guideline); a negative smear does not rule out TB - send for Xpert/ culture; follow-up smears at end of intensive phase and treatment", 2),
        ("(ii) TB confirmation: Xpert MTB/RIF (Ultra)/ Truenat, culture on LJ or MGIT with identification (MPT64 antigen test), LAMP, histopathology", 2),
        ("(ii) MDR-TB (resistance to at least isoniazid and rifampicin): Xpert MTB/RIF (rpoB, rifampicin), Xpert MTB/XDR, first-line LPA (MTBDRplus - rpoB, katG, inhA) and second-line LPA (MTBDRsl), phenotypic DST on culture (MGIT/ LJ), sequencing", 3)],
       """(i) Interpretation - WHO/ IUATLD grading of ZN smears examined at 1000x:
- No AFB in at least 100 fields: negative (no AFB seen).
- 1-9 AFB in 100 fields: scanty - report the exact number (e.g. "scanty 4").
- 10-99 AFB in 100 fields: positive 1+.
- 1-10 AFB per field (in at least 50 fields): positive 2+.
- More than 10 AFB per field (in at least 20 fields): positive 3+.
A patient with at least one positive smear is a bacteriologically confirmed pulmonary TB case (per the national TB programme guideline) and is started on treatment. A negative smear does not exclude TB, because microscopy needs many bacilli: smear-negative patients with symptoms are tested with Xpert MTB/RIF or culture and assessed clinically/ by chest X-ray. The grade gives an idea of infectiousness, and smears are repeated during treatment (end of the intensive phase and end of treatment) to monitor response.
(ii) Other methods for confirmation of TB and MDR-TB:
TB confirmation: Xpert MTB/RIF or Xpert Ultra (and Truenat) - nucleic-acid amplification detecting M. tuberculosis complex DNA; TB-LAMP; culture on Löwenstein-Jensen (solid) or MGIT (liquid) medium with identification of the isolate (e.g. MPT64 antigen test, biochemical tests) - the gold standard; histopathology of tissue; LF-LAM urine test in advanced HIV.
MDR-TB (resistance to at least isoniazid and rifampicin) and other drug resistance: Xpert MTB/RIF/ Ultra detects rifampicin resistance (rpoB mutations) - a marker of MDR-TB; Xpert MTB/XDR (isoniazid, fluoroquinolones, ethionamide, amikacin); first-line line probe assay (GenoType MTBDRplus: rpoB, katG and inhA mutations - rifampicin and isoniazid) and second-line LPA (MTBDRsl: fluoroquinolones and second-line injectables); phenotypic drug susceptibility testing on cultures (MGIT 960 or LJ proportion method), which also confirms XDR-TB; targeted or whole-genome sequencing in reference laboratories."""),
])
PATTERN = STANDARD
