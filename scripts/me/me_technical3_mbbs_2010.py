"""ME Technical Paper III (Subject Specialisation Paper), MBBS / Medicine, BCSE 2010 - real paper ('Paper III: Subject
Specialization Paper for Medicine'; RCSC PDF with a text layer; exam held 24 November 2010). Questions were taken from the
text layer and checked against the PDF. The cover says nine pages; pages 1-9 are all present (page 10 is blank). No figures.
Same layout and marks as the 2025 paper (the latest: 30 MCQ x 1, 4 short answers x 5, Case 1 or Case 2 x 50), so it is
ADDED to the pattern.
Re-layout: the short answers have no printed parts (each stays one 5-mark question). Each case prints four questions with
lettered asks and no marks; the asks are written (i), (ii)... and marked so that each case is 50: Case 1 - Dema (molar
pregnancy) 5 x 3 = 15, Dorji (prolonged fever) 4 x 3 = 12, the newborn with breathing difficulty 4 x 3 = 12, Sonam (blunt
abdominal injury) 4 + 3 + 4 = 11; Case 2 - Yangdon (abortion with fever) 5 x 3 = 15, Wangdi (chronic productive cough)
3 + 4 + 5 = 12, the cold newborn 3 + 4 + 4 = 11, Wangmo (acute upper abdominal pain) 4 + 4 + 4 = 12.
Repeats (already live for MBBS as real RCSC items; not loaded again, recorded as 2010 appearances, not padded):
- MCQ 7 (severe infection of the umbilicus in the newborn: all true except oral antibiotics) = live 2016 MCQ, same stem and
  options;
- MCQ 30 (scabies is contagious) = live 2016 MCQ 'Scabies is', same options;
- short answer 2 (infection control practices/ universal precautions) = live 2016 short answer 'What do you understand by
  "universal precautions", and describe how you would implement them in your hospital'.
So Part I has 28 MCQs here (20 real + 8 new) and Part II has 3 short answers (1, 3, 4).
Similar topic kept (not the same question): MCQ 14 (the arrhythmia with no carotid pulse - the live 2020 MCQ 'During
Ventricular fibrillation' asks what is found in VF); MCQ 26 (what is NOT found in mitral stenosis - the live 2023 MCQ asks
which murmur); MCQ 13 (PID usually polymicrobial - the live 2019 MCQ asks what PID includes); MCQ 12 (cord prolapse - the only
similar live item is a NEW question Claude wrote, 2022 N8); Case 1 Q1 (molar pregnancy case - live items are two MCQs on
hydatidiform mole); Case 1 Q3 (newborn with breathing difficulty: management, procedures, equipment and further care - the
live 2016 case question asks the full resuscitation protocol for an apnoeic baby; the main session may treat it as a
repeat); Case 2 Q4 (acute upper abdominal pain: the candidate must reach the diagnosis - the live short answer 'Describe
etiopathology, clinical features and management of acute pancreatitis' names it; the main session may treat it as a
repeat); Case 2 Q1 (abortion with fever - the live case of a 25-year-old with bleeding asks other things).
Replaced by new MCQs (marked new):
- 4 ('immediate management of cardiogenic shock' keyed dopamine infusion: out of date - current guidelines prefer
  norepinephrine, and dopamine has more arrhythmias (SOAP II trial, NEJM 2010; ESC/ AHA guidance)) -> N1;
- 10 (genital ulcers and HIV 'all of the above': option b 'treatment is the same in HIV positive and negative patients' is
  only partly true - WHO syndromic treatment is the same, but herpes and chancroid may need longer or repeated treatment in
  HIV infection - so the key is doubtful) -> N2;
- 15 (dog-bite wound: 'clean, debride and dress' and 'clean and leave open' are both defensible; WHO now allows primary
  closure of some wounds after thorough washing) -> N3;
- 18 (correct management of CSOM: 'daily cleaning and ear drops' and 'keeping the ear dry' are both standard parts of
  treatment - two right options) -> N4;
- 21 (Mantoux test: the intended key 'positive if redness and induration at least 10 mm' is flawed - only induration is
  measured, redness is ignored; no clean right option) -> N5;
- 27 ('not a function of the liver' keyed synthesis of bilirubin: bilirubin is made from haem in macrophages of the spleen
  and bone marrow, but also by the liver's own Kupffer cells - doubtful key) -> N6;
- 28 (mean arterial pressure: no option is right - MAP is diastolic + 1/3 of the pulse pressure, not 2/3) -> N7;
- 29 (hospital-acquired infections 'false': option a is the intended key, but option b 'they are the result of
  indiscriminate antibiotic therapy' is also an over-statement - two false options) -> N8.
MCQs checked and kept: 3 (GCS - keyed 'whether the patient needs ICU admission and treatment': the GCS grades the level of
consciousness, and a GCS of 8 or less means airway protection and intensive care; the other options are clearly wrong);
5 (non-union - bone grafting with internal fixation, the classic treatment); 6 (COC can be given with a 3 cm ovarian cyst -
WHO medical eligibility criteria category 1 for benign ovarian tumours/ cysts; breastfeeding under 6 months is category 4/ 3,
breast cancer and severe active liver disease category 4); 16 (chronic osteomyelitis: anti-TB drugs are not part of the
treatment of pyogenic chronic osteomyelitis; hyperbaric oxygen is an accepted adjunct for refractory disease); 19
(perforating eye injury - urgent primary surgical repair, ideally within 24 hours); 22 (cysticercosis 'except' inhalation of
eggs - infection is by swallowing eggs; meat inspection prevents taeniasis, the source of the eggs, so it is true in the
textbook sense); 26 (mitral stenosis gives a mid-diastolic murmur, not a systolic murmur).
Fixes (typing): MCQ 9 'presbiopia' -> 'presbyopia'; MCQ 24 'maintain' -> 'maintaining', 'dysdiadokokinesis' ->
'dysdiadochokinesis'; MCQ 1 'road traffic accident ,' -> 'road traffic accident,'; Case 2 Q2 'copious greenish sputum of 2
months duration' kept.
FLAGGED for a clinician: Case 1 Q1 (follow-up of molar pregnancy: weekly hCG until normal three times, then monthly - the
Bhutan national protocol was not read); Case 1 Q4 (FAST/ CT availability at a district hospital - the model says 'where
available' and refer); Case 2 Q2 (the model takes bronchiectasis as the probable diagnosis, with lung abscess and TB as
differentials); Case 1 Q3 (neonatal resuscitation steps follow current NRP/ HBB practice - room air first for term babies).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, MBBS / Medicine): BCSE 2010, batch 1"
GROUP_TAG = "mbbs2010"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "mbbs-medicine"
ADDS_TO_PAPER = True  # 2025 is the latest MBBS paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2010 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "MBBS / Medicine"

_M = [
    (1, "When you first see a patient with multiple trauma following a road traffic accident, you must immediately", ["Lift the patient and take to the nearest hospital", "Call for an ambulance and wait till it arrives", "Start with ABC", "Look for the culprit"]),
    (2, "Death from secondary head injury means", ["Following a second accidental head injury", "Following infection after severe head injury", "Following complications due to drugs and other management", "Following cerebral hypoxia"]),
    (3, "Glasgow Coma Scale (GCS) is useful for assessing if", ["Patient requires admission and treatment in ICU", "Patient is fit to be discharged", "Patient needs psychiatric consultation", "Patient is under alcohol intoxication or not"]),
    (5, "Non-union following fracture of bone is treated by", ["Open reduction and internal fixation", "Bone grafting and internal fixation", "Surgical amputation", "External fixation"]),
    (6, "Low dose combined oral contraceptives can be given to a woman who", ["Has a history of breast cancer", "Is breastfeeding a newborn baby", "Has a 3 cm ovarian cyst", "Has serious active liver disease"]),
    (8, "Which of the following is an unsafe work practice?", ["Washing hands", "Not keeping instruments on the sterile drape over the patient", "Passing sharp instruments directly into the surgeon's hand", "Putting all reusable items in 0.5% chlorine solution for 10 minutes after use"]),
    (9, "Which of the following is NOT a life-threatening complication of diabetes mellitus?", ["Blurred vision (presbyopia)", "Lactic acidosis", "Hypoglycaemic coma", "Diabetic ketoacidosis"]),
    (11, "The following is not a treatment of anogenital warts", ["Cryotherapy", "Surgical excision", "Antibiotics", "Podophyllin"]),
    (12, "The following is not true about cord prolapse", ["The fetus is at risk of anoxia", "The aim is to minimise pressure on the cord", "Delivery is always by caesarean section", "It is more common in breech presentation"]),
    (13, "Pelvic inflammatory disease", ["Is usually caused by a single micro-organism", "Is usually caused by multiple micro-organisms", "Does not occur after delivery or miscarriages", "Has no long-term sequelae"]),
    (14, "In which of the following arrhythmias is there no palpable pulse in the carotid artery?", ["Atrial fibrillation", "Ventricular fibrillation", "Multiple ventricular ectopics", "Heart block"]),
    (16, "Which of the following is not true about the treatment of chronic osteomyelitis?", ["Multiple and prolonged antibiotic therapy", "Sequestrectomy", "Hyperbaric oxygen", "Anti-TB drugs"]),
    (17, "Diarrhoea is best treated with", ["IV fluids", "Antibiotics", "Anti-amoebic agents", "Oral rehydration solution"]),
    (19, "A perforating eye injury should be", ["Operated immediately", "Cleaned and treated conservatively", "Operated after a few days", "Given analgesics and advised rest"]),
    (20, "Migraine is a disease diagnosed by", ["CT scan", "MRI", "Classical history", "EEG"]),
    (22, "The following are true about human cysticercosis except", ["It can be treated using albendazole", "Cerebral cysticercosis usually presents as epilepsy", "It can be prevented by effective meat inspection", "It develops following inhalation of the eggs in the air"]),
    (23, "The following about hydatid cyst are true except", ["Most of the cysts develop in the lungs", "Symptoms may be due to enlargement of the cysts", "Rupture may cause spread to other organs", "It may present as an intra-abdominal mass"]),
    (24, "The following about the cerebellum is false", ["It controls emotions", "It is responsible for maintaining the equilibrium of the body", "It receives information from the eyes, ears, spinal cord and cerebral cortex", "Cerebellar disease may result in dysdiadochokinesis"]),
    (25, "In Bell's palsy the following are found except", ["The whole side of the face is smooth and free of wrinkles", "The eye can be closed", "The angle of the mouth sags", "Tears fall over the lower lid"]),
    (26, "The following is not found in a patient with mitral stenosis", ["Opening snap", "Accentuation of the mitral first sound", "Systolic murmur", "Enlargement of the right ventricle"]),
]
import json as _json
MCQ = _json.dumps([{"n": n, "stem": s, "opts": o} for n, s, o in _M])
KEY = {
    1: ("c", "Primary survey first: Airway with cervical-spine control, Breathing, Circulation with haemorrhage control (then Disability and Exposure); moving the patient or waiting comes after the threats to life are dealt with."),
    2: ("d", "Secondary brain injury is damage that develops after the impact from hypoxia, hypotension (cerebral ischaemia), raised intracranial pressure, oedema or seizures - cerebral hypoxia is the key preventable cause."),
    3: ("a", "The GCS grades the level of consciousness (3-15); a GCS of 8 or less ('8 - intubate') means the airway must be protected and the patient needs intensive care. It is not a test for discharge, psychiatry or alcohol."),
    5: ("b", "Established non-union needs stable internal fixation plus bone grafting (autograft) to stimulate union; ORIF alone does not supply osteogenic material, and amputation is a last resort."),
    6: ("c", "WHO medical eligibility criteria: benign ovarian tumours/ cysts are category 1 (no restriction). Breast cancer and severe active liver disease are category 4, and breastfeeding under 6 weeks is category 4 (3 up to 6 months)."),
    8: ("c", "Sharps should be passed in a neutral (hands-free) zone or kidney dish, never hand to hand, to prevent needle-stick and cut injuries; washing hands and chlorine decontamination are safe practices."),
    9: ("a", "Presbyopia (age-related loss of near focusing) is not life-threatening; lactic acidosis, hypoglycaemic coma and DKA can all kill."),
    11: ("c", "Anogenital warts are caused by HPV; they are treated by cryotherapy, excision, podophyllin/ podophyllotoxin, imiquimod or trichloroacetic acid - antibiotics have no effect on viruses."),
    12: ("c", "If the cervix is fully dilated and delivery is imminent, a quick vaginal delivery (forceps, ventouse or breech extraction) is done; otherwise emergency caesarean section. Cord prolapse is commoner with breech, transverse lie and high presenting part."),
    13: ("b", "PID is usually polymicrobial - Chlamydia trachomatis and Neisseria gonorrhoeae with anaerobes and other vaginal flora; it can follow delivery, miscarriage or IUD insertion and causes infertility, ectopic pregnancy and chronic pelvic pain."),
    14: ("b", "Ventricular fibrillation is chaotic electrical activity with no effective ventricular contraction - no cardiac output and no pulse (cardiac arrest: start CPR and defibrillate)."),
    16: ("d", "Chronic (pyogenic) osteomyelitis is treated with prolonged culture-guided antibiotics, surgical debridement/ sequestrectomy and dead-space management; hyperbaric oxygen is an accepted adjunct in refractory cases. Anti-TB drugs are only for tuberculous osteomyelitis."),
    17: ("d", "Most diarrhoea is treated with oral rehydration solution (plus zinc in children); IV fluids only for severe dehydration, antibiotics only for dysentery, cholera and some other cases."),
    19: ("a", "An open-globe (perforating) injury needs urgent primary surgical repair, ideally within 24 hours, with a protective shield (no pressure), no topical drops, IV antibiotics and tetanus cover."),
    20: ("c", "Migraine is a clinical diagnosis based on the typical history (IHS criteria: recurrent headache, unilateral, pulsating, with nausea or photophobia/ phonophobia, with or without aura); imaging is only to exclude other causes."),
    22: ("d", "Human cysticercosis follows swallowing Taenia solium eggs (faecal-oral, from a tapeworm carrier); it is not airborne. Neurocysticercosis is a leading cause of epilepsy and is treated with albendazole/ praziquantel; meat inspection prevents taeniasis, the source of the eggs."),
    23: ("a", "Most hydatid cysts (about 60-70%) are in the liver; the lungs are next (about 20-25%). Symptoms come from the growing cyst, rupture causes spread and anaphylaxis, and a liver cyst can present as an abdominal mass."),
    24: ("a", "Emotions are controlled by the limbic system, not the cerebellum. The cerebellum maintains balance, posture and coordination, receiving input from the eyes, vestibular apparatus, spinal cord and cortex; its disease causes ataxia, intention tremor and dysdiadochokinesis."),
    25: ("b", "In Bell's palsy (lower motor neurone facial palsy) the whole half of the face is weak, including the forehead: the forehead is smooth, the eye cannot be closed (Bell's phenomenon), the mouth angle sags and tears spill over."),
    26: ("c", "Mitral stenosis gives a loud first heart sound, an opening snap and a low-pitched mid-diastolic rumbling murmur with presystolic accentuation, and right ventricular enlargement from pulmonary hypertension - a systolic murmur is not a feature (it suggests mitral regurgitation)."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T)
Q += [
    new_mcq(1, T, "In a patient with cardiogenic shock and persistent hypotension, the vasopressor generally recommended first is", ["Dopamine", "Isoprenaline", "Norepinephrine", "Phenylephrine"], "c",
            "Norepinephrine is preferred: in the SOAP II trial (NEJM 2010) dopamine caused more arrhythmias and, in cardiogenic shock, higher mortality. An inotrope such as dobutamine is added for low cardiac output; the cause (e.g. myocardial infarction) is treated by revascularisation."),
    new_mcq(2, T, "Genital ulcer disease increases the risk of acquiring and transmitting HIV mainly because", ["The ulcer breaks the mucosal barrier and attracts HIV target cells (CD4 lymphocytes, macrophages)", "Antibiotics used for ulcers stimulate HIV replication", "Ulcers occur only in people who are already HIV positive", "HIV is spread mainly by the bacteria that cause the ulcers"], "a",
            "Ulcers (syphilis, chancroid, herpes) breach the epithelium and bring in activated CD4 cells and macrophages, raising HIV acquisition several-fold; HIV-positive people with ulcers also shed more virus. Treating STIs is therefore part of HIV prevention."),
    new_mcq(3, T, "After a dog bite, the most important first-aid measure to reduce the risk of rabies is", ["Applying a tight tourniquet above the wound", "Immediate thorough washing of the wound with soap and running water for about 15 minutes", "Suturing the wound at once", "Applying chilli or turmeric paste to the wound"], "b",
            "WHO: wash and flush the wound with soap (or detergent) and plenty of water for about 15 minutes, then apply an antiseptic such as povidone-iodine; then give rabies vaccine and, for category III exposures, rabies immunoglobulin into the wound."),
    new_mcq(4, T, "In the safe (mucosal or tubotympanic) type of chronic suppurative otitis media, the perforation of the eardrum is typically", ["Marginal, in the posterosuperior quadrant", "In the pars flaccida (attic)", "Central, in the pars tensa", "Absent"], "c",
            "Mucosal (tubotympanic) CSOM has a central perforation of the pars tensa with mucoid discharge and is called safe; squamous (atticoantral) disease with an attic or marginal perforation and cholesteatoma is 'unsafe'."),
    new_mcq(5, T, "The Mantoux tuberculin skin test is read by measuring the", ["Area of redness at 24 hours", "Diameter of induration at 48-72 hours", "Number of vesicles at 7 days", "Size of the bleb immediately after injection"], "b",
            "5 TU (or 2 TU RT23) of PPD is injected intradermally on the forearm and the transverse diameter of induration (not redness) is read at 48-72 hours; 10 mm or more is usually positive, 5 mm in HIV infection. A positive test shows TB infection, not necessarily active disease."),
    new_mcq(6, T, "In the liver, bilirubin is made water-soluble by conjugation with glucuronic acid by the enzyme", ["UDP-glucuronyl transferase", "Haem oxygenase", "Biliverdin reductase", "Alkaline phosphatase"], "a",
            "Haem oxygenase and biliverdin reductase (mainly in macrophages of the spleen and bone marrow) make unconjugated bilirubin; the hepatocyte conjugates it with UDP-glucuronyl transferase (deficient in Gilbert and Crigler-Najjar syndromes) and excretes it in bile."),
    new_mcq(7, T, "A patient's blood pressure is 120/90 mmHg. The mean arterial pressure is about", ["105 mmHg", "100 mmHg", "110 mmHg", "95 mmHg"], "b",
            "MAP = diastolic + one-third of the pulse pressure = 90 + (30/3) = 100 mmHg (diastole lasts longer than systole). A MAP of at least 65 mmHg is the usual target in shock."),
    new_mcq(8, T, "An infection is usually classed as hospital-acquired (nosocomial) when it", ["Was present or incubating at admission", "Appears 48 hours or more after admission and was not incubating at admission", "Occurs only in the intensive care unit", "Is caused only by viruses"], "b",
            "Hospital-acquired infections (urinary catheter, surgical site, ventilator pneumonia, line infections) appear 48 hours or more after admission; they are often caused by resistant organisms and are reduced by hand hygiene, asepsis, short stays and prudent antibiotic use."),
]
Q += [
    saq(1, T, "How will you estimate the extent of a burn in adults using the 'Rule of Nine'?",
        [("Principle: Wallace's rule of nines divides the adult body surface into areas of 9% or multiples of 9% to estimate total body surface area (TBSA) burnt", 1),
         ("Head and neck 9%; each upper limb 9%; front of trunk 18%; back of trunk 18%; each lower limb 18%; perineum/ genitalia 1% (total 100%)", 2.5),
         ("Count only partial- and full-thickness burns (not simple erythema); small or scattered burns by the patient's palm with fingers = about 1%", 1),
         ("Use: TBSA guides fluid resuscitation (Parkland 4 mL x kg x %TBSA, half in the first 8 h) and referral (e.g. over 15-20% adults); Lund-Browder chart is more accurate, especially in children", 0.5)],
        """The rule of nines (Wallace) is a quick bedside method of estimating the percentage of the total body surface area (TBSA) burnt in an adult. The body surface is divided into regions each worth 9% or a multiple of 9%:
- Head and neck: 9%
- Each upper limb: 9% (both 18%)
- Front of the trunk (chest and abdomen): 18%
- Back of the trunk: 18%
- Each lower limb: 18% (both 36%)
- Perineum and genitalia: 1%
Total = 100%.
The areas of partial-thickness and full-thickness burn are added up; simple erythema (superficial, first-degree burn) is not counted. For small or patchy burns, the patient's own palm including the fingers is about 1% of TBSA. The estimate is used to calculate fluid resuscitation (for example the Parkland formula: 4 mL x body weight in kg x %TBSA of Ringer's lactate in 24 hours, half in the first 8 hours from the time of burn) and to decide admission and referral (for example burns over 15% in adults). The rule over-estimates in children, whose heads are relatively larger, so the Lund and Browder chart is preferred for children and is more accurate in all ages."""),
    saq(3, T, "Write a short note on gas gangrene.",
        [("Cause: Clostridium perfringens (welchii) and other clostridia - anaerobic, spore-forming, toxin (alpha-toxin, lecithinase) producing; in deep, dirty, devitalised wounds (war, crush, road accidents, amputation, septic abortion)", 1.5),
         ("Features: sudden severe pain out of proportion, swelling, bronze/ black discoloured skin, serous blood-stained discharge with sweet/ mousy smell, crepitus (gas), toxaemia - tachycardia, hypotension, confusion; onset within 1-3 days", 1.5),
         ("Diagnosis: clinical; Gram stain (Gram-positive bacilli, few pus cells), X-ray shows gas in tissues, culture; CK raised", 0.5),
         ("Treatment and prevention: emergency radical debridement/ excision of all dead muscle (fasciotomy, amputation if needed), high-dose IV penicillin with clindamycin (plus metronidazole), resuscitation and ICU care, hyperbaric oxygen where available; prevention by early wound excision, leaving contaminated wounds open, prophylactic antibiotics", 1.5)],
        """Gas gangrene (clostridial myonecrosis) is a rapidly spreading, life-threatening infection of muscle caused mainly by Clostridium perfringens (welchii), with C. novyi and C. septicum - anaerobic, spore-forming Gram-positive bacilli found in soil and faeces. It follows deep, contaminated wounds with dead muscle and poor blood supply: war and crush injuries, road accidents, compound fractures, high amputations, bowel surgery and septic abortion. The bacteria multiply in dead tissue and produce toxins (alpha-toxin, a lecithinase) that destroy muscle and red cells and cause shock.
