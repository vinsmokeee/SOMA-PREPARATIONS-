"""ME Technical Paper III (Subject Specialisation Paper), Veterinary Science, BCSE 2013 (exam held 14 October 2013) - real
paper (PDF sent by the founder). Re-laid to the 2025 layout (the latest): 30 MCQs; Part II any 5 of 6 short answers x 6;
Section B any 2 of 4 long questions x 20. The 2013 paper had 30 MCQs, four short answers x 5 (five parts x 1, or 2+1+1+1,
or 1+1+1+2) and two 50-mark cases (Case 1: foot and mouth disease in Bhutan; Case 2: dystocia in a Jersey heifer).
MCQs - repeats of questions already live for Veterinary Science (recorded as 2013 appearances, NOT loaded and NOT padded):
MCQ 1 (not a serotype of FMD virus = 2023 MCQ 25), 4 (rabies sample = brain in 50% glycerol saline; live MCQs ask the brain
sample (2022) and its 50% glycerol preservative (2020)), 9 (hydatid cyst - Echinococcus granulosus = 2025 'causative agent of
hydatidosis'), 11 (nucleated red cells - chicken = 2025 MCQ), 26 (sharp object lodged in the reticulum = 2020 MCQ on the
organs involved in traumatic reticulopericarditis, answer reticulum-diaphragm-heart), 29 (drug of choice for demodectic mange
= 2022 'drug of choice in the treatment of mange in dog', ivermectin).
Kept although similar: MCQ 12 (atropine for organophosphorus poisoning) - the only similar live item is a NEW question Claude
wrote (2021 N2), so the real RCSC item is kept; MCQ 21 (agent of strangles) - live items ask the disease name (2020 MCQ) and
diagnosis plus treatment of a strangles case (2022 SAQ 4); MCQ 27 (vincristine is used to treat tumours) - the live 2022 MCQ
asks the drug of choice for canine TVT; MCQ 13 (H7N9) - the live 2015 MCQ compares H5N1 and H7N9 pathogenicity; MCQ 14
(vCJD - BSE) - the live MCQ asks the agent of BSE.
Replaced (marked new): MCQ 16 (best time to inseminate a Holstein Friesian cow - '12-24 h' and 'within 12 h after onset of
oestrus' are both given as correct in current guides), 19 (fodder species - tall fescue is a fodder grass, but Quercus
dilatata (Q. floribunda, moru oak) is also a well-known lopped fodder tree in the Himalaya, so two options are right),
23 (metabolic acidosis from grains, fruits, root crops - 'all of the above' is not a clean answer; replaced in 2015 too),
24 (brownish-yellow radiograph - textbooks give both poor fixing and poor washing as the cause). 20 real MCQs + 4 new load.
MCQ tidy-ups: 13 'emerged recently' -> 'emerged in China in 2013' (by October 2013 WHO had reported about 45 deaths from
H7N9, so 'over 40' holds); 17 '??' -> '?'; 18 'Escherechia' -> 'Escherichia'; 21 'necroforum' -> 'necrophorum' and stem
reworded as a question; 27 'Drug such as vincrystine' -> 'A drug such as vincristine'.
Short answers: re-marked 5 -> 6. SAQ 1 (sudden death, bloated carcass, blood from orifices - anthrax; a 1, b 1 -> 1.5, c 1,
d 1 -> 1.5, e 1), SAQ 2 (Apso puppy with bloody diarrhoea - parvovirus; a 1, b 1, c 1 -> 1.5, d 1 -> 1.5, e 1), SAQ 3
(retained placenta; a 2, b 1 -> 1.5, c 1 -> 1.5, d 1). SAQ 4 (rabid dog): part c (sample to send to the laboratory when the
dog dies) repeats 2018 SAQ 3 a (sample for laboratory confirmation of rabies) - left out (recorded); parts a (1 -> 2), b
(1 -> 2) and d (2, now c) load. SAQ 3 (retained placenta) kept: the live 2018 Section B question asks the complete
process of treating retained placenta, not the consequences, prevention or a traditional Bhutanese method. Two new short
answers (lumpy skin disease, neonatal calf diarrhoea; marked new) added for the six-question layout, so 6 short answers load.
Section B (50 + 50 -> 20-mark long questions): Case 1 (FMD, 5 x 10): (i) serotypes worldwide and in Bhutan repeats 2022
Question 3 part 1 (serotypes globally and in Bhutan); (iii) vaccination schedule and dosage for different species repeats
the live 2015 Question 4 part 1 (FMD vaccination schedule with the trivalent oil-adjuvant vaccine) and the 2022 part on the
principles of an FMD vaccination programme (and the doses per species are label-specific); (v) laboratory procedure with
sample collection and transport repeats 2022 Question 2 part 2 (samples, preservatives and laboratory tests) - all three
recorded, not loaded. (ii) modes of transmission and (iv) control measures on an outbreak farm (10 + 10, marks kept) form
Question 1. The cattle figure printed '34, 2927 heads' is read as 342,927. Case 2 (dystocia, 10 + 5 + 10 + 15 + 10): (iv)
caesarean procedure with muscle layers and sutures repeats 2023 Question 3 (procedure for caesarean section in the cow) and
(v) post-operative treatment and advice repeats 2023 Question 4 part (iv) (post-operative care) - recorded, not loaded (the
same choice as for the 2022 paper). (i) causes of dystocia, (ii) non-surgical and surgical options and (iii) fetotomy
(10 + 5 + 10 = 25) form Question 2, re-marked 8 + 4 + 8 = 20. So 2 long questions load (not padded).
No figures in this paper.
Web checks: H7N9 deaths in 2013 - WHO, Human infection with avian influenza A(H7N9) virus - update (October 2013),
https://www.who.int/emergencies/disease-outbreak-news ; Quercus floribunda (Q. dilatata) as a fodder tree - e.g. Singh &
Todaria, fodder trees of the Garhwal Himalaya (standard reference); traditional Bhutanese method for retained placenta could
NOT be confirmed on the web (search found only Indian ethnoveterinary surveys, e.g. https://epubs.icar.org.in/index.php/IJVASR/article/view/126485).
To check by an expert: SAQ 3 d (traditional Bhutanese method - not confirmed, FLAGGED), SAQ 4 c (Bhutan's dog rabies
vaccination schedule), drug doses in the short answers and long questions (standard textbook doses).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1"
GROUP_TAG = "vet2013"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "veterinary-science"
ADDS_TO_PAPER = True  # 2025 is the latest Veterinary Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Veterinary Science"

MCQ = r"""[
{"n": 1, "stem": "Which of the following is not a serotype of Foot and Mouth Disease virus?", "opts": ["Type \"A\"", "Type \"B\"", "Type \"C\"", "Type \"O\""]},
{"n": 2, "stem": "Which of the following is the most likely intermediate host for Dipylidium caninum in dogs and cats?", "opts": ["Fleas", "Flies", "Lice", "Rodents"]},
{"n": 3, "stem": "Which of the following diseases of sheep is caused by Corynebacterium pseudotuberculosis?", "opts": ["Tuberculosis", "Caseous lymphadenitis", "Ulcerative dermatosis", "Bluetongue"]},
{"n": 4, "stem": "Which of these is the most appropriate sample for laboratory confirmation of rabies?", "opts": ["Saliva in viral transport medium", "Culture swab in transport media", "Tissue in 10% formaldehyde", "Brain tissue in 50% glycerol saline"]},
{"n": 5, "stem": "Which of the following is normally present in samples of plasma but not in serum from a healthy domestic animal?", "opts": ["Albumin", "Creatinine", "Fibrinogen", "Sodium"]},
{"n": 6, "stem": "Which of the following inflammatory cells is most predominant in purulent inflammation?", "opts": ["Neutrophil", "Eosinophil", "Monocyte", "Lymphocyte"]},
{"n": 7, "stem": "At which of the following times are heifers most likely to ovulate?", "opts": ["Approximately 12 hours after the end of estrus", "At the beginning of estrus", "During the middle of metestrus", "During the middle of estrus"]},
{"n": 8, "stem": "Which of the following animal diseases is notifiable in Bhutan?", "opts": ["Crimean-Congo hemorrhagic fever", "Foot and Mouth disease", "Marburg hemorrhagic fever", "Eastern equine encephalitis"]},
{"n": 9, "stem": "In which of the following parasites is a hydatid cyst found in the peritoneal cavity of the intermediate host?", "opts": ["Echinococcus granulosus", "Monezia expansa", "Taenia solium", "Taenia taeniaeformis"]},
{"n": 10, "stem": "Which of the following is the most appropriate preservative for Avian Influenza samples for reverse transcriptase polymerase chain reaction diagnosis?", "opts": ["10% Formaldehyde", "20% Citrate-phosphate-dextrose", "Viral transport medium containing antibiotics", "50% saline buffer"]},
{"n": 11, "stem": "The majority of red blood cells in peripheral blood are nucleated in which of the following species?", "opts": ["Cow", "Dog", "Chicken", "Llama"]},
{"n": 12, "stem": "What would be the most appropriate treatment for organophosphorus toxicity in a calf?", "opts": ["Copper sulfate", "Aluminum sulfate", "Atropine sulfate", "Vitamin D"]},
{"n": 13, "stem": "Which of the following bird flu strains emerged in China in 2013, killing over 40 people?", "opts": ["H5N1", "H5N9", "H7N1", "H7N9"]},
{"n": 14, "stem": "Variant Creutzfeldt-Jakob disease in humans has been associated with which of the following diseases in animals?", "opts": ["Eastern equine encephalomyelitis", "Rabies encephalitis", "Bovine spongiform encephalopathy", "West Nile viral encephalitis"]},
{"n": 15, "stem": "A mature dog has loss of innervation to the right limb after being hit by a car. Which of the following changes is most likely to occur in the muscle mass of this limb?", "opts": ["Atrophy", "Dysplasia", "Hypoplasia", "Aplasia"]},
{"n": 16, "stem": "When is the most appropriate time for insemination of a Holstein Frisian cow?", "opts": ["24- 36 hours after onset of estrus", "12- 24 hours after onset of estrus", "36- 48 hours after onset of estrus", "Within 12 hours after onset of estrus"]},
{"n": 17, "stem": "A cat develops a large palpable mass at the site of a subcutaneous vaccine injection administered one year ago. Which of the following is the most likely diagnosis?", "opts": ["Melanoma", "Lymphoma", "Fibrosarcoma", "Hemangiopericytoma"]},
{"n": 18, "stem": "About a fourth of a herd of 500 cattle have an ocular discharge and are bellowing as if they are in pain. Physical examination of one of the affected animals shows inflammation of the conjunctivae and an opaque ocular discharge. Blepharospasm occurs during examination. Bacterial culture indicates a short, gram-negative organism. Which is the most likely causal organism?", "opts": ["Pasteurella multocida", "Escherichia coli", "Klebsiella pneumoniae", "Moraxella bovis"]},
{"n": 19, "stem": "Which of the following is a fodder species?", "opts": ["Pinus roxburghii", "Tall fescue", "Quercus dilatata", "Lantana pastazensis"]},
{"n": 20, "stem": "Which of the following terms most appropriately describes the effects of saprophytic bacteria on necrotic tissue?", "opts": ["Abscesses", "Gangrene", "Infarcts", "Fibrosis"]},
{"n": 21, "stem": "What is the causative agent of strangles in horses?", "opts": ["Pasteurella caballi", "Streptococcus equi", "Burkholderia mallei", "Fusobacterium necrophorum"]},
{"n": 22, "stem": "Which of the following is an adsorbent commonly given orally as an antidote in the treatment of a wide variety of poisonings in animals?", "opts": ["Copper sulfate", "Poloxalene", "Activated charcoal", "Zinc oxide"]},
{"n": 23, "stem": "Metabolic acidosis results from the excessive ingestion of:", "opts": ["Starch-rich grains", "Fruits", "Root crops", "All of the above"]},
{"n": 24, "stem": "A radiographic film appears brownish yellow. Which of the following procedures was not performed properly?", "opts": ["Developing", "Drying", "Fixing", "Washing"]},
{"n": 25, "stem": "Hematemesis refers to:", "opts": ["Black \"tarry\" faeces", "Pale mucous membranes", "Muscle wasting", "Vomiting of blood"]},
{"n": 26, "stem": "In cattle, pericarditis may be caused by a sharp object penetrating the diaphragm. The object is most commonly located in which of the following organs?", "opts": ["Rumen", "Reticulum", "Omasum", "Abomasum"]},
{"n": 27, "stem": "A drug such as vincristine sulfate is commonly used in dogs to treat:", "opts": ["Lameness", "Tumours", "Seizures", "Skin disease"]},
{"n": 28, "stem": "Which of the following features characterizes the kidneys of an adult cow?", "opts": ["The left kidney is attached to the liver", "They have smooth surfaces", "The right kidney can be palpated rectally", "The left kidney is more caudally located than the right kidney"]},
{"n": 29, "stem": "A drug of choice for treatment of demodectic mange in dog is:", "opts": ["Betadine ointment", "Ivermectin", "Penicillin-G", "Sodium salicylate"]},
{"n": 30, "stem": "Orientia tsutsugamushi is a Gram-negative intracellular parasite of family Rickettsiaceae that causes:", "opts": ["Heart water", "Marburg hemorrhagic fever", "Scrub typhus", "Sinus bradycardia"]}
]"""

KEY = {
    2: ("a", "Dog and cat fleas (Ctenocephalides) swallow the eggs; the animal is infected by swallowing an infected flea while grooming (the chewing louse Trichodectes is a less common host)."),
    3: ("b", "Corynebacterium pseudotuberculosis causes caseous lymphadenitis - abscesses with cheesy pus in the lymph nodes of sheep and goats."),
    5: ("c", "Fibrinogen is used up when blood clots, so it is present in plasma (anticoagulated blood) but not in serum."),
    6: ("a", "Pus is made mainly of living and dead neutrophils; purulent (suppurative) inflammation is neutrophil-rich."),
    7: ("a", "The cow is the exception among domestic animals: she ovulates after standing heat ends, about 10-12 hours after the end of oestrus (in metoestrus)."),
    8: ("b", "FMD is endemic in Bhutan and is a notifiable disease; the other three are exotic diseases not on the animal disease list."),
    10: ("c", "RT-PCR needs intact viral RNA: swabs go in viral transport medium with antibiotics, kept cold; formalin damages the RNA."),
    12: ("c", "Atropine sulphate blocks the muscarinic effects of the excess acetylcholine caused by organophosphate inhibition of cholinesterase."),
    13: ("d", "Influenza A(H7N9) first infected people in China in early 2013; by October 2013 WHO had reported about 45 deaths."),
    14: ("c", "Variant CJD is the human prion disease linked to eating products from cattle with bovine spongiform encephalopathy."),
    15: ("a", "Loss of nerve supply causes denervation atrophy - shrinking of muscle fibres that had grown normally (hypoplasia/ aplasia are developmental)."),
    17: ("c", "Feline injection-site sarcoma, most often a fibrosarcoma, can develop months to years after a subcutaneous vaccine."),
    18: ("d", "Infectious bovine keratoconjunctivitis (pinkeye) is caused by Moraxella bovis, a short Gram-negative rod; signs are tearing, blepharospasm and corneal opacity."),
    20: ("b", "Gangrene is necrotic tissue invaded by saprophytic (putrefactive) bacteria - wet gangrene."),
    21: ("b", "Strangles is caused by Streptococcus equi subsp. equi; Burkholderia mallei causes glanders."),
    22: ("c", "Activated charcoal adsorbs many poisons in the gut and stops their absorption; it is the standard non-specific oral antidote."),
    25: ("d", "Haematemesis is vomiting of blood; black tarry faeces is melaena."),
    27: ("b", "Vincristine is an antineoplastic (vinca alkaloid) drug; in dogs it is mainly used for tumours such as transmissible venereal tumour and lymphoma."),
    28: ("d", "The left kidney of the cow is pushed by the rumen to the right of the midline and lies more caudally (lumbar 2-5) than the right (last rib to L2-3); it is the one usually felt per rectum, and bovine kidneys are lobulated."),
    30: ("c", "Orientia tsutsugamushi causes scrub typhus, spread by larval trombiculid mites (chiggers); heartwater is Ehrlichia ruminantium."),
}
T = TOPIC
saq6 = lambda *a, **k: saq(*a, marks=6, **k)
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "The average length of the oestrous cycle in the cow is about", ["21 days", "7 days", "14 days", "35 days"], "a",
            "The bovine oestrous cycle averages 21 days (range 18-24); a cow not conceiving returns to heat about three weeks after service."),
    new_mcq(2, T, "Which of the following is a leguminous fodder crop?", ["Lucerne (Medicago sativa)", "Oats (Avena sativa)", "Maize (Zea mays)", "Napier grass (Pennisetum purpureum)"], "a",
            "Lucerne (alfalfa) is a perennial legume rich in protein that fixes nitrogen; oats, maize and Napier are grasses (cereals)."),
    new_mcq(3, T, "Ketosis (acetonaemia) in dairy cows is most common", ["in the first weeks of lactation", "in the dry period", "in late pregnancy only", "in calves before weaning"], "a",
            "In early lactation milk yield rises faster than feed intake, so the cow is in negative energy balance and mobilises fat, producing ketone bodies."),
    new_mcq(4, T, "In manual processing of an X-ray film, the step that removes the unexposed silver halide crystals and makes the image permanent is", ["Fixing", "Developing", "Rinsing", "Drying"], "a",
            "The developer turns exposed silver halide into black metallic silver; the fixer (sodium or ammonium thiosulphate) dissolves the unexposed silver halide and hardens the emulsion."),
]
Q += [
    saq6(1, T, """You receive a call from a farmer who owns a herd of 15 dairy cows and 10 male and female calves. On arrival, you find one of the adult cows had died. On closer examination, you find the carcass is bloated and there is oozing of blood from the natural orifices. You ask the history of the onset of the disease and the farmer tells you that the cow died suddenly. You examine the remaining herd for clues and you do not find any clinical symptoms.
