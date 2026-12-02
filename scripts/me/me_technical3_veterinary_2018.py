"""ME Technical Paper III (Subject Specialisation Paper), Veterinary Science, BCSE 2018 (7 October 2018) - real paper (PDF sent by
the founder). Re-laid to the 2025 layout (the latest): 30 MCQs; Part II any 5 of 6 short answers x 6; Section B any 2 of 4
questions x 20. The 2018 paper had four short answers x 5 and two 50-mark cases (Case I sterilisation of a female and a male
dog, Case II cattle farm visit: retained placenta, haemorrhagic septicaemia, babesiosis, faecal and blood samples).
MCQs: repeats of questions already live for Veterinary Science (recorded as appearances, NOT loaded and NOT padded): MCQ 2
(Giardia - gastrointestinal), MCQ 3 (site of renal calculi), MCQ 4 (gold standard test for rabies), MCQ 6 (triclabendazole for
fascioliasis), MCQ 7 (vincristine for canine TVT), MCQ 8 (diclofenac withdrawn - vultures), MCQ 11 (migratory water birds -
avian influenza), MCQ 13 (recumbent cow, head on flank - milk fever; same text), MCQ 14 (drug for demodectic mange in dogs),
MCQ 16 (Echinococcus granulosus - hydatid cyst), MCQ 17 (10% formalin; same text), MCQ 18 (atropine for organophosphate
poisoning), MCQ 19 (glanders agent), MCQ 21 (oedematous bursa of Fabricius - infectious bursal disease), MCQ 24 (Jersey blood
percentage; same text), MCQ 28 (blackleg in a calf; same text), MCQ 30 (aflatoxin in feed; same text).
Replaced (marked new): MCQ 20 (drug of choice for haemorrhagic septicaemia - streptopenicillin and 33.3% sulphadimidine are
both accepted treatments; left out of 2020, 2021 and 2022 for the same reason) -> N1. So 13 MCQs load (12 real + 1 new).
MCQ tidy-ups: 29 'Ascitis' -> 'Ascites'. MCQ 1 checked: ASF was first reported in China (Shenyang, Liaoning) on 3 August 2018
(WOAH/FAO ASF situation updates, e.g. https://www.fao.org/animal-health/situation-updates/asf-in-asia).
Short answers: re-marked 5 -> 6. SAQ 2 (traumatic reticulopericarditis: a 1, b 2 -> 2.5, c 2 -> 2.5) and SAQ 3 (rabid dog
bite: a 2 -> 2.5, b 1, c 2 -> 2.5) kept. SAQ 1 (FMD serotypes: how many, names, common in Bhutan) repeats 2023 Section B
Question 3 part 1 (serotypes globally and those in Bhutan); SAQ 4 (penicillins: two names, mode of action, two infections)
repeats 2023 short answer 4 (same three parts) - both recorded, not loaded. Two new short answers (bovine tuberculosis,
hypomagnesaemic tetany; marked new) added for the six-question layout; the two repeats are not padded, so 4 short answers load.
Section B: Case I (5 x 10): Q1 (pre-surgery preparation in male and female dogs) repeats 2021 Section B Question 1 part 3
(process before the dog is prepared for surgery); Q3 (ovariohysterectomy procedure) and Q5 (post-surgery care) repeat 2021
Section B Question 2 part 1 (ovariohysterectomy including post-operative care) - recorded, not loaded. The remaining Q2
(surgical tools and accessories) and Q4 (castration in the male dog) form Question 1 (10 + 10, marks kept). Case II (5 x 10):
Q2 (clinical signs and line of treatment of HS) asks the same as the live new short answer on HS (2022 S5, marked new: signs,
treatment and prevention) - left out so that students do not see it twice. The remaining four questions form Question 2
(retained placenta; haemoglobinuria vs haematuria and babesiosis, 10 + 10) and Question 3 (Fasciola and Ascaris eggs and
treatment; blood parameters and the Rose Bengal test, 10 + 10), marks kept. Questions are renumbered inside each question.
So 3 long questions load.
Similar topics kept as their own questions: MCQ 9 (which parasitic infection of yak affects the nervous system = gid; the live
2022 short answer on gid asks the parasite, its stages, host, drug and age), SAQ 2 (TRP; a live MCQ asks which organs TRP
involves), SAQ 3 a (rabies brain sample and preservative; live MCQs ask the sample and the preservative separately),
Question 2 part 2 (babesiosis treatment beside the live new short answer on babesiosis, which does not ask about
haemoglobinuria vs haematuria or its other causes), Question 3 part 2 (Rose Bengal test procedure beside the live new
brucellosis short answer, which only names the test).
No figures in this paper.
To check by an expert: SAQ 3 c (post-exposure schedule used in Bhutan's national rabies guideline - WHO 2018 schedules given),
drug doses in SAQs and Section B (standard textbook doses), new SAQ on bovine TB (Bhutan control policy).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Veterinary Science): BCSE 2018, batch 1"
GROUP_TAG = "vet2018"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "veterinary-science"
ADDS_TO_PAPER = True  # 2025 is the latest Veterinary Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2018 Main Examination, Technical Paper III, Veterinary Science", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Veterinary Science"

MCQ = r"""[
{
"n": 1,
"stem": "In August 2018, which swine disease outbreak reported from China had potential to spread and paralyse pork industry in the region?",
"opts": [
"Classical swine fever",
"African swine fever",
"Porcine reproductive and respiratory syndrome",
"Porcine circovirus"
]
},
{
"n": 2,
"stem": "Giardia is a parasite of",
"opts": [
"Circulatory system",
"Integumentary system",
"Gastrointestinal system",
"Respiratory system"
]
},
{
"n": 3,
"stem": "Where do you find renal calculi?",
"opts": [
"Intervertebral space",
"Urinary bladder",
"Gall bladder",
"Kidney"
]
},
{
"n": 4,
"stem": "Which of these is a gold standard test for laboratory confirmation of rabies?",
"opts": [
"Fluorescent Antibody Test (FAT)",
"Complement fixation test (CFT)",
"Rapid Diagnosis Test (RDT)",
"Virus neutralization test (VNT)"
]
},
{
"n": 5,
"stem": "One of these diseases is globally eradicated?",
"opts": [
"Crimean-Congo hemorrhagic fever",
"Rinderpest disease",
"Marburg hemorrhagic fever",
"Eastern equine encephalitis"
]
},
{
"n": 6,
"stem": "Which of the following is the most appropriate drug for treatment of chronic Fascioliasis in cattle?",
"opts": [
"Thiabendazole",
"Mebendazole",
"Triclabendazole",
"Albendazole"
]
},
{
"n": 7,
"stem": "Which of the following is most effective treatment for early stage canine transmissible venereal tumour (TVT)?",
"opts": [
"Streptomycin sulfate",
"Sucralfate",
"Vincristine sulfate",
"Benzyl penicillin"
]
},
{
"n": 8,
"stem": "Which one of nonsteroidal anti-inflammatory drug (NSAID) was withdrawn from veterinary practice due to adverse impact on wildlife species, particularly on vultures?",
"opts": [
"Meloxicam",
"Diclofenac sodium",
"Naproxen sodium",
"Ibuprofen"
]
},
{
"n": 9,
"stem": "Parasitic infection in yak involving nervous system is",
"opts": [
"Hypodermosis",
"Gid",
"Fascioliasis",
"Trichinellosis"
]
},
{
"n": 10,
"stem": "Besides dogs, many people also keep cat as pet. Cats are known to be infected with disease that can be a potential threat to pregnant women. Which is this disease?",
"opts": [
"Feline panleucopenia",
"Parainfluenza",
"Toxoplasmosis",
"Lymes disease"
]
},
{
"n": 11,
"stem": "Migratory water birds are known to spread a disease that can be devastating to poultry industry as well as to human population. Choose this disease.",
"opts": [
"Infectious bursal disease",
"Infectious bronchitis",
"Avian influenza",
"Newcastle disease"
]
},
{
"n": 12,
"stem": "A calf has a skin disease with multiple circular patches. The patches are devoid of hair and can infect humans. What is the disease?",
"opts": [
"Scald",
"Ringworm",
"Alopecia",
"Melanoma"
]
},
{
"n": 13,
"stem": "A high producing cow with the history of recent calving is reported to be in recumbent position and head resting on flank. What is the probable condition?",
"opts": [
"Acidosis",
"Tetanus",
"Mastitis",
"Milk fever"
]
},
{
"n": 14,
"stem": "Choose of drug for the treatment of Demodex mange in dog.",
"opts": [
"Calamine lotion",
"Benzoic acid",
"Deltamethrin",
"Ivermectin"
]
},
{
"n": 15,
"stem": "Which of the following disease is caused by Mycobacterium avium subspecies paratuberculosis?",
"opts": [
"Crohn’s disease",
"Inflammatory bowel disease",
"Johne’s disease",
"Gastroenteritis"
]
},
{
"n": 16,
"stem": "Which of the following parasite causes hydatid cyst in visceral organs of the intermediate host?",
"opts": [
"Echinococcus granulosus",
"Monezia expansa",
"Taenia solium",
"Taenia saginata"
]
},
{
"n": 17,
"stem": "Histopathological samples are preserved in",
"opts": [
"5% formalin",
"10% formalin",
"15% formalin",
"20% formalin"
]
},
{
"n": 18,
"stem": "Antidote for a case of organophosphate poisoning is",
"opts": [
"Sodium bicarbonate",
"Activated charcoal",
"Atropine sulphate",
"Alum pure"
]
},
{
"n": 19,
"stem": "The causative agent for Glanders in horses is",
"opts": [
"Streptococcus equi",
"Pasteurella caballi",
"Burkholderia mallei",
"Fusobacterium necrophorum"
]
},
{
"n": 20,
"stem": "What is the drug of choice for treatment of Haemorrhagic Septicaemia (Pasteurellosis) in cattle?",
"opts": [
"Streptopenicillin",
"Gentamycin",
"33.3% Sulphadimidine",
"Erythromycin"
]
},
{
"n": 21,
"stem": "Oedematous bursa of Fabricius, massive haemorrhage of large muscles (pectoral and thigh) and subcutaneous petechial haemorrhages are the typical signs of which disease in young poultry?",
"opts": [
"Newcastle Disease",
"Brooders Pneumonia",
"Infectious Bursal Disease",
"Marek’s Disease"
]
},
{
"n": 22,
"stem": "Chicks receive Marek’s disease vaccine at",
"opts": [
"0 day age",
"3 days age",
"7 days age",
"14 days age"
]
},
{
"n": 23,
"stem": "Hormone responsible for stimulating follicular development and bringing females in heat is",
"opts": [
"Progesterone",
"Oestrogen",
"Oxytocin",
"Prolactin"
]
},
{
"n": 24,
"stem": "What is the total percentage of Jersey blood in a progeny born out of a cow with 75% Jersey and a bull with 87.5% Jersey?",
"opts": [
"62.5%",
"75%",
"81.25%",
"87.5%"
]
},
{
"n": 25,
"stem": "What is the temperature and time combination of high temperature and short time (HTST) milk pasteurization?",
"opts": [
"63°C for 30 min",
"72°C for 15 sec",
"115°C for 20 min",
"138°C for 2 sec"
]
},
{
"n": 26,
"stem": "Breeding practice where two different breeds are bred together to generate hybrid vigour in progeny is called",
"opts": [
"Inbreeding",
"Outbreeding",
"Cross breeding",
"Line breeding"
]
},
{
"n": 27,
"stem": "Which is the odd animal in the following in terms of digestive system?",
"opts": [
"Cow",
"Sheep",
"Pig",
"Goat"
]
},
{
"n": 28,
"stem": "A young and healthy calf died suddenly with swelling on thigh muscle. On palpation there in crepitating sound. What is the disease suspected?",
"opts": [
"Pasteurellosis",
"Enterotoxaemia",
"Blackleg",
"Tetanus"
]
},
{
"n": 29,
"stem": "Which term defines the accumulation of fluid in the abdominal cavity?",
"opts": [
"Hydrothorax",
"Pleuritis",
"Ascitis",
"Hepatitis"
]
},
{
"n": 30,
"stem": "Major fungal toxin found in poorly manufactured and stored animal feed is",
"opts": [
"Neurotoxin",
"Haemotoxin",
"Aflatoxin",
"Hepatotoxin"
]
}
]"""

KEY = {
    1: ("b", "African swine fever was first reported in China (Liaoning) in August 2018 and then spread across Asia, devastating pig production."),
    5: ("b", "Rinderpest was declared globally eradicated by OIE (WOAH) and FAO in 2011 - the second disease eradicated after smallpox."),
    9: ("b", "Gid (coenurosis) - the larval cyst (Coenurus cerebralis) of Taenia multiceps develops in the brain, causing circling and other nervous signs."),
    10: ("c", "Cats shed Toxoplasma gondii oocysts; infection in pregnant women can cause abortion or congenital toxoplasmosis."),
    12: ("b", "Ringworm (dermatophytosis, mainly Trichophyton verrucosum in calves) gives circular, hairless, crusty patches and is zoonotic."),
    15: ("c", "Mycobacterium avium subsp. paratuberculosis causes Johne's disease (paratuberculosis), a chronic enteritis of ruminants."),
    22: ("a", "Marek's disease vaccine is given at day-old (0 day) in the hatchery, or in ovo at 18 days of incubation."),
    23: ("b", "Oestrogen from the growing follicles brings the female into heat (oestrus behaviour); FSH, not listed, drives follicle growth."),
    25: ("b", "HTST pasteurisation: 72 °C (161 °F) for 15 seconds; 63 °C for 30 minutes is the batch (LTLT) method."),
    26: ("c", "Mating animals of two different breeds to obtain hybrid vigour (heterosis) is crossbreeding."),
    27: ("c", "The pig is a monogastric (simple-stomached) animal; cow, sheep and goat are ruminants."),
    29: ("c", "Ascites is accumulation of fluid in the peritoneal (abdominal) cavity; hydrothorax is in the chest."),
}
FIX = {
    29: {"opts": ["Hydrothorax", "Pleuritis", "Ascites", "Hepatitis"]},
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "The drug of choice for treating bovine anaplasmosis (Anaplasma marginale) is",
            ["Oxytetracycline", "Praziquantel", "Ivermectin", "Levamisole"], "a",
            "Tetracyclines (oxytetracycline, long-acting 20 mg/kg IM) treat anaplasmosis, a rickettsial disease; the others are anthelmintics/ antiparasitics."),
]
Q += [
    saq(2, T, """A cow has a history of recurrent bloat, pulls out her tongue while walking down hill and has a recent history of feeding in city waste landfill sites.
