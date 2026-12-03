"""ME Technical Paper III (Subject Specialisation Paper), Medical Laboratory Technology, BCSE 2015 - real paper (PDF sent
by the founder; exam held 11 October 2015). Same layout as the 2025 paper (the latest: 30 MCQ x 1, 4 short answers x 5,
Case I or Case II x 50; both 2015 cases already total 50: 20 + 20 + 10 and 20 + 15 + 15), so no re-layout was needed and
the paper is ADDED to the pattern.
Repeat (already in the bank; recorded as a 2015 appearance, not loaded again, not padded):
- Short answer 3 ("List five differences between DNA and RNA") = the live 2024 short answer "Explain the difference
  between DNA and RNA in terms of location, structure and function". So this paper loads 3 short answers.
Similar topic kept (not the same question): MCQ 24 (Taenia saginata larval stage develops in cattle; 2018 asks which
animal is the source of T. saginata for humans - different stem and options); MCQ 8 (oral drug that prolongs PT; 2025
asks what PT/INR monitors); MCQ 29 (anti-venom = artificial passive immunity; a live MCQ asks about anti-D); Case I
(routine LFT parameters, methods and diseases; the live jaundice case and the reference-range short answer are about a
patient's results); short answer 4 (labelled diagram, principle and uses of the electron microscope; live MCQs only ask
an EXCEPT statement and the maximum magnification).
Replaced MCQs (each by a new question of the same kind, marked new):
- 6 (CSF after cerebral haemorrhage: "bright red" for a fresh bleed and "light yellow" (xanthochromic) some hours later
  are both defensible) -> new MCQ on the cause of xanthochromia.
- 12 ("degree that a procedure deviates from a known value or calculated mean": none of the options is the usual term
  (bias / accuracy); standard deviation and percent deviation both arguable) -> new IQC MCQ (shift on an L-J chart).
- 30 (how Salmonella Typhi causes disease: Vi capsule, endotoxin and survival inside phagocytes are all part of its
  pathogenesis - more than one option defensible) -> new MCQ on the specimen of choice in the first week of enteric fever.
Typing errors in the paper were corrected (e.g. "Alkaline phosphate" -> alkaline phosphatase, "Myocardinal
infraction", "Salicate" -> salicylate, "Antiblobulin", "temperaqture", "Icteris").
Case II Q2 sub-items a-d are written (i)-(iv). Short answer 4 asks for a drawing: the model answer lists the labels in
order down the column (transmission electron microscope).
Sources checked: CLSI M02/M100 disk-diffusion QC troubleshooting and MRSA/ESBL screening and confirmation (cefoxitin 30 ug
disk; clavulanate combination disk, >= 5 mm increase) - CLSI M100, https://clsi.org/standards/products/microbiology/documents/m100/ ;
the deviation terms for MCQ 12 were looked up (no single standard term matches the options:
https://en.wikipedia.org/wiki/Accuracy_and_precision).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2015, batch 1"
GROUP_TAG = "mlt2015"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "medical-laboratory-technology"
ADDS_TO_PAPER = True  # 2025 is the latest MLT paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2015 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Medical Laboratory Technology"

MCQ = r"""[
{"n": 1, "stem": "Fungi are commonly identified on the basis of their", "opts": ["Serologic and biochemical characteristics", "Staining properties with polychrome dyes", "Solubility in 20% potassium hydroxide", "Sporulation and arrangement of spores on the hyphae"]},
{"n": 2, "stem": "Alkaline phosphatase is GREATLY elevated in", "opts": ["Kidney disease", "Liver disease", "Myocardial infarction", "Obstructive jaundice"]},
{"n": 3, "stem": "Optochin is used to help identify", "opts": ["Streptococcus pneumoniae", "Staphylococcus aureus", "Streptococcus pyogenes (group A)", "Streptococci producing alpha haemolysis"]},
{"n": 4, "stem": "An elevated leucocyte count with increased numbers of neutrophilic granulocytes USUALLY indicates", "opts": ["Bacterial infection", "Viral infection", "Infectious mononucleosis", "Allergic reaction"]},
{"n": 5, "stem": "The infective stage of hookworm is the", "opts": ["Rhabditiform larva with a short buccal cavity", "Rhabditiform larva with a long buccal cavity", "Filariform larva with a pointed tail", "Filariform larva with a notched tail"]},
{"n": 6, "stem": "Cerebrospinal fluid of patients after cerebral haemorrhage appears", "opts": ["Clear (colourless)", "Bright red", "Light yellow or straw coloured", "Green"]},
{"n": 7, "stem": "Which of the following enzymes are present in heart muscle? 1. Lactate dehydrogenase (LDH) 2. Creatine phosphokinase (CPK, CK) 3. Serum glutamic oxaloacetic transaminase (SGOT)", "opts": ["2 only", "1 and 2 only", "2 and 3 only", "1, 2 and 3"]},
{"n": 8, "stem": "A substance that produces a prolonged prothrombin time when given orally is", "opts": ["Heparin", "Protamine sulphate", "Salicylate", "Coumadin"]},
{"n": 9, "stem": "Metabolic acidosis can be detected by testing urine for the presence of", "opts": ["Ketone bodies", "Protein", "Glucose", "Uric acid"]},
{"n": 10, "stem": "A mother is Rh (D) negative and the father is homozygous Rh (D) positive. All of their offspring will be", "opts": ["Erythroblastic", "Homozygous Rh (D) positive", "Heterozygous Rh (D) positive", "50% Rh (D) positive and 50% Rh (D) negative"]},
{"n": 11, "stem": "Albumin, alpha-1, alpha-2, beta and gamma globulin are electrophoretic fractions of", "opts": ["Haemoglobin", "Amino acids", "Serum protein", "Serum lipoprotein"]},
{"n": 12, "stem": "The degree that a procedure deviates from a known value or from a calculated mean value is known as", "opts": ["Coefficient of variation", "Quality control", "Standard deviation", "Percent deviation"]},
{"n": 13, "stem": "Cell/antibody mixtures used in tube testing to determine the ABO group should be centrifuged for", "opts": ["15-30 seconds at 1000 g", "2 minutes at 2000 g", "3 minutes at 3000 g", "5 minutes at 5000 g"]},
{"n": 14, "stem": "During a crossmatch procedure, a negative result on the addition of Coombs control cells indicates that the", "opts": ["Crossmatch is compatible and the blood may be infused", "Crossmatch is incompatible", "Antiglobulin reagent is inactivated, neutralised or was not added to the test", "Antiglobulin reagent is detecting antibody globulin, indicating adequate washing during the crossmatch procedure"]},
{"n": 15, "stem": "Microscopic examination of urinary sediment discloses small, motile cells having an oval \"head\" with a rather long, delicate, whip-like tail. These cells are most likely", "opts": ["Proteus vulgaris", "Trichomonas vaginalis", "Spirochaetes", "Spermatozoa"]},
{"n": 16, "stem": "The organism that can cause rheumatic fever and/or glomerulonephritis is", "opts": ["Staphylococcus aureus", "Streptococcus pyogenes", "Streptococcus viridans", "Staphylococcus haemolyticus"]},
{"n": 17, "stem": "The accepted and usual time and temperature used for the inactivation of serum is", "opts": ["25 °C for 1 hour", "37 °C for 30 minutes", "56 °C for 30 minutes", "56 °C for 10 minutes"]},
{"n": 18, "stem": "Leukaemia may be suspected when a manual haematocrit determination reveals", "opts": ["Haemolysis", "Icteric plasma", "A high haematocrit", "A heavy buffy coat"]},
{"n": 19, "stem": "A variety of culture media may be safely stored for months if care is taken to", "opts": ["Maintain them at room temperature", "Retain their moisture", "Avoid exposing them to light", "Maintain them in an incubator"]},
{"n": 20, "stem": "When a buffer of pH 8.6 is used, each of the serum proteins in an electrical field migrates towards", "opts": ["The positive pole", "The negative pole", "Either pole", "Both poles"]},
{"n": 21, "stem": "A red blood cell exhibiting hypochromia would be described as being", "opts": ["Variable in shape", "Packed with haemoglobin", "Markedly bluish in colour", "Markedly pale in central colour"]},
{"n": 22, "stem": "A donor who recently tested positive for HBsAg should be deferred", "opts": ["For 6 months", "For 1 year", "For 5 years", "Permanently"]},
{"n": 23, "stem": "Blood glucose levels are directly regulated by the hormone", "opts": ["ACTH", "Insulin", "Thyroxine", "Hydrocortisone"]},
{"n": 24, "stem": "In Taenia saginata, the larval stage develops in", "opts": ["Cattle", "Swine", "Fish", "Man"]},
{"n": 25, "stem": "Reticulocytes contain", "opts": ["DNA remnants", "RNA remnants", "Basophilic granules", "Howell-Jolly bodies"]},
{"n": 26, "stem": "Safranin in the Gram stain is used as a", "opts": ["Mordant", "Decolouriser", "Secondary stain", "Primary stain"]},
{"n": 27, "stem": "The end product of purine metabolism is", "opts": ["Urea", "Creatinine", "Creatine", "Uric acid"]},
{"n": 28, "stem": "Haematoxylin", "opts": ["Stains the nucleus", "Stains the cytoplasm", "Is negatively charged", "All of the above"]},
{"n": 29, "stem": "Injection of anti-venom to a patient for a snake bite is an example of", "opts": ["Naturally acquired active immunity", "Artificially acquired active immunity", "Naturally acquired passive immunity", "Artificially acquired passive immunity"]},
{"n": 30, "stem": "Salmonella Typhi causes disease by", "opts": ["Forming a thick capsule", "Releasing endotoxin", "Resisting phagocytosis", "Producing an exotoxin"]}
]"""

KEY = {
    1: ("d", "Moulds are identified mainly by their microscopic morphology: the type of spores (conidia, sporangiospores) and how they are arranged on the hyphae, together with colony appearance. Serology and biochemical tests are used mostly for yeasts and bacteria."),
    2: ("d", "Alkaline phosphatase rises most (often more than 3-4 times the upper limit) in cholestasis, especially extrahepatic obstruction (obstructive jaundice), because bile obstruction induces ALP synthesis in the bile duct cells. Hepatocellular disease gives only a mild rise; MI does not raise ALP."),
    3: ("a", "Streptococcus pneumoniae is sensitive to optochin (ethylhydrocupreine): a zone of 14 mm or more around a 6 mm disk. Viridans streptococci, also alpha-haemolytic, are resistant, so optochin separates pneumococcus from other alpha-haemolytic streptococci."),
    4: ("a", "Neutrophil leucocytosis is typical of acute bacterial (pyogenic) infection. Viral infections and infectious mononucleosis give lymphocytosis; allergic reactions give eosinophilia."),
    5: ("c", "The infective stage of hookworm (Ancylostoma, Necator) is the third-stage filariform larva, which penetrates the skin; it has a pointed tail. The filariform larva of Strongyloides has a notched (forked) tail. Rhabditiform larvae are not infective."),
    7: ("d", "Heart muscle contains all three enzymes: LDH (LDH-1), creatine kinase (CK-MB) and AST (SGOT). All three rise after myocardial infarction (CK first, then AST, then LDH), though troponin is now preferred."),
    8: ("d", "Coumadin (warfarin) is an oral vitamin K antagonist that lowers factors II, VII, IX and X, so it prolongs the PT (monitored by INR). Heparin is given by injection and mainly prolongs the APTT; protamine reverses heparin; salicylate (aspirin) affects platelet function."),
    9: ("a", "Ketone bodies (acetoacetate, beta-hydroxybutyrate) are acids; their presence in urine shows ketosis, the cause of the metabolic acidosis of diabetic ketoacidosis and starvation."),
    10: ("c", "The homozygous DD father gives a D gene to every child and the dd mother gives d, so all children are Dd - heterozygous Rh (D) positive (and at risk of haemolytic disease of the newborn if the mother is sensitised)."),
    11: ("c", "Serum protein electrophoresis on cellulose acetate or agarose at pH 8.6 separates five fractions: albumin, alpha-1, alpha-2, beta and gamma globulins."),
    13: ("a", "In blood-bank tube tests (ABO grouping, immediate spin) the mixture is centrifuged briefly, about 15-30 seconds at 900-1000 g, so that weak agglutinates are not broken and the cells are not packed too hard."),
    14: ("c", "Coombs control (IgG-sensitised) cells are added to every negative antiglobulin test; they must agglutinate. A negative result means the antiglobulin reagent was inactive, neutralised by unwashed serum globulin, or not added, so the negative test is invalid and must be repeated."),
    15: ("d", "Spermatozoa have an oval head and a long, thin tail and are often seen in urine sediment. Trichomonas is pear-shaped with several flagella and an undulating membrane; Proteus and spirochaetes are bacteria too small to look like this."),
    16: ("b", "Group A beta-haemolytic Streptococcus (S. pyogenes) causes the non-suppurative complications rheumatic fever (after pharyngitis) and acute post-streptococcal glomerulonephritis (after pharyngitis or skin infection)."),
    17: ("c", "Serum is inactivated (complement destroyed) by heating at 56 °C for 30 minutes; re-inactivation of stored serum is 56 °C for about 10 minutes."),
    18: ("d", "The buffy coat (white cells and platelets between the plasma and red cells) is normally a thin layer; a very thick buffy coat suggests a very high white cell count, as in leukaemia."),
    19: ("b", "Prepared media keep for weeks to months if they do not dry out: they are stored at 2-8 °C in sealed containers or plastic bags (to retain moisture), protected from light where needed. Room temperature or incubator storage dries and contaminates them."),
    20: ("a", "At pH 8.6 (above their isoelectric points) serum proteins carry a net negative charge and move towards the anode (positive pole); albumin moves fastest. Gamma globulin may be carried slightly back by endosmosis, but the proteins themselves migrate towards the anode."),
    21: ("d", "Hypochromic red cells contain less haemoglobin, so the central pallor is larger than the normal one-third of the cell diameter (as in iron deficiency anaemia). Variation in shape is poikilocytosis; bluish cells are polychromatic."),
    22: ("d", "A donor with a positive HBsAg test (hepatitis B infection) is deferred permanently from blood donation."),
    23: ("b", "Insulin from the pancreatic beta cells directly lowers blood glucose by increasing uptake into cells and storage as glycogen. ACTH, thyroxine and cortisol affect glucose only indirectly."),
    24: ("a", "Cattle are the intermediate host of Taenia saginata (beef tapeworm): they swallow eggs and the larvae (cysticerci, Cysticercus bovis) develop in their muscles. Man is the definitive host; swine are the intermediate host of T. solium."),
    25: ("b", "Reticulocytes are young red cells that still contain ribosomal RNA, which is precipitated as a blue network by supravital stains (new methylene blue, brilliant cresyl blue). Howell-Jolly bodies are DNA remnants."),
    26: ("c", "Gram stain: crystal violet (primary stain), Gram's iodine (mordant), acetone-alcohol (decolouriser) and safranin or dilute carbol fuchsin (secondary stain, counterstain) which colours Gram-negative bacteria red."),
    27: ("d", "Purines (adenine, guanine) are broken down to xanthine and then to uric acid by xanthine oxidase; uric acid is the end product in humans. Urea is the end product of amino acid (protein) nitrogen."),
    28: ("a", "Haematoxylin (as a positively charged haematein-metal lake) is a basic (nuclear) stain that binds the negatively charged nucleic acids, staining nuclei blue-purple. Eosin, an acid dye, stains the cytoplasm."),
    29: ("d", "Anti-venom contains ready-made antibodies (usually from immunised horses) given by injection: artificially acquired passive immunity, which acts at once but is short-lived."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "Xanthochromia (yellow colour) of the supernatant of a centrifuged cerebrospinal fluid sample most often indicates", [
        "bleeding into the subarachnoid space some hours before the lumbar puncture",
        "a traumatic tap during the lumbar puncture",
        "acute viral meningitis",
        "a normal CSF sample"], "a",
            "After a subarachnoid haemorrhage, red cells in the CSF break down and release oxyhaemoglobin and then bilirubin, which give a yellow supernatant from about 2-12 hours after the bleed. In a traumatic tap the blood is fresh, it clears from tube 1 to tube 3, and the supernatant is usually colourless if tested promptly."),
    new_mcq(2, T, "On a Levey-Jennings chart, six or more consecutive control results falling on the same side of the mean, all within 2 SD, most likely indicate", [
        "a shift due to systematic error (for example a new reagent or calibrator lot)",
        "a single random error",
        "normal variation that needs no action",
        "a clerical error in recording one result"], "a",
            "A run of consecutive results on one side of the mean (a shift; Westgard 10x rule for ten results) shows a change in the mean - systematic error such as a new lot of reagent or calibrator, a calibration change or deterioration of the control. A single point outside 3 SD points to random error."),
    new_mcq(3, T, "In a patient with enteric fever, the specimen most likely to yield Salmonella Typhi during the first week of illness is", [
        "blood for culture",
        "stool for culture",
        "urine for culture",
        "serum for the Widal test"], "a",
            "Bacteraemia is highest in the first week, so blood culture (positive in about 70-90% then) is the investigation of choice. Stool and urine cultures become positive mostly from the second or third week; Widal antibodies rise only after the first week and the test is less reliable."),
    saq(1, T, "Write down all the different types of vacutainers used in our hospitals along with their functions.",
        [("Red (plain or with clot activator): serum for biochemistry, serology/ immunology and blood bank (some labs)", 1),
         ("Yellow/ gold (SST - clot activator + gel separator): serum for clinical chemistry, hormones, serology", 0.5),
         ("Lavender/ purple (K2/ K3 EDTA): whole blood for CBC, blood film, HbA1c, ESR (Wintrobe), grouping and crossmatching (pink EDTA for blood bank)", 1),
         ("Light blue (3.2% sodium citrate, 1:9): plasma for coagulation tests - PT/INR, APTT, fibrinogen, D-dimer", 1),
         ("Black (sodium citrate 1:4): Westergren ESR", 0.5),
         ("Grey (sodium fluoride/ potassium oxalate): glucose (fluoride stops glycolysis), lactate, alcohol", 0.5),
         ("Green (lithium/ sodium heparin): plasma chemistry, ammonia, electrolytes, urgent tests; (also royal blue for trace elements)", 0.5)],
        """Vacutainers are evacuated, colour-coded tubes; the colour of the cap shows the additive and hence the test. Those commonly used in hospital laboratories are:
1. Red top (plain, glass, or plastic with clot activator, no anticoagulant): blood clots and serum is separated - used for biochemistry (renal, liver, lipid profile), serology and immunology (HBsAg, HIV, VDRL, Widal), hormones and drug levels, and in some laboratories for blood grouping/ crossmatch.
2. Yellow or gold top (serum separator tube, SST - clot activator and inert gel): the gel forms a barrier between serum and cells after centrifugation - used for clinical chemistry, hormones and serology.
3. Lavender or purple top (K2 or K3 EDTA): EDTA chelates calcium and preserves cell morphology - used for complete blood count, peripheral blood smear, reticulocyte count, HbA1c, malaria parasites, blood grouping and crossmatching (pink-top EDTA for blood bank) and some molecular tests (viral load).
4. Light blue top (3.2% trisodium citrate, blood to anticoagulant 9:1): binds calcium reversibly - used for coagulation tests: prothrombin time/ INR, APTT, fibrinogen, D-dimer; the tube must be filled exactly.
5. Black top (sodium citrate, 4:1): used for the erythrocyte sedimentation rate by the Westergren method.
6. Grey top (sodium fluoride with potassium oxalate): fluoride inhibits glycolysis (enolase) and oxalate is the anticoagulant - used for blood glucose (fasting, random, OGTT), lactate and blood alcohol.
7. Green top (lithium or sodium heparin): heparin activates antithrombin - plasma for chemistry and electrolytes when quick results are needed, ammonia, and (in syringes) arterial blood gases.
Others: royal blue (trace elements, toxicology) and blood culture bottles. The order of draw (blood cultures, citrate, plain/ SST, heparin, EDTA, fluoride) prevents carry-over of additives."""),
    saq(2, T, "Describe a detailed laboratory diagnosis for urinary tract infection in women.",
        [("Specimen: clean-catch midstream urine (clean the area front to back, separate the labia), preferably early morning, sterile container, label; test within 2 h or refrigerate at 4 °C (up to 24 h); catheter/ suprapubic specimen if needed", 1),
         ("Screening: appearance (turbid); dipstick - nitrite (Gram-negative bacteria reduce nitrate), leucocyte esterase, blood, protein", 1),
         ("Microscopy: pus cells > 5-10/ hpf (pyuria), bacteria, RBCs, WBC casts (pyelonephritis), squamous cells (contamination); Gram stain of uncentrifuged urine (1 or more bacteria per oil field ≈ 10⁵ CFU/ml)", 1),
         ("Culture: semi-quantitative with calibrated loop on CLED (or blood + MacConkey agar), 35-37 °C 18-24 h; significant bacteriuria ≥ 10⁵ CFU/ml of one organism (lower counts, e.g. ≥ 10³, may count in symptomatic women); mixed growth = contamination, repeat", 1),
         ("Identification (colony, Gram stain, biochemical tests - E. coli most common, Klebsiella, Proteus, S. saprophyticus, Enterococcus) and antibiotic susceptibility test (Kirby-Bauer, ESBL screen); blood culture in pyelonephritis; report and interpret", 1)],
        """1. Specimen collection: a clean-catch midstream urine (MSU) - the woman washes her hands, separates the labia and cleans the urethral area from front to back with water (or a sterile wipe), passes the first part of the urine into the toilet and collects the middle part in a sterile, wide-mouthed, labelled container. An early-morning specimen is best. In special cases a catheter or suprapubic aspirate is used. The sample must reach the laboratory within 2 hours or be refrigerated at 4 °C (up to 24 hours) or put in boric acid, because bacteria multiply at room temperature.
