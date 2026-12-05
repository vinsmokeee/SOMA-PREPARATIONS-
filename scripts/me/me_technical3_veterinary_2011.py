"""ME Technical Paper III (Subject Specialisation Paper), Veterinary Science, BCSE 2011 - real paper (RCSC PDF; exam held
30 November 2011; the cover prints 'CIVIL SERVICE COMMON EXAMINATION (CSCE) 2011 ... SUBJECT SPECIALIZATION PAPER FOR BVSC &
AH' - it is the BCSE 2011 paper). The PDF has a text layer; all 10 pages are present (instructions, MCQs on pages 2-7, short
answers on pages 8-9, cases on page 10). No figures in this paper.
Re-laid to the 2025 layout (the latest): 30 MCQs; Part II any 5 of 6 short answers x 6; Section B any 2 of 4 long questions
x 20. The 2011 paper had 30 MCQs, four short answers x 5 (parts printed without marks) and two 50-mark cases (Case 1: avian
influenza at a commercial poultry farm in Pasakha; Case 2: flank laparotomy in a cow).
MCQ repeats of questions already live for Veterinary Science (recorded as 2011 appearances, NOT loaded and NOT padded): 4 (gold
standard test for rabies = 2022 MCQ), 8 (disease eradicated from the earth - rinderpest = 2018 MCQ 'One of these diseases is
globally eradicated?'), 12 (dog that licked Cythion - atropine; the live 2013 MCQ 12 is the same question for a calf with the
same options), 17 (drug for fascioliasis in cattle = 2022 MCQ), 20 (treatment of early canine TVT = 2018 MCQ), 21 (agent of
glanders = 2018 MCQ), 26 (parturient paresis - low blood calcium = 2025 MCQ 'primary metabolic disorder that causes milk
fever').
Kept although similar: MCQ 13 (H5N1 strain that killed over 300 people since 2003) - live MCQs compare H5N1 with H7N9 or swine
flu, or ask when H5N1 reached Bhutan; MCQ 10 (preservative for FMD epithelium) - the live 2013 MCQ asks the preservative for
avian influenza RT-PCR samples; MCQ 9 (diagnosis of demodectic mange) - the live MCQs ask the drug of choice; MCQ 28 (clinical
picture of Johne's disease) - the live MCQ asks its causal agent; MCQ 18 (sedative for a thoroughbred stallion) - the live MCQ
asks the dose of xylazine; MCQ 19 (not a fodder plant - Lantana) - the live MCQs ask leguminous or winter fodder crops.
Replaced (marked new): 11 (needle size for wing-vein blood collection in poultry - guides give both 21 G and 23 G, so two
options can be right), 16 (best time to inseminate a cow - '12-24 h' and 'within 12 h after onset of oestrus' are both given
in current guides; the same item was replaced in 2013), 23 (acute ruminal acidosis from grains, fruits, root crops or 'all of
the above' - not a clean answer; replaced in 2013 and 2015 too). 20 real + 3 new = 23 MCQs load.
MCQ tidy-ups: 5 'prostrate' -> 'prostate'; 21 'necroforum' -> 'necrophorum'; 28 missing space added; 26 stray space removed.
Short answers (5 -> 6 marks; the paper printed no part marks): SAQ 1 (milk fever, a 2, b 2, c 2), SAQ 2 (canine distemper,
a 2, b 2, c 2), SAQ 3 (colic in a monastery horse after grazing lush young grass, a 2, b 2, c 2). SAQ 4 (anthrax at Kagtong,
Zhemgang): parts b (recommendations for the exposed animals) and c (disposal of the dead animals) repeat the live 2013 SAQ 1
parts d ('protect the exposed animals in the herd') and c ('disposal of carcass') - left out (recorded); parts a
(retrospective diagnosis, 3) and d (laboratory confirmation test, 3, now b) load. Two new short answers (hypomagnesaemic
tetany, uterine prolapse; marked new) complete the six-question layout.
Section B (50 + 50 -> four 20-mark long questions): Case 1 (avian influenza at Pasakha) -> Question 1 = (i) samples 5, (ii)
disposal and control at the farm 10, (iv) restocking 5 (marks as printed); Question 2 = (iii) preventing spread to other farms
10 -> 6, (v) transmission and human signs 10 -> 7, (vi) epidemiology and global significance 10 -> 7. Case 2 (flank
laparotomy) -> Question 3 = (i) indications 5, (ii) preoperative considerations 5, (iii) restraint and anaesthesia 15 -> 10;
Question 4 = (iv) medication 5, (v) surgical procedure 15 -> 10, (vi) post-operative care 5. Kept although similar: the live
caesarean-section and rumenotomy questions (2018-2025) ask those operations; the live One Health question (2025) asks the role
of One Health in H5N1 control, not this farm outbreak.
To check by an expert: SAQ 3 (the printed picture - looking at the flanks, pawing, dog-sitting - is read as colic from lush
grass, with grass laminitis as the main differential), drug doses throughout (standard textbook values), the restocking
period and Bhutan's avian influenza contingency details in Question 1, and the NCAH (Serbithang) sample routes.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy, json as _json
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Veterinary Science): BCSE 2011, batch 1"
GROUP_TAG = "vet2011"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "veterinary-science"
ADDS_TO_PAPER = True  # 2025 is the latest Veterinary Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2011 Main Examination, Technical Paper III, Veterinary Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Veterinary Science"

_M = [
    (1, "In lambs, which one is most affected in Type “O” Foot and Mouth Disease?", ["Feet", "Teats", "Heart", "Mouth"]),
    (2, "Which of these best describes the consequences of ischemia?", ["Septic shock", "Brisket disease", "Myxedema", "Tissue necrosis"]),
    (3, "Which of these animals is most likely to be affected by Post-partum dysgalactia syndrome (PPDS)?", ["Alpaca (Vicugna pacos)", "Pig (Sus scrofa)", "Guinea pig (Cavia porcellus)", "Sheep (Ovis aries)"]),
    (4, "Which of these is a gold standard test for laboratory confirmation of rabies?", ["Direct Fluorescent Antibody (DFA) test", "Complement fixation test (CFT)", "Indirect Fluorescent Antibody (IFA) test", "Virus neutralization test (VNT)"]),
    (5, "Which of these defines Funiculitis?", ["Inflammation of seminal vesicle", "Inflammation of spermatic cord", "Inflammation of hair follicles", "Inflammation of prostate"]),
    (6, "Name the scientific technique in molecular biology where cDNA (amplicons) are produced?", ["Western Blot", "Polymerase Chain Reaction", "Baermann technique", "DIVA test"]),
    (7, "A farmer presents a cow with intense and prolonged estrus behavior and complains of nymphomania. On rectal palpation, you suspect ovarian cyst. Which of the following would you recommend?", ["Buserelin acetate", "Estradiol benzoate", "PGF2α", "Oxytocin"]),
    (8, "Which of this disease is eradicated from the face of the earth?", ["Crimean-Congo hemorrhagic fever", "Rinderpest disease", "Marburg hemorrhagic fever", "Eastern equine encephalitis"]),
    (9, "A young dog is presented to you with alopecia around eyes and forehead, muzzle, lower legs and feet without pruritus. Your tentative diagnosis is:", ["Sarcoptic Mange", "Flea Allergy Dermatitis", "Demodectic Mange", "Inhalant allergy"]),
    (10, "Which of the following is the most appropriate preservative for FMD samples such as vesicles and tongue epithelium?", ["10% Formaldehyde", "20% Citrate-phosphate-dextrose", "15% Citric acid", "50% Glycerol saline"]),
    (11, "Which of the following is the most appropriate size for collection of blood from cutaneous ulnar or brachial vein in poultry?", ["18 G", "21 G", "16 G", "23 G"]),
    (12, "What would be the most appropriate treatment for a dog which has accidently licked cythion and is showing signs of toxicity?", ["Copper sulfate", "Aluminum sulfate", "Atropine sulfate", "Vitamin D"]),
    (13, "Which strain of bird flu virus has killed over 300 people worldwide and is circulating in Asia since 2003?", ["H5N2", "H3N1", "H2N3", "H5N1"]),
    (14, "Which of these is NOT a proven zoonosis?", ["Canine Distemper", "Newcastle disease", "Fascioliasis", "Foot and mouth disease"]),
    (15, "Human neurocysticercosis is the presence of cyst in the parenchyma of brain of which parasite?", ["Taenia saginata", "Taenia multiceps", "Taenia solium", "Taenia taeniaeformis"]),
    (16, "When is the most appropriate time for insemination of a cow?", ["24- 36 hours after onset of estrus", "12- 24 hours after onset of estrus", "36- 48 hours after onset of estrus", "Within 12 hours after onset of estrus"]),
    (17, "Which of the following is the most appropriate drug for treatment of chronic fascioliasis in cattle?", ["Thiabendazole", "Mebendazole", "Triclabendazole", "Albendazole"]),
    (18, "Which of the following is the most appropriate sedative for a thorough bred adult male horse?", ["Xylazine hydrochloride", "Diazepam", "Acetylpromazine (Acepromazine)", "Phenobarbital"]),
    (19, "Which of the following is not a fodder plant?", ["Tall fescue", "Lucerne", "Cocksfoot", "Lantana camara"]),
    (20, "Which of the following is most effective treatment for early stage canine transmissible venereal tumor (TVT)?", ["Streptomycin sulfate", "Sucralfate", "Vincristine sulfate", "Benzyl penicillin"]),
    (21, "The causative agent for glanders in horses is?", ["Pasteurella caballi", "Streptococcus equi", "Burkholderia mallei", "Fusobacterium necrophorum"]),
    (22, "Hydrophobia (fear of water) is a prominent symptom of rabies in:", ["Dog", "Cattle", "Skunks", "Man"]),
    (23, "Acute ruminal acidosis results from the ingestion of:", ["Starch-rich grains", "Fruits", "Root crops", "All of the above"]),
    (24, "The laboratory findings of azotemia refers to:", ["A state when blood urea and creatinine concentrations are greater than normal", "A state when blood urea and creatinine concentrations are lesser than normal", "A state when blood urea and creatinine concentrations are normal", "None of the above"]),
    (25, "Melaena refers to:", ["Black “tarry” faeces", "Pale mucous membranes", "Muscle wasting", "Vomiting of blood"]),
    (26, "Parturient paresis is a result of:", ["Low blood magnesium", "Low blood potassium", "Low blood calcium", "Low blood sodium"]),
    (27, "Drugs such as primidone, Phenobarbital and diazepam are commonly used in dogs to treat:", ["Lameness", "Tumours", "Seizures", "Skin disease"]),
    (28, "Chronic diarrhea, homogenous faeces, progressive loss of weight with normal temperature, usually normal appetite and almost normal hydration are clinical findings in which disease?", ["Rinderpest", "Salmonellosis", "Johne’s disease", "Foot and Mouth disease"]),
    (29, "Diclofenac sodium, Aspirin, Meclofenamic acid and Flunixin meglumine are examples of:", ["Neuroleptanalgesics", "Narcotic analgesics", "Nonsteroidal antiinflammatory drugs", "Stimulant drugs"]),
    (30, "Megestrol acetate is used in female dogs for:", ["Oestrus induction", "Oestrus control", "Maintenance of pregnancy", "None of the above"]),
]
MCQ = _json.dumps([{"n": n, "stem": s, "opts": o} for n, s, o in _M], ensure_ascii=False)

KEY = {
    1: ("c", "In young lambs (and calves and piglets) FMD virus attacks the heart muscle, causing acute myocarditis ('tiger heart') and sudden death, often before any vesicles appear."),
    2: ("d", "Ischaemia (loss of blood supply) starves the tissue of oxygen; if it lasts, the cells die - infarction, i.e. tissue (coagulative) necrosis."),
    3: ("b", "Post-partum dysgalactia syndrome (formerly MMA - mastitis, metritis, agalactia) is a disease of sows in the first days after farrowing."),
    5: ("b", "Funiculitis is inflammation of the spermatic cord (funiculus spermaticus), often a complication of castration ('scirrhous cord')."),
    6: ("b", "PCR (with reverse transcription, RT-PCR, when the template is RNA turned into cDNA) makes many copies of a target sequence - the amplicons; Western blot detects proteins, Baermann recovers larvae, DIVA tests tell infected from vaccinated animals."),
    7: ("a", "Nymphomania with an ovarian cyst means a follicular cyst; a GnRH analogue such as buserelin (or hCG) makes the cyst luteinise, and PGF2alpha is given 7-10 days later. Oestrogen would make it worse."),
    9: ("c", "Localised demodicosis of young dogs gives patchy, non-itchy hair loss around the eyes, face and front legs; sarcoptic mange and allergies are intensely itchy."),
    10: ("d", "Epithelium for FMD diagnosis is sent in transport medium of equal parts glycerol and 0.04 M phosphate buffer (pH 7.2-7.6) - '50% glycerol saline' - kept cool; formalin would destroy the virus."),
    13: ("d", "Highly pathogenic H5N1 has circulated in Asian poultry since 2003 and had killed over 300 people by 2011 (WHO counts; more since)."),
    14: ("a", "Canine distemper (a morbillivirus) does not infect people; Newcastle disease virus causes conjunctivitis in poultry workers, Fasciola infects humans, and rare human FMD infections have been recorded."),
    15: ("c", "Neurocysticercosis is caused by the larval cysts (Cysticercus cellulosae) of the pork tapeworm Taenia solium in the human brain."),
    18: ("a", "Xylazine, an alpha-2 agonist, is the standard standing sedative for horses; acepromazine sedates weakly and is avoided in stallions because it can cause penile prolapse/ priapism."),
    19: ("d", "Lantana camara is a toxic invasive weed (liver damage and photosensitisation in livestock); tall fescue, lucerne and cocksfoot are fodder plants."),
    22: ("d", "Hydrophobia - painful spasm of the throat on trying to swallow, so that the sight of water causes fear - is a feature of human rabies, not of animals."),
    24: ("a", "Azotaemia is a raised concentration of urea and creatinine (non-protein nitrogen) in the blood."),
    25: ("a", "Melaena is black, tarry faeces containing digested blood from bleeding in the upper gut; vomiting of blood is haematemesis."),
    27: ("c", "Phenobarbital, primidone and diazepam are anticonvulsants used to control seizures (epilepsy) in dogs."),
    28: ("c", "Johne's disease (paratuberculosis) causes chronic diarrhoea and wasting in adult cattle while temperature and appetite stay normal."),
    29: ("c", "Diclofenac, aspirin, meclofenamic acid and flunixin meglumine are non-steroidal anti-inflammatory drugs (COX inhibitors)."),
    30: ("b", "Megestrol acetate, a progestogen, is used to postpone or suppress oestrus (heat) in bitches."),
}
T = TOPIC
saq6 = lambda *a, **k: saq(*a, marks=6, **k)
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "Marek's disease of chickens is caused by which type of virus?", ["Herpesvirus", "Paramyxovirus", "Birnavirus", "Orthomyxovirus"], "a",
            "Marek's disease is caused by Gallid alphaherpesvirus 2 (a herpesvirus) and produces nerve paralysis and tumours; Newcastle disease is a paramyxovirus, infectious bursal disease a birnavirus, avian influenza an orthomyxovirus."),
    new_mcq(2, T, "Which hormone, produced by the corpus luteum, maintains pregnancy in the cow?", ["Progesterone", "Oestradiol", "Oxytocin", "Prolactin"], "a",
            "Progesterone from the corpus luteum (and later partly from the placenta) keeps the uterus quiet and maintains pregnancy; PGF2alpha destroys the corpus luteum and ends dioestrus or pregnancy."),
    new_mcq(3, T, "Polioencephalomalacia (cerebrocortical necrosis) in cattle, sheep and goats is mainly associated with a deficiency of which vitamin?", ["Thiamine (vitamin B1)", "Vitamin A", "Vitamin D", "Vitamin K"], "a",
            "Polioencephalomalacia is linked to thiamine deficiency (thiaminase in the rumen, high-sulphur diets); affected animals show blindness and star-gazing and respond to thiamine injections."),
]
Q += [
    saq6(1, T, """You are responding to a farmer's call regarding his sick cow. On arrival, you find the animal is disinclined to move, has grinding of teeth and muscle tremor of the head and limbs. You ask the history of the onset of the disease and the farmer tells you that the cow delivered just two days ago. This is her sixth lactation.
