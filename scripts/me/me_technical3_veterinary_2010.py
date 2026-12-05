"""ME Technical Paper III (Subject Specialisation Paper), Veterinary Science, BCSE 2010 - real paper (RCSC PDF; exam held
24 November 2010; cover 'BHUTAN CIVIL SERVICE EXAMINATION (BCSE) 2010 ... PAPER III: SUBJECT SPECIALIZATION PAPER for
B.V.Sc. & AH'). The PDF has a text layer; the cover states 10 pages and all 10 are present (instructions, MCQs on pages
2-6, short answers on pages 7-8, the two long questions (cases) on pages 9-10). No figures or tables in this paper.
Re-laid to the 2025 Veterinary Science layout (the latest): 30 MCQs; Part II any 5 of 6 short answers x 6; Section B any 2
of 4 long questions x 20. The 2010 paper had 30 MCQs, four short answers x 5 (parts printed without marks) and two
50-mark cases (Case 1: dystocia in a Jersey cow past term; Case 2: repeat breeding and a long calving interval in a herd of
15 Jersey cows).
MCQ repeats of questions already live for Veterinary Science (recorded as 2010 appearances, NOT loaded and NOT padded): 3
(where renal calculi are found = live 'Lodgement site of renal calculi:'), 6 (meaning of 'pathognomonic' = live MCQ), 26
(giardiasis is a parasite of the gastrointestinal system = live 'Giardiasis is the parasite of').
Kept although similar: MCQ 2 (hosts of Dirofilaria immitis) - the live MCQ asks which parasite causes heartworm disease;
MCQ 4 (first animal isolate of influenza A H1N1) - the live MCQ asks the difference between H1N1 and H5N1; MCQ 21
(indications for atropine in CPCR) - the live MCQ asks why atropine is given with xylazine.
Replaced (marked new): 8 (principal function of glycosaminoglycans - 'hold connective tissue together' and 'synovial
membrane nutrition' are both defended in the source quizzes, so no single clean key) -> N1; 22 ('another name for the
fibula' keyed 'brooch bone' - the accepted other name is 'calf bone'; 'brooch' is only the Latin meaning of fibula
(Britannica, 'Fibula', https://www.britannica.com/science/fibula-bone ; Merriam-Webster 'fibula') - no correct option) ->
N2. 25 real + 2 new = 27 MCQs load.
Kept after checking: MCQ 27 keyed 26-50 breaths/minute - the Merck Veterinary Manual table 'Resting Respiratory Rates'
gives dairy cow 26-50 (https://www.merckvetmanual.com/multimedia/table/resting-respiratory-rates); other sources give lower
ranges (e.g. 18-28), FLAGGED for the expert. MCQ 10 keyed 36-72 h (Merck: acute kidney injury follows ethylene glycol
ingestion in 36-72 h in dogs, 12-24 h in cats). MCQ 20 keyed pachyleptomeningitis (inflammation of the dura mater and the
pia mater - Dorland). MCQ 30 'Just watch it' (the well-known surgical oncology warning).
MCQ tidy-ups: 13 'Epilesy' -> 'epilepsy'; 19 option d 'Bronchonomia' -> 'bronchopneumonia'; 20 option a
'Pachymaningiopathy' -> 'Pachymeningopathy'; 29 'Doxycyline' -> 'Doxycycline'; 8/9 'principle' -> 'principal' and 'WHAT'
written in lower case; 28 options kept as printed.
Short answers (5 -> 6 marks; the paper printed no part marks): SAQ 1 heartworm (a-e, 1+1+1+1+2); SAQ 2 rabies: part c
('describe briefly the mechanism of spread of rabies virus') repeats the live long question 'Describe the modes of
transmission of rabies' (rabid cow at Samdrupjongkhar) - left out (recorded); a (2) and b (4) load. SAQ 3 poisoning with
flea and tick products (2+2+2). SAQ 4 (blood oozing from the natural orifices of a dead cow - anthrax): parts a ('What is
the disease in question?') and c ('Do you perform post-mortem of the cow, and why?') repeat the live 2013 short answer
(herd of 15 dairy cows) parts a ('tentative diagnosis') and b ('Would you recommend post-mortem examination and why?') -
left out (recorded); parts b, d, e load as a, b, c (2+2+2). The live anthrax short answer 'A farmer reports that one of his
cows died suddenly overnight ...' is a NEW question written by Claude, so the real 2010 parts are kept beside it. Two new
short answers (frothy bloat, blackleg; marked new) complete the six-question layout.
Section B (50 + 50 -> four 20-mark long questions):
Case 1 (dystocia): part c ('What are the different causes that lead to the above condition?') repeats the live long
question 'What are the causes of dystocia in a cow?' (Dystocia in a Jersey heifer) and part f (the surgical procedure in
detail - caesarean section) repeats the live 'Describe the procedure for caesarean section in the cow' (Question 3,
procedure) - both left out (recorded). Question 1 = a (condition and preparation) 6, b (contributing factors) 6, d
(non-surgical measures) 8; Question 2 = e (surgical methods, preferred method, advantages and disadvantages) 10, g
(complications and precautions) 10. Kept although similar: the live 'List all possible non-surgical and surgical
procedures' (4 marks) and the live caesarean indications/ after-care question - 2010 d, e and g ask for the methods in
detail, the choice of operation and its pros and cons, and complications with prevention.
Case 2 (repeat breeding): the last printed bullet 'He expectss from now the farmer is expecting all other dry cows' is an
unfinished sentence and is left out. Question 3 = a, b, c, d, e (4 each); Question 4 = f, g, h, i (5 each). Kept although
similar: g (contributing factors and treatment of retained placenta) beside the live RoP short answer (first line of action,
consequences, prevention, traditional method) and the live 'complete process of fixing the retained placenta'.
To check by an expert: MCQ 27 (respiratory rate range), drug doses throughout (standard textbook values), BCS targets,
ideal dry:milking ratio and calving-interval figures (common extension guidance, not Bhutan rules).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy, json as _json
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Veterinary Science): BCSE 2010, batch 1"
GROUP_TAG = "vet2010"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "veterinary-science"
ADDS_TO_PAPER = True  # 2025 is the latest Veterinary Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2010 Main Examination, Technical Paper III, Veterinary Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Veterinary Science"

_M = [  # repeats 3, 6, 26 are not listed
    (1, "A clinical sign indicating the onset of a disease:", ["Fever", "Prodrome", "Prognosis", "Diagnosis"]),
    (2, "Dirofilaria immitis is found in which animals?", ["Dogs and Cats only", "Ferrets, Foxes and Wolves", "Horses and Sea lions", "All above animals"]),
    (4, "The animal cases of Influenza type A H1N1 virus was isolated first from which animal?", ["A pig", "Turkeys", "Ferrets", "A Cat"]),
    (5, "What are the functions of Pancreas?", ["Endocrine", "Exocrine", "Endocrine and Exocrine", "Neither endocrine or exocrine"]),
    (7, "Pyrethrin is a plant extract that can be used to kill fleas. What plant is it an extract of?", ["Hemlock", "Chrysanthemum", "Flea Bane", "Echinacea"]),
    (8, "What is the principal function of glycosaminoglycans (GAGs) in the body?", ["Enhance uptake of Vit. E", "Control free radical", "Hold connective tissue together", "Synovial membrane nutrition"]),
    (9, "A high level of glycosaminoglycans helps the body hold more of what, to increase the flexibility, cushioning, and resiliency of joints?", ["Vitamins", "Amino sugars", "Water", "Fatty acids"]),
    (10, "Acute renal (kidney) failure as a result of Ethylene Glycol toxicity usually occurs how long after ingestion in the Dog?", ["12 - 24 hours after ingestion", "36 - 72 hours after ingestion", "5 days after ingestion", "This rarely, if ever, happens in the cat"]),
    (11, "The supporting cells of the central nervous system, made up of astrocytes, oligodendrocytes and microglia is:", ["Glia", "Glioma", "Glioblast", "Gliacyst"]),
    (12, "Ringworm is the common name for which of the following?", ["Dermatomyiasis", "Dermatofibrosis", "Dermatophytosis", "Dermatochalisis"]),
    (13, "Idiopathic epilepsy is caused by what?", ["Some poisons", "Previous head trauma", "Viral or bacterial infection", "The cause is unknown"]),
    (14, "Which of the following is an apatite urolith:", ["Cystine urolith", "Clover urolith", "Oxalate urolith", "Calcium phosphate urolith"]),
    (15, "Dopamine is an agent that can be used to enhance urine production. Which of the following actions are not seen as a result of administering this drug?", ["Decreased Cellular Edema", "Increased renal blood flow", "Increased Natriuresis", "Increased Glomerular Filtration rate"]),
    (16, "Which type of hypersensitivity involves sensitized T lymphocytes that react with cell bound or associated antigen and release lymphokines, causing mononuclear cell accumulation, tissue damage and inflammation, typically manifesting at least 24 hours after exposure to antigen:", ["Type I", "Type II", "Type III", "Type IV"]),
    (17, "A diagnosis made by examining the urine:", ["Urocrisia", "Uroclepsia", "Urodynamics", "Urochezia"]),
    (18, "A hormone secreted by the anterior pituitary that promotes the growth of mammary tissue, and stimulates & sustains milk production in postpartum mammals.", ["Oxytocin", "Prolactin", "Estrogen", "Progesterone"]),
    (19, "Which of the following types of pneumonia best describes the existence of pneumonic pasteurellosis in cattle:", ["Interstitial Pneumonia", "Granulomatous Pneumonia", "Fibrinous Bronchopneumonia", "Suppurative Bronchopneumonia"]),
    (20, "Inflammation of the dura mater and pia mater:", ["Pachymeningopathy", "Pachygyria", "Pachymeningitis", "Pachyleptomeningitis"]),
    (21, "What are the indications for the use of atropine in cardiopulmonary-cerebral resuscitation?", ["Asystole, ventricular fibrillation", "Sinus bradycardia, asystole", "Electromechanical dissociation", "Ventricular flutter, ventricular fine fibrillation"]),
    (22, "What is another name for the fibula?", ["Aitch-bone", "Brooch bone", "Shankbone", "Prefrontal bone"]),
    (23, "When does a mare ovulate?", ["Near the end of estrus", "Third estrus day", "12 hours after estrus begins", "30 hours after estrus begins"]),
    (24, "Which one is an antiemetic drug?", ["Syrup of ipecac", "Hydrogen peroxide", "Acepromazine", "Apomorphine"]),
    (25, "Capnocytophaga infection principally involves which animals?", ["Cattle, swine and poultry", "Horses", "Cats and dogs", "Rodents"]),
    (27, "What is the resting respiratory rate of a dairy cow?", ["32-58 breaths/minute", "16-40 breaths/minute", "26-50 breaths/minute", "10-14 breaths/minute"]),
    (28, "Dracunculus is …", ["A type of mange caused by the parasitic larval stage of mites of the family Trombiculidae", "A rare skin worm infestation that causes a short-term skin infection.", "An infection caused by a species of roundworm found mainly in the connective tissue beneath the skin of the legs.", "A clinical condition in which skin is oversensitive to sunlight."]),
    (29, "A seven-day washout period of which common drug should be respected before surgery?", ["Carprofen", "Aspirin", "Doxycycline", "Pet-Tabs"]),
    (30, "What do surgeons consider the three deadliest words in tumor management?", ["Just watch it.", "Let it grow", "It’s not malignant", "It’s a lipoma"]),
]
MCQ = _json.dumps([{"n": n, "stem": s, "opts": o} for n, s, o in _M], ensure_ascii=False)

KEY = {
    1: ("b", "A prodrome is an early sign or symptom (such as malaise or mild fever) that marks the onset of a disease before its typical signs appear; prognosis is the forecast of outcome."),
    2: ("d", "Dirofilaria immitis mainly infects dogs, but cats, ferrets, foxes, wolves and coyotes, sea lions and occasionally horses (and rarely people) can be infected."),
    4: ("a", "Influenza A H1N1 was first isolated from pigs (swine influenza, Shope 1931); the 2009 pandemic H1N1 also had genes of swine origin."),
    5: ("c", "The pancreas is both exocrine (digestive enzymes and bicarbonate into the duodenum) and endocrine (insulin, glucagon and somatostatin from the islets)."),
    7: ("b", "Pyrethrins are natural insecticides extracted from the dried flowers of the pyrethrum daisy, Chrysanthemum (Tanacetum) cinerariaefolium."),
    9: ("c", "GAGs are strongly negatively charged and attract water; the water they bind gives cartilage and joint fluid their cushioning and resilience."),
    10: ("b", "In dogs, acute kidney injury from ethylene glycol (calcium oxalate deposition) develops about 36-72 hours after ingestion; in cats it is faster, 12-24 hours."),
    11: ("a", "Glia (neuroglia) are the supporting cells of the CNS - astrocytes, oligodendrocytes, microglia and ependymal cells; a glioma is a tumour of glia."),
    12: ("c", "Ringworm is dermatophytosis, a fungal infection of keratin (skin, hair, claws) by Microsporum and Trichophyton species."),
    13: ("d", "Idiopathic (primary) epilepsy means recurrent seizures with no identifiable cause; a genetic basis is suspected in many breeds."),
    14: ("d", "Apatite is a calcium phosphate mineral (hydroxyapatite, carbonate apatite); apatite uroliths are calcium phosphate uroliths."),
    15: ("a", "Dopamine at low doses dilates renal vessels, increasing renal blood flow, GFR and sodium excretion (natriuresis); a decrease in cellular oedema is not one of its actions."),
    16: ("d", "Type IV (delayed-type, cell-mediated) hypersensitivity is mediated by sensitised T cells releasing lymphokines; it appears 24-72 hours after exposure (e.g. tuberculin test)."),
    17: ("a", "Urocrisia is diagnosis made by examining the urine."),
    18: ("b", "Prolactin from the anterior pituitary promotes mammary development and starts and maintains milk secretion; oxytocin (posterior pituitary) causes milk let-down."),
    19: ("c", "Pneumonic pasteurellosis (shipping fever, Mannheimia haemolytica/ Pasteurella multocida) is a fibrinous (lobar) bronchopneumonia, mainly of the cranioventral lungs."),
    20: ("d", "Pachyleptomeningitis is inflammation of the dura mater together with the pia (and arachnoid) mater; pachymeningitis is inflammation of the dura mater only."),
    21: ("b", "Atropine (anticholinergic) is used in CPCR for sinus bradycardia and vagally induced asystole; ventricular fibrillation is treated by defibrillation."),
    23: ("a", "The mare ovulates towards the end of oestrus, about 24-48 hours before oestrus ends; because oestrus length varies, follicles are followed by palpation or ultrasound."),
    24: ("c", "Acepromazine, a phenothiazine, blocks dopamine receptors in the chemoreceptor trigger zone and is antiemetic; ipecac, hydrogen peroxide and apomorphine induce vomiting."),
    25: ("c", "Capnocytophaga canimorsus and C. cynodegmi live in the mouths of dogs and cats; people can be infected through bites or licks."),
    27: ("c", "The Merck Veterinary Manual table of resting respiratory rates gives 26-50 breaths per minute for the dairy cow (beef cattle and other sources give lower values)."),
    28: ("c", "Dracunculus (guinea worm, D. medinensis) is a nematode whose females live in the subcutaneous connective tissue, mostly of the legs, and emerge through a blister."),
    29: ("b", "Aspirin irreversibly blocks platelet cyclo-oxygenase for the life of the platelets (about 7-10 days), so it is stopped about a week before surgery to avoid bleeding."),
    30: ("a", "'Just watch it' - waiting on a lump without a diagnosis (fine-needle aspirate or biopsy) lets a malignant tumour grow and spread; surgical oncologists call these the three deadliest words."),
}
T = TOPIC
saq6 = lambda *a, **k: saq(*a, marks=6, **k)
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "Which hormone, given as an injection, causes regression (luteolysis) of a functional corpus luteum in the cow and is used to synchronise oestrus?", ["Prostaglandin F2 alpha", "Progesterone", "Oxytocin", "Follicle stimulating hormone"], "a",
            "PGF2alpha (natural dinoprost or analogues such as cloprostenol) lyses a mature corpus luteum (from about day 5-6 of the cycle), so the cow returns to oestrus in 2-5 days; it is used for oestrus synchronisation and to end unwanted pregnancy or treat pyometra."),
    new_mcq(2, T, "Surra, a disease of horses, cattle, camels and dogs, is caused by which parasite?", ["Trypanosoma evansi", "Babesia bigemina", "Theileria annulata", "Anaplasma marginale"], "a",
            "Surra is caused by the blood protozoan Trypanosoma evansi, transmitted mechanically by biting flies such as Tabanus and Stomoxys; signs are fever, anaemia, weight loss and oedema."),
]
Q += [
    saq6(1, T, """Heartworms are large worms that live mostly in the heart of animals, and there have been rare reports that this worm affects human beings also, though they are not natural hosts for the worm.
