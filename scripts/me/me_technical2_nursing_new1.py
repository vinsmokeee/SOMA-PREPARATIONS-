"""ME Technical Paper II (General Subject Knowledge), NURSING group: NEW questions, batch 1.
Written by Claude (not from a real paper) to give the Nursing Paper II bank enough fresh questions for 10 fresh mocks.
300 MCQs, all for Section A "General health sciences": fundamentals of nursing, anatomy and physiology, microbiology and
infection prevention, pharmacology and drug administration, nutrition and diet therapy, first aid and emergency care
(medical-surgical, maternal-child, mental health, community health and the Bhutan health system are covered by other batches).
Every item is marked new, flagged for editors, and records no past-paper appearance (SOURCE year None). Everything is in
Claude's own words; each question carries the guideline it was checked against in ai_review.issues. Answer keys: please
have a nursing editor check them before publishing.
Each row of _M: (stem, correct option, wrong 1, wrong 2, wrong 3, explanation, source key). The correct option is moved to a
varied position by mk() (seeded by the question number).
"""
import os, random, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical2_common.py"))
RUBRIC = _c["RUBRIC"]

BATCH = "ME Paper II (Technical, Nursing): new questions, batch 1"
GROUP_TAG = "nursenew1"
PAPER = "me-technical-2"
SUBJECT = "general-subject-knowledge"
SUBJECT_GROUP = "nursing"
MIN_WORDS = 0
ADDS_TO_PAPER = True
GROUP_TIMING = {"duration": 150, "reading": 15, "max_marks": 100}
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TA = "Nursing: general health sciences"
PATTERN = [
    {"title": "Section A: General health sciences", "type": "mcq", "count": 50, "marks_each": 1, "answer_any": None, "topic": "nursing-general-health-sciences"},
    {"title": "Section B: Problem solving", "type": "mcq", "count": 25, "marks_each": 1, "answer_any": None, "topic": "nursing-problem-solving"},
    {"title": "Section C: Data interpretation", "type": "mcq", "count": 25, "marks_each": 1, "answer_any": None, "topic": "nursing-data-interpretation"},
]

SRC = {
 "hh": "Source: WHO Guidelines on Hand Hygiene in Health Care (2009) https://www.who.int/publications/i/item/9789241597906",
 "ipc": "Source: WHO Standard precautions in health care (infection prevention and control) https://www.who.int/publications/i/item/standard-precautions-in-health-care",
 "bp": "Source: WHO Guideline for the pharmacological treatment of hypertension in adults (2021) https://www.who.int/publications/i/item/9789240033986 ; MedlinePlus vital signs https://medlineplus.gov/vitalsigns.html",
 "vit": "Source: MedlinePlus, Vital signs https://medlineplus.gov/vitalsigns.html ; WHO Pocket Book of Hospital Care for Children (2013) https://www.who.int/publications/i/item/978-92-4-154837-3",
 "o2": "Source: WHO Oxygen therapy for children (2016) https://www.who.int/publications/i/item/9789241549554 ; WHO Clinical management of COVID-19 living guideline (oxygen)",
 "bm": "Source: WHO Patient handling and mobility safety / OSHA safe patient handling summaries; standard fundamentals-of-nursing practice https://www.cdc.gov/niosh/healthcare/",
 "fon": "Source: WHO Nursing and midwifery services: standard fundamentals of nursing practice https://www.who.int/health-topics/nursing-and-midwifery",
 "spec": "Source: WHO Guidelines on drawing blood: best practices in phlebotomy (2010) https://www.who.int/publications/i/item/9789241599221",
 "wound": "Source: WHO Global guidelines for the prevention of surgical site infection (2018) https://www.who.int/publications/i/item/9789241550475 ; NPIAP pressure injury staging https://npiap.com/page/PressureInjuryStages",
 "fluid": "Source: WHO Pocket Book of Hospital Care for Children (2013) https://www.who.int/publications/i/item/978-92-4-154837-3 ; MedlinePlus fluid balance https://medlineplus.gov/fluidandelectrolytebalance.html",
 "ap": "Source: MedlinePlus Medical Encyclopedia (anatomy and physiology, normal values) https://medlineplus.gov/encyclopedia.html ; NCBI Bookshelf StatPearls https://www.ncbi.nlm.nih.gov/books/NBK430685/",
 "micro": "Source: WHO Infection prevention and control core components https://www.who.int/publications/i/item/9789241549929 ; CDC Chain of infection https://www.cdc.gov/infection-control/hcp/",
 "steril": "Source: CDC Guideline for Disinfection and Sterilization in Healthcare Facilities (2008, updated 2019) https://www.cdc.gov/infection-control/hcp/disinfection-and-sterilization/",
 "waste": "Source: WHO Safe management of wastes from health-care activities, 2nd edition (2014) https://www.who.int/publications/i/item/9789241548564",
 "inj": "Source: WHO best practices for injections and related procedures toolkit (2010) https://www.who.int/publications/i/item/9789241599252",
 "drug": "Source: WHO Model List of Essential Medicines (2023) https://www.who.int/publications/i/item/WHO-MHP-HPS-EML-2023.02 ; WHO Patient Safety: Medication without harm https://www.who.int/initiatives/medication-without-harm",
 "calc": "Source: standard drug-dose and infusion-rate formulae; WHO Pocket Book of Hospital Care for Children (2013) https://www.who.int/publications/i/item/978-92-4-154837-3",
 "nut": "Source: WHO Healthy diet fact sheet https://www.who.int/news-room/fact-sheets/detail/healthy-diet ; FAO/WHO Vitamin and mineral requirements in human nutrition (2004) https://www.who.int/publications/i/item/9241546123",
 "bmi": "Source: WHO BMI classification https://www.who.int/data/gho/data/themes/topics/topic-details/GHO/body-mass-index ; WHO Guideline on management of severe acute malnutrition (2023) https://www.who.int/publications/i/item/9789240082830",
 "diet": "Source: WHO Healthy diet fact sheet https://www.who.int/news-room/fact-sheets/detail/healthy-diet ; WHO Guideline: sodium intake for adults and children (2012) https://www.who.int/publications/i/item/9789241504836",
 "cpr": "Source: AHA Guidelines for CPR and ECC (2020) https://cpr.heart.org/en/resuscitation-science/cpr-and-ecc-guidelines ; ERC Guidelines 2021 https://www.erc.edu/guidelines",
 "fa": "Source: WHO Basic Emergency Care: approach to the acutely ill and injured (2018) https://www.who.int/publications/i/item/basic-emergency-care ; Red Cross first aid guidelines https://www.redcross.org/take-a-class/first-aid",
 "pois": "Source: WHO Guidelines for the management of snakebite envenoming / WHO Poisons Information https://www.who.int/health-topics/snakebite-envenoming ; WHO Drowning fact sheet https://www.who.int/news-room/fact-sheets/detail/drowning",
}

_M = []

# ---- 1. Vital signs and measurement (12)
_M += [
 ("A resting adult pulse rate below 60 beats per minute is called:", "bradycardia", "tachycardia", "arrhythmia", "palpitation", "Bradycardia is a rate under 60/min in an adult; tachycardia is over 100/min.", "vit"),
 ("Which blood pressure reading is a typical definition of hypertension in an adult measured repeatedly in a clinic?", "140/90 mmHg or higher", "120/80 mmHg", "110/70 mmHg", "100/60 mmHg", "WHO uses a systolic of 140 mmHg or more and/or a diastolic of 90 mmHg or more.", "bp"),
 ("A blood pressure cuff that is too narrow for the patient's arm will give:", "a falsely high reading", "a falsely low reading", "an accurate reading", "no reading at all", "A narrow cuff needs extra pressure to compress the artery, so the reading is too high.", "bp"),
 ("Orthostatic (postural) hypotension is usually defined as a fall in systolic pressure of at least how much on standing?", "20 mmHg", "5 mmHg", "10 mmHg for systolic only", "40 mmHg", "A drop of 20 mmHg systolic or 10 mmHg diastolic within 3 minutes of standing is used as the definition.", "bp"),
 ("The first sound heard while deflating the cuff when taking blood pressure by auscultation marks the:", "systolic pressure", "diastolic pressure", "pulse pressure", "mean arterial pressure", "The first Korotkoff sound (appearance of tapping) corresponds to the systolic pressure.", "bp"),
 ("A patient's blood pressure is 130/80 mmHg. The pulse pressure is:", "50 mmHg", "80 mmHg", "130 mmHg", "210 mmHg", "Pulse pressure = systolic - diastolic = 130 - 80 = 50 mmHg.", "bp"),
 ("Compared with the oral temperature, the axillary temperature is usually:", "about 0.5 degree Celsius lower", "about 0.5 degree Celsius higher", "exactly the same", "about 2 degrees Celsius higher", "The axillary site reads slightly lower than the mouth; rectal readings are slightly higher.", "vit"),
 ("A core body temperature below which value is considered hypothermia in an adult?", "35 degrees Celsius", "37 degrees Celsius", "36.5 degrees Celsius", "33 degrees Celsius", "Hypothermia is defined as a core temperature under 35 degrees Celsius.", "vit"),
 ("Which oxygen saturation (SpO2) measured by pulse oximetry on room air is generally accepted as normal in a healthy adult?", "95% to 100%", "85% to 90%", "75% to 80%", "60% to 70%", "A healthy adult usually reads 95% or more; below 90% needs urgent oxygen.", "vit"),
 ("A breathing rate of more than 30 per minute in an adult is described as:", "tachypnoea", "bradypnoea", "apnoea", "eupnoea", "Rapid breathing is tachypnoea; the normal adult rate is 12 to 20.", "vit"),
 ("The pulse that is most commonly used to check circulation in an unconscious adult during an emergency is the:", "carotid pulse", "radial pulse", "pedal pulse", "temporal pulse", "The carotid is a large central artery that remains palpable when peripheral pulses fade.", "vit"),
 ("According to WHO, fast breathing used to suspect pneumonia in a child aged 12 months to 5 years is a rate of:", "40 breaths per minute or more", "20 breaths per minute or more", "30 breaths per minute or more", "60 breaths per minute or more", "WHO fast-breathing cut-offs are 50/min or more at 2-11 months and 40/min or more at 12 months-5 years.", "vit"),
]