a) What is your tentative diagnosis at this stage and why? (2 marks)
b) What is your first line of treatment and explain the rationale behind your treatment. (2 marks)
c) What is your prognosis for this case and why? (2 marks)""",
        [("a) Milk fever (parturient paresis, hypocalcaemia), first (standing, excitable) stage: older high-yielding cow (sixth lactation), within 72 h of calving, reluctance to move, tremors, teeth grinding", 2),
         ("b) Calcium borogluconate IV slowly (about 8-10 g calcium, e.g. 400-500 ml of a 20-25% solution; can split IV and SC) while monitoring the heart; rationale - restore blood calcium for nerve and muscle function before she goes down; oral calcium afterwards; keep her standing/ propped up", 2),
         ("c) Good (favourable) - caught in stage 1, before recumbency; most such cows respond within minutes to hours; guarded if relapse, downer cow, aspiration or delayed treatment", 2)],
        """a) Tentative diagnosis: milk fever (parturient paresis, periparturient hypocalcaemia) in its first stage. Reasons: an old, high-producing cow (sixth lactation) that calved two days ago - the period of greatest calcium drain into colostrum - showing early signs of low blood calcium: reluctance to move, muscle tremors of the head and limbs, teeth grinding and hypersensitivity, before she becomes recumbent.
