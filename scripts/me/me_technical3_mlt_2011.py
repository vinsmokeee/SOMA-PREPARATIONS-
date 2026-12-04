"""ME Technical Paper III (Subject Specialisation Paper), Medical Laboratory Technology, BCSE 2011 - real paper ('Lab
Technology'; RCSC PDF with a text layer; exam date 30 October 2011). All pages present (cover + pages 1-6 of 6); questions
taken from the text layer and checked against the page images.
Same layout as the 2025 paper (the latest: 30 MCQ x 1, 4 short answers x 5, Case I or Case II x 50), so the paper is ADDED
to the pattern.
Re-layout:
- Short answers were printed without marks per ask; Claude split them: 1 a) composition 3 + b) functions 2; 2 a) RPR 2.5 +
  b) TPHA 2.5; 4 a) steps 3 + b) principle 2. Short answer 3 printed three asks (Coombs test and its importance; why
  voluntary donors are safer; how to encourage voluntary donation); the Coombs ask is a repeat (see below) and is left out,
  so the remaining two asks are marked a) 2.5 + b) 2.5 = 5.
- Section B ('answer ANY one'): Case 1 (fever in a man returning from Gelephu) was printed as one 50-mark essay with three
  asks: 1. possible cause (15), 2. other tests and why (15), 3. life cycle of the pathogen (20) = 50. Case 2 (glucose
  control chart) printed parts a-d with no marks: 1. name of the chart (8), 2. how it is plotted (14), 3. interpretation
  (14), 4. causes of the upward drift and remedies (14) = 50.
Figure: Case 2 Levey-Jennings chart (plasma glucose, March, analyst RD, mean 6.8 mmol/L, SD 0.2 mmol/L, +2SD/ -2SD
'take action' bands, days 1-31, upward drift marked about days 14-25) cropped from page 7 at 300 dpi ->
/papers/me/tech3-mlt-2011-qc-chart.png; all labels read clearly (the mean is printed '6.8mmol/l').
Repeats (already live for MLT; recorded as 2011 appearances, NOT loaded and NOT padded): MCQ 4 (serious complications of
post-streptococcal infection = live 2012 MCQ 5, same stem), MCQ 8 (virus family of the recent swine-origin influenza
pandemic = live 2012 MCQ 9, same stem), MCQ 12 (sexual life cycle of malaria parasites occurs in = live 'The sexual life
cycle of the malaria parasites occurs in'), MCQ 13 (infective stage of the malaria parasite for humans = live 'The usual
infective stage of malaria to man is the'), MCQ 30 (true statement of the Beer-Lambert law = live 2023 'The CORRECT
statement of the Lambert-Beer's Law is'), short answer 3 first ask ('Write about Coombs test and discuss its importance'
= live short answers on the direct and the indirect Coombs test). Part I therefore has 25 MCQs (20 real + 5 new).
Kept although similar: MCQ 11 (scientific name of roundworm; the live 2012 MCQ asks hookworm), MCQ 17 (CD4 cells for
monitoring HIV treatment; the live 2012 MCQ asks what CD4 cells are), MCQ 21 (universal recipient; the live MCQ asks the
universal red-cell donor), short answer 4 (tissue processing steps and principle; live items are MCQs on single steps),
Case 2 (different chart and asks from the live glucose/ AST IQC cases, which are calculations of mean, SD and CV and
rule violations of other charts).
Replaced by new MCQs of the same kind (marked new):
- 19 ('in DNA replication, genetic information is carried by tRNA/ sRNA/ mRNA/ all': mRNA carries information in protein
  synthesis, not in DNA replication - no correct option) -> N1 (DNA polymerase).
- 20 ('thalassaemia is the disorder of HbA/ alpha-Hb/ beta-Hb/ HbF': there are alpha and beta thalassaemias - two
  defensible options) -> N2 (beta-thalassaemia).
- 22 (IQC range without a Levey-Jennings chart is satisfactory: 'No' and 'Not at all' are the same answer) -> N3
  (purpose of external quality assessment).
- 27 (conjugated protein: haemoglobin was meant, but many globulins, e.g. immunoglobulins, are glycoproteins - 'all of
  the above' is also arguable) -> N4 (haem prosthetic group).
- 28 (microcytic anaemia: the key option gives 'MCV < 50 fL', which is not the definition (MCV below about 80 fL)) -> N5.
Small fixes: MCQ 1 'Which of the following bacterial infection causes' -> 'Which of the following bacteria causes'; MCQ 3
'Salmonella typhiA' -> 'Salmonella Typhi'; MCQ 6 'The recent immunization of HiB vaccine in child in our country is
against' -> 'The Hib vaccine given to children protects against' (no longer recent; the fact is unchanged); MCQ 7 'are
called rhabdo virus' -> 'is a rhabdovirus'; MCQ 9 'avain' -> 'avian'; MCQ 11 'Fasiolo hepatica' -> 'Fasciola
hepatica'; MCQ 25 'synthesis of glucose from glycogen' -> 'breakdown of glycogen to glucose' (the key, glycogenolysis,
is unchanged); Case 1 'low plate count' -> 'low platelet count', 'insignificant raise' -> 'insignificant rise'.
Case 1 model answer: malaria (Gelephu, Sarpang, lies in Bhutan's malaria-risk southern belt) with dengue, typhoid and scrub
typhus as differentials; no Bhutan case figures are stated. FLAGGED for a laboratory expert: Case 2 rule reading (12
consecutive points above the mean, days 14-25, the last at about +2SD) read from the printed chart.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2011, batch 1"
GROUP_TAG = "mlt2011"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "medical-laboratory-technology"
ADDS_TO_PAPER = True  # 2025 is the latest MLT paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2011 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Medical Laboratory Technology"
IMG = "/papers/me/tech3-mlt-2011-qc-chart.png"

MCQ = r"""[
{"n": 1, "stem": "Which of the following bacteria causes scarlet fever?", "opts": ["Staphylococcus aureus", "Pseudomonas aeruginosa", "Streptococcus pyogenes", "All of the above"]},
{"n": 2, "stem": "The basic difference between Gram-positive and Gram-negative bacteria shown by the Gram reaction is in their", "opts": ["Cell wall", "Lipopolysaccharides", "Metabolism", "Biochemical reactions"]},
{"n": 3, "stem": "Which of the following bacteria is most efficient in neutralising gastric acidity?", "opts": ["Escherichia coli", "Salmonella Typhi", "Helicobacter pylori", "Acinetobacter baumannii"]},
{"n": 5, "stem": "Which of the following are capsule-forming bacteria?", "opts": ["Escherichia coli", "Klebsiella pneumoniae", "Bacillus anthracis", "All of the above"]},
{"n": 6, "stem": "The Hib vaccine given to children in our country protects against", "opts": ["Streptococcus pneumoniae", "Mycobacterium tuberculosis", "Neisseria meningitidis", "Haemophilus influenzae"]},
{"n": 7, "stem": "Which of the following viruses is a rhabdovirus?", "opts": ["Polio virus", "Measles virus", "Rota virus", "Rabies virus"]},
{"n": 9, "stem": "Which of the following viruses causes the so-called avian flu?", "opts": ["H1N1-2008", "Influenza virus type B", "H5N1", "All of the above"]},
{"n": 10, "stem": "HIV has the following genome:", "opts": ["RNA virus", "DNA virus", "tRNA virus", "None of the above"]},
{"n": 11, "stem": "The scientific name of roundworm is", "opts": ["Ancylostoma duodenale", "Ascaris lumbricoides", "Fasciola hepatica", "None of the above"]},
{"n": 14, "stem": "Elephantiasis is a severe lymphatic disease caused by the following parasite:", "opts": ["LD bodies", "African sleeping sickness worms", "Filarial worms", "Guinea worms"]},
{"n": 15, "stem": "Which of the following immunity is non-specific?", "opts": ["Innate immunity", "Acquired immunity", "Both", "None of them"]},
{"n": 16, "stem": "Immune cells like T cells recognise foreign antigens through", "opts": ["Recognition of auto-antigens", "Differentiation of self and non-self antigens", "Recognition of antibodies", "None of the above"]},
{"n": 17, "stem": "The following immune cells are essential for monitoring treatment in HIV/AIDS patients:", "opts": ["Lymphocytes", "CD4 cells", "Plasma cells", "Leucocytes"]},
{"n": 18, "stem": "The process of synthesis of proteins from amino acids is called", "opts": ["Transcription", "Replication", "Translation", "None of the above"]},
{"n": 21, "stem": "Which of the following are universal blood recipients?", "opts": ["Blood group A+ individuals", "Blood group B+ individuals", "Blood group O+ individuals", "Blood group AB+ individuals"]},
{"n": 23, "stem": "The following enzyme is an indicator of liver damage during toxic or viral hepatitis:", "opts": ["Alanine transaminase (ALT)", "Lactate dehydrogenase (LDH)", "Creatine kinase (CK)", "Glucokinase"]},
{"n": 24, "stem": "Enzymes with different physical properties but catalysing the same characteristic reaction are known as", "opts": ["Catalysts", "Isoenzymes", "Proteins", "Co-factors"]},
{"n": 25, "stem": "The process of breakdown of glycogen to glucose is called", "opts": ["Gluconeogenesis", "Glycogenesis", "Glycogenolysis", "None of the above"]},
{"n": 26, "stem": "The primary structure of proteins is composed of an arrangement of", "opts": ["Nucleic acids", "Amino acids", "Monosaccharides", "Lipoproteins"]},
{"n": 29, "stem": "The prothrombin time (PT) and activated partial thromboplastin time (aPTT) are prolonged in which of the following conditions?", "opts": ["Vitamin B deficiency", "Vitamin K deficiency", "Cancers of skin", "All of the above conditions"]}
]"""
KEY = {
    1: ("c", "Scarlet fever is caused by erythrogenic (pyrogenic) exotoxin-producing strains of Streptococcus pyogenes (group A streptococcus)."),
    2: ("a", "The Gram reaction depends on the cell wall: a thick peptidoglycan layer retains crystal violet (Gram-positive); a thin layer with an outer membrane loses it (Gram-negative)."),
    3: ("c", "H. pylori produces large amounts of urease, which splits urea into ammonia that neutralises the acid around it, letting it live in the stomach."),
    5: ("d", "Klebsiella pneumoniae (polysaccharide) and Bacillus anthracis (poly-D-glutamic acid) form capsules, and many E. coli strains have capsular K antigens (e.g. K1)."),
    6: ("d", "Hib vaccine (part of the pentavalent vaccine) protects against Haemophilus influenzae type b, a cause of meningitis and pneumonia in young children."),
    7: ("d", "Rabies virus is a bullet-shaped rhabdovirus (genus Lyssavirus); polio is a picornavirus, measles a paramyxovirus and rotavirus a reovirus."),
    9: ("c", "Avian (bird) flu in humans is mainly caused by highly pathogenic influenza A H5N1."),
    10: ("a", "HIV is a retrovirus with a single-stranded RNA genome (two copies) that is reverse-transcribed into DNA."),
    11: ("b", "The common roundworm is Ascaris lumbricoides; Ancylostoma duodenale is a hookworm and Fasciola hepatica a liver fluke."),
    14: ("c", "Lymphatic filariasis (elephantiasis) is caused by filarial worms such as Wuchereria bancrofti and Brugia malayi, spread by mosquitoes."),
    15: ("a", "Innate immunity (skin, phagocytes, complement, NK cells) is non-specific; acquired immunity is specific to an antigen."),
    16: ("b", "T cells are selected to tell self from non-self: through their T-cell receptor they recognise foreign peptide presented on self MHC molecules."),
    17: ("b", "The CD4 (T-helper) cell count is used to stage HIV infection and monitor antiretroviral treatment, together with viral load."),
    18: ("c", "Translation is the synthesis of a polypeptide from amino acids on ribosomes, guided by mRNA; transcription makes RNA from DNA."),
    21: ("d", "AB Rh-positive people have no anti-A, anti-B or anti-D antibodies, so they can receive red cells of any ABO/ Rh group: universal recipients."),
    23: ("a", "ALT is mainly in liver cells; it rises sharply in acute viral or toxic hepatitis and is the most liver-specific transaminase."),
    24: ("b", "Isoenzymes (isozymes), e.g. LDH1-LDH5 and CK-MB/ MM/ BB, catalyse the same reaction but differ in structure, charge and tissue distribution."),
    25: ("c", "Glycogenolysis is the breakdown of glycogen to glucose (glucose-1-phosphate); glycogenesis makes glycogen and gluconeogenesis makes glucose from non-carbohydrates."),
    26: ("b", "The primary structure of a protein is the sequence of amino acids joined by peptide bonds."),
    29: ("b", "Vitamin K is needed to make factors II, VII, IX and X, so its deficiency prolongs both PT and aPTT."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "During DNA replication, the enzyme that adds new nucleotides to the growing DNA strand is",
            ["DNA polymerase", "RNA polymerase", "DNA ligase", "Helicase"], "a",
            "DNA polymerase adds nucleotides in the 5' to 3' direction using the parent strand as template; helicase unwinds the helix and ligase joins Okazaki fragments."),
    new_mcq(2, T, "Beta-thalassaemia major is caused by",
            ["Reduced or absent synthesis of beta-globin chains", "Excess synthesis of beta-globin chains", "A defect in haem synthesis", "Deficiency of vitamin B12"], "a",
            "In beta-thalassaemia, mutations reduce (beta+) or abolish (beta0) beta-globin synthesis; excess alpha chains precipitate and cause ineffective erythropoiesis and haemolysis."),
    new_mcq(3, T, "The main purpose of external quality assessment (EQA) in a clinical laboratory is to",
            ["Compare the laboratory's results on the same samples with those of other laboratories or reference values",
             "Check the day-to-day precision of each run before results are released",
             "Calibrate the analyser every morning",
             "Replace internal quality control"], "a",
            "EQA (proficiency testing) checks accuracy by comparing results on identical samples with other laboratories; internal QC checks daily precision and validity of each run."),
    new_mcq(4, T, "Haemoglobin is a conjugated protein because its globin chains are bound to a non-protein prosthetic group, which is",
            ["Haem", "Glucose", "Phosphate", "Cholesterol"], "a",
            "Each globin chain carries a haem group (iron-protoporphyrin), so haemoglobin is a chromoprotein (conjugated protein)."),
    new_mcq(5, T, "In microcytic hypochromic anaemia, such as iron deficiency anaemia, the red cell indices show",
            ["MCV below about 80 fL with low MCH", "MCV above 100 fL with normal MCH", "Normal MCV with high MCHC", "MCV above 100 fL with hypersegmented neutrophils"], "a",
            "Microcytic means MCV below about 80 fL (adult reference about 80-100 fL) and hypochromic means low MCH/ MCHC; MCV above 100 fL is macrocytic (e.g. B12/ folate deficiency)."),
    saq(1, T, """Answer the following on blood.
