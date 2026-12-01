"""ME Technical Paper III (Subject Specialisation Paper), Veterinary Science, BCSE 2020 - real paper (PDF sent by the founder; exam held
27 February 2021). Re-laid to the 2025 layout (the latest): 30 MCQs; Part II any 5 of 6 short answers x 6; Section B any 2 of 4
questions x 20. The 2020 paper had four short answers x 5 and two 50-mark cases (Case I Newcastle disease outbreak investigation,
Case II ovariohysterectomy in a bitch).
MCQs: repeats of questions already live for Veterinary Science (recorded as appearances, NOT loaded and NOT padded): MCQ 1 (World
Rabies Day = 2022 MCQ), MCQ 2 (drug for (demodectic) mange in dogs = 2022 MCQ), MCQ 3 (gid in yak - Taenia multiceps = 2022 short
answer, part a), MCQ 7 (milk fever - low blood calcium = 2025 MCQ), MCQ 8 (who discovered penicillin = 2025 MCQ), MCQ 11 (source
of Trichinella infection = 2022 MCQ), MCQ 14 (gold standard test for rabies = 2022 MCQ), MCQ 17 (migratory waterfowl - avian
influenza = 2023 MCQ), MCQ 20 (vincristine for canine TVT = 2022 MCQ), MCQ 21 (oestrus synchronisation = 2021 MCQ 4), MCQ 22
(10% formalin for histopathology = 2021 MCQ 17), MCQ 23 (blackleg in a calf = 2021 MCQ 19), MCQ 29 (drug for tapeworms -
praziquantel = 2022 MCQ).
Replaced (marked new): MCQ 10 (drug of choice for haemorrhagic septicaemia - streptopenicillin and 33.3% sulphadimidine are both
accepted treatments; the same question was left out of 2021 and 2022 for this reason) -> N1; MCQ 16 (acronym of the World
Organisation for Animal Health - the organisation has used the acronym WOAH since 2022, so the keyed "OIE" is out of date)
-> N2. So 17 MCQs load (15 real + 2 new).
Short answers: re-marked 5 -> 6. SAQ 1 (abbreviations, five parts 1 -> 1.2 each) and SAQ 4 (macrolides: a 1 -> 1.5, b 3, c 1 ->
1.5) kept. SAQ 2 (6-week-old birds with muscle haemorrhages and oedematous bursa - IBD diagnosis, control and advice) repeats
2021 short answer 1 (same scenario: tentative diagnosis, advice, vaccination); SAQ 3 (fasciolosis in a cow: drug and dose,
management advice, two species) repeats 2025 short answer (bottle-jaw cow from marshy pasture: diagnosis, treatment and control
plan) - both recorded, not loaded. Two new short answers (ketosis in dairy cows, coccidiosis in broilers; marked new) added for
the six-question layout; the two repeats are not padded, so 4 short answers load.
Section B: Case I (Newcastle disease, 10 + 10 + 15 + 15) split into two 20-mark questions: Question 1 = clinical and
epidemiological investigation (10 + 10, marks kept); Question 2 = laboratory investigation and control measures (15 + 15 ->
10 + 10). Printed sub-parts a), b) ... are written (i), (ii) .... Case II (ovariohysterectomy, 5 + 15 + 20 + 10): Question 3 =
appointment and preparation advice, pre-anaesthesia and anaesthesia (5 + 15, marks kept). Case II Q3 (removing the ovaries and
uterus) and Q4 (post-surgery care) repeat 2021 Section B Question 2 part 1 (ovariohysterectomy in a female dog including
post-operative care) - recorded, not loaded and not padded, so 3 long questions load.
Similar topics kept as their own questions: SAQ 4 (macrolides; a live short answer asks the same three things about penicillins),
Case I (Newcastle disease; a live question uses the same investigation outline for infectious bursal disease), MCQ 9 (what AMR
stands for; a live short answer asks to define AMR and its drivers), MCQ 27 (hydatid disease from dogs and vegetables; a live MCQ
asks the causative agent of hydatidosis), MCQ 13 (rabies brain sample preservative; a live MCQ asks the appropriate sample),
MCQ 18 (strangles; a live short answer covers strangles diagnosis and treatment), Question 3 (pre-anaesthesia and anaesthesia;
2021 Question 1 part 4 asks about administering anaesthesia in field CNVR, 4 marks).
No figures in this paper.
To check by an expert: Question 2 part 2 (Newcastle disease vaccination schedule used in Bhutan), Question 3 part 2 (anaesthetic
drugs and doses against Bhutan's formulary), MCQ 19 and MCQ 30 stems (Bhutan rabies endemic area; first report of lumpy skin
disease in Bhutan in 2020).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Veterinary Science): BCSE 2020, batch 1"
GROUP_TAG = "vet2020"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "veterinary-science"
ADDS_TO_PAPER = True  # 2025 is the latest Veterinary Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2020 Main Examination, Technical Paper III, Veterinary Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Veterinary Science"

MCQ = r"""[
{
"n": 1,
"stem": "Every year around the world, the World Rabies Day (WRD) is observed on",
"opts": [
"August 28",
"September 28",
"October 28",
"November 28"
]
},
{
"n": 2,
"stem": "Commonly used agent in dogs for the treatment of mange caused by Demodex mange is",
"opts": [
"Mebendazole",
"Praziquintal",
"Ivermectin",
"Piperazine"
]
},
{
"n": 3,
"stem": "Which parasite should you control to prevent Gid disease in yak?",
"opts": [
"Taenia saginata",
"Taenia multiceps",
"Taenia hydatigera",
"Taenia multilocularis"
]
},
{
"n": 4,
"stem": "Which one of the following is the common viral disease that affects goat?",
"opts": [
"Newcastle disease",
"Peste des petit ruminant",
"Distemper",
"Infectious bovine rhinotracheitis"
]
},
{
"n": 5,
"stem": "Humane and internationally accepted process of making animal unconscious to reduce pain during slaughter is by using",
"opts": [
"Stun gun",
"Bullets from gunshot",
"Hanging",
"Axing"
]
},
{
"n": 6,
"stem": "An adult cow behaves like a bull, shows enhanced sexual behaviour, mounts on other cows and comes back to heat time again. What is the condition called?",
"opts": [
"Silent heat",
"Pica",
"Anoestrus",
"Follicular cyst"
]
},
{
"n": 7,
"stem": "Milk fever in recently calved high yielding cow is caused by",
"opts": [
"increased body temperature.",
"decreased blood magnesium.",
"decreased blood calcium.",
"decreased blood cobalt."
]
},
{
"n": 8,
"stem": "Who discovered penicillin?",
"opts": [
"Gerhard Domagk",
"Robert Coghill",
"Howard Florey",
"Alexander Fleming"
]
},
{
"n": 9,
"stem": "What does AMR stand for in terms of an antimicrobial not able to treat an infection that was treatable earlier with the same antimicrobial?",
"opts": [
"Antimicrobial residue",
"Anamnestic records",
"Amplified residue",
"Antimicrobial resistance"
]
},
{
"n": 10,
"stem": "What is the drug of choice for treatment of Haemorrhagic Septicaemia (Pasteurellosis) in cattle?",
"opts": [
"Streptopenicillin",
"Gentamycin",
"33.3% Sulphadimidine",
"Erythromycin"
]
},
{
"n": 11,
"stem": "Which of the following animals would be the most likely to serve as a source of Trichinella spp. infection to humans in Bhutan?",
"opts": [
"Wild pigs",
"Cattle",
"Dogs",
"Poultry"
]
},
{
"n": 12,
"stem": "The process of spreading malignant tumour cells across different organs and systems in the body is called",
"opts": [
"Transmigration",
"Metastasis",
"Haemoptysis",
"Benignation"
]
},
{
"n": 13,
"stem": "For diagnosis of rabies in a cow, brain sample should be preserved in",
"opts": [
"10% Formalin",
"absolute alcohol",
"2% Citric Acid",
"50% glycerol phosphate buffered saline"
]
},
{
"n": 14,
"stem": "What is the gold standard test for diagnosis of rabies in animal?",
"opts": [
"Rapid test",
"Fluorescent antibody test (FAT)",
"Enzyme linked immunosorbent assay (ELISA)",
"Polymerase chain reaction (PCR)"
]
},
{
"n": 15,
"stem": "The apex body for animal health related matters in Bhutan is",
"opts": [
"National Centre for Animal Health, Serbithang",
"National Dairy Development Centre, Yusepang",
"National Animal Hospital, Chubachu",
"Regional Livestock Development Centre, Tsimasham"
]
},
{
"n": 16,
"stem": "Acronym for World Organization for Animal Health is",
"opts": [
"FAO",
"OIE",
"WHO",
"WTO"
]
},
{
"n": 17,
"stem": "Migratory water fowls are implicated for the long-distance transmission or spread of which disease?",
"opts": [
"Infectious bursal disease",
"Avian influenza",
"Infectious bronchitis",
"Avian leucosis"
]
},
{
"n": 18,
"stem": "A bacterial infection in horse characterized by swelling of submandibular lymph node, mucopurulent discharge from nose and difficulty in swallowing of feed is called",
"opts": [
"pink eye",
"strangles",
"locked jaw",
"glanders"
]
},
{
"n": 19,
"stem": "Rabies endemic areas in Bhutan are",
"opts": [
"southern border with India.",
"north-western border with India.",
"northern border with China.",
"central part of Bhutan."
]
},
{
"n": 20,
"stem": "Which of the following is most effective treatment for early-stage canine transmissible venereal tumour (TVT)?",
"opts": [
"Streptomycin sulfate",
"Sucralfate",
"Vincristine sulfate",
"Benzyl penicillin"
]
},
{
"n": 21,
"stem": "In animal reproduction, a strategy is commonly applied to bring group of cows in heat and impregnate together so that calving occurs at the same time. This strategy is usually practised for the convenience of management. What is this strategy called?",
"opts": [
"Use of sorted semen",
"Cloning",
"Progeny testing",
"Oestrus synchronization"
]
},
{
"n": 22,
"stem": "Samples for histopathological analysis should be preserved in",
"opts": [
"5% formalin",
"10% formalin",
"15% formalin",
"20% formalin"
]
},
{
"n": 23,
"stem": "A young and healthy calf died suddenly with swelling on thigh muscle. On palpation, there is a crepitating sound. What is the disease suspected?",
"opts": [
"Blackleg",
"Pasteurellosis",
"Enterotoxaemia",
"Tetanus"
]
},
{
"n": 24,
"stem": "Major fungal toxin found in poorly manufactured and stored animal feed is",
"opts": [
"Neurotoxin",
"Haemotoxin",
"Aflatoxin",
"Hepatotoxin"
]
},
{
"n": 25,
"stem": "Which of the following leucocyte is seen in enhanced count in allergic or parasitic infection?",
"opts": [
"Neutrophil",
"Eosinophil",
"Monocyte",
"Lymphocyte"
]
},
{
"n": 26,
"stem": "Which of the following disease is transmitted by ticks?",
"opts": [
"Pasteurella",
"Salmonella",
"Trichinella",
"Crimean-Congo Haemorrhagic Fever"
]
},
{
"n": 27,
"stem": "Which of the following parasitic disease spread in humans is associated with free-roaming dogs and contaminated vegetables?",
"opts": [
"Echinococcus",
"Taenia taeniaeformis",
"Raillatenia",
"Taenia multiceps"
]
},
{
"n": 28,
"stem": "Traumatic reticulo pericarditis (TRP) in cattle involves which of the following organs?",
"opts": [
"Rumen-reticulum-omasum-abomasum",
"Rumen-reticulum-omasum-diaphragm",
"Reticulum-diaphragm-heart",
"Diaphragm and heart"
]
},
{
"n": 29,
"stem": "What is the choice of drug for deworming dogs against tapeworm?",
"opts": [
"Praziquantel",
"Triclabendazole",
"Piperazine",
"Oxyclozanide"
]
},
{
"n": 30,
"stem": "A recent spread of a cattle disease in India and also reported for the first time in Bhutan, that affects integumentary system is",
"opts": [
"Warble",
"Ringworm",
"Lumpy skin disease",
"Mange"
]
}
]"""

KEY = {
    4: ("b", "Peste des petits ruminants (a morbillivirus) is a major viral disease of goats and sheep; Newcastle disease affects birds, distemper dogs, IBR cattle."),
    5: ("a", "Stunning (captive-bolt 'stun gun', or electrical stunning) makes the animal unconscious before bleeding - the humane, internationally accepted (WOAH) method."),
    6: ("d", "Bull-like behaviour, nymphomania and frequent or persistent heat in a cow are typical of cystic ovarian (follicular) cysts."),
    9: ("d", "AMR = antimicrobial resistance: a microbe no longer responds to a drug that used to treat it."),
    12: ("b", "Metastasis is the spread of malignant tumour cells from the primary site to other organs."),
    13: ("d", "For rabies diagnosis (FAT) brain tissue is sent chilled or in 50% glycerol saline, which keeps the virus/ antigen; formalin fixes it (histopathology only)."),
    15: ("a", "The National Centre for Animal Health, Serbithang is Bhutan's apex (national referral) body for animal health."),
    18: ("b", "Strangles (Streptococcus equi subsp. equi): submandibular lymph node abscesses, mucopurulent nasal discharge and difficulty in swallowing."),
    19: ("a", "Rabies is endemic in the southern dzongkhags along the border with India; outbreaks elsewhere arise from introductions."),
    24: ("c", "Aflatoxins from Aspergillus flavus/ parasiticus are the main mycotoxins in badly made or stored feed."),
    25: ("b", "Eosinophilia is typical of allergic reactions and parasitic (especially helminth) infections."),
    26: ("d", "Crimean-Congo haemorrhagic fever virus is transmitted mainly by Hyalomma ticks."),
    27: ("a", "Echinococcus granulosus eggs from dog faeces contaminate vegetables and hands; humans develop hydatid cysts."),
    28: ("c", "In TRP a swallowed sharp metal object pierces the reticulum, then the diaphragm and the pericardium/ heart."),
    30: ("c", "Lumpy skin disease spread through India from 2019 and was first reported in Bhutan in 2020; it causes skin nodules."),
}
FIX = {
    4: {"opts": ["Newcastle disease", "Peste des petits ruminants", "Distemper", "Infectious bovine rhinotracheitis"]},
    6: {"stem": "An adult cow behaves like a bull, shows enhanced sexual behaviour, mounts on other cows and comes back into heat time and again. What is the condition called?"},
    24: {"stem": "The major fungal toxin found in poorly manufactured and stored animal feed is"},
    25: {"stem": "Which of the following leucocytes is seen in increased numbers in allergic or parasitic infections?"},
    26: {"stem": "Which of the following diseases is transmitted by ticks?"},
    27: {"stem": "Which of the following parasitic diseases spread to humans is associated with free-roaming dogs and contaminated vegetables?", "opts": ["Echinococcus", "Taenia taeniaeformis", "Raillietina", "Taenia multiceps"]},
    28: {"stem": "Traumatic reticulopericarditis (TRP) in cattle involves which of the following organs?"},
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "The drug of choice for treating bovine tropical theileriosis (Theileria annulata) is", ["Buparvaquone", "Praziquantel", "Ivermectin", "Oxyclozanide"], "a",
            "Buparvaquone (2.5 mg/kg IM) is the specific theilericidal drug; praziquantel is for tapeworms, ivermectin for nematodes and ectoparasites, oxyclozanide for flukes."),
    new_mcq(2, T, "The Codex Alimentarius Commission, which sets international food safety standards, is run jointly by", ["FAO and WHO", "WOAH and WTO", "UNEP and WHO", "FAO and UNICEF"], "a",
            "The Codex Alimentarius Commission is the joint FAO/WHO food standards body; WOAH sets animal health standards, which the WTO SPS Agreement recognises."),
]
Q += [
    saq(1, T, """Write the full form of the abbreviation in each question:
