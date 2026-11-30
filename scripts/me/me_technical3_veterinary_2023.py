"""ME Technical Paper III (Subject Specialisation Paper), Veterinary Science, BCSE 2023 - real paper (PDF sent by the founder, 30 Nov 2026).
Re-laid to the 2025 layout (the latest): 30 MCQs; Part II any 5 of 6 short answers x 6; Section B any 2 of 4 questions x 20.
The 2023 paper had four short answers x 5 (re-marked to 6; two new short answers, marked new, make six) and two 50-mark
cases, each split into two 20-mark questions: Case I (IBD outbreak) clinical + epidemiological (10 + 10) and laboratory +
control (15 + 15 -> 10 + 10); Case II (caesarean section) procedure (25 -> 20) and indications/ considerations/ benefits/
post-operative care (5 + 5 + 5 + 10 -> 5 + 5 + 5 + 5).
Repeats (same questions are already in the Animal Science 2023 bank; recorded as appearances there, replaced by new
MCQs 1-4): MCQs 22 (veal), 28 (queen of fodder), 29 (Fasciola host), 30 (phenotype).
Short answer 3 (ASF outbreak measures) is loosely worded (incidence vs morbidity, unused 'daily cases'): model answer states
its assumptions - an expert should check.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Veterinary Science): BCSE 2023, batch 1"
GROUP_TAG = "vet2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "veterinary-science"
ADDS_TO_PAPER = True  # 2025 is the latest Veterinary Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, Veterinary Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Veterinary Science"

MCQ = r"""[
{
"n": 1,
"stem": "Which organ in ruminants is responsible for the breakdown of cellulose and other complex carbohydrates?",
"opts": [
"Liver",
"Rumen",
"Small intestine",
"Large intestine"
]
},
{
"n": 2,
"stem": "What is the causative agent of bovine spongiform encephalopathy (BSE), also known as \"mad cow disease\"?",
"opts": [
"Prion",
"Virus",
"Bacteria",
"Fungus"
]
},
{
"n": 3,
"stem": "Which hormone is responsible for stimulating milk ejection during nursing in mammals?",
"opts": [
"Progesterone",
"Prolactin",
"Oxytocin",
"Estrogen"
]
},
{
"n": 4,
"stem": "Mule is an offspring of",
"opts": [
"male and female mule.",
"stallion and mare.",
"donkey and mare.",
"male and female donkey."
]
},
{
"n": 5,
"stem": "In dogs, which parasite causes \"heartworm disease\" a potentially fatal condition affecting the heart and lungs?",
"opts": [
"Mosquitoes",
"Fleas",
"Tape worm",
"Dirofilaria immitis"
]
},
{
"n": 6,
"stem": "The following are the zoonotic viral diseases EXCEPT",
"opts": [
"SARS-CoV-2",
"Highly Pathogenic Avian Influenza",
"Nipah Virus",
"Lumpy Skin Disease"
]
},
{
"n": 7,
"stem": "Which avian disease is caused by the bacterium Chlamydia psittaci and can be transmitted to humans, causing flu-like symptoms?",
"opts": [
"Avian influenza",
"Newcastle disease",
"Psittacosis",
"Fowl cholera"
]
},
{
"n": 8,
"stem": "The typical zebra stripes in the lining of large intestine are seen in",
"opts": [
"FMD infection",
"Bovine tuberculosis",
"Johne’s disease",
"Bovine viral diarrhea"
]
},
{
"n": 9,
"stem": "In poultry, which vitamin deficiency causes the condition known as \"curled toe paralysis\"?",
"opts": [
"Vitamin A",
"Vitamin D",
"Vitamin E",
"Vitamin B2"
]
},
{
"n": 10,
"stem": "Which endo-parasite is commonly known as the \"barbers’ pole worm\" due to its appearance under a microscope?",
"opts": [
"Trichuris spp.",
"Strongyle group",
"Strongyloides stercolaris",
"Haemonchus contortus"
]
},
{
"n": 11,
"stem": "Which term describes the practice of transferring embryos from a genetically superior female to a surrogate mother?",
"opts": [
"Cloning",
"Insemination",
"Embryo transfer",
"Artificial insemination"
]
},
{
"n": 12,
"stem": "What is the primary function of the gallbladder in animals' digestive systems?",
"opts": [
"Producing digestive enzymes",
"Storing bile",
"Absorbing nutrients",
"Regulating blood sugar"
]
},
{
"n": 13,
"stem": "In pigs, what is the term for the process of giving birth called?",
"opts": [
"Calving",
"Kidding",
"Farrowing",
"Parturition"
]
},
{
"n": 14,
"stem": "Which vitamin is synthesized by animals when they are exposed to sunlight and is important for bone health?",
"opts": [
"Vitamin A",
"Vitamin D",
"Vitamin E",
"Vitamin K"
]
},
{
"n": 15,
"stem": "The two transboundary animal diseases that caused major outbreaks in Bhutan recently are",
"opts": [
"FMD and PPR",
"CSF and PCV-2",
"HPAI and IBD",
"ASF and LSD"
]
},
{
"n": 16,
"stem": "What is the primary function of the thyroid gland in animals?",
"opts": [
"Regulation of blood sugar",
"Regulation of calcium levels",
"Regulation of metabolism",
"Regulation of heart rate"
]
},
{
"n": 17,
"stem": "In cattle, which structure stores feed for further breakdown in the digestive process and is often referred to as the \"true stomach\"?",
"opts": [
"Rumen",
"Omasum",
"Abomasum",
"Reticulum"
]
},
{
"n": 18,
"stem": "Pawing repeatedly with a front foot, looking back at the flank region, curling the upper lip and arching the neck, repeatedly raising a rear leg or kicking at the abdomen, lying down, rolling from side to side, sweating, stretching out as if to urinate, straining to defecate, distention of the abdomen, loss of appetite, depression, and a decreased number of bowel movements are common signs observed in horses due to",
"opts": [
"Strangles",
"Equine infectious anemia",
"Gasterophilus infestation",
"Colic"
]
},
{
"n": 19,
"stem": "Tigroid Heart is seen in cattle affected with",
"opts": [
"Bovine malignant catarrhal",
"Botulism",
"Bovine viral diarrhea",
"Foot and mouth disease."
]
},
{
"n": 20,
"stem": "In cats, what is the common term for the hairball that is formed in intestinal tract due to grooming habits?",
"opts": [
"Trichobezoar",
"Coccidium",
"Phytobezoar",
"Silicobezoar"
]
},
{
"n": 21,
"stem": "Which equine disease is caused by a mosquito-borne virus and is characterized by neurological symptoms such as paralysis and fever?",
"opts": [
"West Nile virus",
"Equine herpesvirus",
"African horse sickness",
"Equine influenza"
]
},
{
"n": 22,
"stem": "“Veal” refers to",
"opts": [
"meat of a young pig.",
"meat of a young goat.",
"meat of local chicken.",
"meat of a calf."
]
},
{
"n": 23,
"stem": "Which is the appropriate site for blood collection in chicken?",
"opts": [
"Wing vein",
"Jugular vein",
"Femoral vein",
"Caudal vein"
]
},
{
"n": 24,
"stem": "Which one of the following is the most effective anthelmintic for treatment of Fascioliasis in cow?",
"opts": [
"Fenbendazole",
"Albendazole",
"Praziquantel",
"Triclabendazole"
]
},
{
"n": 25,
"stem": "Which of the following is not a serotype of FMD virus?",
"opts": [
"Serotype A",
"Serotype B",
"Serotype C",
"Serotype O"
]
},
{
"n": 26,
"stem": "Button ulcers in internal organs including intestinal linings is a common lesion seen in",
"opts": [
"Classical swine fever",
"African Swine Fever",
"Swine dysentery",
"FMD"
]
},
{
"n": 27,
"stem": "Migratory water fowls are implicated for the long-distance transmission or spread of which disease?",
"opts": [
"Infectious bursal disease",
"Avian influenza",
"Infectious bronchitis",
"Avian leucosis"
]
},
{
"n": 28,
"stem": "What is often referred to as the \"queen of fodder grass,\" valued for its exceptional nutritional content and suitability as livestock fodder?",
"opts": [
"Hybrid napier",
"Rye grass",
"Alfalfa",
"Gautemala"
]
},
{
"n": 29,
"stem": "Intermediate host of Fasciola parasite is",
"opts": [
"Earthworm",
"Tick",
"Snail",
"Beetle"
]
},
{
"n": 30,
"stem": "The observable traits of an organism that is influenced by environment and genetics is",
"opts": [
"Genotype",
"Allele",
"Gene",
"Phenotype"
]
}
]"""
FIX = {10: {"opts": ["Trichuris spp.", "Strongyle group", "Strongyloides stercoralis", "Haemonchus contortus"]}}
KEY = {
    1: ("b", "Rumen microbes ferment cellulose."), 2: ("a", "BSE is caused by a prion."), 3: ("c", "Oxytocin causes milk let-down."), 4: ("c", "A mule = male donkey (jack) × mare."),
    5: ("d", "Dirofilaria immitis (spread by mosquitoes)."), 6: ("d", "Lumpy skin disease is not zoonotic."), 7: ("c", "Psittacosis (ornithosis)."),
    8: ("d", "Zebra striping of the large intestine is classic for BVD-mucosal disease (also rinderpest)."), 9: ("d", "Riboflavin (B2) deficiency."), 10: ("d", "Haemonchus contortus."),
    11: ("c", "Embryo transfer."), 12: ("b", "Storing (and concentrating) bile."), 13: ("c", "Farrowing."), 14: ("b", "Vitamin D."),
    15: ("d", "African swine fever and lumpy skin disease caused recent major outbreaks in Bhutan."), 16: ("c", "Thyroid hormones regulate metabolic rate."), 17: ("c", "Abomasum."),
    18: ("d", "These are classic signs of equine colic."), 19: ("d", "Tigroid heart (myocardial degeneration) in young animals with FMD."), 20: ("a", "Trichobezoar (hairball)."),
    21: ("a", "West Nile virus (also EEE/ WEE)."), 23: ("a", "The brachial (wing) vein."), 24: ("d", "Triclabendazole kills early and mature flukes."),
    25: ("b", "FMD serotypes: O, A, C, SAT 1-3, Asia 1 - no serotype B."), 26: ("a", "Button ulcers in the intestine are typical of classical swine fever."), 27: ("b", "Avian influenza."),
    }
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Chevon refers to the meat of", ["goat", "pig", "calf", "sheep"], "a", "Chevon = goat meat; mutton = sheep; pork = pig; veal = calf."),
    new_mcq(2, T, "Silage is preserved green fodder produced mainly by", ["anaerobic lactic acid fermentation", "sun drying", "aerobic composting", "freezing"], "a",
            "Well-compacted, sealed forage ferments anaerobically; lactic acid lowers pH and preserves it."),
    new_mcq(3, T, "The definitive host of the liver fluke Fasciola hepatica includes", ["cattle and sheep", "snails only", "mosquitoes", "earthworms"], "a",
            "Ruminants are definitive hosts; Lymnaea snails are intermediate hosts."),
    new_mcq(4, T, "Heritability of a trait measures", ["the proportion of phenotypic variation due to additive genetic differences", "the number of genes controlling a trait", "the effect of feed on growth", "the age at first calving"], "a",
            "High heritability traits respond well to selection."),
    saq(1, T, """You received a report of a cow that is acting very aggressively. Upon reaching the site, the cow was continuously bellowing, butting objects, and also salivating profusely. Upon interviewing, the owner informed you that other than the cow sustaining a dog bite a month ago, there were no significant event that has occurred.