# ---- 2. Hand hygiene, standard precautions and PPE (12)
_M += [
 ("According to the WHO, hand hygiene is NOT specifically required at which of these moments?", "After putting on a clean gown before entering the ward", "Before touching a patient", "After touching a patient's surroundings", "After body fluid exposure risk", "The five moments are before touching a patient, before a clean/aseptic procedure, after body fluid exposure risk, after touching a patient and after touching patient surroundings.", "hh"),
 ("Hand washing with soap and water is preferred over alcohol-based hand rub when the hands are:", "visibly soiled", "dry and clean", "gloved", "freshly rubbed with alcohol", "Alcohol rubs do not remove visible dirt; soap and water is needed when hands are visibly soiled.", "hh"),
 ("The recommended duration of a full hand wash with soap and water, according to WHO, is:", "40 to 60 seconds", "5 to 10 seconds", "10 to 15 seconds", "3 to 5 minutes", "WHO advises 40-60 seconds for washing with soap and water.", "hh"),
 ("Which action is correct when removing personal protective equipment (PPE) after a procedure on an infectious patient?", "Remove gloves first, then perform hand hygiene", "Remove the mask first while still wearing gloves", "Remove the gown last and keep gloves on", "Leave all equipment on until leaving the building", "Gloves are the most contaminated item and are taken off first, followed by hand hygiene.", "ipc"),
 ("Standard precautions in infection control apply to:", "all patients, whether or not infection is suspected", "only patients with a confirmed infection", "only patients with HIV", "only patients in isolation rooms", "Standard precautions are a basic level of care for every patient because infection may be unrecognised.", "ipc"),
 ("A nurse caring for a patient with active pulmonary tuberculosis should wear which type of mask?", "A particulate respirator (N95 or equivalent)", "A cotton cloth mask", "No mask is needed if the patient wears one", "A plastic face shield only", "TB spreads by airborne droplet nuclei; a fit-tested respirator filters these particles.", "ipc"),
 ("Which type of transmission-based precaution is used for measles and chickenpox?", "Airborne precautions", "Contact precautions only", "Droplet precautions only", "Standard precautions only", "These viruses stay suspended in the air and need airborne precautions with a negative-pressure or well-ventilated room.", "ipc"),
 ("Which precaution is most suitable for a patient with Clostridioides difficile diarrhoea?", "Contact precautions with soap-and-water hand washing", "Airborne precautions", "Reverse isolation", "No special precautions", "C. difficile spores survive alcohol rub, so hands are washed with soap and water and contact precautions are used.", "ipc"),
 ("Which type of gloves is used for an aseptic surgical procedure?", "Sterile gloves", "Clean non-sterile gloves", "Utility (heavy-duty) gloves", "Cotton gloves", "Procedures entering sterile body sites need sterile gloves.", "ipc"),
 ("The correct order for putting on PPE (donning) before entering an isolation room is:", "gown, mask or respirator, eye protection, gloves", "gloves, gown, mask, goggles", "goggles, gloves, gown, mask", "mask, gloves, goggles, gown", "The usual order is gown first and gloves last so the gloves cover the gown cuffs.", "ipc"),
 ("Used needles after an injection should be:", "placed directly into a puncture-proof sharps container without recapping", "recapped with two hands and thrown in the bin", "bent and placed in a yellow bag", "left on the tray for the cleaner", "Recapping is a leading cause of needle-stick injury; sharps go straight into a rigid container.", "ipc"),
 ("The most effective single measure to prevent healthcare-associated infections is:", "hand hygiene", "wearing gloves in all cases", "giving prophylactic antibiotics to all", "using disinfectant foot baths", "WHO identifies hand hygiene as the most important measure to prevent transmission of pathogens.", "hh"),
]

# ---- 3. Body mechanics, positioning and mobility (12)
_M += [
 ("When lifting a heavy object from the floor, a nurse should:", "bend the knees and keep the back straight", "bend at the waist with straight legs", "twist the trunk while lifting", "hold the object far from the body", "Using the leg muscles and keeping the load close protects the back.", "bm"),
 ("A wide base of support while moving a patient helps the nurse by:", "increasing stability", "reducing the patient's weight", "decreasing friction", "eliminating the need for assistance", "Feet apart lowers the centre of gravity and gives a stable base.", "bm"),
 ("Which position is used for a patient having an enema or rectal examination in the left side-lying posture?", "Sims' position", "Fowler's position", "Lithotomy position", "Prone position", "Sims' position (left lateral with the upper knee flexed) exposes the rectum.", "fon"),
 ("The position in which the patient lies flat on the back with the head lower than the feet is called:", "Trendelenburg position", "Fowler's position", "Prone position", "Dorsal recumbent position", "Trendelenburg (head down) is used to improve venous return in shock in some settings.", "fon"),
 ("The 'recovery' (lateral) position is used for an unconscious breathing patient mainly to:", "keep the airway open and let fluid drain from the mouth", "give the heart extra rest", "prevent bed sores", "make intravenous access easier", "Side-lying keeps the tongue forward and prevents aspiration of vomit.", "fon"),
 ("A patient confined to bed should be turned at least every:", "2 hours", "6 hours", "12 hours", "24 hours", "Two-hourly turning relieves pressure and lowers the risk of pressure injury.", "wound"),
 ("A footboard or footrest in bed helps to prevent:", "foot drop", "pressure on the elbow", "hip dislocation", "kyphosis", "It keeps the foot in dorsiflexion so the plantar flexor muscles do not shorten.", "fon"),
 ("Moving a joint through its full range of motion by the nurse without the patient's effort is called:", "passive range-of-motion exercise", "active exercise", "isometric exercise", "resistive exercise", "In passive ROM the nurse moves the limb; in active ROM the patient does it.", "fon"),
 ("Which complication of immobility is best prevented by early ambulation and leg exercises?", "Deep vein thrombosis", "Hypertension", "Hyperthermia", "Diabetes insipidus", "Muscle movement keeps venous blood flowing and reduces stasis.", "fon"),
 ("When assisting a patient with a walking cane, the cane should be held on the:", "stronger side of the body", "weaker side of the body", "side with the affected leg", "either side, no rule exists", "The cane on the strong side moves with the weak leg and takes the load off it.", "fon"),
 ("Which assessment tool is most commonly used to measure a patient's risk of developing pressure injury?", "Braden scale", "Glasgow Coma Scale", "Apgar score", "Morse scale", "The Braden scale scores sensory perception, moisture, activity, mobility, nutrition and friction.", "wound"),
 ("The Morse Fall Scale is used to assess the risk of:", "falls", "pressure injury", "malnutrition", "dehydration", "It scores fall history, secondary diagnosis, aid, IV therapy, gait and mental status.", "fon"),
]

# ---- 4. Oxygen therapy and airway (12)
_M += [
 ("Which oxygen delivery device gives the highest concentration of oxygen to a breathing patient?", "Non-rebreather mask with reservoir bag", "Nasal prongs", "Simple face mask", "Venturi mask at low setting", "A non-rebreather mask with a filled reservoir can deliver about 60-90% oxygen.", "o2"),
 ("Humidification is needed for oxygen given at high flow because dry gas:", "dries and irritates the respiratory mucosa", "lowers body temperature to a dangerous level", "increases carbon dioxide level", "reduces the oxygen concentration", "Dry oxygen dries airway secretions and damages the mucous membranes.", "o2"),
 ("A patient with chronic obstructive pulmonary disease on oxygen should be monitored especially for:", "a fall in respiratory drive if oxygen is too high", "hypertension", "oedema of the lower limbs", "hyperglycaemia", "In long-standing CO2 retainers excess oxygen can reduce the drive to breathe.", "o2"),
 ("Which sign is a late sign of hypoxia?", "Cyanosis", "Restlessness", "Mild tachycardia", "Anxiety", "Early hypoxia causes restlessness and fast pulse; cyanosis appears late.", "o2"),
 ("When suctioning the oropharynx of an adult, suction pressure should be applied:", "intermittently while withdrawing the catheter", "continuously while inserting the catheter", "before inserting the catheter into the mouth", "for 60 seconds at a time", "Applying suction while inserting causes trauma and hypoxia; each pass should last no more than 10-15 seconds.", "fon"),
 ("The maximum recommended duration of one tracheal suction pass in an adult is about:", "10 to 15 seconds", "30 seconds", "1 minute", "2 minutes", "Longer passes cause hypoxia, so each pass is limited to 10-15 seconds.", "fon"),
 ("The first manoeuvre to open the airway in an unconscious patient with no neck injury is:", "head tilt and chin lift", "finger sweep of the mouth", "abdominal thrusts", "placing a pillow under the head", "Head tilt-chin lift lifts the tongue off the back of the throat.", "cpr"),
 ("When a neck injury is suspected, the airway is opened by:", "jaw thrust", "head tilt and chin lift", "neck flexion", "turning the head sharply to one side", "Jaw thrust opens the airway without moving the cervical spine.", "fa"),
 ("An oropharyngeal airway is inserted only in a patient who is:", "unconscious and without a gag reflex", "conscious and alert", "vomiting", "awake but breathing fast", "In a patient with a gag reflex the airway induces vomiting and laryngospasm.", "fon"),
 ("Oxygen cylinders must be kept away from oil, grease and open flames because oxygen:", "supports combustion", "is flammable", "is explosive by itself", "gives off toxic fumes", "Oxygen itself does not burn but makes fire spread rapidly.", "o2"),
 ("Which position best helps a conscious patient with severe breathlessness from asthma?", "Sitting upright leaning forward", "Lying flat", "Lying on the left side with the head down", "Prone position", "An upright, forward-leaning position uses accessory muscles and eases chest expansion.", "fon"),
 ("Nasal cannula (prongs) oxygen at 1 to 4 litres per minute delivers an approximate oxygen concentration of:", "24% to 36%", "50% to 60%", "80% to 90%", "100%", "Each litre per minute adds about 3-4% above room air (21%), up to about 4 L/min.", "o2"),
]