a) If RNA is ribonucleic acid and DNA is deoxyribonucleic acid, what is TNA? (1.2 marks)
b) If PCR is polymerase chain reaction, what is RT-PCR? (1.2 marks)
c) If AMR is antimicrobial resistance, what is AST? (1.2 marks)
d) If RDT is rapid diagnostic test, what is LFA? (1.2 marks)
e) If SBA is sheep blood agar, what is SDA? (1.2 marks)""",
        [("a) Total nucleic acid (DNA + RNA extracted together)", 1.2),
         ("b) Reverse transcription polymerase chain reaction (RNA copied to cDNA, then amplified)", 1.2),
         ("c) Antimicrobial susceptibility testing (antibiotic sensitivity test)", 1.2),
         ("d) Lateral flow assay (immunochromatographic strip test)", 1.2),
         ("e) Sabouraud dextrose agar (selective medium for fungi)", 1.2)],
        """a) TNA = total nucleic acid - DNA and RNA extracted together from a sample (used when testing for both DNA and RNA pathogens).
b) RT-PCR = reverse transcription polymerase chain reaction - viral RNA is first copied into complementary DNA by reverse transcriptase and then amplified by PCR (used for RNA viruses such as rabies, Newcastle disease, avian influenza, FMD); in real time it is written rRT-PCR or RT-qPCR.
c) AST = antimicrobial susceptibility testing - tests (disc diffusion, MIC) showing which antimicrobials inhibit a bacterial isolate.
d) LFA = lateral flow assay - an immunochromatographic strip test, the usual format of rapid diagnostic tests.
e) SDA = Sabouraud dextrose agar - an acidic, high-glucose medium selective for fungi (dermatophytes, yeasts and moulds).""", marks=6),
    saq(4, T, """Macrolides class of antibiotics are commonly used in upper respiratory infection.
