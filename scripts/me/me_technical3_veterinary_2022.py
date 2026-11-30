"""ME Technical Paper III (Subject Specialisation Paper), Veterinary Science, BCSE 2022 - real paper (PDF sent by the founder).
Re-laid to the 2025 layout (the latest): 30 MCQs; Part II any 5 of 6 short answers x 6; Section B any 2 of 4 questions x 20.
The 2022 paper had four short answers x 5 and two 50-mark cases.
MCQs: repeats of questions already live for Veterinary Science (recorded as appearances, NOT loaded and NOT padded): MCQ 5
(blood collection site in chicken = 2023 MCQ 23, same stem), MCQ 6 (anthelmintic for fascioliasis = 2023 MCQ 24, same
stem), MCQ 18 (nucleated RBCs = 2025 MCQ 17), MCQ 20 (not an FMD serotype = 2023 MCQ 25), MCQ 28 (Alexander Fleming /
penicillin = 2025 MCQ 11, asked the other way round). Replaced (marked new): MCQ 11 (drug of choice for haemorrhagic
septicaemia - streptopenicillin and sulphadimidine are both accepted treatments) -> N1; MCQ 27 ("common viral disease of
goats in Bhutan" - depends on Bhutan surveillance data that could not be confirmed) -> N2. So 25 MCQs load (23 real + 2 new).
Short answers: re-marked 5 -> 6. SAQ 1 (diseases "recently included" in Bhutan's notifiable list) depends on an
unconfirmable list update -> replaced by a new notifiable-disease SAQ (S1, marked new). SAQ 3 is left out: part a (causes
of AMR) repeats 2025 SAQ 2 (AMR drivers) and part b (name of a Bhutan AMR project and its funder) cannot be confirmed.
Real SAQ 2 (gid, five parts 1 -> 1.2) and SAQ 4 (strangles, 2 + 3 -> 2 + 4) kept; two new SAQs (haemorrhagic septicaemia,
brucellosis; marked new) added for the six-question layout; the AMR repeat is not padded, so 5 short answers load.
Section B: Case I (caesarean section, 5 + 5 + 10 + 20 + 10): Q3 b (surgery, 20) repeats 2023 Question 3 (C-section
procedure) and Q3 c (post-surgery care, 10) repeats 2023 Question 4 (post-operative care) - recorded, not loaded; Q1
(history 5), Q2 (inspection 5) and Q3 a (preparation 10) load as one 20-mark question (Question 1). Case II (FMD,
10 + 15 + 5 x 5 = 50) split into two 20-mark questions: Question 2 clinical signs + laboratory diagnosis (10 + 15 ->
8 + 12) and Question 3 serotypes, species, vaccination, control and challenges (5 x 5 -> 5 x 4). Q5 (FMD vaccination
schedule in endemic and non-endemic areas of Bhutan - National FMD control plan schedule not confirmable) is replaced by a
new part on the principles of an FMD vaccination programme (marked new). No figures in this paper.
To check by an expert: SAQ 2 e (susceptible age of yaks for gid), Question 2 Q2 (which FMD tests NCAH Serbithang runs),
Question 3 Q4 (species most important in FMD transmission in Bhutan).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Veterinary Science): BCSE 2022, batch 1"
GROUP_TAG = "vet2022"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "veterinary-science"
ADDS_TO_PAPER = True  # 2025 is the latest Veterinary Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2022 Main Examination, Technical Paper III, Veterinary Science", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Veterinary Science"

MCQ = r"""[
{
"n": 1,
"stem": "Lodgement site of renal calculi:",
"opts": [
"Gall bladder",
"Urinary tract",
"Gastrointestinal tract",
"Vertebral column"
]
},
{
"n": 2,
"stem": "In veterinary medicine, what does the term \"pathognomonic\" mean?",
"opts": [
"Pathology of lung",
"Classification of pathology",
"Signs and lesions specifically indicating to a particular disease",
"Pathology of gonads"
]
},
{
"n": 3,
"stem": "Giardiasis is the parasite of",
"opts": [
"integumentary system.",
"gastrointestinal system.",
"circulatory system.",
"respiratory system."
]
},
{
"n": 4,
"stem": "Which is the gold standard test for laboratory diagnosis of rabies?",
"opts": [
"Rapid antigen test",
"Fluorescent antibody test",
"Antibody ELISA",
"Mice inoculation"
]
},
{
"n": 5,
"stem": "Which is the appropriate site for blood collection in chicken?",
"opts": [
"Wing vein",
"Jugular vein",
"Femoral vein",
"Caudal vein"
]
},
{
"n": 6,
"stem": "Which one of the following is the most effective anthelmintic for treatment of Fascioliasis in cow?",
"opts": [
"Fenbendazole",
"Albendazole",
"Praziquantel",
"Triclabendazole"
]
},
{
"n": 7,
"stem": "Plant that causes photosensitization in cattle when ingested________________.",
"opts": [
"Tall fescue",
"Ficus",
"Lantana camara",
"Lucerne"
]
},
{
"n": 8,
"stem": "Which is the antineoplastic drug of choice in treating early stage of canine transmissible venereal tumour?",
"opts": [
"Lomustine",
"Vincristine",
"Bendamustine",
"Carmustine"
]
},
{
"n": 9,
"stem": "Which is the causative agent for Glanders in horse?",
"opts": [
"Streptococcus equi",
"Burkholderia mallei",
"Staphylococcus aureus",
"Staphylococcus epidermis"
]
},
{
"n": 10,
"stem": "Flunixin meglumine is a:",
"opts": [
"Neurolept analgesic",
"Narcotic analgesic",
"Non-steroidal anti-inflammatory drug",
"Cardiovascular stimulant drug"
]
},
{
"n": 11,
"stem": "What is the drug of choice for treatment of Haemorrhagic Septicaemia in cattle?",
"opts": [
"Streptopenicillin",
"Gentamycin",
"33.3% Sulphadimidine inj.",
"Erythromycin"
]
},
{
"n": 12,
"stem": "According to Livestock Rules and Regulations 2017, animal diseases required to be reported to animal health authority are called:",
"opts": [
"Infectious disease",
"Transmissible disease",
"Notifiable diseases",
"Contagious disease"
]
},
{
"n": 13,
"stem": "When was avian influenza - H5N1 first reported in Bhutan?",
"opts": [
"2005",
"2010",
"2015",
"2020"
]
},
{
"n": 14,
"stem": "World rabies day is observed on___________________.",
"opts": [
"28 August",
"28 September",
"28 October",
"28 November"
]
},
{
"n": 15,
"stem": "It is important to pasteurize milk because it may carry which of the following zoonotic agent?",
"opts": [
"Clostridium organism",
"Escherichia organism",
"Brucella organism",
"Pseudomonas organism"
]
},
{
"n": 16,
"stem": "Drug of choice in the treatment of mange in dog is:",
"opts": [
"Iodine solution",
"Ivermectin",
"Calamine lotion",
"Rectified spirit"
]
},
{
"n": 17,
"stem": "Appropriate sample for diagnosis of rabies in dog is:",
"opts": [
"Saliva",
"Brain",
"Blood",
"Urine"
]
},
{
"n": 18,
"stem": "Nucleated RBCs are seen in the blood of which species?",
"opts": [
"Cattle",
"Horse",
"Dog",
"Chicken"
]
},
{
"n": 19,
"stem": "Acid indigestion in cattle is effectively treated with _________________.",
"opts": [
"sodium chloride",
"sodium bicarbonate",
"sodium carbonate",
"sodium citrate"
]
},
{
"n": 20,
"stem": "Which of the following is not the serotype of FMD virus?",
"opts": [
"Serotype A",
"Serotype B",
"Serotype C",
"Serotype O"
]
},
{
"n": 21,
"stem": "Which of the following animals serve as a source of Trichinella spp. infection?",
"opts": [
"Cattle",
"Dogs",
"Wild pigs",
"Poultry"
]
},
{
"n": 22,
"stem": "Diminazene aceturate is an:",
"opts": [
"Analgesic",
"Antipyretic",
"Antiprotozoal",
"Antibiotic"
]
},
{
"n": 23,
"stem": "Oedematous bursa of Fabricius in chicken is the typical post-mortem lesion seen in:",
"opts": [
"Newcastle disease",
"Marek’s disease",
"Avian leukosis",
"Infectious bursal disease"
]
},
{
"n": 24,
"stem": "Paracetamol toxicity is common in which one of the following animal species?",
"opts": [
"Bovine",
"Equine",
"Feline",
"Canine"
]
},
{
"n": 25,
"stem": "Which one of following was withdrawn from veterinary practice due to adverse health impact on wildlife species, particularly in vultures?",
"opts": [
"Meloxicam",
"Diclofenac sodium",
"Naproxen sodium",
"Ibuprofen"
]
},
{
"n": 26,
"stem": "Accumulation of fluid in scrotum is:",
"opts": [
"Ascites",
"Hydrocele",
"Oedema",
"Dropsy"
]
},
{
"n": 27,
"stem": "Common viral disease reported in goats in Bhutan_________________.",
"opts": [
"CCHF",
"PPR",
"Blue tongue",
"Akabane"
]
},
{
"n": 28,
"stem": "Alexander Fleming discovered which one of the following?",
"opts": [
"Tetracycline",
"Gentamicin",
"Penicillin",
"Erythromycin"
]
},
{
"n": 29,
"stem": "Which is the choice of drug for the treatment of tapeworm?",
"opts": [
"Triclabendazole",
"Piperazine",
"Praziquantel",
"Oxyclozanide"
]
},
{
"n": 30,
"stem": "Coxiella burnetii is the causative agent of:",
"opts": [
"Ephemeral fever",
"Q fever",
"Heartwater",
"Shipping fever"
]
}
]"""

KEY = {
    1: ("b", "Renal calculi lodge in the urinary tract (renal pelvis, ureter, bladder, urethra)."), 2: ("c", "Pathognomonic signs or lesions are specific to one disease."),
    3: ("b", "Giardia is an intestinal (gastrointestinal) protozoan."), 4: ("b", "The direct fluorescent antibody test on brain tissue is the WOAH gold standard."),
    7: ("c", "Lantana camara causes hepatogenous photosensitisation in cattle."), 8: ("b", "Vincristine (weekly IV) is the drug of choice for canine TVT."),
    9: ("b", "Glanders is caused by Burkholderia mallei."), 10: ("c", "Flunixin meglumine is an NSAID."),
    12: ("c", "Diseases that must be reported to the animal health authority are notifiable diseases."), 13: ("b", "Bhutan's first H5N1 outbreak was reported in February 2010 (Chhukha)."),
    14: ("b", "World Rabies Day is 28 September (Louis Pasteur's death anniversary)."), 15: ("c", "Raw milk can carry Brucella; pasteurisation destroys it."),
    16: ("b", "Ivermectin (macrocyclic lactone) is used for mange (except in sensitive breeds such as collies)."), 17: ("b", "Brain tissue is the sample for rabies diagnosis."),
    19: ("b", "Sodium bicarbonate (antacid) corrects ruminal and systemic acidosis."), 21: ("c", "Wild pigs (and pigs) carry Trichinella larvae in muscle."),
    22: ("c", "Diminazene aceturate is an antiprotozoal (babesiosis, trypanosomosis)."), 23: ("d", "An enlarged, oedematous bursa is typical of infectious bursal disease."),
    24: ("c", "Cats lack glucuronidation capacity, so paracetamol is highly toxic to them."), 25: ("b", "Diclofenac residues in carcasses killed vultures in South Asia; it was banned for veterinary use."),
    26: ("b", "Hydrocele is fluid in the scrotum (tunica vaginalis)."), 29: ("c", "Praziquantel is the drug of choice for tapeworms."),
    30: ("b", "Coxiella burnetii causes Q fever."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "Haemorrhagic septicaemia in cattle and buffaloes is caused by", ["Pasteurella multocida (serotypes B:2 and E:2)", "Mannheimia haemolytica", "Clostridium chauvoei", "Bacillus anthracis"], "a",
            "HS is an acute pasteurellosis caused by Pasteurella multocida B:2 (Asia) and E:2 (Africa)."),
    new_mcq(2, T, "Contagious ecthyma (orf) of goats and sheep is caused by a", ["Parapoxvirus", "Morbillivirus", "Capripoxvirus", "Orbivirus"], "a",
            "Orf is a zoonotic parapoxvirus infection with scabby lesions on the lips and muzzle; PPR is a morbillivirus, goat pox a capripoxvirus, bluetongue an orbivirus."),
]
Q += [
    dict(saq(1, T, """Bhutan maintains a list of notifiable animal diseases.