# ---- 5. Specimen collection and catheter care (12)
_M += [
 ("Which colour-coded vacutainer tube contains EDTA and is used for a complete blood count?", "Lavender (purple) top", "Red top", "Light blue top", "Grey top", "EDTA is an anticoagulant that keeps cells intact; it is in lavender-top tubes.", "spec"),
 ("Blood for a coagulation test (PT/INR) is collected in a tube containing:", "sodium citrate (light blue top)", "EDTA", "no additive", "sodium fluoride", "Citrate binds calcium; the correct fill volume matters because of the fixed 9:1 blood to citrate ratio.", "spec"),
 ("Blood glucose samples are best collected in a tube that contains:", "sodium fluoride (grey top)", "heparin", "citrate", "clot activator", "Fluoride stops glycolysis in red cells, so glucose does not fall in the tube.", "spec"),
 ("When several blood tubes are drawn from one venepuncture, which is the usual correct first tube after blood culture bottles?", "Light blue (citrate) tube", "Lavender (EDTA) tube", "Grey tube", "Green tube", "The order of draw avoids additive carry-over: cultures, citrate, serum, heparin, EDTA, then fluoride.", "spec"),
 ("A tourniquet during venepuncture should be left on for no longer than:", "1 minute", "5 minutes", "10 minutes", "15 minutes", "A tourniquet longer than a minute causes haemoconcentration and changes test values.", "spec"),
 ("A midstream urine sample for culture is collected to reduce:", "contamination with skin and genital flora", "the volume needed", "the colour of urine", "the pH of urine", "The first part of the stream washes away organisms from the urethral opening.", "spec"),
 ("The best time to collect a sputum sample for AFB (tuberculosis) is:", "early in the morning on waking", "at bedtime", "just after a meal", "after taking anti-TB drugs", "Overnight secretions contain more bacilli, so the early morning specimen has the best yield.", "spec"),
 ("Before a urine sample is collected from a female patient for culture, the nurse should:", "clean the genital area and let the first part of the flow pass", "give a diuretic", "collect urine from the bag after standing for an hour", "ask the patient to drink nothing for 12 hours", "Cleansing and midstream collection limits contamination.", "spec"),
 ("Which is the correct way to collect a urine sample from an indwelling urinary catheter?", "Clean the sampling port with an antiseptic swab and aspirate with a sterile syringe", "Disconnect the catheter from the drainage tube", "Pour urine from the bottom of the drainage bag", "Cut the tubing", "Opening the closed system increases risk of infection, so the port is used.", "ipc"),
 ("The urine drainage bag of a catheterised patient should be kept:", "below the level of the bladder and off the floor", "above the level of the bladder", "clamped at all times", "on the bed beside the patient", "Gravity drainage prevents back flow of urine into the bladder.", "ipc"),
 ("Meatal (catheter) care for a patient with an indwelling urinary catheter is best done with:", "soap and water during the daily bath", "strong antiseptic every hour", "no cleaning at all", "alcohol rub on the catheter", "Routine cleaning with soap and water is enough; strong antiseptics add no benefit.", "ipc"),
 ("For a stool sample for ova and parasites the nurse should collect:", "a fresh sample in a clean container and send it promptly", "a sample after an enema with mineral oil", "the sample from the toilet bowl water", "a 24-hour collection", "Trophozoites die quickly, so fresh stool is sent to the laboratory without delay.", "spec"),
]

# ---- 6. Wound care, dressing and pressure injury (12)
_M += [
 ("Which colour of wound tissue indicates healthy granulation?", "Red and moist", "Black and dry", "Yellow and sloughy", "Pale grey", "Healthy granulation tissue is bright red and bumpy because of new capillaries.", "wound"),
 ("A wound closed by the edges being brought together at surgery, with minimal tissue loss, heals by:", "primary intention", "secondary intention", "tertiary intention", "delayed intention", "Clean, approximated wound edges heal by primary intention.", "wound"),
 ("A wound that is left open and heals from the base upward with granulation heals by:", "secondary intention", "primary intention", "first intention", "third intention", "Large gaping wounds fill with granulation tissue and later contract.", "wound"),
 ("A sterile dressing is applied to a clean surgical wound mainly to:", "protect the wound from contamination", "stop the wound from healing too quickly", "reduce the patient's temperature", "increase blood flow to the skin", "A dressing protects against organisms and absorbs drainage.", "wound"),
 ("When removing a dressing from a wound, the nurse should discard the old dressing into:", "a waste bag for infectious waste", "the household rubbish", "a sharps container", "the sink", "Used dressings are contaminated and go to the yellow infectious waste bag.", "waste"),
 ("A wound is cleaned with saline using a stroke from:", "the cleanest area (the wound) outward to the dirtier skin", "the dirty skin inward to the wound", "side to side", "any direction", "Wipe from clean to dirty so organisms are not carried into the wound.", "wound"),
 ("Slough on a wound bed is best described as:", "yellow or white dead tissue", "bright red new tissue", "healthy pink epithelium", "dried black crust", "Slough is soft, stringy dead tissue that delays healing and is removed by debridement.", "wound"),
 ("Black, hard, dead tissue covering a pressure injury is called:", "eschar", "granulation", "slough", "keloid", "Eschar is dry necrotic tissue and often needs removal to assess depth.", "wound"),
 ("A pressure injury with full-thickness skin loss, visible fat, but no exposed muscle or bone is staged as:", "stage 3", "stage 1", "stage 2", "stage 4", "Stage 3 extends to subcutaneous fat; stage 4 exposes muscle, tendon or bone.", "wound"),
 ("Which of these is most likely to delay wound healing?", "Poorly controlled diabetes mellitus", "Adequate protein intake", "Good blood supply", "Moist wound environment", "High glucose impairs white cell function and circulation.", "wound"),
 ("Which vitamin is essential for collagen formation in wound healing?", "Vitamin C", "Vitamin D", "Vitamin K", "Vitamin B12", "Vitamin C is needed for hydroxylation of proline and lysine in collagen.", "nut"),
 ("Signs of local wound infection include:", "redness, heat, swelling, pain and purulent discharge", "pale skin, cold and numbness only", "dry and itchy edges only", "darkening of the skin around the wound without pain", "These are the cardinal signs of inflammation with pus indicating infection.", "wound"),
]

# ---- 7. Communication, documentation, ethics and consent (12)
_M += [
 ("Which statement about nursing documentation is correct?", "Entries are made as soon as possible after care, signed and dated", "Errors are removed with correction fluid", "Entries can be written in pencil", "Entries are made before the care is given", "Records are legal documents: accurate, timely, signed and never erased.", "fon"),
 ("If a mistake is made in a patient's written record, the nurse should:", "draw a single line through it, write the correction, then sign and date", "erase it and rewrite", "tear out the page", "use a different colour over it", "The original entry must remain readable.", "fon"),
 ("The principle of confidentiality means that patient information is shared:", "only with those directly involved in the patient's care", "with the patient's neighbours", "with anyone who asks", "freely among all staff in the hospital", "Information is shared on a need-to-know basis with consent or a legal duty.", "fon"),
 ("Informed consent requires that the patient:", "understands the information and agrees voluntarily", "signs a blank form", "is told after the procedure", "is persuaded by the relatives", "Valid consent needs capacity, adequate information and no pressure.", "fon"),
 ("Telling a patient the truth about his diagnosis is an example of the ethical principle of:", "veracity", "justice", "beneficence", "fidelity", "Veracity means being honest; fidelity is keeping promises and justice is fairness.", "fon"),
 ("The ethical principle of 'autonomy' refers to:", "the patient's right to make their own decisions", "equal sharing of resources", "keeping promises", "doing good", "Respect for autonomy supports informed choice and refusal of treatment.", "fon"),
 ("Which is an example of therapeutic communication?", "Using open-ended questions and active listening", "Giving false reassurance", "Changing the subject when the patient is upset", "Giving advice before listening", "Open questions and listening encourage the patient to express feelings.", "fon"),
 ("Which is a barrier to effective communication?", "Using medical jargon the patient does not understand", "Making eye contact where culturally appropriate", "Paraphrasing", "Allowing silence", "Technical terms hinder understanding; plain language is preferred.", "fon"),
 ("The SBAR tool for handover stands for:", "Situation, Background, Assessment, Recommendation", "Subjective, Basic, Action, Review", "Symptoms, Blood, Assessment, Response", "Situation, Behaviour, Aim, Result", "SBAR is a structured way to hand over or escalate a patient's condition.", "fon"),
 ("The letters in the SOAP note are:", "Subjective, Objective, Assessment, Plan", "Symptoms, Observations, Actions, Procedures", "Signs, Orders, Analysis, Plan", "Subjective, Outcome, Action, Plan", "SOAP structures a problem-oriented progress note.", "fon"),
 ("In a verbal order given by a doctor over the telephone, the nurse should:", "write it down and read it back to confirm", "carry it out without writing", "ask a colleague to remember it", "refuse all verbal orders", "Read-back reduces errors; the doctor then countersigns as per policy.", "drug"),
 ("A nurse who finds a drug error after giving a medicine should first:", "monitor the patient and report to the doctor and supervisor", "hide it to avoid blame", "give an antidote without asking", "wait to see if anything happens", "Patient safety first, then reporting; an incident report supports learning.", "drug"),
]

