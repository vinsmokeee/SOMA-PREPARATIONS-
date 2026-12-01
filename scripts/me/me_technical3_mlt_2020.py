"""ME Technical Paper III (Subject Specialisation Paper), Medical Laboratory Technology, BCSE 2020 - real paper (PDF sent by the founder; exam held Feb 2021).
Standard pattern, same as the 2025 MLT paper (the latest), so it is ADDED to the pattern (30 MCQ, 4 short answers x 5,
two 50-mark cases, answer one). Section A already matches the latest layout.
Re-layout: Case I printed three questions with no marks: marked 15 + 20 + 15 = 50. Case II: Q1 and Q3 are repeats (below),
so Case II Q2 (Levey-Jennings chart for Hb) is re-marked to 50 with sub-parts (i) violations (20), (ii) causes (15) and
(iii) corrective actions (15), so the case still totals 50.
Figure from the paper: Case II Q2 (Levey-Jennings chart, level I Hb in g/dl, days 1-28) -
public/papers/me/tech3-mlt-2020-hb-lj-chart.png. Points were read from the chart (mean 11.7, ±1SD 12.4/11.0, ±2SD
13.0/10.4, ±3SD 13.7/9.7): day 3 above +3SD; days 11-28 all below the mean; days 21-28 below -1SD; day 24 on -2SD;
days 25-27 between -2SD and -3SD; day 28 below -3SD. An expert should check the readings.
Spelling/ symbols tidied: MCQ 8 options ("Heparin", "Protein C", "Antithrombin III"), MCQ 29 "Leak agglutinin" read as
leuco-agglutinin. MCQ 17 stem reworded slightly ("The molality of a solution ...") because the same wording is already
live in Technical Paper II (Medical Science 2016) and stems must be unique.
Repeats (already in the bank; recorded as 2020 appearances, NOT loaded and not padded): MCQ 18 (purpose of the fluoride
tube = MLT 2024 new MCQ 8), short answer 3 (Leishman staining = MLT 2025 short answer 3), short answer 4 (blood group
systems = MLT 2025 short answer 4), Case II Q1 (the same eleven control results 26-28 IU/L = MLT 2025 Case II Q1;
2020 labels them AST, 2025 ALT), Case II Q3 (Gaussian properties and the four accuracy/ precision curves = MLT 2025
Case II Q3 + Q4). So Part I has 29 MCQs (15 real + 14 new) and Part II 2 short answers.
Similar topic kept (not the same question): short answer 2 (all SARS-CoV-2 tests; MLT 2022 short answer 2 asked only rapid
tests); Case I (Covid-19 specimens and packing; MLT 2022 Case I asked the same kinds of question about mpox).
Short answer 2: which tests were used in Bhutan is written from general knowledge (RT-PCR, rapid antigen, cartridge-based
NAAT, antibody tests); an expert should confirm.
Replaced by new MCQs (marked new): 1 (safe laboratory "begins with" - several defensible), 4 (pipetting broth cultures -
micropipette, graduated and Pasteur pipettes with a bulb all used; only mouth pipetting is wrong), 5 (least relevant GLP -
several defensible), 7 (disinfectant contact time for spills - 20 and 30 minutes both given in guidelines), 15 (least
important function of calcium - unclear), 16 (ions for coagulation - calcium, the right answer, is not offered),
21 (assessment "focusing on certification" - EQA and proficiency testing both defensible), 22 (systematic error EXCEPT -
all four options cause systematic error), 24 (cabinet for risk group 3 - Class II is accepted; Class III is for risk group 4),
25 (FALSE statement on malignant tumours - unclear wording), 26 (role NOT of a histopathology technician - several
defensible), 27 (NOT histopathology - cytology is often done in the same department), 28 (plasma in 500 ml blood - about
275 ml, between two options), 30 (normal clotting time - ranges differ by method).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1"
GROUP_TAG = "mlt2020"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "medical-laboratory-technology"
ADDS_TO_PAPER = True  # 2025 is the latest MLT paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2020 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Medical Laboratory Technology"

MCQ = r"""[
{
"n": 1,
"stem": "The desire to maintain a safe laboratory environment for all begins with",
"opts": [
"adopting a Preventive measures.",
"quality control.",
"deploying more staff.",
"creating accident free environment ."
]
},
{
"n": 2,
"stem": "When a chemical splashes in the eye, rinse for",
"opts": [
"10 seconds",
"5 minutes",
"30 seconds",
"15 minutes"
]
},
{
"n": 3,
"stem": "Which of the following type(s) of Personal Protective Equipment (PPE) is the least important while performing test in virology laboratory?",
"opts": [
"Safety goggles and N95 Mask",
"Gloves and gowns",
"Boots",
"Face Shields"
]
},
{
"n": 4,
"stem": "Chemical, reagents or broth cultures should be pipetted by",
"opts": [
"Mouth pipette",
"Micropipette",
"Graduated pipette",
"Pasteur pipetted"
]
},
{
"n": 5,
"stem": "Choose the least relevant GLP from the following:",
"opts": [
"Performance of Quality control",
"Daily Maintenance of the equipments",
"Punctuality and dress code in the laboratory",
"Daily calibration of the equipments."
]
},
{
"n": 6,
"stem": "What is the name of the procedure performed under sterile conditions to eliminate contamination in hope to obtain a pure culture of one type of microorganism?",
"opts": [
"Sterilization technique",
"Disinfectant technique",
"Aseptic technique",
"Pathogen technique"
]
},
{
"n": 7,
"stem": "After a biohazard spill is covered with paper towels and disinfectant solution, it must sit for",
"opts": [
"5 minutes",
"60 minutes",
"30 minutes",
"20 minutes"
]
},
{
"n": 8,
"stem": "Vitamin K antagonist is",
"opts": [
"Warfarin",
"Heparin-",
"Protein c",
"Ant thrombin iii"
]
},
{
"n": 9,
"stem": "One of the intrinsic pathway in coagulation cascade is",
"opts": [
"Factor XI",
"Factor XIII",
"Factor I",
"Factor VII"
]
},
{
"n": 10,
"stem": "Para hemophilia is the deficiency of",
"opts": [
"Factor VIII",
"Factor IX",
"Factor V",
"Factor VII"
]
},
{
"n": 11,
"stem": "Eosinophilia is commonly seen in",
"opts": [
"Food sensitivity",
"Drug sensitivity",
"Atopic dermatitis",
"All of the above"
]
},
{
"n": 12,
"stem": "Multiple myeloma is a neoplastic proliferation of",
"opts": [
"Lymphocytes",
"Granulocytes",
"Plasma cells",
"Monocytes"
]
},
{
"n": 13,
"stem": "Test for intrinsic pathway:",
"opts": [
"Thrombin time",
"Prothrombin time",
"Bleeding time",
"Partial thromboplastin time"
]
},
{
"n": 14,
"stem": "All the following are fat soluble vitamins EXCEPT",
"opts": [
"Vitamin A",
"Vitamin D",
"Vitamin E",
"Vitamin C"
]
},
{
"n": 15,
"stem": "Which of these functions is the least important for Calcium?",
"opts": [
"Lactation",
"Synthesis of enzymes",
"Bone formation",
"Brain formation"
]
},
{
"n": 16,
"stem": "Which of the following pairs of ion is most important for maintenance of Coagulation?",
"opts": [
"K+ + Na+",
"Na+ + Fe+",
"K+ + Cu+",
"K+ + Mg+"
]
},
{
"n": 17,
"stem": "Molality of the solution is defined as",
"opts": [
"the number of moles of a substance per liter of solution.",
"the number of moles of solute per kilogram of solvent.",
"number of grams of substance per liter of solution.",
"number of grams of solute per kilogram of solvent."
]
},
{
"n": 18,
"stem": "The purpose of Fluoride vial in the laboratory sample collection is",
"opts": [
"to prevent clotting of blood in the vial.",
"to prevent bacterial growth.",
"to prevent chemical reaction.",
"to inhibit glycolytic enzyme to reduce glucose degradation."
]
},
{
"n": 19,
"stem": "The ability of the test to identify individual correctly as not affected is",
"opts": [
"Sensitivity of the test",
"Specificity of the test",
"Positive predictive value",
"Negative predictive value"
]
},
{
"n": 20,
"stem": "A measure of the deviation of the mean from the target value or reference value is",
"opts": [
"Standard deviation(SD)",
"Coefficient of variation(CV)",
"Variance",
"Bias"
]
},
{
"n": 21,
"stem": "Assessment of laboratory performance focusing on certification is termed as",
"opts": [
"External quality assessment scheme",
"proficiency testing",
"internal audit",
"performance survey"
]
},
{
"n": 22,
"stem": "All the following cause systemic errors in analytical process EXCEPT",
"opts": [
"Faulty calibration",
"Equipment deterioration",
"Change in laboratory personnel",
"Expiring of reagents"
]
},
{
"n": 23,
"stem": "All of the following are Performance characteristics of equipment EXCEPT",
"opts": [
"Accuracy and precision",
"Precision",
"Carry over and Detection limit",
"QC Reference Range"
]
},
{
"n": 24,
"stem": "Which type of biological safety cabinet must be used when handling risk group-3 organisms?",
"opts": [
"Class I biological safety cabinet",
"Class III biological safety cabinet",
"Class II biological safety cabinet",
"Clean bench (Laminar flow)"
]
},
{
"n": 25,
"stem": "Which of the following statement is FALSE regarding malignant tumors?",
"opts": [
"They cause metastasis",
"Require treatment",
"They may effect body gradually",
"Grows rapidly"
]
},
{
"n": 26,
"stem": "All the following are Role of Histopathology laboratory Technician EXCEPT",
"opts": [
"Equipment preparation",
"Specimen processing",
"Smear staining",
"Grossing"
]
},
{
"n": 27,
"stem": "All the following are correct description for Histopathology Laboratory EXCEPT",
"opts": [
"Biopsy fixation and grossing.",
"H & E staining technique",
"Fluid examination for malignant cells.",
"Detection of malignant tissues"
]
},
{
"n": 28,
"stem": "500ml whole blood contains plasma approximately",
"opts": [
"100 to 150ml",
"200 to 250ml",
"300 to 350ml",
"350 to 400ml"
]
},
{
"n": 29,
"stem": "All of the following are immunological reactions of Blood transfusion EXCEPT",
"opts": [
"Allergic",
"Anaphylactic",
"Leak agglutinin",
"Circulatory overload"
]
},
{
"n": 30,
"stem": "The normal blood clotting time is",
"opts": [
"2 to 8 min",
"3 to 6 min",
"4 to 5 min",
"6 to 8 min"
]
}
]"""

FIX = {
    8: {"opts": ["Warfarin", "Heparin", "Protein C", "Antithrombin III"]},
    9: {"stem": "One of the factors of the intrinsic pathway in the coagulation cascade is"},
    17: {"stem": "The molality of a solution is defined as"},
    29: {"opts": ["Allergic", "Anaphylactic", "Leucoagglutinin (febrile non-haemolytic)", "Circulatory overload"]},
}
KEY = {
    2: ("d", "Chemical splashes to the eye are rinsed at an eyewash for at least 15 minutes."),
    3: ("c", "In a virology laboratory, eye/ face and respiratory protection, gloves and gowns are essential; boots are the least important."),
    6: ("c", "Aseptic technique prevents contamination so that a pure culture is obtained."),
    8: ("a", "Warfarin blocks vitamin K epoxide reductase: a vitamin K antagonist."),
    9: ("a", "Factor XI belongs to the intrinsic pathway; VII is extrinsic, I and XIII are in the common pathway."),
    10: ("c", "Parahaemophilia (Owren's disease) is factor V deficiency."),
    11: ("d", "Eosinophilia occurs in allergic states: food and drug sensitivity and atopic dermatitis."),
    12: ("c", "Multiple myeloma is a malignant proliferation of plasma cells."),
    13: ("d", "The (activated) partial thromboplastin time tests the intrinsic and common pathways."),
    14: ("d", "Vitamins A, D, E and K are fat-soluble; vitamin C is water-soluble."),
    17: ("b", "Molality = moles of solute per kilogram of solvent (molarity is per litre of solution)."),
    19: ("b", "Specificity = ability to identify correctly those without the condition (true negatives)."),
    20: ("d", "Bias is the difference between the measured mean and the target (true) value."),
    23: ("d", "Accuracy, precision, carry-over and detection limit are analyser performance characteristics; the QC range is set by the laboratory for control material."),
    29: ("d", "Circulatory overload (TACO) is a non-immunological reaction; allergic, anaphylactic and leucoagglutinin reactions are immune."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "In the hierarchy of controls for laboratory hazards, which order runs from the most to the least effective?", ["Elimination/ substitution, engineering controls, administrative controls, PPE", "PPE, administrative controls, engineering controls, elimination", "Administrative controls, PPE, elimination, engineering controls", "Engineering controls, PPE, elimination, administrative controls"], "a",
            "Removing or substituting the hazard is most effective, then engineering controls (e.g. biosafety cabinets), then administrative controls (SOPs, training); PPE is the last line of defence."),
    new_mcq(2, T, "Mouth pipetting of specimens, reagents or cultures in the laboratory is", ["allowed for water only after training", "strictly prohibited; mechanical pipetting aids must be used", "allowed if a cotton plug is used", "allowed for non-infectious reagents"], "b",
            "Mouth pipetting is prohibited in all laboratories; pipette fillers, bulbs or micropipettes are used."),
    new_mcq(3, T, "When a new bottle of reagent is opened, the laboratory technician should label it with", ["the date opened and initials (and the new expiry date if it changes on opening)", "the patient's name", "the purchase price", "nothing, as the manufacturer's label is enough"], "a",
            "Good laboratory practice: record the date opened, initials and in-use expiry so expired reagents are not used."),
    new_mcq(4, T, "The disinfectant most commonly used to decontaminate a blood spill in the laboratory is", ["Sodium hypochlorite (bleach) solution", "Distilled water", "Normal saline", "Glycerol"], "a",
            "Freshly prepared sodium hypochlorite (e.g. 0.5-1% available chlorine for blood spills) inactivates blood-borne viruses."),
    new_mcq(5, T, "A low serum ionised calcium (hypocalcaemia) typically causes", ["Tetany (neuromuscular irritability)", "Kidney stones", "Polyuria", "Constipation"], "a",
            "Low ionised calcium increases neuromuscular excitability: tetany, carpopedal spasm, paraesthesia. Stones, polyuria and constipation go with hypercalcaemia."),
    new_mcq(6, T, "The ion needed at several steps of the coagulation cascade (coagulation factor IV) is", ["Calcium (Ca²⁺)", "Sodium (Na⁺)", "Potassium (K⁺)", "Iron (Fe²⁺)"], "a",
            "Factor IV is calcium; citrate, oxalate and EDTA prevent clotting by binding it."),
    new_mcq(7, T, "In an external quality assessment (proficiency testing) scheme, the laboratory", ["tests samples sent by an outside provider like patient samples, and its results are compared with the target or with other laboratories", "runs its own control material every day", "calibrates the analyser with its own standards", "repeats selected patient samples the next day"], "a",
            "EQA/ PT: unknown samples from an external provider are tested routinely and results are compared with peers or target values. Daily controls are internal QC."),
    new_mcq(8, T, "Random error in a laboratory measurement mainly affects the", ["precision (reproducibility) of results", "bias only", "calibration curve slope", "specificity of the test"], "a",
            "Random errors scatter results around the mean (imprecision); systematic errors shift the mean (bias)."),
    new_mcq(9, T, "The biological safety cabinet that is totally enclosed and gas-tight, with work done through attached rubber gloves, used for Risk Group 4 agents, is", ["Class I", "Class II A2", "Class II B2", "Class III"], "d",
            "The Class III cabinet (glove box) gives maximum protection and is used for Risk Group 4 agents."),
    new_mcq(10, T, "A malignant tumour arising from epithelial tissue is called a", ["Carcinoma", "Sarcoma", "Lymphoma", "Adenoma"], "a",
            "Malignant epithelial tumours are carcinomas; sarcomas arise from connective tissue; an adenoma is benign."),
    new_mcq(11, T, "The usual thickness of paraffin sections cut on a rotary microtome for routine H&E staining is about", ["3-5 µm", "20-30 µm", "50-100 µm", "1 mm"], "a",
            "Routine paraffin sections are cut at about 3-5 micrometres."),
    new_mcq(12, T, "The examination of body fluids, smears and fine-needle aspirates for malignant cells is called", ["Cytopathology", "Histopathology", "Haematology", "Serology"], "a",
            "Cytopathology studies individual cells; histopathology studies tissue sections."),
    new_mcq(13, T, "Plasma makes up approximately what proportion of the total blood volume?", ["10%", "25%", "55%", "90%"], "c",
            "Plasma is about 55% of blood volume; cells (mainly red cells, haematocrit) make up about 45%."),
    new_mcq(14, T, "The prothrombin time with INR is mainly used to monitor", ["Warfarin (oral anticoagulant) therapy", "Aspirin therapy", "Platelet count", "Unfractionated heparin therapy"], "a",
            "PT/ INR monitors vitamin K antagonists such as warfarin; APTT monitors unfractionated heparin."),
    saq(1, T, "Describe in detail the role of the kidneys in acid-base regulation. (5 marks)",
        [("Reabsorption of filtered bicarbonate (about 80-90% in the proximal tubule) via H⁺ secretion and carbonic anhydrase", 1.5),
         ("Secretion of H⁺ (Na⁺/H⁺ exchanger, H⁺-ATPase in intercalated cells) and generation of new bicarbonate", 1),
         ("Excretion of H⁺ as titratable acid (phosphate buffer HPO₄²⁻ → H₂PO₄⁻) and as ammonium (glutamine → NH₃ + H⁺ → NH₄⁺)", 1.5),
         ("Slow but powerful compensation: more H⁺ excretion/ HCO₃⁻ retention in acidosis, HCO₃⁻ excretion in alkalosis; factors - pCO₂, K⁺, aldosterone; urine pH 4.5-8", 1)],
        """The kidneys regulate acid-base balance by controlling plasma bicarbonate and excreting the non-volatile (fixed) acids produced by metabolism (about 50-100 mmol H⁺ a day). They act slowly (hours to days) but can correct pH almost completely.