a) What is a notifiable animal disease, and why must it be reported promptly? (3 marks)
b) Name three transboundary animal diseases that are notifiable to the World Organisation for Animal Health (WOAH). (3 marks)""",
        [("a) A disease that by law must be reported to the animal health authority (Livestock Rules and Regulations) when suspected or confirmed; prompt reporting allows early investigation, confirmation, control measures (quarantine, movement control, vaccination), protection of public health (zoonoses) and trade, and international reporting to WOAH", 3),
         ("b) Any three (1 each): foot and mouth disease, African swine fever, highly pathogenic avian influenza, classical swine fever, peste des petits ruminants, lumpy skin disease, rabies, anthrax, contagious bovine pleuropneumonia, haemorrhagic septicaemia", 3)],
        """a) A notifiable disease is one that, by law (in Bhutan, the Livestock Act and the Livestock Rules and Regulations), must be reported to the animal health authority as soon as it is suspected or confirmed - by the farmer, veterinarian or laboratory. Prompt reporting allows the authority to investigate and confirm the disease quickly, to start control measures (quarantine, movement restrictions, vaccination, culling and disinfection) before it spreads, to protect people from zoonoses, to protect livestock trade, and to meet the country's obligation to report to WOAH.
b) Any three of: foot and mouth disease, African swine fever, highly pathogenic avian influenza, classical swine fever, peste des petits ruminants, lumpy skin disease, rabies, anthrax.""", marks=6), real=False, new=True),
    saq(2, T, """Gid is a parasitic infection in yak.