Clinical features: onset usually within 1-3 days; sudden severe pain in the wound out of proportion to the findings, rapidly spreading swelling and oedema, skin turning pale then bronze, purple or black with blisters, a thin blood-stained discharge with a sweetish 'mousy' smell, crepitus from gas in the tissues, and severe toxaemia - fever (sometimes low), tachycardia, hypotension, sweating, anxiety or confusion, jaundice from haemolysis and renal failure.
Diagnosis is clinical and urgent: Gram stain of the discharge shows large Gram-positive bacilli with few pus cells; X-ray shows gas in the soft tissues; culture confirms; creatine kinase is raised.
Treatment: resuscitation (IV fluids, blood, oxygen, ICU care); emergency radical surgical debridement of all dead muscle with wide fasciotomy, repeated as needed, and amputation of a limb if necessary; high-dose IV benzylpenicillin with clindamycin (which reduces toxin production) or metronidazole; hyperbaric oxygen where available as an adjunct; tetanus prophylaxis.
Prevention: early and thorough excision of dead tissue in dirty wounds, leaving them open (delayed primary closure), prophylactic penicillin or metronidazole after high-risk wounds and amputations, and avoiding tight plasters and dressings."""),
    saq(4, T, "Write down the principles of management of an unconscious patient.",
        [("Immediate ABC: open and protect the airway (recovery position, suction, airway adjunct, intubate if GCS 8 or less), oxygen, support breathing, IV access, treat shock; protect the cervical spine in trauma", 1.5),
         ("Rapid assessment: GCS, pupils, glucose at the bedside (give IV dextrose if low; thiamine in alcoholics), vital signs, history from attendants, look for trauma, poisoning, focal signs, neck stiffness", 1),
         ("Find and treat the cause: investigations (blood sugar, electrolytes, renal/ liver function, blood gases, CBC, malaria test, toxicology, CT head, lumbar puncture when safe); specific treatment - naloxone, anticonvulsants, antibiotics, reduce raised ICP", 1),
         ("Nursing care: turn 2-hourly (pressure sores), eye care, mouth care, bladder catheter, bowel care, nutrition by nasogastric tube, fluid balance, DVT prevention, physiotherapy, chest care; monitor GCS and vitals; refer to ICU/ specialist; family counselling", 1.5)],
        """1. Immediate resuscitation (ABC): clear and protect the airway (suction, head tilt/ jaw thrust, recovery position, oropharyngeal airway; intubation if the GCS is 8 or less or the airway is at risk), give oxygen and support breathing, insert an IV line, treat shock and arrhythmias. Immobilise the cervical spine if trauma is possible.