a) What is your diagnosis? (1 mark)
b) What are the organs involved in this condition? (2.5 marks)
c) What are the diagnostic aids that you may use to diagnose this condition? (2.5 marks)""",
        [("a) Traumatic reticuloperitonitis/ reticulopericarditis (hardware disease) from swallowed sharp metal (wire, nails) at a landfill", 1),
         ("b) Reticulum (perforated), then diaphragm, peritoneum (local peritonitis), pericardium and heart (traumatic pericarditis); sometimes liver, spleen, lungs/ pleura", 2.5),
         ("c) Pain tests: withers pinch, pole/ bar test, pressure over the xiphoid, grunt on walking down slope; auscultation (muffled heart, splashing/ friction sounds), jugular distension, brisket oedema", 1),
         ("c) Metal detector/ compass, radiography of the reticulum, ultrasonography (reticulum, pericardial fluid); haematology - neutrophilia with left shift, high fibrinogen and total protein; abdominocentesis/ pericardiocentesis; exploratory rumenotomy", 1.5)],
        """a) Traumatic reticuloperitonitis (hardware disease), possibly progressing to traumatic reticulopericarditis. Grazing at landfill sites lets the cow swallow sharp metal objects (wire, nails), which sink into the reticulum and pierce its wall when it contracts; pain makes her reluctant to walk downhill (grunting, abnormal posture), and the damage to the vagus nerve and adhesions cause recurrent bloat.