a) Name the parasite. (1.2 marks)
b) Name the intermediate stage of this parasite. (1.2 marks)
c) Name the final host of this parasite. (1.2 marks)
d) Name one drug for its treatment. (1.2 marks)
e) What is the susceptible age of yak? (1.2 marks)""",
        [("a) Taenia multiceps (Multiceps multiceps); the disease is coenurosis", 1.2), ("b) Coenurus cerebralis - the fluid-filled larval cyst in the brain/ spinal cord", 1.2),
         ("c) Dog (also wild canids such as foxes and wolves)", 1.2), ("d) Praziquantel (or albendazole at high dose) in early cases; surgical removal of the cyst is the definitive treatment", 1.2),
         ("e) Young yaks - mainly calves and yearlings, about 6 months to 2 years old", 1.2)],
        """a) Taenia multiceps (Multiceps multiceps), a tapeworm of dogs; gid is coenurosis caused by its larval stage.
b) Coenurus cerebralis - a fluid-filled cyst containing many scolices, which develops in the brain (sometimes the spinal cord) and causes circling, head pressing, blindness and incoordination.
c) The dog (and wild canids such as foxes and wolves), which is infected by eating yak or sheep brains containing cysts.
d) Praziquantel (albendazole at high dose has also been used) in early cases; once the cyst is large, surgical removal (trephining the skull over the cyst) is the definitive treatment. Control depends on deworming herding dogs with praziquantel and not feeding them raw heads and brains.
e) Young yaks are most susceptible - mainly calves and yearlings of about 6 months to 2 years; older animals are less often affected.""",
        issues=["e) The expected susceptible age range for gid in yak should be checked by a veterinary expert."], marks=6),
    saq(4, T, """A horse is presented to you with mucopurulent discharge from the nose along with finely chewed grass, a swollen submandibular lymph node that is painful on touch, and fever.