2. Rapid assessment: Glasgow Coma Scale, pupils, vital signs, bedside blood glucose (give 50% dextrose if low, with thiamine first in alcoholics or malnourished patients); history from relatives or witnesses (onset, trauma, drugs, poisons, alcohol, diabetes, epilepsy, fever); examination for injury, smell of breath, needle marks, neck stiffness, focal neurological signs and signs of raised intracranial pressure.
3. Find and treat the cause: blood sugar, electrolytes, urea and creatinine, liver function, arterial blood gases, CBC and malaria test, toxicology screen, ECG, CT scan of the head, and lumbar puncture once raised pressure is excluded. Give specific treatment: naloxone for opioid poisoning, antidotes, anticonvulsants for seizures, antibiotics for meningitis, antimalarials, correction of electrolytes, mannitol or head elevation for raised intracranial pressure, surgery for a haematoma.
4. General and nursing care: position the patient on the side, change position every 2 hours, pressure-area care, eye care (lubricant, close lids), mouth care, urinary catheter and bowel care, nasogastric feeding and fluid balance chart, chest physiotherapy and suction, prevention of deep vein thrombosis and contractures; regular monitoring of GCS, pupils and vital signs; refer to ICU or a specialist as needed; counsel and support the family."""),
]

C1 = """Case 1
You are posted to a District Hospital and you are the only Medical Officer in your hospital.
You are faced with the following situations. How will you assess, investigate and manage them?"""
C2 = """Case 2
You are posted to a District Hospital and you are the only Medical Officer in your hospital.
You are faced with the following situations. How will you assess, investigate and manage them?"""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("""1. Dema is 24 years old and has recently got married. She gives a history of 3 months amenorrhoea followed by bleeding per vaginum. She reports feeling nauseated, having anorexia and vomiting. She has been passing grape-like vesicles per vaginum since the morning, associated with pain in the lower abdomen. (3 marks each)
(i) What will you include in your assessment of Dema?
(ii) What is the probable diagnosis?
(iii) What investigations would you do?
(iv) How will you manage this patient?
(v) What would you include in your follow-up of this patient?""", 15,
       [("(i) History (LMP, amount of bleeding, vesicles, hyperemesis, symptoms of thyrotoxicosis, pre-eclampsia, breathlessness); general condition - pallor, pulse, BP (shock, early pre-eclampsia); abdomen - uterus larger than dates, soft, no fetal parts/ heart; speculum - vesicles, bleeding; ovaries (theca-lutein cysts)", 3),
        ("(ii) Hydatidiform mole (molar pregnancy, gestational trophoblastic disease) - probably complete mole", 3),
        ("(iii) Serum beta-hCG (very high), ultrasound ('snowstorm'/ vesicular pattern, no fetus, theca-lutein cysts), CBC and blood group/ cross-match, thyroid function, LFT/ RFT, urine protein, coagulation, chest X-ray (baseline for metastases); histology of tissue", 3),
        ("(iv) Resuscitate (IV line, blood if needed); suction evacuation (suction curettage) under oxytocin cover started after evacuation begins, by an experienced person, ready for haemorrhage; send tissue for histology; anti-D if Rh negative; refer if facilities lacking; hysterectomy only if family complete", 3),
        ("(v) Serial beta-hCG weekly until normal three times, then monthly for 6 months (longer as protocol); reliable contraception (pill/ condom, no IUD) during follow-up; watch for persistent GTD/ choriocarcinoma (rising or plateau hCG, bleeding, cough) - refer for chemotherapy; early ultrasound in the next pregnancy; counselling", 3)],
       """(i) Assessment: history of the period of amenorrhoea, the amount and duration of bleeding, passage of vesicles, pain, hyperemesis, symptoms of thyrotoxicosis (palpitations, tremor) and pre-eclampsia (headache, visual upset), and breathlessness or cough (trophoblastic embolism, metastases). Examine general condition - pallor, pulse, blood pressure (shock from bleeding, or hypertension of early pre-eclampsia), signs of hyperthyroidism. Abdomen: uterus larger than dates, doughy, with no fetal parts and no fetal heart; tenderness. Speculum examination: bleeding and vesicles in the vagina; cervical os. Bimanual: uterine size, enlarged ovaries (theca-lutein cysts).
