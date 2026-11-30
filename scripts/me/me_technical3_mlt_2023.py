"""ME Technical Paper III (Subject Specialisation Paper), Medical Laboratory Technology, BCSE 2023 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2025 MLT paper (the latest), so it is ADDED to the pattern.
Figures from the paper: short answer 3 (automated chemistry analyser, numbered parts) and Case II Q3 (Levey-Jennings chart).
The analyser's numbered parts are model-specific (Erba): an expert should check the part names. Case I prints Hb and some
units as 'mg/dl' and cell counts as '/L' - read as g/dL and x10^9/L, x10^12/L in the model answer.
Fixed: MCQ 7 option '107x' is 10^7 x.
Repeat (already in the bank; recorded as a 2023 appearance): MCQ 5 (kinetic method).
Replaced by new MCQs (marked new): 10 (wording unclear), 17 (options a and d both false), 23 (time limits differ by analyte),
26 (100 bacilli in 100 fields sits on the 1+/2+ boundary), 28 (several options defensible).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1"
GROUP_TAG = "mlt2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "medical-laboratory-technology"
ADDS_TO_PAPER = True  # 2025 is the latest MLT paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Medical Laboratory Technology"

MCQ = r"""[
{
"n": 1,
"stem": "In the clinical laboratory internal quality control system, the deviation of the laboratory results from IQC reference value is termed as",
"opts": [
"Accuracy",
"Precision",
"Bias",
"Target range"
]
},
{
"n": 2,
"stem": "The most correct cause of systemic errors from the following is",
"opts": [
"change in reagent and control lot.",
"inappropriate pipetting.",
"change in laboratory personnel.",
"expiring of reagents."
]
},
{
"n": 3,
"stem": "Which of the following is the most appropriate characteristic of lyophilized serum used as quality control material?",
"opts": [
"It is in liquid form which is ready made to be used.",
"It can be stored at room temperature.",
"It is stable for longer period at 2-8oC",
"Doesn’t affect by the light"
]
},
{
"n": 4,
"stem": "Setting the equipment to generate laboratory results in reportable range is termed as",
"opts": [
"Validation",
"Analysis",
"Measurement",
"Calibration"
]
},
{
"n": 5,
"stem": "Kinetic method of measurement involves",
"opts": [
"recording of absorbance at the certain interval of time during the chemical reactions.",
"recording of absorbance at the fixed time when the reaction is about to be completed.",
"recording of absorbance at the fixed time when the reaction is completed.",
"recording of absorbance at the beginning of the reaction."
]
},
{
"n": 6,
"stem": "The CORRECT statement of the Lambert-Beer’s Law is",
"opts": [
"Absorbance is indirectly proportional to the concentration of the solution in the cuvette.",
"Absorbance is indirectly proportional to the intensity of the monochromatic light striking the cuvette with solution.",
"Absorbance is directly proportional to the thickness of the cuvette.",
"Absorbance is indirectly proportional to the temperature of the solution."
]
},
{
"n": 7,
"stem": "The maximum magnification of electron microscope is",
"opts": [
"100x",
"1500x",
"400x",
"107x"
]
},
{
"n": 8,
"stem": "Breath analyzer is used to detect",
"opts": [
"H. pylori",
"E. coli",
"Entamoeba species",
"Shigella"
]
},
{
"n": 9,
"stem": "All the following tests indicate liver condition EXCEPT",
"opts": [
"ALT",
"Bilirubin",
"ALP",
"HbA1c"
]
},
{
"n": 10,
"stem": "Choose any of the following parameters which can be used to calculate SD in the Laboratory IQC.",
"opts": [
"Variance and mean",
"Median and variance",
"Standard deviation and the mean",
"Square root of Variance"
]
},
{
"n": 11,
"stem": "The sexual life cycle of the malaria parasites occurs in",
"opts": [
"female anopheles mosquito.",
"human host.",
"in the environment.",
"In all of the above"
]
},
{
"n": 12,
"stem": "Scientific name for whip worm is",
"opts": [
"Wuchereria bancrofti",
"Ascaris lubricoides",
"Ancylostoma duodenalae",
"Trichuris trichuria"
]
},
{
"n": 13,
"stem": "Beef tapeworm infection is caused by",
"opts": [
"Ascaris lubricoides",
"Ancylostoma duodenalae",
"Taenia sagginita",
"Tania solium"
]
},
{
"n": 14,
"stem": "The name of the parasite that causes kal-zar is known as",
"opts": [
"Plasmodium vivax",
"Trichomonas vaginalis",
"Leptospira",
"Leismania donavani"
]
},
{
"n": 15,
"stem": "Which of the following vector transmits Dengue?",
"opts": [
"Anopheles gambiae",
"Ochlerotatus triseriatus",
"Aedes aegypti",
"Cules spp"
]
},
{
"n": 16,
"stem": "Which of the following statements is considered a major incompatibility?",
"opts": [
"Transfuse PRBCs group B to group AB patients",
"Transfuse PRBCs group A to group B patients",
"Transfuse PRBCs group A to group AB patients",
"Transfuse PRBCs group O to group B patients"
]
},
{
"n": 17,
"stem": "All the following are correct for bilirubin EXCEPT",
"opts": [
"It is a yellow pigment produced by liver",
"It is increased in patients with liver diseases",
"It is measured using Jendrassic Groff Method",
"It is released by the breakdown of WBCs."
]
},
{
"n": 18,
"stem": "Molarity of the solution is defined as",
"opts": [
"the number of moles of a substance per liter of solution.",
"the number of moles of solute per kilogram of solvent.",
"number of grams of substance per liter of solution.",
"number of grams of solute per kilogram of solvent."
]
},
{
"n": 19,
"stem": "The purpose of EDTA in the blood collection is",
"opts": [
"to prevent clotting of blood in the vial.",
"to prevent bacterial action.",
"to prevent chemical reaction.",
"Plasmodium vivax."
]
},
{
"n": 20,
"stem": "What percent of formalin is used for preservation of tissue samples?",
"opts": [
"5%",
"10%",
"15%",
"20%"
]
},
{
"n": 21,
"stem": "Mounting fluid for skin scraping for fungal identification is",
"opts": [
"Lactophenol cotton blue",
"10% KOH solution",
"0.85% saline",
"None of the above"
]
},
{
"n": 22,
"stem": "Which of the following is an acid-fast bacterium?",
"opts": [
"Pseudomonas seruginosa",
"Escherichia coli",
"Mycobacterium tuberculosis",
"Cornybacterium diphtheria"
]
},
{
"n": 23,
"stem": "How long can you keep the serum sample at room temperature prior to testing for Biochemical markers?",
"opts": [
"Less than 1 hour",
"More than 1 hour",
"12 hours",
"Overnight"
]
},
{
"n": 24,
"stem": "Which of the following virus causes flu in Human being?",
"opts": [
"H5N1",
"H1N1",
"Influenza virus type B",
"All of the above"
]
},
{
"n": 25,
"stem": "The normal reference range of Hemoglobin in adult women is",
"opts": [
"10-11 g%",
"15-17 g%",
"9-11 g%",
"12-16 g%"
]
},
{
"n": 26,
"stem": "In TB microscopy 100 bacilli in 100 fields is graded as",
"opts": [
"3+",
"2+",
"1+",
"Scanty"
]
},
{
"n": 27,
"stem": "You are given 10ml stock solution of 20mg/mL. What would be the concentration of the solution if it is diluted to a final volume of 500 mL?",
"opts": [
"25mg/mL",
"2.0 mg/mL",
"2.5 mg/mL",
"0.4 mg/mL"
]
},
{
"n": 28,
"stem": "Internal quality control should be done",
"opts": [
"At regular intervals.",
"Whenever problems occur.",
"Anytime there is a chance, e.g. new equipment, reagent.",
"Before running the test."
]
},
{
"n": 29,
"stem": "How would you safely prepare 500 ML of 1.00 M H2SO4 solution from a 12.4 M H2SO4 stock solution?",
"opts": [
"Add 40.3 mL of 12.4 M H2SO4 to 500. mL of water.",
"Add 12.4 mL of 12.4 M H2SO4 to 500. mL of water.",
"Add 40.3 mL of 12.4 M H2SO4 to 459.7 mL of water.",
"Add 459.7 mL of water to 40.3 mL of 12.4 M H2SO4."
]
},
{
"n": 30,
"stem": "1000 micro-liter (uL) is equal to:",
"opts": [
"1000 ml",
"10 ml",
"1 ml",
"0.1 ml"
]
}
]"""
FIX = {7: {"opts": ["100x", "1500x", "400x", "10⁷ x"]},
       12: {"opts": ["Wuchereria bancrofti", "Ascaris lumbricoides", "Ancylostoma duodenale", "Trichuris trichiura"]},
       13: {"opts": ["Ascaris lumbricoides", "Ancylostoma duodenale", "Taenia saginata", "Taenia solium"]},
       14: {"stem": "The name of the parasite that causes kala-azar is", "opts": ["Plasmodium vivax", "Trichomonas vaginalis", "Leptospira", "Leishmania donovani"]},
       19: {"opts": ["to prevent clotting of blood in the vial.", "to prevent bacterial action.", "to prevent chemical reaction.", "to preserve glucose."]},
       22: {"opts": ["Pseudomonas aeruginosa", "Escherichia coli", "Mycobacterium tuberculosis", "Corynebacterium diphtheriae"]}}
KEY = {
    1: ("c", "Systematic deviation from the target value is bias."), 2: ("a", "A change of reagent or control lot causes systematic shift."), 3: ("c", "Lyophilised material is stable longer at 2-8 °C."),
    4: ("d", "Calibration."), 6: ("c", "A = εbc: absorbance is directly proportional to path length (and concentration)."),
    7: ("d", "Electron microscopes magnify up to about 10⁶-10⁷ times."), 8: ("a", "Urea breath test for H. pylori."), 9: ("d", "HbA1c is a diabetes marker."),
    11: ("a", "The sexual cycle (sporogony) occurs in the female Anopheles mosquito."), 12: ("d", "Trichuris trichiura."), 13: ("c", "Taenia saginata."), 14: ("d", "Leishmania donovani."),
    15: ("c", "Aedes aegypti."), 16: ("b", "Group A red cells to a group B patient (anti-A) is a major incompatibility."), 18: ("a", "Moles of solute per litre of solution."),
    19: ("a", "EDTA chelates calcium and prevents clotting."), 20: ("b", "10% formalin."), 21: ("b", "10% KOH clears keratin to show fungal elements."), 22: ("c", "Mycobacterium tuberculosis."),
    24: ("d", "H5N1, H1N1 and influenza B all cause flu."), 25: ("d", "About 12-16 g/dL in adult women."), 27: ("d", "C1V1 = C2V2: 20 × 10/500 = 0.4 mg/mL."),
    29: ("c", "Always add acid to water: 40.3 mL acid into about 459.7 mL water (then adjust to 500 mL)."), 30: ("c", "1000 µL = 1 mL."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "The standard deviation of a set of IQC results is calculated as", ["the square root of the variance", "the mean divided by the variance", "the range divided by 2", "the median minus the mean"], "a",
            "SD = √variance = √[Σ(x - x̄)²/(n - 1)]."),
    new_mcq(2, T, "Unconjugated bilirubin is conjugated with glucuronic acid mainly in the", ["liver", "spleen", "kidney", "bone marrow"], "a",
            "Hepatocytes conjugate bilirubin (UDP-glucuronyl transferase) so it can be excreted in bile."),
    new_mcq(3, T, "For glucose estimation, a blood sample that cannot be tested quickly should be collected in a tube containing", ["sodium fluoride (fluoride oxalate)", "EDTA only", "plain tube left at room temperature overnight", "heparin and left unseparated"], "a",
            "Fluoride inhibits glycolysis, preventing a falsely low glucose."),
    new_mcq(4, T, "In Ziehl-Neelsen staining, acid-fast bacilli appear", ["red/ pink on a blue background", "blue on a red background", "green on a black background", "colourless"], "a",
            "Carbol fuchsin is retained after acid-alcohol decolourisation; methylene blue counterstains the background."),
    new_mcq(5, T, "Internal quality control material should be run", ["with each analytical run/ batch of patient samples (at least daily)", "only when a problem is suspected", "once a year", "only by external agencies"], "a",
            "IQC is run with every run to verify the system before reporting patient results."),
    new_mcq(6, T, "In an end-point colorimetric method, absorbance is read", ["once, after the reaction has gone to completion", "repeatedly at fixed intervals during the reaction", "before adding reagent only", "at random times"], "a",
            "End-point methods read after completion; kinetic methods read at intervals during the reaction."),
    saq(1, T, "Name and describe the principle, procedures and interpretation of the staining technique for AFB bacilli. (5 marks)",
        [("Name: Ziehl-Neelsen (hot) staining (also auramine fluorescent)", 1), ("Principle: mycolic acid-rich cell wall retains carbol fuchsin (helped by heat) and resists decolourisation with acid-alcohol - acid fast", 1.5),
         ("Procedure: smear, air dry, heat fix; flood carbol fuchsin and heat to steaming 5 min; wash; decolourise 20-25% sulphuric acid/ acid alcohol; wash; counterstain methylene blue 1 min; wash, dry, oil immersion", 1.5), ("Interpretation: red rods on blue background = AFB positive; grading (scanty, 1+, 2+, 3+) per IUATLD/ WHO", 1)],
        "Ziehl-Neelsen (hot) staining. Principle: mycobacteria have a waxy, mycolic acid-rich cell wall; with heat, the primary stain carbol fuchsin penetrates and is retained even after strong decolourisation with acid (acid-fast), while other bacteria and cells lose it and take the counterstain. Procedure: make a thin smear of sputum, air dry and heat fix; flood with 1% carbol fuchsin and heat gently until steaming for about 5 minutes (do not boil); wash with water; decolourise with 20-25% sulphuric acid or 3% acid-alcohol until no more red colour runs; wash; counterstain with methylene blue for about 1 minute; wash, dry and examine under oil immersion (100x). Interpretation: acid-fast bacilli appear as red, slender, slightly curved rods on a blue background; report as negative or graded by number per field (scanty, 1+, 2+, 3+) according to WHO/ IUATLD guidelines."),
    saq(2, T, "List down the material requirements and procedures for blood specimen collection for biochemistry and hematology tests. Explain the precautions to be taken during blood collection and specimen processing to produce reliable results. (5 marks)",
        [("Materials: request form, gloves, tourniquet, alcohol swab, needles/ vacutainer holder or syringe, tubes (plain/ gel - biochemistry; EDTA - haematology; fluoride - glucose; citrate - coagulation), labels, cotton/ plaster, sharps box", 1.5),
         ("Procedure: identify patient, explain, position, apply tourniquet, select vein (median cubital), clean and dry, venepuncture, order of draw, release tourniquet, fill and mix tubes gently, apply pressure, label at bedside", 1.5), ("Precautions: correct ID/ labelling, fasting where needed, tourniquet <1 min, avoid haemolysis (gentle, right gauge), correct tube and fill volume/ mixing, order of draw, avoid IV arm, timely transport, centrifuge and separate promptly, storage temperature, biosafety", 2)],
        "Materials: request form, gloves, tourniquet, 70% alcohol swabs, needles with vacutainer holder or syringe, correct tubes - plain/ gel (red/ yellow) for biochemistry, EDTA (purple) for haematology, fluoride (grey) for glucose, citrate (blue) for coagulation - labels, cotton and plaster, sharps container. Procedure: verify the request and identify the patient (two identifiers), explain and get consent, check fasting status; position the arm, apply the tourniquet, select a vein (median cubital), clean and let dry; perform venepuncture; fill tubes in the correct order of draw; release the tourniquet within one minute; invert tubes gently to mix with additives; withdraw needle and apply pressure; dispose of sharps; label tubes at the bedside. Precautions: correct identification and labelling; tourniquet for less than one minute (avoid haemoconcentration); avoid haemolysis (suitable needle size, no forceful expulsion or shaking); correct tube, fill volume and mixing; avoid drawing from an arm with an IV drip; transport promptly; centrifuge and separate serum within the recommended time; store at the correct temperature; follow biosafety."),
    saq(3, T, "Name the important parts of Automated Chemistry analyzer shown in the diagram and explain the functions of each part. Write down at least 5 advantages of automation in the clinical laboratory. (5 marks)",
        [("Parts named with functions (from the figure): sample probe/ arm, reagent probe/ arm, reagent tray/ bottles (cooled), sample tray, reaction tray/ cuvette rotor, stirrer/ mixer, wash station, photometer/ light source, cover/ lid, wash solution bottle, power/ control buttons", 3), ("Advantages (any five): speed/ throughput, precision and accuracy, less reagent/ sample volume, reduced human error, walk-away time, standardisation, data management/ LIS link, safety, cost-effectiveness for large volumes", 2)],
        "Parts (numbered in the figure; names vary by model): sample probe/ arm - aspirates and dispenses sample; reagent probe/ arm - dispenses reagents; reagent tray/ compartment (refrigerated) - holds reagent bottles; sample tray - holds patient samples, calibrators and controls; reaction tray/ cuvette rotor - where sample and reagent react at controlled temperature; stirrer/ mixer - mixes the reaction; wash station and wash solution/ water bottles - clean probes and cuvettes; photometer with lamp - measures absorbance; cover/ lid - protects the mechanism; control panel/ power buttons - operation; computer/ software - programming and results. Advantages of automation: high speed and throughput, better precision and reproducibility, small sample and reagent volumes, fewer manual errors, walk-away time for staff, standardised procedures, direct data transfer to the laboratory information system, improved safety and lower cost per test at high volumes.", image="/papers/me/tech3-mlt-2023-analyser.png",
        issues=["The analyser's numbered parts are model-specific: an expert should check the part names against the figure."]),
    saq(4, T, "Match the test parameters in Column A to their correct options in Column B (write the number and corresponding letter). Column A: A. Male sex hormones; B. Uracil; C. T4; D. Albumin; E. Lipid panel; F. Alpha feto protein (AFP); G. CRP; H. PO2; I. ALT; J. GFR. Column B: i. Water soluble proteins; ii. Triglyceride; iii. Ribonucleic acid; iv. Testosterone; v. Tetra iodothyronine; vi. Deoxyribonucleic acid; vii. Estrogen; viii. Tumor marker; ix. Marker of infections; x. Blood gas; xi. Liver enzyme; xii. Kidney function test; xiii. Diabetic profile test; xiv. Cardiac marker; xv. Hormone. (5 marks)",
        [("A-iv, B-iii, C-v, D-i, E-ii (0.5 each)", 2.5), ("F-viii, G-ix, H-x, I-xi, J-xii (0.5 each)", 2.5)],
        "A - iv (testosterone); B - iii (ribonucleic acid); C - v (tetra-iodothyronine); D - i (water-soluble protein); E - ii (triglyceride); F - viii (tumour marker); G - ix (marker of infection/ inflammation - CRP); H - x (blood gas); I - xi (liver enzyme); J - xii (kidney function test)."),
]
C1 = """CASE I
55-year-old woman with type 1 diabetes first diagnosed at Jigme Dorji Wangchuck National Referral Hospital (JDWNRH) visits one of the district hospitals. She presents now with the following fresh symptoms with which she suffered since 10 days ago: frequent urge for urination; burning sensation during urination; lower abdominal pain; frequent headache and fever; weakness and loss of appetite.
Doctor's physical examination reveals anemia with blood pressure of 136/95 mmHg, and a regular pulse of 80 beats/min. There was no retinopathy, thyromegaly, hepatomegaly or splenomegaly. There is no clinical evidence of congestive heart failure or peripheral vascular diseases. Laboratory results:
Biochemistry: RBS 250 mg/dl; urea 14 mg/dl; creatinine 1.2 mg/dl; AST 50 IU/L; ALT 60 IU/L; total bilirubin 2.1 mg/dl.
Urine analysis: urine sugar 2+; albumin 3+; WBCs numerous; RBCs 5/hpf; nitrite test positive; casts 3-5/hpf; crystals 5/hpf.
Blood routine: WBC 10 x 10³/µL; RBC 6 x 10⁶/µL; Hb 7.5 (printed mg/dl); neutrophils 85%; lymphocytes 12%; eosinophils 3%."""
C2 = """CASE II
One of the district laboratory in-charges established his Internal Quality Control for glucose Level 1 using the control results for 15 consecutive days. Daily IQC results are plotted on an LJ chart and Westgard's multi-QC rules are used for detection of the errors.
Glucose control results (mg/dL), days 1-15: 79, 87, 88, 87, 87, 87, 90, 87, 83, 80, 83, 86, 78, 81, 78."""
Q += case("mlt2023", 1, T, C1, items=[
    ("1. List down all the abnormal tests results seen in biochemistry, urine microscopy and hematology.", 10,
     [("Biochemistry: RBS 250 (high), AST 50 and ALT 60 (mildly high), total bilirubin 2.1 (high), creatinine 1.2 (upper limit/ slightly high for a woman); urea normal", 3), ("Urine: glucose 2+, albumin/ protein 3+, numerous WBCs (pyuria), RBCs 5/hpf (haematuria), nitrite positive, casts 3-5/hpf, crystals", 4),
      ("Haematology: Hb 7.5 g/dL (low - anaemia), neutrophilia 85%, WBC upper normal/ borderline; RBC count 6 x 10⁶ inconsistent with low Hb (microcytosis or error - recheck)", 3)],
     "Biochemistry: random blood sugar 250 mg/dL (high); AST 50 IU/L and ALT 60 IU/L (mildly raised); total bilirubin 2.1 mg/dL (raised); creatinine 1.2 mg/dL (at or slightly above the upper limit for women); urea 14 mg/dL is normal. Urine: glucose 2+ (glycosuria), albumin 3+ (heavy proteinuria), numerous pus cells (pyuria), RBCs 5/hpf (microscopic haematuria), nitrite positive (bacteriuria), casts 3-5/hpf, crystals 5/hpf. Haematology: haemoglobin 7.5 g/dL (moderate-severe anaemia), neutrophils 85% (neutrophilia) with relative lymphopenia, total WBC 10 x 10³/µL at the upper limit; the RBC count of 6 x 10⁶/µL does not fit an Hb of 7.5 (suggests microcytosis or a reporting error and should be rechecked)."),
    ("2. State the reason and clinical significance of abnormal results given above.", 10,
     [("High glucose and glycosuria: poorly controlled diabetes (renal threshold exceeded), worsened by infection", 2), ("Proteinuria 3+: diabetic nephropathy and/ or infection; creatinine/ BP rise - kidney involvement", 2), ("Pyuria, nitrite positive, haematuria, casts (WBC casts - pyelonephritis): urinary tract infection by nitrate-reducing Gram-negative bacteria (E. coli)", 2),
      ("Neutrophilia: acute bacterial infection", 1), ("Raised AST/ ALT/ bilirubin: liver involvement - sepsis, haemolysis, fatty liver/ drugs - needs further tests", 1.5), ("Anaemia: chronic kidney disease (low erythropoietin), chronic disease, nutritional deficiency - needs work-up", 1.5)],
     "Raised blood glucose with glycosuria shows poorly controlled diabetes - glucose exceeds the renal threshold (about 180 mg/dL), and infection worsens control. Heavy proteinuria (3+) with borderline creatinine and raised diastolic BP suggests diabetic nephropathy, possibly aggravated by infection. Pyuria, positive nitrite (Gram-negative bacteria such as E. coli reduce nitrate to nitrite), microscopic haematuria and casts (WBC casts suggest upper tract involvement) indicate urinary tract infection, probably pyelonephritis given fever and headache. Neutrophilia reflects acute bacterial infection. Mildly raised AST, ALT and bilirubin suggest liver involvement - from sepsis, fatty liver in diabetes, drugs or haemolysis - needing further tests. Anaemia may be due to chronic kidney disease (reduced erythropoietin), chronic disease/ infection, or iron/ nutritional deficiency, and explains weakness."),
    ("3. What is the diagnosis for her fresh symptoms beside the diabetes what is the cause of her new diseases?", 10,
     [("Diagnosis: urinary tract infection - likely acute pyelonephritis (upper UTI) on diabetic nephropathy, with anaemia", 4), ("Cause: bacterial infection (E. coli most common; Klebsiella, Proteus) ascending from bladder; predisposed by hyperglycaemia/ glycosuria, impaired immunity, female sex, neurogenic bladder; confirm with urine culture and sensitivity", 6)],
     "Diagnosis: acute urinary tract infection, most likely acute pyelonephritis (dysuria, frequency, lower abdominal pain, fever, pyuria, nitrite, casts) in a woman with poorly controlled diabetes and diabetic nephropathy, with anaemia. Cause: bacteria ascending from the urethra and bladder to the kidney - most commonly Escherichia coli (also Klebsiella, Proteus, Enterococcus); diabetes predisposes because glucose in the urine supports bacterial growth, immunity is impaired and bladder emptying may be incomplete (autonomic neuropathy); women have a short urethra. Confirm with a mid-stream urine culture and antibiotic sensitivity and blood culture if febrile."),
    ("4. Does the patient need blood transfusion? If so, what is the next step for further investigation?", 10,
     [("Hb 7.5 g/dL, haemodynamically stable, no heart failure: transfusion not routinely needed (restrictive threshold ~7 g/dL) unless symptomatic/ bleeding; treat cause", 4), ("Investigations: peripheral smear and red cell indices (MCV, MCH), reticulocyte count, iron studies (ferritin), B12/ folate, renal function/ eGFR, haemolysis tests (LDH, indirect bilirubin), stool occult blood; if transfusion - blood group, antibody screen and cross-match", 6)],
     "At Hb 7.5 g/dL with stable vital signs and no heart failure or bleeding, transfusion is not essential - current restrictive practice transfuses mostly below 7 g/dL or if symptomatic (chest pain, breathlessness, haemodynamic instability). The priority is to find and treat the cause. Next investigations: repeat CBC with red cell indices (MCV, MCH, MCHC) and peripheral blood smear, reticulocyte count, iron studies (serum iron, ferritin, TIBC), vitamin B12 and folate, renal function and eGFR (anaemia of CKD), haemolysis screen (LDH, indirect bilirubin, haptoglobin) given raised bilirubin, and stool for occult blood. If transfusion becomes necessary: blood grouping, antibody screening and cross-match, then transfuse packed red cells slowly with monitoring."),
    ("5. What are your advices to recover from her recent infection and Diabetes?", 10,
     [("Infection: complete prescribed antibiotics (per culture), plenty of fluids, frequent and complete voiding, perineal hygiene (front to back), avoid holding urine, follow-up urine test", 4), ("Diabetes: adherence to insulin and glucose monitoring, diet, exercise, foot care, regular checks (HbA1c, kidney, eyes), BP control", 4), ("Anaemia/ kidney: iron-rich diet/ supplements as prescribed, avoid nephrotoxic drugs, follow-up", 2)],
     "Infection: take the full course of antibiotics chosen according to culture results; drink plenty of fluids; empty the bladder frequently and completely and do not hold urine; maintain perineal hygiene (wipe front to back) and wear clean cotton underwear; come back if fever, flank pain or vomiting persist; repeat urine examination after treatment. Diabetes: take insulin regularly with home glucose monitoring and correct injection technique; follow a diabetic diet (regular meals, less sugar and refined rice, more vegetables and fibre); regular physical activity once recovered; check HbA1c every 3 months, kidney function and urine albumin, eyes and feet regularly; control blood pressure (ACE inhibitor if prescribed for proteinuria); avoid NSAIDs and other drugs harmful to the kidney. Anaemia: iron-rich foods and supplements as prescribed, and follow-up of the anaemia work-up."),
])
Q += case("mlt2023", 2, T, C2, items=[
    ("1. Complete the table (Xi, Xi - X̄, (Xi - X̄)²) and calculate: a) Mean b) Standard Deviation (SD) c) Coefficient of variation (CV) d) Mean ± 3SD.", 20,
     [("Mean = ΣX/n = 1261/15 = 84.07 mg/dL", 4), ("Deviations and squared deviations tabulated; Σ(X - X̄)² = 224.93", 6), ("SD = √[Σ(X - X̄)²/(n - 1)] = √(224.93/14) = √16.07 = 4.01 mg/dL", 4),
      ("CV = SD/mean × 100 = 4.01/84.07 × 100 = 4.77%", 3), ("Mean ± 3SD = 84.07 ± 12.02 = 72.04 to 96.09 mg/dL", 3)],
     "Sum of results = 1261; mean X̄ = 1261/15 = 84.07 mg/dL. Deviations (X - X̄) for days 1-15: -5.07, 2.93, 3.93, 2.93, 2.93, 2.93, 5.93, 2.93, -1.07, -4.07, -1.07, 1.93, -6.07, -3.07, -6.07; squared: 25.67, 8.60, 15.47, 8.60, 8.60, 8.60, 35.20, 8.60, 1.14, 16.54, 1.14, 3.74, 36.80, 9.40, 36.80; Σ(X - X̄)² = 224.93. SD = √(224.93/(15 - 1)) = √16.07 = 4.01 mg/dL. CV = 4.01/84.07 × 100 = 4.77%. Mean ± 3SD = 84.07 ± 12.02, i.e. 72.04 to 96.09 mg/dL (± 2SD = 76.05 to 92.08; ± 1SD = 80.06 to 88.08)."),
    ("2. Define the following terms and terminologies of Laboratory QC system: a) Standard deviation (SD) b) Variance (V) c) Coefficient of variation (CV) d) Reference Range e) Internal Quality Control (IQC).", 20,
     [("a) SD: measure of dispersion/ spread of values around the mean (random error, imprecision), √variance", 4), ("b) Variance: mean of squared deviations from the mean (Σ(x - x̄)²/(n - 1)), SD²", 4), ("c) CV: SD expressed as % of mean (SD/mean × 100) - relative imprecision, compare methods/ levels", 4),
      ("d) Reference range: interval of values (usually central 95%, mean ± 2SD) found in a healthy reference population for a test", 4), ("e) IQC: daily procedures within the lab using control materials of known value run with patient samples to monitor precision/ accuracy and decide whether to accept or reject runs", 4)],
     "a) Standard deviation: a measure of how widely individual results are scattered around the mean; in QC it reflects random error (imprecision); SD = √variance. b) Variance: the average of the squared deviations of results from the mean, Σ(x - x̄)²/(n - 1); it is the square of the SD. c) Coefficient of variation: the SD expressed as a percentage of the mean (CV = SD/mean × 100); it shows relative imprecision and allows comparison between levels or methods. d) Reference range: the range of values (usually the central 95%, about mean ± 2SD) found for a test in a defined healthy reference population, used to interpret patient results. e) Internal quality control: the set of procedures carried out within the laboratory, using control materials of known concentration analysed with patient samples in every run and plotted on Levey-Jennings charts with Westgard rules, to detect errors and decide whether patient results can be released."),
    ("3. In the control chart shown, what are the control rule violations seen in the graph? For each rule violation, state the possible causes and suggest some corrective actions to be taken for each violation.", 10,
     [("Day 11 at/ beyond -3SD: 1-3s - random (or large systematic) error; causes - pipetting/ sample error, bubble, wrong control, instrument fault; action - reject run, recheck control/ fresh vial, inspect instrument, repeat", 4),
      ("Days 20-24 rising trend: values above +1SD (4-1s), consecutive above +2SD (2-2s), reaching +3SD (1-3s), trend across mean (10x/ 7T) - systematic error; causes - reagent deterioration/ new lot, calibration drift, lamp ageing, temperature, deteriorating control; action - stop reporting, recalibrate, new reagent/ control, maintenance, repeat patient samples", 6)],
     "Violations: (1) Day 11 - the result falls at/ beyond the -3SD limit: a 1-3s violation, usually random error (or a large error) - causes: pipetting or sampling error, air bubble, clot, wrong or mishandled control, instrument malfunction; action: reject the run, do not report patient results, check and repeat with a fresh control, check the instrument, then re-run patients. (2) Days 19-24 - a steady upward trend with consecutive results above +1SD (4-1s), two consecutive results beyond +2SD (2-2s) and finally reaching +3SD (1-3s): systematic error (shift/ trend) - causes: deteriorating reagent or a new reagent lot, calibration drift, ageing photometer lamp, temperature problems, evaporation or deterioration of the control material; actions: stop reporting, investigate - recalibrate, replace reagent/ control with new lot, perform maintenance (lamp, cuvettes, probes), verify with fresh controls, repeat affected patient samples, and document corrective action.", ),
])
for x in Q:
    if x.get("key") == "C2Q3":
        x["image"] = "/papers/me/tech3-mlt-2023-lj-chart.png"
PATTERN = STANDARD
