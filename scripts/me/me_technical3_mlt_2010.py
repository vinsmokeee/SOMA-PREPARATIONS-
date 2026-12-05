"""ME Technical Paper III (Subject Specialisation Paper), Medical Laboratory Technology, BCSE 2010 - real paper ('Medical
Technology/ Biomedical science'; RCSC PDF with a text layer; exam date 24 November 2010, read on the cover). All 8 of 8
pages present; questions taken from the text layer and checked against the page images. No figures.
Same layout as the 2025 paper (the latest: 30 MCQ x 1, 4 short answers x 5, Case I or Case II x 50), so the paper is ADDED
to the pattern.
Re-layout: short answers printed as single 5-mark questions (kept). Case 1 as printed: a-e, 10 marks each = 50 (numbered
1.-5.; the extra case information printed between the asks is given in the case text in order). Case 2 was printed with six
asks a-f (8 + 12 + 10 + 5 + 5 + 10 = 50); the two 5-mark asks d (tests to check the negative culture) and e (causes of a
false-negative culture) are joined into one 10-mark question with parts (i) and (ii), so the case has five questions
(8 + 12 + 10 + 10 + 10 = 50).
Repeats (already live for MLT; recorded as 2010 appearances, NOT loaded and NOT padded): MCQ 3 (renal threshold of glucose
= live 2012 'The renal threshold of glucose is'), MCQ 11 (role of haematoxylin in H&E = stains nuclei; live 2015 MCQ
'Haematoxylin' (stains the nucleus)), MCQ 20 (organism of rheumatic heart disease = Streptococcus pyogenes; live 2015 'The
organism that can cause rheumatic fever and/or glomerulonephritis is'), short answer 3 (principle of Ziehl-Neelsen staining
= live 2025 'Define and describe the principle of the Ziehl-Neelsen (ZN) staining technique ...'). So Part I has 27 MCQs
(18 real + 9 new) and Part II three short answers.
Kept although similar: short answer 4 (principle of INDIRECT ELISA - the live short answer asks what ELISA is and the
principle of the sandwich ELISA); MCQ 26 (HPV and cervical cancer - the live MCQ asks which HPV types cause about 70% of
cervical cancers); MCQ 28 (strain of the 1968 Hong Kong flu - live MCQs ask the 2009 swine flu); MCQ 4 (minimum fasting
hours - the live MCQ asks the normal fasting glucose level); MCQ 23 (drugs resisted in MDR-TB - the live case part asks
methods to confirm MDR-TB); Case 1 (HIV course - the live MCQ asks which cells monitor treatment).
Replaced by new MCQs of the same kind (marked new):
- 5 (normal haemoglobin of an infant: the range depends on the age in months (newborns about 14-24 g/dL, at 2-6 months
  about 9.5-14), so more than one option can be defended) -> N1 (WHO anaemia cut-off for children 6-59 months).
- 7 (urine finding in glomerulonephritis: red cells (and red-cell casts) are the classic finding but granular casts also
  occur - two defensible options) -> N2 (red-cell casts).
- 8 (urine cytology detects cancer/ inflammation/ infection/ all: cytology mainly screens for malignancy but also shows
  inflammation and some infections, so 'all the above' is arguable) -> N3 (Papanicolaou stain).
- 9 ('ideal thickness of tissue section' with options in mm: routine paraffin sections are 3-5 micrometres, and the
  3-5 mm option fits only the thickness of gross slices for fixation - flawed) -> N4 (paraffin wax melting point).
- 13 (principle of the haematology analyser: impedance counters size cells by volume, but optical analysers also use light
  scatter (size and internal complexity), so 'size' and 'all the above' are both defensible) -> N5 (MCV calculation).
- 14 (role of copper sulphate in Benedict's solution: Cu2+ acts as the oxidising agent and is itself reduced, so
  'oxidation' and 'reduction' are both defended) -> N6 (urine ketones).
- 15 (blood component for dengue haemorrhagic fever: current WHO guidance is fluid therapy; platelets are not given
  prophylactically and fresh whole blood or packed cells are given for severe bleeding - out of date/ more than one
  answer) -> N7 (fresh frozen plasma).
- 18 (physical feature that distinguishes amoebic from bacillary dysentery stool: odour, colour, content and form all
  differ) -> N8 (haematophagous E. histolytica trophozoites).
- 24 ('how many immunity systems does the human body have': two (innate and adaptive) is usual, but some texts count
  humoral and cell-mediated plus innate as three) -> N9 (plasma cells).
Keyed with a note: MCQ 16 (lipid profile in obesity) keyed 'all the above' - total cholesterol, triglycerides and LDL are
commonly raised in obesity, triglycerides most consistently; MCQ 21 (AST medium for S. pneumoniae) keyed blood agar -
CLSI uses Mueller-Hinton agar with 5% sheep blood, the only blood-containing option.
Case 1: the paper's CD4 count reads '800/mm3 to 1500/mm3)' (kept as 800-1500/mm3); 'Pneumocystic carinii' is written
Pneumocystis carinii (now named Pneumocystis jirovecii in humans), '390C' as 39 C. Case 2: the paper gives temperature 98 F
at the BHU although the history says high fever - kept as printed. FLAGGED for a laboratory expert: Case 2 flow chart and
media (standard textbook practice), Case 1 parts 3 and 4 (reasons for CD4 decline and treatment failure).
Small fixes: MCQ 1 'Asparate' -> 'Aspartate'; MCQ 4 'advice' -> 'advise'; MCQ 10 'De-waxing' kept; MCQ 12 'Gardia' ->
'Giardia'; MCQ 17 'painful joints and capillaries' -> 'painful joints'; MCQ 19 'Vibro Cholera' -> 'Vibrio cholerae';
MCQ 21 'Agra' -> 'Agar', 'Streptococcus pneumonia' -> 'pneumoniae'; MCQ 23 'resistance TB' -> 'resistant TB'; MCQ 28
'HongKong' -> 'Hong Kong'; short answers 'Enzyme-link' -> 'enzyme-linked'; Case 1 'herion' -> 'heroin', 'opportunities
infection' -> 'opportunistic infections', 'intensive case' -> 'intensive care'.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2010, batch 1"
GROUP_TAG = "mlt2010"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "medical-laboratory-technology"
ADDS_TO_PAPER = True  # 2025 is the latest MLT paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2010 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Medical Laboratory Technology"

MCQ = r"""[
{"n": 1, "stem": "Which amino acid is negatively charged (at physiological pH)?", "opts": ["Arginine", "Asparagine", "Aspartate", "Alanine"]},
{"n": 2, "stem": "The DNA double helix is held together by which bond?", "opts": ["Covalent bond", "Electrovalent bond", "Hydrogen bond", "All the above"]},
{"n": 4, "stem": "The minimum number of hours you would advise a patient to fast for a fasting blood sugar test is", "opts": ["6 hours", "8 hours", "10 hours", "12 hours"]},
{"n": 6, "stem": "An elevated haematocrit is seen in", "opts": ["Pregnancy", "Severe diarrhoea", "Anaemia", "Malnutrition"]},
{"n": 10, "stem": "What is the next step after tissue sectioning for histopathological examination?", "opts": ["Dehydration", "Rehydration", "De-waxing", "Staining"]},
{"n": 12, "stem": "Which of the following micro-organisms can be seen in stool microscopic examination?", "opts": ["Giardia cyst", "Salmonella", "Rotavirus", "All above"]},
{"n": 16, "stem": "If you perform a lipid profile test for an obese patient, which biochemical parameter will be seen elevated?", "opts": ["Cholesterol", "Triglyceride", "Low density lipoprotein (LDL)", "All the above"]},
{"n": 17, "stem": "Painful joints in a gout patient are caused by", "opts": ["Excessive accumulation of uric acid", "Crystal formation of uric acid", "Irritation by uric acid", "Breakdown of joints by uric acid"]},
{"n": 19, "stem": "The profuse watery ('rice-water') diarrhoea seen in a cholera patient is caused by", "opts": ["Vibrio cholerae", "Vibrio cholerae toxin", "Vibrio cholerae by-products", "All the above"]},
{"n": 21, "stem": "Which medium would you use to carry out antibiotic susceptibility testing of Streptococcus pneumoniae?", "opts": ["Nutrient agar", "Blood agar", "Chocolate agar", "MacConkey agar"]},
{"n": 22, "stem": "What is the role of Gram's iodine in the Gram staining method?", "opts": ["Decoloriser", "Mordant", "Washing", "None of the above"]},
{"n": 23, "stem": "Mycobacterium tuberculosis from a patient with multi-drug-resistant TB (MDR-TB) is resistant to which anti-tuberculosis drugs?", "opts": ["Streptomycin and rifampicin", "Rifampicin and isoniazid (INH)", "Isoniazid and ethambutol", "Streptomycin and ethambutol"]},
{"n": 25, "stem": "Which sample would you collect from polio cases to detect wild poliovirus?", "opts": ["Blood", "Urine", "Stool", "CSF"]},
{"n": 26, "stem": "Human papillomavirus (HPV) is associated with", "opts": ["Breast cancer", "Cervical cancer", "Ovarian cancer", "All the above"]},
{"n": 27, "stem": "How many serotypes does dengue virus have?", "opts": ["Two", "Four", "Six", "Eight"]},
{"n": 28, "stem": "Which influenza strain caused the Hong Kong flu pandemic of 1968-1969?", "opts": ["H1N1", "H1N2", "H2N2", "H3N2"]},
{"n": 29, "stem": "The principle of the rapid pregnancy test kit is based on", "opts": ["Agglutination", "Flocculation", "Immunochromatography", "Precipitation"]},
{"n": 30, "stem": "What are the most common factors that affect the quality of laboratory results?", "opts": ["Pre-analytical factors", "Analytical factors", "Post-analytical factors", "Clinical factors"]}
]"""

KEY = {
    1: ("c", "Aspartate (aspartic acid) has a side-chain carboxyl group that is ionised (COO-) at pH 7.4; arginine is positive, asparagine and alanine are neutral."),
    2: ("c", "The two strands are held together by hydrogen bonds between complementary bases (A=T two, G-C three), helped by base stacking; covalent phosphodiester bonds join nucleotides within a strand."),
    4: ("b", "Fasting blood glucose needs no calorie intake for at least 8 hours (usually 8-12 hours overnight; water allowed)."),
    6: ("b", "Severe diarrhoea causes dehydration and loss of plasma volume, so the haematocrit rises (haemoconcentration); pregnancy, anaemia and malnutrition lower it."),
    10: ("c", "After sections are cut, floated and mounted on slides, the paraffin wax is removed (de-waxing in xylene), then the section is rehydrated through alcohols to water and stained."),
    12: ("a", "Giardia cysts (and trophozoites) are seen by microscopy of stool; Salmonella needs culture and rotavirus antigen tests or electron microscopy."),
    16: ("d", "Obesity is commonly associated with raised triglycerides, total cholesterol and LDL (and low HDL)."),
    17: ("b", "Monosodium urate crystals deposit in joints and are phagocytosed by neutrophils, setting off acute inflammation and pain."),
    19: ("b", "Cholera toxin activates adenylate cyclase in intestinal cells (raised cAMP), causing massive secretion of chloride and water - rice-water stools."),
    21: ("b", "S. pneumoniae needs blood for growth; CLSI disc diffusion uses Mueller-Hinton agar with 5% sheep blood."),
    22: ("b", "Gram's iodine is the mordant: it forms a crystal violet-iodine complex that is retained by the thick peptidoglycan of Gram-positive cells."),
    23: ("b", "MDR-TB is defined as resistance to at least isoniazid and rifampicin, the two most powerful first-line drugs."),
    25: ("c", "Poliovirus multiplies in the gut and is shed in stool; two stool samples 24-48 h apart within 14 days of paralysis onset are sent for virus isolation (AFP surveillance)."),
    26: ("b", "Persistent infection with high-risk HPV types (mainly 16 and 18) causes almost all cervical cancers."),
    27: ("b", "There are four dengue virus serotypes (DENV-1 to DENV-4)."),
    28: ("d", "The 1968 Hong Kong pandemic was caused by influenza A(H3N2); the 1957 Asian flu was H2N2 and 1918 and 2009 were H1N1."),
    29: ("c", "Rapid pregnancy strips are lateral-flow immunochromatographic assays detecting hCG with labelled antibodies."),
    30: ("a", "Most laboratory errors (about 60-70%) occur in the pre-analytical phase - wrong patient identification, sample collection, transport and storage."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T)
for q in Q:
    if q["key"] == "M16":
        q["issues"] = ["Keyed 'all the above': cholesterol, triglycerides and LDL are commonly raised in obesity (triglycerides most consistently). Check the key."]
Q += [
    new_mcq(1, T, "According to WHO, anaemia in children aged 6-59 months is a haemoglobin concentration below",
            ["11.0 g/dL", "12.0 g/dL", "13.0 g/dL", "10.0 g/dL"], "a",
            "WHO cut-offs: children 6-59 months and pregnant women below 11.0 g/dL; children 5-11 years 11.5; non-pregnant women 12.0; men 13.0 g/dL."),
    new_mcq(2, T, "Red blood cell casts in a urine sediment indicate bleeding from the",
            ["Glomeruli (e.g. glomerulonephritis)", "Urinary bladder", "Urethra", "Prostate"], "a",
            "Casts form in the renal tubules; red cells that leak through damaged glomeruli are trapped in them, so red-cell casts point to glomerular disease. Bleeding from the bladder or urethra gives red cells without casts."),
    new_mcq(3, T, "The Papanicolaou (Pap) stain is used mainly for",
            ["Cytology smears, to detect abnormal and malignant cells", "Acid-fast bacilli in sputum", "Malaria parasites in blood films", "Capsules of Cryptococcus in CSF"], "a",
            "The Pap stain (haematoxylin with OG-6 and EA counterstains) shows nuclear detail and cytoplasmic maturation in cervical and other cytology smears."),
    new_mcq(4, T, "Paraffin wax used for routine embedding of tissues has a melting point of about",
            ["56-58 C", "37 C", "80-85 C", "100 C"], "a",
            "Routine histology paraffin melts at about 56-58 C; the wax bath is kept a few degrees above its melting point to avoid overheating the tissue."),
    new_mcq(5, T, "The mean cell volume (MCV) is calculated from",
            ["Haematocrit divided by the red cell count", "Haemoglobin divided by the red cell count", "Haemoglobin divided by the haematocrit", "Red cell count divided by the haematocrit"], "a",
            "MCV (fL) = haematocrit (L/L) / red cell count (x10^12/L) x 1000; Hb/RBC gives MCH and Hb/Hct gives MCHC."),
    new_mcq(6, T, "Ketone bodies in urine are detected with",
            ["Sodium nitroprusside (Rothera's test or reagent strip)", "Benedict's reagent", "Sulphosalicylic acid", "Ehrlich's reagent"], "a",
            "Acetoacetate (and acetone) give a purple colour with sodium nitroprusside in alkali; Benedict's detects reducing sugars, sulphosalicylic acid protein and Ehrlich's reagent urobilinogen."),
    new_mcq(7, T, "Fresh frozen plasma is the blood component of choice to replace",
            ["Coagulation factors", "Red cells", "Platelets", "White cells"], "a",
            "FFP contains all the plasma clotting factors and is used for bleeding with multiple factor deficiencies (e.g. liver disease, DIC, warfarin reversal when concentrates are unavailable)."),
    new_mcq(8, T, "Trophozoites of Entamoeba histolytica that contain ingested red blood cells in a fresh stool specimen indicate",
            ["Invasive intestinal amoebiasis (amoebic dysentery)", "Harmless carriage of a commensal amoeba", "Bacillary dysentery", "Giardiasis"], "a",
            "Erythrophagocytic trophozoites are characteristic of invasive E. histolytica; the commensal E. dispar and E. coli do not ingest red cells."),
    new_mcq(9, T, "Antibodies are produced by",
            ["Plasma cells derived from B lymphocytes", "T helper cells", "Neutrophils", "Macrophages"], "a",
            "Activated B lymphocytes differentiate into plasma cells, which secrete antibodies (immunoglobulins); T helper cells help B cells but do not make antibody."),
]

SA = [
    ("Describe the principle of the sulphosalicylic acid method to determine protein in urine.",
     [("Principle: sulphosalicylic acid (3-5% SSA) is an acid protein precipitant - it denatures the proteins (lowers pH below their isoelectric point/ neutralises charges), which precipitate and make the urine turbid", 2),
      ("Turbidity proportional to protein concentration: graded (negative, trace, 1+ to 4+) or read by turbidimetry against standards; detects albumin, globulins and Bence Jones protein (unlike dipsticks, which detect mainly albumin)", 2),
      ("Procedure points: clear (centrifuged) urine mixed with equal volume of SSA; false positives - X-ray contrast media, some drugs (penicillins, sulphonamides, tolbutamide), very alkaline urine may give false negatives", 1)],
     """Principle: sulphosalicylic acid (usually 3% or 5% SSA) is a strong acid protein precipitant. When it is added to urine it denatures any protein present (the acid neutralises the protein's charges and disrupts its structure), and the denatured protein comes out of solution as a fine white precipitate. The degree of turbidity is proportional to the protein concentration.
Method: clear (centrifuged or filtered) urine is mixed with an equal volume of SSA (or a few drops of 20% SSA added to urine) and examined against a dark background. Results are graded: no turbidity - negative; faint turbidity - trace (about 5-20 mg/dL); then 1+ to 4+ (dense precipitate, over about 500 mg/dL). The turbidity can also be measured in a photometer against standards for a semi-quantitative result.
Significance: SSA precipitates all proteins - albumin, globulins and Bence Jones protein - whereas reagent strips detect mainly albumin, so SSA is used to confirm strip results and to detect light chains. False positives occur with X-ray contrast media and some drugs (penicillins, sulphonamides, tolbutamide) and with turbid urine; highly alkaline urine should be acidified."""),
    ("Describe the principle of the glucose oxidase method to determine glucose concentration in blood.",
     [("Step 1: glucose oxidase (GOD) oxidises beta-D-glucose in the presence of O2 and water to gluconic acid (gluconolactone) and hydrogen peroxide", 2),
      ("Step 2 (Trinder reaction): peroxidase (POD) uses the H2O2 to oxidatively couple 4-aminoantipyrine with phenol (chromogen) to give a red-pink quinoneimine dye", 2),
      ("Measurement: absorbance at about 505 nm (500-510) proportional to glucose concentration, compared with a standard; specific for glucose; sample in fluoride tube/ separated promptly (alternative: O2 electrode)", 1)],
     """The glucose oxidase-peroxidase (GOD-POD) method is an enzymatic, specific method for glucose.
1. Glucose oxidase (GOD) catalyses the oxidation of beta-D-glucose by oxygen: glucose + O2 + H2O -> gluconic acid (via gluconolactone) + H2O2. Mutarotase may be added to convert alpha-glucose to the beta form.
2. Peroxidase (POD) then uses the hydrogen peroxide formed to oxidise a chromogen. In the Trinder reaction, 4-aminoantipyrine and phenol are coupled to form a red-pink quinoneimine dye: 2 H2O2 + 4-aminoantipyrine + phenol -> quinoneimine + 4 H2O.
3. The intensity of the colour, measured at about 505 nm after incubation (e.g. 10 minutes at 37 C), is directly proportional to the glucose concentration of the sample; the result is calculated by comparison with a glucose standard: glucose = (absorbance of test / absorbance of standard) x concentration of standard.
The method is specific for glucose (other sugars do not react). Blood is collected in fluoride-oxalate tubes (or serum separated quickly) to stop glycolysis; strong reducing substances (ascorbic acid, uric acid, bilirubin) can interfere with the peroxidase step. In some analysers the oxygen consumed is measured with an oxygen electrode instead."""),
    ("Describe the principle of indirect enzyme-linked immunosorbent assay (ELISA).",
     [("Antigen coated (adsorbed) on the wells of a microtitre plate; free sites blocked (e.g. BSA/ milk protein); washing between steps", 1.5),
      ("Patient serum added: specific antibody (primary) binds the antigen; unbound washed off", 1),
      ("Enzyme-labelled anti-human immunoglobulin (secondary antibody/ conjugate, e.g. HRP or ALP) added, binds the bound antibody; excess washed off", 1),
      ("Substrate (e.g. TMB/ OPD with H2O2, or pNPP) added -> colour; reaction stopped (acid); absorbance read (e.g. 450 nm); colour proportional to amount of specific antibody; used to detect antibodies (e.g. anti-HIV, HBV, dengue IgG)", 1.5)],
     """The indirect ELISA detects (and measures) specific antibodies in a patient's serum.
1. Coating: a known antigen (e.g. HIV antigen) is adsorbed onto the wells of a polystyrene microtitre plate. The remaining binding sites are blocked with an unrelated protein (bovine serum albumin, casein/ skimmed milk) to prevent non-specific binding. The plate is washed.
2. Primary antibody: diluted patient serum is added and incubated. If it contains antibodies against the antigen, they bind to it. Unbound serum proteins are removed by washing.
3. Conjugate (secondary antibody): an enzyme-labelled anti-human immunoglobulin (for example anti-human IgG conjugated to horseradish peroxidase or alkaline phosphatase) is added; it binds to the patient's antibodies that are attached to the antigen. Excess conjugate is washed away.
4. Substrate: a chromogenic substrate is added (TMB or OPD with hydrogen peroxide for peroxidase; p-nitrophenyl phosphate for alkaline phosphatase). The enzyme converts it to a coloured product. The reaction is stopped (e.g. with sulphuric acid) and the absorbance is read in an ELISA reader (450 nm for TMB).
5. Interpretation: the colour intensity is proportional to the amount of specific antibody in the sample; results are compared with negative and positive controls and a cut-off value. The secondary antibody amplifies the signal, because several conjugate molecules can bind each primary antibody. Indirect ELISA is used to screen for antibodies to HIV, hepatitis viruses, dengue and other infections."""),
]
for i, (s, kp, m) in enumerate(SA):
    Q.append(saq(i + 1, T, s, kp, m))

C1 = """CASE STUDY ONE
Mr James Bond (J.B.), a 28-year-old businessman, visited the emergency department of JDWNRH complaining of difficulty in breathing and chills. The patient had a history of intravenous heroin abuse, with an admission to the same hospital three years earlier because of a drug overdose. The doctor advised HIV and HBV tests, and J.B. tested positive for anti-HIV antibody by ELISA. The sample was further subjected to PCR for viral RNA load and to a CD4+ count. The viral RNA was 15,000 copies/mL and the CD4+ cell count was 800-1500/mm3. There was no evidence of opportunistic infection at that time.
The patient was then given HIV medications (two nucleoside reverse transcriptase inhibitors and one viral protease inhibitor) and became steady within a few months. The CD4+ count remained about 800/mm3 and the viral load was less than 100 copies/mL. However, over the next 5 years his CD4+ T cell count gradually declined to 300/mm3 although he had taken his medication regularly. His medication was changed to different reverse transcriptase inhibitors three times, and to a different protease inhibitor once, in an attempt to stop the decline in his CD4+ count. He felt well and worked regularly.
Six years after the initial diagnosis, J.B. began to lose weight. At a clinic visit he complained of a sore throat and had white plaque lesions in his mouth. The CD4 count was 64/mm3 and the viral load was more than 500,000 copies/mL.
He was then admitted to hospital with shallow respiration at 40 breaths per minute and high fever (39 C). He had lost 10 kg of weight since his last visit. A chest radiograph showed a diffuse pneumonia. Intravenous antibiotic was given for presumed Pneumocystis carinii pneumonia. A sputum sample was sent to the laboratory, which confirmed Pneumocystis carinii (now named Pneumocystis jirovecii). Despite intensive care, the patient's pneumonia progressed and he died a few days later."""
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("1. What major risk factor did this patient have for acquiring HIV infection?", 10,
     [("Intravenous (injecting) drug use - heroin - with sharing of needles/ syringes/ equipment contaminated with infected blood", 6),
      ("Explanation: direct inoculation of blood into the bloodstream, very efficient route; drug users also have more unsafe sex/ sex work and other blood-borne infections (HBV, HCV - hence the HBV test)", 4)],
     """The major risk factor was intravenous (injecting) drug use. J.B. injected heroin; drug users commonly share needles, syringes and other injecting equipment (spoons, filters, water). Traces of blood from an infected user remain in the needle and syringe and are injected directly into the bloodstream of the next user, a very efficient route of HIV transmission. Injecting drug users also often have other risks - unsafe sex while intoxicated, exchange of sex for drugs or money - and are at high risk of other blood-borne viruses such as hepatitis B and C, which is why the doctor also requested an HBV test."""),
    ("2. What are the other risk factors for HIV infection?", 10,
     [("Sexual: unprotected vaginal/ anal sex with an infected person, multiple partners, sex work and clients, men who have sex with men, presence of other STIs (ulcers)", 4),
      ("Blood: transfusion of unscreened blood/ products, organ/ tissue transplant, unsterile needles, injections, tattooing, piercing, shaving blades; needlestick injuries in health workers", 3),
      ("Mother-to-child transmission: during pregnancy, delivery and breastfeeding (without prophylaxis/ ART)", 3)],
     """Other risk factors for HIV infection:
1. Sexual transmission (the commonest route worldwide): unprotected vaginal or anal intercourse with an infected person; multiple sexual partners; commercial sex workers and their clients; men who have sex with men; having other sexually transmitted infections, especially those causing genital ulcers, which increase the risk; and partners of people with HIV whose infection is not controlled by treatment.
2. Blood and blood products: transfusion of unscreened blood or clotting factors, organ or tissue transplants from infected donors; use of unsterilised needles, syringes or instruments for injections, tattooing, ear and body piercing, or sharing razors; occupational exposure of health workers through needlestick and sharps injuries or splashes.
3. Mother-to-child (vertical) transmission: from an infected mother to her baby during pregnancy, at delivery or through breastfeeding, especially when the mother is not on antiretroviral therapy.
Social factors such as poverty, migration, lack of awareness, stigma and alcohol and drug use increase risky behaviour."""),
    ("3. What caused the gradual decline in the CD4+ T cell count?", 10,
     [("Continued (low-level) HIV replication despite therapy - virus persists in reservoirs (latently infected memory T cells, lymphoid tissue, brain) and emerging drug-resistant virus/ incomplete suppression", 4),
      ("Mechanisms of CD4 loss: direct killing of infected CD4 cells (cytopathic effect, apoptosis/ pyroptosis), killing by cytotoxic T cells, chronic immune activation and exhaustion, damage to lymphoid tissue and thymus reducing production", 4),
      ("Other factors: poor drug absorption/ interactions, toxicity; CD4 cells destroyed faster than replaced", 2)],
     """The gradual fall in CD4+ T cells, from about 800 to 300/mm3 over five years, was caused by continuing HIV activity that the treatment did not fully control:
1. Persistent and resistant virus: antiretroviral drugs suppress replication but cannot remove the virus from latent reservoirs (resting memory CD4 cells, lymph nodes, gut lymphoid tissue, brain). Low-level replication continued, and HIV's error-prone reverse transcriptase produced mutants resistant to the drugs; resistant virus slowly gained ground (the repeated drug changes suggest the doctors suspected this). Poor absorption, drug interactions or side effects may also have lowered effective drug levels.
2. Destruction of CD4 cells: HIV infects CD4+ T cells through the CD4 receptor and CCR5/CXCR4 co-receptors and kills them directly (viral budding, cytopathic effect, syncytia, apoptosis and pyroptosis); infected cells are also destroyed by cytotoxic T cells and antibody-dependent cytotoxicity.
3. Chronic immune activation: ongoing infection keeps the immune system activated, leading to exhaustion and death of uninfected bystander CD4 cells.
4. Reduced production: damage to lymphoid tissue and the thymus reduces the renewal of CD4 cells.
When the destruction of CD4 cells exceeds their production, the count declines steadily even though the patient feels well."""),
    ("4. What is the likely reason that the anti-HIV drugs given to this patient became ineffective after some time?", 10,
     [("Development of drug resistance: HIV reverse transcriptase is error-prone (no proofreading) and replication is rapid -> many mutations; under drug pressure, resistant mutants (RT and protease mutations) are selected and become dominant", 6),
      ("Cross-resistance between drugs of the same class (switching to other RT/ protease inhibitors did not help); incomplete suppression, adherence lapses or low drug levels encourage resistance; result - viral load rose (>500,000), CD4 fell to 64, AIDS", 4)],
     """The most likely reason is the development of drug resistance. HIV replicates very rapidly (billions of new virions a day) and its reverse transcriptase has no proofreading activity, so it makes many copying errors; every possible single mutation arises every day. When drugs do not suppress replication completely, mutant viruses with changes in the reverse transcriptase or protease genes that reduce drug binding are selected and gradually become the dominant population. Because drugs within the same class share binding sites, resistance to one often gives cross-resistance to others (multi-class or multi-drug resistance), which explains why switching to different reverse transcriptase and protease inhibitors did not help. Low drug levels from missed doses, poor absorption or drug interactions favour this process. The result was virological failure: the viral load rose to over 500,000 copies/mL and the CD4 count fell to 64/mm3, with oral candidiasis (white plaques) and weight loss - progression to AIDS. Resistance testing (genotyping) would guide the choice of a new regimen."""),
    ("5. Why are AIDS patients at high risk of developing opportunistic infections such as Pneumocystis pneumonia?", 10,
     [("CD4+ helper T cells are the coordinators of the immune response; HIV destroys them -> loss of cell-mediated immunity (activation of macrophages, cytotoxic T cells) and of help for B-cell antibody responses", 5),
      ("Below about 200 CD4/mm3 the body cannot control organisms that are normally harmless or latent (Pneumocystis jirovecii, Candida, TB, Toxoplasma, CMV, Cryptococcus); P. jirovecii is common in the environment/ latent in lungs and causes PCP when CD4 < 200; prophylaxis (co-trimoxazole) recommended", 5)],
     """CD4+ T helper cells are the central coordinators of the immune system: they activate macrophages to kill the organisms they have engulfed, help cytotoxic T cells to destroy infected cells and help B cells to produce antibodies. HIV infects and destroys CD4+ cells, so in AIDS (CD4 below 200/mm3, here 64/mm3) cell-mediated immunity collapses and antibody responses are poor.
Opportunistic organisms are microbes that are normally harmless or kept latent by a healthy immune system - Pneumocystis jirovecii, Candida, Mycobacterium tuberculosis, Toxoplasma, cytomegalovirus, Cryptococcus. Pneumocystis is widespread; most people are exposed in childhood and the organism is controlled by CD4 cells and alveolar macrophages. When CD4 cells fall below about 200/mm3, the fungus multiplies in the alveoli, filling them with foamy exudate and causing a diffuse interstitial pneumonia with fever, breathlessness, rapid shallow breathing and hypoxia, as in J.B. That is why people with HIV and a CD4 count below 200/mm3 are given co-trimoxazole prophylaxis, and why early diagnosis and effective antiretroviral therapy to restore CD4 counts are essential."""),
])