a) Name two commonly used macrolides class of antibiotics. (1.5 marks)
b) Describe the mode of action of macrolides. (3 marks)
c) Name two bacterial infections for which macrolides are indicated. (1.5 marks)""",
        [("a) Any two: erythromycin, tylosin, tilmicosin, azithromycin, clarithromycin, spiramycin, tulathromycin, tylvalosin", 1.5),
         ("b) Bind reversibly to the 50S ribosomal subunit (23S rRNA) at the polypeptide exit tunnel", 1),
         ("b) Block translocation/ elongation of the peptide chain - inhibit bacterial protein synthesis", 1),
         ("b) Mainly bacteriostatic (cidal at high concentration); active against Gram-positives, Mycoplasma, some Gram-negatives (Pasteurella, Mannheimia); concentrate in tissues and phagocytes", 1),
         ("c) Any two: Mycoplasma infections (CRD in poultry, contagious caprine/ bovine pleuropneumonia), bovine respiratory disease (Mannheimia/ Pasteurella), swine enzootic pneumonia, Lawsonia ileitis, Campylobacter, Rhodococcus equi in foals, staphylococcal/ streptococcal infections in penicillin-allergic patients", 1.5)],
        """a) Erythromycin and tylosin (others: tilmicosin, azithromycin, clarithromycin, spiramycin, tulathromycin, tylvalosin).