a) What is your tentative diagnosis at this stage? (1 mark)
b) Would you recommend post-mortem examination and why? (1.5 marks)
c) What is your recommendation on disposal of carcass? (1 mark)
d) What would be your recommendation to protect the exposed animals in the herd? (1.5 marks)
e) What would be your recommendation to protect animals in the neighbouring herd? (1 mark)""",
        [("a) Anthrax (Bacillus anthracis): sudden death, rapid bloating, dark unclotted blood from natural orifices, no rigor mortis", 1),
         ("b) No - do not open the carcass: air makes the bacilli form spores that survive in soil for decades, and there is a high risk of human infection; instead take a peripheral blood smear/ swab (ear tip or tail vein) aseptically for polychrome methylene blue (M'Fadyean) staining, culture or PCR", 1.5),
         ("c) Do not open, skin, sell or eat; plug the orifices with cotton soaked in disinfectant; burn on the spot or bury at least 2 m deep with quicklime, away from water; disinfect the site, soil, bedding and equipment (10% formalin, 5% caustic soda); restrict access", 1),
         ("d) Isolate and watch the herd (daily temperature); treat febrile animals with penicillin or oxytetracycline; vaccinate all in-contact animals with live spore (Sterne) vaccine, not within about a week of antibiotics; quarantine the farm (about 20 days after the last case), no movement, sale of milk or meat; notify the authorities", 1.5),
         ("e) Ring vaccination of animals in the surrounding villages and then yearly vaccination in the area; movement control, report sudden deaths, do not graze the contaminated area, farmer awareness (do not open or eat dead animals; zoonosis)", 1)],
        """a) Anthrax, caused by Bacillus anthracis. The peracute course (sudden death with no earlier signs), rapid bloating, and dark tarry blood that does not clot oozing from the nose, mouth, anus and vulva are typical; rigor mortis is often absent.
