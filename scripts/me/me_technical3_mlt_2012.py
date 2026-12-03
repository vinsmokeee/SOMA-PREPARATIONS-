"""ME Technical Paper III (Subject Specialisation Paper), Medical Laboratory Technology, BCSE 2012 - real paper ('Lab
Technology'; RCSC PDF; exam held 14 October 2012). The PDF is a scanned image with no text layer: every question, option,
urinalysis result and case was typed from the page images. All pages are present (cover + pages 1-6 of 6).
Same layout as the 2025 paper (the latest: 30 MCQ x 1, 4 short answers x 5, Case I or Case II x 50), so the paper is
ADDED to the pattern.
Re-layout: Section B printed two case studies ('Answer ANY one question') of 50 marks with parts a) to f) and no marks per
part. The builder reads parts a)-e) only, so each part becomes one case question numbered 1, 2, ...:
- Case 1 (urinalysis of a 52-year-old obese woman): six asks marked 10 + 8 + 7 + 8 + 7 + 10 = 50.
- Case 2 (ABO/ Rh inheritance and Rh immune globulin): printed part d is a statement with no question (a fetomaternal
  bleed, RhIG given, weak anti-D and anti-E found after delivery); it is joined to part e as question 4. Five questions
  marked 10 + 10 + 10 + 10 + 10 = 50.
Short answers 3 and 4 ask for 'a neat labelled diagram': the model answers describe the labels in words (no figure in the
paper). No figures.
Repeats: none. Every item was checked against the live MLT stems (spstems.json). Similar topic kept (not the same
question): MCQ 9 (virus family of the 2009 swine-origin influenza pandemic - the live item asks the strain, H1N1); MCQ 11
(the ASEXUAL cycle of malaria parasites occurs in man - the live 2023 MCQ asks where the SEXUAL cycle occurs; the main
session may treat it as a reverse repeat); MCQ 5 (complication of streptococcal infection - the live item asks which
organism causes rheumatic fever/ glomerulonephritis); MCQ 20 (eosinophils and allergy - the live 2020 MCQ 'Eosinophilia is
commonly seen in' has 'all of the above'); MCQ 25 (anticoagulants remove ionised calcium - the live short answer asks to
name four anticoagulants and their actions); Case 1 (diabetes with vulvovaginal candidiasis found on urinalysis - the
live 2013 diabetic case is a young woman with new type 1 diabetes and different asks); Case 2 (no live ABO/ Rh family or
RhIG case; the live MCQ on an Rh-negative mother and a homozygous Rh-positive father is a different question).
Replaced by new MCQs of the same kind (marked new):
- 7 ('the recent immunization of tetravalent HPV vaccine in our country is against': time-bound, and both 'cervical
  cancer' and 'HPV 6, 11, 16 and 18' are defensible) -> N1 (HPV 16 and 18 cause about 70% of cervical cancers).
- 18 (IQC range without a Levey-Jennings chart is satisfactory: options 'No' and 'Not at all' are the same answer) -> N2
  (Westgard 1-3s rule).
- 26 (gel electrophoresis separates by size and by charge - two defensible options) -> N3 (DNA fragments separate by size).
- 29 (normal sperm count: none of the options matches the WHO reference - lower limit 15 million/mL (2010) and 16
  million/mL (WHO manual, 6th ed., 2021)) -> N4 (WHO 2021 lower reference limit).
Kept with a note: MCQ 9 says 'the recent pandemic' - the explanation names the 2009 H1N1 pandemic; MCQ 20 keyed
'allergies' (eosinophils also rise in parasitic infections; 'infections' in general is linked with neutrophils).
Typing fixes: MCQ 3 'Mackonkey' -> 'MacConkey'; MCQ 10 option c 'Fasiolo hepatica' -> 'Fasciola hepatica'; MCQ 9 option d
'Picarno virus' -> 'Picorna virus'; MCQ 17 'Creatinine phosphokinase' -> 'Creatine phosphokinase'; MCQ 18 (replaced)
'Levy-Jening' noted; MCQ 30 'thresh hold' -> 'threshold'; MCQ 5 'Glomerulus nephritis' -> 'Glomerulonephritis'.
Checked: WHO laboratory manual for the examination and processing of human semen, 6th edition (2021) - lower reference
limit of sperm concentration 16 x 10^6/mL (https://www.who.int/publications/i/item/9789240030787). WHO, 'Cervical cancer'
fact sheet - HPV 16 and 18 cause about 70% of cervical cancers (https://www.who.int/news-room/fact-sheets/detail/cervical-cancer).
FLAGGED for a laboratory expert: Case 2 question 4/5 (deciding whether a weak anti-D after antenatal RhIG is passive or
immune - titre and timing guidance given in general terms, following BSH guidance on anti-D prophylaxis).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2012, batch 1"
GROUP_TAG = "mlt2012"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "medical-laboratory-technology"
ADDS_TO_PAPER = True  # 2025 is the latest MLT paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2012 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Medical Laboratory Technology"

MCQ = r"""[
{"n": 1, "stem": "Meningococci is", "opts": ["Haemophilus influenzae", "Neisseria meningitidis", "Streptococcus pneumoniae", "Staphylococci"]},
{"n": 2, "stem": "Of those listed below, the BEST method for detecting motility is", "opts": ["coverslip.", "Gram stain.", "supravital.", "hanging drop."]},
{"n": 3, "stem": "Escherichia coli usually grow on MacConkey agar exhibiting", "opts": ["swarming", "pink colonies", "pink periphery and a blue-black center", "black colonies with a green metallic sheen"]},
{"n": 4, "stem": "A well-controlled Gram stain would be useful in identifying", "opts": ["rabies", "gonorrhea", "tuberculosis", "amoebic dysentery"]},
{"n": 5, "stem": "Following are serious complications related to post Streptococcal infections", "opts": ["Diabetes and blood pressure", "Glomerulonephritis", "Cushing’s syndrome", "None of the above"]},
{"n": 6, "stem": "Which of the following are non fermentative bacteria", "opts": ["Escherichia coli", "Klebsiella pneumoniae", "Pseudomonas aeruginosa", "Staphylococcus aureus"]},
{"n": 7, "stem": "The recent immunization of tetravalent HPV vaccine in our country is against", "opts": ["Cervical cancer", "All HPV types", "HPV 6, 11, 16 and 18 subtypes", "HPV 16 and 18 subtypes"]},
{"n": 8, "stem": "The function of reverse transcriptase in retro-virus is to", "opts": ["Convert DNA to RNA", "Convert RNA to DNA", "Convert mRNA to proteins", "Convert tRNA to mRNA"]},
{"n": 9, "stem": "The recent pandemic of influenza or swine origin flu is caused by the following", "opts": ["Orthomyxo virus", "Paramyxo virus", "Parvo virus", "Picorna virus"]},
{"n": 10, "stem": "The scientific name of hook worm is", "opts": ["Ancylostoma duodenale", "Ascaris lumbricoides", "Fasciola hepatica", "None of the above"]},
{"n": 11, "stem": "An asexual life cycle of malaria parasites occurs in", "opts": ["Mosquitoes", "Both man and mosquitoes", "Stagnant waters", "Man"]},
{"n": 12, "stem": "Toll Like Receptors (TLR) belongs to", "opts": ["Innate immunity", "Acquired immunity", "Both", "None of them"]},
{"n": 13, "stem": "Immune cells like CD4 cells are", "opts": ["Antigens", "Lymphocytes", "Neutrophils", "All of the above"]},
{"n": 14, "stem": "The specific gravity of urine and total solids are measured by a", "opts": ["Photometer", "coulometer.", "polarimeter.", "refractometer."]},
{"n": 15, "stem": "Which of the following are diagnostically significant urinary crystals?", "opts": ["Urate", "Oxalate", "Cystine", "Calcium carbonate"]},
{"n": 16, "stem": "Abnormal fat catabolism produces", "opts": ["ketone bodies", "emotional glycosuria", "alimentary glycosuria", "orthostatic proteinuria"]},
{"n": 17, "stem": "Which one of the following is NOT a serum enzyme test used for testing liver function?", "opts": ["Alkaline phosphatase", "Lactate dehydrogenase (LDH)", "Creatine phosphokinase (CPK)", "Alanine aminotransferase (glutamic pyruvic transaminase (GPT))"]},
{"n": 18, "stem": "The use of daily internal quality control (IQC) range without the use of Levey-Jennings chart is satisfactory for laboratory quality control system", "opts": ["Yes", "No", "Partially", "Not at all"]},
{"n": 19, "stem": "The basic diluting fluid used for automated hematology procedures is", "opts": ["Osmotic", "Isotonic", "Hypotonic", "Hypertonic"]},
{"n": 20, "stem": "Eosinophils are associated with", "opts": ["allergies.", "infections.", "toxic states.", "mononucleosis."]},
{"n": 21, "stem": "Variation in the size of red blood cells is called", "opts": ["Hypochromia", "Anisocytosis", "Poikilocytosis", "Polychromatophilia"]},
{"n": 22, "stem": "An individual whose genotype is AO is mated with an individual of genotype BO. Their offspring may be of blood groups", "opts": ["A, O", "A, B", "O, B", "A, B, AB, O"]},
{"n": 23, "stem": "A \"Bombay\" individual normally possesses", "opts": ["anti-Lu(a)", "anti-Kell", "anti-H", "anti-D"]},
{"n": 24, "stem": "Sickle cell anemia is due to an abnormality in a patient's", "opts": ["Serum", "Plasma", "Hemoglobin", "Red cell maturation"]},
{"n": 25, "stem": "Most chemical anticoagulants prevent blood from clotting by removing", "opts": ["Vitamin K", "Fibrinogen", "Prothrombin", "Ionized calcium"]},
{"n": 26, "stem": "In gel electrophoresis, the separation of particles are achieved based on", "opts": ["The size of the particle", "The shape of the particle", "The ionic charge of the particle", "The weight of the particle"]},
{"n": 27, "stem": "Dehydration in histopathological tissue processing is achieved by", "opts": ["Increasing strengths of alcohol", "Decreasing strengths of alcohol", "Increasing Distilled water and paraffin wax", "Xylene"]},
{"n": 28, "stem": "In cytology, a cytocentrifuge is used to process", "opts": ["Large amount of body fluids", "A large amount of tissues", "Small amount of body fluids", "Cervical smears"]},
{"n": 29, "stem": "The normal total count of human spermatozoa is", "opts": ["Between 10-20 million spermatozoa per mL of sperm", "Between 100-150 million spermatozoa per mL of sperm", "Less than 1 million spermatozoa per mL of sperm", "More than 200 million spermatozoa per mL of sperm"]},
{"n": 30, "stem": "The renal threshold of glucose is", "opts": ["Around 80 mg/dL", "Around 180 mg/dL", "Around 100 mg/dL", "Less than 50 mg/dL"]}
]"""

KEY = {
    1: ("b", "Meningococcus is the common name of Neisseria meningitidis, a Gram-negative diplococcus that causes meningococcal meningitis and septicaemia."),
    2: ("d", "The hanging-drop preparation lets living bacteria be seen moving in a drop of fluid; a Gram stain kills and fixes the cells."),
    3: ("b", "E. coli ferments lactose, so on MacConkey agar it forms pink (lactose-fermenting) colonies; swarming is Proteus, and a green metallic sheen is seen on EMB agar."),
    4: ("b", "Gonorrhoea (urethral discharge in men) is diagnosed by Gram-negative intracellular diplococci in pus cells; rabies is a virus, TB needs ZN stain, amoebic dysentery a wet mount."),
    5: ("b", "Post-streptococcal (Streptococcus pyogenes) complications are acute glomerulonephritis and rheumatic fever."),
    6: ("c", "Pseudomonas aeruginosa is a non-fermenter (oxidative, non-lactose fermenting); E. coli and Klebsiella ferment lactose; S. aureus ferments glucose and mannitol."),
    8: ("b", "Reverse transcriptase is an RNA-dependent DNA polymerase that copies the viral RNA genome into DNA, which is then integrated into the host genome."),
    9: ("a", "Influenza viruses, including the swine-origin influenza A (H1N1) virus of the 2009 pandemic, belong to the family Orthomyxoviridae."),
    10: ("a", "Ancylostoma duodenale (and Necator americanus) are the human hookworms; Ascaris is the roundworm and Fasciola hepatica the liver fluke."),
    11: ("d", "The asexual cycle (schizogony - in liver and red cells) takes place in man, the intermediate host; the sexual cycle (gametogony, sporogony) takes place in the female Anopheles mosquito."),
    12: ("a", "Toll-like receptors are pattern-recognition receptors of innate immunity that recognise conserved microbial molecules (PAMPs)."),
    13: ("b", "CD4 cells are T-helper lymphocytes; CD4 is a surface glycoprotein and the receptor used by HIV."),
    14: ("d", "A refractometer measures the refractive index of urine, which relates to its total dissolved solids and gives the specific gravity."),
    15: ("c", "Cystine crystals (hexagonal plates) are always abnormal and indicate cystinuria; urate, oxalate and carbonate crystals are often seen in normal urine."),
    16: ("a", "When fat is broken down excessively (starvation, uncontrolled diabetes), excess acetyl-CoA forms ketone bodies - acetoacetate, beta-hydroxybutyrate and acetone."),
    17: ("c", "Creatine (phospho)kinase is a muscle enzyme used for heart and skeletal muscle damage, not liver function; ALP, ALT (GPT) and LDH are used in liver panels."),
    19: ("b", "Automated cell counters use an isotonic diluent so that red cells keep their normal size and shape during counting."),
    20: ("a", "Eosinophils increase in allergic (atopic) conditions such as asthma and hay fever, and in parasitic infections."),
    21: ("b", "Anisocytosis is variation in red cell size (shown by the RDW); poikilocytosis is variation in shape, hypochromia reduced colour."),
    22: ("d", "AO x BO gives AB, AO (group A), BO (group B) and OO (group O) - each with a chance of 1 in 4."),
    23: ("c", "Bombay (Oh) individuals lack the H antigen (no A, B or H) and have strong anti-A, anti-B and anti-H, so they can receive only Oh blood."),
    24: ("c", "Sickle cell anaemia is due to haemoglobin S - a single amino-acid change (valine for glutamic acid) in the beta-globin chain."),
    25: ("d", "EDTA, citrate and oxalate prevent clotting by binding (removing) ionised calcium, which is needed for coagulation; heparin acts through antithrombin instead."),
    27: ("a", "Tissues are dehydrated through ascending grades of alcohol (e.g. 70%, 90%, absolute) before clearing in xylene and embedding in paraffin wax."),
    28: ("c", "A cytocentrifuge (e.g. Cytospin) concentrates the cells of small volumes of low-cellularity fluids such as CSF onto a slide."),
    30: ("b", "Glucose appears in the urine when blood glucose exceeds the renal threshold of about 180 mg/dL (10 mmol/L)."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "Persistent infection with which human papillomavirus types causes about 70% of cervical cancers?",
            ["HPV 6 and 11", "HPV 16 and 18", "HPV 1 and 2", "HPV 31 and 33"], "b",
            "HPV 16 and 18 are the high-risk types responsible for about 70% of cervical cancers (WHO); types 6 and 11 cause genital warts. Quadrivalent vaccine covers 6, 11, 16 and 18."),
    new_mcq(2, T, "In internal quality control, a single control result outside the mean ± 3SD limits on a Levey-Jennings chart violates the Westgard rule:",
            ["1-2s", "1-3s", "2-2s", "R-4s"], "b",
            "The 1-3s rule rejects a run when one control exceeds ±3SD (usually random error); 1-2s is a warning rule, 2-2s and R-4s need two results."),
    new_mcq(3, T, "In agarose gel electrophoresis of DNA, fragments separate from each other mainly according to their:",
            ["Size (length in base pairs)", "Colour", "Base sequence", "Optical density"], "a",
            "All DNA has a similar charge-to-mass ratio (negative phosphate backbone) and moves towards the anode; the gel acts as a sieve, so smaller fragments move faster."),
    new_mcq(4, T, "According to the WHO laboratory manual for the examination of human semen (6th edition, 2021), the lower reference limit for sperm concentration is about:",
            ["1 million per mL", "16 million per mL", "100 million per mL", "200 million per mL"], "b",
            "The WHO 2021 manual gives the 5th-centile lower reference limit of sperm concentration as 16 x 10^6/mL (15 x 10^6/mL in the 2010 edition)."),
    saq(1, T, "Describe the biological importance of enzymes and coenzymes",
        [("Enzymes: biological catalysts (proteins) that lower activation energy, specific, work at body temperature/ pH; control metabolism (digestion, energy, DNA replication), regulation (allosteric, feedback), defence, clotting", 2),
         ("Coenzymes: non-protein organic cofactors (mostly from B vitamins - NAD+, FAD, CoA, TPP, PLP) that carry electrons/ groups and are needed for enzyme activity; apoenzyme + coenzyme = holoenzyme; deficiency diseases", 2),
         ("Clinical/ laboratory importance: serum enzymes as markers (ALT, AST, ALP, CK, amylase, lipase), enzymatic reagents (glucose oxidase, PCR polymerase), enzyme drugs and inhibitors", 1)],
        """Enzymes are biological catalysts, mostly proteins, that speed up chemical reactions in living cells by lowering the activation energy, without being used up. They are highly specific for their substrates, work under mild conditions (37 °C, near-neutral pH) and can be regulated (allosteric control, feedback inhibition, covalent modification, induction). Biological importance: they make metabolism possible - digestion of food (amylase, pepsin, lipase), release of energy (glycolysis, Krebs cycle), synthesis of proteins, lipids and nucleic acids (DNA and RNA polymerases), blood clotting, removal of toxins (liver enzymes), defence (lysozyme) and signal transduction. Without enzymes these reactions would be far too slow to sustain life.