a) What are the most common hosts of the worm? Name four other animals that are susceptible to this worm. (1 mark)
b) What is the other name for this heartworm, and mention the site of infection in human beings. (1 mark)
c) Describe the mechanism of how the worms spread from animal to animal. (1 mark)
d) Highlight briefly the signs of heartworm disease in the most common hosts. (1 mark)
e) How do you diagnose and treat heartworm disease? (2 marks)""",
        [("a) Dogs (and other canids) are the main/ definitive hosts; also cats, ferrets, foxes, wolves/ coyotes, sea lions (any four)", 1),
         ("b) Dirofilaria immitis (canine heartworm); in people immature worms lodge in the lungs (pulmonary arteries) forming 'coin lesions' (pulmonary dirofilariasis)", 1),
         ("c) Mosquito vector (Culex, Aedes, Anopheles): takes microfilariae in blood; L1 develop to infective L3 in the mosquito in about 2 weeks; L3 enter a new host when the mosquito feeds, migrate in tissues and reach the pulmonary arteries/ heart as adults in about 6 months", 1),
         ("d) Chronic cough, exercise intolerance, tiring, weight loss, dyspnoea, syncope; right-sided heart failure - ascites, distended abdomen; caval syndrome (haemoglobinuria, collapse); in cats vomiting, cough, sudden death", 1),
         ("e) Diagnosis: antigen test (ELISA for adult female antigen), microfilariae on blood smear/ modified Knott's test, radiography and echocardiography", 1),
         ("e) Treatment: stabilise and restrict exercise; doxycycline (Wolbachia) and a macrocyclic lactone, then melarsomine injections (adulticide); microfilaricide; surgery for caval syndrome; monthly preventive (ivermectin, milbemycin, moxidectin)", 1)],
        """a) The most common (definitive) hosts are dogs and other canids. Other susceptible animals: cats, ferrets, foxes, wolves and coyotes, sea lions and, occasionally, horses.