b) First line of treatment: slow intravenous calcium borogluconate (for example 400-500 ml of a 20-25% solution, about 8-10 g calcium, over 10-20 minutes) while listening to the heart and stopping if it becomes irregular or very fast; part may be given subcutaneously for slower release; follow with oral calcium gel or bolus. Rationale: calcium is needed for nerve transmission and muscle contraction; replacing it quickly stops the tremors and prevents her going down, which would lead to muscle damage, bloat and aspiration. Products with magnesium and phosphorus help as low magnesium and phosphate often occur too. Do not milk her out completely for 1-2 days.
c) Prognosis: good. The cow is still standing and treated in the early stage, and most cows respond quickly (they may urinate, belch or pass dung and get up). It becomes guarded if treatment is delayed, if she relapses, if she stays down for many hours (downer cow syndrome, muscle and nerve damage), or if complications such as bloat, aspiration pneumonia or mastitis follow.""",
        issues=["Calcium doses are standard textbook values: an expert should check them."]),
    saq6(2, T, """A three year old Alsatian dog is presented to you with a history of inappetance and listlessness. On physical examination, you notice that the animal has a thick nasal and ocular discharge which is yellow in colour. Its body temperature is higher than normal. The owner also has two other dogs that have shown no sign of illness yet.
a) Reason your tentative diagnosis at this stage. (2 marks)
b) Describe your treatment regime for this sick animal. (2 marks)
c) How would you advise the owner on caring for the sick dog as well as the other two dogs? (2 marks)""",
        [("a) Canine distemper (morbillivirus) - fever, loss of appetite, dullness, mucopurulent (yellow) nasal and ocular discharge; risk in poorly vaccinated dogs; may progress to cough, diarrhoea, hyperkeratosis and nervous signs; differentials - kennel cough, bacterial infection; confirm by antigen test/ PCR", 2),
         ("b) No specific antiviral - supportive: broad-spectrum antibiotics for secondary bacterial infection (e.g. amoxicillin-clavulanate, doxycycline), fluids and electrolytes, clean discharges, nebulisation/ expectorants, antipyretic, vitamins, nutrition; anticonvulsants if seizures", 2),
         ("c) Isolate the sick dog, warm, clean, quiet place, soft food and water, hygiene and disinfection, handle it last; vaccinate the other two dogs at once (and keep boosters), watch them for signs; guarded prognosis - nervous signs may follow", 2)],
        """a) Tentative diagnosis: canine distemper. A young adult dog with fever, dullness, loss of appetite and a thick yellow (mucopurulent) discharge from the nose and eyes fits the early respiratory phase of distemper, caused by canine distemper virus (a morbillivirus) that spreads by aerosol and is common in unvaccinated dogs. Later the dog may cough, vomit or have diarrhoea, show hardening of the nose and footpads, and develop nervous signs (twitching, seizures). Differentials are kennel cough and bacterial infections; it can be confirmed by a rapid antigen test or PCR on conjunctival swabs or blood.
b) Treatment: there is no specific antiviral drug, so treatment is supportive - broad-spectrum antibiotics against secondary bacterial infection (e.g. amoxicillin-clavulanate or doxycycline); intravenous or subcutaneous fluids for dehydration; cleaning of eye and nose discharges, eye ointment; steam inhalation or nebulisation and expectorants for the airways; fever control; B vitamins and tempting soft food; anticonvulsants (phenobarbital, diazepam) if seizures develop.
c) Advice: keep the sick dog isolated in a warm, dry, clean and quiet place with fresh water and easily digested food; wash hands and disinfect bowls and bedding (the virus is easily killed by disinfectants); handle the sick dog last. Vaccinate the other two dogs immediately if their vaccination is not up to date and keep them away from the sick dog and from stray dogs; watch them closely for fever or discharges. Tell the owner the prognosis is guarded because nervous signs may appear weeks later, and that all future dogs should be fully vaccinated with yearly or three-yearly boosters.""",
        issues=["Drug choices are standard textbook values: an expert should check them."]),
    saq6(3, T, """You are called by a monk at Phajoding monastery regarding a sick horse. On arrival, you find that the horse is reluctant to move and appears dull and depressed. From time to time, it looks at its flanks with ears pinned back. It paws with its front feet at the ground and rests in an unnatural position like a dog sitting with its foreleg extended. On inquiring the history of the sick horse from the monk, you are informed that the horse is usually stall fed but it has been let out to graze in the last few days. You notice that there has been recent rain and the horse has been grazing on young grass shoots.