(ii) Probable diagnosis: hydatidiform mole (molar pregnancy, a gestational trophoblastic disease), probably a complete mole that is being expelled.
(iii) Investigations: serum (quantitative) beta-hCG, which is much higher than for the gestation; pelvic ultrasound - 'snowstorm' or multiple small cystic spaces, no fetus, theca-lutein cysts; full blood count, blood group and cross-match; thyroid function; liver and renal function; urine for protein; coagulation profile; chest X-ray as a baseline for lung metastases; histopathology of the evacuated tissue to confirm.
(iv) Management: resuscitate (IV line, fluids, blood transfusion if needed), correct anaemia; evacuate the uterus promptly by suction evacuation (suction curettage) in theatre by an experienced doctor with blood ready, starting an oxytocin infusion once evacuation has begun to reduce bleeding (not before, to avoid trophoblastic embolism); avoid medical induction with prostaglandins where suction is possible; send all tissue for histology; give anti-D immunoglobulin if Rh negative; treat hyperthyroidism or pre-eclampsia if present; refer to a regional hospital if suction evacuation and blood are not available. Hysterectomy is considered only in older women who have completed their family.
(v) Follow-up: serial serum beta-hCG every week (or two weeks) until it is normal on three occasions, then monthly for at least 6 months (as the national protocol advises); reliable contraception (combined pill or condoms, no IUD until hCG is normal) and no pregnancy during follow-up; teach warning signs - continued bleeding, cough, haemoptysis, headache; a rising or plateauing hCG, or metastases, means persistent gestational trophoblastic neoplasia or choriocarcinoma, which needs referral for chemotherapy (methotrexate); early ultrasound in the next pregnancy and hCG 6 weeks after it ends; emotional support and counselling."""),
    it("""2. Dorji is 35 years old and has been having fever for more than a month. (3 marks each)
(i) What more would you like to know from him?
(ii) What will you include in your assessment of Dorji?
(iii) What are the differential diagnoses?
(iv) What investigations would you do to help you establish the diagnosis?""", 12,
       [("(i) Pattern and timing of fever, chills, night sweats, weight loss, appetite; cough, haemoptysis, TB contact; urinary, bowel, joint, headache symptoms; travel (malaria areas, southern Bhutan), animal contact, raw milk; sexual history, drug use (HIV); drugs taken; past illness", 3),
        ("(ii) General: temperature chart, weight, pallor, jaundice, lymph nodes, rash, clubbing; systems - chest, heart (murmur - endocarditis), abdomen (liver, spleen, masses), joints, nervous system, skin, genitals; record fever pattern", 3),
        ("(iii) Tuberculosis (pulmonary/ extrapulmonary), typhoid/ enteric fever, malaria, brucellosis, scrub typhus/ rickettsia, infective endocarditis, HIV and opportunistic infections, liver/ other abscess, UTI/ pyelonephritis; non-infective - lymphoma, leukaemia, other cancer, connective tissue disease (SLE), drug fever (pyrexia of unknown origin)", 3),
        ("(iv) CBC with differential and ESR/ CRP, peripheral smear for malaria (RDT), blood cultures (several), Widal/ typhoid tests, urine routine and culture, sputum AFB/ GeneXpert, chest X-ray, LFT, RFT, HIV test, brucella/ scrub typhus serology, abdominal ultrasound, echocardiography; later Mantoux, ANA, biopsy of nodes/ marrow, CT", 3)],
       """(i) More history: the onset, pattern (continuous, intermittent, evening rise) and height of the fever, chills and rigors, night sweats, loss of weight and appetite; cough, sputum, haemoptysis, contact with a TB patient; headache, urinary symptoms, diarrhoea or abdominal pain, joint pains, rash; travel or stay in malarious areas (southern Bhutan) or abroad; contact with animals, drinking raw milk; occupation; sexual history and injection drug use (HIV risk); medicines already taken (antibiotics, antimalarials) and drug allergy; past illnesses such as TB, diabetes or heart valve disease.
(ii) Assessment: confirm the fever with a temperature chart; general examination - weight, pallor, jaundice, lymph nodes, clubbing, rash, skin lesions, eschar (scrub typhus), oral thrush; respiratory system; cardiovascular system for new murmurs (infective endocarditis); abdomen for liver or spleen enlargement, tenderness and masses; joints; nervous system and neck stiffness; genital and rectal examination when indicated.
(iii) Differential diagnoses (prolonged fever / pyrexia of unknown origin): infections - tuberculosis (pulmonary or extrapulmonary), enteric fever, malaria, brucellosis, scrub typhus and other rickettsial fevers, infective endocarditis, HIV with opportunistic infections, liver or other deep abscess, urinary tract infection; malignancy - lymphoma, leukaemia, solid tumours (renal, liver); connective tissue diseases - SLE, rheumatoid disease, vasculitis, adult Still's disease; and drug fever.
(iv) Investigations: full blood count with differential and ESR or CRP; peripheral smear and rapid test for malaria; blood cultures (three sets); typhoid tests (culture, Widal with caution); urine routine and culture; sputum for AFB and GeneXpert; chest X-ray; liver and renal function; HIV test; serology for brucella and scrub typhus; abdominal ultrasound; echocardiography if a murmur is present; then, as guided by results, Mantoux test, ANA and rheumatoid factor, lymph node or bone marrow biopsy, CT scan, with referral if the cause is not found."""),
    it("""3. A mother has just delivered and the nurse rushes in to call you saying that the baby is having breathing difficulty. (3 marks each)