a) What is the disease suspected? (1 mark)
b) What is the causative agent for this disease? (1 mark)
c) What is the best method to control this disease? (1 mark)
d) What would you advise to the owner of the farm? (1.5 marks)
e) Other than clinical signs and post-mortem findings, what laboratory test will you use to diagnose this disease? (1.5 marks)""",
        [("a) Rabies (furious form)", 1), ("b) Rabies virus - Lyssavirus, family Rhabdoviridae", 1), ("c) Vaccination of dogs (mass dog vaccination) with dog population management (and PEP for exposed animals/ people)", 1),
         ("d) Isolate the cow, avoid contact with saliva/ do not handle mouth, no milk/ meat use, report to veterinary authority, people exposed seek post-exposure prophylaxis, vaccinate other animals and dogs", 1.5),
         ("e) Fluorescent antibody test (FAT/ dFAT) on brain tissue (gold standard); also RT-PCR, rapid antigen test, histopathology (Negri bodies)", 1.5)],
        """a) Rabies (furious form) - aggression, bellowing, salivation and a history of dog bite a month earlier.
b) Rabies virus, a Lyssavirus of the family Rhabdoviridae.
c) Mass vaccination of dogs (the main reservoir) together with dog population management and responsible ownership; vaccinate livestock at risk and give post-exposure vaccination to bitten animals where appropriate.
d) Isolate and confine the cow safely; do not handle its mouth or touch saliva; do not use its milk or meat; report to the nearest veterinary authority; anyone exposed to saliva or bitten should immediately wash the wound and get post-exposure prophylaxis; vaccinate other animals and dogs on the farm; when the animal dies, submit the brain for testing and dispose of the carcass safely.
e) Direct fluorescent antibody test (dFAT) on brain tissue - the gold standard (also RT-PCR, rapid immunochromatographic tests and histopathology for Negri bodies).""", marks=6),
    saq(2, T, """Staining technique is one of the important preliminary steps in identifying pathogenic organisms.