C2 = """CASE STUDY TWO
Ms Deki Wangmo, a 16-year-old student, visited Dechencholing BHU complaining of fever with chest pain radiating towards the right shoulder. She had a history of high fever for the past two days. On examination her blood pressure was 120/80 mmHg, pulse 82 beats/minute and temperature 98 F. She was given two tablets of paracetamol stat and admitted to the BHU for observation. One hour later her blood pressure was 130/100 mmHg and temperature 98 F. She was then referred to JDWNRH and examined by a physician. She had high fever with myalgia and projectile vomiting. The physician suspected bacterial meningitis and decided to do a lumbar puncture (LP) for detailed laboratory investigation and confirmation, and to wait for the laboratory results before starting the correct treatment.
After 48 hours, the patient developed neck rigidity and the physician wanted to know the culture and antibiotic susceptibility test results. The culture result was reported negative, but the physician refused to believe it."""
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("1. List four common bacterial pathogens you would expect to isolate from the CSF of this patient.", 8,
     [("Any four, 2 marks each: Neisseria meningitidis; Streptococcus pneumoniae; Haemophilus influenzae (type b); Listeria monocytogenes / Streptococcus agalactiae (group B) / Escherichia coli / Staphylococcus aureus / Mycobacterium tuberculosis (TB meningitis) accepted", 8)],
     """Common bacterial causes of meningitis in an adolescent:
1. Neisseria meningitidis (meningococcus) - Gram-negative diplococci.
2. Streptococcus pneumoniae (pneumococcus) - Gram-positive diplococci.
3. Haemophilus influenzae type b - small Gram-negative coccobacilli (less common now with Hib vaccination).
4. Staphylococcus aureus or Listeria monocytogenes (also accepted: group B streptococcus and Escherichia coli, mainly in newborns, and Mycobacterium tuberculosis in tuberculous meningitis)."""),
    ("2. Prepare a flow chart showing the activities or tests that you would undertake to identify pathogenic bacteria from the CSF sample of this patient.", 12,
     [("Collection and transport: aseptic LP, 3 sterile tubes, sent immediately at room/ body temperature (never refrigerated), processed urgently; macroscopic appearance (turbid/ clear/ blood)", 2),
      ("Centrifuge; cell count and differential (neutrophils), biochemistry (glucose low vs blood glucose, protein high); Gram stain of deposit (and ZN/ India ink if indicated); rapid antigen tests (latex agglutination) or PCR", 4),
      ("Culture: blood agar and chocolate agar in 5-10% CO2 at 35-37 C, MacConkey agar (and broth); examine at 18-24 and 48 h", 3),
      ("Identification and AST: colony morphology, Gram stain, catalase, oxidase, optochin/ bile solubility (pneumococcus), X and V factors (Haemophilus), sugar utilisation (Neisseria), serotyping/ latex; antibiotic susceptibility (disc diffusion/ MIC); report", 3)],
     """Flow chart for CSF bacteriology:
1. Collection: CSF collected aseptically by lumbar puncture into 3 sterile labelled tubes (biochemistry, microbiology, cell count) -> transported to the laboratory immediately at room temperature (never refrigerated, as meningococci and Haemophilus die in the cold) -> processed as an emergency.
2. Macroscopic examination: note appearance - clear, turbid, purulent, blood-stained or xanthochromic.
3. Cell count and differential: count white cells in a counting chamber on uncentrifuged CSF; a high count with mainly neutrophils suggests bacterial meningitis.
4. Centrifuge the CSF (e.g. 3000 rpm, 10-15 min); use the supernatant for biochemistry (glucose - low, below about 40% of blood glucose; protein - raised) and antigen tests, and the deposit for microscopy and culture.
5. Microscopy of the deposit: Gram stain (Gram-negative diplococci = N. meningitidis; Gram-positive lanceolate diplococci = S. pneumoniae; Gram-negative coccobacilli = H. influenzae); ZN stain for AFB and India ink for Cryptococcus if indicated.
6. Rapid tests: latex agglutination for antigens of N. meningitidis, S. pneumoniae, H. influenzae type b and group B streptococcus; PCR where available.
7. Culture: inoculate the deposit on blood agar and chocolate agar (incubated at 35-37 C in 5-10% CO2) and MacConkey agar, plus an enrichment broth; examine at 18-24 h and 48 h.
8. Identification of colonies: colony appearance, Gram stain, catalase and oxidase tests; S. pneumoniae - alpha-haemolysis, optochin sensitivity, bile solubility; N. meningitidis - oxidase positive, glucose and maltose utilisation; H. influenzae - growth only on chocolate agar, needs X and V factors (satellitism); serogrouping by agglutination.
9. Antibiotic susceptibility testing: disc diffusion or MIC (e.g. penicillin, ceftriaxone, chloramphenicol) by CLSI/ EUCAST methods.
10. Report results to the physician at each stage (critical values immediately)."""),
    ("3. Which test results would you communicate to the physician immediately to help them decide on initial treatment, and why?", 10,
     [("Results to phone at once (critical values): CSF appearance, white cell count and differential (neutrophils), Gram stain findings, glucose (low) and protein (high), rapid antigen/ latex result", 6),
      ("Why: bacterial meningitis is a medical emergency - delay in antibiotics increases death and brain damage; culture takes 24-72 h; the Gram stain/ antigen result identifies the likely organism and lets the physician start the right empirical antibiotics (e.g. ceftriaxone) at once and distinguish bacterial from viral/ TB meningitis; also public health (meningococcal - contacts need prophylaxis)", 4)],
     """The results that should be telephoned to the physician immediately, as critical results, are:
1. The CSF appearance (turbid or purulent).
2. The white cell count and differential count (a high count with mainly neutrophils points to bacterial meningitis; lymphocytes suggest viral or tuberculous meningitis).
3. The Gram stain result (e.g. Gram-negative intracellular diplococci suggesting N. meningitidis, or Gram-positive diplococci suggesting S. pneumoniae).
4. CSF glucose (low) and protein (high) compared with blood glucose.
5. The rapid antigen (latex agglutination) or PCR result, if done.
Why: bacterial meningitis is a medical emergency; every hour of delay in starting antibiotics increases the risk of death, deafness and brain damage. Culture and susceptibility results take 24-72 hours. The early results confirm that the meningitis is bacterial and indicate the probable organism, so the physician can start appropriate empirical antibiotics at once (for example a third-generation cephalosporin such as ceftriaxone), add other drugs if needed, and adjust treatment later when culture and susceptibility results arrive. A meningococcal result also needs immediate public health action - chemoprophylaxis for close contacts and notification. (In practice the physician should not wait for laboratory results to start treatment once samples are taken.)"""),
    ("4. (i) Which laboratory test results would you use to correlate with and verify the culture reported negative? (5 marks) (ii) List possible errors or causes in the laboratory procedures that could have led to a false-negative culture. (5 marks)", 10,
     [("(i) Correlate with: CSF cell count and differential (raised neutrophils), Gram stain (organisms seen), glucose low/ protein high, latex antigen test or PCR, blood culture; clinical picture (neck rigidity) - if these indicate bacterial meningitis, the negative culture is likely false", 5),
      ("(ii) Causes: antibiotics given before LP (prior treatment); delay in transport/ processing, CSF refrigerated (fastidious N. meningitidis, H. influenzae die); too small a volume/ not centrifuged; wrong media (no chocolate agar/ X and V factors), no CO2, wrong temperature, plates read too early/ discarded early; expired or poor-quality media, contamination overgrowth; labelling/ clerical errors", 5)],
     """(i) To verify the negative culture I would correlate it with: the CSF white cell count and differential (many neutrophils), the Gram stain of the deposit (bacteria seen), the CSF glucose (low) and protein (high), and the results of rapid antigen tests (latex agglutination) or PCR, which can be positive even when the organisms are dead; also a blood culture taken at the same time and the clinical findings (fever, vomiting, neck rigidity). If these show bacterial meningitis, the negative culture is a false negative.
(ii) Possible causes of a false-negative culture:
1. Antibiotics given before the lumbar puncture (partially treated meningitis).
2. Delay in transport or processing, or the CSF was refrigerated - N. meningitidis and H. influenzae are fragile and die quickly in the cold.
3. Too small a volume of CSF, or the specimen was not centrifuged before culture.
4. Wrong media or conditions: no chocolate agar (H. influenzae needs X and V factors), incubation without CO2, wrong temperature, poor-quality or expired media.
5. Plates read too early or discarded before 48 hours; colonies missed or overgrown by contaminants.
6. Clerical errors - mislabelled samples or wrong report."""),
    ("5. List five viral pathogens that cause encephalitis.", 10,
     [("Any five, 2 marks each: herpes simplex virus (HSV-1, HSV-2); Japanese encephalitis virus; rabies virus; enteroviruses (e.g. enterovirus 71, coxsackie, echo, poliovirus); varicella-zoster virus; measles virus (SSPE); mumps virus; cytomegalovirus; Epstein-Barr virus; HIV; West Nile virus; dengue virus; Nipah virus; tick-borne encephalitis virus", 10)],
     """Five viruses that cause encephalitis:
1. Herpes simplex virus (HSV-1; HSV-2 in newborns) - the commonest cause of sporadic severe encephalitis.
2. Japanese encephalitis virus - a mosquito-borne flavivirus important in South and South-East Asia.
3. Rabies virus.
4. Enteroviruses (enterovirus 71, coxsackieviruses, echoviruses, poliovirus).
5. Varicella-zoster virus.
(Also accepted: measles virus, mumps virus, cytomegalovirus, Epstein-Barr virus, HIV, West Nile virus, dengue virus, Nipah virus, tick-borne encephalitis virus.)"""),
])

PATTERN = STANDARD