(i) How will you manage this baby?
(ii) Describe the procedures performed.
(iii) List the equipment required.
(iv) What further care will you provide the baby?""", 12,
       [("(i) Call for help, note time; dry and keep warm under radiant warmer, position head neutral, clear airway if needed, stimulate; assess breathing, heart rate, colour; if apnoeic/ gasping or HR below 100 - bag-and-mask ventilation within the 'golden minute'", 3),
        ("(ii) Initial steps; positive-pressure ventilation 40-60 breaths/min with room air for term babies (raise oxygen guided by pulse oximetry), check chest rise and correct (MR SOPA); if HR below 60 after 30 s of effective ventilation - chest compressions 3:1 (90 compressions + 30 breaths per min); adrenaline 0.01-0.03 mg/kg IV if HR still below 60; intubation if needed; stop after 10-20 min without heart rate", 3),
        ("(iii) Radiant warmer, warm towels, suction (bulb, catheters), self-inflating bag with masks (size 0 and 1), oxygen and blender, pulse oximeter, laryngoscope and ET tubes (2.5-4), umbilical catheter, syringes, adrenaline and normal saline, stethoscope, clock, gloves", 3),
        ("(iv) Post-resuscitation care: keep warm, monitor temperature, breathing, heart rate, SpO2, blood glucose; early breastfeeding or IV fluids/ feeds; look for causes - sepsis (antibiotics), meconium aspiration, RDS, congenital anomalies; watch for seizures (HIE); vitamin K; refer to neonatal unit; counsel parents; record", 3)],
       """(i) Management: call for help and note the time of birth. Place the baby under a radiant warmer, dry it thoroughly and remove the wet cloth, position the head in neutral (slight extension) with a shoulder roll, clear the mouth then nose only if secretions block the airway, and stimulate by rubbing the back or flicking the soles. Assess breathing, heart rate and colour. If the baby is apnoeic or gasping, or the heart rate is below 100/min, start bag-and-mask ventilation within the first minute (the 'golden minute').
(ii) Procedures: positive-pressure ventilation with a self-inflating bag and a well-fitting mask at 40-60 breaths per minute, using room air for term babies and increasing oxygen according to pulse oximetry; watch for chest rise and correct problems (mask seal, reposition, suction, open mouth, raise pressure, alternative airway - 'MR SOPA'). Reassess the heart rate after 30 seconds of effective ventilation: if it is above 100 and breathing starts, stop gradually; if it is below 60/min, intubate if possible and start chest compressions on the lower third of the sternum (two-thumb method) at a ratio of 3 compressions to 1 breath (90 compressions and 30 breaths a minute) with 100% oxygen; if the heart rate remains below 60 after 60 seconds, give adrenaline 0.01-0.03 mg/kg IV (umbilical vein) or a higher dose by the endotracheal tube, and volume (normal saline 10 mL/kg) for blood loss. If there is no heart rate after about 10-20 minutes of full resuscitation, stopping is considered with the parents informed.
(iii) Equipment: radiant warmer, warm towels and cap, clock; bulb syringe, suction machine and catheters (8-12 F), meconium aspirator; self-inflating bag (about 250 mL) with face masks of term and preterm size; oxygen source with blender and tubing, pulse oximeter; laryngoscope with straight blades 0 and 1, endotracheal tubes 2.5-4.0 mm, stylet; umbilical venous catheter and instruments; syringes and needles, adrenaline 1:10,000, normal saline; stethoscope, gloves and the resuscitation record.
(iv) Further care: keep the baby warm (skin-to-skin when stable) and monitor temperature, breathing, heart rate, oxygen saturation and blood glucose; start breastfeeding early or give IV fluids if the baby is unwell; look for and treat the cause - sepsis (blood culture and antibiotics), meconium aspiration, respiratory distress syndrome, pneumothorax, congenital anomalies; watch for convulsions and other signs of hypoxic-ischaemic encephalopathy; give vitamin K; refer to a neonatal unit when needed; explain to the parents, and record all events and times."""),
    it("""4. Sonam, a 26-year-old man, is brought in with a history of having been beaten by a group of drunken men when he was returning home after the night show. He was allegedly kicked on the abdomen several times. He is in great pain. His pulse is thready, BP is low and he is very pale.
(i) List the possible injuries that can occur in such a case. (4 marks)
(ii) How will you investigate this case? (3 marks)
(iii) What will be the immediate management of such a case? (4 marks)""", 11,
       [("(i) Solid organs - ruptured spleen (commonest), liver laceration, kidney, pancreas; hollow organs - small bowel/ mesentery tear, colon, duodenum, bladder rupture; major vessels/ retroperitoneal haematoma; diaphragm; rib fractures, pneumo/ haemothorax; pelvis and spine fractures; head injury", 4),
        ("(ii) Bedside: Hb/ haematocrit, blood group and cross-match, FAST ultrasound (free fluid), urine for blood, erect chest X-ray (gas under diaphragm, rib fractures), pelvis X-ray; CT abdomen if stable (where available); diagnostic peritoneal tap/ lavage if no ultrasound; amylase, RFT", 3),
        ("(iii) ABCDE primary survey; oxygen; two large-bore IV cannulae, warm crystalloid then blood early (permissive hypotension until bleeding controlled), catheter and urine output, NG tube, analgesia, tetanus; unstable with free fluid/ peritonitis - urgent laparotomy (splenectomy/ repair) or stabilise and refer; record injuries for police (medico-legal case)", 4)],
       """(i) Possible injuries from blunt abdominal trauma: solid organs - rupture of the spleen (the commonest; he is in haemorrhagic shock), laceration of the liver, injury to the kidneys and pancreas; hollow organs - perforation or tear of the small bowel and its mesentery, the duodenum or colon, rupture of the bladder (if full); major vessels and retroperitoneal haematoma; rupture of the diaphragm; with associated rib fractures, haemothorax or pneumothorax, pelvic or spinal fractures and head injury.