b) No. A carcass suspected of anthrax must not be opened. When the carcass is opened and the bacilli meet air they form spores that can survive in the soil for decades and start new outbreaks, and the person doing the post-mortem may get anthrax. Instead, collect blood aseptically from a peripheral vein (ear tip or tail) on a swab and make thin smears; staining with polychrome methylene blue shows square-ended bacilli with a pink capsule (M'Fadyean reaction). Culture or PCR at the laboratory confirms the diagnosis.
c) Do not open, skin or move the carcass, and do not let anyone sell or eat the meat or use the hide. Plug the natural openings with cotton wool soaked in disinfectant and cover the carcass. Burn it on the spot or bury it at least 2 m deep, covered with quicklime, away from water sources. Disinfect the place where the animal died, the soil surface, bedding, dung and equipment (10% formalin or 5% sodium hydroxide) and fence off the area.
d) Separate the herd from the site, take the temperature of every animal daily and treat any feverish animal at once with penicillin or oxytetracycline. Vaccinate all in-contact animals with the live spore (Sterne strain) vaccine; because antibiotics kill the vaccine strain, vaccinate about a week after antibiotic treatment ends. Quarantine the farm - no movement or sale of animals, milk or meat - until about 20 days after the last case, and notify the livestock authorities, as anthrax is a notifiable zoonosis.
e) Carry out ring vaccination of cattle and other livestock in the neighbouring herds and villages, followed by yearly vaccination in the area. Control animal movement, ask farmers to report any sudden death at once, keep animals off the contaminated area, and teach the community never to open, skin or eat animals that die suddenly and to seek medical help if they were exposed."""),
    saq6(2, T, """A two months old Apso puppy is presented to you with a history of inappetence, vomiting and diarrhoea. On physical examination, you notice that the pup has a blood-stained perineum and foul smell. The pup appears very weak and dehydrated. The owner also has two other pups that have shown no sign of illness yet.