2. Macroscopic and dipstick screening: cloudy, foul-smelling urine; dipstick positive for nitrite (Gram-negative bacteria such as E. coli reduce nitrate to nitrite), leucocyte esterase (pus cells), blood and sometimes protein.
3. Microscopy: wet mount of centrifuged sediment shows pus cells (more than 5-10 per high-power field = pyuria), bacteria, red cells, white cell casts (suggest pyelonephritis) and many squamous epithelial cells (suggest contamination). A Gram stain of uncentrifuged urine showing at least one organism per oil-immersion field corresponds to about 10⁵ CFU/ml and shows Gram-negative bacilli or Gram-positive cocci.
4. Culture (gold standard): semi-quantitative culture with a calibrated loop (1 or 10 µl) on CLED agar (or blood agar and MacConkey agar), incubated aerobically at 35-37 °C for 18-24 hours. A pure growth of 10⁵ CFU/ml or more is significant bacteriuria (Kass criterion); in symptomatic women lower counts (10³-10⁴ CFU/ml) of a uropathogen may be significant. Growth of three or more species means contamination - request a fresh sample.
5. Identification and susceptibility: colony morphology, Gram stain and biochemical tests (catalase, oxidase, indole, citrate, urease, TSI; coagulase/ novobiocin for staphylococci) identify the organism - E. coli most often, then Klebsiella, Proteus, Staphylococcus saprophyticus, Enterococcus. Antibiotic susceptibility testing by Kirby-Bauer disk diffusion (with ESBL screening) guides treatment. Blood culture is added in pyelonephritis/ fever, and urine culture is repeated after treatment in pregnancy or recurrent infection."""),
    saq(4, T, "Draw a labelled diagram of an electron microscope along with its uses and principle.",
        [("Labelled diagram (transmission EM, top to bottom): electron gun (tungsten filament cathode + anode), condenser lens, specimen (stage), objective lens, intermediate/ projector lens, fluorescent screen/ camera; vacuum column, high-voltage supply", 2),
         ("Principle: a beam of electrons (very short wavelength) replaces light; electromagnetic lenses focus it in a vacuum; electrons scattered by heavy-metal-stained ultrathin specimen form the image; resolution about 0.1-0.2 nm, magnification up to about 1 million times or more", 1.5),
         ("Uses: ultrastructure of cells and organelles; identification of viruses (e.g. rotavirus, pox); renal biopsy (glomerular disease), tumour diagnosis, cilia; bacterial structures; SEM for 3-D surface study; research", 1.5)],
        """Diagram (transmission electron microscope, a vertical column drawn from top to bottom, with labels): high-voltage supply and electron gun (heated tungsten filament as cathode, with the anode below it); condenser lens (electromagnetic); specimen holder/ stage with the ultrathin specimen; objective lens; intermediate lens; projector lens; fluorescent viewing screen with a photographic plate or digital (CCD) camera at the bottom; the whole column is kept under high vacuum by vacuum pumps.