# ---- 8. Fluid balance, IV therapy and enteral routes (12)
_M += [
 ("A normal adult's average daily urine output is about:", "1 to 1.5 litres", "100 ml", "5 litres", "300 ml", "Normal output is about 1-2 L/day; below 0.5 ml/kg/hour is oliguria.", "fluid"),
 ("Oliguria in an adult is usually defined as a urine output below:", "400 ml per day", "1500 ml per day", "2000 ml per day", "3000 ml per day", "Less than about 400 ml/day (0.5 ml/kg/h) is oliguria.", "fluid"),
 ("A 0.9% sodium chloride solution is:", "isotonic", "hypotonic", "hypertonic", "colloid", "0.9% saline has the same osmolarity as plasma.", "fluid"),
 ("Which IV fluid is hypotonic?", "0.45% sodium chloride", "0.9% sodium chloride", "Ringer's lactate", "3% sodium chloride", "Half-normal saline (0.45%) is hypotonic and moves water into cells.", "fluid"),
 ("An early sign of fluid overload from an IV infusion is:", "bounding pulse, crackles in the lungs and rising blood pressure", "dry mucous membranes", "poor skin turgor", "sunken eyes", "Excess volume causes pulmonary congestion and raised pressure.", "fluid"),
 ("Which is a sign of dehydration?", "Poor skin turgor and dry mucous membranes", "Distended neck veins", "Peripheral oedema", "Bounding pulse", "Dehydration reduces skin elasticity and moisture of the mouth.", "fluid"),
 ("Phlebitis at an IV site is recognised by:", "pain, redness and a cord-like vein along the cannula", "pallor of the whole arm", "paralysis of the arm", "numbness of fingers only", "Phlebitis is inflammation of the vein from the cannula.", "fluid"),
 ("When an IV cannula has infiltrated, the first action is to:", "stop the infusion and remove the cannula", "increase the flow", "flush with more fluid", "massage the area firmly", "Fluid leaking into the tissues causes swelling; stop and resite.", "fluid"),
 ("The usual drop factor of a standard adult IV giving set is:", "20 drops per ml", "60 drops per ml", "10 drops per ml for all sets", "100 drops per ml", "Standard giving sets deliver 15 or 20 drops/ml; microdrip sets deliver 60 drops/ml.", "calc"),
 ("Which is the safest bedside method to confirm nasogastric tube position before feeding?", "Aspirate gastric contents and test the pH", "Listen for a whoosh of air over the stomach only", "Ask the patient to talk", "Place the tube end in water and look for bubbles", "A pH of 5.5 or lower on aspirate is the safest bedside check; whoosh testing is unreliable.", "fon"),
 ("An ORS solution, as recommended by WHO for dehydration, contains:", "sodium, potassium, chloride, citrate and glucose", "only sugar and salt", "only glucose and water", "only electrolytes without glucose", "The low-osmolarity ORS uses glucose to help sodium absorption.", "fluid"),
 ("A patient's input is 2400 ml and output is 1900 ml in 24 hours. The fluid balance is:", "+500 ml", "-500 ml", "+4300 ml", "0 ml", "Balance = input - output = 2400 - 1900 = +500 ml (positive).", "calc"),
]

# ---- 9. Cardiovascular system (11)
_M += [
 ("Which chamber of the heart pumps oxygenated blood into the systemic circulation?", "Left ventricle", "Right ventricle", "Left atrium", "Right atrium", "The left ventricle ejects blood through the aorta to the body.", "ap"),
 ("The valve between the left atrium and left ventricle is the:", "mitral (bicuspid) valve", "tricuspid valve", "aortic valve", "pulmonary valve", "The mitral valve has two cusps and guards the left atrioventricular opening.", "ap"),
 ("The natural pacemaker of the heart is the:", "sinoatrial (SA) node", "atrioventricular node", "bundle of His", "Purkinje fibres", "The SA node in the right atrium has the fastest intrinsic rate and sets the rhythm.", "ap"),
 ("The heart's own blood supply comes from the:", "coronary arteries", "pulmonary arteries", "carotid arteries", "subclavian arteries", "The coronary arteries arise from the base of the aorta.", "ap"),
 ("Cardiac output is equal to:", "stroke volume multiplied by heart rate", "heart rate divided by stroke volume", "blood pressure multiplied by heart rate", "stroke volume plus heart rate", "CO = SV x HR; for example 70 ml x 72 per minute is about 5 litres per minute.", "ap"),
 ("The first heart sound ('lub') is caused by:", "closure of the atrioventricular valves", "closure of the aortic and pulmonary valves", "opening of the mitral valve", "ventricular filling", "S1 marks the start of ventricular systole when the mitral and tricuspid valves shut.", "ap"),
 ("Which blood vessels carry deoxygenated blood from the heart to the lungs?", "Pulmonary arteries", "Pulmonary veins", "Coronary veins", "Aorta", "The pulmonary arteries are the only arteries carrying deoxygenated blood.", "ap"),
 ("Which vessels have valves to prevent backflow of blood?", "Veins", "Arteries", "Arterioles", "Capillaries", "Veins carry blood at low pressure towards the heart and have one-way valves.", "ap"),
 ("The electrical event shown as the QRS complex on an ECG represents:", "ventricular depolarisation", "atrial depolarisation", "ventricular repolarisation", "atrial repolarisation", "The QRS complex reflects depolarisation of the ventricles; P is atrial, T is ventricular recovery.", "ap"),
 ("The normal range for adult heart rate in sinus rhythm at rest is:", "60 to 100 beats per minute", "30 to 50 beats per minute", "110 to 140 beats per minute", "150 to 180 beats per minute", "A resting adult rate of 60 to 100 per minute is normal.", "ap"),
 ("The largest artery in the body is the:", "aorta", "femoral artery", "carotid artery", "pulmonary artery", "The aorta leaves the left ventricle and has the largest diameter.", "ap"),
]

# ---- 10. Respiratory system (11)
_M += [
 ("The main muscle of inspiration is the:", "diaphragm", "rectus abdominis", "trapezius", "pectoralis minor", "The diaphragm contracts and flattens to enlarge the chest cavity.", "ap"),
 ("Gas exchange in the lungs takes place in the:", "alveoli", "bronchi", "trachea", "pleura", "The thin alveolar walls and capillaries allow oxygen and carbon dioxide to diffuse.", "ap"),
 ("Surfactant in the lungs is secreted to:", "reduce surface tension in the alveoli", "increase mucus production", "help fight infection", "raise the respiratory rate", "Surfactant keeps alveoli from collapsing at the end of expiration.", "ap"),
 ("The right lung has how many lobes?", "Three", "Two", "Four", "Five", "The right lung has upper, middle and lower lobes; the left has two.", "ap"),
 ("The windpipe (trachea) is kept open by C-shaped rings of:", "cartilage", "bone", "smooth muscle only", "elastic tissue only", "Cartilage rings prevent collapse of the trachea.", "ap"),
 ("The chief chemical stimulus for breathing under normal conditions is:", "a rise in carbon dioxide level in the blood", "a fall in oxygen level", "a fall in blood pH from lactic acid", "a rise in body temperature", "Central chemoreceptors respond to the pH change caused by raised CO2.", "ap"),
 ("The volume of air breathed in and out in a normal quiet breath is the:", "tidal volume", "vital capacity", "residual volume", "inspiratory reserve volume", "Tidal volume is about 500 ml in an adult.", "ap"),
 ("The structure that prevents food from entering the larynx during swallowing is the:", "epiglottis", "uvula", "vocal cord", "tonsil", "The epiglottis folds over the laryngeal opening as the bolus passes.", "ap"),
 ("A collection of air in the pleural space is called:", "pneumothorax", "haemothorax", "empyema", "pleural effusion", "Pneumothorax is air in the pleural cavity; the lung can collapse.", "ap"),
 ("Which is the correct sequence of airway passage?", "Nose, pharynx, larynx, trachea, bronchi", "Nose, larynx, pharynx, trachea, bronchi", "Mouth, trachea, larynx, bronchi", "Pharynx, nose, trachea, larynx", "Air passes through the pharynx before the larynx.", "ap"),
 ("Oxygen is carried in the blood mainly:", "bound to haemoglobin in red cells", "dissolved in plasma", "as bicarbonate", "bound to albumin", "About 98% of oxygen is carried as oxyhaemoglobin.", "ap"),
]

# ---- 11. Digestive system (11)
_M += [
 ("Most absorption of digested nutrients occurs in the:", "small intestine", "stomach", "large intestine", "oesophagus", "The villi and microvilli of the small intestine give a huge surface area.", "ap"),
 ("The enzyme in saliva that starts digestion of starch is:", "salivary amylase", "pepsin", "lipase", "trypsin", "Salivary amylase breaks starch into maltose in the mouth.", "ap"),
 ("Hydrochloric acid in the stomach helps to:", "activate pepsinogen and kill many microbes", "digest fats", "absorb vitamin B12", "make bile", "Acid converts pepsinogen to pepsin and gives a barrier against microbes.", "ap"),
 ("Bile is produced by the liver and stored in the:", "gallbladder", "pancreas", "duodenum", "spleen", "Bile emulsifies fats; the gallbladder concentrates and stores it.", "ap"),
 ("Which organ is the main site of drug metabolism in the body?", "Liver", "Kidney", "Lung", "Stomach", "Hepatic enzymes such as cytochrome P450 break down most drugs; the kidney mainly excretes them.", "ap"),
 ("The first part of the small intestine is the:", "duodenum", "jejunum", "ileum", "caecum", "The duodenum receives chyme from the stomach, bile and pancreatic juice.", "ap"),
 ("Vitamin B12 is absorbed in the:", "terminal ileum", "stomach", "duodenum", "colon", "B12 bound to intrinsic factor is absorbed in the terminal ileum.", "ap"),
 ("The main function of the large intestine is to:", "absorb water and form faeces", "digest proteins", "produce bile", "secrete gastric acid", "The colon absorbs water and electrolytes and holds faeces.", "ap"),
 ("The wave-like muscular movement that moves food along the digestive tract is called:", "peristalsis", "segmentation", "mastication", "deglutition", "Peristalsis is a coordinated contraction and relaxation of smooth muscle.", "ap"),
 ("The liver's function does NOT include:", "producing insulin", "making bile", "storing glycogen", "synthesising clotting factors", "Insulin is made by the pancreas; the liver makes bile, stores glycogen and makes clotting factors.", "ap"),
 ("The enzyme that digests proteins in the stomach is:", "pepsin", "amylase", "lipase", "maltase", "Pepsin begins protein digestion in an acid medium.", "ap"),
]