1. Reabsorption of filtered bicarbonate: about 4000 mmol of HCO₃⁻ is filtered daily; 80-90% is reabsorbed in the proximal tubule and the rest in the loop of Henle and distal nephron. In tubular cells CO₂ + H₂O → H₂CO₃ → H⁺ + HCO₃⁻ (carbonic anhydrase). H⁺ is secreted into the lumen (Na⁺/H⁺ exchanger), combines with filtered HCO₃⁻ to form H₂CO₃, which (brush-border carbonic anhydrase) becomes CO₂ + H₂O; CO₂ diffuses back into the cell. The HCO₃⁻ formed in the cell returns to the blood with Na⁺. Net effect: filtered bicarbonate is reclaimed.
2. Secretion of H⁺ and generation of new bicarbonate: in the distal tubule and collecting duct, intercalated cells secrete H⁺ by H⁺-ATPase and H⁺/K⁺-ATPase; for each H⁺ excreted with a urinary buffer, a new HCO₃⁻ is added to the blood.
3. Titratable acid: secreted H⁺ is buffered by filtered phosphate (HPO₄²⁻ + H⁺ → H₂PO₄⁻) and other buffers (creatinine, urate) and excreted (about 10-30 mmol/day).
4. Ammonia/ ammonium excretion: proximal tubule cells metabolise glutamine to NH₄⁺ and HCO₃⁻; NH₃ diffuses into the lumen and traps H⁺ as NH₄⁺, which cannot diffuse back and is excreted. This is the main adaptive mechanism: in chronic acidosis ammonium excretion can increase several-fold.
5. Response to disturbances: in acidosis (metabolic or respiratory) the kidneys increase H⁺ secretion, bicarbonate reabsorption and ammonium excretion, giving acid urine (pH down to about 4.5); in alkalosis they reduce H⁺ secretion and excrete bicarbonate (alkaline urine, up to pH 8). Factors that affect this: arterial pCO₂, potassium (hypokalaemia increases H⁺ secretion), aldosterone and volume status. Kidney failure therefore causes metabolic acidosis."""),
    saq(2, T, "Name the laboratory tests available in Bhutan for SARS-CoV-2 and describe the principle of the tests. (5 marks)",
        [("Tests named: real-time RT-PCR (gold standard), rapid antigen test, cartridge-based NAAT (e.g. GeneXpert), antibody (serology) tests - rapid/ ELISA", 1),
         ("RT-PCR: RNA extraction, reverse transcription to cDNA, amplification of target genes (E, N, RdRp/ ORF1ab) with primers and fluorescent probes; Ct value; positive when Ct below cut-off", 1.5),
         ("Rapid antigen test: lateral flow immunochromatography; nucleocapsid antigen binds gold-labelled antibody, captured at the test line; control line validates", 1.5),
         ("Antibody tests: detect IgM/ IgG against spike/ nucleocapsid (lateral flow or ELISA/ CLIA) - past infection or immune response, not acute diagnosis; cartridge NAAT - automated extraction and real-time PCR in a closed cartridge", 1)],
        """Tests used for SARS-CoV-2 (Bhutan used them at the Royal Centre for Disease Control and hospital laboratories; the exact list should be checked with current national guidelines):