a) Under the microscope, what color will you observe the bacteria if you stain them with methylene blue? (1 mark)
b) Write three differences between gram positive and gram-negative bacteria with examples each. (3 marks)
c) Which organisms the following technique relates to; name the most relevant one: (i) M'Fadyean reaction (ii) Ziehl-Neelsen stain (iii) Seller's stain (iv) Schaeffer-Fulton method. (2 marks)""",
        [("a) Blue", 1), ("b) Gram-positive: thick peptidoglycan, retain crystal violet (purple), no outer membrane, teichoic acids - e.g. Staphylococcus, Bacillus anthracis; Gram-negative: thin peptidoglycan with outer membrane/ LPS, decolourised and counterstained pink/ red - e.g. E. coli, Pasteurella, Brucella", 3),
         ("c) (i) Bacillus anthracis (capsule, polychrome methylene blue) (ii) Mycobacterium (TB, Johne's) (iii) rabies - Negri bodies (iv) bacterial endospores (Bacillus, Clostridium)", 2)],
        """a) Blue.
b) (1) Cell wall: Gram-positive bacteria have a thick peptidoglycan layer; Gram-negative have a thin layer plus an outer membrane with lipopolysaccharide (endotoxin). (2) Staining: Gram-positive retain crystal violet and appear purple; Gram-negative lose it on decolourisation and take the safranin counterstain, appearing pink/ red. (3) Gram-positive walls contain teichoic acids and are more sensitive to penicillin; Gram-negative are more resistant because of the outer membrane. Examples: Gram-positive - Staphylococcus aureus, Bacillus anthracis, Clostridium; Gram-negative - Escherichia coli, Pasteurella multocida, Brucella abortus.
c) (i) M'Fadyean reaction - Bacillus anthracis (capsule stained with polychrome methylene blue); (ii) Ziehl-Neelsen - Mycobacterium (tuberculosis, paratuberculosis); (iii) Seller's stain - rabies virus (Negri bodies in brain smears); (iv) Schaeffer-Fulton - bacterial endospores (Bacillus, Clostridium).""", marks=6),
    saq(3, T, """You were involved in an investigation of African swine fever outbreak in Sarpang. You have been asked to summarize the information and report to the Director of the Department of Livestock. Data: total population in the locality 35,000 (boars 20,000; sows 15,000); total pigs affected 2,000 (boars 200; sows 1,800); total deaths 23; daily cases since the outbreak started 50.