# ---- 12. Renal and urinary system (11)
_M += [
 ("Blood is filtered in the nephron at the:", "glomerulus", "loop of Henle", "distal tubule", "collecting duct", "The glomerular capillaries and Bowman capsule form the filtration barrier.", "ap"),
 ("The normal glomerular filtration rate in a healthy adult is about:", "90 to 120 ml per minute", "10 to 20 ml per minute", "300 to 400 ml per minute", "500 to 600 ml per minute", "A normal GFR is about 100-125 ml/min; below 60 for 3 months suggests chronic kidney disease.", "ap"),
 ("Which hormone, secreted by the posterior pituitary, increases water reabsorption in the collecting ducts?", "Antidiuretic hormone (ADH)", "Aldosterone", "Insulin", "Oxytocin", "ADH makes the collecting ducts permeable to water.", "ap"),
 ("The kidney hormone that stimulates red blood cell production is:", "erythropoietin", "renin", "aldosterone", "calcitriol", "Reduced oxygen in the kidney triggers erythropoietin release.", "ap"),
 ("The tube that carries urine from the kidney to the bladder is the:", "ureter", "urethra", "renal vein", "collecting duct", "Each ureter transports urine by peristalsis.", "ap"),
 ("A normal adult female urethra is about:", "4 cm long", "20 cm long", "10 cm long", "30 cm long", "The short female urethra makes urinary infection more common.", "ap"),
 ("Which substance is normally NOT found in urine?", "glucose", "urea", "creatinine", "sodium", "Glucose is reabsorbed fully in the proximal tubule unless the blood level is very high.", "ap"),
 ("The usual normal pH of urine is about:", "4.6 to 8.0 (average about 6)", "9 to 10", "1 to 2", "10 to 12", "Urine is normally slightly acidic with a wide physiological range.", "ap"),
 ("The normal specific gravity of urine is:", "1.005 to 1.030", "0.900 to 0.950", "1.100 to 1.200", "1.500 to 1.600", "Specific gravity reflects the concentration of urine solutes.", "ap"),
 ("Aldosterone acts on the kidney to:", "retain sodium and excrete potassium", "retain potassium and excrete sodium", "retain water only", "excrete glucose", "Aldosterone increases sodium reabsorption and potassium loss in the distal tubule.", "ap"),
 ("The micturition reflex centre is located in the:", "sacral segments of the spinal cord", "frontal lobe", "medulla oblongata", "cerebellum", "The reflex is coordinated by sacral segments S2 to S4 and modified by higher centres.", "ap"),
]

# ---- 13. Nervous system and special senses (11)
_M += [
 ("The part of the brain that controls balance and coordination of movement is the:", "cerebellum", "cerebrum", "medulla oblongata", "thalamus", "The cerebellum smooths voluntary movement and maintains posture.", "ap"),
 ("The vital centres for heart rate and breathing are found in the:", "medulla oblongata", "cerebrum", "hypothalamus", "pituitary", "The medulla contains cardiac, vasomotor and respiratory centres.", "ap"),
 ("How many pairs of cranial nerves are there?", "12", "10", "31", "8", "There are 12 pairs of cranial nerves and 31 pairs of spinal nerves.", "ap"),
 ("The temperature-regulating centre of the brain is the:", "hypothalamus", "cerebellum", "pons", "occipital lobe", "The hypothalamus acts as the body's thermostat.", "ap"),
 ("The lobe of the cerebrum mainly concerned with vision is the:", "occipital lobe", "frontal lobe", "temporal lobe", "parietal lobe", "The occipital lobe processes visual information.", "ap"),
 ("The sympathetic nervous system causes:", "an increase in heart rate and dilation of pupils", "slowing of the heart and constriction of pupils", "increase in digestion", "bladder emptying", "Sympathetic activity prepares the body for 'fight or flight'.", "ap"),
 ("The neurotransmitter released at most parasympathetic nerve endings is:", "acetylcholine", "noradrenaline", "dopamine", "serotonin", "Parasympathetic postganglionic fibres release acetylcholine.", "ap"),
 ("Cerebrospinal fluid is mainly produced in the:", "choroid plexus of the ventricles", "spinal canal", "arachnoid villi", "pituitary gland", "The choroid plexus produces about 500 ml of CSF per day.", "ap"),
 ("The normal intracranial CSF is found in the:", "subarachnoid space", "epidural space", "subdural space", "extradural space", "CSF circulates around the brain and cord in the subarachnoid space.", "ap"),
 ("Which cranial nerve controls most of the muscles of facial expression?", "Facial nerve (VII)", "Trigeminal nerve (V)", "Vagus nerve (X)", "Hypoglossal nerve (XII)", "The facial nerve supplies the muscles of the face; the trigeminal supplies sensation.", "ap"),
 ("The structure in the eye that controls the amount of light entering it is the:", "iris", "cornea", "retina", "lens", "The iris adjusts the size of the pupil.", "ap"),
]

# ---- 14. Endocrine system (11)
_M += [
 ("The 'master gland' of the endocrine system is the:", "pituitary gland", "thyroid gland", "adrenal gland", "pancreas", "The anterior pituitary controls several other endocrine glands.", "ap"),
 ("Thyroxine is produced by the:", "thyroid gland", "parathyroid gland", "adrenal cortex", "pituitary gland", "The thyroid uses iodine to make T3 and T4.", "ap"),
 ("Which mineral is essential for the synthesis of thyroid hormones?", "Iodine", "Iron", "Zinc", "Calcium", "Iodine deficiency leads to goitre and hypothyroidism.", "nut"),
 ("Parathyroid hormone acts to:", "raise blood calcium", "lower blood calcium", "raise blood sodium", "lower blood glucose", "PTH releases calcium from bone and increases renal reabsorption.", "ap"),
 ("The hormone that lowers blood glucose is:", "insulin", "glucagon", "cortisol", "adrenaline", "Insulin promotes uptake of glucose by cells.", "ap"),
 ("Which hormone raises blood glucose by breaking down glycogen in the liver?", "Glucagon", "Insulin", "Oxytocin", "Calcitonin", "Alpha cells of the pancreas secrete glucagon in response to low glucose.", "ap"),
 ("Adrenaline is secreted by the:", "adrenal medulla", "adrenal cortex", "thyroid", "posterior pituitary", "The medulla releases adrenaline and noradrenaline in stress.", "ap"),
 ("Which hormone stimulates uterine contractions during labour?", "Oxytocin", "Progesterone", "Prolactin", "Insulin", "Oxytocin from the posterior pituitary stimulates the uterus and milk let-down.", "ap"),
 ("The hormone that regulates the sleep-wake cycle is produced by the:", "pineal gland (melatonin)", "thymus", "pancreas", "adrenal cortex", "Melatonin rises in darkness.", "ap"),
 ("Cushing's syndrome results from an excess of:", "cortisol", "insulin", "thyroxine", "aldosterone only", "Chronic high glucocorticoid levels cause central obesity, moon face and hypertension.", "ap"),
 ("A deficiency of antidiuretic hormone causes:", "diabetes insipidus", "diabetes mellitus", "Addison's disease", "goitre", "Without ADH, large volumes of dilute urine are passed.", "ap"),
]

# ---- 15. Musculoskeletal system and skin (11)
_M += [
 ("How many bones does the normal adult human skeleton have?", "206", "300", "150", "250", "An adult has 206 bones; infants have more that later fuse.", "ap"),
 ("The longest bone in the body is the:", "femur", "tibia", "humerus", "fibula", "The thigh bone is the longest and strongest bone.", "ap"),
 ("The joint between the humerus and the scapula is a:", "ball-and-socket joint", "hinge joint", "pivot joint", "gliding joint", "The shoulder is a ball-and-socket joint with a wide range of movement.", "ap"),
 ("Which type of muscle is found in the walls of the stomach and intestines?", "Smooth muscle", "Skeletal muscle", "Cardiac muscle", "Striated voluntary muscle", "Smooth muscle is involuntary and non-striated.", "ap"),
 ("Calcium and phosphate are stored mostly in:", "bones", "muscle", "liver", "kidneys", "Bone is a reservoir for about 99% of the body's calcium.", "ap"),
 ("The bones of the cranium are joined together by:", "sutures", "ligaments", "tendons", "cartilage", "Sutures are immovable fibrous joints.", "ap"),
 ("Which vitamin helps the body absorb calcium from the intestine?", "Vitamin D", "Vitamin A", "Vitamin C", "Vitamin E", "Active vitamin D increases intestinal absorption of calcium.", "nut"),
 ("A tendon connects:", "muscle to bone", "bone to bone", "muscle to muscle", "skin to muscle", "Ligaments join bone to bone.", "ap"),
 ("The outermost layer of the skin is the:", "epidermis", "dermis", "hypodermis", "subcutaneous fat", "The epidermis is a stratified squamous epithelium.", "ap"),
 ("Melanin in the skin is produced by:", "melanocytes", "keratinocytes", "fibroblasts", "mast cells", "Melanocytes protect against ultraviolet radiation.", "ap"),
 ("The skin helps to regulate body temperature mainly by:", "sweating and changing blood flow in dermal vessels", "producing hormones", "making vitamin A", "absorbing oxygen", "Heat is lost through sweat evaporation and vasodilation.", "ap"),
]