Coenzymes are small non-protein organic molecules that bind to an enzyme (the apoenzyme) to form the active holoenzyme. They carry electrons, atoms or chemical groups between reactions. Most come from B vitamins: NAD+ and NADP+ (niacin) and FAD/ FMN (riboflavin) in oxidation-reduction; coenzyme A (pantothenic acid) in acyl transfer; thiamine pyrophosphate (B1) in decarboxylation; pyridoxal phosphate (B6) in transamination; biotin in carboxylation. Lack of a vitamin therefore reduces enzyme activity and causes deficiency diseases (beriberi, pellagra). Metal ions (Zn, Mg, Fe) act as inorganic cofactors.
Laboratory importance: enzymes released from damaged tissues are diagnostic markers (ALT/ AST for liver, CK and troponin for heart, amylase/ lipase for pancreas, ALP for bone and biliary tract), and enzymes are used as reagents (glucose oxidase, cholesterol oxidase, Taq polymerase in PCR, enzymes in ELISA)."""),
    saq(2, T, "Distinguish between colorimeter and spectrophotometer",
        [("Both measure absorbance of a coloured solution (Beer-Lambert law); colorimeter selects light with coloured glass filters - broad band, visible range only (about 400-700 nm)", 2),
         ("Spectrophotometer uses a monochromator (prism or diffraction grating) - narrow band, any selected wavelength, visible and UV (deuterium lamp) and sometimes IR; more accurate, sensitive and specific; can scan a spectrum", 2),
         ("Cost/ use: colorimeter simple, cheap, portable for routine tests (Hb, glucose by colour reaction); spectrophotometer costlier, needs quartz cuvettes for UV, used for enzyme kinetics, NADH at 340 nm, research", 1)],
        """Both instruments measure how much light of a chosen wavelength a solution absorbs, and use the Beer-Lambert law (absorbance is proportional to concentration) to find the concentration of a substance. They differ as follows:
- Wavelength selection: a colorimeter uses coloured glass or gelatin filters, which pass a broad band of light (about 20-50 nm); a spectrophotometer uses a monochromator (prism or diffraction grating) that gives a narrow band (1-10 nm) at any wavelength set.
- Range: a colorimeter works only in the visible range (about 400-700 nm) with a tungsten lamp; a spectrophotometer covers the ultraviolet (deuterium lamp, about 200-400 nm) and visible ranges, and some the infrared.
- Accuracy: a spectrophotometer is more sensitive, specific and accurate and can measure at the absorption peak; it can scan a whole absorption spectrum. A colorimeter is less precise.
- Cuvettes: glass cuvettes are enough for a colorimeter; quartz cuvettes are needed for UV work in a spectrophotometer.
- Uses and cost: the colorimeter is simple, cheap and portable, suitable for routine coloured end-point tests (haemoglobin, glucose, urea, protein); the spectrophotometer is costlier and is used for UV methods (NADH/ NADPH at 340 nm in enzyme assays), kinetic assays, nucleic acid measurement (260 nm) and research."""),
    saq(3, T, "Write about identification characters of Entamoeba coli from stool specimen with a neat labeled diagram",
        [("Cyst: 10-35 µm (usually 15-25), spherical, up to 8 nuclei (mature), nuclei with large eccentric karyosome and coarse irregular peripheral chromatin; chromatoid bodies splinter-like with pointed/ ragged ends; glycogen mass in young cysts", 2),
         ("Trophozoite: 15-50 µm, sluggish non-directional motility with short blunt pseudopodia, granular 'dirty' vacuolated cytoplasm with bacteria/ yeasts but no RBCs; one nucleus with eccentric karyosome", 1.5),
         ("Methods and differentiation: saline and iodine wet mounts, concentration (formol-ether), permanent stain (trichrome/ iron-haematoxylin); differs from E. histolytica (max 4 nuclei, central small karyosome, fine even chromatin, rounded chromatoid bars, ingested RBCs); non-pathogenic commensal - indicator of faecal contamination; labelled diagram", 1.5)],
        """Entamoeba coli is a non-pathogenic commensal amoeba of the large intestine. Its presence shows that the person has swallowed faecally contaminated food or water. It must be distinguished from the pathogenic E. histolytica.