(ii) Investigations: haemoglobin and haematocrit (may be normal at first), blood group and cross-match, focused abdominal sonography for trauma (FAST) for free fluid in the abdomen and around the heart, urine for blood (urinary tract injury), erect chest X-ray (gas under the diaphragm, rib fractures, haemothorax) and pelvic X-ray; CT scan of the abdomen if he becomes stable and it is available; diagnostic peritoneal tap or lavage if no ultrasound; serum amylase, urea and creatinine, blood gases.
(iii) Immediate management: primary survey (airway, breathing, circulation, disability, exposure) and resuscitation at once - high-flow oxygen, two large-bore IV cannulae, send blood, warm crystalloid and early blood transfusion (aim for permissive hypotension, systolic about 90 mmHg, until bleeding is controlled), urinary catheter to monitor output (if no urethral injury), nasogastric tube, analgesia (IV morphine titrated), tetanus prophylaxis, nil by mouth. A patient in shock with free fluid in the abdomen or signs of peritonitis needs urgent laparotomy (for example splenectomy or repair of the liver or bowel); as the only doctor, operate if trained and equipped, otherwise stabilise and refer urgently with a doctor or nurse escort. As this is an assault, it is a medico-legal case: record all injuries carefully and inform the police."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("""1. Yangdon is 26 years old and has recently got married. She gives a history of 3 months amenorrhoea followed by bleeding per vaginum. She reports having fever, feeling nauseated, having anorexia and vomiting. She says she has pain in the lower abdomen and has passed some fleshy pieces. (3 marks each)
(i) What will you include in your assessment of Yangdon?
(ii) What is the probable diagnosis?
(iii) What investigations would you do?
(iv) How will you manage this patient?
(v) What would you include in your follow-up of this patient?""", 15,
       [("(i) History - LMP, amount of bleeding, tissue passed, fever, any interference/ unsafe abortion; general - temperature, pulse, BP (shock, sepsis), pallor; abdomen - tenderness, guarding (peritonitis); speculum - os open, products in os, foul discharge, injury; bimanual - uterine size, tenderness, adnexal mass", 3),
        ("(ii) Incomplete abortion with infection - septic (infected) abortion (possibly after induced/ unsafe abortion); exclude ectopic pregnancy and molar pregnancy", 3),
        ("(iii) CBC (Hb, WBC), blood group and cross-match, urine pregnancy test/ beta-hCG, pelvic ultrasound (retained products), high vaginal swab and blood culture, RFT, electrolytes, coagulation, malaria test if indicated; abdominal X-ray if perforation suspected", 3),
        ("(iv) Resuscitate (IV fluids, blood); broad-spectrum IV antibiotics at once (ampicillin + gentamicin + metronidazole or as per guideline); evacuate retained products (MVA/ suction) after antibiotics are started; oxytocin/ misoprostol for bleeding; tetanus, anti-D if Rh negative; refer if perforation, peritonitis or septic shock (laparotomy)", 3),
        ("(v) Monitor temperature, bleeding, pain; complete antibiotics; treat anaemia (iron); check for complications (pelvic infection, infertility, Asherman's); post-abortion family planning counselling and contraception; emotional support; review in 1-2 weeks", 3)],
       """(i) Assessment: history of the last menstrual period, amount of bleeding, what has been passed, pain, fever and its duration, any attempt to end the pregnancy (instrumentation, drugs, untrained person), discharge. General examination: temperature, pulse, blood pressure and respiratory rate (septic or haemorrhagic shock), pallor, dehydration. Abdomen: lower abdominal tenderness, guarding and rigidity (pelvic peritonitis, uterine perforation). Speculum: bleeding, products of conception in the open cervical os, foul-smelling discharge, injuries of the cervix or vagina. Bimanual: open os, uterine size and tenderness, adnexal tenderness or mass.
(ii) Probable diagnosis: incomplete abortion complicated by infection - septic abortion (often after an unsafe induced abortion). Ectopic pregnancy and molar pregnancy should be excluded.
(iii) Investigations: full blood count (anaemia, leucocytosis), blood group and cross-match, urine pregnancy test or serum beta-hCG, pelvic ultrasound for retained products, high vaginal swab and blood cultures, urea, creatinine and electrolytes, coagulation profile (DIC), malaria test if in an endemic area, and an erect abdominal X-ray if perforation is suspected.
(iv) Management: resuscitate - IV line, fluids, blood if needed, oxygen; start broad-spectrum IV antibiotics at once (for example ampicillin and gentamicin with metronidazole, or as the national guideline says); evacuate the retained products of conception by manual vacuum aspiration or suction evacuation once antibiotics have been started (not delayed), carefully because the infected uterus is soft and perforates easily; oxytocin or misoprostol for bleeding; analgesia, tetanus toxoid, anti-D if Rh negative; monitor vital signs and urine output. Refer urgently (or perform a laparotomy if trained) for uterine perforation, peritonitis, a pelvic abscess or septic shock not responding to treatment.
(v) Follow-up: monitor fever, pain and bleeding until settled; complete the antibiotic course; treat anaemia with iron; review in 1-2 weeks for residual infection or retained tissue; counsel about future fertility and the risks of tubal damage and intrauterine adhesions; post-abortion family-planning counselling and start contraception if she wishes; emotional support; if the abortion was induced unsafely, counselling and information about safe services within the law."""),
    it("""2. Wangdi is 35 years old and presents with cough and copious greenish sputum of 2 months duration. He does not have fever and occasionally coughs up blood. On auscultation coarse crackles are audible and the patient is noticed to have clubbing and halitosis.
(i) What is the probable diagnosis? (3 marks)
(ii) How will you investigate this patient? (4 marks)
(iii) How will you manage this patient? (5 marks)""", 12,
       [("(i) Bronchiectasis (chronic copious purulent sputum, haemoptysis, coarse crackles, clubbing, halitosis); differentials - lung abscess, tuberculosis (and post-TB bronchiectasis), carcinoma of the lung", 3),
        ("(ii) Sputum Gram stain, culture and sensitivity, AFB smear and GeneXpert (exclude TB); chest X-ray (tram lines, ring shadows, cysts); HRCT chest (diagnostic: dilated bronchi, signet ring); CBC, spirometry; look for causes - HIV, immunoglobulins, sweat test/ CF, ABPA (IgE, aspergillus), bronchoscopy if localised/ haemoptysis", 4),
        ("(iii) Airway clearance - chest physiotherapy, postural drainage, active cycle of breathing, hydration, mucolytics; antibiotics for exacerbations by culture (e.g. amoxicillin, ciprofloxacin for Pseudomonas) for 14 days; bronchodilators if wheezy; vaccination (influenza, pneumococcal); stop smoking; treat cause (TB treatment); haemoptysis - tranexamic acid, refer (bronchial artery embolisation); surgery for localised disease; long-term macrolide for frequent exacerbations; nutrition, follow-up", 5)],
       """(i) Probable diagnosis: bronchiectasis - a long history of cough with copious purulent (green) sputum, occasional haemoptysis, coarse crackles, clubbing and foul breath. The differential diagnoses are lung abscess (usually with fever and a cavity with a fluid level), pulmonary tuberculosis (and bronchiectasis after old TB, common in Bhutan), and carcinoma of the lung (in an older smoker).
(ii) Investigations: sputum for Gram stain, culture and sensitivity, AFB smear and GeneXpert to exclude tuberculosis; chest X-ray (tram-track lines, ring shadows, cystic spaces, or a cavity); high-resolution CT scan of the chest, which confirms bronchiectasis (dilated bronchi larger than the accompanying artery, 'signet ring', no tapering) and shows its extent; full blood count; spirometry; tests for the cause - HIV test, serum immunoglobulins, aspergillus IgE and total IgE (allergic bronchopulmonary aspergillosis), sweat chloride if cystic fibrosis is suspected; bronchoscopy for localised disease (foreign body, tumour) or significant haemoptysis.
(iii) Management: airway clearance is the mainstay - daily chest physiotherapy, postural drainage and the active cycle of breathing technique, good hydration and nebulised saline or mucolytics; antibiotics for exacerbations according to sputum culture (for example amoxicillin, or ciprofloxacin for Pseudomonas) for about 14 days; bronchodilators if there is airflow obstruction; influenza and pneumococcal vaccines; stop smoking and treat nutrition; treat any cause found (anti-TB treatment for active TB, steroids and itraconazole for ABPA, immunoglobulin replacement); long-term macrolide (azithromycin) for frequent exacerbations; haemoptysis - rest, antibiotics, tranexamic acid, and referral for bronchial artery embolisation or surgery if massive; surgical resection for localised disease that does not respond; regular follow-up."""),
    it("""3. A baby who was delivered at home is brought to the hospital. It is the dead of winter and the baby is very cold and refusing to feed.