b) Organs: the reticulum (penetrated first), then the diaphragm and peritoneum (local or diffuse peritonitis), and in front of the diaphragm the pericardium and heart (traumatic pericarditis); sometimes the liver, spleen, lungs and pleura (abscesses, pleurisy). The vagus nerve may be damaged (vagal indigestion).
c) Diagnostic aids: history and clinical examination - fever, arched back, abducted elbows, grunt; pain tests (withers pinch test, pole or bar test under the xiphoid, deep pressure over the reticulum, walking the cow downhill); auscultation of the heart for muffled sounds, splashing or friction rubs, with jugular distension and brisket oedema in pericarditis; a metal detector or compass over the reticulum; radiography of the reticulum to see the foreign body; ultrasonography for reticular adhesions and pericardial fluid; haematology (neutrophilia with left shift, raised fibrinogen and total protein); abdominocentesis or pericardiocentesis; and exploratory rumenotomy, which is diagnostic and treatment.""", marks=6),
    saq(3, T, """You were informed that a dog suspected to be rabid has bitten school children. The dog was reported dead after two days.
a) What sample would you collect for laboratory confirmation of rabies? What preservative would you use for the sample collected? (2.5 marks)
b) Mention one brand name of a commonly used anti-rabies vaccine. (1 mark)
c) Mention the post-exposure vaccination schedule for bite cases from a rabies-suspected dog. (2.5 marks)""",
        [("a) Sample: the whole head or brain (brainstem, hippocampus/ Ammon's horn, cerebellum, thalamus), collected with full PPE (or by an approved straw/ foramen magnum method)", 1.5),
         ("a) Preservative: send chilled at 4 °C with ice packs, or in 50% glycerol saline if there will be delay (not formalin for FAT; formalin only for histopathology)", 1),
         ("b) Any one correct brand, e.g. Rabipur, Verorab, Abhayrab, Vaxirab (human); Raksharab, Nobivac Rabies, Rabisin, Defensor (veterinary)", 1),
         ("c) Wash wounds with soap and running water for 15 minutes and antiseptic; category III bites: rabies immunoglobulin into and around the wounds on day 0", 1),
         ("c) Vaccine (WHO 2018): intradermal 2 sites on days 0, 3 and 7, or intramuscular 1 dose on days 0, 3, 7 and between 14 and 28 (Essen 0, 3, 7, 14, 28 or Zagreb 2-1-1 also accepted); complete the course since the dog died", 1.5)],
        """a) Collect the whole head (or the brain) of the dead dog - the brainstem, hippocampus (Ammon's horn), cerebellum and thalamus are needed for the fluorescent antibody test. Wear full protective clothing, gloves and eye protection (or use the less risky foramen magnum/ straw sampling method). Send it chilled at about 4 °C in a leak-proof triple package with ice packs; if it cannot reach the laboratory within a day or two, preserve it in 50% glycerol saline. Do not put it in formalin, which prevents FAT and virus isolation (formalin is only for histopathology).
b) Rabipur (purified chick embryo cell vaccine) for humans; other examples - Verorab, Abhayrab, Vaxirab (human), and Raksharab, Nobivac Rabies, Rabisin, Defensor (veterinary).
c) The bites are category III exposures. First wash every wound thoroughly with soap and running water for about 15 minutes and apply an antiseptic (povidone-iodine or alcohol). Give rabies immunoglobulin (or monoclonal antibody) infiltrated into and around the wounds on day 0. Vaccine (WHO 2018): intradermal regimen - 0.1 mL at two sites on days 0, 3 and 7; or intramuscular regimen - one dose on days 0, 3, 7 and one between days 14 and 28 (the older Essen schedule 0, 3, 7, 14, 28 and the Zagreb 2-1-1 schedule are also used). Because the dog died within two days, rabies is highly likely, so the full course must be completed; also trace and vaccinate in-contact animals.""",
        issues=["c) Check the post-exposure schedule against Bhutan's current national rabies prevention and control guideline (WHO 2018 schedules given)."], marks=6),
    dict(saq(5, T, """Bovine tuberculosis is a chronic zoonotic disease of cattle.