# ---- 16. Blood and immunity (11)
_M += [
 ("The normal haemoglobin level in an adult male is about:", "13 to 17 g/dL", "5 to 7 g/dL", "20 to 25 g/dL", "3 to 4 g/dL", "WHO anaemia threshold for men is below 13 g/dL; normal is roughly 13-17.", "ap"),
 ("The normal adult total white blood cell count is about:", "4,000 to 11,000 per microlitre", "400 to 1,100 per microlitre", "40,000 to 110,000 per microlitre", "1,000 to 2,000 per microlitre", "Typical laboratory range 4-11 x 10^9/L.", "ap"),
 ("The normal platelet count in an adult is about:", "150,000 to 450,000 per microlitre", "15,000 to 45,000 per microlitre", "1,500,000 to 4,500,000 per microlitre", "500 to 1,000 per microlitre", "Platelets are needed for clot formation; counts below 50,000 raise bleeding risk.", "ap"),
 ("Red blood cells are produced in the adult mainly in the:", "bone marrow", "spleen", "liver", "kidney", "Haemopoiesis occurs in red marrow of flat bones.", "ap"),
 ("The average lifespan of a red blood cell is about:", "120 days", "12 days", "12 months", "5 days", "Old cells are removed by the spleen.", "ap"),
 ("A person with blood group AB has which antibodies in plasma?", "None (no anti-A or anti-B)", "Anti-A only", "Anti-B only", "Both anti-A and anti-B", "AB has both antigens, so there are no anti-A or anti-B antibodies; so AB can receive red cells of any ABO group.", "ap"),
 ("Which blood group is the universal red cell donor?", "O negative", "AB positive", "A positive", "B negative", "Group O negative cells have no A, B or Rh D antigens.", "ap"),
 ("Which white cell type is most numerous in normal blood and responds first to bacterial infection?", "Neutrophils", "Lymphocytes", "Eosinophils", "Basophils", "Neutrophils form 40-70% and are the first-line phagocytes.", "ap"),
 ("Which immunoglobulin is able to cross the placenta and protect the newborn?", "IgG", "IgM", "IgA", "IgE", "IgG is the only class that crosses the placenta in significant amounts.", "micro"),
 ("Active artificial immunity is gained by:", "vaccination", "breast milk", "injection of immunoglobulin", "passage of antibodies through the placenta", "Vaccines stimulate the person's own immune response.", "micro"),
 ("Passive natural immunity is obtained by a baby from:", "antibodies passed through the placenta and breast milk", "BCG vaccination", "an attack of measles", "a booster injection", "Maternal IgG crosses the placenta; IgA is in breast milk.", "micro"),
]

# ---- 17. Microbiology and chain of infection (11)
_M += [
 ("Which link of the chain of infection is broken by hand hygiene?", "Mode of transmission", "Reservoir", "Susceptible host", "Portal of exit", "Contaminated hands are a main route of spread; cleaning them breaks the transmission link.", "micro"),
 ("Gram-positive bacteria stain:", "purple (violet)", "pink or red", "green", "colourless", "Gram-positive cells keep the crystal violet because of their thick peptidoglycan wall.", "micro"),
 ("Which organism is a Gram-negative bacillus commonly causing urinary tract infection?", "Escherichia coli", "Staphylococcus aureus", "Streptococcus pyogenes", "Clostridium tetani", "E. coli from the bowel is the leading cause of UTI.", "micro"),
 ("The causative organism of tuberculosis is:", "Mycobacterium tuberculosis", "Mycobacterium leprae", "Streptococcus pneumoniae", "Klebsiella pneumoniae", "TB is caused by the acid-fast bacillus M. tuberculosis.", "micro"),
 ("Which organism causes tetanus?", "Clostridium tetani", "Clostridium botulinum", "Bacillus anthracis", "Corynebacterium diphtheriae", "C. tetani is an anaerobic spore-forming bacillus that produces tetanospasmin.", "micro"),
 ("Malaria is transmitted by the bite of the female:", "Anopheles mosquito", "Aedes mosquito", "Culex mosquito", "sandfly", "Plasmodium parasites are carried by the female Anopheles.", "micro"),
 ("Dengue fever is transmitted mainly by:", "Aedes aegypti mosquito", "Anopheles mosquito", "housefly", "rat flea", "Aedes aegypti and Aedes albopictus carry the dengue virus.", "micro"),
 ("An infection acquired in a hospital that was not present or incubating at admission is called:", "healthcare-associated (nosocomial) infection", "community-acquired infection", "opportunistic infection", "latent infection", "A HAI appears 48 hours or more after admission.", "micro"),
 ("Which of the following is a virus?", "Hepatitis B virus", "Salmonella typhi", "Candida albicans", "Giardia lamblia", "Hepatitis B is a DNA virus; the others are a bacterium, a fungus and a protozoan.", "micro"),
 ("Which microorganism causes typhoid fever?", "Salmonella Typhi", "Vibrio cholerae", "Shigella dysenteriae", "Entamoeba histolytica", "Typhoid is caused by Salmonella enterica serovar Typhi, spread by faecal-oral route.", "micro"),
 ("Which route of spread is typical for hepatitis B?", "Blood and body fluids", "Contaminated water only", "Airborne droplets", "Mosquito bite", "HBV spreads by blood, sexual contact and from mother to baby.", "micro"),
]

# ---- 18. Sterilisation and disinfection (11)
_M += [
 ("The most reliable method for sterilising surgical instruments in a hospital is:", "autoclaving (steam under pressure)", "boiling for 5 minutes", "wiping with alcohol", "soaking in soapy water", "Moist heat at 121 degrees Celsius under pressure kills spores.", "steril"),
 ("A common autoclave cycle for wrapped instruments is:", "121 degrees Celsius at 15 psi for 30 minutes", "100 degrees Celsius for 5 minutes", "60 degrees Celsius for 10 minutes", "80 degrees Celsius at 5 psi for 1 minute", "Gravity-displacement steam sterilisation at 121 degrees for about 30 minutes is standard.", "steril"),
 ("Which indicator is used to confirm that an autoclave cycle has reached the right conditions?", "Chemical indicator tape or strip", "A thermometer in the room", "The colour of the instruments", "A clock only", "Chemical indicators change colour with temperature exposure; biological indicators confirm kill of spores.", "steril"),
 ("Which test uses Geobacillus stearothermophilus spores to check autoclave performance?", "Biological indicator", "Chemical indicator", "Bowie-Dick test only", "Physical indicator", "These spores are very resistant to steam, so their death shows effective sterilisation.", "steril"),
 ("Sterilisation means:", "destruction of all microorganisms including spores", "removal of visible dirt only", "reduction of pathogens to a safe number", "killing of vegetative bacteria only", "Disinfection reduces but does not necessarily kill spores.", "steril"),
 ("The first step in processing a used reusable instrument is:", "cleaning to remove blood and tissue", "autoclaving without cleaning", "storage in a drawer", "drying only", "Dirt protects microbes and prevents effective sterilisation, so cleaning comes first.", "steril"),
 ("Which disinfectant is commonly used at 0.5% concentration to decontaminate spills of blood?", "Sodium hypochlorite (chlorine)", "Ethanol 70%", "Hydrogen peroxide 3%", "Povidone iodine", "WHO advises 0.5% chlorine (5000 ppm) for blood spills.", "steril"),
 ("Alcohol of which strength is the most effective as a skin or surface disinfectant?", "70%", "100%", "20%", "40%", "Water in 60-80% alcohol helps penetration into bacterial cells.", "steril"),
 ("Thermometers and other heat-sensitive items are best disinfected by:", "wiping or soaking with a suitable disinfectant", "autoclaving", "boiling for an hour", "dry heat at 160 degrees Celsius", "Heat-sensitive items are not placed in steam.", "steril"),
 ("The sterile field is considered contaminated when:", "a non-sterile object or hand touches it", "the nurse stands near it", "a sterile glove touches it", "a sterile forceps touches it", "Any contact with a non-sterile item breaks sterility.", "steril"),
 ("The shelf life of a sterile pack depends mainly on:", "the packaging, storage conditions and handling", "its colour", "the weight of the pack", "the day it was made only", "Event-related rather than time-related sterility is the modern principle.", "steril"),
]

# ---- 19. Healthcare waste management (11)
_M += [
 ("According to the WHO colour code, infectious waste such as soiled dressings is placed in a:", "yellow bag", "black bag", "blue bag", "green bag", "Yellow bags are for infectious waste in the common colour scheme.", "waste"),
 ("General non-hazardous waste (paper, packaging) is usually placed in a:", "black bag", "yellow bag", "red bag", "sharps box", "Black is the usual colour for general waste.", "waste"),
 ("Used syringes with needles must be placed in:", "a puncture-resistant sharps container", "a yellow bag", "a black bag", "an open bin", "Sharps containers prevent injuries.", "waste"),
 ("A sharps container should be closed and replaced when it is:", "three-quarters full", "completely full and overflowing", "half empty", "empty", "Overfilling causes needle-stick injury; the container is sealed at about three-quarters.", "waste"),
 ("The usual first action after a needle-stick injury is to:", "wash the wound with soap and running water and report it", "squeeze the wound hard and suck it", "ignore it if there is no bleeding", "apply a tight tourniquet", "Wash well, do not scrub, and report quickly for post-exposure prophylaxis.", "waste"),
 ("Post-exposure prophylaxis for HIV should ideally be started within:", "hours, and no later than 72 hours", "2 weeks", "1 month", "6 months", "The sooner the better; WHO states within 72 hours.", "waste"),
 ("Which waste treatment is suitable for most infectious healthcare waste in a facility with an autoclave?", "autoclave treatment followed by disposal", "open burning", "dumping in a river", "burying without treatment on the ward", "Autoclaving renders waste safe; open burning produces toxic smoke.", "waste"),
 ("Which of the following is an example of pathological (anatomical) waste?", "Human tissue removed at surgery", "Used tissue paper from the office", "Empty drip bottles", "Packaging of dressings", "Human tissues, organs and placentas are pathological waste.", "waste"),
 ("Expired or unused cytotoxic drugs should be handled as:", "hazardous waste following special instructions", "household waste", "flushed into the toilet", "burned in open air", "Cytotoxics need specialised disposal.", "waste"),
 ("Which segregation practice is correct?", "Waste is separated at the point where it is produced", "All waste is mixed, then sorted at the dump", "Sharps are placed in the general waste", "Infectious waste is placed in the black bag", "Segregation at source reduces risk and cost.", "waste"),
 ("A health worker's best protection against hepatitis B from sharps injury is:", "completed hepatitis B vaccination", "taking paracetamol", "wearing a mask", "wearing a plain apron", "Immunisation gives lasting protection; check antibody level after the course.", "waste"),
]