(i) Define hypothermia in the newborn. (3 marks)
(ii) How can you prevent hypothermia in the newborn? (4 marks)
(iii) List the methods of warming a newborn and maintaining body temperature. (4 marks)""", 11,
       [("(i) Axillary temperature below 36.5 °C (WHO): cold stress 36.0-36.4 °C, moderate hypothermia 32.0-35.9 °C, severe below 32 °C; signs - cold feet then trunk, poor feeding, lethargy, weak cry, bradycardia, hypoglycaemia", 3),
        ("(ii) The warm chain: warm delivery room (25-28 °C), immediate drying, skin-to-skin contact, cover head and body, early breastfeeding, delay bathing (24 h), warm transport, warm resuscitation, training and awareness of mothers; extra care for low-birth-weight babies", 4),
        ("(iii) Skin-to-skin (kangaroo) contact; radiant warmer or incubator; pre-warmed blankets, cap and socks, warm room/ heater; for severe hypothermia rewarm in warmer/ incubator, check temperature every 15-30 min; treat hypoglycaemia (IV dextrose/ feeds), oxygen, look for sepsis (antibiotics); avoid hot-water bottles directly", 4)],
       """(i) Neonatal hypothermia is an axillary (or skin) temperature below 36.5 °C (WHO). Cold stress is 36.0-36.4 °C, moderate hypothermia 32.0-35.9 °C and severe hypothermia below 32 °C. The baby feels cold (first the feet, then the trunk), is lethargic, feeds poorly, has a weak cry, and may have bradycardia, slow breathing, hypoglycaemia, sclerema or bleeding. Hypothermia is common at home deliveries in winter and greatly increases neonatal deaths, especially in low-birth-weight babies.
(ii) Prevention - the 'warm chain': deliver in a warm room (25-28 °C) without draughts; dry the baby immediately after birth and remove wet cloths; place the baby skin-to-skin on the mother's chest and cover both; put on a cap and wrap the baby in warm, dry clothes; start breastfeeding within the first hour; delay the first bath for at least 24 hours; keep mother and baby together (rooming-in); keep the baby warm during transport and resuscitation; teach mothers and families to check the baby's feet and tummy and to keep the baby covered; give extra care (kangaroo mother care) to small babies.
(iii) Warming methods: skin-to-skin (kangaroo) contact with the mother in a warm room, covered with a blanket; a radiant warmer or an incubator (servo-controlled where available); pre-warmed blankets, cap, socks and mittens; a warm room with a heater. For moderate or severe hypothermia, rewarm under a radiant warmer or in an incubator, checking the temperature every 15-30 minutes until normal; give oxygen if needed, check and correct blood glucose (feeds or IV 10% dextrose), give fluids, and look for and treat sepsis (antibiotics). Avoid direct contact with hot-water bottles or heaters, which can burn the baby. Once warm, continue breastfeeding and keep the baby warm."""),
    it("""4. Wangmo, a 48-year-old lady, presents with severe pain in the upper abdomen, sudden in onset, continuous, with radiation to the back. She has been retching continuously and on examination is found to be pale and sweating, with an elevated pulse rate and lowered BP.
(i) What are the differential diagnoses? (4 marks)
(ii) How will you investigate this case? (4 marks)
(iii) How will you manage this case? (4 marks)""", 12,
       [("(i) Acute pancreatitis (most likely - gallstones or alcohol); perforated peptic ulcer; acute cholecystitis/ biliary colic/ cholangitis; ruptured/ leaking abdominal aortic aneurysm or aortic dissection; acute myocardial infarction (inferior); mesenteric ischaemia; intestinal obstruction", 4),
        ("(ii) Serum amylase/ lipase (over 3 times normal), CBC, RFT, electrolytes, calcium, glucose, LFT, LDH, CRP, ABG; ECG and troponin; erect chest X-ray (gas under diaphragm) and abdominal X-ray; ultrasound abdomen (gallstones, free fluid, aorta); CT abdomen after 72 h or if diagnosis unclear; severity scoring (Ranson/ Glasgow, BISAP)", 4),
        ("(iii) Resuscitate - oxygen, two IV lines, aggressive IV fluids (Ringer's lactate) guided by urine output, catheter; analgesia (opioids); antiemetic, NG tube if vomiting; nil by mouth then early oral/ enteral feeding; monitor vitals, glucose, calcium; no routine antibiotics (only for infected necrosis/ cholangitis); ERCP for gallstone cholangitis; cholecystectomy later; ICU/ refer if severe; treat other causes found (laparotomy for perforation)", 4)],
       """(i) Differential diagnoses: acute pancreatitis is most likely (sudden severe continuous epigastric pain radiating to the back with vomiting and shock; causes - gallstones and alcohol); perforated peptic ulcer; acute cholecystitis, biliary colic or cholangitis; a leaking or ruptured abdominal aortic aneurysm or aortic dissection (pain to the back with shock); acute inferior myocardial infarction; acute mesenteric ischaemia; and high intestinal obstruction.
(ii) Investigations: serum amylase or lipase (more than three times the upper limit supports pancreatitis); full blood count, urea, creatinine, electrolytes, calcium, blood glucose, liver function tests, LDH, CRP and arterial blood gases (also for severity scoring - Ranson, Glasgow-Imrie or BISAP); ECG and troponin to exclude myocardial infarction; erect chest X-ray for gas under the diaphragm (perforation) and pleural effusion, and plain abdominal X-ray; abdominal ultrasound for gallstones, a dilated bile duct, free fluid and the aorta; contrast CT of the abdomen if the diagnosis is uncertain or after 72 hours to assess necrosis and complications.
(iii) Management (acute pancreatitis): resuscitate - oxygen, two large-bore IV lines, early generous IV fluids (Ringer's lactate) guided by pulse, blood pressure and urine output (urinary catheter); adequate pain relief (opioids such as morphine or pethidine); antiemetics and a nasogastric tube if vomiting persists; nil by mouth at first, then early oral or nasogastric feeding as tolerated; monitor vital signs, urine output, blood glucose, calcium and oxygen saturation; no routine prophylactic antibiotics (only for infected necrosis or cholangitis); urgent ERCP for gallstone pancreatitis with cholangitis or obstruction, and cholecystectomy during the same admission or soon after; advise stopping alcohol. Severe pancreatitis (organ failure) needs ICU care - refer early. If another cause is found, treat it (for example laparotomy for a perforated ulcer, urgent vascular referral for an aneurysm)."""),
])
for q in Q:
    if q["key"] == "C1Q1":
        q["issues"] = ["Molar pregnancy follow-up schedule (weekly hCG to normal three times, then monthly) given from standard texts; the Bhutan national protocol was not read: clinician to confirm."]
    if q["key"] == "C1Q3":
        q["issues"] = ["Neonatal resuscitation steps follow current NRP/ HBB practice (room air first for term babies, 3:1 compressions): clinician to confirm."]
    if q["key"] == "C1Q4":
        q["issues"] = ["FAST/ CT availability and surgery at a district hospital vary: the model says 'where available' and refer; clinician to confirm."]
    if q["key"] == "C2Q2":
        q["issues"] = ["Model takes bronchiectasis as the probable diagnosis, with lung abscess, TB and carcinoma as differentials: clinician to confirm."]

PATTERN = STANDARD