a) What is your tentative diagnosis at this stage? (1 mark)
b) What sample would you refer to laboratory to confirm your diagnosis? (1 mark)
c) Describe your treatment regime for this sick pup. (1.5 marks)
d) How would you advise the owner on caring for the sick pup as well as the other two healthy pups? (1.5 marks)
e) How would you prevent such incidences in young puppies? (1 mark)""",
        [("a) Canine parvovirus (CPV-2) haemorrhagic gastroenteritis", 1),
         ("b) Fresh faeces or a rectal swab for CPV antigen test (rapid immunochromatographic/ ELISA) or PCR; blood (EDTA) for a blood count - leucopenia supports the diagnosis", 1),
         ("c) Supportive: IV fluids (Ringer's lactate with potassium and dextrose), antiemetic (maropitant/ metoclopramide/ ondansetron), broad-spectrum IV antibiotics (e.g. ampicillin or amoxicillin-clavulanate +/- metronidazole), early small feeds once vomiting stops, warmth, monitoring of glucose, electrolytes and hydration", 1.5),
         ("d) Isolate the sick pup with its own bowls and bedding; disinfect with sodium hypochlorite (bleach) - the virus survives months; wash hands and change clothes; keep the healthy pups apart, watch appetite, vomiting, diarrhoea and temperature and bring them early; complete the sick pup's treatment", 1.5),
         ("e) Vaccinate the bitch before breeding; puppy vaccination (CPV in DHPP) from 6-8 weeks every 3-4 weeks until 16 weeks, booster at 1 year; keep pups away from unvaccinated dogs and public places until vaccinated; hygiene; deworming and good nutrition", 1)],
        """a) Canine parvovirus enteritis (canine parvovirus type 2). A young, unvaccinated puppy with loss of appetite, vomiting and foul-smelling bloody diarrhoea, weakness and dehydration fits parvovirus, which destroys the dividing cells of the intestinal crypts and bone marrow.
b) A fresh faecal sample (or rectal swab) for detection of parvovirus antigen by a rapid immunochromatographic or ELISA test, or PCR at the laboratory. A blood sample in EDTA for a complete blood count is useful: a low white cell count (leucopenia) supports the diagnosis.
c) Treatment is supportive, as there is no specific antiviral drug: correct dehydration with intravenous fluids (Ringer's lactate with added potassium and dextrose); stop vomiting with an antiemetic (maropitant 1 mg/kg SC once daily, or metoclopramide or ondansetron); give broad-spectrum injectable antibiotics against bacteria crossing the damaged gut (ampicillin or amoxicillin-clavulanate, with metronidazole if needed); give small, easily digested meals as soon as vomiting stops; keep the pup warm and monitor blood glucose, electrolytes and hydration; plasma may be given in severe cases.
d) Keep the sick pup isolated in a warm place with its own bowls, bedding and handler, and finish the full course of treatment. The virus survives for months in the environment and resists many disinfectants, so clean floors, bowls and bedding with diluted household bleach (sodium hypochlorite) and wash hands and change clothes after handling the sick pup. Keep the two healthy pups apart, feed them well, watch their appetite, vomiting, stool and temperature, and bring them at once if any sign appears; vaccinate them when the veterinarian advises.
e) Vaccinate the mother before breeding so that the pups get antibodies through colostrum; vaccinate puppies with a modified live parvovirus vaccine (usually combined DHPP) at 6-8 weeks, then every 3-4 weeks until about 16 weeks of age, with a booster at one year; keep puppies away from unvaccinated dogs, dog faeces and public places until fully vaccinated; keep kennels clean; and deworm and feed pups well."""),
    saq6(3, T, """A case of retention of placenta in a first lactation cow has been presented to you. On inquiring the history of the animal, you are informed that the cow has delivered two days before. You notice the placenta is rotten and smells awful.