a) What is the incidence rate for this outbreak? (1.2 marks)
b) What is the mortality rate? (1.2 marks)
c) What is the morbidity rate? (1.2 marks)
d) What is the case fatality rate? (1.2 marks)
e) Do you think there is the differences in risk of getting ASF in sows and boars? Justify your statement. (1.2 marks)""",
        [("a) Cumulative incidence (attack rate) = 2,000/35,000 = 5.7% (daily incidence ≈ 50/35,000 ≈ 0.14% per day if daily cases used)", 1.2), ("b) Mortality = 23/35,000 = 0.066% (6.6 per 10,000)", 1.2), ("c) Morbidity = 2,000/35,000 = 5.7%", 1.2),
         ("d) CFR = 23/2,000 = 1.15%", 1.2), ("e) Yes - sows 1,800/15,000 = 12% vs boars 200/20,000 = 1%; relative risk 12; sows at much higher risk (management, contact, housing) - test significance", 1.2)],
        """a) Incidence (cumulative incidence/ attack rate) = new cases/ population at risk = 2,000/35,000 = 5.7% over the outbreak period (using the 50 daily cases, the daily incidence ≈ 50/35,000 = 0.14% per day).
b) Mortality rate = deaths/ population at risk = 23/35,000 = 0.066% (6.6 per 10,000 pigs).
c) Morbidity rate = sick animals/ population at risk = 2,000/35,000 = 5.7%.
d) Case fatality rate = deaths/ cases = 23/2,000 = 1.15%.
e) Yes. Attack rate in sows = 1,800/15,000 = 12%; in boars = 200/20,000 = 1%; relative risk = 12. Sows were about 12 times more likely to be affected - possibly due to differences in housing, contact, feeding or movement - which should be confirmed with a statistical test and investigation of risk factors.""", marks=6,
        issues=["Question wording is loose (incidence vs morbidity; 'daily cases' not defined): an expert should check the expected answers."]),
    saq(4, T, """Penicillin class of antibiotics are commonly used to treat infection with gram positive organisms.