Laboratory methods: saline and iodine wet mounts of fresh stool, formol-ether concentration for cysts, and permanent stains (trichrome or iron-haematoxylin) to see nuclear detail.
Cyst (the stage usually seen in formed stool): spherical, 10-35 µm (usually 15-25 µm); mature cyst has up to 8 nuclei (sometimes 16); each nucleus has a large, eccentric karyosome and coarse, irregular peripheral chromatin; chromatoid bodies (when present) are splinter-like with pointed or ragged ends; immature cysts may show a large glycogen mass that stains brown with iodine.
Trophozoite (in diarrhoeic stool): 15-50 µm; sluggish, non-progressive movement with short, blunt pseudopodia; granular, 'dirty' cytoplasm with many vacuoles containing bacteria and yeasts but no red cells; a single nucleus with an eccentric karyosome and coarse peripheral chromatin.
Differences from E. histolytica: E. histolytica cysts have at most 4 nuclei with a small central karyosome and fine even chromatin, and rounded (cigar-shaped) chromatoid bars; its trophozoites move actively in one direction and may contain ingested red cells.
Labelled diagram (to be drawn): (1) mature cyst - cyst wall, eight nuclei, eccentric karyosome, coarse peripheral chromatin, splinter-shaped chromatoid body; (2) trophozoite - ectoplasm, endoplasm with food vacuoles containing bacteria, blunt pseudopodium, single nucleus with eccentric karyosome."""),
    saq(4, T, "Write about the life cycle of the AIDS virus with a clear labeled diagram and describe its pathogenesis in humans.",
        [("Structure/ life cycle: HIV, a retrovirus (lentivirus) - two copies of RNA, reverse transcriptase, integrase, protease, envelope gp120/ gp41; attachment of gp120 to CD4 and co-receptor CCR5/ CXCR4, fusion (gp41), uncoating, reverse transcription to DNA, integration as provirus, transcription and translation, assembly, budding and maturation by protease", 2.5),
         ("Pathogenesis: transmission (sexual, blood, mother-to-child); acute infection with high viraemia; spread to lymph nodes; progressive destruction of CD4 T-cells, clinical latency; AIDS when CD4 < 200/µL or AIDS-defining illness - opportunistic infections (TB, PCP, candidiasis, cryptococcus, CMV) and tumours (Kaposi sarcoma, lymphoma)", 2),
         ("Labelled diagram described (steps 1-7 with host cell, CD4, co-receptor, nucleus, provirus, budding virion)", 0.5)],
        """HIV (human immunodeficiency virus), the cause of AIDS, is a retrovirus (genus Lentivirus). The virion has a lipid envelope with glycoproteins gp120 and gp41, a cone-shaped capsid (p24) containing two copies of single-stranded RNA and the enzymes reverse transcriptase, integrase and protease.