a) What is your first line of action in an attempt to cure the animal? (2 marks)
b) What would be the consequence of not treating this animal? (1.5 marks)
c) How would you prevent retention of placenta in dairy cattle? (1.5 marks)
d) Mention at least one traditional method of removing retained placenta practised by Bhutanese farmers. (1 mark)""",
        [("a) Examine the cow (temperature, toxaemia, appetite); hygiene (tie tail, wash perineum); no forceful manual removal - only gentle traction if loose, cut hanging parts; systemic antibiotic (oxytetracycline, penicillin-streptomycin or ceftiofur) because the membranes are putrid; NSAID (flunixin/ meloxicam), fluids, calcium if needed; oxytocin/ PGF2alpha to help uterine contraction; monitor", 2),
         ("b) Acute (puerperal) metritis, toxaemia/ septicaemia and possible death; delayed uterine involution, chronic endometritis/ pyometra, repeat breeding/ infertility, low milk yield, weight loss, economic loss", 1.5),
         ("c) Balanced transition diet with selenium, vitamin E and vitamin A; prevent milk fever (calcium balance); correct body condition; clean, dry calving area, correct help at calving, avoid stress; control brucellosis and other abortion diseases; exercise; records", 1.5),
         ("d) Practices reported by farmers include tying a small weight (e.g. a stone or old shoe) to the hanging membranes and feeding local herbal/ plant preparations; accept any reasonable practice described (FLAGGED: no Bhutan source found)", 1)],
        """a) First examine the cow: temperature, pulse, appetite, rumen movement and signs of toxaemia, and the vaginal discharge. Tie the tail and wash the perineum. Forceful manual removal is not recommended because it tears the caruncles, pushes infection deeper and lowers fertility; remove the membranes only if they are already loose and come away with gentle traction, otherwise cut off the hanging part. Because the membranes are rotten and putrid, start systemic antibiotics (for example oxytetracycline 10 mg/kg IV or IM daily, penicillin-streptomycin, or ceftiofur) for 3-5 days, give an anti-inflammatory such as flunixin meglumine or meloxicam, fluids and calcium if the cow is weak or hypocalcaemic, and oxytocin or PGF2alpha to help the uterus contract. Follow up daily until the membranes are expelled and observe withdrawal periods for milk.
b) Without treatment the putrefying membranes cause acute puerperal metritis with toxaemia and septicaemia, which can kill the cow. Cows that survive have delayed uterine involution, chronic endometritis or pyometra, repeat breeding and longer calving intervals or infertility, together with low milk yield and loss of body condition, so the farmer suffers economic loss.
c) Feed a balanced diet in the dry and transition period with enough selenium, vitamin E and vitamin A, and correct calcium and phosphorus balance to prevent milk fever; keep the cow at the right body condition; provide a clean, dry calving area and correct, hygienic assistance at calving; reduce stress and allow exercise; control brucellosis and other causes of abortion; and keep calving records.
d) Bhutanese farmers have used traditional methods such as tying a small weight (a stone or an old shoe) to the hanging membranes so that they pull away slowly, and feeding local herbal or plant preparations to help expulsion. (Any reasonable traditional practice should be accepted.)""",
        issues=["d) The traditional Bhutanese method could not be confirmed from a Bhutan source: an expert should check or add the practices used in Bhutan."]),
    saq6(4, T, """A caretaker presents you with a sick dog which has drooling saliva, a tucked tail and shows abnormal behaviour. A rapid test conducted using an immunochromatographic test card on saliva gives a positive result for rabies.
a) How will you deal with the sick animal? (2 marks)
b) What will you advise the caretaker of the sick animal? (2 marks)
c) What is the vaccination schedule for rabies in dogs? (2 marks)""",
        [("a) Treat as rabid: no treatment; handle only with gloves and protective clothing, avoid bites and saliva; confine securely in an isolation cage (or humane euthanasia); keep until death, then send the head/ brain for confirmation; burn or deep-bury the carcass; disinfect; notify the livestock authority; trace and deal with in-contact animals (vaccinate/ quarantine/ observe)", 2),
         ("b) Any bite, scratch or saliva on wounds or mucosa: wash with soap and running water for 15 minutes, antiseptic, go to the hospital at once for post-exposure prophylaxis (vaccine +/- immunoglobulin); do not handle the dog; list other people and animals exposed; other pets to be vaccinated/ observed; do not eat products of in-contact animals that fall ill; pre-exposure vaccination for caretakers", 2),
         ("c) Inactivated vaccine (1 ml SC/ IM): first dose at about 3 months of age (repeat at 3 months if given earlier), booster 1 year later, then yearly (or every 3 years as the label and national programme allow); vaccinate before 3 months in high-risk areas with a repeat dose", 2)],
        """a) The dog must be treated as rabid; there is no treatment. Handle it only with thick gloves, protective clothing and a catching pole, avoiding bites and contact with saliva. Confine it securely in an isolation cage with food and water, where no person or animal can reach it, and keep it under observation until it dies (or euthanase it humanely, as the rapid test is positive). After death, send the head or brain to the laboratory for confirmation, then burn or deeply bury the carcass and disinfect the cage. Report the case to the livestock authority and trace other dogs and livestock the dog may have bitten, so that they can be vaccinated and confined or observed.
b) Advise the caretaker that rabies kills people once signs appear but is preventable. If he or anyone else has been bitten or scratched, or saliva has touched a wound or the eyes or mouth, they must wash the area at once with soap and running water for 15 minutes, apply an antiseptic and go to the nearest hospital the same day for post-exposure vaccination (with immunoglobulin for severe exposures). He should not handle the dog any more, should list all people and animals that had contact with it, keep other pets confined and vaccinated, and report any animal that later shows signs. People who handle dogs often should receive pre-exposure vaccination.
c) Dogs are vaccinated with an inactivated rabies vaccine (usually 1 ml SC or IM, as on the label): the first dose at about 3 months of age (pups vaccinated earlier in high-risk areas get a repeat dose at 3 months), a booster one year later, and then a booster every year (or every three years for vaccines licensed for that, as the national programme allows). Mass vaccination of owned and stray dogs every year is the basis of rabies control.""",
        issues=["c) An expert should check the schedule against Bhutan's current national rabies prevention and control guideline."]),
    dict(saq6(5, T, """Lumpy skin disease is a viral disease of cattle.