a) Name two commonly used Penicillin class of antibiotics. (1.5 marks)
b) Describe the mode of action of Penicillin class of antibiotics. (3 marks)
c) Name two bacterial infection in livestock for which Penicillin class of antibiotic are indicated. (1.5 marks)""",
        [("a) Any two: benzylpenicillin (penicillin G - procaine/ benzathine), amoxicillin, ampicillin, cloxacillin", 1.5), ("b) Beta-lactam ring binds penicillin-binding proteins (transpeptidases), blocking peptidoglycan cross-linking in cell wall synthesis → weak wall, lysis of actively dividing bacteria; bactericidal; Gram-positive mainly; beta-lactamase resistance", 3),
         ("c) Any two: anthrax, blackleg (Clostridium chauvoei), mastitis (Streptococcus/ Staphylococcus), erysipelas in pigs, strangles, actinomycosis, leptospirosis, pneumonia", 1.5)],
        """a) Benzylpenicillin (penicillin G, as procaine or benzathine penicillin) and amoxicillin (also ampicillin, cloxacillin).
b) Penicillins are beta-lactam antibiotics. The beta-lactam ring binds to penicillin-binding proteins (transpeptidases) that cross-link peptidoglycan in the bacterial cell wall. Blocking cross-linking weakens the wall of growing bacteria, which then burst from osmotic pressure (bactericidal). They act mainly on Gram-positive bacteria (thick, exposed peptidoglycan); bacteria producing beta-lactamase destroy the ring and are resistant (hence clavulanate combinations).
c) Anthrax and blackleg (Clostridium chauvoei) in cattle (also streptococcal/ staphylococcal mastitis, swine erysipelas, strangles in horses).""", marks=6),
    dict(saq(5, T, """a) What is peste des petits ruminants (PPR)? (2 marks)
b) Describe its main clinical signs and the control measures. (4 marks)""",
        [("a) Highly contagious viral disease of goats and sheep (Morbillivirus, Paramyxoviridae), 'goat plague', targeted for global eradication by 2030", 2), ("b) Signs: high fever, nasal/ ocular discharge, erosive stomatitis, diarrhoea, pneumonia, high mortality; control: vaccination (live attenuated), movement control/ quarantine, isolation, disinfection, reporting, surveillance", 4)],
        """a) PPR ('goat plague') is a highly contagious viral disease of goats and sheep caused by a Morbillivirus (family Paramyxoviridae), related to rinderpest; WOAH and FAO aim to eradicate it globally by 2030.
b) Signs: sudden high fever, depression, watery then mucopurulent nasal and eye discharge, erosions and necrosis in the mouth with foul breath, severe diarrhoea, pneumonia with coughing, and high mortality especially in goats. Control: vaccination with the live attenuated PPR vaccine (lifelong immunity), quarantine of new animals, movement control during outbreaks, isolation of sick animals, cleaning and disinfection, prompt reporting and surveillance.""", marks=6), real=False, new=True),
    dict(saq(6, T, """a) Define withdrawal period of a veterinary drug. (2 marks)
b) Why is observing the withdrawal period important? Give two examples of how farmers can be helped to comply. (4 marks)""",
        [("a) Minimum time between the last dose of a drug and slaughter or use of milk/ eggs for human consumption, so residues fall below the maximum residue limit (MRL)", 2), ("b) Importance: food safety (residues, allergies e.g. penicillin), antimicrobial resistance, trade/ export standards, consumer trust; compliance: clear labelling/ advice, treatment records, marking treated animals, milk testing, awareness, regulation/ inspection", 4)],
        """a) The withdrawal period is the minimum time that must pass between the last dose of a drug given to an animal and the slaughter of that animal or the use of its milk or eggs for human food, so that drug residues fall below the maximum residue limit.