b) It is Dirofilaria immitis, the canine heartworm. In human beings the worm cannot mature; immature worms are carried to the lungs, where they die in the small pulmonary arteries and form a small nodule ('coin lesion') seen on chest X-ray - pulmonary dirofilariasis.
c) Spread is by mosquitoes (Culex, Aedes, Anopheles). A mosquito feeding on an infected dog takes in microfilariae; they develop to infective third-stage larvae (L3) in the mosquito in about 10-14 days in warm weather. When the mosquito bites another animal, L3 enter through the bite wound, moult in the tissues, and young adults reach the pulmonary arteries and right heart about 6 months later, where they mate and release microfilariae into the blood.
d) Signs in dogs: early infections show none; later a soft chronic cough, tiring on exercise, weight loss, laboured breathing, fainting; then right-sided heart failure with a swollen abdomen (ascites) and enlarged liver; heavy infections cause caval syndrome - sudden collapse, pale gums, red-brown urine (haemoglobinuria). Cats show coughing, asthma-like breathing, vomiting or sudden death.
e) Diagnosis: antigen ELISA/ rapid test (detects adult female worms), microfilariae in a blood smear or by the modified Knott's test, chest radiographs and echocardiography to stage the disease. Treatment: restrict exercise; doxycycline for 4 weeks (kills Wolbachia bacteria in the worms) and a macrocyclic lactone; adulticide melarsomine dihydrochloride injections (the American Heartworm Society three-dose protocol); supportive care (corticosteroids, diuretics); surgical removal for caval syndrome; then lifelong monthly prevention (ivermectin, milbemycin, moxidectin or selamectin).""",
        issues=["Drug protocols follow American Heartworm Society guidance; an expert should check them."]),
    saq6(2, T, """Rabies is a zoonotic disease, a disease that is transmissible from animals to humans. Rabies is known to affect all mammals, including humans.
a) Name the rabies virus. Most commonly, rabies is found in which animals? (2 marks)
b) What are the different stages of rabies? Briefly describe the signs and symptoms exhibited by a rabid dog in the different stages. (4 marks)""",
        [("a) Rabies virus (Rabies lyssavirus), genus Lyssavirus, family Rhabdoviridae - bullet-shaped, enveloped, single-stranded negative-sense RNA", 1),
         ("a) Found most commonly in dogs (source of most human cases in Asia, including Bhutan's southern border areas), also wild carnivores (foxes, jackals, wolves, raccoons, skunks, mongooses) and bats; cattle are dead-end hosts", 1),
         ("b) Prodromal stage (2-3 days): change in behaviour, fever, hiding or unusual friendliness, licking the bite site, dilated pupils", 1),
         ("b) Furious (excitative) stage: restlessness, irritability, biting at objects/ animals/ people, roaming, pica, altered bark, no fear; possible seizures", 1.5),
         ("b) Paralytic (dumb) stage: paralysis of throat and jaw muscles - dropped jaw, drooling of saliva, inability to swallow; ascending paralysis, coma and death usually within 10 days of signs", 1.5)],
        """a) The rabies virus (species Rabies lyssavirus) belongs to the genus Lyssavirus, family Rhabdoviridae; it is a bullet-shaped, enveloped virus with single-stranded, negative-sense RNA. Rabies is found most commonly in dogs, which cause almost all human cases in Asia; it is also maintained in wild carnivores (foxes, jackals, wolves, raccoons, skunks, mongooses) and in bats. Cattle, horses and people are usually dead-end hosts.
b) Stages in a rabid dog:
1. Prodromal stage (about 2-3 days): a change in temperament - a friendly dog may hide or become irritable, a shy dog may become affectionate; slight fever, dilated pupils, licking or chewing the bite site, restlessness.
2. Furious (excitative) stage (1-7 days): the 'mad dog' - restless, roaming, irritable; snaps and bites at objects, animals and people without warning; eats stones and sticks (pica); loses fear; hoarse change in bark; may have seizures. Not all dogs show this stage.
3. Paralytic (dumb) stage: paralysis begins in the head and throat - the lower jaw drops, saliva drools, the dog cannot swallow; paralysis spreads to the limbs, the dog collapses, falls into a coma and dies, usually within 7-10 days of the first signs. Some dogs go directly to this stage (dumb rabies).""",
        issues=["Stage durations are textbook values; an expert should check them."]),
    saq6(3, T, """Poisons (flea and tick products) can be eaten by a pet, absorbed through the skin, and inhaled. Poisonings can mimic many things. Some poisons act immediately; some take days to appear, potentially making diagnosis difficult.
a) What are some common signs seen with poisoning? (2 marks)
b) What should I do if I suspect that my pet has been poisoned? (2 marks)
c) What treatment would you suggest for the different kinds of poisoning narrated above? (2 marks)""",
        [("a) Hypersalivation/ drooling, vomiting, diarrhoea, abdominal pain; muscle tremors, twitching, ataxia, seizures; pinpoint pupils, lacrimation, urination (organophosphate/ carbamate - SLUDGE); dyspnoea; weakness, collapse; skin irritation, paraesthesia (pyrethroids; permethrin toxicity in cats)", 2),
         ("b) Remove the pet from the source, keep calm; do not induce vomiting without advice; take the product/ label and packaging; call the vet or poison helpline at once; wash skin off if spot-on/ dip; bring the animal quickly and note time and amount", 2),
         ("c) Ingested: emesis (if recent, conscious) or gastric lavage, activated charcoal, cathartic; skin: bathe with mild detergent and water (wear gloves), clip hair; inhaled: fresh air, oxygen", 1),
         ("c) Specific/ supportive: atropine (and pralidoxime) for organophosphates, atropine for carbamates; methocarbamol/ diazepam for pyrethroid (permethrin) tremors in cats; IV fluids, temperature control, monitoring", 1)],
        """a) Common signs of poisoning: excessive drooling, vomiting, diarrhoea and abdominal pain; muscle tremors, twitching, incoordination and seizures; very small (pinpoint) pupils, watering eyes, frequent urination and slow heart rate (organophosphate or carbamate flea products - the SLUDGE signs); difficulty breathing; weakness, depression or collapse; skin irritation, itching or a burning feeling where a spot-on was applied; in cats given a dog permethrin product - severe twitching, tremors and fits; high or low body temperature.
b) If I suspect poisoning: move the pet away from the poison and keep other animals away; stay calm and keep the pet quiet and warm; do not give milk, salt or home remedies and do not make it vomit unless the veterinarian says so; collect the product, its label and container (and any vomit); call the veterinarian (or a poison helpline) at once, telling what, how much and when; if a product is on the skin, wash it off with mild dishwashing liquid and lukewarm water, wearing gloves; take the animal to the clinic quickly.
c) Treatment by route: (1) eaten - induce vomiting within 1-2 hours if the animal is alert and the poison is not corrosive (apomorphine in dogs, xylazine or dexmedetomidine in cats), or gastric lavage under anaesthesia, then activated charcoal (1-4 g/kg) and a cathartic; (2) skin - bathe repeatedly with mild detergent, clip matted hair; (3) inhaled - fresh air and oxygen. Specific and supportive treatment: organophosphates - atropine (about 0.2-0.5 mg/kg, part IV, rest IM/SC) and pralidoxime; carbamates - atropine; pyrethroid (permethrin) toxicity in cats - methocarbamol, diazepam or barbiturate for tremors and seizures, plus bathing; intravenous fluids, temperature control, monitoring of breathing and heart, and nursing until recovery.""",
        issues=["Doses are standard textbook values; an expert should check them."]),
    saq6(4, T, """A farmer reports to a Livestock Extension Agent that there has been a dead carcass of a cow in his field, and blood is oozing out from the natural orifices of the carcass. The farmer seeks advice on whether the carcass could be consumed.
a) What is the causative agent of the disease in question and how does it survive? (2 marks)
b) Give your advice to the farmer, with proper justification. (2 marks)
c) Is the disease in question zoonotic in nature? If so, what kinds of disease does it cause? Briefly state the symptoms. (2 marks)""",
        [("a) Bacillus anthracis - Gram-positive, aerobic, spore-forming, capsulated rod (anthrax)", 1),
         ("a) Vegetative bacilli in blood sporulate on exposure to air (opened carcass, spilled blood); spores survive for decades in soil, resist heat, drying and disinfectants; outbreaks follow floods/ drought, digging; 'anthrax districts'", 1),
         ("b) Do NOT eat, skin, sell or open the carcass (meat dangerous to people; opening lets spores form); report to the vet; keep animals and people away; burn or bury deeply (about 2 m, with lime) on the spot", 1),
         ("b) Vaccinate the rest of the herd (spore vaccine; antibiotics to exposed animals first if needed), disinfect the site with 10% formalin/ 5% NaOH, quarantine, PPE for handlers", 1),
         ("c) Yes - zoonotic: cutaneous anthrax (malignant pustule - painless black eschar with oedema; most common), gastrointestinal anthrax (from eating meat - fever, vomiting, bloody diarrhoea, abdominal pain), inhalational ('wool-sorter's disease' - flu-like then severe breathing difficulty, shock); also injection and meningitis", 2)],
        """a) The disease is anthrax, caused by Bacillus anthracis, a large, Gram-positive, aerobic, capsulated, spore-forming rod. In the living animal and in the closed carcass the organism is in the vegetative form; when the carcass is opened or blood is spilled and exposed to air, it forms spores. The spores resist heat, drying, sunlight and many disinfectants and survive in soil for decades; outbreaks recur in the same places ('anthrax districts'), especially after floods, drought or soil digging, when animals take up spores while grazing.
b) Advice: do not eat the meat, do not skin, cut or open the carcass, and do not sell or give it away - people who eat or handle such meat can get anthrax (in Bhutan human cases have followed the eating of meat from dead cattle), and opening the carcass lets spores form and contaminate the ground. Report at once to the veterinary officer. Keep people, dogs and other animals away. Dispose of the carcass where it lies by burning, or by deep burial (at least 2 m) with quicklime, and disinfect the soil and anything contaminated with 10% formalin or 5% sodium hydroxide. The rest of the herd should be checked, treated if exposed (penicillin or oxytetracycline) and vaccinated with the anthrax spore vaccine; the area is quarantined and movement of animals stopped. Anyone handling the carcass wears gloves, mask and boots.
c) Yes, anthrax is zoonotic. Forms in people: (1) cutaneous anthrax (about 95% of cases) - a painless itchy papule that becomes a vesicle and then a black, depressed eschar (malignant pustule) with marked swelling around it, fever, swollen lymph nodes; (2) gastrointestinal anthrax from eating infected meat - fever, nausea, vomiting (sometimes with blood), severe abdominal pain, bloody diarrhoea, sore throat and neck swelling in the oropharyngeal form; (3) inhalational anthrax (wool-sorter's disease) - flu-like illness followed by severe breathing difficulty, chest pain, shock and death; (4) anthrax meningitis can follow any form.""",
        issues=["Disposal depth and disinfectants follow textbook/ WOAH guidance; an expert should check them."]),
    dict(saq6(5, T, """A farmer brings a Jersey cross cow that was put out to graze a lush, wet pasture of clover and lucerne this morning. The cow is uneasy, kicks at her belly, and the left flank is greatly distended; she has stopped eating and breathes with her mouth open.
a) What is your tentative diagnosis and what causes it? (2 marks)
b) How would you treat the cow? (2 marks)
c) How can the condition be prevented in the herd? (2 marks)""",
        [("a) Frothy (primary, pasture/ legume) bloat - ruminal tympany: soluble leaf proteins and saponins of lush legumes form a stable foam that traps fermentation gas, so the cow cannot belch (eructate)", 2),
         ("b) Emergency trocarisation only if life-threatening (does not release foam); anti-foaming agent by stomach tube/ drench - poloxalene, vegetable/ paraffin oil (about 250-500 ml), dimethicone; walk the cow, keep head up; rumenotomy in severe cases; remove from pasture", 2),
         ("c) Prevention: introduce legume pasture gradually, feed hay/ dry roughage before turnout, avoid wet lush legumes, keep grass:legume mix (legume below about 50%), anti-bloat agents (poloxalene, oils) in feed/ water, monensin, tannin-rich forages; watch the herd", 2)],
        """a) Tentative diagnosis: frothy (primary or pasture) bloat - acute ruminal tympany from grazing lush legumes. Soluble leaf proteins, saponins and pectins in young, wet clover and lucerne are rapidly fermented and form a stable froth; gas is trapped in small bubbles and the cow cannot belch it up, so the rumen distends, pressing on the diaphragm and lungs (open-mouth breathing) and on the great veins - death can follow within hours.
b) Treatment: remove the herd from the pasture; pass a stomach tube - little gas comes out in frothy bloat - and give an anti-foaming agent such as poloxalene (25-50 g), vegetable oil or liquid paraffin (about 250-500 ml) or dimethicone (silicone), with dioctyl sodium sulphosuccinate where available; massage the flank and walk the cow gently uphill to help belching. If the cow is collapsing, an emergency rumenotomy (or a large-bore trocar and cannula followed by anti-foaming agent through it) saves life. Afterwards feed hay only for a few days.
c) Prevention: introduce legume pastures slowly; feed dry hay or straw before turning hungry cattle onto legumes and avoid grazing wet, dewy, pre-flowering legumes; keep pastures as a grass-legume mixture with legumes below about half; strip grazing; give anti-bloat agents (poloxalene or oils in feed, water or on the flanks) during danger periods; monensin boluses; sow bloat-safe legumes with tannins; inspect the herd often after turnout.""",
        issues=["New short answer written by Claude; doses are standard textbook values for an expert to check."]), real=False, new=True),
    dict(saq6(6, T, """A farmer in a hill village reports that two of his well-grown young cattle (about 1 year old) died suddenly. Before death one of them was lame on a hind leg, with a swelling of the thigh that crackled when pressed.
a) What is your tentative diagnosis and what is its causative agent? (2 marks)
b) How would you confirm the diagnosis and what treatment can be tried in animals still alive? (2 marks)
c) How can this disease be prevented? (2 marks)""",
        [("a) Blackleg (black quarter) - Clostridium chauvoei, a Gram-positive, anaerobic, spore-forming rod; young well-fed cattle 6 months to 2 years; spores in soil, latent in muscle, activated by bruising", 2),
         ("b) Confirm: swollen dark muscle with rancid-butter smell, gas bubbles; smear/ fluorescent antibody test or PCR on affected muscle, culture; tell from anthrax (do not open if anthrax suspected - blood smear first); treatment: high-dose penicillin early, incision/ drainage of the lesion, NSAIDs, fluids; prognosis poor", 2),
         ("c) Vaccinate all young stock (clostridial/ blackleg vaccine, two doses then yearly, before the risk season); vaccinate the rest of the herd in an outbreak with penicillin cover; burn/ bury carcasses deeply, do not open; avoid digging/ grazing contaminated ground", 2)],
        """a) Tentative diagnosis: blackleg (black quarter), caused by Clostridium chauvoei, a Gram-positive, anaerobic, spore-forming rod. Young, well-grown cattle between 6 months and 2 years are typically affected; spores from soil are eaten, lie dormant in the muscles and germinate when the muscle is bruised or damaged, producing toxins that cause gas gangrene (crepitant swelling) of large muscles, toxaemia and sudden death.
b) Confirmation: the affected muscle is dark red-black, dry and spongy with gas bubbles and a rancid-butter smell; impression smears of muscle show Gram-positive rods, and the fluorescent antibody test or PCR identifies C. chauvoei; culture under anaerobic conditions. Anthrax must be excluded first with a blood smear before any carcass is opened. Treatment of early cases: high doses of penicillin (e.g. procaine penicillin or IV crystalline penicillin), opening and draining the swelling, anti-inflammatory drugs and fluids - but most cases die.
c) Prevention: vaccinate all calves and young stock with a blackleg/ multivalent clostridial vaccine (two doses 4-6 weeks apart, then a yearly booster before the risk season); in an outbreak vaccinate the whole at-risk group at once and give penicillin to cover the period before immunity develops; move animals off the contaminated pasture; dispose of carcasses by burning or deep burial without opening them; avoid soil disturbance on infected land.""",
        issues=["New short answer written by Claude; drug and vaccine schedules are standard textbook values for an expert to check."]), real=False, new=True),
]