a) At this stage, what is your suspicion on what is ailing the horse? (2 marks)
b) Describe your treatment regime for the horse. (2 marks)
c) What would you advise or recommend to the farmer? (2 marks)""",
        [("a) Colic (abdominal pain) - most likely gas (flatulent)/ spasmodic colic from a sudden change from stall feeding to lush, fermentable young grass after rain; signs - looking at flanks, pawing, dog-sitting posture (stomach/ gut distension); differential and possible sequel - grass laminitis (reluctance to move, check digital pulses and hoof heat)", 2),
         ("b) Examine (heart rate, mucous membranes, gut sounds, nasogastric tube for gas/ reflux, rectal); remove from pasture; analgesic/ spasmolytic (flunixin meglumine 1.1 mg/kg IV, butylscopolamine, xylazine for severe pain); nasogastric tube to relieve gas; liquid paraffin/ water by stomach tube; walk gently; refer for surgery if pain persists; if laminitis - NSAIDs, deep soft bedding, frog support, cold therapy", 2),
         ("c) Change feed gradually; limit grazing of lush young grass (short periods, after a hay feed, grazing muzzle); regular feeding times, clean water, roughage; deworming, dental care; call the vet early in colic; watch for laminitis", 2)],
        """a) Suspicion: colic - abdominal pain - most likely gas (flatulent) or spasmodic colic caused by the sudden change from stall feeding to grazing lush, rapidly fermenting young grass shoots after rain. Looking round at the flanks with the ears back, pawing the ground and the 'dog-sitting' posture (often seen when the stomach or intestines are distended) are signs of abdominal pain. The same lush grass can also trigger grass laminitis, which would explain the reluctance to move; the hooves should be checked for heat and strong digital pulses.
b) Treatment: carry out a quick clinical examination (heart rate - above 60 per minute is serious - mucous membranes, gut sounds, temperature, rectal examination if possible); take the horse off the pasture and withhold feed. Give pain relief and antispasmodics: flunixin meglumine 1.1 mg/kg IV, hyoscine-butylscopolamine, or xylazine for severe pain. Pass a nasogastric tube to release gas and check for reflux, and give liquid paraffin (2-4 litres) with water through the tube to soften and move the gut contents. Walk the horse gently and stop violent rolling. Re-examine; if the pain does not respond, the horse needs referral for possible surgery. If laminitis develops: NSAIDs (phenylbutazone or flunixin), deep soft bedding, frog supports, cold water on the feet and strict box rest.
c) Advice: change from stall feeding to grazing gradually over 1-2 weeks; let the horse graze lush young grass only for short periods at first, after a feed of hay, or use a grazing muzzle; keep regular feeding times with plenty of roughage and clean water; deworm regularly and check the teeth; watch for early colic signs and call the veterinarian at once; avoid grazing on rapidly growing grass after rain, especially for overweight horses that are prone to laminitis.""",
        issues=["The printed signs are read as colic from lush grass with grass laminitis as the differential: an expert should confirm the expected answer. Drug doses are standard textbook values."]),
    saq6(4, T, """In your probation period, the Department of Livestock has deputed you as a veterinary team leader for joint investigation of anthrax outbreak in lower Kheng in Zhemgang with team members from the Ministry of Health as well as the Department of Disaster Management. The outbreak has killed over 53 animals and affected more than 20 people in Kagtong village including one human casualty who was referred to the Regional Referral Hospital in Gelephu. The human infections were from meat of dead animals. The samples referred to the regional laboratory in Zhemgang confirmed that it was an anthrax outbreak.
a) How would you retrospectively diagnose anthrax in cattle? (3 marks)
b) What is the laboratory confirmation test for anthrax? (3 marks)""",
        [("a) History and epidemiology: sudden deaths, animals found dead, known anthrax area/ spores in soil, after floods/ drought or digging, no vaccination; human skin/ gut cases after eating meat of dead animals; carcass signs - rapid bloating, dark unclotted (tarry) blood from nose, mouth, anus, vulva, no rigor mortis; do not open the carcass (splenomegaly); samples - blood smear from ear vein, swabs of bloody discharges, soil from the death site, dried hides/ meat for culture/ PCR", 3),
         ("b) Polychrome methylene blue (M'Fadyean) stained blood smear - square-ended blue bacilli in short chains with a pink capsule; confirmation by culture on blood agar (non-haemolytic, 'medusa-head' colonies), gamma phage lysis/ penicillin sensitivity, PCR for virulence genes (pXO1, pXO2); Ascoli precipitation test for old/ putrefied tissues and hides", 3)],
        """a) Retrospective diagnosis is made from the history and the evidence left after the deaths: (1) sudden death of many cattle without earlier illness, in an area with past anthrax outbreaks, often after heavy rain, flooding, drought or soil digging, in unvaccinated herds; (2) human cases - skin lesions (black eschar) or gut illness, and a death - in people who handled or ate meat from the dead animals, a typical anthrax pattern; (3) carcass findings reported or seen: rapid bloating and decomposition, dark tarry blood that does not clot oozing from the nose, mouth, anus and vulva, and absence of rigor mortis (the carcass must not be opened; an enlarged spleen is seen only if it was opened); (4) laboratory evidence from samples that can still be collected safely: blood smears from an ear or tail vein, swabs of bloody discharges, soil from the death site, and pieces of hide or dried meat kept by villagers, tested by culture, PCR or the Ascoli test.