a) What is the composition of blood? (3 marks)
b) Describe some of its essential functions. (2 marks)""",
        [("a) Plasma about 55%: water about 90-92%, plasma proteins (albumin, globulins, fibrinogen), electrolytes, nutrients (glucose, amino acids, lipids), hormones, gases, wastes (urea, creatinine) (1.5)", 1.5),
         ("a) Formed elements about 45%: red cells (about 4.5-5.5 x 10^12/L), white cells (4-11 x 10^9/L: neutrophils, lymphocytes, monocytes, eosinophils, basophils), platelets (150-400 x 10^9/L) (1.5)", 1.5),
         ("b) Transport: O2 and CO2 (haemoglobin), nutrients, hormones, wastes to kidneys/ liver (1)", 1),
         ("b) Protection and regulation (any two): defence by WBC and antibodies, clotting by platelets and coagulation factors, regulation of pH (buffers), body temperature and fluid/ osmotic balance (1)", 1)],
        "a) Blood is a fluid connective tissue made of plasma and formed elements.\n"
        "Plasma (about 55% of blood volume) is a straw-coloured fluid: about 90-92% water; plasma proteins (albumin - osmotic pressure and transport; globulins - antibodies and transport; fibrinogen - clotting); electrolytes (Na+, K+, Cl-, HCO3-, Ca2+); nutrients (glucose, amino acids, lipids, vitamins); hormones and enzymes; dissolved gases; and waste products such as urea, uric acid and creatinine.\n"
        "Formed elements (about 45%, the haematocrit): red blood cells (about 4.5-5.5 x 10^12/L in men, slightly less in women), containing haemoglobin; white blood cells (4-11 x 10^9/L) - neutrophils, lymphocytes, monocytes, eosinophils and basophils; and platelets (150-400 x 10^9/L).\n"
        "b) Functions:\n"
        "1. Transport - red cells carry oxygen from the lungs to tissues and carbon dioxide back; plasma carries nutrients, hormones, heat and wastes to the kidneys and liver.\n"
        "2. Defence - white cells destroy microbes by phagocytosis and produce antibodies (immunity).\n"
        "3. Haemostasis - platelets and clotting factors stop bleeding.\n"
        "4. Regulation - buffers (bicarbonate, proteins) keep pH about 7.35-7.45; blood distributes heat to regulate body temperature; plasma proteins and electrolytes maintain osmotic pressure and fluid balance."),
    saq(2, T, """Write about the following tests for syphilis carried out in your laboratory.
