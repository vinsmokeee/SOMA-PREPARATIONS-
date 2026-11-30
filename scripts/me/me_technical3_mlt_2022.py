"""ME Technical Paper III (Subject Specialisation Paper), Medical Laboratory Technology, BCSE 2022 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2025 MLT paper (the latest), so it is ADDED to the pattern (30 MCQ, 4 short answers x 5,
two 50-mark cases, answer one). Section A already matches the latest layout.
Fixed: MCQ 27 was printed with only three options (a-c); a fourth wrong order was added as d) so it can be loaded
(the correct answer c is the printed one). MCQ 3 and 16 option spelling/ ion symbols tidied.
Short answer 3 printed ten tests a)-j) with no part marks: kept as one 5-mark question (0.5 per test).
Repeats (already in the bank; recorded as 2022 appearances, NOT loaded and not padded): MCQ 7 (= 2025 MCQ, sterilisation
of glassware), MCQ 22 (= 2025 MCQ, causes of systematic error EXCEPT), Case II Q2 (= 2023 Case II Q3, the same
Levey-Jennings chart and wording), Case II Q3 (= 2025 Case II Q3 + Q4, Gaussian properties and the four
accuracy/ precision curves). Part I therefore has 28 MCQs (20 real + 8 new).
Re-layout: with Case II Q2 and Q3 dropped as repeats, Case II Q1 (IQC table and calculations, printed 20 marks) is
re-marked to 50 so the case still totals 50; its five calculations are sub-parts (i)-(v).
Replaced by new MCQs (marked new): 4 (most common pipette - volumetric and micropipette both defensible), 8 (cell counter
principle - options a and d both describe it), 12 (neutrophils and monocytes are both phagocytic), 15 (anti-A,B grouping
reagent is colourless - no option correct), 17 (normality - every option defines something else: a is molarity),
23 (QC parameters used every day - several pairs defensible), 25 (cancer cell FALSE statement - wording unclear, no
single false option), 26 (role not important for a histopathology technician - several defensible).
Figures: the paper's only figure (Case II Q2 Levey-Jennings chart) belongs to a dropped repeat, so no figure is used.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1"
GROUP_TAG = "mlt2022"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "medical-laboratory-technology"
ADDS_TO_PAPER = True  # 2025 is the latest MLT paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2022 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Medical Laboratory Technology"

MCQ = r"""[
{
"n": 1,
"stem": "The Nairobi Fly, also commonly called a ‘Kenyan fly or dragon bug’ recently reported from few places in the southern parts of Bhutan causes infection due to",
"opts": [
"bites of the insects.",
"transmission of parasites.",
"toxin present in their saliva.",
"chemical called pederin."
]
},
{
"n": 2,
"stem": "7.0 is the normal PH value for the:",
"opts": [
"Fluid within a typical cell",
"Urine",
"Blood in the renal artery",
"Blood in the portal vein"
]
},
{
"n": 3,
"stem": "Which one of the following organisms is an acid-fast bacilli?",
"opts": [
"Coryne bacterium diphtheria",
"Mycobacterium leprae",
"Salmonella",
"Bacillus pertussis"
]
},
{
"n": 4,
"stem": "The most commonly used pipette in Chemistry laboratories for analysis is:",
"opts": [
"Volumetric pipette",
"Micropipette",
"Graduated pipette",
"Pasteur pipetted"
]
},
{
"n": 5,
"stem": "All the following are part of GLP required to be performed by laboratory staff EXCEPT",
"opts": [
"Performance of the quality control",
"Calibration of the equipments",
"Maintenance of the equipments",
"Punctuality and dress code in the laboratory"
]
},
{
"n": 6,
"stem": "The best and safest method of sterilization is:",
"opts": [
"Immersion in the chemicals",
"Flaming",
"Autoclaving",
"Boiling"
]
},
{
"n": 7,
"stem": "The right method of sterilization of glassware is:",
"opts": [
"Dry heat",
"Disinfection",
"Moist Heat",
"Fumigation"
]
},
{
"n": 8,
"stem": "Hematology cell counter works under the principle of:",
"opts": [
"Measuring the changes in electrical conductance",
"Measure the electrical current of the cell solution",
"Measure the absorption of the light passing through the cell solution",
"Measure the number of cells passing through the orifice."
]
},
{
"n": 9,
"stem": "Sample used for platelet counting is:",
"opts": [
"EDTA blood",
"Serum",
"Plasma",
"Fluoride anti-coagulated sample"
]
},
{
"n": 10,
"stem": "Abnormal proliferation of hematopoietic cells is called:",
"opts": [
"Pancytopenia",
"Leukemia",
"Anemia",
"Malignancy"
]
},
{
"n": 11,
"stem": "Which of the following is not an arthropod borne disease?",
"opts": [
"Malaria",
"Plague",
"Filaria",
"Hookworm"
]
},
{
"n": 12,
"stem": "Which among the following do the phagocytic action?",
"opts": [
"Lymphocytes",
"Basophils",
"Neutrophil",
"Monocytes"
]
},
{
"n": 13,
"stem": "Which of the following is transmitted by rodents?",
"opts": [
"Hepatitis A & E virus",
"Norwalk virus",
"Polio virus",
"Monkeypox virus"
]
},
{
"n": 14,
"stem": "Which of the following vitamin is essential for Calcium absorption?",
"opts": [
"Vitamin A",
"Vitamin C",
"Vitamin E",
"Vitamin D"
]
},
{
"n": 15,
"stem": "Coloring agent used for antisera AB is:",
"opts": [
"Methylene Blue",
"Eosin",
"Acriflavin",
"Safranin"
]
},
{
"n": 16,
"stem": "Which of the following pairs of ion is most important for maintenance of body homeostasis?",
"opts": [
"K++Na+",
"Na+ + Fe+",
"K++ Cu+",
"K++Mg+"
]
},
{
"n": 17,
"stem": "Normality of the solution is defined as",
"opts": [
"the number of moles of a substance per liter of solution.",
"the number of moles of solute per kilogram of solvent.",
"number of grams of substance per liter of solution.",
"number of grams of solute per kilogram of solvent."
]
},
{
"n": 18,
"stem": "The purpose of citrate vial in the laboratory sample collection is",
"opts": [
"to prevent clotting of blood in the vial.",
"to prevent bacterial growth in the sample.",
"to prevent chemical reaction in the sample.",
"to inhibit glycolytic enzyme to reduce glucose degradation."
]
},
{
"n": 19,
"stem": "The proportion of samples that are genuinely positive that give a positive result using the test in question is known as:",
"opts": [
"Sensitivity of the test",
"Specificity of the test",
"Positive predictive value",
"Negative predictive value"
]
},
{
"n": 20,
"stem": "Standard deviation expressed in percentage is termed as:",
"opts": [
"Coefficient of variation (CV)",
"Variance",
"Bias",
"Precision"
]
},
{
"n": 21,
"stem": "Assessment of laboratory performance by external agencies focusing on correction and education is termed as:",
"opts": [
"External quality assessment scheme",
"Proficiency testing",
"Internal Audit",
"Performance survey"
]
},
{
"n": 22,
"stem": "The procedure that may not cause systemic errors in the laboratory is:",
"opts": [
"Faulty calibration",
"Equipment deterioration",
"Faulty pipetting",
"Expiring of reagents"
]
},
{
"n": 23,
"stem": "Choose the pair of parameters used every day to ensure the correct laboratory results:",
"opts": [
"Bias and precision",
"Precision and QC reference range",
"Detection limit and reportable range",
"QC Reference Range and bias"
]
},
{
"n": 24,
"stem": "The group of agents or organisms for which the Biosafety Level 3 is used for protection is:",
"opts": [
"Aerosol-transmitted laboratory infections and life-threatening disease-causing organisms.",
"Infectious agents or toxins that may be transmitted through the air and cause lethal infection.",
"Infectious agents or toxins that pose a moderate danger if accidentally inhaled/swallowed.",
"Infectious agents or toxins not known to cause disease in healthy adult."
]
},
{
"n": 25,
"stem": "Which of the following statement is FALSE regarding the cancer cell?",
"opts": [
"Genomic alterations",
"Invasive growth",
"Chemo taxis",
"Gradual effect on organ functions."
]
},
{
"n": 26,
"stem": "Chose the Role which is not important for the Histopathology laboratory Technician:",
"opts": [
"Equipment preparation",
"Specimen processing",
"Smear staining",
"Grossing"
]
},
{
"n": 27,
"stem": "Tissue processing in histopathology involves at least six important steps prior to the staining process. Choose the correct tissue processing steps in order from the following:",
"opts": [
"Dehydration- Infiltration-Clearing-Embedding-Sectioning-Mounting",
"Clearing- Dehydration-Infiltration-Embedding-Sectioning-Mounting",
"Dehydration-Clearing-Infiltration-Embedding-Sectioning-Mounting",
""
]
},
{
"n": 28,
"stem": "What temperature is maintained in a bacterial incubator?",
"opts": [
"20 degrees Celsius",
"28 degrees Celsius",
"37 degrees Celsius",
"45 degrees Celsius"
]
},
{
"n": 29,
"stem": "Anti-immunoglobulin is also known as:",
"opts": [
"Cryo-serum",
"Local serum",
"Buffered serum",
"Coomb’s serum"
]
},
{
"n": 30,
"stem": "All special types of investigation use:",
"opts": [
"Type 1 reagents grade water",
"Type 2 reagent grade water",
"Type 3 reagent grade water",
"Distilled water"
]
}
]"""
FIX = {3: {"opts": ["Corynebacterium diphtheriae", "Mycobacterium leprae", "Salmonella", "Bacillus pertussis"]},
       16: {"opts": ["K⁺ + Na⁺", "Na⁺ + Fe⁺", "K⁺ + Cu⁺", "K⁺ + Mg⁺"]},
       27: {"opts": ["Dehydration-Infiltration-Clearing-Embedding-Sectioning-Mounting", "Clearing-Dehydration-Infiltration-Embedding-Sectioning-Mounting",
                     "Dehydration-Clearing-Infiltration-Embedding-Sectioning-Mounting", "Clearing-Dehydration-Embedding-Infiltration-Sectioning-Mounting"]}}
KEY = {
    1: ("d", "Paederus (Nairobi fly) beetles do not bite or sting: crushing them on the skin releases the toxin pederin, causing blistering dermatitis."),
    2: ("a", "Intracellular fluid is about pH 7.0 (urine is usually acidic, about 6; arterial and venous blood about 7.35-7.45)."),
    3: ("b", "Mycobacterium leprae is acid-fast; the others are not."),
    5: ("d", "Good laboratory practice covers quality control, calibration and maintenance of equipment; punctuality and dress code are general staff conduct."),
    6: ("c", "Autoclaving (moist heat under pressure, 121 °C) is the most reliable and safest method, killing spores."),
    9: ("a", "Platelet counts are done on EDTA anticoagulated whole blood."),
    10: ("b", "Leukaemia is the malignant (abnormal) proliferation of haematopoietic cells."),
    11: ("d", "Hookworm infection is acquired by larvae penetrating the skin from soil; malaria, plague and filaria are spread by arthropods."),
    13: ("d", "Monkeypox (mpox) is a zoonosis with rodents (e.g. rope squirrels, Gambian pouched rats) as the main animal reservoir."),
    14: ("d", "Vitamin D (calcitriol) increases intestinal calcium absorption."),
    16: ("a", "Na⁺ (main extracellular cation) and K⁺ (main intracellular cation) maintain osmotic balance, fluid volume and membrane potential."),
    18: ("a", "Sodium citrate binds calcium and prevents clotting (used for coagulation tests and ESR)."),
    19: ("a", "Sensitivity = true positives / all who truly have the condition."),
    20: ("a", "CV = SD/mean x 100, the SD expressed as a percentage of the mean."),
    21: ("a", "External quality assessment schemes compare a laboratory's results with others and emphasise education and corrective action."),
    24: ("b", "BSL-3 is for indigenous or exotic agents that may be transmitted by aerosol and cause serious or lethal disease (a describes BSL-4, c BSL-2, d BSL-1)."),
    27: ("c", "After fixation: dehydration (alcohols), clearing (xylene), infiltration (paraffin wax), embedding, sectioning (microtome) and mounting on slides."),
    28: ("c", "Most human pathogens grow best at body temperature, 37 °C."),
    29: ("d", "Anti-human globulin (AHG) reagent is Coombs serum."),
    30: ("a", "Type I (clinical laboratory reagent water) is used for special tests such as trace metals, enzymes, HPLC and atomic absorption."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Which pipette delivers a single fixed volume with the highest accuracy and is used to prepare standard solutions?", ["Volumetric (bulb) pipette", "Graduated (Mohr) pipette", "Pasteur pipette", "Dropping pipette"], "a",
            "A volumetric pipette is calibrated to deliver one fixed volume very accurately; graduated pipettes are less accurate and Pasteur pipettes are not calibrated."),
    new_mcq(2, T, "Automated haematology analysers using the Coulter principle detect each cell passing through a small aperture by", ["a change in electrical impedance (resistance)", "the absorbance of light by haemoglobin", "magnetic attraction of the cells", "the weight of the cells"], "a",
            "Cells are poor conductors: each cell passing through the aperture increases the electrical impedance, giving a pulse proportional to its volume."),
    new_mcq(3, T, "Which white blood cell is the main phagocyte that arrives first at the site of an acute bacterial infection?", ["Neutrophil", "Lymphocyte", "Basophil", "Plasma cell"], "a",
            "Neutrophils are the first and most numerous phagocytes in acute bacterial infection; monocytes/ macrophages follow later."),
    new_mcq(4, T, "By convention, monoclonal anti-A blood grouping reagent is coloured", ["blue", "yellow", "green", "red"], "a",
            "Anti-A is coloured blue (patent blue) and anti-B yellow (tartrazine/ acriflavine); anti-A,B and anti-D are usually colourless."),
    new_mcq(5, T, "Normality of a solution is defined as the number of", ["gram equivalents of solute per litre of solution", "moles of solute per litre of solution", "moles of solute per kilogram of solvent", "grams of solute per 100 mL of solution"], "a",
            "Normality = gram equivalents per litre; moles per litre is molarity and moles per kilogram of solvent is molality."),
    new_mcq(6, T, "In Westgard multirule quality control, the 1-2s rule (one control result beyond ±2SD) is used as", ["a warning rule that triggers inspection with the other rules", "a rule that always rejects the run", "a rule for external quality assessment only", "a rule for instrument calibration"], "a",
            "1-2s is a warning rule: the run is checked against the rejection rules (1-3s, 2-2s, R-4s, 4-1s, 10x) before results are accepted or rejected."),
    new_mcq(7, T, "Which feature is characteristic of malignant rather than benign tumour cells?", ["Invasion of surrounding tissue and metastasis", "Well-differentiated cells resembling normal tissue", "A surrounding capsule", "Slow, expansile growth"], "a",
            "Invasion and metastasis are the hallmarks of malignancy; benign tumours are usually well differentiated, encapsulated and slow growing."),
    new_mcq(8, T, "The routine stain used on almost all histopathology tissue sections is", ["Haematoxylin and eosin (H&E)", "Ziehl-Neelsen stain", "Gram stain", "Leishman stain"], "a",
            "H&E stains nuclei blue-purple (haematoxylin) and cytoplasm and connective tissue pink (eosin)."),
    saq(1, T, "What are Different Sterilization Methods used in Laboratory? (5 marks)",
        [("Moist heat: autoclave (121 °C, 15 psi, 15-20 min - most reliable, kills spores; media, discarded cultures, instruments), boiling, tyndallisation; pasteurisation is only disinfection", 1.5),
         ("Dry heat: hot air oven (160 °C for 2 h or 170-180 °C for 1 h - glassware, metal instruments, powders), flaming (loops, forceps), incineration (waste, carcasses)", 1.5),
         ("Filtration (membrane filters 0.22 µm - heat-sensitive sera, antibiotics, media; HEPA air filters) and radiation (gamma - disposable plastics; UV - surfaces and biosafety cabinets)", 1),
         ("Chemical/ gas: ethylene oxide, formaldehyde, glutaraldehyde, hydrogen peroxide plasma - heat-sensitive items; monitor with biological/ chemical indicators", 1)],
        """Sterilisation is the killing or removal of all microorganisms, including spores. Methods used in the laboratory:
1. Moist heat - autoclave: steam under pressure at 121 °C (15 psi) for 15-20 minutes (or 134 °C for 3-4 minutes); the most reliable method, used for culture media, discarded cultures, glassware, linen and instruments. Boiling at 100 °C and tyndallisation (intermittent steaming) are less reliable; pasteurisation only disinfects.
2. Dry heat - hot air oven at 160 °C for 2 hours (or 170-180 °C for 1 hour) for glassware (pipettes, Petri dishes, test tubes), metal instruments, oils and powders; flaming/ red heat for inoculating loops, needles and forceps; incineration for contaminated waste and carcasses.
3. Filtration - membrane filters (0.22 µm) for heat-sensitive fluids such as sera, antibiotic and sugar solutions; HEPA filters for air in biosafety cabinets.
4. Radiation - ionising (gamma rays) for disposable plastics such as syringes and Petri dishes; non-ionising ultraviolet light for surfaces and the air of biosafety cabinets and rooms.
5. Chemical (gaseous/ liquid) sterilants - ethylene oxide, formaldehyde vapour, glutaraldehyde (2%), hydrogen peroxide plasma - for heat-sensitive equipment.
The effectiveness of sterilisation is checked with chemical indicators (autoclave tape) and biological indicators (spores of Geobacillus stearothermophilus for the autoclave)."""),
    saq(2, T, "Explain the principle, procedure and interpretation of Rapid COVID-19 tests. (5 marks)",
        [("Principle: lateral flow immunochromatography - antigen RDT detects SARS-CoV-2 nucleocapsid antigen with labelled (colloidal gold) antibodies captured at the test line; antibody RDT detects IgM/ IgG with antigen-coated lines; control line confirms flow", 2),
         ("Procedure: PPE, label device; nasopharyngeal/ nasal swab rotated, placed in extraction buffer and squeezed; add stated drops to sample well; read at the stated time (about 15-30 min), not later", 1.5),
         ("Interpretation: C line only = negative; C and T lines (even faint) = positive; no C line = invalid, repeat; negative in a symptomatic/ high-risk person - confirm by RT-PCR; follow reporting/ isolation protocol", 1.5)],
        """Principle: rapid COVID-19 tests are lateral flow immunochromatographic assays. In the rapid antigen test (Ag-RDT) the extracted sample moves along a nitrocellulose strip; SARS-CoV-2 nucleocapsid antigen, if present, binds antibodies labelled with colloidal gold (or coloured particles) on the conjugate pad, and the complex is captured by antibodies fixed at the test (T) line, giving a coloured line. Unbound labelled antibody is captured at the control (C) line, showing that the test has run correctly. Rapid antibody tests use the same principle with SARS-CoV-2 antigens on the strip to detect IgM/ IgG in blood (past infection or immune response, not acute diagnosis).