b) Laboratory confirmation: a thin blood smear stained with polychrome methylene blue (M'Fadyean reaction) shows large, square-ended blue bacilli in short chains surrounded by a pink capsule - the classic rapid test. Confirmation is by culture on blood agar (non-haemolytic, grey 'medusa-head' colonies; sensitive to penicillin and to gamma phage) and by PCR for the virulence plasmid genes (pXO1 and pXO2). For old, putrefied tissues or hides, the Ascoli thermoprecipitation test detects anthrax antigen.""",
        issues=["Short answer 4 parts b and c of the 2011 paper (exposed animals, disposal of carcasses) repeat the live 2013 short answer and were left out; parts a and d load as a and b."]),
    dict(saq6(5, T, """A Jersey cross cow, four weeks after calving and in full milk, was turned out on lush, rapidly growing spring pasture after a cold, wet week. In the evening she was found staggering, with twitching of the ears and facial muscles, frothing at the mouth, and she then fell into convulsions with paddling of the legs.
a) What is the likely condition, and what causes it? (2 marks)
b) How would you treat the cow? (2 marks)
c) How can the condition be prevented in the herd? (2 marks)""",
        [("a) Hypomagnesaemic (grass) tetany - low blood magnesium; lush young grass is low in magnesium and high in potassium and nitrogen, which reduce magnesium absorption; lactating cows, cold wet weather, stress and fasting increase the risk", 2),
         ("b) Emergency: slow IV calcium borogluconate with magnesium (e.g. calcium-magnesium solution) or magnesium sulphate solution SC (e.g. 200-400 ml of 25%); sedation for convulsions; handle quietly; oral magnesium afterwards; avoid fast IV magnesium (cardiac arrest)", 2),
         ("c) Magnesium supplements (magnesium oxide in feed or licks, pasture dusting, water treatment, boluses) during risk periods; feed hay/ roughage before turning onto lush pasture; limit potassium and nitrogen fertiliser on grazing; shelter in cold weather; avoid sudden feed changes and fasting", 2)],
        """a) Likely condition: hypomagnesaemic tetany (grass tetany, grass staggers) caused by a low level of magnesium in the blood. The cow cannot store magnesium and needs a daily supply; lush, rapidly growing spring grass is low in magnesium and high in potassium and nitrogen, which reduce its absorption from the rumen. Lactating cows (magnesium lost in milk), cold, wet weather, stress and short periods without food increase the risk. Low magnesium makes nerves over-excitable, giving twitching, staggering, frothing and convulsions; it can kill quickly.
b) Treatment is an emergency: give a calcium borogluconate solution containing magnesium slowly into the vein, with heart monitoring, and magnesium sulphate solution under the skin (for example 200-400 ml of a 25% solution) for a slower, lasting effect; never give magnesium fast into the vein (risk of heart arrest). Sedate if convulsions continue, keep handling quiet and gentle because excitement can trigger fits. Follow with oral magnesium (magnesium oxide or a bolus) and hay for several days.
c) Prevention: give extra magnesium during risk periods - magnesium oxide (calcined magnesite) mixed with concentrate, magnesium licks or boluses, magnesium in the drinking water or dusted on pasture; feed hay or straw before turning cows onto lush pasture; avoid heavy potassium and nitrogen fertiliser on grazing land; give shelter in cold, wet weather; avoid sudden changes of feed and periods of fasting.""",
        issues=["New short answer written by Claude; doses are standard textbook values for an expert to check."]), real=False, new=True),
    dict(saq6(6, T, """A farmer calls you at night: his Jersey cross cow calved four hours ago and a large, red, swollen mass is hanging from her vulva down to her hocks. The cow is lying down and straining.
a) What is the condition, and what factors predispose a cow to it? (2 marks)
b) Describe how you would replace the prolapsed organ. (2 marks)
c) What after-care and advice would you give? (2 marks)""",
        [("a) Uterine prolapse (prolapse of the uterus, eversion) after calving; factors - hypocalcaemia (milk fever), difficult or forced calving, excessive traction, retained placenta, straining, steep standing slope, older cows, overfat/ lack of exercise", 2),
         ("b) Emergency: protect the uterus (clean wet sheet/ tray), keep it at vulva level; epidural anaesthesia to stop straining; remove the placenta if easy, clean with mild antiseptic/ saline, treat wounds; reduce swelling (sugar/ cold water); cow in sternal position with hind legs drawn back (frog-leg) or standing with hindquarters raised; push back starting near the vulva with palms, not fingertips; fully evert both horns (bottle/ arm), give oxytocin; vulval retention suture (Buhner) if needed", 2),
         ("c) Calcium borogluconate (often hypocalcaemic), oxytocin, broad-spectrum antibiotics and NSAIDs, tetanus cover; watch for shock, bleeding, recurrence; remove sutures in 3-7 days; keep the cow on level ground; good prognosis if replaced early and clean; consider culling if recurs", 2)],
        """a) The condition is uterine prolapse - the uterus has turned inside out and come through the vulva, usually within a few hours of calving. Predisposing factors: low blood calcium (milk fever), which leaves the uterus slack; difficult calving or excessive pulling on the calf; retained placenta and continued straining; standing with the hindquarters lower than the front; old, overfat cows with little exercise.
b) Replacement: keep the uterus clean, moist and supported at the level of the vulva on a clean wet sheet or tray to prevent further injury and to help blood return. Give caudal epidural anaesthesia (e.g. 2% lignocaine, 5-6 ml) to stop straining. Remove the placenta if it comes away easily, clean the uterus with warm water or saline and a mild antiseptic, and stitch any tears; sugar or cold water can reduce the swelling. With the cow lying on her chest with the hind legs pulled back, or standing, push the uterus back starting from the part nearest the vulva, using the flat of the hands and not the fingertips. Make sure both horns are fully turned back (a clean arm or bottle can push the tips out), then give oxytocin to contract the uterus. A vulval retention (Buhner) suture can be placed if straining continues.
c) After-care: calcium borogluconate (many cases are hypocalcaemic), oxytocin, broad-spectrum antibiotics and an NSAID for pain and inflammation, and tetanus protection where needed; watch for shock, internal bleeding and a second prolapse; remove the vulval suture after 3-7 days; keep the cow on level ground with good bedding. Tell the farmer that early replacement gives a good prognosis, the cow can breed again, and the vet should be called immediately in any future case.""",
        issues=["New short answer written by Claude; doses and steps are standard textbook values for an expert to check."]), real=False, new=True),
]

AI = """Question {n}: Avian influenza at a commercial poultry farm, Pasakha ({sub})
You are posted as a Veterinary Officer at the Regional Livestock Development Centre at Chukha. One day, you receive a phone call from the Livestock Extension Officer at Pasakha regarding a case of sudden death of poultry at a commercial poultry farm. Overnight 100 birds have died. Immediately you proceed to the farm in Pasakha. You observe that the birds have typical haemorrhage of the whole body, particularly the shanks and the combs, highly suggestive of Avian Influenza (AI)."""
LAP = """Question {n}: Flank laparotomy in a cow ({sub})
Bhutan is largely an agrarian country with over 90% of the farmers keeping livestock. Cows are highly valued as a source of milk, butter, cheese and cow dung and give nutritional as well as economic benefits to farmers. As a practising veterinarian, you will have to attend to sick cows more commonly among the large animals and sometimes perform surgeries. Answer the following questions in this regard."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("vet2011", 1, T, AI.format(n=1, sub="samples, disposal, farm control and restocking"), items=[
    it("1. What samples will you submit for confirmation of the disease to the National Referral Laboratory at Serbithang?", 5,
       [("Fresh dead and sick birds (whole carcasses, a few) in sealed, leak-proof triple packaging, chilled", 1.5),
        ("Swabs: oropharyngeal/ tracheal and cloacal swabs in viral transport medium (with antibiotics) for RT-PCR and virus isolation; kept at 4 degrees C (frozen at -70 if delayed)", 2),
        ("Tissues: trachea, lung, spleen, brain, intestine, pooled per organ; blood/ serum from live birds for serology (HI/ ELISA); full history and submission form, PPE when collecting, notify the lab before sending", 1.5)],
       """Samples for the National Centre for Animal Health (NCAH), Serbithang, collected wearing full PPE:
1. Whole birds: a few freshly dead and sick birds, sealed in double plastic bags inside a leak-proof container (triple packaging) and kept chilled, not frozen.
2. Swabs: oropharyngeal (or tracheal) and cloacal swabs from sick and dead birds, placed in viral transport medium with antibiotics, kept at 4 °C and sent within 48 hours (frozen at -70 °C if longer) - for real-time RT-PCR (H5/H7 typing) and virus isolation in eggs.
3. Tissues: trachea, lungs, spleen, brain, heart and intestines (pooled by organ) in transport medium, and faeces if birds are few.
4. Blood/ serum from live birds in the flock for serology (haemagglutination inhibition or ELISA).
Each package is labelled and sent with a submission form giving the history (sudden death of 100 birds overnight, haemorrhages of shanks and combs), flock size and age, vaccination and feed source, and the laboratory is told in advance."""),
    it("2. What will you advise the farmer on the disposal of the carcasses and control of the disease at the farm?", 10,
       [("Report at once (notifiable) and follow the national AI contingency plan; quarantine the farm, stop all movement of birds, eggs, manure, feed, vehicles and people; PPE for workers; restrict visitors", 2.5),
        ("Stamping out: humane culling of all birds on the infected farm (and in the declared zone) by a trained team (CO2 or cervical dislocation), with fair compensation", 2),
        ("Disposal: deep burial in a pit (about 2-3 m deep, lime layers, at least 1 m soil cover) on or near the farm, away from water sources, or burning/ incineration; also eggs, feed, litter, manure; no sale or eating of dead birds", 3),
        ("Cleaning and disinfection: remove organic matter, wash, disinfect houses, equipment and vehicles (e.g. sodium hypochlorite, phenolic, Virkon, formalin fumigation); footbaths; control of rodents/ wild birds; human health check of workers (Tamiflu, flu-like illness reporting)", 2.5)],
       """1. Treat it as a notifiable emergency: report immediately to the Dzongkhag Livestock office and NCAH and follow the national avian influenza contingency plan. Put the farm under quarantine: no birds, eggs, manure, feed bags, equipment or vehicles leave the farm; restrict entry to essential staff in protective clothing; footbaths and disinfection at the gate.
2. Stamping out: all birds on the infected farm (and in the infected zone, as decided by the authorities) are humanely culled by a trained rapid response team (for example with carbon dioxide in sealed bags or containers, or cervical dislocation), with compensation for the farmer, so that the virus is not multiplied.
3. Disposal: never sell, give away, throw into rivers or eat dead birds. Bury carcasses, eggs, feed, litter and manure in a deep pit (about 2-3 m deep) on or near the farm, away from water sources and houses, with layers of lime and at least 1 m of soil on top, fenced off; or burn them completely where burial is not possible.
4. Cleaning and disinfection: remove litter and organic matter, wash and then disinfect houses, cages, feeders, drinkers, egg trays and vehicles with effective disinfectants (sodium hypochlorite, Virkon S, phenolics or formalin fumigation); repeat disinfection; control rodents and keep wild birds out.
5. People: all workers wear PPE (mask, goggles, gloves, overalls, boots) and wash after work; their health is monitored by the health workers (report fever or cough; antiviral prophylaxis as advised by the Ministry of Health)."""),
    it("3. What will you advise the farmer on how long he will have to wait before he can restock his farm and why?", 5,
       [("Restock only after culling, complete cleaning and disinfection and an empty (fallow) period - at least 21 days after final disinfection (WOAH: 28 days to regain freedom after stamping out and disinfection), in practice about 3 months as set by the national contingency plan", 3),
        ("Why: the virus survives in faeces, litter and on equipment for weeks (longer in cold, moist conditions); the empty period and negative surveillance (sentinel birds/ environmental swabs) prove the virus is gone, so new birds are not infected and the zone can be declared free", 2)],
       """The farmer can restock only after all birds have been culled and disposed of, the houses have been completely cleaned and disinfected, and the premises have stayed empty for a set period - at least 21 days after the final disinfection, and in practice longer (often about three months) as decided by the authorities under the national contingency plan. The WOAH Code allows a country or zone to regain freedom 28 days after stamping out and disinfection, with surveillance. Before restocking, environmental swabs or a few sentinel birds are tested to show the virus is gone.
Why: avian influenza virus survives for weeks in faeces, litter, water and on equipment, especially in cool, damp conditions; restocking too early would infect the new flock and restart the outbreak. The empty period and negative surveillance show that the virus has been eliminated and allow movement restrictions in the area to be lifted."""),
], issues=["Restocking periods and Bhutan's contingency-plan details (sample route to NCAH, disposal depth) should be checked by an expert."])
Q += case("vet2011", 2, T, AI.format(n=2, sub="spread to other farms, transmission and epidemiology"), items=[
    it("1. How will you prevent the disease from spreading to other poultry farms in the vicinity?", 6,
       [("Zoning: infected zone (about 3 km radius, culling as decided) and surveillance zone (about 10 km): movement ban on poultry, eggs, manure, feed; check posts; closure of bird markets", 2),
        ("Active surveillance of all farms and backyard flocks in the zones (clinical checks, swabs), tracing of contacts (sales, vehicles, people) in the last 21 days", 2),
        ("Biosecurity on neighbouring farms (closed doors, footbaths, no visitors, disinfection of vehicles, wild birds kept out); public awareness; report deaths; border vigilance on poultry imports", 2)],
       """1. Zoning and movement control: declare an infected zone (about 3 km around the farm, where birds may be culled) and a surveillance zone (about 10 km), ban the movement of poultry, eggs, manure, litter and feed in and out, set up check posts with vehicle disinfection, and close bird markets.
2. Surveillance and tracing: visit all commercial and backyard flocks in the zones, examine birds and take swabs; trace birds, eggs, vehicles and people that left or visited the farm in the last 21 days and test those flocks.
3. Biosecurity on other farms: keep houses closed, allow no visitors, use footbaths and separate clothing, disinfect vehicles and trays, keep wild birds and rodents out, and report any unusual deaths at once; public awareness through extension staff and media; vigilance at the southern border on imports of poultry and eggs."""),
    it("2. What are the modes of transmission of AI and what kind of clinical signs are generally seen in humans?", 7,
       [("Bird to bird: direct contact with infected birds' faeces, respiratory secretions; indirect - contaminated feed, water, equipment, egg trays, vehicles, clothing, manure; live bird markets, trade; migratory wild waterfowl", 2.5),
        ("Bird to human: close contact with sick/ dead birds - slaughtering, plucking, handling, contaminated environment; inhalation of droplets/ dust; no sustained human-to-human spread (rare limited cases)", 2),
        ("Human signs: high fever, cough, sore throat, muscle pain, conjunctivitis; severe cases - pneumonia, breathing difficulty, ARDS, multi-organ failure; diarrhoea/ vomiting; high case-fatality with H5N1", 2.5)],
       """Transmission among birds: directly through contact with infected birds and their faeces and respiratory secretions; indirectly through contaminated feed, water, equipment, egg trays, crates, vehicles, footwear and clothing, and manure; spread over long distances by the poultry trade and live bird markets and by migratory wild waterfowl, which carry the virus.