a) The RPR test. (2.5 marks)
b) The TPHA test. (2.5 marks)""",
        [("a) RPR = rapid plasma reagin: a non-treponemal screening test detecting reagin (anti-cardiolipin/ lipoidal) antibodies; antigen of cardiolipin-lecithin-cholesterol with charcoal particles (1)", 1),
         ("a) Procedure and reading: serum mixed with antigen on a card, rotated about 8 minutes (about 100 rpm); black clumps (flocculation) = reactive; semi-quantitative titre for monitoring treatment (1)", 1),
         ("a) Limits: biological false positives (pregnancy, autoimmune disease, malaria, leprosy, old age), prozone; reactive results need a treponemal test (0.5)", 0.5),
         ("b) TPHA = Treponema pallidum haemagglutination assay: treponemal (specific) confirmatory test; red cells coated with T. pallidum antigen agglutinate with specific antibodies (1)", 1),
         ("b) Procedure and reading: diluted serum (e.g. 1:80) with test cells and unsensitised control cells in a microtitre plate; mat/ carpet = positive, compact button = negative; stays positive for life, so not for monitoring (1.5)", 1.5)],
        "a) RPR (rapid plasma reagin) test - a non-treponemal screening test for syphilis. Principle: patients with syphilis make 'reagin' antibodies against lipoidal material (cardiolipin) released from damaged cells and the treponemes; the antigen is a cardiolipin-lecithin-cholesterol suspension with fine charcoal particles. Procedure: serum (or plasma) is spread in a circle on a plastic-coated card, a drop of antigen is added and the card is rotated for about 8 minutes at about 100 rpm; visible black clumps (flocculation) = reactive, a smooth grey suspension = non-reactive. Reactive sera are titrated (1:2, 1:4, ...); the titre falls after successful treatment, so RPR is used for screening and follow-up. Limitations: biological false positives (pregnancy, autoimmune disease, malaria, leprosy, viral infections, old age), false negatives in very early or late syphilis and the prozone effect; a reactive RPR must be confirmed by a treponemal test.\n"
        "b) TPHA (Treponema pallidum haemagglutination assay) - a specific treponemal test. Principle: preserved avian or sheep red cells sensitised with T. pallidum antigens agglutinate in the presence of specific anti-treponemal antibodies. Procedure: serum is diluted (e.g. 1:20 in absorbing diluent, giving 1:80 in the well) and mixed with test cells and, in a parallel well, with unsensitised control cells in a U-well microtitre plate; after about 45-60 minutes a smooth mat (carpet) of cells = positive, a compact button = negative, and agglutination with control cells means a non-specific result. TPHA confirms a reactive RPR; it usually stays positive for life even after treatment, so it is not used to monitor therapy."),
    saq(3, T, """Answer the following on blood donation.