Procedure (antigen test): wear PPE; check the kit expiry and label the device and tube with the patient ID; collect a nasopharyngeal (or anterior nasal) swab by inserting it and rotating several times; place the swab in the extraction buffer tube, rotate and squeeze the swab against the tube for about 10 seconds, remove it and fix the nozzle; add the stated number of drops (usually 3-4) to the sample well; start the timer and read at the time given by the manufacturer (usually 15-30 minutes), not after the maximum time; dispose of waste as infectious.
Interpretation: only the C line = negative; both C and T lines, even a faint T line = positive for SARS-CoV-2 antigen; no C line (with or without T) = invalid - repeat with a new device. A negative result in a symptomatic or high-risk person should be confirmed by RT-PCR, since antigen tests are less sensitive; positive results are reported and the patient managed according to the national protocol."""),
    saq(3, T, "Write normal reference range with correct conventional unit for the following tests parameters. Provide at least one indication each for increase in the test parameters: (a) Blood Glucose; (b) Creatinine; (c) Bilirubin; (d) Total protein; (e) CK-MB; (f) Total White Blood cells; (g) TSH; (h) Blood clotting time; (i) Occult blood in stool; (j) WBCs in Urine. (5 marks)",
        [("(a)-(e) with range, unit and one cause of increase (0.5 each): glucose fasting 70-100 mg/dL - diabetes; creatinine about 0.6-1.2 mg/dL - kidney failure; total bilirubin 0.2-1.2 mg/dL - hepatitis/ haemolysis/ obstruction; total protein 6.0-8.3 g/dL - dehydration/ multiple myeloma; CK-MB below about 25 U/L (or 5 ng/mL) - myocardial infarction", 2.5),
         ("(f)-(j) (0.5 each): WBC 4,000-11,000/µL - bacterial infection/ leukaemia; TSH about 0.4-4.0 µIU/mL - primary hypothyroidism; clotting time 5-10 min (Lee-White) - haemophilia/ anticoagulants; occult blood negative - GI bleeding (ulcer, colorectal cancer, hookworm); urine WBC 0-5/hpf - urinary tract infection. Ranges vary slightly by method/ laboratory", 2.5)],
        """Reference ranges vary slightly with the method and laboratory; typical adult values in conventional units:
(a) Blood glucose: fasting 70-100 mg/dL (random below 140 mg/dL). Increased in diabetes mellitus (also stress, Cushing's syndrome, steroid therapy).
(b) Creatinine: about 0.6-1.2 mg/dL (men 0.7-1.3, women 0.6-1.1). Increased in acute or chronic kidney failure, dehydration.
(c) Bilirubin: total 0.2-1.2 mg/dL (direct up to 0.3 mg/dL). Increased in hepatitis, haemolytic anaemia, obstructive jaundice (gallstones).
(d) Total protein: 6.0-8.3 g/dL. Increased in dehydration, multiple myeloma, chronic inflammation.
(e) CK-MB: below about 25 U/L (activity) or below about 5 ng/mL (mass). Increased in acute myocardial infarction, myocarditis.
(f) Total white blood cells: 4,000-11,000 cells/µL (4-11 x 10⁹/L). Increased in bacterial infection, leukaemia.
(g) TSH: about 0.4-4.0 µIU/mL (mIU/L). Increased in primary hypothyroidism.
(h) Blood clotting time: 5-10 minutes (Lee-White tube method; 2-8 minutes by capillary method). Prolonged in haemophilia and other clotting factor deficiencies, anticoagulant (heparin) therapy.
(i) Occult blood in stool: negative. Positive in gastrointestinal bleeding - peptic ulcer, colorectal cancer, hookworm infection.
(j) WBCs in urine: 0-5 cells/hpf. Increased (pyuria) in urinary tract infection, pyelonephritis."""),
    saq(4, T, "Describe application, principle, procedure and interpretation of the direct Coomb's test. (5 marks)",
        [("Application: haemolytic disease of the foetus and newborn (cord blood), autoimmune haemolytic anaemia, haemolytic transfusion reaction, drug-induced haemolysis", 1),
         ("Principle: detects red cells sensitised in vivo with IgG and/ or complement (C3d); anti-human globulin (Coombs reagent) bridges antibody-coated cells and causes visible agglutination", 1.5),
         ("Procedure: EDTA blood; wash red cells 3-4 times in saline (remove free globulin); 3-5% suspension; one drop + 2 drops AHG; centrifuge; read for agglutination (macroscopic/ microscopic); validate negatives with IgG-coated (Coombs control) cells", 1.5),
         ("Interpretation: agglutination = DAT positive (cells coated in vivo); no agglutination = negative (valid only if control cells then agglutinate); grade the reaction; correlate clinically", 1)],
        """Application: the direct antiglobulin (direct Coombs) test detects red cells coated with antibody or complement inside the body. It is used to investigate haemolytic disease of the foetus and newborn (on cord or baby's blood), autoimmune haemolytic anaemia, suspected haemolytic transfusion reactions and drug-induced haemolytic anaemia.
Principle: IgG antibodies attached to red cells are too small to bridge cells and cause agglutination by themselves. Anti-human globulin (Coombs reagent), produced against human IgG and complement (C3d), binds to the antibodies or complement on neighbouring cells and links them, producing visible agglutination.
Procedure: collect blood in EDTA (prevents in-vitro complement binding); wash the red cells 3-4 times with large volumes of normal saline to remove unbound globulins (which would neutralise the reagent); prepare a 3-5% cell suspension; put one drop in a labelled tube and add two drops of polyspecific AHG; mix and centrifuge (about 1000 g for 15-20 seconds); gently resuspend and read for agglutination macroscopically and, if negative, microscopically. To every negative tube add one drop of IgG-sensitised (Coombs control) cells, centrifuge and read: they must agglutinate, confirming that the AHG was active and the washing adequate. Positive tests can be repeated with monospecific anti-IgG and anti-C3d.
Interpretation: agglutination = DAT positive, i.e. the red cells were coated with antibody/ complement in vivo; grade the strength (1+ to 4+). No agglutination with positive control cells = DAT negative. No agglutination with negative control cells = invalid test - repeat. A positive result must be interpreted with clinical findings (haemolysis markers, history of transfusion, drugs, pregnancy)."""),
]
C1 = """CASE I
32-year-old man visited Phuentsholing with complaints of fever, headache, muscle aches, back pain and fatigue. On close examination by the doctor, he had swollen lymph nodes and blister like rash on the face, hands, feet, chest and he complaints of having same rashes around genitals and anus. Other vital signs were found normal. He denied drinking alcohol, use of drugs and smoking. He travelled to Kerala in India to attend his College Convocation and returned back home two days ago.
Answer the following questions."""
C2 = """CASE II
In JDWNRH, laboratory In-charge establishes his Internal Quality control for glucose Level 1 using the control results for 15 consecutive days as shown in the table. Daily IQC results are plotted on LJ chart and Westgard's Multi-QC rules are used for detection of the errors.
Glucose control results (mg/dL), days 1-15: 97, 98, 98, 96, 98, 98, 95, 98, 98, 95, 92, 93, 99, 96, 96."""
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("1. What will be the clinical diagnosis of this patient by the doctor on duty based on the symptoms, vital signs and travel history?", 5,
     [("Suspected (probable) monkeypox/ mpox - fever, headache, myalgia, back pain, lymphadenopathy, vesiculo-pustular rash on face, palms/ soles, trunk and genital/ anal area, travel to Kerala (mpox cases reported there in July 2022)", 3), ("Differentials to exclude: chickenpox (no marked lymphadenopathy, rash concentrated on trunk), herpes, secondary syphilis, hand-foot-mouth disease; notify as suspected case and isolate", 2)],
     "The likely clinical diagnosis is suspected monkeypox (mpox). The prodrome of fever, headache, muscle aches, back pain and fatigue, followed by swollen lymph nodes (a key feature that distinguishes it from chickenpox) and a vesicular (blister-like) rash on the face, hands and feet (including palms and soles), chest and the genital and perianal area, together with recent travel to Kerala, where mpox cases were reported in 2022, fits the WHO definition of a suspected case. Differential diagnoses to be excluded by laboratory testing include chickenpox (varicella), herpes simplex, secondary syphilis and hand-foot-and-mouth disease. The patient should be isolated and notified as a suspected case."),
    ("2. Write down the laboratory tests that doctor would order based on the clinical diagnosis.", 5,
     [("Confirmatory: real-time PCR for monkeypox virus/ orthopoxvirus DNA on lesion material (generic orthopox and MPXV-specific; clade typing/ sequencing at reference laboratory)", 3), ("Supporting/ differential: varicella-zoster and herpes simplex PCR, syphilis serology (RPR/ TPHA), HIV test; CBC, LFT/ RFT for clinical care; serology/ EM/ culture only at reference level", 2)],
     "Confirmatory test: nucleic acid amplification - real-time PCR for monkeypox virus DNA (generic orthopoxvirus PCR and/ or MPXV-specific PCR), done on lesion material; positive samples may be sequenced for the clade at a reference laboratory. Tests for differential diagnosis and co-infection: PCR for varicella-zoster virus and herpes simplex virus, syphilis serology (RPR/ VDRL and TPHA), HIV testing and other sexually transmitted infections. Supportive tests for clinical management: complete blood count, liver and renal function tests. Antibody serology, virus culture and electron microscopy are not routine and are done only at reference or high-containment laboratories."),
    ("3. Describe the type of specimen to be used and prerequisite for a patient to take sample.", 20,
     [("Recommended specimen: lesion material - vigorous swabs of the surface/ exudate of lesions, lesion roofs, or crusts; from more than one lesion (2-3), preferably different sites; dry swabs (or in viral transport medium) per lab guidance", 8),
      ("Additional specimens: oropharyngeal/ nasopharyngeal swab (especially if no lesions or early), blood (EDTA) in prodrome - lower yield; serum pairs for serology only in special cases; semen/ rectal swabs for research or specific indication", 4),
      ("Prerequisites: clinician's request and completed case investigation form (suspected case definition, symptoms, date of onset, travel/ contact history), patient identification and labelling, informed consent and explanation, isolation of patient, collection in a separate room by trained staff with PPE (gown, gloves, N95, eye protection), sterile synthetic (Dacron/ nylon flocked) swabs and sterile containers, no anaesthetic/ antiseptic before swabbing, timing (when lesions are present), coordination with the reference laboratory (RCDC)", 8)],
     """Type of specimen: the recommended specimen for laboratory confirmation of mpox is skin lesion material, because it contains the most virus: (1) vigorous swabs of the surface and/ or exudate of lesions (vesicles, pustules), (2) roofs of more than one lesion, or (3) lesion crusts. Two or more lesions, preferably from different sites or of different appearance, are sampled; swabs are placed dry in sterile tubes or in viral transport medium according to the testing laboratory's instructions. Additional specimens: an oropharyngeal or nasopharyngeal swab (useful early or when there are no skin lesions, and for contacts), and EDTA blood during the febrile prodrome (lower virus levels, so not used alone). Paired sera for serology, semen or rectal/ genital swabs are collected only for specific indications.
Prerequisites before taking the sample: (1) a request from the clinician with a completed case investigation/ specimen referral form - patient details, symptoms, date of onset of fever and rash, travel and contact history and that he meets the suspected case definition; (2) correct identification of the patient and labelling of every tube with two identifiers, specimen type, site and date; (3) explaining the procedure and obtaining consent; (4) the patient is isolated and the sample is collected in a separate, well-ventilated room by trained staff wearing full PPE - gown, gloves, N95 respirator, eye protection; (5) the right materials are ready - sterile synthetic (Dacron, polyester or nylon flocked) swabs with plastic shafts (not cotton or wooden), sterile screw-capped tubes or VTM, triple packaging, ice packs; (6) do not clean the lesions with alcohol or apply anaesthetic before swabbing; (7) collect while lesions are present (active rash), and (8) inform and coordinate with the national reference laboratory (Royal Centre for Disease Control) before sending the sample.""" ),
    ("4. Explain the steps of procedures for collection of samples, methods of testing and procedure for packing the samples.", 20,
     [("Collection steps: hand hygiene and PPE; label tubes; select 2-3 lesions; swab the lesion vigorously (or unroof vesicle with sterile needle and swab base/ fluid; lift crusts with sterile forceps); separate swab per lesion into sterile dry tube/ VTM, break shaft, close tightly; oropharyngeal swab; seal with parafilm; disinfect outer tube; doff PPE; store 2-8 °C (or -20 °C if >7 days) and send quickly", 8),
      ("Methods of testing: real-time PCR - DNA extraction in a biosafety cabinet (BSL-2 with BSL-3 practices), generic orthopoxvirus and MPXV-specific targets with internal controls; positive = confirmed case; sequencing for clade; serology, EM and culture only in reference/ BSL-3 labs", 5),
      ("Packing: triple packaging (WHO/ IATA) - leak-proof primary tube, absorbent material, leak-proof secondary container, rigid outer box; UN 3373 'Biological Substance, Category B' label (cultures - Category A, UN 2814); specimen form in a separate bag outside secondary container; cold chain with ice packs; shipper and receiver details, orientation arrows; inform the receiving laboratory", 7)],
     """Collection procedure: (1) perform hand hygiene and put on PPE (gown, gloves, N95 respirator, eye protection); (2) explain the procedure to the patient, check identity and label the tubes; (3) choose two or three active lesions, preferably from different parts of the body; (4) rub each lesion vigorously with a sterile synthetic swab to collect cells and fluid - or, if the laboratory advises, open the roof of a vesicle or pustule with a sterile needle and swab the base and fluid; collect crusts with sterile forceps into a sterile tube; (5) use a separate swab for each lesion and place it in a separate dry sterile tube or VTM, break off the shaft and close the cap tightly; (6) take an oropharyngeal swab if indicated; (7) seal caps with parafilm, disinfect the outside of the tubes, complete the request form; (8) remove PPE safely and dispose of waste as infectious; (9) keep specimens at 2-8 °C and send to the laboratory as soon as possible (freeze at -20 °C or below if delay of more than a week).
Methods of testing: the confirmatory test is real-time PCR. In the reference laboratory, the specimen is processed in a biological safety cabinet (BSL-2 with enhanced BSL-3 practices); DNA is extracted manually or with an automated extractor and amplified with real-time PCR assays targeting generic orthopoxvirus genes and monkeypox virus-specific genes, with positive, negative and internal (extraction) controls. A positive MPXV PCR confirms the case; positive samples can be sequenced to identify the clade. Serology (IgM/ IgG), electron microscopy and virus isolation are supporting methods done only in specialised high-containment laboratories.
Packing and transport: samples are transported by the triple packaging system (WHO/ IATA): (1) a leak-proof primary container (tightly closed tube) wrapped with enough absorbent material to absorb all the liquid; (2) a leak-proof secondary container (sealed plastic bag or canister); (3) a rigid outer packaging with cushioning. Clinical specimens of mpox are shipped as 'Biological Substance, Category B' with the UN 3373 label (virus cultures are Category A, UN 2814). The request/ case investigation forms are placed in a separate plastic bag between the secondary and outer packaging; ice packs keep the cold chain; the box carries sender and receiver names and telephone numbers, orientation arrows and the UN 3373 mark. The receiving laboratory is informed in advance and the shipment is tracked until it arrives."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("1. Complete the table (Days, Xi, Xi - X̄, (Xi - X̄)²) for the 15 control results and calculate: (i) Mean (ii) Standard Deviation (SD) (iii) Coefficient of variation (CV) (iv) Mean ± 2SD (v) Mean ± 3SD. Show your working.", 50,
     [("Table completed: deviations (Xi - X̄) and squared deviations for all 15 days; Σ(Xi - X̄)² = 57.73", 15),
      ("(i) Mean X̄ = ΣXi/n = 1447/15 = 96.47 mg/dL", 8),
      ("(ii) SD = √[Σ(Xi - X̄)²/(n - 1)] = √(57.73/14) = √4.124 = 2.03 mg/dL", 10),
      ("(iii) CV = SD/mean x 100 = 2.03/96.47 x 100 = 2.10%", 7),
      ("(iv) Mean ± 2SD = 96.47 ± 4.06 = 92.41 to 100.53 mg/dL", 5),
      ("(v) Mean ± 3SD = 96.47 ± 6.09 = 90.37 to 102.56 mg/dL", 5)],
     """Sum of the 15 results ΣXi = 1447; n = 15.
(i) Mean X̄ = 1447/15 = 96.47 mg/dL.
Table (day: Xi, Xi - X̄, (Xi - X̄)²): 1: 97, 0.53, 0.28; 2: 98, 1.53, 2.35; 3: 98, 1.53, 2.35; 4: 96, -0.47, 0.22; 5: 98, 1.53, 2.35; 6: 98, 1.53, 2.35; 7: 95, -1.47, 2.15; 8: 98, 1.53, 2.35; 9: 98, 1.53, 2.35; 10: 95, -1.47, 2.15; 11: 92, -4.47, 19.95; 12: 93, -3.47, 12.02; 13: 99, 2.53, 6.42; 14: 96, -0.47, 0.22; 15: 96, -0.47, 0.22. Σ(Xi - X̄) = 0; Σ(Xi - X̄)² = 57.73.
(ii) Variance = Σ(Xi - X̄)²/(n - 1) = 57.73/14 = 4.124; SD = √4.124 = 2.03 mg/dL.
(iii) CV = SD/X̄ x 100 = 2.03/96.47 x 100 = 2.10%.
(iv) Mean ± 2SD = 96.47 ± 4.06, i.e. 92.41 to 100.53 mg/dL (warning limits).
(v) Mean ± 3SD = 96.47 ± 6.09, i.e. 90.37 to 102.56 mg/dL (rejection limits).
(± 1SD = 94.44 to 98.50 mg/dL.) Day 11 (92 mg/dL) lies just below -2SD, but since these 15 results establish the limits it is kept; in routine use the mean and SD are usually established from at least 20 results and the limits drawn on the Levey-Jennings chart, where Westgard rules are applied. A CV of about 2% shows good precision for glucose."""),
])
PATTERN = STANDARD