a) Name the causative virus and explain how the disease spreads. (2 marks)
b) Describe its main clinical signs. (2 marks)
c) How is it diagnosed and controlled? (2 marks)""",
        [("a) Lumpy skin disease virus, a capripoxvirus (family Poxviridae; related to sheep pox and goat pox); spread mainly by biting insects - mosquitoes, stable flies, biting midges and ticks; also by direct contact, contaminated feed/ water, needles, semen, and movement of infected cattle", 2),
         ("b) Fever, firm round skin nodules (2-5 cm) over the body, enlarged superficial lymph nodes, nasal and eye discharge, salivation, oedema of the legs and brisket, sharp fall in milk yield, lameness, abortion, infertility; nodules become necrotic 'sit-fasts'; low mortality but high economic loss (hides, milk)", 2),
         ("c) Diagnosis: signs, PCR on skin nodule biopsy/ scab or blood, virus isolation, histopathology, serology; control: vaccination (homologous Neethling LSD vaccine or sheep/ goat pox vaccine), isolation and movement control, vector control (insecticides, clear breeding sites), quarantine, hygiene, supportive treatment (antibiotics for secondary infection, NSAIDs, wound care), notify", 2)],
        """a) Lumpy skin disease is caused by lumpy skin disease virus, a capripoxvirus of the family Poxviridae, closely related to sheep pox and goat pox viruses. It spreads mainly mechanically by blood-feeding insects - mosquitoes, stable flies (Stomoxys), biting midges and ticks - so outbreaks peak in warm, wet seasons. It can also spread by direct contact, contaminated feed and water, shared needles, infected semen, and above all by moving infected cattle to new areas.
b) After an incubation of 1-4 weeks there is fever, loss of appetite and a sharp drop in milk yield, then firm, round, raised nodules 2-5 cm across in the skin of the head, neck, body, udder and limbs, sometimes covering the whole body. The superficial lymph nodes enlarge; there is nasal and eye discharge and salivation, and oedema of the legs and brisket causing lameness. Nodules become necrotic and leave deep scars ('sit-fasts'); pregnant cows may abort and bulls become temporarily infertile. Mortality is usually low but loss of milk, draught power and hide value is high.
c) Diagnosis: the typical skin nodules, confirmed by PCR on a skin nodule biopsy, scab or blood sample, with virus isolation, histopathology and serology as supporting tests. Control: vaccinate cattle (homologous live attenuated Neethling-strain LSD vaccine, or a sheep or goat pox vaccine where approved); isolate sick animals and stop cattle movement and markets in the affected area; control insect vectors with insecticides and removal of breeding sites; quarantine and disinfection; and report the disease to the authorities. Sick animals get supportive care - antibiotics against secondary infection, anti-inflammatory drugs, wound care and good feeding.""",
        ), real=False, new=True),
    dict(saq6(6, T, """Diarrhoea (calf scours) is a major cause of death in calves in the first weeks of life.
a) List the main infectious causes and the predisposing factors. (2 marks)
b) How would you treat a calf with scours that is weak and dehydrated? (2 marks)
c) How can calf scours be prevented on a dairy farm? (2 marks)""",
        [("a) Infectious: enterotoxigenic E. coli (K99/ F5, first days), rotavirus, coronavirus, Cryptosporidium parvum, Salmonella, Clostridium perfringens, later coccidia; predisposing: little or late colostrum (failure of passive transfer), dirty, wet, crowded calf pens, cold, poor dam nutrition, overfeeding or poor milk replacer, dystocia, stress", 2),
         ("b) Assess dehydration (skin tent, sunken eyes, suckle reflex); oral electrolyte solution (with glucose and bicarbonate/ acetate) 2-4 L/day in several feeds; IV fluids (isotonic saline/ Ringer's with bicarbonate and glucose) for weak calves that cannot suck; keep feeding milk in small amounts; antibiotics only if systemically ill/ fever (e.g. amoxicillin, ceftiofur); NSAID; warmth; isolate", 2),
         ("c) Colostrum: 10% of body weight (3-4 L) within 2-6 hours of birth; vaccinate dams (E. coli, rota-, coronavirus) before calving; clean, dry calving and calf pens, separate pens, disinfection; navel dipping; feeding hygiene and correct milk amounts; good dam nutrition; isolate sick calves; records", 2)],
        """a) Infectious causes: enterotoxigenic Escherichia coli (K99/ F5) in calves under about a week old; rotavirus and coronavirus; Cryptosporidium parvum; Salmonella; Clostridium perfringens; and coccidia in older calves - often several agents together. Predisposing factors: failure of passive transfer (too little colostrum or given too late), dirty, wet, crowded and cold calf housing, a high load of infection in calving areas, poor nutrition of the dam, difficult calving, incorrect milk feeding (overfeeding, poor milk replacer, dirty buckets) and stress.
b) Assess the degree of dehydration (skin tent, sunken eyes, cold mouth and legs, weak suckle reflex). A calf that can still suck gets an oral electrolyte solution containing glucose and a bicarbonate or acetate buffer, about 2-4 litres a day in several feeds between milk feeds; milk should continue in smaller, frequent amounts to keep up energy. A weak calf that cannot stand or suck needs intravenous fluids (isotonic saline or Ringer's solution with sodium bicarbonate and glucose) to correct dehydration and acidosis. Give antibiotics (e.g. amoxicillin or ceftiofur) only to calves with fever or signs of septicaemia, an anti-inflammatory drug (meloxicam), keep the calf warm and dry, and isolate it from other calves.
c) Make sure every calf gets good-quality colostrum - about 10% of its body weight (3-4 litres) within the first 2-6 hours after birth; vaccinate cows against E. coli, rotavirus and coronavirus before calving so that colostrum carries antibodies; keep calving pens and calf pens clean, dry and well bedded, with individual pens and regular disinfection; dip the navel; use clean feeding equipment and correct amounts of milk at regular times; feed the dam well in late pregnancy; and isolate and treat sick calves early.""",
        ), real=False, new=True),
]

FMD = """Question 1: Foot and mouth disease in Bhutan (transmission and outbreak control)
About 90% of the Bhutanese population own livestock, which is the primary source of livelihood. According to the most recent livestock census, Bhutan's livestock population is composed of cattle (342,927 heads), sheep (12,202 heads), swine (19,191 heads) and goats (48,019 heads). FMD is endemic in Bhutan and known to cause economic losses in terms of decreased milk production, loss in draught power and calf and piglet mortalities. Records indicate that from 1997 to 2007, an average of 13-14 outbreaks occurred every year."""
DYS = """Question 2: Dystocia in a Jersey heifer (causes, delivery options and fetotomy)
A farmer approached you regarding a case of delivery in a pregnant Jersey heifer. On examination, you find that the calf's legs are out but the heifer is unable to deliver. The owner informs you that the cow had been in prolonged labour for over 18 hours. Given the situation above, please answer the following questions."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("vet2013", 1, T, FMD, items=[
    it("1. What are the common modes of transmission of FMD viruses relevant for Bhutan?", 10,
       [("Direct contact between infected and susceptible animals (shared grazing, water points, community pastures, markets, draught pairs); virus in vesicle fluid, saliva, milk, dung, breath before signs appear", 2.5),
        ("Movement of animals: illegal/ uncontrolled cross-border movement and trade from India, migratory (transhumant) herds, yaks and cattle moving between summer and winter pastures, purchase of animals, mixing with stray cattle", 2.5),
        ("Indirect: fomites - people, vehicles, feed, fodder, bedding, equipment, footwear; milk collection and dairy; contaminated pasture and water", 2),
        ("Animal products: meat, offal, milk and products from infected animals, swill feeding of pigs, hides; airborne spread over short distances; carrier animals (cattle, yaks) and pigs as amplifiers", 2),
        ("Factors in Bhutan: endemic status, low or uneven vaccine coverage, porous southern border, poor biosecurity, wildlife-livestock contact", 1)],
       """FMD virus is shed in large amounts in vesicle fluid, saliva, breath, milk, urine and dung, starting a day or more before clinical signs appear, so it spreads easily. The common modes of transmission relevant for Bhutan are:
1. Direct contact between infected and susceptible animals - the main route. In Bhutan cattle, yaks, pigs, sheep and goats of different households graze together on community pastures and forests, share water points, are paired for draught work and are brought together at markets and festivals.
2. Movement of animals: uncontrolled and illegal movement of cattle across the long, porous southern border with India, where FMD is also endemic; seasonal migration (transhumance) of cattle and yaks between summer and winter pastures, which mixes herds from different areas; purchase of new animals without quarantine; and mixing with stray cattle.
3. Indirect spread by fomites: people (herders, traders, animal health staff) on their clothes, hands and boots; vehicles transporting animals, fodder or milk; contaminated feed, fodder, bedding, equipment and milk cans; and contaminated pasture and water.
4. Animal products: meat, offal, bones, milk and milk products and hides from infected animals, and feeding of kitchen waste (swill) containing infected meat to pigs.
5. Airborne spread over short distances, especially from pigs, which excrete very large amounts of aerosol virus, and in cold, humid conditions.
6. Carrier animals: recovered cattle and yaks can carry the virus in the pharynx for months and may start new outbreaks.
These are made worse by low or uneven vaccination coverage, weak biosecurity on small farms and possible contact with wild cloven-hoofed animals."""),
    it("2. What control measures would you institute in a farm that had an outbreak of FMD?", 10,
       [("Report/ notify the Dzongkhag livestock office and NCAH; confirm diagnosis (samples of vesicle epithelium/ fluid to the laboratory)", 1.5),
        ("Quarantine of the farm and infected area: no movement of animals, products, people and vehicles; isolate sick animals; stop sale of milk and animals; check posts", 2),
        ("Biosecurity and disinfection: footbaths, disinfect premises, vehicles and equipment (2% caustic soda, 4% sodium carbonate, citric acid); safe disposal of carcasses (burial/ burning), dung, bedding and feed; restrict visitors; protective clothing", 2),
        ("Ring/ emergency vaccination of in-contact and surrounding animals (from outside in), vaccinate healthy animals on the farm; surveillance of nearby herds", 2),
        ("Treatment and care of sick animals: soft feed, clean water, wash lesions with mild antiseptics (potassium permanganate, boric acid glycerine), fly repellent, antibiotics for secondary infection, care of calves (milk replacer), NSAIDs", 1.5),
        ("Lift quarantine only after the last case has recovered plus a set period and final disinfection; awareness, records, follow-up", 1)],
       """1. Report and confirm: report the outbreak at once to the Dzongkhag livestock office and the National Centre for Animal Health, and send suitable samples (vesicle epithelium and fluid) to confirm FMD and identify the serotype.
2. Quarantine and movement control: declare the farm (and the surrounding area as an infected zone) under quarantine; stop all movement of animals, animal products (milk, meat, hides), fodder, people and vehicles in and out; set up check posts; isolate sick animals from healthy ones within the farm; stop sale of animals and milk from the farm.
3. Biosecurity and disinfection: put footbaths and wheel dips at the entrance; staff use protective clothing and boots kept on the farm; clean and disinfect sheds, equipment, vehicles and milk cans with effective disinfectants (2% sodium hydroxide, 4% sodium carbonate, 0.2% citric acid or other acid disinfectants); dispose of dead animals, dung, bedding and leftover feed safely by burial or burning; control dogs, birds and visitors.
4. Vaccination: carry out emergency ring vaccination of all susceptible animals around the farm, starting from the outside and working inwards, and vaccinate healthy animals on the farm; step up surveillance of neighbouring herds and trace animals that recently moved in or out.
5. Treatment of sick animals (supportive, as there is no specific drug): soft, palatable feed and clean water; wash mouth and foot lesions with mild antiseptics (1-2% potassium permanganate or alum solution, boric acid and glycerine on mouth ulcers); fly repellents on foot lesions; antibiotics against secondary bacterial infection; anti-inflammatory drugs; special care of calves and piglets, which may die of myocarditis - feed them milk from healthy cows or milk replacer.
6. Ending the outbreak: lift quarantine only when no new case has occurred for the period set by the authorities after the last recovery, and after final cleaning and disinfection; keep records, inform farmers about the disease and plan regular vaccination of the herd."""),
])
Q += case("vet2013", 2, T, DYS, items=[
    it("1. What are the causes of dystocia in a cow?", 8,
       [("Maternal: narrow or small pelvis (heifer bred too young/ small), pelvic deformity or fracture; uterine inertia (primary - hypocalcaemia, fatigue, old age; secondary - exhaustion after prolonged labour); incomplete cervical dilatation; uterine torsion; vaginal or vulval stenosis, tumours, obesity", 3.5),
        ("Fetal: fetal oversize (large sire/ breed, prolonged gestation, male calf) - fetopelvic disproportion; abnormal presentation, position or posture (e.g. carpal or hip flexion, head deviation, breech, posterior presentation); twins; fetal monsters (schistosomus reflexus, hydrocephalus, conjoined twins); fetal death and emphysema; ankylosis", 3.5),
        ("For this case: heifer with legs out but no progress after 18 hours - most likely fetopelvic disproportion (oversized calf) or a posture fault such as head deviation, with uterine exhaustion", 1)],
       """Dystocia (difficult birth) results from maternal causes, fetal causes or both.