DYS = """Question {n}: Dystocia in a Jersey cow past term ({sub})
A farmer has come to you (veterinarian) for an emergency service. A Jersey cow in his farm in its 2nd calving has already passed its normal gestation period. The cow is obviously in great pain and difficulty. He narrates that the labour pain started 8-10 hours ago but parturition has not occurred as yet. The Livestock Extension Agent (LEA) of the area has tried all non-surgical methods known to him, but in vain.
Now, both the cow and the unborn calf are at great risk of death if appropriate emergency measures are not taken immediately. It is a race against time. As a fresh veterinarian, you have to approach the case in question."""
RB = """Question {n}: Repeat breeding in a Jersey dairy herd ({sub})
A farmer complains of repeat breeding and an extended calving to calving interval of 600 days, on average, in his dairy herd of 15 pure Jersey cows. The farmer narrates that:
- On average, the ratio of dry: milch cows in his herd is 10:5.
- Currently, 7 cows in his herd, including 3 cows in milk, are pregnant, and 3 dry and 2 milch cows have been empty for more than 6-7 months now.
- He feeds green grass and karma feed during summer, and hay, paddy straw and karma feed in winter.
- After calving the cows become very weak and do not come to heat before 4-5 months.
- He avails AI services, but the cows very often repeat and require 3-4 AI per calf.
- He often observes cases of retention of placenta (ROP) in his herd.
- Milk production after calving has not exceeded 5 litres/ day per cow in his herd."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, DYS.format(n=1, sub="diagnosis, preparation, contributing factors and non-surgical measures"), items=[
    it("1. As soon as the farmer describes the above situation to you, what do you think is the condition described? Narrate how you would prepare yourself to handle the case.", 6,
       [("Condition: dystocia (difficult calving) with prolonged second stage of labour in a cow past term - possibly an oversized (post-term) calf, malpresentation, uterine torsion or incomplete cervical dilatation; an obstetric emergency", 2),
        ("Preparation: obtain history by phone (time since start, water bag, parts visible, attempts made, cow standing/ down); tell the farmer to keep the cow quiet, clean place, warm water, assistants", 2),
        ("Kit: obstetric chains/ ropes and handles, calf jack, fetotomy wire/ fetotome, caesarean kit (sterile instruments, sutures), lubricant, epidural lignocaine (2%), sedative, oxytocin, calcium, antibiotics, NSAID, IV fluids, disinfectant, gloves/ apron, light; transport ready", 2)],
       """The condition is dystocia (difficult calving): the cow is past her normal gestation period (about 280-285 days in Jersey), has been straining for 8-10 hours, and the second stage has not progressed despite the LEA's efforts. Possible reasons are an oversized post-term calf (fetopelvic disproportion), abnormal presentation, position or posture, uterine torsion, incomplete cervical dilatation or uterine inertia. It is an obstetric emergency - after so many hours the calf may be dying and the cow is exhausted and at risk of uterine rupture.