a) Name the causative agent and how humans can become infected. (2 marks)
b) Describe the main clinical signs and the typical lesions at post-mortem. (2 marks)
c) How is it diagnosed in live cattle, and how is it controlled? (2 marks)""",
        [("a) Mycobacterium bovis (M. tuberculosis complex); humans infected by drinking raw (unpasteurised) milk, by inhaling aerosols from infected cattle, or handling carcasses", 2),
         ("b) Chronic: progressive weight loss, intermittent fever, chronic moist cough, dyspnoea, enlarged lymph nodes, low milk yield; PM: tubercles - yellowish caseous, calcified granulomas in lungs and lymph nodes (bronchial, mediastinal, retropharyngeal)", 2),
         ("c) Diagnosis: tuberculin skin test (single intradermal comparative cervical test, bovine and avian PPD, read at 72 h), interferon-gamma assay, ZN stain/ culture/ PCR; control: test and slaughter/ segregation, movement control, pasteurisation/ boiling of milk, meat inspection, hygiene; treatment not recommended", 2)],
        """a) Bovine tuberculosis is caused by Mycobacterium bovis, an acid-fast bacillus of the M. tuberculosis complex. Humans become infected mainly by drinking raw (unpasteurised) milk or milk products, and also by inhaling aerosols from infected cattle (farmers, herders, abattoir workers) or handling infected carcasses.
b) Signs are slow and chronic: progressive emaciation, intermittent fever, a chronic moist cough and laboured breathing, enlarged superficial lymph nodes, falling milk yield, sometimes tuberculous mastitis. At post-mortem there are tubercles - yellowish, caseous (cheese-like), often calcified granulomas - in the lungs and the bronchial, mediastinal and retropharyngeal lymph nodes, and sometimes in the liver, udder and serous membranes (pearl disease).
c) Diagnosis in live cattle: the tuberculin skin test - the single intradermal comparative cervical test with bovine and avian PPD read after 72 hours (or the caudal fold test) - and the interferon-gamma blood assay; confirmation by Ziehl-Neelsen staining, culture or PCR of lesions. Control: regular testing and removal (slaughter or segregation) of reactors, quarantine and testing of new animals, movement control, boiling or pasteurising milk, meat inspection at slaughter, cleaning and disinfection, and public awareness; treating cattle is not recommended.""", marks=6),
         real=False, new=True, issues=["c) An expert should add Bhutan's current bovine TB control practice if needed."]),
    dict(saq(6, T, """A lactating cow grazing lush, heavily fertilised spring pasture in cold, wet weather suddenly shows nervousness, muscle twitching, staggering and then falls with paddling convulsions.