# ---- 20. Drug administration: routes and rights (11)
_M += [
 ("Which route gives the fastest drug action?", "Intravenous", "Oral", "Subcutaneous", "Topical", "An IV drug enters the circulation directly.", "drug"),
 ("The sublingual route avoids:", "first-pass metabolism in the liver", "absorption", "the circulation", "the heart", "Drugs under the tongue reach systemic circulation via the veins of the mouth.", "drug"),
 ("The 'five rights' of drug administration include right patient, right drug, right dose, right route and:", "right time", "right bed", "right nurse", "right ward", "The classic five rights end with right time; many add right documentation.", "drug"),
 ("Before giving any medicine the nurse should check the patient's:", "identity and allergy status", "bank details", "religion", "occupation", "Identification and allergy check prevent serious errors.", "drug"),
 ("Enteric-coated tablets should be:", "swallowed whole and not crushed", "crushed and mixed with water", "chewed", "dissolved under the tongue", "The coating protects the drug from stomach acid or the stomach from the drug.", "drug"),
 ("A medicine labelled 'PRN' is given:", "when required", "daily at the same time", "once only", "before meals", "PRN comes from the Latin pro re nata, as needed.", "drug"),
 ("The abbreviation 'OD' on a prescription means:", "once a day", "twice a day", "every other day", "at night only", "OD is omni die; it is better written in full to avoid errors (OD can also mean right eye).", "drug"),
 ("The abbreviation 'BD' or 'BID' means:", "twice a day", "once a day", "three times a day", "four times a day", "BD is bis die, twice daily.", "drug"),
 ("A medicine to be taken 'ac' is taken:", "before meals", "after meals", "at bedtime", "with meals", "ac stands for ante cibum, before food.", "drug"),
 ("The correct angle for an intradermal injection is about:", "10 to 15 degrees", "45 degrees", "90 degrees", "60 degrees", "A shallow angle with the bevel up places the drug in the dermis, forming a bleb.", "inj"),
 ("The usual angle for an intramuscular injection is:", "90 degrees", "45 degrees", "15 degrees", "30 degrees", "IM injections are given at 90 degrees to the skin.", "inj"),
]

# ---- 21. Dose and infusion calculations (9)
_M += [
 ("A doctor orders 500 mg of a drug. Tablets contain 250 mg each. How many tablets are given?", "2 tablets", "1 tablet", "3 tablets", "4 tablets", "500 / 250 = 2 tablets.", "calc"),
 ("A dose of 75 mg is ordered. The stock solution contains 25 mg per ml. The volume to draw up is:", "3 ml", "1 ml", "2 ml", "0.3 ml", "75 / 25 = 3 ml.", "calc"),
 ("1000 ml of fluid is to be infused over 8 hours. The rate in ml per hour is:", "125 ml/hour", "100 ml/hour", "80 ml/hour", "150 ml/hour", "1000 / 8 = 125 ml/hour.", "calc"),
 ("500 ml of fluid is to run over 4 hours using a giving set of 20 drops per ml. The approximate drop rate per minute is:", "42 drops per minute", "20 drops per minute", "83 drops per minute", "125 drops per minute", "(500 x 20) / (4 x 60) = 41.7, about 42 drops per minute.", "calc"),
 ("A child weighing 15 kg is ordered 10 mg per kg per day in three equal doses. Each dose is:", "50 mg", "150 mg", "30 mg", "10 mg", "10 x 15 = 150 mg a day; 150 / 3 = 50 mg per dose.", "calc"),
 ("Heparin 5000 units is ordered. Stock is 10,000 units per ml. The volume to give is:", "0.5 ml", "2 ml", "5 ml", "0.2 ml", "5000 / 10,000 = 0.5 ml.", "calc"),
 ("250 ml of fluid is to run over 2 hours using a microdrip set (60 drops per ml). The drop rate per minute is:", "125 drops per minute", "60 drops per minute", "250 drops per minute", "31 drops per minute", "250 ml in 2 hours is 125 ml/hour; with 60 drops per ml, drops per minute equal ml per hour = 125.", "calc"),
 ("The order is 0.25 mg digoxin. Tablets contain 125 micrograms each. The number of tablets is:", "2", "1", "4", "0.5", "0.25 mg = 250 micrograms; 250 / 125 = 2 tablets.", "calc"),
 ("How many grams of drug are present in 1 litre of a 0.5% (weight/volume) solution?", "5 g", "0.5 g", "50 g", "500 g", "0.5% means 0.5 g per 100 ml, so 1000 ml holds 5 g.", "calc"),
]

# ---- 22. Drug classes, antidotes and adverse effects (9)
_M += [
 ("The antidote for heparin overdose is:", "protamine sulphate", "vitamin K", "naloxone", "flumazenil", "Protamine binds and neutralises heparin.", "drug"),
 ("The antidote for warfarin overdose is:", "vitamin K", "protamine sulphate", "atropine", "acetylcysteine", "Vitamin K restores clotting factors made in the liver.", "drug"),
 ("The antidote for opioid (morphine) overdose is:", "naloxone", "flumazenil", "atropine", "neostigmine", "Naloxone competitively blocks opioid receptors.", "drug"),
 ("The antidote for paracetamol overdose is:", "N-acetylcysteine", "naloxone", "vitamin K", "protamine", "N-acetylcysteine restores glutathione and prevents liver damage.", "drug"),
 ("A common adverse effect of ACE inhibitors such as enalapril is:", "dry persistent cough", "constipation", "hyperglycaemia", "weight loss", "Bradykinin accumulation causes a dry cough in some patients.", "drug"),
 ("Furosemide, a loop diuretic, may cause:", "hypokalaemia", "hyperkalaemia", "hypernatraemia", "hypercalcaemia", "Potassium is lost in urine with loop diuretics.", "drug"),
 ("Before giving digoxin, the nurse should check the:", "apical pulse for one full minute", "temperature", "blood glucose", "urine specific gravity", "A pulse below 60 per minute is usually reported and the dose is withheld.", "drug"),
 ("Which findings after a penicillin injection indicate anaphylaxis needing urgent action?", "wheeze, swelling of the face and fall in blood pressure", "mild nausea only", "dry mouth", "constipation", "Anaphylaxis needs immediate intramuscular adrenaline.", "drug"),
 ("Which drug group is mainly used to relieve bronchospasm in asthma?", "beta-2 agonists such as salbutamol", "beta blockers", "ACE inhibitors", "loop diuretics", "Salbutamol relaxes bronchial smooth muscle.", "drug"),
]

# ---- 23. Injection technique, storage and safety (9)
_M += [
 ("In adults, the preferred site for a deep intramuscular injection of a large volume is the:", "ventrogluteal site", "dorsogluteal site", "deltoid", "abdomen", "The ventrogluteal site is away from major nerves and vessels and has a thick muscle.", "inj"),
 ("The usual site for an intramuscular injection in a young infant is the:", "vastus lateralis (anterolateral thigh)", "deltoid", "buttock", "calf", "The anterolateral thigh muscle is the best developed in infants.", "inj"),
 ("The maximum volume that is usually injected into the deltoid muscle of an adult is:", "1 ml (up to 2 ml)", "5 ml", "10 ml", "20 ml", "The deltoid is small; larger volumes cause pain and damage.", "inj"),
 ("The usual maximum volume for a subcutaneous injection is:", "1 ml", "5 ml", "10 ml", "20 ml", "Large volumes cause pain; typical volume is 0.5 to 1 ml.", "inj"),
 ("Insulin is commonly injected into the:", "subcutaneous tissue of the abdomen or thigh", "deep muscle of the buttock", "vein of the arm", "dermis of the forearm", "Subcutaneous injection gives steady absorption.", "inj"),
 ("The Z-track technique is used for injections that:", "irritate or stain the tissue", "must be given very fast", "are given under the skin", "are given intravenously", "The skin is pulled to one side so that the track seals and leakage is prevented.", "inj"),
 ("Auto-disable (AD) syringes are recommended by WHO for immunisation because they:", "cannot be reused after one injection", "are cheaper than all other syringes", "hold unlimited volume", "do not need a needle", "AD syringes lock after use, preventing reuse and cross-infection.", "inj"),
 ("Insulin that is not in use (unopened) should be stored:", "in a refrigerator at 2 to 8 degrees Celsius", "in the freezer", "in direct sunlight", "at 40 degrees Celsius", "Cold storage maintains potency; in-use vials last about 28 days at room temperature.", "drug"),
 ("The correct way to prepare medicine from a vial is to:", "clean the rubber stopper with an alcohol swab, and use a new sterile needle and syringe", "reuse the same needle for another patient", "leave the needle in the vial for later use", "draw up all doses in advance for the whole ward", "One needle and syringe is used for one patient and one injection.", "inj"),
]

# ---- 24. Nutrients and vitamins (9)
_M += [
 ("The energy supplied by 1 gram of fat is about:", "9 kcal", "4 kcal", "7 kcal", "2 kcal", "Fat gives 9 kcal/g; carbohydrate and protein give 4 kcal/g.", "nut"),
 ("A deficiency of vitamin A causes:", "night blindness", "beriberi", "scurvy", "pellagra", "Vitamin A is needed for rhodopsin in the retina.", "nut"),
 ("Beriberi is caused by a deficiency of:", "thiamine (vitamin B1)", "niacin", "riboflavin", "vitamin C", "Thiamine is needed for carbohydrate metabolism in nerves and heart.", "nut"),
 ("Scurvy results from a lack of:", "vitamin C", "vitamin D", "vitamin A", "vitamin K", "Without vitamin C, collagen formation fails and gums bleed.", "nut"),
 ("A deficiency of vitamin D in children causes:", "rickets", "kwashiorkor", "goitre", "xerophthalmia", "Poor calcium deposition leads to soft, bent bones.", "nut"),
 ("Pellagra, with dermatitis, diarrhoea and dementia, is caused by deficiency of:", "niacin (vitamin B3)", "vitamin B12", "folic acid", "vitamin E", "Maize-based diets low in niacin were the classic cause.", "nut"),
 ("Folic acid taken before and in early pregnancy reduces the risk of:", "neural tube defects", "cleft palate only", "Down syndrome", "preterm labour", "Folate is needed for DNA synthesis in the developing neural tube.", "nut"),
 ("The best food source of dietary iron that is well absorbed (haem iron) is:", "red meat and liver", "milk", "rice", "apple", "Haem iron from animal foods is absorbed better than non-haem iron.", "nut"),
 ("Vitamin K is needed for:", "synthesis of clotting factors II, VII, IX and X", "vision in dim light", "calcium absorption", "red cell formation", "Vitamin K is a cofactor for the liver's synthesis of these clotting factors.", "nut"),
]