a) What is your diagnosis and causative agent? (2 marks)
b) What is your line of treatment? (4 marks)""",
        [("a) Strangles; Streptococcus equi subsp. equi (grass in the discharge from painful swallowing - pharyngitis)", 2),
         ("b) Isolation and hygiene; rest, soft moist palatable feed and water; hot compresses to ripen abscesses, then lance, drain and flush (dilute povidone-iodine); penicillin (procaine penicillin G) early in the disease or in complicated cases - avoid once abscesses are forming; NSAIDs (flunixin/ phenylbutazone); tracheotomy if airway obstruction; disinfection, screening for carriers (guttural pouch), vaccination of in-contacts", 4)],
        """a) Strangles, caused by Streptococcus equi subspecies equi. The fever, painful swollen submandibular lymph nodes and mucopurulent nasal discharge are typical; chewed grass in the discharge shows painful swallowing (dysphagia) from pharyngitis and pressure of the enlarged retropharyngeal nodes.
b) Isolate the horse (and in-contacts) with strict hygiene - separate equipment, water buckets and handlers, and disinfect stables. Give rest and soft, moist, palatable feed and fresh water at a comfortable height. Apply hot compresses or poultices to bring the abscesses to a head, then lance, drain and flush them with dilute povidone-iodine. Antibiotics: procaine penicillin G (about 22 000 IU/kg IM twice daily) is the drug of choice in the very early febrile stage, for complicated cases ('bastard strangles', dyspnoea) and for exposed horses; once abscesses are forming, antibiotics may delay their maturation and are usually withheld. Give NSAIDs (flunixin meglumine or phenylbutazone) for fever and pain. Perform a tracheotomy if the swollen nodes obstruct the airway. After recovery, check for carriers (guttural pouch endoscopy, PCR) before mixing with other horses, and vaccinate where a vaccine is available.""", marks=6),
    dict(saq(5, T, """Haemorrhagic septicaemia (HS) is an acute disease of cattle and buffaloes.
a) Name the causative agent and two predisposing factors. (2 marks)
b) Describe its main clinical signs. (2 marks)
c) Outline its treatment and prevention. (2 marks)""",
        [("a) Pasteurella multocida (B:2 in Asia, E:2 in Africa); predisposing: stress - monsoon/ wet humid weather, overwork, poor nutrition, transport, crowding; carrier animals", 2),
         ("b) Sudden high fever, dullness, profuse salivation and nasal discharge, hot painful oedema of the throat, brisket and dewlap, respiratory distress (grunting), recumbency and death within 1-2 days; high case fatality", 2),
         ("c) Treatment early: sulphadimidine, oxytetracycline or penicillin-streptomycin with NSAIDs and supportive care; prevention: vaccination before monsoon (alum-precipitated/ oil-adjuvant vaccine), isolate sick animals, avoid stress, safe carcass disposal", 2)],
        """a) Pasteurella multocida, serotype B:2 in Asia (E:2 in Africa). Predisposing factors: stress from hot, humid and wet (monsoon) weather, overwork, poor nutrition, transport and crowding; healthy carrier animals in the herd shed the organism.
b) Very sudden onset of high fever (41-42 °C), dullness, profuse salivation and nasal discharge, congested mucous membranes, hot and painful oedematous swelling of the throat, brisket and dewlap, difficult noisy breathing (grunting), recumbency and death within 6-48 hours; case fatality is very high once signs appear.
c) Treatment works only in the very early stage: parenteral sulphadimidine, oxytetracycline or penicillin-streptomycin, with NSAIDs and supportive care. Prevention: vaccinate cattle and buffaloes before the monsoon every year (alum-precipitated vaccine every 6 months, or oil-adjuvant vaccine yearly); isolate sick animals and treat in-contacts; reduce stress; dispose of carcasses safely and disinfect.""", marks=6), real=False, new=True),
    dict(saq(6, T, """Brucellosis is an important zoonotic disease of cattle.