a) Why are voluntary blood donors safer than replacement or remunerated (paid) blood donors? (2.5 marks)
b) Discuss some ways in which you would encourage voluntary blood donation in your health centre. (2.5 marks)""",
        [("a) Voluntary unpaid (especially regular) donors give for altruistic reasons, have no reason to hide risk behaviour and answer the donor questionnaire honestly (1)", 1),
         ("a) Lowest prevalence of transfusion-transmissible infections (HIV, hepatitis B and C, syphilis); replacement donors are pressured by families and paid donors motivated by money - more likely to conceal risks/ donate too often; WHO aims at 100% voluntary unpaid donation (1.5)", 1.5),
         ("b) Ways (any five, 0.5 each): awareness/ education campaigns (radio, social media, schools, monasteries); blood donation drives at colleges, offices, armed forces; World Blood Donor Day (14 June) events; donor clubs/ registry with reminders; recognition (certificates, badges, appreciation); convenient times/ mobile sessions; good donor care and safety; involving religious and community leaders, youth groups; feedback on test results (2.5)", 2.5)],
        "a) Voluntary non-remunerated donors give blood freely to help others. They have no reason to hide risk behaviour or illness, so they answer the donor questionnaire honestly and defer themselves when unwell; regular voluntary donors are tested repeatedly and are a known, healthy group. As a result they have the lowest rates of transfusion-transmissible infections (HIV, hepatitis B, hepatitis C, syphilis). Replacement (family) donors give under pressure to replace blood used by a relative and paid donors give for money, so both may conceal risk factors or illness, and paid donors may donate too often and become anaemic. WHO therefore recommends that all blood come from voluntary unpaid donors.\n"
        "b) To encourage voluntary donation I would: run awareness and education sessions in the community, schools, colleges, offices and monasteries, explaining that donation is safe and helps save lives; organise regular and mobile blood donation drives with institutions, the armed forces and youth groups; mark World Blood Donor Day (14 June) with events; form a donor club and keep a donor register, with phone/ SMS reminders to regular donors; recognise donors with certificates, badges and public appreciation; make donation convenient (suitable hours, short waiting time) and give good donor care (refreshments, caring staff, safe procedure); involve local leaders, religious figures and the media; and inform donors confidentially of their test results and health benefits such as a free check of haemoglobin and blood group."),
    saq(4, T, """Answer the following on histopathology.