1. Real-time reverse transcription PCR (RT-PCR) - the gold standard. Principle: viral RNA is extracted from a nasopharyngeal/ oropharyngeal swab in viral transport medium; reverse transcriptase converts RNA to cDNA; specific primers and fluorescent-labelled probes amplify target genes (e.g. E, N, RdRp or ORF1ab) in repeated cycles of denaturation, annealing and extension. The fluorescence is read each cycle; the cycle threshold (Ct) is the cycle at which it crosses the threshold - a positive result if within the cut-off (e.g. Ct < 35-40), with internal, positive and negative controls.
2. Cartridge-based nucleic acid amplification tests (e.g. GeneXpert Xpert Xpress SARS-CoV-2, Truenat): the same RT-PCR principle, but extraction, amplification and detection happen automatically in a closed cartridge - rapid (under 1 hour), suitable for district hospitals.
3. Rapid antigen test (Ag-RDT): lateral flow immunochromatography. The extracted swab sample flows along a nitrocellulose strip; viral nucleocapsid antigen binds antibodies labelled with colloidal gold, and the complex is captured by fixed antibodies at the test (T) line, giving a visible line; excess labelled antibody is captured at the control (C) line. Result in 15-30 minutes; best in the first 5-7 days of symptoms; less sensitive than RT-PCR.
4. Antibody (serology) tests: rapid lateral flow, ELISA or chemiluminescence assays detect IgM/ IgG against spike or nucleocapsid proteins in serum or blood - antigen coated on the solid phase captures patient antibody, detected by labelled anti-human immunoglobulin. They show past infection or vaccine response and are not used to diagnose acute infection."""),
]
C1 = """CASE I
A 35-year-old man visited the flu clinic at one of the district hospitals with a history of fever and dry cough for three days. All the vital signs were normal. He had visited Siliguri about 7 days ago. The doctor at the flu clinic found that he met the case definition for Covid-19 and sent a requisition for the Rapid Antigen and RT-PCR tests. However, the hospital does not have a testing facility for Covid-19. The doctor asks the technicians to take samples from the patient and send them to the nearby referral hospital.
Answer the following questions."""
C2 = """CASE II
In the JDWNRH, the laboratory in-charge runs internal quality control (IQC) with a level I control material. Daily IQC results are plotted on a Levey-Jennings (LJ) chart and Westgard's multi-QC rules are used for detection of errors. The chart below shows level I control results for haemoglobin (Hb, g/dl) for days 1-28 (mean 11.7, ±1SD 12.4 and 11.0, ±2SD 13.0 and 10.4, ±3SD 13.7 and 9.7 g/dl)."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. Describe the types of specimen to be used and the prerequisites for a patient before taking the sample.", 15,
       [("Upper respiratory specimens: nasopharyngeal swab (preferred), oropharyngeal/ throat swab, combined NP + OP swab in one VTM tube, nasal (mid-turbinate) swab or NP for rapid antigen; nasopharyngeal wash/ aspirate", 5),
        ("Lower respiratory specimens for severe/ ventilated patients: sputum, endotracheal aspirate, bronchoalveolar lavage; serum (paired) only for serology", 3),
        ("Prerequisites: meets case definition, clinician's requisition and case investigation form (onset, travel history - Siliguri), explain and consent, correct ID and labelling, collect early (first days), patient not to eat/ drink/ brush teeth or use mouthwash about 30 min before throat swab, blow nose, isolation/ flu-clinic sampling area, staff in full PPE, VTM and sterile synthetic flocked swabs ready, cold chain arranged, referral lab informed", 7)],
       """Types of specimen: for Covid-19 diagnosis upper respiratory specimens are collected: (1) nasopharyngeal (NP) swab - the preferred specimen for RT-PCR and for many rapid antigen tests; (2) oropharyngeal (throat) swab - often combined with the NP swab in the same tube of viral transport medium (VTM) to increase yield; (3) nasal (anterior or mid-turbinate) swab - acceptable for some rapid antigen tests; (4) nasopharyngeal wash/ aspirate. For hospitalised or severe patients lower respiratory specimens give a higher yield: sputum (if produced), endotracheal aspirate or bronchoalveolar lavage. Serum (acute and convalescent) is collected only for antibody studies, not for diagnosis. In this case: an NP swab for the rapid antigen test (in the kit's extraction buffer, tested within the kit's time limit, ideally at the point of collection or immediately on arrival) and NP + OP swabs in VTM for RT-PCR.
Prerequisites: (1) the patient meets the suspected case definition and there is a signed requisition with a completed case investigation/ specimen referral form (name, age, CID, contact number, symptoms, date of onset, travel history to Siliguri, contacts); (2) explain the procedure and obtain verbal consent; (3) identify the patient with two identifiers and pre-label tubes; (4) collect as early as possible in the illness (here day 3 of symptoms - good yield); (5) the patient should not eat, drink, smoke, brush teeth or use mouthwash for about 30 minutes before a throat swab, and should blow the nose before the NP swab; (6) the patient waits in the flu clinic/ isolation area, wearing a mask; (7) sampling is done in a well-ventilated separate area by trained staff in full PPE (N95 respirator, face shield/ goggles, gown, gloves); (8) materials ready - sterile synthetic (nylon flocked or Dacron) swabs with plastic shafts, VTM tubes, biohazard bags, triple packaging, ice packs; (9) the referral laboratory is informed and transport arranged so the sample arrives within 72 hours at 2-8 °C."""),
    it("2. Explain the steps of the procedures for collection of a nasopharyngeal swab and a throat swab.", 20,
       [("Preparation: hand hygiene, don PPE (N95, eye protection, gown, gloves), check ID, label VTM, explain; patient seated, head tilted back ~70°", 5),
        ("Nasopharyngeal swab: remove mucus (blow nose), insert flexible flocked swab through the nostril parallel to the palate (not upwards) until resistance - about the distance nostril to ear (~ halfway), rotate gently several times and leave 5-10 seconds to absorb, withdraw rotating; may repeat other nostril with same swab", 6),
        ("Throat (oropharyngeal) swab: tongue depressed, swab the posterior pharyngeal wall and both tonsillar pillars, avoid tongue, teeth, gums and cheeks", 4),
        ("After: place swab(s) in VTM, break shaft at the breakpoint, close cap tightly, seal with parafilm, disinfect tube, complete form, doff PPE safely, dispose waste as infectious, store at 2-8 °C", 5)],
       """Preparation: perform hand hygiene and put on PPE in the correct order (gown, N95 respirator, goggles/ face shield, gloves). Confirm the patient's identity against the request form; label the VTM tube (name, ID, specimen type, date and time). Explain the procedure (it is uncomfortable but brief). Seat the patient with the head against a support (wall or headrest), tilted back about 70°. Stand to the side of the patient, not directly in front, to avoid exposure to coughs and sneezes.
Nasopharyngeal swab: (1) ask the patient to blow the nose (remove excess secretions); (2) take a sterile, flexible, thin-shafted flocked swab; (3) insert it gently through one nostril straight back, parallel to the palate (floor of the nose) - not upwards - until resistance is felt at the posterior nasopharynx, a depth about equal to the distance from the nostril to the earlobe; (4) rotate the swab gently several times and leave it in place for 5-10 seconds to absorb secretions; (5) withdraw it slowly while rotating; (6) if the first nostril is blocked, use the other (some protocols swab both nostrils with the same swab); (7) place the swab immediately in the VTM tube, break the shaft at the breakpoint and close the cap tightly.
Throat (oropharyngeal) swab: (1) ask the patient to open the mouth wide and say "ah"; (2) depress the tongue with a tongue depressor; (3) with a sterile swab, rub firmly the posterior pharyngeal wall and both tonsillar areas/ pillars, avoiding the tongue, teeth, gums and cheeks; (4) withdraw without touching the mouth; (5) place it in the same VTM tube as the NP swab (combined NP/OP) or a separate labelled tube, break the shaft and cap tightly.
After collection: seal the cap with parafilm, wipe the tube with disinfectant (e.g. 70% alcohol or 0.5% hypochlorite), place it upright in a sealed biohazard bag with absorbent material, complete the specimen referral form; the swab for the rapid antigen test is processed according to the kit instructions within the stated time; remove PPE safely and perform hand hygiene; dispose of waste as infectious; keep the VTM specimen at 2-8 °C until it is packed and sent."""),
    it("3. Describe the procedure for packing the specimen meant for the Covid-19 test.", 15,
       [("Triple packaging (WHO/ IATA): leak-proof primary tube (cap sealed with parafilm) wrapped in enough absorbent material; leak-proof secondary container/ sealed bag; rigid outer box with cushioning", 6),
        ("Labels: UN 3373 'Biological Substance, Category B'; sender and receiver names, addresses and phone numbers; orientation arrows; responsible person", 3),
        ("Forms in a separate sealed plastic bag between secondary and outer packaging; cold chain with frozen ice packs (2-8 °C) - if delay > 72 h, freeze at -70 °C and ship on dry ice (UN 1845 label)", 4),
        ("Transport by trained person/ dedicated vehicle, inform receiving laboratory, keep transport log; disinfect outer surfaces; spill kit; check tube upright and tightly closed", 2)],
       """Covid-19 clinical specimens are transported as "Biological Substance, Category B" (UN 3373) using the WHO/ IATA triple packaging system:
1. Primary container: the VTM tube with the swab, tightly capped, the cap sealed with parafilm, the outside disinfected and labelled with the patient's identifiers. It is wrapped in enough absorbent material (cotton or absorbent pads) to absorb the whole contents if it leaks.
2. Secondary container: a leak-proof, watertight container or sealed zip-lock biohazard bag (or plastic canister) holding the primary tube(s) upright; several tubes are separated so they do not touch.
3. Outer packaging: a rigid, strong cool box with cushioning. Frozen ice packs are placed around the secondary container to keep the specimen at 2-8 °C (specimens reaching the laboratory within 72 hours); if a longer delay is expected the specimen is frozen at -70 °C and shipped on dry ice (with the UN 1845 dry-ice label and a box that allows gas to escape).
4. Documents: the specimen referral/ case investigation form and requisition are put in a separate sealed plastic bag placed between the secondary container and the outer packaging (never inside with the specimen).
5. Labelling of the outer box: UN 3373 diamond mark with "Biological Substance, Category B"; names, addresses and telephone numbers of the sender and the receiving laboratory and of the responsible person; orientation ("this way up") arrows.
6. Transport: send by a dedicated vehicle or trained courier as soon as possible; inform the referral hospital laboratory in advance (number of samples, expected arrival); keep a dispatch log and chain-of-custody record; the carrier has a spill kit. The receiving laboratory checks temperature and integrity and opens the package in a biosafety cabinet."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("""In the control chart shown, answer the following.
(i) What control rule violations are seen in the graph? Name each rule and the days on which it is violated, and state whether it shows random or systematic error. (20 marks)
(ii) For each rule violation, state the possible causes. (15 marks)
(iii) For each rule violation, suggest corrective actions to be taken. (15 marks)""", 50,
       [("(i) Day 3: 1-3s (above +3SD) - random error; days 1-10 otherwise within limits but scattered (1-2s warning not reached except day 3)", 5),
        ("(i) Days 11-28: every result below the mean - 10x rule violated from day 20 (10 consecutive on one side) - systematic shift", 5),
        ("(i) Days 21-24 (and on to 28) beyond -1SD - 4-1s; days 25-26 below -2SD - 2-2s; day 28 below -3SD - 1-3s; days 20-28 steadily falling - trend/ drift (systematic)", 10),
        ("(ii) Causes of random error (day 3): pipetting/ sampling error, air bubble or clot in probe, wrong or wrongly reconstituted/ mixed control, mislabelling, transcription error, electrical fluctuation", 5),
        ("(ii) Causes of systematic shift/ trend (days 11-28): change of reagent or control lot, calibration drift or wrong calibrator, deteriorating reagent (e.g. Drabkin's/ lyse) or control material (improper storage, expired), ageing lamp, dirty flow cell/ aperture, temperature change, analyser maintenance not done, change in technique or personnel", 10),
        ("(iii) Actions: reject the run on rejection rules (1-3s, 2-2s, 4-1s, 10x), do not report patient results; repeat with fresh control; check and correct cause - recalibrate, new reagent/ control lot, maintenance (clean, change lamp), check storage temperature; verify with controls within limits; re-test patient samples since the error began; document corrective action; review trend daily; EQA/ comparison", 15)],
       """(i) Rule violations (mean 11.7 g/dl, SD about 0.7 g/dl):
- Day 3: one result (about 13.9-14.0 g/dl) above +3SD (13.7) - 1-3s violation, a random (possibly gross) error. Days 1-10 otherwise scatter on both sides of the mean within ±2SD.
- From day 11 to day 28 every result lies below the mean: ten consecutive results on one side of the mean (days 11-20) - 10x violation at day 20, showing a systematic shift (bias) that continues to day 28.
- Days 21, 22, 23 and 24 are all beyond -1SD (11.0), and the run continues to day 28 - 4-1s violation (systematic error).
- Days 25 and 26 (about 10.2 and 10.0) are both below -2SD (10.4) - 2-2s violation (systematic error); day 27 (about 9.8) is also below -2SD.
- Day 28 (about 9.6) is below -3SD (9.7) - 1-3s violation.
- Days 20 to 28 fall steadily (about nine points in a row) - a downward trend (drift), a systematic error that is getting worse.
(ii) Possible causes:
- Random error (day 3, 1-3s): pipetting or sampling error, air bubbles, a clot or fibrin in the sample probe, control not mixed properly or reconstituted wrongly, wrong control vial, mislabelling or transcription error, electrical/ power fluctuation, analyser malfunction for one run.
- Systematic shift (10x, 4-1s from day 11): change of reagent lot or control lot without verification, recalibration with a wrong or deteriorated calibrator, change in operator or technique, change in instrument settings, gradual change in reagent (e.g. Drabkin's/ lysing reagent) or diluent.
- Systematic trend (days 20-28, 2-2s and 1-3s): gradual deterioration of reagent or control material (improper storage temperature, evaporation, past stability after opening, expiry), ageing photometer lamp, dirty or blocked flow cell, aperture or tubing, incubator/ room temperature drift, overdue maintenance, calibration drift.
(iii) Corrective actions:
- For each rejection rule (1-3s, 2-2s, 4-1s, 10x): stop the run and hold patient results - do not report results from a run that violates a rejection rule.
- Day 3 (random error): repeat the control with a freshly mixed vial; check pipettes, the sample probe (clots, bubbles) and labelling; if the repeat is within limits, accept and run patients; record the event.
- Days 11-28 (systematic error): investigate before the error grows - check reagent and control lot numbers, expiry dates and storage; prepare fresh reagents and a new control vial; recalibrate the analyser with a fresh calibrator; carry out maintenance (clean the flow cell/ aperture, check tubing, replace the lamp, check temperature); verify with controls (both levels) that results return to the target range.
- Re-test patient samples analysed since the problem began (from day 11, and especially days 24-28) and issue corrected reports if results change; inform clinicians when results changed significantly.
- Document every violation, the cause found and the action taken in the QC log; review LJ charts daily so that shifts and trends are acted on early (4-1s and 10x are warning signs before 2-2s and 1-3s); retrain staff if needed; confirm performance through EQA and, if the control mean has truly changed (new lot), establish a new mean and SD from at least 20 results."""),
])
for q in Q:
    if q["key"] == "C2Q1": q["image"] = "/papers/me/tech3-mlt-2020-hb-lj-chart.png"
PATTERN = STANDARD