# ---- 25. BMI, malnutrition and therapeutic diets (9)
_M += [
 ("According to WHO, an adult body mass index (BMI) of 25.0 to 29.9 kg per square metre is classified as:", "overweight (pre-obese)", "normal weight", "obese class I", "underweight", "Normal is 18.5-24.9; 30 or more is obesity.", "bmi"),
 ("A man weighs 70 kg and is 1.75 m tall. His BMI is about:", "22.9", "40.0", "17.5", "28.5", "BMI = 70 / (1.75 x 1.75) = 70 / 3.0625 = 22.9.", "bmi"),
 ("A mid-upper arm circumference (MUAC) below which value in a child aged 6 to 59 months indicates severe acute malnutrition?", "11.5 cm", "13.5 cm", "15 cm", "18 cm", "WHO uses MUAC under 11.5 cm for severe acute malnutrition.", "bmi"),
 ("Bilateral pitting oedema of the feet in a child with poor diet suggests:", "kwashiorkor", "marasmus", "scurvy", "rickets", "Oedema from low protein with an adequate energy intake is typical of kwashiorkor.", "bmi"),
 ("Severe wasting with loss of fat and muscle, giving an 'old man' look, is typical of:", "marasmus", "kwashiorkor", "beriberi", "rickets", "Marasmus results from severe energy deficiency.", "bmi"),
 ("WHO recommends that adults limit salt intake to less than:", "5 g per day", "15 g per day", "10 g per day", "20 g per day", "Under 5 g of salt (about 2 g of sodium) daily lowers blood pressure and heart risk.", "diet"),
 ("WHO advises that free sugars should provide less than what share of total energy intake?", "10%", "30%", "40%", "50%", "A further reduction to 5% is suggested for extra benefit.", "diet"),
 ("Which diet is most suitable for a patient with acute gastroenteritis who is improving and can drink?", "oral fluids, ORS and small frequent bland meals", "high-fat fried food", "strict nil by mouth for three days", "high-fibre raw salad", "Replace fluid losses and restart light food early.", "diet"),
 ("A patient with chronic kidney disease who is not on dialysis is typically advised to:", "limit protein, salt, potassium and phosphorus as advised", "increase protein to 3 g/kg", "drink unlimited fluids", "eat as much salt as desired", "Restricting these reduces waste build-up and electrolyte problems.", "diet"),
]

# ---- 26. Cardiopulmonary resuscitation and basic life support (9)
_M += [
 ("For an adult in cardiac arrest, chest compressions should be given at a rate of:", "100 to 120 per minute", "60 to 80 per minute", "140 to 160 per minute", "30 to 50 per minute", "Guidelines recommend 100 to 120 compressions per minute.", "cpr"),
 ("The recommended depth of chest compressions in an adult is:", "at least 5 cm but not more than 6 cm", "1 to 2 cm", "3 cm only", "8 to 10 cm", "Adequate depth is needed to generate blood flow; too deep risks injury.", "cpr"),
 ("The compression to ventilation ratio for one rescuer performing CPR on an adult is:", "30 compressions to 2 breaths", "15 to 2", "5 to 1", "10 to 5", "The adult ratio is 30:2 whether one or two rescuers.", "cpr"),
 ("The hands for adult chest compressions are placed over the:", "lower half of the sternum", "upper abdomen", "left side of chest over the apex", "top of the sternum", "The centre of the chest on the lower half of the sternum gives best compression of the heart.", "cpr"),
 ("The first step in basic life support when you find a collapsed person is to:", "check that the scene is safe and check for response", "start compressions immediately", "give two breaths", "move the person to a car", "Check the danger, then response, then call for help.", "cpr"),
 ("The recommended compression to ventilation ratio for two health-care rescuers on a child is:", "15 compressions to 2 breaths", "30 to 2", "5 to 1", "2 to 15", "For infants and children with two rescuers, 15:2 is used.", "cpr"),
 ("An automated external defibrillator (AED) is used for:", "ventricular fibrillation and pulseless ventricular tachycardia", "asystole", "pulseless electrical activity", "a normal sinus rhythm", "Shockable rhythms are VF and pulseless VT.", "cpr"),
 ("Interruptions in chest compressions should be kept:", "as short as possible", "as long as needed for prolonged pulse checks", "at least 30 seconds each", "at least a minute each", "Pauses reduce coronary and cerebral perfusion; keep them under about 10 seconds.", "cpr"),
 ("In an infant, the depth of chest compressions should be about:", "one-third of the chest depth (about 4 cm)", "5 to 6 cm", "half the chest depth", "1 cm", "A third of the chest depth is advised for infants and children.", "cpr"),
]

# ---- 27. Bleeding, burns, fractures and shock (9)
_M += [
 ("The first step to control severe external bleeding is:", "apply firm direct pressure over the wound", "apply a tourniquet immediately", "wash the wound with warm water for 10 minutes", "remove embedded objects", "Direct pressure stops most bleeding; a tourniquet is for life-threatening limb bleeding when pressure fails.", "fa"),
 ("When a person has a nosebleed, the correct first aid is to:", "sit upright, lean forward and pinch the soft part of the nose for about 10 minutes", "tilt the head backwards", "lie flat on the back", "put ice cubes inside the nostrils", "Leaning forward prevents blood from running down the throat.", "fa"),
 ("The first aid for a minor burn is to:", "cool the burn under cool running water", "apply butter or toothpaste", "burst the blisters", "apply ice directly", "Cooling reduces damage and pain; creams and home remedies make it worse.", "fa"),
 ("By the 'rule of nines', in an adult the whole of one leg (front and back) accounts for about:", "18% of body surface area", "9%", "27%", "36%", "Each leg is 18%, each arm 9%, head 9%, front trunk 18% and back trunk 18%.", "fa"),
 ("When a fracture is suspected the injured part should be:", "immobilised in the position found, including the joint above and below", "pulled straight forcefully", "massaged", "used to test movement", "Splinting reduces pain and further injury.", "fa"),
 ("The position for a casualty in shock who has no head or chest injury is:", "lying flat with the legs raised", "sitting upright", "standing", "prone", "Raising the legs helps blood return to the heart.", "fa"),
 ("Which sign suggests that a casualty is developing shock?", "rapid weak pulse, cold clammy skin and pallor", "slow strong pulse and warm flushed skin", "high temperature with sweating only", "normal skin colour with slow breathing", "Shock causes compensatory vasoconstriction and tachycardia.", "fa"),
 ("RICE treatment for a sprained ankle stands for:", "rest, ice, compression, elevation", "run, ice, cast, exercise", "rest, immobilise, compress, exercise", "rub, ice, cover, elevate", "These steps limit swelling in the first 24-48 hours.", "fa"),
 ("A casualty with heat stroke should first be:", "moved to a cool place and cooled rapidly", "given hot drinks", "wrapped in blankets", "left in the sun", "Heat stroke is an emergency with core temperature above 40 degrees Celsius.", "fa"),
]

# ---- 28. Choking, poisoning, bites and other emergencies (9)
_M += [
 ("For a conscious adult with severe choking who cannot cough, the first aid is:", "five back blows followed by five abdominal thrusts", "give water to drink", "a finger sweep blindly", "lay the person flat and wait", "Alternate back blows and abdominal thrusts until the object is expelled.", "fa"),
 ("For a choking infant under one year the first aid is:", "five back blows and five chest thrusts", "abdominal thrusts", "blind finger sweeps", "hanging the infant upside down by the legs", "Abdominal thrusts can injure an infant's organs; use back blows and chest thrusts.", "fa"),
 ("The correct first aid for a snake bite is to:", "keep the casualty calm, immobilise the limb and transfer quickly to hospital", "cut the bite and suck out the venom", "apply a tight tourniquet", "apply ice", "WHO advises against tourniquets, cutting or suction; immobilise and go to a hospital for antivenom.", "pois"),
 ("If a person has swallowed a corrosive such as drain cleaner, the first aid is to:", "give sips of water or milk and take the person to hospital; do not induce vomiting", "induce vomiting", "give a strong acid to neutralise it", "give nothing and wait", "Vomiting would re-burn the oesophagus.", "pois"),
 ("The first step in rescuing a person from electric shock at home is to:", "switch off the power source safely before touching the person", "pull the person away with bare hands", "pour water on the person", "start CPR before checking safety", "Switch off the supply or use a dry non-conductive object.", "fa"),
 ("During a convulsion (seizure) first aid is to:", "protect the head, loosen clothing and place on the side afterwards", "put a spoon in the mouth", "hold the person down firmly", "give water immediately", "Never put anything in the mouth; time the seizure.", "fa"),
 ("The first line treatment for anaphylaxis in an adult is:", "intramuscular adrenaline in the mid-outer thigh", "oral antihistamine only", "oral steroid only", "cold compress", "Adrenaline 0.5 mg (0.5 ml of 1 in 1000) IM is the first drug.", "fa"),
 ("When rescuing a drowning victim who is not breathing, the priority is to:", "give rescue breaths and then CPR as needed", "press the stomach to remove water", "hold the person upside down", "wait for a doctor before doing anything", "Drowning causes hypoxia, so ventilation is the first priority.", "pois"),
 ("After a chemical splashes into the eye, the first aid is to:", "flush the eye with plenty of clean running water for at least 10 to 15 minutes", "rub the eye", "apply an eye pad immediately", "put drops of vinegar", "Prompt, prolonged irrigation limits injury.", "fa"),
]

# ---------------------------------------------------------------------------------------------
def mk():
    out = []
    for i, (stem, ok, w1, w2, w3, exp, src) in enumerate(_M):
        opts = [ok, w1, w2, w3]
        random.Random(1000 + i).shuffle(opts)
        out.append(dict(key=f"N{i + 1}", new=True, type="mcq", topic=TA, stem=stem, opts=opts, ans=opts.index(ok), exp=exp,
                        issues=[SRC[src]]))
    return out

Q = mk()