Principle: instead of light, a beam of electrons is used. Electrons accelerated at high voltage (50-100 kV or more) have a wavelength thousands of times shorter than visible light, so the resolving power is much greater (about 0.1-0.2 nm, against about 0.2 µm for the light microscope) and useful magnification reaches about one million times or more. The electrons are focused by electromagnetic lenses (coils) and travel in a vacuum because air would scatter them. In the transmission EM the electrons pass through an ultrathin section (60-90 nm) stained with heavy metals (osmium tetroxide, uranyl acetate, lead citrate); dense parts scatter electrons and appear dark, and the image is formed on the fluorescent screen. In the scanning EM a fine beam scans the surface of a metal-coated specimen and secondary electrons form a three-dimensional image of the surface.
Uses: study of the ultrastructure of cells and organelles (mitochondria, ribosomes, membranes); detection and identification of viruses (e.g. rotavirus in stool, poxviruses, viral morphology in outbreaks); diagnosis of renal biopsies (glomerular basement membrane and immune deposits), some tumours, muscle and nerve biopsies and ciliary disorders; study of bacterial structures (flagella, pili, cell wall); surface study of cells, parasites and materials with SEM; research."""),
]

C1 = """Case I: Liver function tests
Most liver diseases cause only mild symptoms initially, but these diseases must be detected early. Hepatic (liver) involvement in some diseases can be of crucial importance. This testing is performed on a patient's blood sample.
Liver function tests can be used to detect the presence of liver disease, distinguish among different types of liver disorders, gauge the extent of known liver damage, and follow the response to treatment.
Several biochemical tests are useful in the evaluation and management of patients with hepatic dysfunction. Some or all of these measurements are also carried out (usually about twice a year for routine cases) on those individuals taking certain medications, such as anticonvulsants, to ensure the medications are not damaging the person's liver."""
C2 = """Case II: Antibiotic susceptibility testing
Antibiotic sensitivity is the susceptibility of bacteria to antibiotics. Antibiotic susceptibility testing (AST) is usually carried out to determine which antibiotic will be most successful in treating a bacterial infection in vivo."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. Some tests are associated with function, some with cellular integrity and some with conditions linked to the biliary tract. Briefly describe the routine test parameters of the liver function test and their reference ranges.", 20,
       [("Hepatocellular integrity: ALT (SGPT) about 7-40 U/L - most liver-specific; AST (SGOT) about 5-40 U/L - also in heart, muscle, red cells; raised in hepatocyte injury", 5),
        ("Biliary tract/ cholestasis: ALP about 40-130 U/L in adults (higher in children, pregnancy - bone/ placental); GGT about 8-60 U/L men, 5-40 U/L women (alcohol, enzyme induction); (5'-nucleotidase)", 5),
        ("Excretory function: total bilirubin 0.2-1.2 mg/dl, direct (conjugated) 0-0.3 mg/dl, indirect = total - direct; types of jaundice", 5),
        ("Synthetic function: total protein 6.0-8.3 g/dl; albumin 3.5-5.0 g/dl (half-life ~20 days); globulin 2.0-3.5 g/dl, A:G ratio about 1.2-2.0; prothrombin time about 11-14 s, INR 0.8-1.2 (clotting factors); ranges vary by method/ laboratory", 5)],
       """Liver function tests (LFT) are a panel; the reference ranges below are typical adult values and vary with the method and laboratory, so each laboratory should use its own.