b) Macrolides bind reversibly to the 23S rRNA of the 50S ribosomal subunit, near the peptidyl transferase centre in the polypeptide exit tunnel. This blocks translocation and elongation of the growing peptide chain, so bacterial protein synthesis stops. Because mammalian ribosomes (80S) differ, toxicity is selective. They are mainly bacteriostatic (bactericidal at high concentrations against very sensitive organisms), with a spectrum covering Gram-positive bacteria, Mycoplasma and some Gram-negatives (Pasteurella, Mannheimia, Campylobacter); they concentrate in lung tissue and phagocytes, which suits respiratory infections. Resistance arises by methylation of the ribosomal target (erm genes), efflux pumps or drug inactivation.
c) Mycoplasma infections (chronic respiratory disease in poultry - tylosin; contagious caprine pleuropneumonia) and bovine respiratory disease caused by Mannheimia haemolytica/ Pasteurella multocida (tilmicosin, tulathromycin). Others: swine enzootic pneumonia, Lawsonia ileitis in pigs, Campylobacter enteritis, Rhodococcus equi pneumonia in foals.""", marks=6),
    dict(saq(5, T, """A high-yielding dairy cow, three weeks after calving, has a poor appetite (refuses concentrates), a fall in milk yield and loss of body condition. Her breath has a sweet, fruity smell.