Transmission to humans: close, unprotected contact with sick or dead poultry (slaughtering, plucking, handling carcasses) or with a heavily contaminated environment, mainly by inhaling droplets or dust or touching the eyes, nose and mouth. Human-to-human spread is very rare and not sustained.
Clinical signs in humans: incubation of about 2-8 days, then high fever, cough, sore throat, muscle aches and sometimes conjunctivitis, diarrhoea, vomiting or abdominal pain; it often progresses to severe pneumonia with breathing difficulty, acute respiratory distress and multi-organ failure. H5N1 has killed about half of the people known to be infected."""),
    it("3. Explain the epidemiology of this disease and its global significance.", 7,
       [("Agent: influenza A (Orthomyxoviridae), subtypes by H and N; HPAI mostly H5/H7; mutation and reassortment (drift/ shift); hosts - wild waterfowl reservoir, chickens/ turkeys severely affected, ducks often carriers; virus survives in cold, water, faeces", 2.5),
        ("Spread pattern: seasonal with migration, trade and live bird markets; H5N1 since 1996-97 (Hong Kong, China), widespread in Asia from 2003, then Europe, Africa, Americas; Bhutan outbreaks (2010 onwards) linked to border areas/ trade", 2),
        ("Global significance: huge economic losses (culling of hundreds of millions of birds), trade bans, food security and livelihoods; zoonosis with high fatality; pandemic threat if it adapts to human-to-human spread; One Health and WOAH-FAO-WHO coordination", 2.5)],
       """Epidemiology: avian influenza is caused by influenza A viruses (family Orthomyxoviridae), classified by their haemagglutinin (H1-H16) and neuraminidase (N1-N9) proteins. Wild waterfowl are the natural reservoir and carry low-pathogenic viruses; H5 and H7 viruses can mutate in poultry into highly pathogenic forms. Chickens and turkeys die quickly with very high mortality, while ducks can carry and shed HPAI virus with few signs. The virus survives for weeks in cold water and faeces. Spread follows migration routes, the poultry trade, live bird markets and the movement of people, vehicles and equipment. Highly pathogenic H5N1 emerged in Hong Kong and China (1996-97), spread widely in Asia from 2003 and then to Europe, Africa and later the Americas; Bhutan has had H5N1 outbreaks since 2010, mostly linked to border areas and trade. The virus keeps changing by mutation (drift) and by mixing with other influenza viruses (reassortment).