Maternal causes:
- Small or narrow birth canal: heifers bred too young or underweight, small breed bred to a large breed, pelvic fractures or deformity, excess fat in the pelvis.
- Uterine inertia: primary inertia from hypocalcaemia (milk fever), old age, over-stretching of the uterus or fatigue; secondary inertia after prolonged, unproductive straining.
- Failure of the cervix to dilate fully, and uterine torsion.
- Obstruction of the soft birth canal: vaginal or vulval stenosis (more in heifers), cystocele, tumours.
Fetal causes:
- Fetopelvic disproportion - a calf too large for the dam's pelvis (large sire or breed, male calf, prolonged gestation); this is the commonest cause in heifers.
- Faulty presentation, position or posture: posterior or breech presentation, dorso-pubic position, lateral head deviation, downward head (head between the legs), carpal or shoulder flexion, hip or hock flexion.
- Twins presented together; fetal monsters (schistosomus reflexus, hydrocephalus, conjoined twins); fetal ascites or anasarca; dead and emphysematous fetus; ankylosed joints.
In this Jersey heifer the legs are out but she has not delivered after more than 18 hours of labour, so the most likely causes are fetopelvic disproportion (an oversized calf in a first-calving heifer) or a posture fault such as lateral deviation of the head, with secondary uterine inertia from exhaustion; the calf is probably dead."""),
    it("2. List all possible non-surgical and surgical procedures to deal with the case.", 4,
       [("Non-surgical: obstetric examination with lubrication and epidural anaesthesia; mutation - repulsion, rotation, version, correction of posture (e.g. head); controlled traction with obstetric chains/ ropes and a calf puller; episiotomy if the vulva is tight (minor)", 2),
        ("Surgical: fetotomy (partial or total) if the calf is dead; caesarean section (left flank laparotomy) if the calf is alive and too large, or fetotomy is not possible; slaughter for salvage if the dam is not worth treating", 2)],
       """Non-surgical (obstetrical) procedures: careful vaginal examination with plenty of lubricant to find the presentation, position and posture and whether the calf is alive; caudal epidural anaesthesia (2% lidocaine) to stop straining; mutation - repulsion of the calf back into the uterus, rotation, version and correction of the faulty posture (e.g. bringing the head into the birth canal); and forced (controlled) extraction with obstetric chains or ropes, a head snare and, if needed, a calf puller, pulling with the dam's straining and alternately on each leg. An episiotomy may be needed if the vulva is too tight.
Surgical procedures: fetotomy (partial or total), when the calf is dead and cannot be delivered by traction; caesarean section through the left flank (or ventral midline), when the calf is alive and too big, the birth canal is too narrow, or fetotomy is not possible or would injure the heifer. Slaughter for salvage is the last option if the heifer is not worth treating."""),
    it("3. Describe indications and detailed procedures for fetotomy in a cow.", 8,
       [("Indications: dead fetus that cannot be delivered by mutation and traction - mild/ moderate fetopelvic disproportion, uncorrectable malposture (head deviation, carpal/ hip flexion), fetal monsters, emphysematous fetus, hydrocephalus; dam in good condition with a well-dilated cervix and enough space", 2),
        ("Not indicated: live calf, severe oversize or very narrow pelvis, uterine rupture, incomplete cervical dilatation, very poor condition (choose caesarean)", 1),
        ("Preparation: restraint, epidural anaesthesia, hygiene, plenty of lubrication; equipment - Thygesen tube fetotome, wire saw (embryotomy wire) with handles, wire introducer, threader, obstetric chains, hooks, knives; one assistant", 2),
        ("Procedure: percutaneous cuts through the tube fetotome - e.g. head/ neck removal, removal of a forelimb (shoulder), transverse cut through the thorax/ abdomen, splitting the pelvis in posterior presentation; protect the birth canal; each part extracted with traction; use as few cuts as possible", 2),
        ("After: check the uterus and birth canal for injuries and a twin; remove membranes if loose; oxytocin, antibiotics, NSAIDs, fluids/ calcium as needed; monitor for metritis", 1)],
       """Fetotomy (embryotomy) is cutting the dead fetus into pieces inside the uterus so that it can be removed through the birth canal.
Indications: a dead fetus that cannot be delivered by mutation and traction, for example slight or moderate fetal oversize, a malposture that cannot be corrected (lateral head deviation, carpal, shoulder or hip flexion), a fetal monster (schistosomus reflexus, hydrocephalus, conjoined twins), or an emphysematous (putrefied) fetus; the dam should be in fair condition with a fully dilated cervix and enough room to work. It is not used when the calf is alive, the fetus is grossly oversized or the pelvis very narrow, the uterus is torn, or the cervix is not dilated - then a caesarean section is preferred. Done well, it avoids abdominal surgery and the heifer usually recovers fast.
Preparation: restrain the cow standing (or in sternal recumbency) in a clean place, give caudal epidural anaesthesia (5-7 ml of 2% lidocaine), tie the tail, wash and disinfect the perineum and use plenty of obstetric lubricant. Equipment: a Thygesen-type tube fetotome, fetotomy wire saw with handles, a wire introducer and threader, obstetric chains or ropes and handles, eye or Krey hooks, and a finger knife. The operator works with one hand guiding the wire and an assistant sawing with long, steady strokes.
Procedure (percutaneous method, keeping the skin over each cut to protect the birth canal): plan as few cuts as possible. In anterior presentation with head deviation or oversize, the head and neck are removed first, then one forelimb is removed through the shoulder (the wire is placed over the shoulder between the scapula and the chest wall), which reduces the width of the chest; if needed the thorax is cut transversely behind the shoulders and the abdomen is eviscerated, and the hindquarters are split through the pelvis. In posterior presentation (breech) the hind limbs are removed through the hip joint, or the pelvis is split. After each cut the part is extracted with chains or hooks while the operator's hand covers sharp bone ends.
After fetotomy: check the uterus and birth canal for tears and for a twin; remove the membranes if they are loose; give oxytocin to help uterine involution, systemic antibiotics and an anti-inflammatory drug, fluids and calcium if needed; and watch the heifer for metritis, peritonitis and nerve injury in the next few days."""),
])
for q in Q:
    if q["key"] in ("C1Q2", "C2Q3", "S1", "S2"): q["issues"] = q.get("issues", []) + ["Drug doses and disinfectant strengths are standard textbook values: an expert should check them against Bhutan's formulary and guidelines."]
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (answer any five)", "type": "short_answer", "count": 6, "marks_each": 6, "answer_any": 5},
    {"title": "Section B: Long answer questions (answer any TWO)", "type": "passage", "count": 4, "marks_each": 20, "answer_any": 2},
]