a) What is the condition, and what are its predisposing factors? (2 marks)
b) How would you confirm the diagnosis? (2 marks)
c) Outline the treatment and prevention. (2 marks)""",
        [("a) Hypomagnesaemic tetany (grass tetany/ lactation tetany): low blood magnesium; cattle cannot store Mg; lush grass low in Mg and high in potassium and nitrogen (fertiliser), cold wet weather, stress, early lactation, older cows", 2),
         ("b) History and signs; low serum/ plasma Mg (below about 0.6-0.7 mmol/L, tetany usually below 0.5); often low calcium too; post-mortem: low Mg in vitreous humour/ CSF; response to treatment", 2),
         ("c) Treatment: slow IV calcium borogluconate with magnesium (e.g. 400 mL of 25% calcium borogluconate + 5% Mg hypophosphite), plus 200-400 mL of 25% magnesium sulphate SC; handle quietly; prevention: Mg supplements (MgO in feed/ licks, water, boluses, pasture dusting), feed hay before lush grass, limit potash fertiliser, shelter", 2)],
        """a) Hypomagnesaemic tetany (grass tetany, lactation tetany), caused by a low concentration of magnesium in the blood and cerebrospinal fluid. Cattle have no usable store of magnesium, so they depend on daily intake. Predisposing factors: lush, rapidly growing spring or autumn grass that is low in magnesium and high in potassium and nitrogen (heavy potash or nitrogen fertiliser), which reduce magnesium absorption; cold, wet, windy weather and stress; early lactation and high milk yield; older cows; and low dietary sodium or fasting during transport.
b) Diagnosis: history (season, pasture, lactation) and nervous signs; serum or plasma magnesium below about 0.6-0.7 mmol/L (tetany usually below 0.5 mmol/L), often with low calcium; in dead animals, low magnesium in the vitreous humour or cerebrospinal fluid within 24-48 hours of death; a rapid response to magnesium treatment supports the diagnosis.
c) Treatment (emergency): slow intravenous injection of calcium borogluconate with magnesium (for example 400 mL of 25% calcium borogluconate with 5% magnesium hypophosphite), followed by about 200-400 mL of 25% magnesium sulphate under the skin; keep the cow quiet and calm, and give oral magnesium for some days to prevent relapse. Prevention: supplement magnesium in the risk period - magnesium oxide in concentrates or licks, magnesium in drinking water, intra-ruminal boluses or dusting pasture with calcined magnesite; feed hay or straw before turning cows on to lush pasture; avoid heavy potash fertiliser on grazing; give shelter in bad weather.""", marks=6),
         real=False, new=True),
]

DOGS = """You are a duty veterinarian in one of the well-established veterinary hospitals. Female and male dogs (two dogs) are presented to you for sterilisation (ovariohysterectomy and castration). You have agreed to perform these surgeries. Answer the following questions considering the above scenario."""
FARM = """You made a visit to a cattle farm for regular health inspection. The farm management presented the following cases to you for your service:
- Retention of placenta (RoP) in a cow that had recently calved;
- A case of haemorrhagic septicaemia (HS);
- A case of haemoglobinuria (babesiosis).
You also collected specimens/ samples for disease screening from farm animals:
- Faecal samples;
- Blood samples (whole blood and serum).
Answer the following questions with the above background information."""
C1 = "Question 1: Sterilisation of a female and a male dog (instruments and castration)\n" + DOGS
C2 = "Question 2: Cattle farm visit (retained placenta and babesiosis)\n" + FARM
C3 = "Question 3: Cattle farm visit (faecal and blood samples)\n" + FARM
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("vet2018", 1, T, C1, items=[
    it("1. List all the surgical tools and other accessories that you may use for surgery.", 10,
       [("Cutting and grasping instruments: scalpel handles (No. 3/4) and blades (No. 10, 15, 20), Metzenbaum and Mayo scissors, suture scissors; thumb forceps (rat-tooth, Adson), Allis tissue forceps", 2.5),
        ("Haemostatic and holding: mosquito, Kelly, Crile and Rochester-Carmalt forceps; needle holder (Mayo-Hegar); spay (Snook) hook; towel clamps (Backhaus); retractors (Senn, Gelpi)", 2.5),
        ("Sutures and needles: absorbable (polyglactin 910/ Vicryl, PDS, catgut) 2-0/3-0 for ligatures and closure; non-absorbable (nylon) for skin; cutting and round-bodied needles", 2),
        ("Accessories: sterile drapes and towels, gauze swabs, gowns, gloves, caps, masks; instrument tray, autoclave/ sterilisation packs; clippers, scrub (chlorhexidine/ povidone-iodine), spirit", 1.5),
        ("Anaesthesia and support: IV catheter, fluids and giving set, syringes and needles, anaesthetic drugs and endotracheal tubes, anaesthetic machine/ oxygen, monitor, warming pad; emergency drugs; Elizabethan collar, bandages, wound spray", 1.5)],
       """Surgical instruments (sterilised in packs):