1. Tests of hepatocellular integrity (liver cell damage) - the aminotransferases:
- Alanine aminotransferase (ALT, SGPT): about 7-40 U/L. Mainly in the cytoplasm of liver cells, so it is the most liver-specific enzyme; very high levels (often over 1,000 U/L) in acute viral, toxic (paracetamol) or ischaemic hepatitis.
- Aspartate aminotransferase (AST, SGOT): about 5-40 U/L. Found in liver (cytoplasm and mitochondria), heart, skeletal muscle and red cells, so less specific; an AST:ALT ratio above 2 suggests alcoholic liver disease.
2. Tests of the biliary tract (cholestasis):
- Alkaline phosphatase (ALP): about 40-130 U/L in adults (higher in growing children and in pregnancy because of bone and placental isoenzymes). Greatly raised in obstruction of the bile ducts.
- Gamma-glutamyl transferase (GGT): about 8-60 U/L in men and 5-40 U/L in women. Confirms that a raised ALP is of liver origin; also raised by alcohol and enzyme-inducing drugs (e.g. anticonvulsants such as phenytoin and carbamazepine).
- 5'-nucleotidase (about 2-17 U/L) is used in some laboratories for the same purpose.
3. Tests of excretory function - bilirubin:
- Total bilirubin 0.2-1.2 mg/dl (3-21 µmol/L); direct (conjugated) bilirubin 0-0.3 mg/dl; indirect (unconjugated) = total minus direct. Jaundice is visible above about 2-3 mg/dl. A mainly unconjugated rise suggests haemolysis or Gilbert syndrome; a conjugated rise suggests hepatocellular or obstructive disease. Urine bilirubin and urobilinogen help to classify jaundice.
4. Tests of synthetic function:
- Total protein 6.0-8.3 g/dl; albumin 3.5-5.0 g/dl (made only by the liver; half-life about 20 days, so it falls in chronic liver disease); globulin 2.0-3.5 g/dl (raised in chronic hepatitis and cirrhosis); albumin:globulin ratio about 1.2-2.0 (reversed in cirrhosis).
- Prothrombin time about 11-14 seconds (INR 0.8-1.2): the liver makes clotting factors II, VII, IX and X with short half-lives, so a prolonged PT not corrected by vitamin K is an early sign of severe liver damage.
Together, the pattern - mainly ALT/AST (hepatitic), mainly ALP/GGT (cholestatic), or low albumin with long PT (synthetic failure) - helps to distinguish types of liver disease and follow treatment."""),
    it("2. What are the methods used in the laboratory to test for the parameters of the LFT?", 20,
       [("Bilirubin: diazo methods - Jendrassik-Grof (caffeine-benzoate accelerator, total) or Malloy-Evelyn (methanol); direct bilirubin reacts without accelerator; azobilirubin read about 540-600 nm; (also DPD/ vanadate oxidation methods, bilirubinometer in neonates)", 5),
        ("ALT/ AST: IFCC kinetic UV method - transamination coupled with LDH (ALT) or MDH (AST), fall in NADH absorbance at 340 nm (with pyridoxal phosphate); older Reitman-Frankel colorimetric method with 2,4-DNPH", 5),
        ("ALP: kinetic p-nitrophenyl phosphate in alkaline buffer (AMP/ DEA, pH ~10), yellow p-nitrophenol at 405 nm; older King-Armstrong (phenyl phosphate) / Bodansky; GGT: kinetic Szasz method with L-gamma-glutamyl-3-carboxy-4-nitroanilide and glycylglycine, 405 nm", 5),
        ("Total protein: biuret (Cu²⁺ with peptide bonds, violet, 540 nm); albumin: dye binding with bromocresol green (BCG, ~630 nm) or bromocresol purple; globulin by difference; serum protein electrophoresis; PT: clotting time with thromboplastin + calcium (manual tilt tube or coagulometer); analysers - semi-automated/ automated, with IQC", 5)],
       """Most LFT parameters are measured photometrically on semi-automated or fully automated chemistry analysers, with calibrators and internal quality control in every run.