a) Describe the steps involved in the processing of tissue for histopathological examination. (3 marks)
b) Explain the principle of tissue processing. (2 marks)""",
        [("a) Fixation (10% neutral buffered formalin, adequate volume and time) and grossing; dehydration in ascending grades of alcohol (70% to absolute) (1)", 1),
         ("a) Clearing (xylene/ toluene/ chloroform) and infiltration/ impregnation with molten paraffin wax (about 56-60 C) (1)", 1),
         ("a) Embedding into blocks, sectioning with a microtome (about 3-5 micrometres), floating, mounting, dewaxing and staining (H&E) (1)", 1),
         ("b) Principle: water in the fixed tissue is replaced step by step with a medium (paraffin wax) that solidifies, supporting the tissue so thin sections can be cut; each reagent must be miscible with the next (alcohol removes water, clearing agent is miscible with alcohol and wax) (2)", 2)],
        "a) Steps of tissue processing (paraffin method):\n"
        "1. Fixation - the specimen is placed promptly in 10% neutral buffered formalin (about 10-20 times its volume) for 6-24 hours to preserve structure and prevent autolysis; it is then grossed and thin slices are put in labelled cassettes.\n"
        "2. Dehydration - water is removed with ascending grades of ethanol (e.g. 70%, 80%, 95%, then absolute alcohol several changes).\n"
        "3. Clearing - the alcohol is replaced by a clearing agent miscible with both alcohol and wax, usually xylene (or toluene, chloroform); the tissue becomes translucent.\n"
        "4. Infiltration (impregnation) - the tissue is placed in molten paraffin wax (about 56-60 C) in two or three changes, often under vacuum, so wax fills all spaces.\n"
        "5. Embedding - the tissue is oriented in a mould filled with molten wax, which is cooled to form a block.\n"
        "6. Section cutting - 3-5 micrometre sections are cut on a rotary microtome, floated on a warm water bath, picked up on slides and dried, then dewaxed, rehydrated and stained (routinely haematoxylin and eosin) and mounted.\n"
        "b) Principle: tissue is too soft to cut thin, so its water is replaced by a supporting medium that becomes solid. Because wax does not mix with water, the replacement is done in steps, each reagent being miscible with the one before and after: alcohol removes water, the clearing agent removes alcohol and dissolves in wax, and molten wax then permeates the tissue and hardens, giving uniform support for thin, even sections."),
]
C1 = """Case 1
A 35-year-old male resident of Thimphu reports to the Emergency Department, JDWNRH, with fever, rigor, headache, cold and shivers, back and joint pain, followed by a rise in temperature and sweating. Blood investigations show normal results with an insignificant rise in total leucocytes and eosinophils. There is a low platelet count combined with a low haemoglobin level. Prescription of antibiotics and antipyretics did not improve the patient's condition even after 48 hours. There is no history of the patient attending a public gathering, but the patient reported dining and drinking water at a common restaurant. The patient had travelled to Gelephu a week ago."""
C2 = """Case 2
You visited a general district laboratory and found the following control chart when you inspected the quality control system for testing of glucose in March 2011. The control chart shows an upward drift of the daily control materials. (Chart: plasma glucose; month March; analyst RD; mean value 6.8 mmol/L; SD 0.2 mmol/L; lines at the mean, +2SD and -2SD with 'take action' zones beyond them; days 1-31.)"""
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("1. Discuss what could possibly have caused the fever in this patient.", 15,
     [("Most likely malaria: travel to Gelephu (malaria-risk southern belt) about a week before, a suitable incubation period; cyclical cold/ rigor, hot and sweating stages; headache, back and joint pain (6)", 6),
      ("Supporting laboratory findings: anaemia (haemolysis of parasitised red cells) and thrombocytopenia with near-normal WBC; no response to antibiotics and antipyretics (4)", 4),
      ("Species: P. falciparum or P. vivax (both occur in Bhutan's south); falciparum is the dangerous one (2)", 2),
      ("Differential diagnoses considered with reasons: dengue (Gelephu, low platelets), typhoid/ enteric fever (restaurant food and water), scrub typhus, leptospirosis, viral fever (3)", 3)],
     "The most likely cause is malaria.\n"
     "- History: he travelled a week ago to Gelephu (Sarpang), in Bhutan's southern foothill belt where malaria transmission has occurred; the incubation period of malaria (about 7-14 days for P. falciparum, 12-17 days for P. vivax) fits.\n"
     "- Symptoms: the classic paroxysm - a cold stage with chills and rigor, a hot stage with high fever, headache, back and joint pains, then a sweating stage - which is typical of malaria.\n"
     "- Laboratory: low haemoglobin (destruction of parasitised red cells) and low platelet count, with a near-normal white cell count; these are common in malaria.\n"
     "- Treatment: no response to antibiotics and antipyretics after 48 hours suggests a non-bacterial cause such as a parasite.\n"
     "The species could be Plasmodium vivax or P. falciparum; falciparum must be excluded urgently because it can become severe (cerebral malaria, severe anaemia, renal failure).\n"
     "Differential diagnoses: dengue fever (also found in the southern districts; fever, body pains, low platelets); typhoid (enteric) fever, because he ate and drank at a common restaurant (but onset is usually gradual and antibiotics would often help); scrub typhus and leptospirosis; and viral fevers. Laboratory tests are needed to confirm."),
    ("2. Discuss the other possible tests you would perform, and why.", 15,
     [("Peripheral blood smear - thick (detect parasites) and thin (species, parasite density), Giemsa/ Field/ Leishman stain; repeat every 6-12 hours up to 3 times if negative - gold standard (5)", 5),
      ("Malaria rapid diagnostic test (HRP-2 for falciparum, pLDH/ aldolase for pan-species) - quick, confirm species (3)", 3),
      ("Tests for differential diagnoses: dengue NS1 antigen/ IgM; blood culture (and Widal) for typhoid; scrub typhus IgM; leptospirosis tests; with reasons (4)", 4),
      ("Tests for severity and treatment: full blood count, LFT/ bilirubin, renal function, blood glucose, urine (haemoglobinuria), G6PD before primaquine (3)", 3)],
     "1. Peripheral blood smear for malaria parasites (gold standard): a thick film (sensitive, to detect parasites) and a thin film (to identify the species and count parasite density), stained with Giemsa (or Field's/ Leishman); if negative, repeat every 6-12 hours up to three times, ideally during the fever.\n"
     "2. Malaria rapid diagnostic test (RDT): detects HRP-2 (P. falciparum) and pLDH/ aldolase (all species) in 15-20 minutes - useful when microscopy is delayed; positive results are confirmed by smear.\n"
     "3. Tests to rule out other causes: dengue NS1 antigen (first 5 days) and dengue IgM/ IgG, because of fever with low platelets after travel south; blood culture (and Widal or rapid typhoid test) for enteric fever, because of restaurant food and water; scrub typhus IgM; leptospirosis serology; urine routine and culture.\n"
     "4. Tests to judge severity and guide treatment: full blood count (haemoglobin, platelets, white cells), reticulocytes; liver function tests and bilirubin (haemolysis/ jaundice); urea, creatinine and electrolytes (renal involvement); blood glucose (hypoglycaemia in severe falciparum or with quinine); urine for haemoglobin; and a G6PD test before giving primaquine for P. vivax radical cure."),
    ("3. Describe briefly the life cycle of the possible pathogen in the above infection.", 20,
     [("Definitive host female Anopheles mosquito, intermediate host man; infection by sporozoites from the mosquito's salivary glands during a bite (3)", 3),
      ("Liver (exo-erythrocytic) schizogony: sporozoites -> hepatocytes -> schizonts -> thousands of merozoites; hypnozoites of P. vivax/ ovale cause relapses (4)", 4),
      ("Erythrocytic schizogony: merozoites invade RBCs -> ring -> trophozoite -> schizont -> merozoites; RBC rupture every 48 h (vivax, falciparum) or 72 h (malariae) causes the fever paroxysm, anaemia (5)", 5),
      ("Gametogony: some merozoites become male and female gametocytes in the blood, taken up by the mosquito (3)", 3),
      ("Sporogony in the mosquito: gametes -> fertilisation -> zygote -> ookinete -> oocyst on the stomach wall -> sporozoites migrate to the salivary glands (about 10-14 days) (5)", 5)],
     "The pathogen is Plasmodium (P. falciparum or P. vivax). The life cycle needs two hosts: man (intermediate host - asexual cycle) and the female Anopheles mosquito (definitive host - sexual cycle).\n"
     "In man:\n"
     "1. Infection - an infected female Anopheles injects sporozoites with its saliva while feeding.\n"
     "2. Liver (exo-erythrocytic) schizogony - sporozoites reach the liver within about an hour, enter hepatocytes and multiply into a tissue schizont that releases thousands of merozoites into the blood after about 6-15 days (no symptoms in this phase). In P. vivax and P. ovale some sporozoites stay dormant as hypnozoites, which can reactivate and cause relapses months later.\n"
     "3. Erythrocytic schizogony - merozoites invade red cells and develop into ring forms, trophozoites and schizonts, each schizont releasing new merozoites when the red cell bursts; the cycle repeats every 48 hours (P. vivax, P. falciparum, P. ovale) or 72 hours (P. malariae). The synchronous rupture releases pigment and toxins that cause the paroxysm of chills, fever and sweating, and red-cell destruction causes anaemia. In P. falciparum infected cells stick to small blood vessels (sequestration), causing severe disease.\n"
     "4. Gametogony - some merozoites develop into male (micro-) and female (macro-) gametocytes, which circulate and are infective to mosquitoes.\n"
     "In the mosquito (sporogony):\n"
     "5. When a female Anopheles sucks the blood, gametocytes mature into gametes in its gut; the male gamete fertilises the female (exflagellation and fertilisation) to form a zygote, which becomes a motile ookinete.\n"
     "6. The ookinete penetrates the stomach wall and forms an oocyst, inside which thousands of sporozoites develop; the oocyst bursts and the sporozoites migrate to the salivary glands (about 10-14 days, depending on temperature), ready to infect the next person."),
])
Q += case(GROUP_TAG, 2, T, C2, image=IMG, items=[
    ("1. Explain what the above chart is called.", 8,
     [("Levey-Jennings (L-J) control chart (Shewhart chart adapted to the laboratory) for internal quality control (4)", 4),
      ("Explains: daily control results plotted against the run/ day with the mean and +/-1, 2, 3 SD limits, used with Westgard rules to accept or reject runs (4)", 4)],
     "It is a Levey-Jennings (L-J) control chart - the laboratory form of the Shewhart chart - used for internal quality control of glucose. The result of the control material on each day (run) is plotted against the day, with horizontal lines for the established mean (6.8 mmol/L) and the control limits (here +/-2SD = 7.2 and 6.4 mmol/L, often also +/-1SD and +/-3SD). The chart, read with the Westgard rules, shows whether each run is in control and shows random and systematic errors (shifts and trends) over time."),
    ("2. Describe the method of how the above chart is plotted.", 14,
     [("Run a stable control material (same lot) with patients' samples for at least 20 days/ runs (or 15-20) when the system is stable; record results (3)", 3),
      ("Calculate the mean, SD (and CV) of these results, excluding outliers; limits mean +/-1SD, +/-2SD, +/-3SD (e.g. 6.8 +/- 0.4 = 6.4-7.2 for 2SD) (4)", 4),
      ("Draw axes: x = days/ run number (1-31), y = concentration covering mean +/-3SD or more; draw lines for the mean and the SD limits; label analyte, level, lot, month, analyst (4)", 4),
      ("Each day plot the control value, join the points, apply Westgard rules before releasing patient results, record actions (3)", 3)],
     "1. Establish the target values: analyse a stable control material of one lot (e.g. glucose level 1) together with patients' samples on at least 20 different days (15-20 runs) while the method is known to be working well, and record the results.\n"
     "2. Calculate the mean (sum of results / n), the standard deviation (SD = square root of sum (x - mean)^2 / (n - 1)) and the CV (SD / mean x 100). Here the mean is 6.8 mmol/L and the SD 0.2 mmol/L.\n"
     "3. Calculate the control limits: mean +/- 1SD (6.6-7.0), +/- 2SD (6.4-7.2) and +/- 3SD (6.2-7.4) mmol/L.\n"
     "4. Draw the chart on graph paper (or in software): the x-axis shows the days or run numbers (1-31) and the y-axis the glucose concentration, scaled to cover at least mean +/- 3SD. Draw a solid line at the mean and lines at the SD limits (shading the zones beyond +/-2SD as 'take action'). Label the test, control level and lot number, units, month, mean, SD and analyst.\n"
     "5. Each day, run the control with the patients' samples, plot its result above the day number and join it to the previous point; apply the Westgard rules before releasing patients' results and write any action taken in a QC log."),
    ("3. How would you interpret the chart to the district laboratory technician?", 14,
     [("Days 1-13: points spread randomly on both sides of the mean within +/-2SD - in control (only random error) (3)", 3),
      ("Days 14-25: about 12 consecutive results above the mean (about 7.0-7.25 mmol/L) - a shift/ upward drift; violates the 10x rule (and 4-1s, several points above +1SD) - systematic error (5)", 5),
      ("Day 25: result at/ just above +2SD (about 7.25) - 1-2s warning; should have triggered investigation; runs should have been rejected under the 10x rule (3)", 3),
      ("Days 26-31: values back around the mean, suggesting the cause was corrected (e.g. new reagent/ calibration); patients' results during the drift must be reviewed; no -2SD violations (3)", 3)],
     "Explanation to the technician:\n"
     "- Days 1-13: the control results lie on both sides of the mean (about 6.55-7.05 mmol/L), all within the +/-2SD limits - the method was in control, with only acceptable random variation.\n"
     "- Days 14-25: about twelve consecutive results lie above the mean (about 6.95-7.25 mmol/L), many of them above +1SD (7.0 mmol/L). This is an upward shift/ drift, a systematic error: the 10x rule (ten consecutive results on the same side of the mean) is violated, and the 4-1s rule (four consecutive results beyond +1SD on the same side) is also broken. Each result alone looked 'within limits', which is why the technician did not act.\n"
     "- Day 25: the result reached about 7.25 mmol/L, just beyond +2SD - a 1-2s warning which, together with the trend, should have stopped the runs for investigation.\n"
     "- Days 26-31: the results return around the mean (6.7-6.95 mmol/L), suggesting that something was changed (e.g. new reagent, new control vial or recalibration).\n"
     "Conclusion: during about days 14-25 patients' glucose results were probably reported slightly too high (by about 0.2-0.4 mmol/L); those runs should have been rejected, and the cause must be found and documented. The technician should apply Westgard multirules every day, not only the 2SD limits."),
    ("4. Explain the possible causes of the upward drift in the control chart, and the remedies you would suggest to the laboratory technician to bring the results back to normal.", 14,
     [("Reagent causes: deterioration/ contamination/ evaporation of the reagent, new reagent lot not checked, wrong storage (3)", 3),
      ("Control material causes: evaporation or deterioration of reconstituted control, wrong reconstitution, new control lot with a different mean (2)", 2),
      ("Instrument/ calibration causes: calibration drift or wrong calibrator, ageing photometer lamp, dirty cuvette/ optics, wrong temperature, faulty or poorly calibrated pipette/ sampling volume, wavelength drift (3)", 3),
      ("Remedies: stop reporting, investigate step by step - fresh control, fresh reagent, recalibrate, maintenance (lamp, cuvettes, temperature), check pipettes; rerun controls until in control (4)", 4),
      ("After correction: repeat affected patients' samples and inform clinicians if needed; document; train staff on Westgard rules; EQA participation, preventive maintenance (2)", 2)],
     "Possible causes of an upward (systematic) drift:\n"
     "1. Reagent - gradual deterioration of the glucose reagent (e.g. GOD-POD reagent exposed to light or warmth), evaporation or contamination of reagent in an open bottle, a new reagent lot used without checking, or wrong storage temperature.\n"
     "2. Control material - evaporation of the reconstituted control vial (concentration rises over days), use beyond its stability, wrong reconstitution volume, or a new control lot with a different mean.\n"
     "3. Calibration and instrument - calibration drift or a deteriorated/ wrong calibrator, an ageing photometer lamp or dirty cuvettes/ flow cell, wavelength drift, incubation temperature changed, or a faulty, poorly calibrated pipette or sampling probe delivering more sample.\n"
     "4. Procedure - a change in operator technique, timing or sample-to-reagent ratio.\n"
     "Remedies:\n"
     "- Stop releasing patients' results when a rule is violated; reject the affected runs.\n"
     "- Troubleshoot one factor at a time: run a fresh vial of control; prepare fresh reagent (or a new lot, checked against the old); recalibrate with a fresh calibrator; clean cuvettes/ optics, check or replace the lamp, check the incubator/ water-bath temperature and the wavelength; check and calibrate pipettes.\n"
     "- When the control returns close to the mean and within limits, repeat the patients' samples analysed during the drift where possible and inform clinicians of any significantly changed results.\n"
     "- Record the problem and corrective action in the QC log; review the chart daily with Westgard multirules (1-2s warning, 1-3s, 2-2s, R-4s, 4-1s, 10x); carry out preventive maintenance, train staff and take part in external quality assessment."),
])

PATTERN = STANDARD