- Cutting: scalpel handles No. 3 (and No. 4) with blades No. 10, 15 (and 20/ 22); Metzenbaum (fine dissecting) scissors, Mayo scissors, suture-removal/ suture scissors.
- Grasping: thumb forceps - rat-tooth and Adson (tissue) forceps, plain dressing forceps; Allis tissue forceps.
- Haemostatic: mosquito haemostats, Kelly and Crile forceps, Rochester-Carmalt forceps (for clamping the ovarian pedicle and uterine body).
- Others: Mayo-Hegar needle holder; ovariohysterectomy (Snook) spay hook; Backhaus towel clamps; retractors (Senn, Gelpi); a sterile instrument tray and bowl.
Suture materials and needles: absorbable sutures - polyglactin 910 (Vicryl), polydioxanone (PDS) or chromic catgut, sizes 2-0 to 3-0, for ligating pedicles, the uterine body and spermatic cords and for closing the linea alba and subcutaneous tissue; non-absorbable monofilament nylon 2-0/3-0 (or absorbable intradermal sutures) for skin; cutting and round-bodied needles.
Asepsis and theatre accessories: sterile drapes and fenestrated drapes, towels, gauze swabs, sterile gowns, gloves, caps and masks; clippers, surgical scrub (chlorhexidine or povidone-iodine) and spirit; autoclave or other sterilisation; theatre table, light, suction.
Anaesthesia and patient support: weighing scale, IV catheter, fluids (Ringer's lactate, normal saline) and giving sets, syringes and needles, premedication and anaesthetic drugs (atropine, xylazine, ketamine, diazepam/ propofol), endotracheal tubes, anaesthetic machine with oxygen and isoflurane where available, monitoring equipment (stethoscope, pulse oximeter, thermometer), warming pad, emergency drugs (adrenaline, atropine, doxapram).
After surgery: antibiotics, analgesics (meloxicam), wound spray or dressing, bandages, an Elizabethan collar, and records/ consent forms."""),
    it("2. Describe the surgical procedure in the male dog.", 10,
       [("Preparation: general anaesthesia, dorsal recumbency, clip and scrub the prescrotal area (not the scrotum), drape; check both testes descended", 2),
        ("Prescrotal incision: push one testis cranially into the prescrotal area, incise skin and subcutaneous tissue over it on the midline (about 3-5 cm)", 2),
        ("Exteriorise the testis; closed technique (keep parietal vaginal tunic intact) or open technique (incise the tunic); strip fascia; separate the ductus deferens and vessels", 2),
        ("Triple clamp (or two clamps) the spermatic cord; transfix/ circumferential ligatures with absorbable suture (2-0/3-0); transect, check for bleeding before releasing; repeat for the other testis through the same incision", 2.5),
        ("Close subcutaneous tissue (and intradermal/ skin sutures); clean the site; note scrotal ablation for large/ old dogs; recovery and analgesia", 1.5)],
       """Castration (orchiectomy) by the prescrotal approach:
1. Under general anaesthesia (after premedication, induction and maintenance), place the dog in dorsal recumbency. Confirm that both testes are in the scrotum. Clip and aseptically scrub the prescrotal and caudal abdominal area (avoid clipping or scrubbing the sensitive scrotal skin), and drape.
2. Apply pressure on the scrotum to push one testis cranially into the prescrotal area. Make a 3-5 cm midline skin incision over it and incise the subcutaneous tissue.
3. Continue pressure to push the testis out through the incision. Closed technique: do not open the parietal vaginal tunic; break the fascial attachments (ligament of the tail of the epididymis) with a gauze swab to exteriorise the testis and spermatic cord. (Open technique: incise the parietal tunic over the testis, separate the ductus deferens and the vascular cord and ligate them separately and then together.)
4. Place two or three haemostatic forceps across the spermatic cord near the body wall (three-clamp technique). Remove the clamp closest to the body and place a circumferential ligature in its crush; add a transfixing or second ligature with absorbable suture (2-0 or 3-0 polyglactin). Cut the cord between the remaining clamps and the testis, then grasp the cord with thumb forceps, release the clamp and check for bleeding before allowing the cord to retract into the tunic.
5. Push the second testis into the same incision and repeat.
6. Close the subcutaneous tissue with a simple continuous absorbable suture and close the skin with intradermal or simple interrupted sutures. Clean the site. (In old dogs or those with scrotal disease, scrotal ablation may be done.) Give analgesia (e.g. meloxicam) and monitor recovery."""),
])
Q += case("vet2018", 2, T, C2, items=[
    it("1. Describe the complete process of fixing the retained placenta (RoP).", 10,
       [("Definition/ assessment: placenta not expelled within 12-24 h of calving; history (dystocia, twins, abortion, milk fever, selenium/ vitamin E deficiency), general condition, temperature, toxaemia, vaginal examination", 2),
        ("Approach: avoid forceful manual removal (damages caruncles, infection, reduced fertility); gentle traction only if the membranes are already loose; trim hanging membranes; hygiene (tail tied, perineum washed)", 2.5),
        ("Medical: oxytocin (20-40 IU IM, soon after calving) or PGF2α; calcium borogluconate if hypocalcaemic; systemic antibiotics (oxytetracycline, ceftiofur, penicillin) if fever/ metritis; NSAID (flunixin/ meloxicam); fluids", 3),
        ("Intrauterine pessaries (oxytetracycline) controversial/ not routine; monitor temperature, discharge and milk; observe milk withdrawal times", 1),
        ("Follow up and prevention: examine for metritis, uterine involution; balanced transition diet, selenium/ vitamin E, avoid milk fever, clean calving area, records", 1.5)],
       """1. Assessment: retained placenta (retained foetal membranes) is failure to expel the membranes within 12-24 hours of calving. Take the history (time of calving, dystocia, twins, abortion, premature birth, milk fever, nutrition - selenium/ vitamin E deficiency) and examine the cow - temperature, appetite, rumen movements, milk yield, signs of toxaemia, and a clean vaginal examination to check the membranes and the uterus.
2. Hygiene: tie the tail, wash the perineum with clean water and a mild antiseptic, wear arm-length gloves.
3. Manual removal: forceful manual removal is no longer recommended - it tears the caruncles, causes bleeding, pushes infection deeper and lowers fertility. Gentle traction is acceptable only when the membranes are already separated and come away easily; otherwise cut off the hanging part at the level of the vulva so it does not contaminate the area.
4. Medical treatment: oxytocin (about 20-40 IU IM, most useful within 24-48 hours of calving) or PGF2α to aid uterine contraction; calcium borogluconate if the cow is hypocalcaemic; if the cow has fever (over 39.5 °C) or signs of metritis, give systemic antibiotics (e.g. oxytetracycline, ceftiofur or penicillin) for 3-5 days with an NSAID (flunixin meglumine or meloxicam) and fluids if toxaemic. Intrauterine pessaries (oxytetracycline) are commonly used in practice but are not supported by good evidence; they are not routine.
5. Monitoring and follow-up: check temperature and discharge daily until the membranes are expelled (usually 5-10 days); observe milk and meat withdrawal periods; re-examine about 3-4 weeks after calving for metritis/ endometritis and uterine involution before breeding.
6. Prevention advice: balanced transition diet with adequate selenium and vitamin E, prevention of milk fever, correct body condition at calving, clean calving pens and good calving assistance, and keeping records."""),
    it("2. Differentiate between haemoglobinuria and haematuria. Provide the line of treatment for haemoglobinuria/ babesiosis. What are the other causes of haemoglobinuria?", 10,
       [("Difference: haemoglobinuria - free haemoglobin from intravascular haemolysis, uniform red/ coffee-coloured urine, no RBCs on microscopy, clear supernatant after centrifuging stays red, plasma pink; haematuria - intact RBCs from bleeding in urinary tract, cloudy red urine, clots, RBCs sediment leaving clear supernatant, plasma normal", 3.5),
        ("Treatment of babesiosis: diminazene aceturate 3.5 mg/kg deep IM once, or imidocarb dipropionate 1.2 mg/kg SC (3 mg/kg for prophylaxis)", 2),
        ("Supportive: blood transfusion in severe anaemia (PCV < 12%), fluids, haematinics (iron, B12), NSAID/ antipyretic, liver support; tick control (acaricides) and isolate", 2),
        ("Other causes: post-parturient haemoglobinuria (phosphorus deficiency), leptospirosis, bacillary haemoglobinuria (Clostridium haemolyticum), theileriosis/ anaplasmosis (anaemia), copper poisoning, kale/ brassica and onion poisoning, cold water haemoglobinuria in calves, incompatible blood transfusion, snake venom", 2.5)],
       """Haemoglobinuria vs haematuria:
- Haemoglobinuria is free haemoglobin in urine caused by intravascular haemolysis (red cells destroyed in the blood); haematuria is intact red blood cells in urine from bleeding somewhere in the urinary tract (kidney, bladder, urethra).
- Urine: haemoglobinuria - uniformly red to dark brown/ coffee-coloured and clear, without clots; haematuria - cloudy red, may contain clots, often at the beginning or end of urination.
- Centrifuge or allow to stand: haemoglobinuria stays red (no sediment); in haematuria red cells settle and the supernatant becomes clear. Microscopy shows red cells only in haematuria.
- Blood: in haemoglobinuria the plasma is pink and the animal is anaemic and often jaundiced; in haematuria plasma is normal. Causes of haematuria include cystitis, pyelonephritis, urolithiasis, bracken fern (enzootic haematuria) and trauma.
Line of treatment of babesiosis: (1) specific - diminazene aceturate 3.5 mg/kg by deep IM injection once, or imidocarb dipropionate 1.2 mg/kg SC (also protects for some weeks); (2) supportive - blood transfusion when anaemia is severe (PCV below about 12%), IV fluids, haematinics (iron dextran, vitamin B12), antipyretics/ NSAIDs, liver protectants and good feeding and rest; avoid stressing the animal; (3) control - acaricide treatment of the herd for ticks, isolate the case, and monitor in-contact animals.
Other causes of haemoglobinuria: post-parturient haemoglobinuria (phosphorus deficiency in high-yielding cows), leptospirosis, bacillary haemoglobinuria (Clostridium haemolyticum), other blood parasites (theileriosis, anaplasmosis may cause anaemia), chronic copper poisoning in sheep, poisoning with brassica/ kale or onions, water intoxication in calves (cold water haemoglobinuria), incompatible blood transfusion, and snake bite."""),
])
Q += case("vet2018", 3, T, C3, items=[
    it("1. While examining faecal samples, you found one cow with fascioliasis and one calf with Ascaris. Describe how an egg of Fasciola looks. Describe how an egg of Ascaris looks. Provide a line of treatment for both Fasciola in the cow and Ascaris in the calf.", 10,
       [("Fasciola egg: large (about 130-150 x 60-90 µm), oval, yellowish-brown (bile-stained), thin-shelled, operculated at one pole, granular yolk cells filling the egg; found by sedimentation", 3),
        ("Ascaris (Toxocara vitulorum in calves) egg: about 75-95 µm, subglobular/ round, thick shell with a pitted (coarsely mammillated) outer layer, brown/ yellow, unembryonated single cell when passed; flotation", 3),
        ("Treatment of fasciolosis in cow: triclabendazole 12 mg/kg orally (acts on immature and adult flukes); alternatives oxyclozanide 10-15 mg/kg, closantel, albendazole 10 mg/kg (adults only), nitroxynil; repeat; snail control, drain/ fence wet areas", 2),
        ("Treatment of ascariasis in calf: piperazine (200 mg/kg), fenbendazole 7.5-10 mg/kg, albendazole 7.5 mg/kg, levamisole 7.5 mg/kg or ivermectin 0.2 mg/kg; deworm calves at 10-16 days; hygiene; observe withdrawal periods", 2)],
       """Fasciola egg (F. hepatica/ F. gigantica): large (about 130-150 µm x 60-90 µm; F. gigantica even larger), oval, yellowish-brown (stained by bile), with a thin shell and an operculum (lid) at one end; the inside is filled with granular yolk cells around a single ovum. Because they are heavy, the eggs are found by the sedimentation technique, not by flotation. (They must be told apart from paramphistome eggs, which are similar in size but clear/ greyish.)
Ascaris egg - in calves Toxocara (Neoascaris) vitulorum: about 75-95 µm, subglobular to round, with a thick, brownish shell whose outer layer is finely pitted (coarsely mammillated in Ascaris suum of pigs), containing a single unsegmented cell when passed; found by flotation.
Treatment: Cow with fasciolosis - triclabendazole 12 mg/kg orally (drug of choice; kills early immature, immature and adult flukes), or alternatives such as oxyclozanide 10-15 mg/kg, closantel, nitroxynil, or albendazole 10 mg/kg (adult flukes only); repeat after 6-8 weeks in endemic areas, give supportive feeding and observe milk and meat withdrawal periods; control snails (drain or fence marshy areas, molluscicides where allowed) and strategic dosing of the herd. Calf with ascariasis (toxocariasis) - piperazine salts about 200 mg/kg orally, or fenbendazole 7.5-10 mg/kg, albendazole 7.5 mg/kg, levamisole 7.5 mg/kg or ivermectin 0.2 mg/kg; deworm calves at about 10-16 days of age (infection passes in colostrum/ milk), keep calf pens clean and dry, and treat the herd strategically."""),
    it("2. You have used whole blood to see different blood parameters. What are the important blood parameters you would see? One serum sample was tested positive for brucellosis by the Rose Bengal Test (RBT). Briefly describe how the RBT is performed.", 10,
       [("Haematology (EDTA whole blood): Hb, PCV/ haematocrit, RBC count, RBC indices (MCV, MCH, MCHC), total leucocyte count, differential leucocyte count (neutrophils, lymphocytes, eosinophils, monocytes, basophils), platelets", 3),
        ("Also: blood smear for blood parasites (Babesia, Theileria, Anaplasma, trypanosomes) and cell morphology; ESR/ plasma protein, fibrinogen; with serum - biochemistry if needed", 2),
        ("RBT principle: rapid slide agglutination test; buffered acidified (pH 3.6-3.7) Brucella abortus antigen stained with rose bengal detects mainly IgG1 antibodies; screening test", 1.5),
        ("Procedure: bring serum and antigen to room temperature; place about 25-30 µL serum on a white tile/ glass plate, add equal volume of antigen, mix with a stick to a circle about 2 cm, rock gently for 4 minutes; read with positive and negative controls", 2.5),
        ("Reading: any visible agglutination (pink clumps) = positive; no agglutination = negative; confirm positives by CFT or ELISA; report and follow-up (isolate/ cull, zoonosis precautions)", 1)],
       """Blood parameters (whole blood in EDTA): haemoglobin concentration, packed cell volume (PCV/ haematocrit), total red cell count and red cell indices (MCV, MCH, MCHC) to assess anaemia; total leucocyte count and the differential leucocyte count (neutrophils, lymphocytes, monocytes, eosinophils, basophils) to detect infection, inflammation, stress or parasitism; platelet count; ESR, total plasma protein and fibrinogen; and a stained thin blood smear (Giemsa/ Leishman) to see cell morphology and blood parasites - Babesia, Theileria, Anaplasma and trypanosomes. Serum can be used for biochemistry (calcium, magnesium, phosphorus, glucose, liver and kidney tests) and serology.
Rose Bengal Test (RBT): a rapid slide (plate) agglutination screening test for brucellosis that uses Brucella abortus antigen stained with rose bengal and buffered to an acidic pH (about 3.65), which mainly detects IgG1 antibodies.
Procedure: (1) bring the test sera, the RBT antigen and the positive and negative control sera to room temperature (about 22 °C) and shake the antigen gently; (2) place about 25-30 µL of serum on a clean white tile or glass plate; (3) add an equal volume of antigen next to it; (4) mix serum and antigen thoroughly with a clean stick or applicator to form a zone of about 2 cm diameter; (5) rock the plate gently by hand or on a shaker for 4 minutes; (6) read at once in good light.
Interpretation: any visible agglutination (pink granular clumps) is positive; a smooth pink suspension with no clumping is negative; the controls must give the expected results. Because RBT can give false positives (e.g. vaccinated animals, cross-reactions), positive samples are confirmed by CFT or ELISA; a confirmed reactor is reported, isolated and managed according to the national brucellosis control programme, with precautions for people handling the animal, its milk and birth products."""),
])
for q in Q:
    if q["key"] in ("C2Q1", "C2Q2", "C3Q1"): q["issues"] = ["Drug doses are standard textbook doses: an expert should check them against Bhutan's formulary."]
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (answer any five)", "type": "short_answer", "count": 6, "marks_each": 6, "answer_any": 5},
    {"title": "Section B: Long answer questions (answer any TWO)", "type": "passage", "count": 4, "marks_each": 20, "answer_any": 2},
]