Global significance: it causes huge economic losses through deaths and culling of hundreds of millions of birds and trade bans, harming food security and poor farmers' livelihoods; it is a zoonosis with a high case-fatality rate in people; and it is a pandemic threat if it gains the ability to spread easily between people. It is therefore a WOAH-listed notifiable disease, controlled through the One Health approach with WOAH, FAO and WHO coordinating surveillance, reporting and preparedness."""),
], issues=["Bhutan outbreak history and figures should be checked by an expert."])
Q += case("vet2011", 3, T, LAP.format(n=3, sub="indications, preoperative considerations, restraint and anaesthesia"), items=[
    it("1. What are the indications for carrying out a flank laparotomy in a cow?", 5,
       [("Rumenotomy (traumatic reticuloperitonitis/ foreign body, frothy bloat or impaction, toxic feed removal)", 1),
        ("Caesarean section (dystocia - oversized or malpositioned fetus, uterine torsion not corrected, narrow pelvis)", 1),
        ("Displaced abomasum (left/ right) - omentopexy/ abomasopexy; abomasal volvulus", 1),
        ("Intestinal obstruction - intussusception, volvulus, caecal dilatation/ torsion; exploratory laparotomy for undiagnosed abdominal disease", 1),
        ("Others: uterine torsion correction, ovariectomy, abdominal masses/ adhesions, rumen fistula, biopsy", 1)],
       """Flank laparotomy (opening the abdomen through the flank, usually in the standing cow) is indicated for:
1. Rumenotomy - removing foreign bodies (traumatic reticuloperitonitis, plastics), relieving frothy bloat or impaction, emptying toxic feed.
2. Caesarean section - dystocia from an oversized or malpositioned calf, an uncorrectable uterine torsion or a narrow birth canal.
3. Displaced abomasum (left or right) and abomasal volvulus - omentopexy or abomasopexy.
4. Intestinal obstruction - intussusception, volvulus, caecal dilatation or torsion.
5. Exploratory laparotomy when the cause of abdominal disease is unknown; also uterine torsion correction, removal of abdominal masses, ovariectomy and placing a rumen fistula."""),
    it("2. What are the preoperative considerations that a surgeon will make before carrying out the surgery?", 5,
       [("Patient: full clinical examination - temperament, condition, hydration, shock, heart/ lungs, pregnancy, ability to stand; prognosis and economic value discussed with the owner; consent", 1.5),
        ("Stabilisation: fluids, correct electrolyte/ acid-base, calcium; fasting 12-24 h (feed) and water withheld some hours where possible to reduce rumen fill and bloat; except emergencies", 1.5),
        ("Site and approach: left or right flank by the condition; standing or recumbent; clean, well-lit area or crush, help available; clip, scrub and disinfect the site; sterile instruments, drapes, sutures; antibiotic and tetanus cover", 2)],
       """Before surgery the surgeon considers:
1. The patient: a full clinical examination - general condition, temperament, hydration and shock, heart and lungs, rumen function, stage of pregnancy, and whether the cow can stand throughout surgery; diagnosis and prognosis, value of the animal and cost, discussed with the owner, whose consent is obtained.
2. Stabilisation: correct dehydration, electrolyte and acid-base problems and low calcium with fluids before operating; withhold feed for 12-24 hours (and water for some hours) when it is not an emergency, to reduce rumen fill and the risk of bloat and regurgitation.
3. Approach and facilities: choose the left or right flank according to the condition; standing (in a crush or tied) or recumbent; a clean, sheltered, well-lit place and enough helpers; clip, wash and disinfect the site; sterile instruments, drapes, swabs and suture materials ready; plan anaesthesia, antibiotic and tetanus cover and pain relief."""),
    it("3. Describe the types of restraint and anaesthesia that are available.", 10,
       [("Physical restraint: crush/ chute or tying to a post, halter, nose tongs/ bulldog clamp, tail restraint, casting with ropes (Reuff's/ Burley method) for recumbency; leg ropes", 2.5),
        ("Chemical restraint/ sedation: xylazine (low dose 0.05-0.1 mg/kg IM so the cow stays standing; cattle are very sensitive), detomidine; avoid deep sedation in standing surgery", 1.5),
        ("Local/ regional anaesthesia with 2% lignocaine: inverted L block; line (linear) infiltration; proximal paravertebral (Farquharson/ Hall/ Cambridge - T13, L1, L2); distal paravertebral (Magda/ Cakala); epidural (caudal for straining; high/ lumbosacral rarely)", 4),
        ("General anaesthesia: rarely in cattle (rumen tympany, regurgitation, aspiration); if used - fasting, intubation, ketamine/ xylazine or guaifenesin-ketamine-xylazine induction, isoflurane; sternal/ lateral position with head down", 2)],
       """Restraint:
- Physical: a crush or chute, or tying the cow to a post or wall with a halter; nose tongs (bulldog clamp), tail restraint and leg ropes; for recumbent surgery, casting with ropes (Reuff's or Burley method) on soft ground.
- Chemical (sedation): xylazine at a low dose (about 0.05-0.1 mg/kg IM, cattle are very sensitive) so that the cow stays standing, or detomidine; heavy sedation is avoided for standing laparotomy because the cow may lie down.
Anaesthesia (most flank laparotomies are done standing under local or regional anaesthesia with 2% lignocaine):
- Inverted L block: infiltration along the caudal edge of the last rib and below the transverse processes of the lumbar vertebrae, blocking the nerves entering the operating field.
- Line (linear) infiltration along the incision line - simple but more drug, oedema and poorer muscle relaxation.
- Proximal paravertebral block (Farquharson, Hall or Cambridge technique) of spinal nerves T13, L1 and L2 near the intervertebral foramina - good analgesia and relaxation of the whole flank with little drug.
- Distal paravertebral block (Magda, Cakala technique) at the ends of the lumbar transverse processes.
- Caudal epidural to stop straining (for example in caesarean section); high (lumbar) epidural is rarely used because the cow goes down.
- General anaesthesia is seldom used in cattle because of rumen bloat, regurgitation and aspiration; when needed, the cow is fasted, induced (e.g. ketamine with xylazine or 'triple drip'), intubated and maintained on isoflurane with the head lowered."""),
], issues=["Doses are standard textbook values: an expert should check them."])
Q += case("vet2011", 4, T, LAP.format(n=4, sub="medication, surgical procedure and after-care"), items=[
    it("1. What type of medication will you use before and during surgery and explain why?", 5,
       [("Antibiotics before surgery (e.g. procaine penicillin, penicillin-streptomycin, oxytetracycline) - prevent peritonitis and wound infection; tetanus antitoxin/ toxoid", 1.5),
        ("NSAID (flunixin meglumine, meloxicam) - pain, inflammation, endotoxaemia; sedative if needed (low-dose xylazine)", 1),
        ("Local anaesthetic (lignocaine 2%, with/ without adrenaline) for the blocks; IV fluids, calcium, electrolytes for shock or dehydration", 1.5),
        ("During surgery: intraperitoneal/ local antibiotic, oxytocin (caesarean) to contract the uterus, tocolytic (clenbuterol) to relax uterus during caesarean, fluids", 1)],
       """Before surgery: broad-spectrum antibiotics (e.g. procaine penicillin with streptomycin, or oxytetracycline) to prevent peritonitis and wound infection, since the abdomen is opened in field conditions; tetanus antitoxin or toxoid; an NSAID such as flunixin meglumine or meloxicam for pain, inflammation and endotoxaemia; low-dose xylazine if the cow is nervous; intravenous fluids, calcium and electrolytes to correct dehydration and shock.
During surgery: 2% lignocaine for the regional block (topped up as needed); antibiotics may be placed in the abdomen or uterus; in caesarean section a tocolytic (clenbuterol) relaxes the uterus to deliver the calf and oxytocin afterwards contracts it and expels the placenta; fluids continue in a weak cow. Each drug is used to keep the cow pain-free and stable, to prevent infection, and to make the operation easier and safer."""),
    it("2. Describe the actual surgical procedure for a flank laparotomy in a cow including the names of the muscle layers between the skin and the peritoneum and suture pattern as well as the type and size of suture material that you will use.", 10,
       [("Site: left (or right) paralumbar fossa, vertical incision 20-30 cm, starting about 5 cm below the transverse processes, midway between the last rib and the tuber coxae; after clipping, scrubbing, block and draping", 2),
        ("Layers: skin, subcutaneous tissue, external abdominal oblique, internal abdominal oblique, transversus abdominis muscle, transverse fascia/ peritoneum; incise muscles in the line of the skin (or split along fibres), lift and nick the peritoneum, extend with scissors; carry out the procedure", 3),
        ("Closure: peritoneum + transversus in simple continuous pattern with absorbable (chromic catgut/ polyglactin) size 1-2; internal oblique and external oblique in simple continuous (or each layer) with absorbable size 2; eliminate dead space", 3),
        ("Skin: non-absorbable (nylon/ braided silk/ polyamide) size 2-3, interrupted (horizontal mattress or Ford interlocking) pattern; clean, apply antiseptic; sutures removed after 10-14 days", 2)],
       """1. Preparation: the cow is restrained standing; the left (or right) flank is clipped, scrubbed and disinfected, the regional block is given and the site draped.
2. Incision: a vertical skin incision 20-30 cm long in the paralumbar fossa, starting about 5 cm below the lumbar transverse processes and midway between the last rib and the point of the hip (tuber coxae).
3. Layers between skin and peritoneum, in order: skin; subcutaneous tissue (and the thin cutaneous trunci muscle); external abdominal oblique muscle; internal abdominal oblique muscle; transversus abdominis muscle (with its aponeurosis); transverse fascia; peritoneum. The muscles are cut in the line of the skin incision (or split along their fibres - grid approach), bleeding is controlled, and the peritoneum is lifted with forceps, nicked and opened with scissors over the fingers.
4. The intended procedure is carried out (e.g. exploration, rumenotomy, caesarean section, omentopexy).
5. Closure: peritoneum and transversus abdominis together with a simple continuous suture of absorbable material (chromic catgut or polyglactin 910, size 1-2 USP); internal and external oblique muscles closed in one or two layers with simple continuous absorbable sutures (size 2), avoiding dead space; subcutaneous tissue closed if needed; skin closed with non-absorbable material (nylon, polyamide or braided silk, size 2-3) in a Ford interlocking continuous or interrupted horizontal mattress pattern. The wound is cleaned and covered with antiseptic spray; skin sutures are removed after 10-14 days."""),
    it("3. What post-operative treatment will you give the cow and what advice will you give to the farmer?", 5,
       [("Antibiotics 3-5 days, NSAID for pain 2-3 days, fluids/ calcium if needed; tetanus cover; fly repellent on the wound", 2),
        ("Monitor appetite, rumination, temperature, dung, milk yield; wound check for swelling/ discharge (seroma, abscess), peritonitis; observe withdrawal periods for milk and meat", 1.5),
        ("Advice: clean, dry, separate pen; good-quality hay and water, concentrates slowly; restrict exercise for 2-3 weeks; keep the wound clean, no licking or rubbing; call if fever, swelling or off-feed; suture removal in 10-14 days", 1.5)],
       """Post-operative treatment: continue antibiotics for 3-5 days and an NSAID (flunixin or meloxicam) for 2-3 days for pain and inflammation; fluids, calcium or electrolytes if the cow is weak or not eating; tetanus protection; fly repellent around the wound. Check her daily - temperature, appetite, rumination, dung, milk yield and the wound (swelling, discharge, seroma or abscess) - and watch for signs of peritonitis.
Advice to the farmer: keep the cow in a clean, dry, separate pen; give good hay and clean water and bring back concentrates slowly; restrict exercise for 2-3 weeks; keep the wound clean and stop other animals licking it; follow the milk and meat withdrawal periods of the drugs; call the veterinarian at once if she goes off feed, has a fever or the wound swells or discharges; skin sutures are removed after 10-14 days."""),
], issues=["Doses, suture sizes and steps are standard textbook values: an expert should check them."])

PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (answer any five)", "type": "short_answer", "count": 6, "marks_each": 6, "answer_any": 5},
    {"title": "Section B: Long answer questions (answer any TWO)", "type": "passage", "count": 4, "marks_each": 20, "answer_any": 2},
]