a) Name the causative agent and how humans become infected. (2 marks)
b) Describe its main clinical signs in cattle. (2 marks)
c) Outline how it is diagnosed and controlled. (2 marks)""",
        [("a) Brucella abortus; humans infected by raw milk/ dairy products, contact with aborted fetuses, placenta and uterine discharges (farmers, veterinarians, butchers), lab exposure", 2),
         ("b) Abortion in the last trimester (abortion storms in naive herds), retained placenta, metritis, infertility, weak calves, orchitis/ epididymitis in bulls, hygromas", 2),
         ("c) Diagnosis: Rose Bengal plate test (screening), ELISA/ CFT confirmation, milk ring test, culture/ PCR of aborted material; control: test and segregate/ cull, vaccination of heifer calves (S19, RB51), hygiene and safe disposal of aborted material, pasteurise milk, PPE, movement control", 2)],
        """a) Brucella abortus (in cattle). People are infected by drinking raw milk or eating unpasteurised dairy products, and by contact with aborted fetuses, placentas and uterine discharges while assisting calvings (farmers, veterinarians, butchers), or in the laboratory.
b) Abortion in the last third of pregnancy (abortion storms in a herd without immunity), retained placenta and metritis, infertility and repeat breeding, birth of weak calves, reduced milk yield; orchitis and epididymitis in bulls; hygromas (swollen knees) in chronic cases.
c) Diagnosis: Rose Bengal plate test for screening, confirmed by ELISA or complement fixation test; milk ring test for herd milk; culture or PCR of aborted fetus, placenta and discharges. Control: test and segregate or cull positive animals; vaccinate heifer calves (Strain 19 or RB51); isolate cows at calving and dispose of aborted material safely, then disinfect; control animal movement and buy from tested herds; pasteurise milk; use gloves and protective clothing at calving.""", marks=6), real=False, new=True),
]

C1 = """Question 1: Caesarean section in a cow (history, inspection and preparation)
A farmer reports to you about a cow with dystocia and seeks your help. You have visited the farmer and inspected the cow. After inspection you decided to perform caesarean section on the cow. Answer the following questions related to inspection, surgery and other care."""
FMD = """Foot and Mouth Disease (FMD) is one of the most economically important diseases in Bhutan that affects the cloven-footed animals and has serious socio-economic implications, as about 90% of the Bhutanese livestock farmers rear cattle for their sustenance and income. The government accords high importance to its prevention and control. Therefore, as a government veterinarian you are required to spearhead the FMD prevention and control programme in accordance with the National FMD control plan. In this context answer the following questions."""
C2 = "Question 2: Foot and mouth disease (clinical signs and laboratory diagnosis)\n" + FMD
C3 = "Question 3: Foot and mouth disease (serotypes, transmission, vaccination and control)\n" + FMD
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("vet2022", 1, T, C1, items=[
    it("1. What are the important details you would collect from the farmer about the cow with dystocia?", 5,
       [("Animal: age, breed, parity, previous calvings/ dystocia/ caesarean, due date and gestation length, sire (breed/ size, AI bull)", 2), ("This calving: when straining began and how long, water bag ruptured/ fetal parts seen, whether the calf moved, previous attempts at delivery (by whom, how), drugs given, appetite, other illness, vaccination and feeding", 3)],
       "About the cow: age, breed, number of previous calvings and any history of dystocia or caesarean section; service or AI date, expected calving date and gestation length; breed and size of the sire (a large exotic bull on a small cow suggests an oversized calf). About this calving: when labour began, how long she has been straining and how strongly; whether the water bag has ruptured and when, and whether feet, head or tail have been seen; whether the calf has moved; any attempts at delivery by the farmer or others, what was done and for how long (trauma, contamination); drugs or treatments given; whether she is eating, ruminating and standing; any other illness, vaccination and feeding history (e.g. milk fever risk)."),
    it("2. What are the important details you would record from the inspection of the cow?", 5,
       [("General: standing/ recumbent, alertness, body condition; vital signs - temperature, pulse, respiration, mucous membranes, dehydration, signs of shock, toxaemia or hypocalcaemia", 2), ("Obstetric (vaginal/ rectal) examination: discharge, fetal membranes, cervical dilation, birth canal size and injuries, uterine torsion, presentation/ position/ posture, fetal size vs pelvis, fetal viability (reflexes, heartbeat) or emphysema, uterine tone or tears; decision and reasons recorded", 3)],
       "General examination: whether she is standing or recumbent, alertness, body condition; temperature, pulse and respiratory rate, colour of mucous membranes and capillary refill, degree of dehydration, signs of shock, toxaemia or hypocalcaemia (milk fever). External: vulva and perineum (swelling, injuries), colour and smell of any discharge, protruding fetal membranes or parts. Obstetric (vaginal, and rectal if needed) examination after cleaning: degree of cervical dilation, size of the birth canal and any lacerations, uterine torsion (direction, degree), presentation, position and posture of the calf, size of the calf relative to the pelvis, whether the calf is alive (pedal, suck and anal reflexes, heartbeat, movement) or dead and emphysematous, uterine tone and any tear. Record findings, the reason caesarean section was chosen, and the owner's consent."),
    it("3. Describe the preparation for surgery in a sequential manner.", 10,
       [("Owner consent, prognosis and cost explained; choose a clean, well-lit, sheltered site; assistants; sterile caesarean kit, suture materials (absorbable for uterus, non-absorbable for skin), drapes, drugs, calf resuscitation materials, warm water", 2.5), ("Stabilise the cow: IV fluids, calcium if needed; low caudal epidural (lignocaine) to stop straining; tocolytic (clenbuterol) to relax the uterus where available; pre-operative antibiotics, NSAID, tetanus prophylaxis", 2.5), ("Restraint and site: standing in a crush for left flank (or right lateral recumbency for ventral approach); clip widely, scrub and aseptic skin preparation (povidone-iodine/ chlorhexidine, alcohol)", 2.5), ("Local anaesthesia: inverted L or paravertebral block; surgeon scrub, gown and gloves; drape the site", 2.5)],
       """1. Explain the situation, prognosis and cost to the owner and obtain consent.