a) What is the condition, and why does it occur at this stage of lactation? (2 marks)
b) How would you confirm the diagnosis? (2 marks)
c) Outline the treatment and prevention. (2 marks)""",
        [("a) Ketosis (acetonaemia); negative energy balance in early lactation - energy demand for milk exceeds intake, fat mobilised, excess ketone bodies (acetone, acetoacetate, beta-hydroxybutyrate), hypoglycaemia", 2),
         ("b) History and signs; ketone bodies in milk or urine (Rothera's test/ dipsticks), blood BHB > 1.2-1.4 mmol/L (cow-side meter), low blood glucose; rule out other causes (displaced abomasum, metritis)", 2),
         ("c) Treatment: 50% dextrose IV (about 500 mL), oral propylene glycol (300 mL twice daily for 3-5 days), glucocorticoid (dexamethasone) if no contraindication, vitamin B12/ cobalt; prevention: proper body condition at calving (not over-fat), good transition feeding, gradual increase of concentrates, quality forage, propylene glycol/ monensin in at-risk cows, monitor BHB", 2)],
        """a) Ketosis (acetonaemia). In early lactation (2-6 weeks after calving) the energy needed for rising milk production is greater than the energy the cow can eat, so she is in negative energy balance. Blood glucose falls, body fat is mobilised and the liver cannot oxidise all the fatty acids, so ketone bodies (acetone, acetoacetate and beta-hydroxybutyrate) build up; fat cows and cows with poor appetite after calving are most at risk.
b) Confirm with the history and signs (inappetence, especially for concentrates, drop in milk, weight loss, acetone smell, sometimes nervous signs) and tests for ketones: Rothera's test or ketone dipsticks on milk or urine, and blood beta-hydroxybutyrate above about 1.2-1.4 mmol/L with a cow-side meter; blood glucose is low. Rule out primary diseases that cause secondary ketosis, such as displaced abomasum, metritis or traumatic reticulitis.
c) Treatment: 50% dextrose IV (about 500 mL), followed by oral propylene glycol (about 300 mL twice daily for 3-5 days) as a glucose precursor; a glucocorticoid (e.g. dexamethasone) to raise blood glucose where not contraindicated; vitamin B12/ cobalt; treat any primary disease and offer palatable feed. Prevention: avoid over-fat cows at calving (body condition about 3-3.5), feed a good transition ration and raise concentrates gradually after calving, give good-quality forage, give propylene glycol or monensin to high-risk cows, and monitor blood BHB in early lactation.""", marks=6), real=False, new=True),
    dict(saq(6, T, """A broiler farmer reports that his 4-week-old birds are dull, huddled, with ruffled feathers, poor feed intake and bloody droppings, and some have died. The litter is wet.
a) What disease do you suspect, and what is its cause and mode of spread? (2 marks)
b) What lesions would you expect at post-mortem examination, and how would you confirm the diagnosis? (2 marks)
c) Outline the treatment and control. (2 marks)""",
        [("a) Caecal coccidiosis (Eimeria tenella; other Eimeria species in the intestine); spread by ingestion of sporulated oocysts from faeces-contaminated litter, feed and water - wet, warm litter favours sporulation", 2),
         ("b) PM: caeca distended with blood and clotted blood/ cores, thickened haemorrhagic caecal walls (E. tenella); intestinal lesions for other species; confirm by mucosal scrapings/ faecal flotation showing oocysts, schizonts and gametocytes; lesion scoring", 2),
         ("c) Treatment: anticoccidials in drinking water - amprolium, toltrazuril, sulphonamides (sulphaquinoxaline/ sulphadimidine), with vitamins A and K; control: anticoccidial feed additives (ionophores) or vaccination, dry litter (fix drinkers, ventilation), avoid overcrowding, clean and disinfect between batches, all-in all-out", 2)],
        """a) Coccidiosis - bloody droppings point to caecal coccidiosis caused by Eimeria tenella (E. necatrix and other species affect the small intestine). Birds become infected by swallowing sporulated oocysts in litter, feed or water contaminated with droppings; wet, warm litter and overcrowding favour sporulation and heavy infection. It is common at 3-6 weeks of age.
b) Post-mortem: caeca swollen and filled with blood or cheesy, blood-stained cores, with thickened, haemorrhagic walls (E. tenella); ballooning and petechiae of the mid small intestine with E. necatrix. Confirm by examining mucosal scrapings and droppings under the microscope (oocysts, schizonts and gametocytes; faecal flotation for oocyst counts) and by lesion scoring.
c) Treatment: give an anticoccidial in drinking water to the whole flock - amprolium, toltrazuril or a sulphonamide (sulphaquinoxaline, sulphadimidine) - with vitamins A and K to support recovery and clotting. Control: anticoccidial feed additives (ionophores such as monensin or salinomycin, in rotation or shuttle programmes) or live coccidiosis vaccines; keep litter dry (repair leaking drinkers, good ventilation, add fresh litter); avoid overcrowding; all-in all-out with removal of litter, cleaning and disinfection between batches.""", marks=6), real=False, new=True),
]

ND = """In an established commercial poultry farm, about 20% of the layer birds died due to infectious disease outbreak. The outbreak was reported to the veterinary authority and investigation found the involvement of Newcastle disease. Answer the following questions in the investigation process."""
SPAY = """A female dog is brought to you for surgery - ovariohysterectomy. With a team at Veterinary Hospital, you have completed the surgery. Describe the process starting with pre-surgery consultation to post surgery advice."""
C1 = "Question 1: Newcastle disease outbreak (clinical and epidemiological investigation)\n" + ND
C2 = "Question 2: Newcastle disease outbreak (laboratory investigation and control)\n" + ND
C3 = "Question 3: Ovariohysterectomy in a female dog (appointment, preparation and anaesthesia)\n" + SPAY
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("vet2020", 1, T, C1, items=[
    it("1. Describe the details of clinical investigation. The clinical investigation should include description on clinical signs and symptoms of sick birds, post-mortem findings from dead birds and any other clinical information.", 10,
       [("Clinical signs - respiratory: gasping, coughing, sneezing, rales, nasal discharge; oedema of the head, wattles and around the eyes", 2),
        ("Nervous signs: tremors, torticollis (twisted neck), circling, paralysis of legs/ wings; depression, ruffled feathers, off feed, thirst", 2),
        ("Digestive and production: greenish/ white watery diarrhoea; sharp drop in egg production, thin/ soft-shelled, misshapen eggs with watery albumen; sudden high mortality", 2),
        ("Post-mortem: pinpoint haemorrhages at the tips of the proventricular glands; haemorrhagic/ necrotic ulcers in intestine (Peyer's patches, caecal tonsils); tracheal congestion/ haemorrhage; haemorrhagic, ruptured ovarian follicles, egg yolk peritonitis", 3),
        ("Other: number of birds examined, age, course of disease, feed/ water intake, records; differential diagnoses - avian influenza, fowl cholera, IB, ILT", 1)],
       """Clinical examination of sick birds (by pen/ house, with numbers sick and dead each day): respiratory signs - gasping, coughing, sneezing, rales, nasal and ocular discharge, swelling (oedema) of the head, wattles and around the eyes; nervous signs - tremors, torticollis (twisted neck), circling, incoordination and paralysis of legs or wings, often in birds that survive the acute phase; general signs - depression, ruffled feathers, loss of appetite, increased thirst, greenish or whitish watery diarrhoea; production - a sudden sharp drop in egg production, with thin- or soft-shelled, misshapen and discoloured eggs with watery albumen; sudden high mortality (here about 20%).