1. Bilirubin - diazo (van den Bergh) reaction: bilirubin couples with diazotised sulphanilic acid to form coloured azobilirubin. Direct (conjugated) bilirubin reacts in aqueous solution without an accelerator; total bilirubin is measured with an accelerator - caffeine-sodium benzoate in the Jendrassik-Grof method (alkaline tartrate turns it blue-green, read at about 600 nm) or methanol in the Malloy-Evelyn method (about 540 nm). Indirect bilirubin = total - direct. Other methods: vanadate or bilirubin-oxidase methods, and direct spectrophotometric bilirubinometers for neonatal samples. Samples must be protected from light.
2. ALT and AST - IFCC kinetic (enzymatic UV) method: ALT transfers the amino group from alanine to 2-oxoglutarate, forming pyruvate, which is reduced by lactate dehydrogenase while NADH is oxidised to NAD⁺; for AST, the oxaloacetate formed is reduced by malate dehydrogenase. The rate of fall of absorbance at 340 nm is proportional to enzyme activity (pyridoxal-5'-phosphate is added). The older end-point Reitman-Frankel method measures the keto-acid products with 2,4-dinitrophenylhydrazine (colorimetric).
3. Alkaline phosphatase - kinetic p-nitrophenyl phosphate method (IFCC): at alkaline pH (about 10.4, AMP or diethanolamine buffer with Mg²⁺) ALP hydrolyses colourless p-nitrophenyl phosphate to yellow p-nitrophenol, measured at 405 nm. Older methods: King-Armstrong (phenyl phosphate, phenol measured with 4-aminoantipyrine) and Bodansky (inorganic phosphate).
4. Gamma-glutamyl transferase - kinetic Szasz method: GGT transfers the gamma-glutamyl group from L-gamma-glutamyl-3-carboxy-4-nitroanilide to glycylglycine, releasing yellow 5-amino-2-nitrobenzoate measured at 405 nm.
5. Total protein - biuret method: in alkaline solution cupric ions form a violet complex with peptide bonds, read at about 540 nm (refractometry is a quick alternative).
6. Albumin - dye-binding method with bromocresol green (BCG) at pH 4.2 (green-blue complex at about 630 nm) or bromocresol purple. Globulin = total protein - albumin, and the A:G ratio is calculated. Serum protein electrophoresis (cellulose acetate/ agarose, pH 8.6) shows the protein fractions (e.g. polyclonal gamma rise and beta-gamma bridging in cirrhosis).
7. Prothrombin time - clotting method: citrated plasma is mixed with tissue thromboplastin and calcium at 37 °C and the clotting time is measured manually (tilt tube) or on a coagulometer; INR = (patient PT / mean normal PT) raised to the ISI.
Other tests requested with LFT: serum ammonia (enzymatic, glutamate dehydrogenase), LDH (kinetic), and serology for hepatitis viruses (rapid tests, ELISA)."""),
    it("3. What are the diseases associated with abnormal liver function test results?", 10,
       [("Hepatocellular: viral hepatitis A-E; alcoholic liver disease; non-alcoholic fatty liver; drug/ toxin-induced injury (paracetamol, anti-TB drugs, anticonvulsants); autoimmune hepatitis; ischaemic/ congestive liver (heart failure)", 3),
        ("Chronic and other: cirrhosis, hepatocellular carcinoma and liver metastases; Wilson disease, haemochromatosis; infections - leptospirosis, malaria, typhoid, liver abscess, infectious mononucleosis", 3),
        ("Cholestatic/ obstructive: gallstones in the common bile duct, carcinoma of the head of pancreas/ cholangiocarcinoma, primary biliary cholangitis, primary sclerosing cholangitis, cholestasis of pregnancy/ drugs", 2.5),
        ("Raised bilirubin/ enzymes from outside the liver: haemolytic anaemia, Gilbert/ Crigler-Najjar syndromes, neonatal jaundice; bone disease (ALP - Paget's, metastases), muscle injury/ MI (AST)", 1.5)],
       """1. Hepatocellular (hepatitic) disorders - mainly raised ALT and AST: acute and chronic viral hepatitis (A, B, C, D, E); alcoholic hepatitis and alcoholic liver disease (AST:ALT above 2, high GGT); non-alcoholic fatty liver disease (obesity, diabetes); drug- and toxin-induced liver injury (paracetamol overdose, anti-TB drugs such as isoniazid and rifampicin, anticonvulsants, statins, herbal medicines, mushroom poisoning); autoimmune hepatitis; ischaemic hepatitis and congestive liver in heart failure.
2. Chronic liver disease and tumours: cirrhosis (low albumin, prolonged PT, raised globulin); hepatocellular carcinoma and liver metastases (raised ALP/ GGT, alpha-fetoprotein); metabolic diseases such as Wilson disease and haemochromatosis.
3. Infections affecting the liver: leptospirosis, malaria, typhoid, amoebic or pyogenic liver abscess, infectious mononucleosis, dengue, hydatid disease.
4. Cholestatic (obstructive) disorders - mainly raised ALP, GGT and conjugated bilirubin: stones in the common bile duct, carcinoma of the head of the pancreas, cholangiocarcinoma, strictures, primary biliary cholangitis, primary sclerosing cholangitis, intrahepatic cholestasis of pregnancy and drug-induced cholestasis.
5. Conditions outside the liver: haemolytic anaemias and ineffective erythropoiesis (unconjugated hyperbilirubinaemia), Gilbert and Crigler-Najjar syndromes, physiological neonatal jaundice; bone disease (raised ALP in Paget's disease, bone metastases, rickets/ osteomalacia, healing fractures, and normally in growing children and pregnancy); skeletal muscle injury and myocardial infarction (raised AST); severe illness or malnutrition and nephrotic syndrome (low albumin)."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. Describe the commonly used method for testing antibiotic sensitivity for any one organism (requirements, procedure and interpretation).", 20,
       [("Method: Kirby-Bauer disk diffusion (CLSI/ EUCAST), e.g. for E. coli from urine; requirements - pure 18-24 h culture, sterile saline, 0.5 McFarland standard, sterile swabs, Mueller-Hinton agar 4 mm deep (pH 7.2-7.4), antibiotic disks (stored -20/ 2-8 °C), forceps, incubator 35 ± 2 °C, ruler/ caliper, QC strain (E. coli ATCC 25922), CLSI zone tables", 6),
        ("Inoculum: 3-5 colonies emulsified in saline, turbidity adjusted to 0.5 McFarland (about 1.5 x 10⁸ CFU/ml), used within 15 min", 3),
        ("Procedure: swab whole plate in three directions (rotate 60°), dry 3-15 min, place disks firmly (≥ 24 mm apart, max 12 on 150 mm / 5-6 on 90 mm plate), within 15 min invert and incubate at 35 ± 2 °C for 16-18 h (24 h for some)", 5),
        ("Interpretation: measure zone diameters (mm) with ruler/ caliper against dark background; compare with CLSI breakpoint table - Susceptible, Intermediate (susceptible-dose dependent), Resistant; report only if QC strain within range; confluent growth needed", 6)],
       """The most commonly used method is the Kirby-Bauer disk diffusion test (standardised by CLSI or EUCAST), described here for Escherichia coli isolated from urine.
Requirements: a pure 18-24 hour culture of the isolate; sterile normal saline; 0.5 McFarland turbidity standard; sterile cotton swabs; Mueller-Hinton agar plates poured to a uniform depth of 4 mm (pH 7.2-7.4), dried and at room temperature; antibiotic disks of the correct potency (e.g. ampicillin 10 µg, ciprofloxacin 5 µg, ceftriaxone 30 µg, gentamicin 10 µg, nitrofurantoin 300 µg, co-trimoxazole 1.25/23.75 µg), stored at -20 °C or 2-8 °C with desiccant and brought to room temperature before opening; sterile forceps or a disk dispenser; incubator at 35 ± 2 °C; ruler or caliper; quality-control strain E. coli ATCC 25922; current CLSI interpretive tables.
Procedure:
1. Touch 3-5 similar colonies with a loop, emulsify in saline and adjust the turbidity to match the 0.5 McFarland standard (about 1.5 x 10⁸ CFU/ml) against a white card with black lines. Use within 15 minutes.
2. Dip a sterile swab, press out excess fluid against the tube wall and streak the whole agar surface evenly in three directions, rotating the plate about 60° each time, then run the swab around the rim. Let the surface dry for 3-15 minutes.
3. Place the disks with sterile forceps or a dispenser, pressing each gently so it contacts the agar, at least 24 mm apart centre to centre (no more than 12 disks on a 150 mm plate or 5-6 on a 90 mm plate). Do not move a disk once placed.
4. Within 15 minutes, invert the plates and incubate aerobically at 35 ± 2 °C for 16-18 hours.
Interpretation: check that the lawn is confluent and pure. Measure the diameter of each zone of complete inhibition (including the disk) in millimetres with a ruler or caliper on the underside of the plate against a dark background. Compare each diameter with the CLSI breakpoint table for that organism and drug and report it as Susceptible (likely to respond to the usual dose), Intermediate/ susceptible-dose-dependent, or Resistant. Results are reported only if the QC strain tested at the same time gives zones within the acceptable ranges. Other methods: MIC by broth or agar dilution, E-test (gradient strips) and automated systems (e.g. VITEK)."""),
    it("2. When carrying out disk diffusion, your quality control (QC) is out of range and you observe one of the following: (i) many zones too large; (ii) many zones too small; (iii) one or more zones too small or too large; (iv) two QC strains out of range with the same antimicrobial agent. Describe the probable cause of each observation and the action to be taken.", 15,
       [("(i) Many zones too large: inoculum too light (below 0.5 McFarland), agar too thin (< 4 mm), wrong/ contaminated QC strain, plates incubated too short or wrong conditions; action - repeat with correctly standardised inoculum, check agar depth/ new batch, subculture fresh QC strain", 4),
        ("(ii) Many zones too small: inoculum too heavy, agar too thick, disks lost potency (moisture, wrong storage, expired), delay in placing disks/ incubating, mixed/ resistant QC culture; action - re-standardise inoculum, check depth, use new lot of disks, check storage and timing", 4),
        ("(iii) One or a few zones out: deterioration of a particular labile disk (beta-lactams, clavulanate, imipenem), wrong disk/ potency, medium content (cations for aminoglycosides with Pseudomonas, thymidine for co-trimoxazole, pH for aminoglycosides/ macrolides/ tetracyclines), reading or recording error; action - re-read, repeat the test; if still out, new disks/ medium lot", 4),
        ("(iv) Two QC strains out with the same agent: problem is the antimicrobial disk itself (lost potency/ wrong disk) rather than the inoculum; action - replace that disk lot/ cartridge, do not report patient results for that drug until QC is in range (repeat on following days, investigate, document corrective action)", 3)],
       """General rule: when QC is out of range, patient results for the affected drugs are not reported until the cause is found, corrected and QC is back within limits; all steps are documented.
(i) Many zones too large: the inoculum was too light (lighter than 0.5 McFarland), the agar was too shallow (less than 4 mm), the plates were incubated too briefly or at the wrong temperature, or the QC strain was wrong, contaminated or had lost viability. Action: repeat the test with a freshly standardised inoculum (check the McFarland standard), measure the agar depth and use a correct batch of Mueller-Hinton agar, check the incubator, and subculture a fresh, pure QC strain from stock.
(ii) Many zones too small: the inoculum was too heavy, the agar was too deep, the disks had lost potency (exposed to moisture or heat, stored wrongly, past expiry), plates or disks were left too long before incubation, or the QC culture was mixed. Action: re-standardise the inoculum, check the agar depth, use a new lot of disks stored correctly (-20 °C/ 2-8 °C with desiccant, warmed to room temperature before opening), place disks and incubate within 15 minutes, and repeat with a pure QC culture.
(iii) One or more particular zones too small or too large: deterioration of a labile disk (e.g. ampicillin, amoxicillin-clavulanate, imipenem, cefaclor), the wrong disk or potency, a medium problem affecting particular drugs (wrong calcium and magnesium content changes aminoglycoside zones with Pseudomonas aeruginosa; excess thymidine gives small co-trimoxazole zones; wrong pH affects aminoglycosides, macrolides and tetracyclines), or a reading or transcription error. Action: re-read the zones and check the records; if confirmed, repeat the test; if still out of range, replace the disk lot or the medium lot and check the medium's pH and quality with the QC strains.
(iv) Two QC strains out of range with the same antimicrobial agent: since two different strains fail with the same drug, the fault is most likely the disk itself (loss of potency, wrong content or wrong disk), not the inoculum or the organism. Action: withdraw that disk lot, test a new lot (and the medium) with both QC strains, do not report patient results for that drug until QC is acceptable on repeat testing, and record the problem and corrective action (inform the supplier if a lot is defective)."""),
    it("3. Briefly describe methicillin-resistant Staphylococcus aureus (MRSA) and extended-spectrum beta-lactamases (ESBL), and their detection.", 15,
       [("MRSA: S. aureus resistant to methicillin/ oxacillin and practically all beta-lactams (except newer anti-MRSA cephalosporins) because of the mecA (or mecC) gene encoding altered PBP2a with low affinity; hospital- and community-acquired; treated with vancomycin/ linezolid; infection control", 4),
        ("MRSA detection: cefoxitin 30 µg disk diffusion (S. aureus zone ≤ 21 mm = MRSA, ≥ 22 mm susceptible, CLSI); oxacillin MIC ≥ 4 µg/ml or oxacillin screen agar (6 µg/ml, 4% NaCl); PBP2a latex agglutination; PCR for mecA; chromogenic MRSA agar for screening", 4),
        ("ESBL: plasmid-mediated beta-lactamases (TEM, SHV, CTX-M) in Enterobacterales (E. coli, Klebsiella) that hydrolyse penicillins, 3rd-generation cephalosporins and aztreonam, but not cephamycins (cefoxitin) or carbapenems; inhibited by clavulanate; often co-resistant", 3.5),
        ("ESBL detection: screening - reduced zones to cefpodoxime, ceftazidime, cefotaxime, ceftriaxone or aztreonam; confirmation - combination disk test (ceftazidime and cefotaxime with and without clavulanate: increase ≥ 5 mm = ESBL), double-disk synergy test, ESBL E-test, automated systems, molecular (PCR)", 3.5)],
       """Methicillin-resistant Staphylococcus aureus (MRSA): S. aureus strains resistant to methicillin/ oxacillin and, through the same mechanism, to virtually all beta-lactam antibiotics (penicillins, cephalosporins except the newer anti-MRSA ones such as ceftaroline, and carbapenems). Resistance is due to the mecA gene (or mecC) carried on the SCCmec element, which codes for an altered penicillin-binding protein, PBP2a, with low affinity for beta-lactams. MRSA causes hospital-acquired infections (wounds, bloodstream, pneumonia) and community-acquired skin infections; it is treated with vancomycin, linezolid and others and needs contact precautions.
Detection of MRSA:
- Cefoxitin disk diffusion (30 µg) on Mueller-Hinton agar, 35 °C for 16-18 hours (cefoxitin is a better inducer of mecA than oxacillin): for S. aureus a zone of 21 mm or less = MRSA (methicillin/ oxacillin resistant), 22 mm or more = susceptible (CLSI).
- Oxacillin MIC (4 µg/ml or more = resistant) or the oxacillin screen agar (Mueller-Hinton with 4% NaCl and 6 µg/ml oxacillin; growth after 24 hours at 35 °C = MRSA).
- Latex agglutination for PBP2a; PCR for the mecA gene (gold standard, e.g. GeneXpert); chromogenic MRSA agar for screening nasal swabs; automated systems.
Extended-spectrum beta-lactamases (ESBL): plasmid-mediated beta-lactamases (mainly TEM and SHV variants and the CTX-M family) produced mainly by Enterobacterales such as E. coli and Klebsiella pneumoniae. They hydrolyse penicillins, first- to third-generation cephalosporins (cefotaxime, ceftriaxone, ceftazidime) and aztreonam, but not cephamycins (cefoxitin) or carbapenems, and are inhibited by beta-lactamase inhibitors such as clavulanic acid. The plasmids often carry resistance to aminoglycosides, quinolones and co-trimoxazole, so carbapenems are often needed.
Detection of ESBL:
- Screening: reduced zones (or raised MICs) to one or more indicator drugs - cefpodoxime, ceftazidime, aztreonam, cefotaxime or ceftriaxone - using the CLSI screening breakpoints.
- Phenotypic confirmation: combination disk test - ceftazidime (30 µg) and cefotaxime (30 µg) disks alone and with clavulanic acid (10 µg); an increase of 5 mm or more in the zone with clavulanate for either drug confirms ESBL. Double-disk synergy test - an amoxicillin-clavulanate disk placed 20-30 mm from third-generation cephalosporin disks; enlargement of the cephalosporin zone towards the clavulanate disk (keyhole/ ghost zone) indicates ESBL. ESBL E-test strips (MIC ratio with and without clavulanate of 8 or more) and automated systems.
- Molecular methods (PCR for blaCTX-M, TEM, SHV) in reference laboratories. QC strains: K. pneumoniae ATCC 700603 (positive) and E. coli ATCC 25922 (negative)."""),
])
PATTERN = STANDARD
