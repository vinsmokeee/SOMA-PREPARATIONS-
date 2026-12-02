"""ME Technical Paper III (Subject Specialisation Paper), Medical Laboratory Technology, BCSE 2016 - real paper (PDF sent
by the founder; exam held 2 October 2016). Same layout as the 2025 paper (the latest: 30 MCQ x 1, 4 short answers x 5,
Case I or Case II x 50), so it is ADDED to the pattern.
RCSC reused most of this paper later. Repeats (already in the bank; recorded as 2016 appearances, not loaded again, not
padded):
- MCQs 2 (kinetic method - 2019/2023/2025), 4 (molarity - 2019/2023), 5 (CV from SD and mean - 2024), 7 (closeness of
  agreement = precision - 2024 "closeness of a result on repeated analysis"), 9 (normal Hb in adult women - 2023),
  21 (major incompatibility - 2023, same options), 25 (exfoliative cytology EXCEPT - 2019), 28 (order of tissue
  processing - 2022, same stem).
- All four short answers: 1 (coagulation pathway flow diagram - "Define coagulation and draw a flow diagram of the
  coagulation cascade"), 2 (JDWNRH biochemistry test panels - "categories of biochemistry tests performed routinely at
  JDWNRH"), 3 (ZN staining principle, procedure, interpretation - two live short answers), 4 (Coombs test principle,
  procedure, interpretation - live direct and indirect Coombs short answers).
- Case I Q1 (abnormal results), Q2 (reason and significance), Q6 (blood transfusion and next step) and Q9 (final
  diagnosis and relation to diabetes) = 2023 Case I Q1, Q2, Q4 and Q3 (the same patient with slightly different values).
- The whole of Case II (IQC for ALT, 11 days; L-J chart AST level I days 1-27; Gaussian diagram; accuracy/ precision
  curves; RCDC sputum panel slides) = 2025 Case II. Its Q5 differs only in the data (Bumthang, 30 positive/ 20 negative
  sent, 35/15 reported, vs Trashigang 45/5 in 2025) - the same question, so it is recorded as a repeat too.
So this paper loads 22 MCQs (16 real + 6 new) and Case I (6 questions).
Similar topic kept (not the same question): MCQ 3 (advantages of automation EXCEPT; the 2025 short answer asks analyser
parts and advantages), MCQ 8 (definition of calibration; the 2023 MCQ gives the definition and asks the term - different
options), MCQ 13 (umbrella name Romanowsky; live MCQs ask which stain is/ is not Romanowsky), MCQ 20 (purpose of KOH;
live MCQ asks the mounting fluid), MCQs 23-24 (dilutions with other numbers), Case I Q3 (reference ranges of all this
patient's tests including urine and blood counts; the 2019/2022 short answers list chemistry tests only).
Re-layout: Case I without Q1, Q2, Q6 and Q9 (4 x 5 = 20 marks): reference ranges 5 -> 10, alcohol and Gamma GT 5 -> 8,
glucose 5 -> 8, referral tests 5 -> 10, two visits 5 -> 7, satisfaction/ next steps 5 -> 7, so the case still totals 50;
renumbered 1-6. Case values: "Hb 6.5 mg/dl" read as 6.5 g/dl, WBC 10 x 10^3/L and RBC 6 x 10^6/L read as per µL,
"Gamma GT 170 IU/dl" read as IU/L, "Nitrate test" read as nitrite test; "his village" -> her village.
Wording fixed: MCQ 3 stem made general (the printed claim about a "rigorous study" of analysers in Bhutan cannot be
confirmed); MCQ 6 HDL carries cholesterol (not "fatty acids") from tissues to the liver; MCQ 10 "Poikiolocytosis";
MCQ 12 "figures" -> fingers; MCQ 18 H2SO4/ degree signs; MCQ 20 the claim that KOH mount is "only the technique
available" at district hospitals and BHUs removed; MCQ 23 H2SO4.
Replaced by new MCQs (marked new): 11 (3.8% citrate for ESR - the intended option gives a correction factor of 1.1,
which belongs to the 9:1 coagulation tube; ESR blood is 4:1), 14 (Leishman cell descriptions - both c (lymphocyte) and
d (monocyte cytoplasm is grey-blue, not pink) are incorrect), 16 (BSC for Risk Group 3 - Class I and Class II are both
acceptable (WHO Laboratory Biosafety Manual)), 26 (karyopyknotic index - no option gives the correct definition, the
percentage of superficial cells with pyknotic nuclei), 29 (purposes of fixation EXCEPT - option c is arguable),
30 (factors not affecting processing - "amount of fixative" and "type of disease" both arguable).
Figure: MCQ 15 blood smear (three arrows on banana-shaped Plasmodium falciparum gametocytes), cropped from the paper:
public/papers/me/tech3-mlt-2016-smear.png.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2016, batch 1"
GROUP_TAG = "mlt2016"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "medical-laboratory-technology"
ADDS_TO_PAPER = True  # 2025 is the latest MLT paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2016 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Medical Laboratory Technology"

MCQ = r"""[
{
"n": 1,
"stem": "For the follow up of diabetic treatment, HbA1c is commonly prescribed by the physician because",
"opts": [
"fasting and postprandial sugar has no diagnostic roles after the diabetic treatment is started.",
"HbA1c test becomes more sensitive than fasting and post prandial sugar test after the treatment is started.",
"High HbA1c level reflects an average concentration of glucose present in the blood circulation over the last three months.",
"HbA1c is only the test recommended by WHO for follow up of treatment for diabetic patients."
]
},
{
"n": 2,
"stem": "Kinetic method of measurement in chemistry involves",
"opts": [
"recording of absorbance at the certain interval of time during the reactions.",
"recording of absorbance at the fixed time when the reaction is about to be completed.",
"recording of absorbance at the fixed time when the reaction is completed.",
"recording of absorbance at the beginning of the reaction."
]
},
{
"n": 3,
"stem": "All the major hospitals and Referral Hospitals in Bhutan have been provided with automated analyzers in clinical chemistry and hematology following a rigorous study on the cost effectiveness, performance characteristics and other advantages. All the following are the advantages of automation EXCEPT:",
"opts": [
"High throughput to generate results in short time.",
"Saves time and labor that improves results TAT and delivery of the reports.",
"Generate results of high accuracy and precision.",
"Cost effective to be used by entire laboratories in the country."
]
},
{
"n": 4,
"stem": "Molarity of the solution is defined as",
"opts": [
"the number of moles of a substance per liter of solution.",
"the number of moles of solute per kilogram of solvent.",
"number of grams of substance per liter of solution.",
"number of grams of solute per kilogram of solvent."
]
},
{
"n": 5,
"stem": "Internal Quality Control (IQC) is an integral part of laboratory procedure to ensure reliable results. To establish this IQC system, Coefficient of Variation (CV) is an important parameter that reflects the precision of the measurement system. Choose any pair of the following parameters which can be used to calculate CV:",
"opts": [
"Variance and mean",
"Median and variance",
"Standard deviation and the mean",
"Variance and reportable range"
]
},
{
"n": 6,
"stem": "One of the lipoproteins is called a “Good Cholesterol” because it transports fatty acids from peripheral tissues to the liver for metabolism. Choose the “Good Cholesterol” from the following:",
"opts": [
"Chylomicron",
"Very Low Density Lipoprotein Cholesterol (VLDL)",
"Low density Lipoprotein Cholesterol (LDL)",
"High Density Lipoprotein (HDL)"
]
},
{
"n": 7,
"stem": "In the quality control system, closeness of agreement between independent results of measurement obtained under stipulated conditions is termed as",
"opts": [
"Target value",
"Precision",
"Bias",
"Accuracy"
]
},
{
"n": 8,
"stem": "Calibration is defined as the process of",
"opts": [
"analyzing quality control material to validate daily results by checking precision and accuracy.",
"measurement of carry-over of the equipments to determine the amount of cross contamination.",
"setting or correcting of a measuring device by adjusting it to conform to a known and unvarying measure value.",
"setting the wavelength and measurement units of the analyzers."
]
},
{
"n": 9,
"stem": "Widely accepted normal value of hemoglobin for female age greater than 18 years is",
"opts": [
"14-16g/dl",
"12 to 15g/dl",
"14-15 g/dl",
"13-16 g/dl"
]
},
{
"n": 10,
"stem": "Variation in the SIZE and SHAPE of RBCs are termed as",
"opts": [
"Anisocytosis and Poikiolocytosis respectively",
"Poikiolocytosis and Acanthocytosis respectively",
"Poikiolocytosis and Anisocytosis respectively",
"Anisocytosis and Acanthocytosis respectively"
]
},
{
"n": 11,
"stem": "3.8% Sodium citrate solution is utilized as anticoagulant in blood sample for ESR tests but not for Complete Blood Count (CBC) analysis because",
"opts": [
"3.8% Sodium citrate is ineffective anticoagulant for blood samples meant for CBC analysis.",
"3.8% Sodium citrate solution affects the volume of the blood decreasing the WBCs and RBC counts which needs to be multiplied by the factor of 1.1.",
"3.8% Sodium citrate cause shrinking of all the cells in the blood, thus giving errors in the counts by the analyzers.",
"use of 3.8% Sodium citrate has been recommended internationally only for ESR but not for CBC."
]
},
{
"n": 12,
"stem": "For capillary blood collection using a finger prick method, selection of finger is important to ensure adequate sample and avoid discomfort to the patients. For this reason, middle and ring fingers are commonly chosen for the purpose. Choose the INCORRECT statement of reasons for choosing the suitable finger for capillary blood collection.",
"opts": [
"middle or ring fingers are most desirable site because these two figures are completely free of nerve endings but has more capillary network.",
"index finger is not recommended because it is more sensitive due to presence of increased number of nerve endings.",
"the fifth finger or little finger is not used as the tissue on this finger is considerably thinner than that on other fingers.",
"thumb or the first finger is not used because of presence of calluses which is hard to reach the capillary by the lancet."
]
},
{
"n": 13,
"stem": "Leukocytes in fresh blood smear take different stains. Some are basophilic; others are acidophilic while some cells accept neutral stain. Therefore, the stain used is combination of these three characteristics. The common name for such stains used in hematology is called as",
"opts": [
"Leishman stain",
"Giemsa’s stain",
"Romanowsky stain",
"Wright’s stain"
]
},
{
"n": 14,
"stem": "Choose the INCORRECT description of the following cells seen under the high power field in blood smear stained with Leishman stain.",
"opts": [
"Neutrophils: Purple coloured nuclei with pink cytoplasm",
"Eosinophil: Faint pink cytoplasm with purple nucleus and orange granules.",
"Lymphocyte: Dark blue cytoplasm with light blue nucleus.",
"Monocytes: Pinkish cytoplasm with purple colour nucleus."
]
},
{
"n": 15,
"stem": "In the following blood smear under the oil emersion field , the object indicated by the three arrows are",
"opts": [
"Poikilocytes",
"Leismania Donavani (LD) bodies",
"Gametocytes of malaria parasites",
"Elongated WBCs"
]
},
{
"n": 16,
"stem": "Which type of biological safety cabinet must be used while handling risk Group-3 organisms?",
"opts": [
"Class I biological safety cabinet",
"Class III biological safety cabinet",
"Class II biological safety cabinet",
"Clean bench (Laminar flow)"
]
},
{
"n": 17,
"stem": "All the following organisms are gram negative EXCEPT:",
"opts": [
"E.coli",
"Shigella",
"Pneumococci",
"Klebsiella"
]
},
{
"n": 18,
"stem": "Mycobacterium tuberculosis differs from mycobacterium leprae in terms of morphological features, pathogenesis and mode of transmission. However, the steps of the diagnostic tests are similar with slight difference in use of decolorizing agent. Choose the most appropriate differences between this two organisms in terms of diagnosis and identification:",
"opts": [
"M. tuberculosis appears red in colour whereas M. leprae appear slightly pinkish due to retention of carbol fuchsin.",
"M. tuberculosis is transmitted through aerosols whereas M. leprae is through skin contact.",
"M. tuberculosis is more acid fast which resists 20% H 2SO4 whereas M. leprae is weakly acid fast that resists only 5% H2SO4.",
"The optimum growth temperature for mycobacterium tuberculosis is 30o C - 32oC whereas for M. leprae is 27o C - 30oC."
]
},
{
"n": 19,
"stem": "Which of the following parasites can be transmitted when humans contact with infected dogs feces?",
"opts": [
"Taenia saginata",
"Taenia solium",
"Ascaris lumbricoides",
"Echinococcus granulosus"
]
},
{
"n": 20,
"stem": "KOH wet mount is only the technique available at our District Hospitals and BHU-Is for examination of fugal hyphae and spores. The purpose for using a KOH is to",
"opts": [
"dissolve the keratin to unmask the fungus elements.",
"stain the hyphae and conidia of the fungi.",
"reveal capsules that may be found around yeast cells.",
"kill any bacteria that may be present in the specimen."
]
},
{
"n": 21,
"stem": "Which of the following statement is considered a major incompatibility?",
"opts": [
"Transfuse PRBCs group B to group AB patients",
"Transfuse PRBCs group A to group B patients",
"Transfuse PRBCs group A to group AB patients",
"Transfuse PRBCs group O to group B patients."
]
},
{
"n": 22,
"stem": "Blood group ‘O’ contains",
"opts": [
"A antibodies",
"B antibodies",
"Both A and B antibodies",
"A and B antigens"
]
},
{
"n": 23,
"stem": "To prepare 500ml of 10% H2SO 4 from 40% H 2SO4 , you need to add",
"opts": [
"25ml of 40% H 2SO4 and 475ml distilled water",
"125 ml of 40% H 2SO4 and 375ml distilled water",
"4ml of 40% H2SO 4 and 496 ml distilled water",
"none of the above"
]
},
{
"n": 24,
"stem": "If you add 0.1ml of serum and 1.9ml of diluents, the factor will be",
"opts": [
"1:10",
"1:20",
"1:30",
"1:40"
]
},
{
"n": 25,
"stem": "All the following descriptions are correct for Exofolitive Cytology EXCEPT",
"opts": [
"It is the branch of Cytopathology which involves the study of surface cells from the epithelium and the mesothelial linings.",
"Desquamated cells are scrapped from the surface of an abnormal area for cytological examination.",
"Developed by Georgian Papaniculous who introduced Pap method of cytological screening for malignancies and follow up of cancer treatment.",
"Pap Method is used for staining Histopathological smear to study the pathological features of biopsies."
]
},
{
"n": 26,
"stem": "Hormonal cytology involves evaluation of hormonal effects on proliferation, maturation and desquamation of vaginal cells expressed in indices. Choose the correct description of the karyopyknotic Index (KPI):",
"opts": [
"It is the ratio of superficial cells to intermediate cells to the parabasal cells.",
"It is the ratio of mature eosinophil superficial cells to mature cynophilic squamous cells regardless of nuclear appearance.",
"It is the ratio of mature superficial cells to the mature intermediate cells.",
"It is the ratio of mature squamous cells in clusters of 4 or more cells to the cells lying singly or clusters of less than 4 cells."
]
},
{
"n": 27,
"stem": "An abnormal female with only one X chromosome is termed as",
"opts": [
"Klinefelter’s syndrome",
"Turner’s Syndrome",
"Down Syndrome",
"Edward Syndrome"
]
},
{
"n": 28,
"stem": "Tissue processing in histopathology involves at least six important steps prior to the staining process. Choose the correct tissue processing steps in order from the following:",
"opts": [
"Dehydration- Infiltration-Clearing-Embedding-Sectioning-Mounting.",
"Clearing- Dehydration-Infiltration-Embedding-Sectioning-Mounting.",
"Dehydration-Clearing-Infiltration-Embedding-Sectioning-Mounting.",
"Dehydration- Embedding-Clearing-Infiltration-Sectioning-Mounting."
]
},
{
"n": 29,
"stem": "All the following are the purposes of fixation of the biopsies EXCEPT",
"opts": [
"To preserve the cells and maintain close to life-like state.",
"To prevent autolysis and stabilize the cellular and tissue constituents.",
"To improve the clarity of nucleus and cytoplasm for microscopic examination.",
"To ovoid bacterial decomposition."
]
},
{
"n": 30,
"stem": "Various factors influence the rate of tissue processing. Choose the factors which doesn’t have effect on the tissue processing steps in histopathology.",
"opts": [
"Amount of fixatives.",
"Environmental temperature.",
"Viscosity and thickness of tissues.",
"Types of diseases."
]
}
]"""

FIX = {
    3: {"stem": "Automated analysers are used in clinical chemistry and haematology in the major and referral hospitals. All the following are advantages of automation EXCEPT:"},
    6: {"stem": "One of the lipoproteins is called \"good cholesterol\" because it transports cholesterol from the peripheral tissues to the liver for metabolism and excretion. Choose the \"good cholesterol\" from the following:"},
    10: {"opts": ["Anisocytosis and poikilocytosis respectively", "Poikilocytosis and acanthocytosis respectively", "Poikilocytosis and anisocytosis respectively", "Anisocytosis and acanthocytosis respectively"]},
    12: {"opts": ["middle or ring fingers are the most desirable sites because these two fingers are completely free of nerve endings but have a richer capillary network.",
                  "the index finger is not recommended because it is more sensitive due to the presence of an increased number of nerve endings.",
                  "the fifth (little) finger is not used as the tissue on this finger is considerably thinner than that on the other fingers.",
                  "the thumb is not used because of calluses, which make it hard to reach the capillaries with the lancet."]},
    15: {"stem": "In the following blood smear seen under the oil immersion objective, the objects indicated by the three arrows are",
         "opts": ["Poikilocytes", "Leishmania donovani (LD) bodies", "Gametocytes of malaria parasites", "Elongated WBCs"],
         "image": "/papers/me/tech3-mlt-2016-smear.png"},
    18: {"stem": "Mycobacterium tuberculosis differs from Mycobacterium leprae in morphological features, pathogenesis and mode of transmission. However, the steps of the diagnostic staining are similar, with a slight difference in the decolourising agent. Choose the most appropriate difference between these two organisms in terms of diagnosis and identification:",
         "opts": ["M. tuberculosis appears red whereas M. leprae appears slightly pinkish due to retention of carbol fuchsin.",
                  "M. tuberculosis is transmitted through aerosols whereas M. leprae is transmitted through skin contact.",
                  "M. tuberculosis is more acid-fast and resists 20% H₂SO₄, whereas M. leprae is weakly acid-fast and resists only 5% H₂SO₄.",
                  "The optimum growth temperature for M. tuberculosis is 30-32 °C whereas for M. leprae it is 27-30 °C."]},
    20: {"stem": "A KOH wet mount is used to examine specimens (skin, hair, nail) for fungal hyphae and spores. The purpose of using KOH is to"},
    23: {"stem": "To prepare 500 ml of 10% H₂SO₄ from 40% H₂SO₄, you need",
         "opts": ["25 ml of 40% H₂SO₄ and 475 ml distilled water", "125 ml of 40% H₂SO₄ and 375 ml distilled water", "4 ml of 40% H₂SO₄ and 496 ml distilled water", "none of the above"]},
    24: {"stem": "If you add 0.1 ml of serum to 1.9 ml of diluent, the dilution will be"},
}
KEY = {
    1: ("c", "HbA1c (glycated haemoglobin) reflects the average blood glucose over the previous 2-3 months (the life span of red cells), so it shows long-term control; fasting and post-prandial glucose are still used for day-to-day monitoring."),
    3: ("d", "Automation gives high throughput, faster turnaround and better precision, but analysers are expensive to buy, run and maintain, so they are not cost-effective for every (small) laboratory in the country."),
    6: ("d", "HDL carries cholesterol from the peripheral tissues back to the liver (reverse cholesterol transport), so a high HDL protects against atherosclerosis - 'good cholesterol'. LDL carries cholesterol to the tissues ('bad cholesterol')."),
    8: ("c", "Calibration is setting or correcting a measuring instrument by adjusting it to agree with standards (calibrators) of known value. Running QC material checks the calibration; it is not calibration itself."),
    10: ("a", "Anisocytosis = variation in red cell size; poikilocytosis = variation in red cell shape. Acanthocytes are one type of poikilocyte (spiky cells)."),
    12: ("a", "No finger is free of nerve endings - the statement in a is incorrect. The middle or ring finger of the non-dominant hand is used because it is less sensitive than the index finger, has enough tissue depth (unlike the little finger) and no thick calluses or pulse (thumb)."),
    13: ("c", "Romanowsky stains are neutral stains made from eosin (acidic) and methylene blue with its oxidation products (azures, basic), which give the different colours of nuclei and granules. Leishman, Giemsa, Wright's and Field's stains are all Romanowsky stains."),
    15: ("c", "The arrows point to crescent (banana)-shaped bodies with dark pigment lying free among the red cells - the gametocytes of Plasmodium falciparum. LD bodies are small oval amastigotes inside macrophages."),
    17: ("c", "Pneumococcus (Streptococcus pneumoniae) is a Gram-positive lanceolate diplococcus. E. coli, Shigella and Klebsiella are Gram-negative bacilli (Enterobacterales)."),
    18: ("c", "In Ziehl-Neelsen staining M. tuberculosis is decolourised with 20-25% sulphuric acid (or acid-alcohol), while the weakly acid-fast M. leprae is decolourised with only 5% sulphuric acid. Option b is true but is not about laboratory diagnosis."),
    19: ("d", "Humans are accidental intermediate hosts of Echinococcus granulosus: they swallow eggs passed in the faeces of infected dogs, which leads to hydatid cysts. Taenia saginata and T. solium are acquired by eating undercooked beef or pork; Ascaris from human faecal contamination."),
    20: ("a", "10-20% potassium hydroxide digests (clears) keratin and cellular debris of skin, hair and nail, so the fungal hyphae and spores, which resist KOH, become visible. KOH does not stain them."),
    22: ("c", "Group O red cells have neither A nor B antigen, so the plasma contains both anti-A and anti-B antibodies."),
    23: ("b", "C1V1 = C2V2: 40% x V1 = 10% x 500 ml, so V1 = 125 ml of 40% acid made up to 500 ml (about 375 ml water). Always add the acid slowly to the water, never water to acid."),
    24: ("b", "Dilution = volume of sample / total volume = 0.1 / (0.1 + 1.9) = 0.1 / 2.0 = 1:20 (dilution factor 20)."),
    27: ("b", "Turner syndrome is 45,X - a phenotypic female with only one X chromosome (short stature, webbed neck, streak ovaries). Klinefelter is 47,XXY; Down is trisomy 21; Edwards is trisomy 18."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Heparinised blood is unsuitable for making blood films stained with Romanowsky stains because heparin", [
        "gives a blue background to the stained film",
        "haemolyses the red cells",
        "chelates calcium and shrinks the white cells",
        "dissolves the platelets"], "a",
            "Heparin (which acts with antithrombin) is fine for many chemistry tests, but in Romanowsky-stained films it gives a diffuse bluish background and can clump leucocytes and platelets. EDTA, which chelates calcium, is the anticoagulant of choice for blood counts and films."),
    new_mcq(2, T, "In a Leishman-stained blood film, the largest normal leucocyte, with a kidney-shaped or folded nucleus and grey-blue 'ground-glass' cytoplasm, is the", [
        "monocyte", "small lymphocyte", "neutrophil", "basophil"], "a",
            "Monocytes (about 15-20 µm) are the largest normal white cells; the nucleus is indented, kidney-shaped or folded, and the abundant cytoplasm is grey-blue with fine granules and sometimes vacuoles. Small lymphocytes have a round dark nucleus and a thin rim of sky-blue cytoplasm."),
    new_mcq(3, T, "The HEPA filters used in biological safety cabinets remove particles of 0.3 µm diameter with an efficiency of at least", [
        "99.97%", "90%", "75%", "50%"], "a",
            "A HEPA (high-efficiency particulate air) filter traps at least 99.97% of particles of 0.3 µm (the most penetrating size) and is even more efficient for larger and smaller particles, so it retains bacteria, spores and viruses carried on particles."),
    new_mcq(4, T, "In hormonal (vaginal) cytology, the maturation index expresses", [
        "the percentages of parabasal, intermediate and superficial squamous cells, in that order",
        "the percentage of superficial cells with pyknotic nuclei",
        "the ratio of red (eosinophilic) to blue (cyanophilic) superficial cells",
        "the number of cells lying in clusters of four or more"], "a",
            "The maturation index (MI) is written as parabasal/intermediate/superficial cell percentages (e.g. 0/40/60), counted on at least 100-200 squamous cells; a shift to the right shows oestrogen effect. The percentage of superficial cells with pyknotic nuclei is the karyopyknotic index; red versus blue superficial cells is the eosinophilic index."),
    new_mcq(5, T, "For good fixation of a biopsy in 10% neutral buffered formalin, the volume of fixative should be about", [
        "10-20 times the volume of the tissue",
        "equal to the volume of the tissue",
        "twice the volume of the tissue",
        "just enough to moisten the tissue"], "a",
            "Fixative should be at least 10 and ideally 15-20 times the tissue volume, the container should be large enough, and thick specimens should be sliced so that formalin (which penetrates about 1 mm per hour) reaches all parts before autolysis."),
    new_mcq(6, T, "In paraffin tissue processing, the purpose of the clearing step (for example with xylene) is to", [
        "replace the dehydrating alcohol with a fluid that mixes with both alcohol and paraffin wax",
        "remove water from the tissue",
        "harden the tissue and stop autolysis",
        "stain the nuclei before embedding"], "a",
            "Alcohol (used for dehydration) does not mix with paraffin wax, so it is replaced by a clearing agent such as xylene or toluene that is miscible with both; this makes the tissue translucent ('clear') and allows wax infiltration. Dehydration removes water; fixation hardens the tissue."),
]

C1 = """Case I: Urinary symptoms in a woman with type 2 diabetes
A 52-year-old woman with type 2 diabetes first diagnosed at Jigme Dorji Wangchuck National Referral Hospital (JDWNRH) visits one of the district hospitals. Her medical problems in the past were obesity and hypothyroidism, and she had a history of heavy alcohol use but promised to quit after being diagnosed with type 2 diabetes. She presents now with the following fresh symptoms, which she has suffered since 10 days ago: frequent urge to urinate; burning sensation during urination; lower abdominal pain; frequent headache and fever; weakness and loss of appetite.
She visited one of the BHU-Is twice within a week near her village and was given one course each of amoxicillin and ciprofloxacin at the first and second visits respectively, along with her medicines for hypertension. She reveals that she is under strict diet control and has lost about 10 kg in six months. However, she admits that she drinks alcohol once every week with her friends.
The doctor's physical examination reveals anaemia, with blood pressure of 136/95 mmHg and a regular pulse of 80 beats/min. There was no retinopathy, thyromegaly, hepatomegaly or splenomegaly, and no clinical evidence of congestive heart failure or peripheral vascular disease.
As the district laboratory has limited tests, the following investigations were ordered:
Biochemistry: random blood sugar (RBS) 190 mg/dl; urea 14 mg/dl; creatinine 1.2 mg/dl; AST 50 IU/L; ALT 60 IU/L; total bilirubin 2.1 mg/dl; gamma GT 170 IU/L.
Urine analysis: urine sugar 2+; albumin 2+; WBCs numerous; RBCs 5/hpf; nitrite test positive; casts 3-5/hpf; crystals 5/hpf.
Haematology (blood routine examination done by the manual method): WBC 10 x 10³/µL; RBC 6 x 10⁶/µL; Hb 6.5 g/dl; neutrophils 85%; lymphocytes 12%; eosinophils 3%."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. Write the normal reference ranges (adult, with units) for all the test parameters reported for this patient.", 10,
       [("Biochemistry: RBS about 70-140 mg/dl; urea 15-40 mg/dl (BUN 7-20); creatinine 0.5-1.1 mg/dl (women; men 0.7-1.3)", 2.5),
        ("AST up to 35-40 IU/L; ALT up to 35-40 IU/L; total bilirubin 0.2-1.2 mg/dl; gamma GT women up to about 38 IU/L (men up to about 55-60)", 2.5),
        ("Urine: sugar nil; albumin nil/ trace; WBC 0-5/hpf; RBC 0-2/hpf; nitrite negative; casts nil or occasional hyaline; crystals nil/ few (non-pathological)", 2.5),
        ("Haematology: WBC 4,000-11,000/µL; RBC women 3.8-4.8 x 10⁶/µL (men 4.5-5.5); Hb women 12-15 g/dl (men 13-17); neutrophils 40-75%; lymphocytes 20-40%; eosinophils 1-6%", 2.5)],
       """Reference ranges vary slightly by laboratory and method; typical adult values are:
Biochemistry - random blood sugar about 70-140 mg/dl (a random value of 200 mg/dl or more with symptoms suggests diabetes); urea 15-40 mg/dl (blood urea nitrogen 7-20 mg/dl); creatinine 0.5-1.1 mg/dl in women (0.7-1.3 mg/dl in men); AST 5-35/40 IU/L; ALT 7-35/40 IU/L; total bilirubin 0.2-1.2 mg/dl; gamma glutamyl transferase about 5-38 IU/L in women (up to about 55-60 IU/L in men).
Urine - sugar nil; albumin (protein) nil or trace; pus cells (WBC) 0-5 per high-power field; red cells 0-2 per high-power field; nitrite negative; casts nil or occasional hyaline casts per low-power field; crystals nil or a few normal crystals (e.g. calcium oxalate, urates, phosphates depending on pH).
Haematology - total WBC 4,000-11,000 per µL (4-11 x 10⁹/L); RBC count 3.8-4.8 x 10⁶/µL in women (4.5-5.5 x 10⁶/µL in men); haemoglobin 12-15 g/dl in women (13-17 g/dl in men); differential count - neutrophils 40-75%, lymphocytes 20-40%, eosinophils 1-6%, monocytes 2-10%, basophils 0-1%."""),
    it("2. The patient admits an occasional drink with her friends. Is there any indication of an adverse effect of her drinking on her health? What is indicated by the gamma GT result for this patient?", 8,
       [("Yes: raised gamma GT (170 IU/L, about 4-5 times normal), AST and ALT and bilirubin (2.1 mg/dl) show liver injury/ cholestasis; anaemia may be partly alcohol-related (nutrition, bleeding)", 3),
        ("Gamma GT is a sensitive marker of alcohol intake (enzyme induction) - such a high value suggests heavier/ regular drinking than she admits (or recent binge); falls within 2-6 weeks of stopping", 3),
        ("Other causes of raised GGT to consider: obesity/ fatty liver (NAFLD, common in type 2 diabetes), drugs (enzyme inducers), biliary obstruction; AST:ALT < 1 here - so confirm with history, ALP, USG; advise to stop alcohol", 2)],
       """Yes. Her liver tests are abnormal: gamma GT 170 IU/L (about four to five times the upper limit for women), AST 50 IU/L and ALT 60 IU/L (mildly raised) and total bilirubin 2.1 mg/dl (raised). This shows liver cell injury with some cholestasis, which can be caused by alcohol. Alcohol also worsens glucose control (risk of hypoglycaemia with drugs, extra calories), raises blood pressure (136/95 mmHg), interacts with her drugs and may contribute to the anaemia (poor nutrition, folate deficiency, gastritis/ bleeding, bone marrow suppression).
Gamma GT is a microsomal enzyme induced by alcohol; it is the most sensitive routine marker of regular alcohol intake. A value this high suggests that she drinks more, or more often, than she admits (or had a recent heavy session), with alcoholic liver injury. After stopping alcohol GGT falls over about 2-6 weeks, so it can be used to monitor abstinence.
However, GGT is not specific: it is also raised in fatty liver disease (very common with obesity and type 2 diabetes), biliary obstruction, and with enzyme-inducing drugs. Her AST:ALT ratio is below 1 (typical alcoholic injury gives a ratio above 2), so non-alcoholic fatty liver may contribute. Confirm with a careful alcohol history, ALP, albumin, MCV/ CDT and liver ultrasound, and advise her to stop drinking completely."""),
    it("3. What could be the reasons for the slight increase in glucose in this patient despite her strict diet control plan? What correlation makes you confident that the glucose result is correct for this patient?", 8,
       [("Reasons: stress hyperglycaemia of acute infection (UTI/ fever - cortisol, catecholamines); random sample possibly after a meal; irregular/ inadequate diabetes medicines or progression of disease; alcohol; hypothyroidism/ other drugs", 4),
        ("Correlation: urine sugar 2+ - glucose above the renal threshold (about 180 mg/dl) agrees with RBS 190 mg/dl; clinical picture (weight loss, infection); confirm with fasting glucose/ HbA1c and correct sample (fluoride tube, prompt analysis), IQC within limits", 4)],
       """Reasons for the raised glucose (RBS 190 mg/dl) despite diet control:
1. Acute infection and fever (urinary tract infection, possible pyelonephritis) cause stress hyperglycaemia - cortisol, catecholamines, glucagon and inflammatory cytokines increase insulin resistance and hepatic glucose output.
2. The sample is a random one and may have been taken after a meal or a sweet drink.
3. Poor adherence to, or inadequate dose of, antidiabetic drugs, or natural progression of type 2 diabetes with falling beta-cell function (her 10 kg weight loss may reflect poor control rather than diet alone).
4. Alcohol intake (extra calories, effect on the liver), other drugs (e.g. some antihypertensives such as thiazides or beta-blockers, steroids), and untreated/ poorly treated hypothyroidism or stress.
Correlation: the urine sugar is 2+. Glucose appears in the urine only when the blood glucose exceeds the renal threshold of about 160-180 mg/dl, so glycosuria agrees with a blood glucose of 190 mg/dl. The clinical picture (infection, weight loss) also fits. Confidence is increased if the sample was collected in a fluoride (grey-top) tube and analysed promptly (no glycolysis), if the day's IQC was within limits, and if a repeat fasting glucose and HbA1c (the measure of control over 2-3 months) agree."""),
    it("4. Do you think this patient needs to be referred to a higher referral hospital for further laboratory investigation? If yes, write down all the tests which need to be done at the referral hospital.", 10,
       [("Yes - severe anaemia (Hb 6.5), suspected complicated/ resistant UTI (pyelonephritis) after two antibiotic courses, abnormal LFT, diabetes and hypothyroidism need tests not available at the district hospital", 2),
        ("Microbiology: urine culture and antibiotic sensitivity (ESBL), blood culture; urine microscopy for casts type", 2),
        ("Haematology: automated CBC with red cell indices (MCV, MCH), reticulocyte count, peripheral smear, iron studies (ferritin), vitamin B12/ folate, stool occult blood; grouping and cross-matching", 2),
        ("Biochemistry: HbA1c, fasting glucose, lipid profile, renal function with electrolytes/ eGFR, urine albumin:creatinine ratio, full LFT (ALP, albumin, proteins), PT/INR, TSH/ free T4", 2),
        ("Others as indicated: HBsAg/ anti-HCV, amylase/ lipase, CRP; imaging (ultrasound kidney/ liver) and endoscopy by the clinicians", 2)],
       """Yes. She should be referred because she has severe anaemia (Hb 6.5 g/dl) of unknown cause, a urinary tract infection that has not responded to two courses of antibiotics (probably complicated or upper tract infection with a resistant organism), abnormal liver tests, and diabetes, hypertension and hypothyroidism that need full assessment; the district laboratory cannot do these tests.
Tests at the referral hospital:
1. Microbiology: midstream (or catheter) urine culture with antibiotic sensitivity (including ESBL screening); blood culture if febrile; urine microscopy to identify the casts (WBC casts suggest pyelonephritis); vaginal swab if indicated.
2. Haematology: automated complete blood count with red cell indices (MCV, MCH, MCHC, RDW) and platelets, peripheral blood smear, reticulocyte count; iron studies (serum iron, TIBC, ferritin), vitamin B12 and folate; stool for occult blood; ESR/ CRP; blood grouping and cross-matching if transfusion is needed; coagulation tests (PT/INR, APTT).
3. Biochemistry: fasting plasma glucose and HbA1c; lipid profile; renal function tests - urea, creatinine with eGFR, electrolytes (sodium, potassium, chloride, bicarbonate); urine albumin-to-creatinine ratio; complete liver function tests - ALP, direct and indirect bilirubin, total protein and albumin; thyroid function tests (TSH, free T4); amylase/ lipase if abdominal pain persists.
4. Serology: HBsAg and anti-HCV (abnormal liver tests); HIV with consent.
5. The clinicians may also request ultrasound of the kidneys and liver, ECG and endoscopy (if GI blood loss is suspected)."""),
    it("5. Why did the patient have to visit twice with the same symptoms within a week? Explain briefly.", 7,
       [("Antibiotics were given empirically without urine culture and sensitivity - organism probably resistant to amoxicillin (common) and ciprofloxacin (ESBL/ quinolone-resistant E. coli)", 2.5),
        ("Inadequate dose/ duration or poor adherence; possible complicated UTI/ pyelonephritis (fever, casts) needing longer/ parenteral treatment", 1.5),
        ("Diabetes: hyperglycaemia and glycosuria favour bacterial growth and impair neutrophil function/ immunity; possible neurogenic bladder/ incomplete emptying", 2),
        ("Limited diagnostic facilities at BHU; anaemia, alcohol and poor general health delay recovery", 1)],
       """1. Empirical treatment without laboratory confirmation: at the BHU the antibiotics were chosen without urine culture and sensitivity. Many urinary E. coli and Klebsiella strains are now resistant to amoxicillin and often to ciprofloxacin (including ESBL-producing organisms), so the infection did not respond.
2. The infection may be complicated or have spread to the kidney (fever, headache, casts in the urine - pyelonephritis), which needs longer, higher-dose or parenteral treatment; the dose, duration or adherence may also have been inadequate.
3. Diabetes predisposes to persistent and recurrent urinary infection: glucose in the urine (2+) is a good culture medium, hyperglycaemia impairs neutrophil and immune function, and diabetic autonomic neuropathy can cause incomplete bladder emptying.
4. The BHU has very limited laboratory facilities, and her anaemia, alcohol use and poor general health slow recovery. The right approach is urine culture before (or with) the first antibiotic and treatment according to sensitivity."""),
    it("6. If you were suffering from the same condition, would you be satisfied with the investigation and treatment from this hospital? Explain briefly what you would do next.", 7,
       [("Not satisfied: no urine culture/ sensitivity before repeated antibiotics; manual CBC unreliable/ inconsistent (RBC 6 x 10⁶/µL with Hb 6.5 g/dl), no red cell indices/ smear; diabetes control (HbA1c), thyroid and liver not assessed", 3),
        ("Next: request repeat CBC (automated) and quality-checked tests; urine culture and sensitivity, treat with appropriate antibiotic; seek referral for anaemia work-up and further tests", 2.5),
        ("Lifestyle/ self-care: stop alcohol, take diabetes/ thyroid/ BP medicines regularly, adequate fluids, follow-up", 1.5)],
       """No. The investigations were incomplete and partly unreliable:
- Two antibiotics were given without urine culture and sensitivity.
- The manual blood count is internally inconsistent: an RBC count of 6 x 10⁶/µL (high) cannot go with a haemoglobin of 6.5 g/dl (severe anaemia) - one result is wrong (counting or dilution error in the manual method, or wrong sample), so the anaemia has not been properly studied (no red cell indices, smear or iron studies).
- Glycaemic control (HbA1c), thyroid status and the cause of the abnormal liver tests were not assessed.
What I would do next: ask for a repeat blood count (preferably on an automated analyser with indices and a smear) and quality-checked tests; insist on urine culture and sensitivity and treatment with the right antibiotic for the full course; ask to be referred to the regional/ national referral hospital for anaemia work-up, HbA1c, renal, liver and thyroid tests and specialist review; meanwhile take my diabetes, thyroid and blood pressure medicines regularly, drink plenty of fluids, stop alcohol completely, eat a healthy diet and return for follow-up and repeat urine testing after treatment."""),
])
PATTERN = STANDARD