Life cycle in a CD4 cell (T-helper cells, macrophages, dendritic cells):
1. Attachment: gp120 binds the CD4 receptor and then a co-receptor (CCR5 or CXCR4).
2. Fusion and entry: gp41 fuses the viral envelope with the cell membrane and the capsid enters the cytoplasm.
3. Uncoating and reverse transcription: reverse transcriptase copies the RNA into double-stranded DNA (error-prone, so the virus mutates rapidly).
4. Integration: the viral DNA enters the nucleus and integrase inserts it into the host chromosome as a provirus (latent reservoir).
5. Transcription and translation: host RNA polymerase makes viral mRNA and genomic RNA; viral proteins are made.
6. Assembly and budding: new virions assemble at the cell membrane and bud off, taking an envelope.
7. Maturation: viral protease cleaves the polyproteins, making the virion infectious. (Each step is a target of antiretroviral drugs.)
Labelled diagram (to be drawn): host CD4 cell with CD4 receptor and co-receptor, virion attaching, fusion, uncoating, RNA to DNA, nucleus with integrated provirus, mRNA, protein synthesis, assembly and a budding virion.
Pathogenesis: HIV is transmitted by sexual contact, infected blood and needles, and from mother to child. In acute infection (2-4 weeks) there is high viraemia and a flu-like illness; the virus spreads to lymph nodes and gut lymphoid tissue, where many CD4 cells are destroyed. Antibodies and cytotoxic T-cells partly control it, and a long clinical latency (years) follows, during which the virus keeps replicating and CD4 counts fall steadily through direct killing, apoptosis, immune activation and destruction of lymphoid tissue. When the CD4 count falls below 200 cells/µL, or an AIDS-defining illness appears, the patient has AIDS: opportunistic infections (tuberculosis, Pneumocystis pneumonia, oral and oesophageal candidiasis, cryptococcal meningitis, toxoplasmosis, CMV) and tumours (Kaposi sarcoma, lymphoma), wasting and HIV dementia. Antiretroviral therapy suppresses the virus and allows CD4 recovery."""),
]
C1 = """Case 1
A 52-year-old obese woman is seen by her physician. She complains of perineal itching. A pelvic exam reveals that the woman has a white discharge that is collected and sent for culture and identification. Additionally, the woman is instructed to collect a midstream clean catch urine specimen. The urine is sent to the laboratory for a routine urinalysis and the following results are obtained:
Physical testing: Yellow, cloudy with no odor
Chemical testing: Glucose = 500 mg/dL, Clinitest = 500 mg/dL; Bilirubin = negative, Ketones = negative, Protein = negative, Urobilinogen = normal, Nitrite = negative, Specific gravity = 1.015, pH 5.0, Leucocyte = positive
Microscopic analysis: RBC = 0-2/hpf, WBC = 10-15/hpf, seen in clumps; Casts = 0-2 hyaline; Epithelial cells = many, squamous epithelial cells seen; Bacteria = negative; Crystals = few urates; Yeast = moderate"""
C2 = """Case 2
A group "A" man marries a group "AB" woman. The man's father is group "O"."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. Identify the abnormal findings.", 10,
       [("Physical: cloudy (turbid) urine", 1),
        ("Chemical: glucose 500 mg/dL on reagent strip and Clinitest (glycosuria); leucocyte esterase positive", 3),
        ("Microscopy: WBC 10-15/hpf in clumps (normal 0-5); many squamous epithelial cells; moderate yeast", 4),
        ("States that the other results are normal (SG, pH, protein, ketones, bilirubin, urobilinogen, nitrite, bacteria, RBC 0-2, few hyaline casts, few urates)", 2)],
       """Abnormal findings: (1) cloudy appearance; (2) glucose 500 mg/dL by reagent strip, confirmed as 500 mg/dL by Clinitest (marked glycosuria); (3) leucocyte esterase positive; (4) WBC 10-15/hpf, in clumps (normal 0-5/hpf); (5) many squamous epithelial cells; (6) moderate yeast.
Normal findings: yellow colour, no odour, specific gravity 1.015, pH 5.0, negative protein, ketones, bilirubin and nitrite, normal urobilinogen, RBC 0-2/hpf, 0-2 hyaline casts, few urate crystals (normal in acid urine) and no bacteria."""),
    it("2. What results suggest that the woman has a vaginitis?", 8,
       [("Clinical: perineal itching and white discharge", 2),
        ("Urine: yeast (moderate) with many squamous epithelial cells and clumped WBCs/ positive leucocyte esterase - genital (vaginal) contamination", 4),
        ("Against UTI: nitrite negative, no bacteria - leucocytes come from the vagina, not a bacterial UTI", 2)],
       """The clinical picture of perineal itching and a white vaginal discharge points to vaginitis. In the urine, moderate yeast together with many squamous epithelial cells and WBCs in clumps (positive leucocyte esterase) shows that vaginal secretions containing yeast and inflammatory cells have entered the specimen. The nitrite test is negative and no bacteria are seen, so the white cells are not from a bacterial urinary tract infection but from inflammation of the vagina and vulva."""),
    it("3. What is the most likely cause of the vaginitis?", 7,
       [("Candida albicans - vulvovaginal candidiasis (yeast infection)", 4),
        ("Reasons/ confirmation: thick white discharge, itching, yeast in urine; predisposed by diabetes and obesity; culture of discharge on Sabouraud agar, KOH/ Gram stain showing budding yeast and pseudohyphae, germ tube test", 3)],
       """The most likely cause is Candida albicans (vulvovaginal candidiasis). Itching with a thick white (curd-like) discharge and yeast cells in the urine are typical, and diabetes and obesity are well-known predisposing factors. The laboratory confirms it by a wet mount or 10% KOH/ Gram stain of the discharge showing budding yeast cells and pseudohyphae, and by culture on Sabouraud dextrose agar with identification (germ tube test positive for C. albicans)."""),
    it("4. What results indicate that the urine was not a midstream clean catch?", 8,
       [("Many squamous epithelial cells - from vulva/ vagina, the main marker of contamination", 4),
        ("Yeast and clumped WBCs from vaginal discharge; leucocyte esterase positive without nitrite/ bacteria; advise proper collection (cleaning, separating labia, midstream) or catheter sample", 4)],
       """The presence of many squamous epithelial cells is the main sign: these cells come from the vulva and vagina (and distal urethra) and appear in large numbers when the genital area is not cleaned and the labia are not held apart, or when the first part of the stream is collected. The moderate yeast and the WBCs in clumps (with a positive leucocyte esterase but negative nitrite and no bacteria) also come from the vaginal discharge rather than the bladder. A properly collected midstream clean-catch sample (after cleaning, with the labia separated, collecting the middle of the stream) - or a catheter sample if needed - should be requested."""),
    it("5. What is the most likely diagnosis for this woman?", 7,
       [("Diabetes mellitus (probably type 2 - age 52, obese; no ketones) - undiagnosed/ uncontrolled", 4),
        ("With vulvovaginal candidiasis as its complication; confirm diabetes by fasting plasma glucose ≥ 126 mg/dL, random ≥ 200 with symptoms, OGTT, HbA1c ≥ 6.5%", 3)],
       """The most likely diagnosis is diabetes mellitus, probably type 2 (a 52-year-old obese woman, marked glycosuria with no ketonuria), which is undiagnosed or poorly controlled, complicated by vulvovaginal candidiasis. The diabetes must be confirmed by blood tests: fasting plasma glucose of 126 mg/dL (7.0 mmol/L) or more, a random plasma glucose of 200 mg/dL (11.1 mmol/L) or more with symptoms, a 2-hour OGTT value of 200 mg/dL or more, or HbA1c of 6.5% or more."""),
    it("6. How does this diagnosis explain the presence of the glucose in the urine?", 10,
       [("Normally glucose is filtered and completely reabsorbed in the proximal tubule (SGLT transporters); urine glucose negative", 3),
        ("In diabetes, insulin deficiency/ resistance raises blood glucose above the renal threshold (~180 mg/dL); filtered load exceeds tubular maximum (Tm) - glucose spills into urine", 4),
        ("Clinitest = strip result confirms the reducing substance is glucose; glycosuria also favours Candida growth (sugar-rich urine and secretions) and causes osmotic diuresis", 3)],
       """Normally glucose is freely filtered by the glomeruli and almost completely reabsorbed in the proximal convoluted tubule by sodium-glucose co-transporters, so the urine contains no detectable glucose. Reabsorption has an upper limit (the tubular maximum); it is exceeded when the blood glucose rises above the renal threshold of about 180 mg/dL (10 mmol/L).
In diabetes mellitus, insulin resistance and relative insulin deficiency prevent glucose from entering the tissues, so the blood glucose rises above the renal threshold; the excess filtered glucose cannot be reabsorbed and spills into the urine (glycosuria). The Clinitest (copper reduction) result equals the glucose oxidase strip result, confirming that the reducing substance is glucose and not another sugar. Glucose in the urine draws water with it (osmotic diuresis, polyuria), and the sugar-rich urine and genital secretions favour the growth of Candida, which explains the vaginitis."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. What are the possible ABO groups of children produced from this mating?", 10,
       [("Man is group A with an O father, so his genotype is AO; woman AB has genotype AB", 3),
        ("Punnett square: AA, AB, AO, BO", 3),
        ("Children: group A (AA, AO) 50%, group AB 25%, group B 25%; group O not possible", 4)],
       """The man is group A and his father is group O (genotype OO), so the man must have received an O gene from his father: his genotype is AO. The woman is group AB (genotype AB).
Punnett square (man A or O x woman A or B): A + A = AA (group A); A + B = AB (group AB); O + A = AO (group A); O + B = BO (group B).
Possible children: group A (1/2, i.e. 50%), group AB (1/4, 25%) and group B (1/4, 25%). A group O child is not possible because the mother always gives A or B."""),
    it("2. The woman is Rh negative and the man is Rh positive. The man's mother was also Rh negative. What is the chance that their offspring will be Rh negative?", 10,
       [("Rh negative = dd; man Rh positive with an Rh-negative (dd) mother must be heterozygous Dd", 4),
        ("Dd x dd gives Dd and dd in equal proportion", 3),
        ("Chance of an Rh-negative child = 1/2 (50%) for each pregnancy (and 50% Rh-positive - risk of HDFN)", 3)],
       """Rh negative means the D antigen is absent (genotype dd). The woman is dd. The man is Rh positive, but his mother was Rh negative (dd) and gave him a d gene, so he must be heterozygous, Dd.
Dd x dd gives Dd (Rh positive) and dd (Rh negative) in equal numbers. So each child has a 1 in 2 (50%) chance of being Rh negative - and a 50% chance of being Rh positive, which can sensitise the Rh-negative mother and lead to haemolytic disease of the fetus and newborn."""),
    it("3. Because the pregnancy is high risk, the woman wants her husband to donate blood for her. Give two reasons why this is not a good idea.", 10,
       [("Husband is Rh (D) positive - his red cells would immunise the Rh-negative woman to anti-D (and other antigens), harming this and future pregnancies (HDFN)", 4),
        ("The fetus carries the father's antigens: transfusion of his red cells, platelets or white cells sensitises her to paternal red cell, HLA and platelet antigens - antibodies can cross the placenta (HDFN, neonatal alloimmune thrombocytopenia) and complicate cross-matching", 4),
        ("Other points: directed donation is not safer (pressure, may hide risk), TA-GVHD risk with related donors needs irradiation, ABO/ Rh compatible screened blood from the blood bank is preferred", 2)],
       """1. The husband is Rh (D) positive and the woman is Rh negative. A transfusion of his red cells would expose her to the D antigen and could make her form anti-D, which would cross the placenta and destroy the red cells of an Rh-positive baby (haemolytic disease of the fetus and newborn) in this and future pregnancies, and would make finding compatible blood for her harder.
2. The baby inherits half of its antigens from the father. Transfusing the husband's blood would sensitise the woman to his other red cell antigens (for example E, Kell), HLA and platelet antigens; the resulting IgG antibodies can cross the placenta and cause haemolytic disease of the newborn or neonatal alloimmune thrombocytopenia, and can cause reactions to later transfusions (also of platelets) and difficulties in cross-matching.
Other reasons: directed donations are not safer than volunteer donations - family donors may feel pressure and hide risk factors; and blood from relatives carries a risk of transfusion-associated graft-versus-host disease, so it must be irradiated. ABO- and Rh-compatible, fully screened blood from the blood bank should be used."""),
    it("4. During the pregnancy, the woman experienced a fetomaternal bleed and was given Rh immune globulin. Post delivery, she is re-evaluated and it is found that she has developed a weak Anti-D and an Anti-E. Is she a candidate for Rh immune globulin now?", 10,
       [("Weak anti-D soon after antenatal RhIG is most likely passive (from the injected RhIG), not active immunisation - she is not yet sensitised", 4),
        ("So yes, she is still a candidate for postpartum RhIG if the baby is D positive (within 72 h), with a dose based on the size of the fetomaternal bleed", 4),
        ("Anti-E is an immune alloantibody (RhIG contains only anti-D) - it does not stop RhIG but needs follow-up, E-negative blood and monitoring in future pregnancies; RhIG is not given if she is already actively immunised to D", 2)],
       """Probably yes. A weak anti-D found within weeks of an antenatal dose of Rh immune globulin is most likely passive anti-D - the injected antibody still circulating (it can be detected for up to about 8-12 weeks) - and not anti-D made by her own immune system. A woman with passive anti-D is not sensitised and should still receive postpartum Rh immune globulin (within 72 hours of delivery) if the baby is D positive, with the dose adjusted to the size of the fetomaternal haemorrhage.
The anti-E is different: Rh immune globulin contains only anti-D, so anti-E must be an immune alloantibody she formed against the baby's E antigen (from the father). It does not prevent giving RhIG, but it must be recorded, she must receive E-negative blood if transfused, and future pregnancies must be monitored for haemolytic disease due to anti-E.
Rh immune globulin would not be useful only if the anti-D were shown to be her own immune anti-D (already actively immunised)."""),
    it("5. What could be done to aid in determining this?", 10,
       [("Review history and records: date and dose of antenatal RhIG, antibody screen before RhIG (negative?), any earlier pregnancies/ transfusions", 3),
        ("Laboratory: anti-D titration/ quantification - passive anti-D is weak (low titre, e.g. ≤ 4, < 0.2 IU/mL) and falls over time; repeat sample later; IgG only; antibody identification panel for anti-E", 4),
        ("Baby: cord blood D typing and DAT; quantify fetomaternal haemorrhage (rosette screening test, Kleihauer-Betke acid elution or flow cytometry) to calculate RhIG dose; if in doubt, give RhIG", 3)],
       """1. Check the history and records: the date and dose of the antenatal RhIG and the result of her antibody screen before it was given. If the screen was negative before RhIG and the anti-D appeared after it, the anti-D is very likely passive.
2. Quantify and follow the anti-D: passive anti-D is usually weak (low titre, for example 4 or less, or a low concentration in IU/mL) and declines over the following weeks; immune anti-D is usually stronger and rises. Repeat testing on a later sample helps. Identify the other antibody (anti-E) with an antibody identification panel.
3. Test the baby: cord blood ABO and D typing and a direct antiglobulin test (DAT) - RhIG is needed only if the baby is D positive.
4. Measure the fetomaternal haemorrhage: a rosette screening test followed by a Kleihauer-Betke (acid elution) test or flow cytometry to estimate the volume of fetal blood in the mother's circulation and calculate the dose of RhIG (a standard dose covers a bleed of a set volume of fetal red cells).
5. Consult the blood transfusion specialist; when it cannot be decided whether the anti-D is passive or immune, guidelines advise giving RhIG, because it does no harm and may prevent sensitisation.""",
       ),
])
for q in Q:
    if q["key"] in ("C2Q4", "C2Q5"):
        q["issues"] = ["Distinguishing passive from immune anti-D after antenatal RhIG (titre, timing) is given in general terms following BSH anti-D prophylaxis guidance: laboratory expert to confirm."]

PATTERN = STANDARD