Post-mortem findings in freshly dead or euthanised birds: pinpoint haemorrhages at the tips of the proventricular glands; haemorrhages and necrotic, button-like ulcers in the intestine over lymphoid tissue (Peyer's patches, caecal tonsils); congestion and haemorrhage of the trachea and lungs; haemorrhagic, flaccid or ruptured ovarian follicles and egg yolk peritonitis; oedema of the neck tissues.
Other clinical information: age and breed of birds, date of onset and course, feed and water consumption, egg production records, treatments already given, and a list of differential diagnoses (highly pathogenic avian influenza, fowl cholera, infectious bronchitis, infectious laryngotracheitis) to be ruled out in the laboratory."""),
    it("2. Describe the details of epidemiological investigation. The epidemiological investigation should include description on: (i) farm location, residential population around the affected farm, records of other farms around the affected farm, number of birds in affected farm, numbers died, numbers at risk and source of stock; (ii) history of similar outbreak in the past, history of vaccination and any other epidemiological information.", 10,
       [("(i) Location (GPS, village/ gewog), human population and other poultry farms/ backyard flocks within the risk zone (e.g. 1 km and 10 km)", 2),
        ("(i) Flock data: total birds, sheds/ ages, number sick and dead per day, numbers at risk; attack rate, mortality and case fatality rates; epidemic curve", 3),
        ("(i) Source of stock: hatchery/ supplier, date of arrival, recent introductions, movements of birds, eggs, feed, vehicles, people", 1.5),
        ("(ii) Past outbreaks on the farm/ area; vaccination history - vaccine, strain, dates, route, cold chain, batch, flock immunity (serology)", 2),
        ("(ii) Other: biosecurity status, wild birds/ backyard poultry contact, markets, traders, disposal of dead birds, weather; likely source and spread; tracing forward and backward", 1.5)],
       """(i) Record the farm's location (GPS coordinates, village, gewog and dzongkhag) and map it; the human population around the farm; other commercial farms and backyard flocks within the surveillance zones (for example 1 km and 10 km), with their bird numbers and contacts. Record the total number of birds in the affected farm by shed, age and production stage, the number sick and dead each day and the numbers still at risk; calculate the attack rate, mortality rate and case fatality rate and draw an epidemic curve. Record the source of the stock: hatchery or supplier, date of arrival and any recent introductions, and all movements onto and off the farm (birds, eggs, trays, feed, manure, vehicles, traders and visitors) in the previous three weeks.
(ii) Record any history of similar outbreaks on the farm or in the area; the vaccination history - vaccines (strain, e.g. LaSota, R2B, inactivated), dates, route, batch numbers, storage and cold chain, who vaccinated, and serological (HI) titres if available. Other information: biosecurity practices (fencing, footbaths, visitors, all-in all-out), contact with wild birds or village poultry, sale of birds and eggs, how dead birds were disposed of, weather and stress. From these data form a hypothesis on the source of infection and the routes of spread, and trace contacts backward and forward."""),
])
Q += case("vet2020", 2, T, C2, items=[
    it("1. Describe the details of laboratory investigation. The laboratory investigation should include descriptions on: (i) sample collection - various samples; (ii) sample packing; (iii) sample transport; (iv) sample testing at laboratory - various tests; (v) test diagnosis and interpretation.", 10,
       [("(i) Samples: tracheal/ oropharyngeal and cloacal swabs from live sick birds (in virus transport medium); fresh carcasses or organs - brain, trachea, lungs, spleen, proventriculus, intestine, caecal tonsils; serum (paired) from birds; aseptic, PPE", 2),
        ("(ii) Packing: leak-proof primary tube/ bag, absorbent, sealed secondary container, rigid outer box (triple packaging), labelled; submission form with history", 2),
        ("(iii) Transport: chilled at 4 °C with ice packs (frozen -70 °C if delayed), reach the laboratory (e.g. NCAH) within 24-48 h, biosafety and courier rules", 2),
        ("(iv) Tests: rRT-PCR (M gene, then F gene for virulence); virus isolation in 9-11 day embryonated SPF eggs with HA and HI identification; pathotyping (ICPI, F-protein cleavage site sequencing); serology HI/ ELISA", 2),
        ("(v) Interpretation: virus/ RNA detected + virulent cleavage site or ICPI ≥ 0.7 confirms ND; HI titres in unvaccinated or rising titres in paired sera; rule out AI etc.; report results", 2)],
       """(i) Sample collection (with PPE and aseptic technique): oropharyngeal/ tracheal and cloacal swabs from several live sick birds, placed in virus transport medium with antibiotics; fresh carcasses or organs from freshly dead birds - brain, trachea, lungs, spleen, proventriculus, intestine and caecal tonsils (pooled by bird, kept separate by organ type); blood for serum from sick and in-contact birds (paired samples 2-3 weeks apart); formalin-fixed tissues for histopathology.
(ii) Packing: triple packaging - leak-proof, labelled primary tubes or bags; absorbent material and a sealed, leak-proof secondary container; a rigid outer box with cold packs, biohazard label and the address; the submission form with history, clinical and post-mortem findings in a separate plastic sleeve.
(iii) Transport: keep samples chilled at about 4 °C with ice packs and deliver them to the laboratory (the national reference laboratory, NCAH) as fast as possible, within 24-48 hours; freeze at -70 °C if longer delay is unavoidable; follow biosafety and courier regulations and inform the laboratory in advance.
(iv) Laboratory tests: real-time RT-PCR for the matrix (M) gene to detect avian paramyxovirus-1, then fusion (F) gene RT-PCR/ sequencing of the cleavage site to tell virulent from lentogenic (vaccine) strains; virus isolation in 9-11-day-old embryonated SPF eggs, with haemagglutination (HA) of the allantoic fluid and haemagglutination inhibition (HI) with specific antiserum to identify the virus; pathotyping (intracerebral pathogenicity index); serology by HI or ELISA; tests to rule out avian influenza.
(v) Interpretation: detection of APMV-1 with a virulent F-protein cleavage site (multiple basic amino acids) or ICPI of 0.7 or more confirms Newcastle disease (notifiable to WOAH); high HI titres in unvaccinated birds or a rising titre in paired sera support recent infection, but titres in vaccinated flocks must be read against the vaccination history; negative AI results exclude the main differential. Results are reported to the authorities and the farmer."""),
    it("2. Describe in detail the different control measures to control such an outbreak, including vaccination and farm biosecurity.", 10,
       [("Immediate: report (notifiable), quarantine farm, movement ban on birds, eggs, manure, equipment; infected and surveillance zones", 2),
        ("Stamping out/ culling of affected flock (with compensation where policy), safe disposal (deep burial/ burning), cleaning and disinfection, rest before restocking (sentinel birds)", 2),
        ("Vaccination: ring/ emergency vaccination of surrounding flocks; routine schedule - live lentogenic (B1/ LaSota) by eye drop/ water in chicks, boosters, inactivated oil vaccine or mesogenic (R2B) before lay; cold chain", 3),
        ("Biosecurity: fence and gate, footbaths, dedicated clothing, restricted visitors and vehicles, all-in all-out, bird-proofing against wild birds, clean water/ feed, rodent control, proper disposal of dead birds and manure, records", 3)],
       """Immediate measures: report the outbreak (Newcastle disease is notifiable); quarantine the farm and impose a movement ban on birds, eggs, trays, manure, feed and equipment; set up an infected zone and a surveillance zone around the farm, with active surveillance of commercial and backyard flocks.
Elimination: depopulate the infected flock humanely (stamping out, with compensation according to government policy); dispose of carcasses, eggs, litter and feed by deep burial with lime or burning on site; clean and disinfect sheds, equipment and vehicles (remove organic matter, then disinfectants such as phenolics, iodophors, sodium hypochlorite or formalin fumigation); keep the farm empty for at least 21 days and use sentinel birds before restocking.
Vaccination: emergency ring vaccination of flocks in the surrounding area, and a routine programme for all flocks - for example live lentogenic vaccine (F, B1 or LaSota) by eye/ nasal drop at 5-7 days, LaSota booster in drinking water at about 3-4 weeks, then a mesogenic (R2B) or inactivated oil-emulsion vaccine at about 8-10 weeks and before the start of lay, with periodic boosters (and HI monitoring of flock titres) during lay. Keep the cold chain, use chlorine-free water and vaccinate all birds in a shed at the same time.
Farm biosecurity: perimeter fence and a single controlled gate; footbaths and vehicle dips; dedicated boots and clothing; restricted, recorded visitors; all-in all-out by shed; bird-proof netting to keep out wild birds; no contact with backyard poultry or live bird markets; clean feed and water; rodent control; daily removal and safe disposal of dead birds; manure management; buying chicks only from approved hatcheries; and good records."""),
])
Q += case("vet2020", 3, T, C3, items=[
    it("1. Describe the process of taking appointment and the advice you provide to the owner to prepare the dog for surgery.", 5,
       [("Appointment: book date/ time, history, examination (healthy, vaccinated, age, weight, not in heat/ pregnant or lactating ideally), pre-operative blood tests if needed, explain procedure, risks and costs, informed written consent", 2.5),
        ("Advice: no food for 8-12 h before surgery, water until about 2 h before; deworm and treat ticks/ fleas beforehand; bathe a day before; exercise/ toilet before coming; bring on a lead; arrange to collect the dog and a quiet recovery space at home (cone/ e-collar)", 2.5)],
       """Appointment: at the first consultation take the history (age, vaccination and deworming status, previous illness, oestrous cycle, pregnancy or recent whelping, medications) and examine the dog (weight, temperature, heart, lungs, mucous membranes) to confirm she is fit for anaesthesia; blood tests (haematology, biochemistry) for older or unwell dogs. Explain the operation, its benefits, risks and cost, fix a date (ideally not during heat, pregnancy or lactation) and obtain the owner's written informed consent.
Advice to the owner: withhold food for about 8-12 hours before surgery but give water until about 2 hours before; make sure vaccinations are up to date and deworm/ treat ticks and fleas beforehand; bathe the dog a day before because she cannot be bathed for about 10-14 days afterwards; let her empty her bladder and bowels before coming; bring her on a lead at the set time; tell the clinic about any illness or medicines; and prepare to collect her and to provide a clean, warm, quiet place at home, with an Elizabethan collar to prevent licking."""),
    it("2. Describe the process of pre-anaesthesia and anaesthesia, including anaesthetic drug and dose.", 15,
       [("Pre-anaesthetic assessment: confirm fasting, weigh, clinical exam, ASA status, IV catheter, fluids (about 5-10 mL/kg/h)", 3),
        ("Premedication: atropine 0.02-0.04 mg/kg SC/IM (or glycopyrrolate); sedative xylazine 0.5-1 mg/kg IM or acepromazine 0.02-0.05 mg/kg; opioid analgesia (butorphanol 0.2-0.4 mg/kg, buprenorphine 0.01-0.02 mg/kg); NSAID meloxicam 0.2 mg/kg", 4),
        ("Induction: ketamine 5-10 mg/kg IV/IM with diazepam 0.25-0.5 mg/kg IV (or with xylazine), or propofol 4-6 mg/kg IV to effect, or thiopentone 10-15 mg/kg IV (2.5%)", 3),
        ("Maintenance: endotracheal intubation and isoflurane 1.5-2.5% in oxygen, or ketamine top-ups/ propofol infusion; eye lubricant, warming", 2.5),
        ("Monitoring: depth (reflexes, eye position, jaw tone), heart and respiratory rate, mucous membranes/ CRT, SpO₂, temperature; recovery, extubation and reversal (atipamezole/ yohimbine)", 2.5)],
       """Pre-anaesthesia: confirm that the dog has been fasted, weigh her accurately, examine her again and grade her anaesthetic risk (ASA status); place an IV catheter (cephalic vein) and start IV fluids (Ringer's lactate about 5-10 mL/kg/h). Premedication (about 15-20 minutes before induction): an anticholinergic, atropine 0.02-0.04 mg/kg SC or IM (or glycopyrrolate 0.01 mg/kg), to reduce salivation and bradycardia; a sedative, xylazine 0.5-1 mg/kg IM or acepromazine 0.02-0.05 mg/kg IM; an opioid for analgesia, e.g. butorphanol 0.2-0.4 mg/kg or buprenorphine 0.01-0.02 mg/kg IM; and an NSAID such as meloxicam 0.2 mg/kg SC (if the dog is well hydrated).
Induction: ketamine 5-10 mg/kg (IV slowly, or IM) combined with diazepam 0.25-0.5 mg/kg IV (or after xylazine premedication); or propofol 4-6 mg/kg IV given slowly to effect; or thiopentone sodium 2.5% at about 10-15 mg/kg IV to effect where available. Intubate with a cuffed endotracheal tube.
Maintenance: isoflurane 1.5-2.5% in oxygen through an anaesthetic machine (or halothane where used), or in the field top-up doses of ketamine (about half the induction dose) or propofol to effect. Apply eye lubricant, keep the dog warm, position her in dorsal recumbency and prepare the surgical site.
Monitoring: depth of anaesthesia (pedal and palpebral reflexes, eye position, jaw tone), heart rate and rhythm, respiratory rate and depth, mucous membrane colour and capillary refill time, pulse oximetry, temperature, with records every 5 minutes. At the end, stop the anaesthetic, give oxygen, extubate when the swallowing reflex returns, reverse xylazine with yohimbine or atipamezole if used, and monitor recovery in a warm, quiet cage."""),
])
for q in Q:
    if q["key"] == "C2Q2": q["issues"] = ["The Newcastle disease vaccination schedule given is a common one: an expert should check the schedule and vaccines used in Bhutan."]
    if q["key"] == "C3Q2": q["issues"] = ["Drug doses are standard textbook doses: an expert should check them against Bhutan's formulary."]
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (answer any five)", "type": "short_answer", "count": 6, "marks_each": 6, "answer_any": 5},
    {"title": "Section B: Long answer questions (answer any TWO)", "type": "passage", "count": 4, "marks_each": 20, "answer_any": 2},
]