Preparation: while on the phone, ask how long she has been in labour, whether the water bag has burst, what parts (if any) are visible, what the LEA has done, whether the cow is standing or down; tell the farmer to keep her in a clean, well-lit, sheltered place with clean warm water, soap and two or three helpers, and not to pull further. Take a complete obstetric and surgical kit: calving ropes/ chains and handles, a calf puller, fetotome and wire saw, obstetric lubricant, a sterile caesarean section pack (scalpel, scissors, forceps, needle holder, absorbable and non-absorbable sutures), clippers, antiseptics, 2% lignocaine for epidural and local infiltration, xylazine, oxytocin, calcium borogluconate, IV fluids and giving sets, antibiotics, NSAID, tetanus cover, long gloves, apron and a torch, and arrange help and transport."""),
    it("2. Enlist the factors that contribute to the above condition.", 6,
       [("Maternal: small/ immature pelvis, poor body condition or obesity, weakness/ hypocalcaemia, previous pelvic injury, uterine inertia, uterine torsion, incomplete cervical dilatation, twins", 2),
        ("Fetal: oversized calf - prolonged gestation, bull calf, sire of a large breed (crossbreeding Jersey with large-breed semen), fetal monsters, dead/ emphysematous fetus, malpresentation/ posture", 2),
        ("Management: poor nutrition in late pregnancy, lack of exercise, early breeding of heifers, wrong sire selection, untrained interference (pulling too early, unhygienic handling), stress, disease (brucellosis)", 2)],
       """Factors that contribute to dystocia:
1. Maternal factors: a small or narrow pelvis (breeding too young or small breed), over-fat or very thin cows, weakness from hypocalcaemia or disease, previous pelvic fractures, uterine inertia (primary or secondary to exhaustion), uterine torsion, failure of the cervix or vulva to dilate, and twin pregnancy.
2. Fetal factors: an oversized calf - from prolonged gestation (as in this case), male calves, and Jersey cows inseminated with semen of large breeds; fetal abnormalities and monsters (schistosomus reflexus, hydrocephalus); a dead or emphysematous calf; abnormal presentation, position or posture (e.g. head or legs turned back, breech).
3. Management factors: poor feeding or over-feeding in late pregnancy, lack of exercise, breeding heifers too early, poor choice of sire, stress, diseases causing abortion or uterine infection, and untrained or premature interference (pulling with too much force, unhygienic handling) that injures the birth canal and causes swelling."""),
    it("3. What are the non-surgical measures to solve the problem? Describe the methods for treating the case in question.", 8,
       [("Examination first: general condition, vaginal/ rectal exam - cervix dilatation, torsion, presentation, position, posture, size and viability of calf (reflexes)", 2),
        ("Epidural anaesthesia (2% lignocaine 5-6 ml at first coccygeal space) to stop straining; plenty of lubricant; mutation: repulsion of the calf into the uterus, rotation, version and extension of flexed limbs/ head", 2),
        ("Forced traction with ropes/ chains on limbs and head - by hand, only when the calf fits; pull with straining, downwards, rotate hips in posterior presentation; calf jack with care", 2),
        ("Uterine torsion: rolling of the cow (Schaffer's method with plank), rotation per vaginam; dead calf: fetotomy; incomplete dilatation/ inertia: calcium, oxytocin only when cervix open; supportive fluids, calcium, antibiotics, NSAID; if these fail -> surgery", 2)],
       """Before any treatment, examine the cow: general condition (pulse, temperature, dehydration, recumbency), and a careful clean vaginal (and rectal) examination to assess the cervix (fully open or not), the presence of uterine torsion (twisted vaginal folds), the presentation, position and posture of the calf, its size in relation to the pelvis and whether it is alive (pedal, suck or anal reflexes, heartbeat).