2. Choose a clean, well-lit, sheltered place with a firm footing, and arrange two or three assistants and plenty of clean warm water.
3. Prepare equipment: a sterilised caesarean instrument kit, scalpel blades, absorbable sutures for the uterus and muscle (e.g. chromic catgut or polyglactin), non-absorbable suture for skin, sterile drapes, gloves and gowns, obstetric chains, and materials to resuscitate and care for the calf.
4. Stabilise the cow: correct dehydration or shock with IV fluids and give calcium if she is hypocalcaemic; give a low caudal epidural (lignocaine) to stop straining; give a tocolytic (e.g. clenbuterol) to relax the uterus where available; give pre-operative broad-spectrum antibiotics, an NSAID and tetanus prophylaxis.
5. Restrain the cow standing in a crush for the left flank approach (or cast her in right lateral recumbency for a ventral or left oblique approach); push the calf back into the uterus if needed.
6. Clip a wide area of the left flank from the last rib to the tuber coxae and from the transverse processes to the fold of the flank; scrub with soap and water, then apply an antiseptic (povidone-iodine or chlorhexidine) in a centre-outward pattern, followed by alcohol.
7. Give local anaesthesia - inverted L block or proximal/distal paravertebral block (T13, L1, L2) with lignocaine - and test it.
8. The surgeon scrubs, puts on a sterile gown and gloves and drapes the site, keeping instruments on a sterile tray."""),
])
Q += case("vet2022", 2, T, C2, items=[
    it("1. Describe in detail the clinical signs and morbidity patterns observed in a population of cattle affected with FMD.", 8,
       [("Signs: high fever, dullness, anorexia, sharp drop in milk yield; profuse ropy salivation, lip smacking; vesicles on tongue, dental pad, gums, muzzle, interdigital cleft, coronary band and teats, rupturing to painful erosions; lameness, foot shaking, reluctance to move; abortion", 4), ("Young calves: sudden death from myocarditis (tigroid heart); sequelae - mastitis, hoof deformity, weight loss, infertility, heat intolerance/ panting", 1.5), ("Morbidity patterns: very high morbidity (up to 100% in susceptible herds), low adult mortality (<5%) but high in young calves; rapid spread through the herd/ village within days; more severe in exotic/ crossbred high-yielding cattle; milder in vaccinated/ partly immune herds", 2.5)],
       """Clinical signs: after an incubation of 2-14 days, high fever (40-41 °C), dullness, loss of appetite and a sharp drop in milk yield; profuse, ropy, stringy salivation with smacking of the lips; vesicles (blisters) on the tongue, dental pad, gums, lips, muzzle and nostrils, in the interdigital cleft and coronary band, and on the teats; the vesicles rupture within a day, leaving raw, painful erosions. Affected animals are lame, shake or kick their feet, lie down and are reluctant to move or eat. Pregnant cows may abort. Young calves may die suddenly of myocarditis (tigroid heart) without vesicles. Sequelae include secondary infection of lesions, mastitis, deformed hooves, loss of condition, infertility and chronic heat intolerance (panting).
Morbidity patterns: FMD spreads very fast - morbidity can reach 100% in a susceptible herd and the whole herd or village is affected within days. Mortality in adults is low (usually below 5%) but can be high (20-50%) in young calves. Disease is more severe in exotic and crossbred high-yielding cattle than in local cattle, and milder or patchy in vaccinated or previously infected herds. In endemic areas outbreaks are often linked to animal movement and seasons of trading and grazing."""),
    it("2. Describe in detail the types of samples that you would collect, including the preservatives, for laboratory confirmation of the disease. Also comment on the laboratory diagnostic tests available (with test principles) both in the field and at the National Centre for Animal Health, Serbithang to confirm the disease.", 12,
       [("Samples: vesicular epithelium (about 1 g) and vesicular fluid from fresh lesions - epithelium in transport medium of 50% glycerol in phosphate buffer (pH 7.2-7.6), kept chilled; oral/ nasal swabs in transport medium; whole blood in EDTA (PCR) from febrile animals; clotted blood for serum (antibodies); probang (oesophageal-pharyngeal) fluid for carriers; heart muscle from dead calves; triple packaging, cold chain, labels and form", 5), ("Field: clinical diagnosis; pen-side lateral flow device (immunochromatographic antigen test - virus binds labelled antibodies and forms a visible line)", 2), ("Laboratory: antigen-detection (sandwich) ELISA for serotyping - capture antibody traps virus, serotype-specific detecting antibody and enzyme-substrate colour; RT-PCR/ real-time RT-PCR - amplifies viral RNA; NSP (3ABC) antibody ELISA - infected vs vaccinated (DIVA); SP antibody ELISA (LPBE/ SPCE) - serotype-specific antibodies, vaccine response; virus isolation in cell culture (CPE); sequencing at a reference laboratory", 5)],
       """Samples (wear protective clothing; collect from several animals with fresh lesions):