b) It protects consumers from harmful residues (e.g. allergic reactions to penicillin, toxicity), reduces the spread of antimicrobial resistance, and is needed to meet food safety and trade standards and to keep consumer trust. Helping farmers comply: veterinarians give clear written instructions and label withdrawal times on dispensed drugs; farmers keep treatment records and mark treated animals; milk from treated cows is discarded or tested before sale; awareness campaigns and inspections by the food safety authority (BFDA).""", marks=6), real=False, new=True),
]
C1 = """Question 1: Infectious Bursal Disease outbreak (clinical and epidemiological investigation)
In an established commercial poultry farm, about 45% of the layer birds died due to infectious disease outbreak. The outbreak was reported to the veterinary authority and investigation found the involvement of Infectious Bursal Disease (IBD). Answer the following in the investigation process:"""
C2 = """Question 2: Infectious Bursal Disease outbreak (laboratory investigation and control)
In an established commercial poultry farm, about 45% of the layer birds died due to infectious disease outbreak. The outbreak was reported to the veterinary authority and investigation found the involvement of Infectious Bursal Disease (IBD). Answer the following in the investigation process:"""
C3 = """Question 3: Caesarean section in a cow (procedure)
You are attending a case of dystocia in a cow. All other maneuvers have failed to remove the dead fetus and now you have decided to undertake a caesarean section."""
C4 = """Question 4: Caesarean section in a cow (indications, considerations, benefits and after-care)
You are attending a case of dystocia in a cow. All other maneuvers have failed to remove the dead fetus and now you have decided to undertake a caesarean section."""
Q += case("vet2023", 1, T, C1, items=[
    ("a. Describe the details of clinical investigation. The clinical investigation should include description on clinical signs and symptoms of sick bird, post-mortem findings from dead birds and any other clinical information.", 10,
     [("Clinical signs: sudden onset, depression, ruffled feathers, whitish watery diarrhoea, vent pecking, anorexia, trembling, dehydration, prostration, high mortality peaking 3-4 days then recovery; usually 3-6 weeks old (note layers' age)", 5), ("PM: bursa of Fabricius enlarged, oedematous, yellowish gelatinous exudate, haemorrhagic, later atrophied; haemorrhages in thigh/ breast muscles and proventriculus-gizzard junction; nephrosis/ swollen kidneys with urates", 5)],
     "Clinical signs: sudden onset in a flock (typically 3-6 weeks old), depression, ruffled feathers, anorexia, whitish watery diarrhoea with soiled vents, vent pecking, trembling, dehydration and prostration; mortality rises sharply for 3-4 days then declines (here up to 45% in very virulent IBD); survivors are immunosuppressed (poor vaccine responses, secondary infections). Post-mortem: dehydrated carcasses; bursa of Fabricius swollen, oedematous with yellowish gelatinous exudate, haemorrhagic or with caseous core in acute cases, atrophied later; haemorrhages in thigh and breast muscles and at the proventriculus-gizzard junction; swollen kidneys with urate deposits. Other clinical information: feed and water intake, production drop, age and strain of birds, treatment given."),
    ("b. Describe the details of epidemiological investigation, including: (i) farm location, residential population around the affected farm, records of other farms around the affected farm, number of birds in affected farm, numbers died, numbers at risk and source of stock; (ii) history of similar outbreak in the past, history of vaccination and any other epidemiological information.", 10,
     [("(i) Location (GPS, map), nearby farms/ backyard flocks and human settlements, flock size, deaths, numbers at risk by shed/ age, attack and mortality rates, source of chicks/ pullets (hatchery), feed and visitors, movement records", 5),
      ("(ii) Past outbreaks on farm/ area, vaccination history (vaccine type, strain, dose, timing vs maternal antibody, cold chain, route), biosecurity practices, timeline/ epidemic curve, possible source and spread, environmental factors", 5)],
     "(i) Record the farm location (GPS, map) and layout; the human population and other commercial and backyard poultry farms around it (within 1-10 km), with their status; number of birds by shed and age, number dead and sick, numbers at risk, attack and mortality rates; source of chicks/ pullets (hatchery, import), feed supplier, visitors, vehicles and egg-tray movements. (ii) History of IBD or other outbreaks on the farm and in the area; vaccination history - vaccine type (intermediate/ intermediate-plus), strain, batch, dose, route, age at vaccination relative to maternal antibodies, and cold chain; biosecurity practices (all-in all-out, disinfection, downtime); construct a timeline and epidemic curve, identify the likely source of introduction and routes of spread, and note other factors (immunosuppression, stress, weather)."),
])
Q += case("vet2023", 2, T, C2, items=[
    ("a. Describe the details of laboratory investigation, including: (i) sample collection - various samples; (ii) sample packing; (iii) sample transport; (iv) sample testing at laboratory - various tests; (v) test diagnosis and interpretation.", 10,
     [("Samples: bursa of Fabricius (fresh and in 10% formalin), spleen, kidney, sera (paired) from live birds, whole sick/ dead birds", 2), ("Packing and transport: triple packaging, leak-proof containers, labelled, chilled (2-8 °C, ice packs), formalin separate, submission form/ history, fast transport", 2.5),
      ("Tests: histopathology (lymphoid depletion of bursa), AGID, ELISA serology, virus isolation (embryonated eggs/ cell culture), RT-PCR and sequencing (vvIBDV strain)", 3), ("Interpretation: lesions + antigen/ RNA detection confirm IBD; serology vs vaccination titres, paired sera rise; differentiate from ND, coccidiosis, nephritis", 2.5)],
     "(i) Samples: several freshly dead and sick birds; bursa of Fabricius collected aseptically (fresh, chilled for virology/ PCR, and in 10% buffered formalin for histopathology), spleen and kidney; blood/ sera from live birds (acute and convalescent paired sera). (ii) Packing: triple packaging - leak-proof primary containers, absorbent material, secondary container, sturdy outer box; label each sample; formalin samples separate; include a submission form with history. (iii) Transport: keep fresh samples chilled at 2-8 °C with ice packs (frozen if delayed) and send quickly to the National Centre for Animal Health. (iv) Tests: histopathology (necrosis and lymphoid depletion of bursal follicles), agar gel immunodiffusion and ELISA for antibodies or antigen, virus isolation in embryonated eggs or cell culture, RT-PCR with sequencing to identify very virulent strains. (v) Interpretation: typical lesions plus detection of IBD virus antigen or RNA confirm the diagnosis; serology must be interpreted against vaccination history (rising titres in paired sera); rule out Newcastle disease, coccidiosis and nephropathogenic IB."),
    ("b. Describe in details the different control measures to control such outbreak including vaccination and farm biosecurity.", 10,
     [("Outbreak response: report, quarantine/ movement restriction, removal and safe disposal of dead birds (burial/ incineration), supportive treatment (electrolytes, vitamins), control secondary infections", 3), ("Vaccination: breeder vaccination for maternal antibodies, chick vaccination timing by maternal antibody (Deventer formula), intermediate-plus vaccines for vvIBD, proper cold chain/ administration via water", 3.5),
      ("Biosecurity: all-in all-out, thorough cleaning and disinfection (IBDV resistant - use iodophors/ formalin), downtime, restricted visitors, footbaths, rodent/ wild bird control, clean litter, source of healthy chicks, records", 3.5)],
     "Immediate measures: report to the veterinary authority; quarantine the farm and restrict movement of birds, eggs, equipment and people; collect and dispose of dead birds safely (deep burial or incineration); give supportive care (electrolytes, vitamins, easily digestible feed) and treat secondary bacterial infections; avoid stress. Vaccination: vaccinate parent breeders so chicks receive maternal antibodies; vaccinate chicks at the right age, calculated from maternal antibody levels (e.g. Deventer formula), with intermediate or intermediate-plus vaccines in areas with very virulent IBD, given correctly in drinking water with proper cold chain; record vaccinations. Biosecurity: all-in all-out management; complete cleaning and disinfection after depopulation using effective disinfectants (the virus is very resistant - iodophors, formaldehyde, glutaraldehyde), with downtime before restocking; fresh litter; restricted entry, farm clothing and footbaths; control rodents, wild birds and insects (litter beetles); buy chicks from reliable hatcheries; and keep good records and monitoring."),
])
Q += case("vet2023", 3, T, C3, items=[
    ("Describe the procedure for caesarean section in the cow. (Describe the procedure for standing left paralumbar celiotomy - marks will be provided for description of any other caesarean section method.)", 20,
     [("Preparation: restraint in standing position (crush), assess cow, clip and aseptic preparation of left flank, sedation if needed (xylazine low dose), antibiotics/ NSAIDs pre-op", 4), ("Anaesthesia: inverted L block or paravertebral (proximal T13-L2) block with lignocaine", 4),
      ("Incision: vertical skin incision ~30-40 cm mid-left paralumbar fossa, through external and internal oblique and transversus muscles and peritoneum; exteriorise uterine horn containing fetus; incise greater curvature avoiding caruncles; deliver fetus (dead fetus - care, possible fetotomy)", 6), ("Closure: remove loose membranes, uterine closure with absorbable suture (continuous inverting - Utrecht/ Cushing), lavage, oxytocin, close peritoneum and muscle layers, skin; aseptic technique throughout", 6)],
     "Preparation: restrain the cow standing in a crush; assess her condition (dehydration, shock) and give fluids if needed; clip and aseptically prepare the left flank from the last rib to the tuber coxae; give pre-operative antibiotics and NSAIDs; light sedation only if needed (low-dose xylazine, as it may cause recumbency). Anaesthesia: inverted-L line block or proximal paravertebral block of T13, L1 and L2 with 2% lignocaine. Surgery: make a vertical skin incision about 30-40 cm long in the middle of the left paralumbar fossa; incise the external and internal abdominal oblique and transversus abdominis muscles and the peritoneum; locate the gravid horn and exteriorise as much as possible (grasping a fetal limb), packing around with sterile drapes to limit contamination - especially important with a dead fetus; incise the uterus along the greater curvature away from caruncles and large vessels; deliver the fetus (with traction by an assistant; fetotomy may be needed for an emphysematous fetus); remove loose membranes but leave adherent placenta. Closure: close the uterus with absorbable suture (e.g. chromic catgut or polyglactin) in a continuous inverting pattern (Utrecht or Cushing), in two layers if contaminated; clean the uterus surface and return it; give oxytocin to contract the uterus; close the peritoneum and transversus together, then the oblique muscles in layers, and the skin with non-absorbable suture (Ford interlocking)."),
])
Q += case("vet2023", 4, T, C4, items=[
    ("Describe (i) the indications (5), (ii) considerations (5) and (iii) potential benefits (5) of performing a caesarean section in a cow due to dystocia; and (iv) provide insights into post-operative care, possible complications and the overall significance of C-section as a lifesaving measure in bovine obstetrics (5).", 20,
     [("(i) Indications: fetomaternal disproportion/ oversized calf, uncorrectable malposture/ malposition, uterine torsion not corrected, incomplete cervical dilation, fetal monsters, emphysematous dead fetus where fetotomy not possible, pelvic abnormalities", 5),
      ("(ii) Considerations: cow's condition (shock, dehydration, toxaemia), fetus alive/ dead/ emphysematous, choice of approach (left flank standing, right flank, ventral midline), anaesthesia, asepsis, facilities and assistance, economics/ owner consent, prognosis", 5),
      ("(iii) Benefits: saves cow (and calf if alive), less trauma than prolonged traction/ fetotomy, preserves future fertility and milk production, economic value, quick resolution", 5), ("(iv) Post-op: antibiotics 3-5 days, NSAIDs, oxytocin, fluids, monitor temperature/ appetite/ wound, remove skin sutures 10-14 days; complications: peritonitis, wound infection/ dehiscence, retained placenta, metritis, adhesions, reduced fertility; significance - lifesaving, welfare, economic", 5)],
     "(i) Indications: fetomaternal disproportion (oversized calf, small pelvis in heifers); malpresentation, posture or position that cannot be corrected by manipulation; uterine torsion not corrected by rolling or manual detorsion; incomplete dilation of the cervix; fetal monsters (e.g. schistosomus reflexus); dead or emphysematous fetus when fetotomy is not possible or would injure the cow; pelvic fractures or deformities. (ii) Considerations: the cow's general condition (shock, dehydration, toxaemia, recumbency) and need for stabilisation; whether the fetus is alive, dead or emphysematous (higher contamination risk); choice of approach - left flank standing (most common), right flank, ventral or paramedian in recumbency; anaesthesia and restraint; aseptic conditions, assistants and equipment; owner consent and economics; prognosis. (iii) Benefits: saves the life of the cow and of the calf if alive; avoids prolonged forced traction or fetotomy that injure the birth canal; preserves future fertility and milk production; is quick and predictable in skilled hands and economically worthwhile. (iv) Post-operative care: systemic antibiotics for 3-5 days, NSAIDs for pain, oxytocin to aid involution and placental expulsion, fluids if needed; monitor temperature, appetite, rumination, milk yield and the wound; remove skin sutures after 10-14 days. Complications: peritonitis, wound infection or dehiscence, retained placenta, metritis, adhesions and reduced fertility, and death in toxaemic cows. Significance: a caesarean section is a lifesaving, welfare-improving procedure that turns a hopeless dystocia into a good outcome for the cow, the calf and the farmer."),
])
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (answer any five)", "type": "short_answer", "count": 6, "marks_each": 6, "answer_any": 5},
    {"title": "Section B: Long answer questions (answer any TWO)", "type": "passage", "count": 4, "marks_each": 20, "answer_any": 2},
]