Non-surgical (obstetric) measures:
1. Restraint and epidural anaesthesia (2% lignocaine, about 5-6 ml in the first intercoccygeal space) to stop straining and allow manipulation; generous obstetric lubricant.
2. Mutation - correcting an abnormal presentation, position or posture: repel the calf back into the uterus (between contractions), rotate it to a dorsal position, extend a flexed limb or head by cupping the hoof in the hand, or turn a transverse calf (version).
3. Forced extraction (traction) - once the posture is normal and the calf fits: chains or ropes above the fetlocks and behind the ears, two people pulling in time with the cow's straining, first upward/ outward and then down towards the hocks; in posterior presentation pull quickly once the tail head passes the vulva; rotate the calf 45-90 degrees to pass the hips (hip lock). A calf puller is used gently.
4. Uterine torsion: rolling the cow (with or without a plank on the flank, Schaffer's method) in the direction of the torsion, or rotating the calf per vaginam if the cervix allows.
5. Fetotomy - cutting a dead calf into pieces with a fetotome wire saw when it cannot be delivered whole.
6. Medical support: calcium borogluconate for hypocalcaemia and inertia, oxytocin only when the cervix is fully dilated and the calf normally placed; IV fluids, antibiotics and NSAIDs.
If the calf is too large, the cervix will not dilate, or the torsion cannot be corrected, these measures are stopped before the cow is injured and surgery (caesarean section) is done."""),
], issues=["Doses and obstetric steps are standard textbook values: an expert should check them."])
Q += case(GROUP_TAG, 2, T, DYS.format(n=2, sub="surgical methods and complications"), items=[
    it("1. What are the different surgical methods that can be applied for the case? What is the preferred method of operation? Briefly state the advantages and disadvantages of the method preferred.", 10,
       [("Surgical options: caesarean section (laparohysterotomy) through left flank standing, right flank, ventral midline/ paramedian, left oblique ventrolateral (recumbent); episiotomy for a tight vulva; fetotomy (partial/ total) for a dead calf; (symphysiotomy - rarely)", 3),
        ("Preferred: standing left flank (paralumbar) caesarean under paravertebral or inverted-L block with epidural - for a live oversized calf after failed traction", 2),
        ("Advantages: cow standing, no general anaesthesia, rumen keeps intestines away, easy access to the uterus, low risk of herniation, good asepsis, fast; live calf saved, cow can breed again", 3),
        ("Disadvantages: difficult to exteriorise the uterus with a very large or emphysematous calf (risk of contamination); cow may lie down during surgery; peritonitis, adhesions; needs skilled surgeon and time; cost", 2)],
       """Surgical methods: (1) caesarean section (laparohysterotomy) by different approaches - left paralumbar (flank) in the standing cow, right paralumbar, left oblique ventrolateral or ventral midline/ paramedian with the cow on her side or back; (2) episiotomy, to enlarge a tight vulva; (3) fetotomy (partial or total), to remove a dead calf piecemeal through the birth canal; (4) symphysiotomy is rarely used in cattle.
Preferred method in this case: caesarean section through the left flank with the cow standing (left paralumbar celiotomy), under a paravertebral or inverted-L local block with a caudal epidural, because a past-term calf is probably too large for vaginal delivery and may still be alive.
Advantages: the cow stays standing, so no general anaesthesia or casting is needed; the rumen on the left side holds the intestines out of the way; the uterus is easily reached and the calf can be lifted out; asepsis is easier; the risk of incisional hernia is low; the calf can be delivered alive and the cow kept for future breeding.
Disadvantages: in a large cow or with an oversized or emphysematous calf it can be hard to bring the uterus to the incision, so uterine contents may contaminate the abdomen; a weak cow may lie down during surgery; the risk of peritonitis, adhesions and wound infection; it needs a skilled surgeon, assistants, time and a sterile set-up, and costs more than a vaginal delivery."""),
    it("2. What are the complications expected even if the case is solved after surgical intervention? To avoid such complications, enlist the precautionary measures to be taken by the farmer or farm management.", 10,
       [("Complications in the cow: retained placenta, metritis/ endometritis, peritonitis and adhesions, wound infection/ dehiscence, hernia; haemorrhage, shock; hypocalcaemia/ milk fever, ketosis; uterine prolapse; reduced fertility, repeat breeding, delayed return to heat; death", 3),
        ("Complications in the calf: hypoxia, weak calf, failure of passive transfer (no colostrum), hypothermia, navel ill, injury", 2),
        ("Post-operative precautions: antibiotics and NSAID course, tetanus, fluids/ calcium; clean dry pen, wound care, fly control, suture removal in 10-14 days; watch appetite, temperature, discharge; treat RoP and metritis early", 2.5),
        ("Herd prevention: breed heifers at proper size, suitable (easy-calving) bulls/ semen, good dry-cow feeding (BCS 3-3.5), exercise, minerals, record due dates, observe calving, call vet early, trained help, hygiene; colostrum within 1-2 h for calf", 2.5)],
       """Expected complications even after a successful operation:
- In the cow: retained placenta and metritis/ endometritis (very common after caesarean section or a long dystocia); peritonitis and adhesions; wound infection, seroma, dehiscence or hernia; bleeding and shock; hypocalcaemia (milk fever) and ketosis from stress and poor feeding; uterine prolapse; nerve paralysis (obturator) after a long dystocia; later infertility - delayed return to oestrus, repeat breeding, longer calving interval; death in severe cases.
- In the calf: hypoxia and weakness, failure to suck colostrum (failure of passive transfer), hypothermia, navel ill and injuries from traction.
Precautions for the farmer/ farm:
1. After the operation: complete the antibiotic and anti-inflammatory course, tetanus cover, fluids and calcium as advised; keep the cow in a clean, dry pen with soft bedding; keep the wound clean and protect it from flies; check feed intake, temperature, discharge from the vulva and the wound daily and call the veterinarian early; treat retained placenta and metritis promptly; have the skin sutures removed after 10-14 days; examine the reproductive tract before re-breeding (about 60 days).
2. For the calf: dry it, clear the airways, give 2-4 litres of good colostrum within the first 1-2 hours, dip the navel in iodine and keep it warm.
3. To prevent dystocia in future: breed heifers only when they reach the right size and age; use easy-calving bulls or semen suited to Jersey cows; feed dry cows well but do not let them get too fat (BCS about 3-3.5) and provide minerals; give exercise; record breeding and due dates; watch cows closely at calving and call trained help early instead of pulling with force; keep calving areas clean."""),
], issues=["Standard textbook content: an expert should check it."])
Q += case(GROUP_TAG, 3, T, RB.format(n=3, sub="heat detection, calving interval, herd ratio, body condition and postpartum anoestrus"), items=[
    it("1. Enlist the heat signs suggestive to perform AI, and suggest the ideal time for insemination of a cow after the first onset of heat signs.", 4,
       [("Heat signs: standing to be mounted (true sign), mounting others, restlessness, bellowing, clear stringy mucus from vulva, swollen red vulva, reduced feed intake and milk, sniffing, chin resting, roughed tail hair", 2),
        ("Timing: am-pm rule - seen in heat in the morning, inseminate the same evening; seen in the evening, next morning; about 12 h after onset, in the second half of standing heat (ovulation about 10-14 h after end of heat)", 2)],
       """Heat (oestrus) signs: the cow stands still when mounted by others (standing heat - the most reliable sign); mounts other cows; is restless, bellows and walks more; clear, stringy (bull-string) mucus hangs from the vulva or sticks to the tail; the vulva is swollen, moist and red; she sniffs and licks other cows, rests her chin on them; tail-head hair is ruffled; feed intake and milk yield fall for a day.
Ideal time for AI: the second half of standing heat, about 12 hours after the first heat signs, because ovulation takes place about 10-14 hours after the end of heat (24-30 hours after onset) and sperm need some hours in the tract. In practice the 'AM-PM rule': a cow first seen in heat in the morning is inseminated in the evening of the same day; one first seen in the evening is inseminated the next morning."""),
    it("2. What is the ideal period of insemination after calving, and the acceptable calving to calving interval range in a dairy herd, and how is it achieved?", 4,
       [("First AI from about 45-60 days after calving (voluntary waiting period; uterine involution complete about 40-45 days), conception by 85-110 days", 1.5),
        ("Calving interval target 12-13 months (365-400 days); 600 days is far too long", 1),
        ("How: good transition and post-calving nutrition and minerals, prevent/ treat RoP and metritis, check uterus at 30-40 days, careful heat detection 2-3 times daily, correct AI timing and technique, early pregnancy diagnosis, records, treat anoestrus/ repeat breeders, cull chronic cases", 1.5)],
       """Ideal period: the first insemination is made from about 45-60 days after calving (after the uterus has involuted, about 40-45 days, and normal cycles have resumed), aiming for conception by about 85-110 days after calving. Acceptable calving interval: about 12-13 months (365-400 days) - one calf a year; 600 days, as in this herd, is a great loss of milk and calves.
How to achieve it: feed the cows well before and after calving (enough energy and protein, minerals and vitamins) so that they do not lose much body condition; prevent and treat retained placenta and uterine infection; have every cow examined about 30-40 days after calving; observe for heat at least two or three times a day (with records and heat aids); inseminate at the right time with good semen by a trained technician; diagnose pregnancy early and re-inseminate open cows quickly; treat anoestrus and repeat breeders with veterinary help; keep breeding records; cull cows that remain infertile."""),
    it("3. The ratio of dry: milch cows in the herd is not proper from the perspective of a profitable dairy business. Suggest the ideal ratio and the techniques to implement it.", 4,
       [("Ideal: about 80-85% of cows in milk and 15-20% dry - roughly 1 dry : 4-5 milking (the herd has 10 dry : 5 milch, i.e. 67% dry)", 2),
        ("Techniques: 12-13 month calving interval (305-day lactation + about 60-day dry period); good heat detection/ AI timing; early PD; treat infertility; good feeding to lengthen lactation; plan calving; cull or replace chronic non-breeders/ low yielders; records", 2)],
       """Ideal ratio: in a profitable herd about 80-85% of the cows should be in milk and only 15-20% dry - roughly one dry cow to four or five milking cows. This herd has 10 dry to 5 milking (two-thirds dry), so most cows are being fed without producing milk.
How to implement: (1) aim for one calf per cow per year - a 305-day lactation and a dry period of about 60 days fit a 12-13 month calving interval; (2) improve heat detection, AI timing and early pregnancy diagnosis so cows conceive by about 3-4 months after calving; (3) treat anoestrus, metritis and repeat breeding promptly; (4) feed for longer lactations and higher yields; (5) plan breeding so that calvings are spread through the year; (6) keep records of each cow and cull or replace chronic non-breeders and very low yielders with good heifers."""),
    it("4. What is the ideal body condition score of heifers and cows at the time of insemination and calving? Suggest measures to ensure its practical application.", 4,
       [("On the 1-5 scale: heifers at breeding about 3.0 (and at least about 60% of adult weight), at calving 3.0-3.5; cows at calving 3.0-3.5, at insemination 2.5-3.0 - loss after calving not more than about 0.5-1 unit", 2),
        ("Measures: score cows regularly (dry-off, calving, breeding), group feeding by stage/ BCS, balanced ration with energy, protein, minerals; dry-cow management (no over-fattening); good green fodder/ silage/ hay in winter; deworming; train farmer in scoring; records", 2)],
       """Ideal body condition score (1-5 scale): heifers at first insemination about 3.0 and well grown (about 60% of mature body weight; for Jersey about 230-250 kg at 15-18 months); heifers and cows at calving 3.0-3.5 - neither thin nor fat; cows at insemination after calving about 2.5-3.0, with no more than about 0.5-1 unit of condition lost in early lactation. Thin cows (below 2.5) do not cycle; fat cows (above 4) have more dystocia, milk fever, ketosis and retained placenta.
Practical measures: train the farmer to score his cows (feel the loin, ribs, hooks, pins and tail head) at drying off, calving and breeding and to record it; feed according to stage - extra concentrate and good forage in early lactation, a controlled diet for dry cows, steady growth for heifers; give mineral mixtures and salt; conserve fodder (silage, hay, improved pasture) for winter; deworm regularly; separate thin animals and feed them better."""),
    it("5. Normally, ovulation in cows after calving occurs within 18-24 days. In your opinion, why are the animals in the farm not observed in heat for such a prolonged duration? Suggest measures to reduce the interval between calving and the next insemination.", 4,
       [("Causes: negative energy balance - poor winter feeding (straw), weakness and body condition loss after calving; mineral deficiencies (P, Cu, Co, Se, I) and vitamin A; RoP/ metritis/ pyometra; inactive ovaries, cystic ovaries; silent heat and poor heat detection; parasites; heat stress; suckling", 2),
        ("Measures: better feeding before and after calving, mineral mixture, treat RoP/ metritis early, deworm, post-partum check at 30-40 days, heat observation 2-3 times a day, hormone treatment (GnRH, PGF2alpha, progesterone devices/ Ovsynch) for anoestrus by the vet, early PD", 2)],
       """Why heat is not seen for 4-5 months: (1) negative energy balance - the cows lose much body condition after calving because the diet (paddy straw and little concentrate in winter) cannot meet their needs, so the ovaries stay inactive (true anoestrus); (2) deficiencies of phosphorus, copper, cobalt, selenium, iodine and vitamin A; (3) retained placenta and uterine infections (metritis, pyometra - a persistent corpus luteum); (4) cystic ovaries; (5) silent heat and poor heat detection, especially in winter and in tied cows; (6) internal parasites and other diseases; (7) heat stress or cold stress.
Measures: improve feeding in late pregnancy and early lactation (good forage, concentrate, mineral mixture); prevent and treat retained placenta and metritis; deworm; examine every cow rectally 30-40 days after calving and treat problems (PGF2alpha for pyometra or a persistent corpus luteum, GnRH for cysts, progesterone devices or Ovsynch programmes for anoestrus, under veterinary advice); observe for heat two or three times a day with records; inseminate at the first good heat after 45-60 days."""),
], issues=["Target figures (BCS, ratios, intervals) are common extension guidance, not Bhutan rules: an expert should check them."])
Q += case(GROUP_TAG, 4, T, RB.format(n=4, sub="pregnancy diagnosis, retained placenta, repeat breeding and feeding"), items=[
    it("1. What are the pregnancy tests you can employ for early pregnancy diagnosis, so that non-pregnant animals are re-inseminated well in time?", 5,
       [("Non-return to oestrus (18-24 days after AI) - simple but not reliable alone", 1),
        ("Rectal palpation from about 35-45 days (amniotic vesicle, membrane slip, fluctuating horn), later placentomes, fetus, fremitus", 1.5),
        ("Transrectal ultrasonography from about 26-30 days (fetus, heartbeat, twins, viability)", 1.5),
        ("Laboratory: milk/ plasma progesterone at 21-24 days (low = not pregnant), pregnancy-associated glycoproteins (PAG) in blood/ milk from about 28-30 days; (early pregnancy factor)", 1)],
       """Early pregnancy diagnosis methods:
1. Non-return to oestrus: watching for heat 18-24 days after insemination - cheap but not reliable on its own (silent heats, embryonic death).
2. Milk or plasma progesterone test at 21-24 days after AI: a low level means the cow is not pregnant (very reliable for 'not pregnant'); a high level suggests pregnancy.
3. Transrectal ultrasonography: from about 26-30 days the embryo, its heartbeat and fluid in the uterus are seen; it also detects twins and embryonic death.
4. Rectal palpation by a trained vet from about 35-45 days: asymmetry and fluctuation of the uterine horns, the amniotic vesicle and the 'membrane slip'; later the placentomes, fetus and the fremitus of the middle uterine artery.
5. Pregnancy-associated glycoprotein (PAG) tests in blood or milk from about 28-30 days after AI (and 60 days after calving).
Cows found open are examined, treated if needed and re-inseminated at the next heat (or synchronised)."""),
    it("2. What are the contributing factors of ROP? Suggest the line of treatment for ROP.", 5,
       [("Factors: abortion, premature or induced calving, twins, dystocia/ caesarean section, milk fever (hypocalcaemia), uterine inertia, deficiencies of selenium, vitamin E, vitamin A, carotene, over-fat or thin cows, infections (brucellosis), heat stress, old age", 2.5),
        ("Treatment: do not pull forcibly; leave hanging part, cut off at the vulva; observe; give systemic antibiotics (oxytetracycline, ceftiofur) if fever/ metritis; calcium if hypocalcaemic; NSAID; oxytocin/ PGF2alpha early may help; gentle manual removal only if loose (controversial); uterine pessaries are no longer recommended; hygiene, check at 30 days", 2.5)],
       """Retention of placenta (failure to expel the fetal membranes within 12-24 hours of calving) - contributing factors: abortion and premature or induced calving; twins; dystocia, fetotomy or caesarean section; milk fever and other causes of uterine inertia; deficiencies of selenium, vitamin E, vitamin A/ beta-carotene and iodine; over-fat or very thin cows; infections such as brucellosis; old age, heat stress and poor hygiene. In this herd poor feeding and weakness after calving are likely causes.
Line of treatment: do not pull the membranes forcibly (it tears caruncles, causes bleeding and infection); hanging parts may be trimmed at the vulva; gentle manual removal is attempted only when the membranes are already loose (after 3-5 days) and with strict hygiene; most cows expel them within 2-10 days. Watch temperature, appetite and discharge; if the cow is ill (fever, foul discharge - toxic metritis) give systemic antibiotics (e.g. oxytetracycline or ceftiofur), NSAIDs and fluids; calcium borogluconate for hypocalcaemia; oxytocin or PGF2alpha soon after calving may help expulsion. Examine the uterus at about 30 days and treat endometritis (e.g. PGF2alpha). Prevent with good dry-cow nutrition, selenium/ vitamin E and minerals, and clean calving."""),
    it("3. Enlist the causes of repeat breeding, and the treatment measures for different cases of repeat breeding.", 5,
       [("Repeat breeder: normal cycling cow, no abnormality found, not conceiving after 3 or more services", 0.5),
        ("Causes: fertilisation failure (wrong AI timing, poor semen handling/ thawing, poor technique, delayed ovulation, anovulation, blocked oviducts), early embryonic death (low progesterone/ luteal insufficiency, subclinical endometritis, nutritional deficiencies, heat stress), infections (brucellosis, campylobacter, trichomonas, IBR), management", 2.5),
        ("Treatment: correct AI timing (re-inseminate 12 h later), semen handling, check technique; endometritis - PGF2alpha or intrauterine treatment; delayed ovulation - GnRH or hCG at AI; luteal insufficiency - GnRH/ hCG day 5-7 or progesterone after AI; minerals/ feeding; test for infections; culling if persistent", 2)],
       """A repeat breeder is a cow with normal cycles and no detectable abnormality that fails to conceive after three or more inseminations.
Causes: (1) fertilisation failure - wrong timing of AI (often too early or too late), poor semen quality or handling (thawing, storage in liquid nitrogen), poor insemination technique, delayed ovulation or anovulation, blocked or damaged oviducts; (2) early embryonic death - low progesterone (luteal insufficiency), subclinical endometritis, nutritional deficiencies (energy, protein excess, phosphorus, copper, selenium, vitamin A), heat stress; (3) infections - brucellosis, campylobacteriosis, trichomoniasis, IBR/ IPV; (4) management - poor heat detection and records.
Treatment by cause: improve heat detection and inseminate at the right time (a second insemination 12 hours later); check semen handling and the technician's technique; for subclinical endometritis give PGF2alpha (or intrauterine antiseptic/ antibiotic as advised) and inseminate at the next heat; for delayed ovulation give GnRH or hCG at the time of AI; for luteal insufficiency give GnRH or hCG 5-7 days after AI or a progesterone device; correct feeding and give mineral mixtures; test the herd for infectious causes and use AI with tested semen; cull cows that keep failing."""),
    it("4. Comment on the feeding practices in the farm. Suggest appropriate feeds and feeding programmes for the different categories of animals in the farm, to be followed for improving production and reproductive efficiency.", 5,
       [("Comment: diet poor - winter paddy straw/ hay and 'karma feed' only; low energy, protein and minerals; no feeding by production/ stage; explains poor yield (5 L), weakness, anoestrus, RoP, repeat breeding", 1.5),
        ("Milking cows: good green fodder/ silage (improved pasture, oats, legumes - lucerne, white clover), hay; concentrate about 1 kg per 2-2.5 L milk above maintenance (plus maintenance ration); mineral mixture and salt; clean water ad lib", 1.5),
        ("Dry/ pregnant cows: good forage, about 1-2 kg concentrate in last 2 months (steaming up), minerals, avoid over-fattening; heifers: steady growth, forage + 1-2 kg concentrate, minerals, deworming", 1.5),
        ("Conserve fodder for winter (silage, hay, urea-treated straw, fodder trees), records, deworming, BCS-based feeding", 0.5)],
       """Comment: the herd is fed mainly on grass in summer and on hay, paddy straw and a little concentrate ('karma feed') in winter, with no difference between milking, dry and pregnant cows. Paddy straw is low in energy, protein and minerals; such a diet cannot support milk production or reproduction - which explains the low yields (5 litres a day), weak cows after calving, late return to heat, retained placenta and repeat breeding.
Recommended feeding:
1. Milking cows: plenty of good green fodder or silage (improved pastures, oats, maize, legumes such as lucerne and white clover, fodder trees) and good hay; a balanced concentrate at about 1 kg for every 2-2.5 litres of milk, in addition to a maintenance allowance; mineral mixture (about 50 g a day) and salt; clean water at all times; extra feed in early lactation to limit condition loss.
2. Dry and late-pregnant cows: good forage, about 1-2 kg concentrate in the last 6-8 weeks (steaming up), minerals and vitamins (selenium, vitamin E, vitamin A), avoid making them fat; low-calcium diet before calving to prevent milk fever.
3. Heifers and calves: colostrum then milk/ milk replacer and calf starter for calves; heifers fed for steady growth (good forage plus 1-2 kg concentrate and minerals) to be bred at the right size.
4. All animals: conserve fodder for winter (silage, hay, urea-treated straw), deworm regularly, feed according to body condition, and keep records."""),
], issues=["Feeding rates are common extension guidance: an expert should check them."])

PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (answer any five)", "type": "short_answer", "count": 6, "marks_each": 6, "answer_any": 5},
    {"title": "Section B: Long answer questions (answer any TWO)", "type": "passage", "count": 4, "marks_each": 20, "answer_any": 2},
]