- Vesicular epithelium (at least 1 g, from unruptured or freshly ruptured vesicles on the tongue, feet or teats) and vesicular fluid - the best samples. Epithelium is put in transport medium of equal parts glycerol and 0.04 M phosphate buffer (pH 7.2-7.6), with antibiotics, and kept chilled (4 °C); fluid in a sterile tube, chilled.
- Oral and nasal swabs in viral transport medium, and whole blood in EDTA from febrile animals without lesions (for PCR).
- Clotted blood (plain tube) for serum - antibody tests, from recovered and in-contact animals (paired samples 2-3 weeks apart).
- Oesophageal-pharyngeal (probang) fluid to detect carrier animals - frozen immediately.
- Heart muscle from calves that died suddenly, chilled (and in 10% formalin for histopathology).
All samples are labelled, triple-packed in leak-proof containers with ice packs, sent quickly with a submission form (history, species, number affected, vaccination status).
Tests:
- Field: clinical diagnosis; a pen-side lateral flow (immunochromatographic) antigen test on vesicular epithelium or fluid - virus antigen binds coloured, antibody-labelled particles that are captured on a test line, giving a visible band within minutes.
- Laboratory (NCAH, Serbithang, with confirmation and strain typing at a regional or world reference laboratory): antigen-detection sandwich ELISA - a capture antibody on the plate traps the virus, serotype-specific detecting antibodies and an enzyme-substrate colour reaction identify the serotype (O, A, Asia 1); RT-PCR or real-time RT-PCR - viral RNA is reverse-transcribed and a conserved region (e.g. 3D) amplified, very sensitive, also for swabs and blood; NSP (3ABC) antibody ELISA - antibodies to non-structural proteins appear after infection but not after vaccination with purified vaccine, so infected and vaccinated animals can be told apart (DIVA); structural-protein antibody ELISA (liquid-phase or solid-phase competition ELISA) - serotype-specific antibodies, used for sero-surveillance and to check vaccine response; virus isolation in cell culture (cytopathic effect), followed by serotyping and sequencing for tracing the source.""",
       ),
])
Q += case("vet2022", 3, T, C3, items=[
    it("1. Comment on the types of serotypes of FMD virus prevalent globally and the common serotypes identified in Bhutan.", 4,
       [("Seven serotypes: O, A, C, SAT 1, SAT 2, SAT 3, Asia 1; no cross-protection; many subtypes/ topotypes; O most widespread; SAT types in Africa; C not reported since 2004", 2), ("Bhutan: O (most common), A and Asia 1 - covered by the trivalent O, A, Asia 1 vaccine; same pool as South Asia (India)", 2)],
       "FMD virus (Aphthovirus, Picornaviridae) has seven immunologically distinct serotypes: O, A, C, SAT 1, SAT 2, SAT 3 and Asia 1, each with many subtypes and topotypes; infection or vaccination with one serotype does not protect against another. Serotype O is the most widespread in the world; A is also widespread; SAT 1-3 occur mainly in Africa; Asia 1 in Asia; serotype C has not been reported since 2004. Bhutan lies in the South Asian virus pool shared with India: serotype O is the most common, with A and Asia 1 also identified - which is why the trivalent vaccine used in Bhutan contains O, A and Asia 1."),
    it("2. Of all cloven-hoofed species in Bhutan, which species play an important role in the transmission of FMD in Bhutan? Explain the reasons.", 4,
       [("Cattle: most numerous and most susceptible, main hosts in outbreaks; large amounts of virus in saliva/ lesions; frequent movement, trade, communal/ free grazing, cross-border cattle from India, migratory herds; can become carriers", 2.5), ("Pigs as amplifiers (exhale very large amounts of airborne virus, swill feeding); small ruminants/ yaks/ wildlife show mild signs and may spread unnoticed", 1.5)],
       "Cattle (including mithun and crossbreds) play the most important role: they are the most numerous cloven-hoofed species, are highly susceptible and are involved in most outbreaks; they shed large amounts of virus in saliva, vesicles, milk and breath; they are moved for trade, draught and seasonal (migratory) grazing, share communal pastures, and cattle are brought across the porous southern border; recovered cattle can remain carriers for months. Pigs act as amplifiers - an infected pig exhales far more airborne virus than a cow - and swill feeding of contaminated meat can introduce the virus. Sheep, goats, yaks and wild ruminants often show mild signs and can spread the virus unnoticed during movement.",
       ),
    it("3. Explain the principles of an effective FMD vaccination programme.", 4,
       [("Inactivated vaccine matched to circulating serotypes (O, A, Asia 1); primary course of two doses about 3-4 weeks apart in first-time animals, then boosters every 6 months (immunity is short)", 2), ("High coverage (at least 80% of susceptible animals), vaccinating cattle and pigs (and others as planned), calves from about 3-4 months (maternal antibody); cold chain 2-8 °C; records/ identification; post-vaccination sero-monitoring; ring vaccination around outbreaks; timing before movement/ high-risk season", 2)],
       "FMD vaccines are inactivated and must match the serotypes and strains circulating (O, A and Asia 1 for Bhutan). Animals vaccinated for the first time need a primary course of two doses about 3-4 weeks apart; because immunity lasts only about 6 months, boosters are given every 6 months (biannual campaigns). Coverage must be high - at least 80% of the susceptible population - to stop transmission, so all cattle and pigs (and other species as the plan requires) are vaccinated, including calves from about 3-4 months of age when maternal antibodies wane. The cold chain (2-8 °C, never frozen) must be kept from store to animal; vaccinated animals are recorded or identified; post-vaccination sero-monitoring checks the immune response; campaigns are timed before seasonal movement and high-risk periods, and ring vaccination is done around outbreaks.",
       ),
    it("4. Compare and contrast the control measures undertaken in the event of an outbreak of FMD in an endemic country such as Bhutan versus an FMD-free country such as the UK.", 4,
       [("Common: rapid reporting, investigation and confirmation, quarantine, movement restrictions, biosecurity and disinfection, surveillance, tracing", 1), ("Endemic (Bhutan): quarantine/ movement control of the area, ring and routine vaccination, treatment of sick animals (antiseptic dressing, antibiotics for secondary infection), disinfection, awareness, border checks; culling not usually used (cost, culture)", 1.5), ("FMD-free (UK): stamping out - culling infected and in-contact animals with compensation, national movement standstill, protection (3 km) and surveillance (10 km) zones, no routine vaccination (emergency vaccination only), import bans, intensive surveillance to regain WOAH free status (e.g. 2001 epidemic)", 1.5)],
       "Both start with rapid reporting, laboratory confirmation, quarantine of affected premises, movement restrictions, biosecurity and disinfection, tracing and surveillance. In an endemic country such as Bhutan the aim is to contain the outbreak and reduce losses: the affected village or area is quarantined and animal movement and markets are stopped; ring vaccination is done around the outbreak together with routine biannual vaccination; sick animals are isolated and treated symptomatically (antiseptic mouth and foot washes, antibiotics against secondary infection, soft feed); premises are disinfected, farmers are made aware, and border checks are tightened. Mass culling is not usually practised because of cost, limited compensation and cultural and religious reasons. In an FMD-free country such as the UK the aim is eradication to regain free status quickly: stamping out - culling of all infected and in-contact susceptible animals with compensation, and safe disposal of carcasses; a national livestock movement standstill; protection (3 km) and surveillance (10 km) zones; no routine vaccination (emergency vaccination only, sometimes followed by removal of vaccinated animals); export bans; and intensive surveillance to prove freedom to WOAH (as in the 2001 epidemic, when millions of animals were culled)."),
    it("5. In spite of the prevention and control measures undertaken, FMD continues to occur in the country. What are the possible factors that pose major challenges in the prevention and control of FMD in Bhutan?", 4,
       [("Cross-border: long porous border with India where FMD is endemic, informal/ illegal movement and trade of cattle and meat, migratory herds", 1.5), ("Husbandry and vaccination: free-range/ communal grazing, low or uneven vaccination coverage in remote areas, cold chain problems, short immunity and strain mismatch, carrier animals, wildlife", 1.5), ("Systems: late reporting, limited surveillance, diagnostics and staff, weak enforcement of movement control, low farmer awareness, cultural reluctance to cull and limited compensation", 1)],
       "Major challenges: (1) the long, porous southern border with India, where FMD is endemic, and informal or illegal movement and trade of cattle, meat and products across it; (2) traditional husbandry - free-range and communal grazing, seasonal migration of cattle and yaks, and mixing of herds at grazing grounds and markets; (3) vaccination gaps - low or uneven coverage in remote areas, difficult terrain, breaks in the cold chain, short-lived immunity needing six-monthly boosters, and possible mismatch between vaccine and field strains; (4) carrier animals and wildlife (e.g. wild pigs, deer) that maintain and spread the virus; (5) late reporting of cases and limited surveillance, laboratory capacity and field staff; (6) weak enforcement of movement controls and quarantine; (7) low awareness among some farmers, and cultural and economic constraints on culling with limited compensation."),
])
for q in Q:
    if q["key"] == "C3Q3": q.update(real=False, new=True)
    if q["key"] == "C2Q2": q["issues"] = ["Which FMD tests NCAH Serbithang runs (LFD, antigen ELISA, RT-PCR, NSP ELISA) should be confirmed by an expert."]
    if q["key"] == "C3Q2": q["issues"] = ["The species the examiner expects (cattle, or pigs as amplifiers) could not be confirmed from Bhutan sources: an expert should check."]
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (answer any five)", "type": "short_answer", "count": 6, "marks_each": 6, "answer_any": 5},
    {"title": "Section B: Long answer questions (answer any TWO)", "type": "passage", "count": 4, "marks_each": 20, "answer_any": 2},
]
