"""ME Technical Paper III (Subject Specialisation Paper), Nursing, BCSE 2022 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2025 Nursing paper (the latest), so it is ADDED to the pattern. The 2022 layout already
matches it (30 MCQ x 1, 4 SAQ x 5 with parts, two 50-mark cases): no marks changed. Case I Q4 a)/b) and Case II Q5 a)/b)
are written as (i)/(ii) inside their question (marks unchanged: 5 + 5 and 3 + 3). No figures in this paper.
MCQs rebuilt by hand from the PDF text (the automatic parse failed). Small fixes: MCQ 18 'Washers' -> 'Washes';
Case I Q3 'to determine the pulse pressure is' -> 'to determine the pulse pressure'.
Replaced by new MCQs (marked new): 12 (pregnant client with diabetes - urine glucose/ketones vs blood pressure both
defensible; blood glucose is not offered), 18 (two actions wrong by current guidance: drying from forearm to fingers and
washing only 10-15 seconds - WHO says 40-60 s).
No repeats of questions already live for Nursing (similar topics only: pulmonary embolism, transfusion reaction, TB
diagnosis, meningitis signs are asked in other years with different questions).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Nursing): BCSE 2022, batch 1"
GROUP_TAG = "nursing2022"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "nursing"
ADDS_TO_PAPER = True  # 2025 is the latest Nursing paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Nursing"

MCQ = r"""[
{"n": 1, "stem": "Which assessment is most important for the nurse to prepare before advancing a client from liquid to solid food?", "opts": ["Food preferences", "Appetite", "Presence of bowel sounds", "Chewing ability"]},
{"n": 2, "stem": "A client with a known history of panic disorder comes to the emergency room and requests the nurse, “Please help me. I think I’m having a heart attack.” What should the nurse do first?", "opts": ["Identify the manifestations related to panic disorder.", "Check the client’s vital signs.", "Determine what triggered the pain.", "Encourage the client to use relaxation techniques."]},
{"n": 3, "stem": "Which one of the following is the most accurate method for confirming the diagnosis of pulmonary tuberculosis?", "opts": ["History of hemoptysis", "A positive purified protein derivative test (PPD)", "A sputum culture positive for Mycobacterium tuberculosis", "A chest X-ray positive for lung lesions"]},
{"n": 4, "stem": "A client with diabetes mellitus has a blood glucose level of 644 mg/dl. Which type of acid-base imbalance is the client likely to develop?", "opts": ["Metabolic acidosis", "Metabolic alkalosis", "Respiratory acidosis", "Respiratory alkalosis"]},
{"n": 5, "stem": "A nurse is measuring the fundal height on a client whose period of gestation is 37 weeks when the client complains of feeling light headed. What could be its most likely cause?", "opts": ["Fear", "A full bladder", "Anemia", "Compression of the vena cava"]},
{"n": 6, "stem": "Which of the following parameters should be assessed on a daily basis for a patient diagnosed with nephrotic syndrome?", "opts": ["Activity tolerance", "Blood urea nitrogen level", "Weight", "Albumin"]},
{"n": 7, "stem": "A nurse is preparing to administer a cleansing enema. The nurse positions the client in the", "opts": ["left lateral position with right leg flexed.", "supine position.", "dorsal recumbent.", "right lateral position with left leg flexed."]},
{"n": 8, "stem": "A nurse is caring for a pregnant client with a history of Human Immunodeficiency Virus (HIV). Which of the following nursing diagnoses has the highest priority?", "opts": ["Self-care deficit", "Risk for infection", "Imbalanced nutrition", "Activity intolerance"]},
{"n": 9, "stem": "A client started on blood transfusion 30 minutes ago complains of breathing difficulty, itching and chest tightness. What should the nurse do first?", "opts": ["Recheck the blood compatibility", "Check the vital signs", "Call the physician", "Stop the transfusion"]},
{"n": 10, "stem": "A postpartum client has a nursing diagnosis of risk for infection. A goal has been developed that states: “The client will remain free of infection during her hospital stay.” Which assessment data would support that the goal has been met?", "opts": ["Presence of chills", "Abdominal tenderness", "Absence of fever", "Loss of appetite"]},
{"n": 11, "stem": "A nurse is assessing an older client’s functional abilities and ability to perform Activities of Daily Living (ADLs). The nurse focuses the assessment on", "opts": ["self-care needs, such as toileting, feeding, and ambulating.", "the normal everyday routine in the home.", "ability to do light housework, heavy housework, and pay the bills.", "ability to drive a car."]},
{"n": 12, "stem": "A pregnant client with diabetes mellitus arrives at the clinic for a follow up visit. In this client, the nurse most importantly monitors", "opts": ["urine for glucose and ketones.", "blood pressure, pulse, and respirations.", "urine for specific gravity.", "presence of edema."]},
{"n": 13, "stem": "A nurse is preparing for suction on a client through a tracheostomy tube. Which protective items would the nurse wear to perform this procedure?", "opts": ["Gown, mask, and sterile gloves", "Goggles, mask, sterile gloves", "Mask, gown, and a cap", "Mask, sterile gloves, and a cap"]},
{"n": 14, "stem": "A client has a diagnosis of acute abdomen and the cause has not been determined. Which of the following orders should the nurse question at this time?", "opts": ["Insertion of nasogastric tube", "Insertion of intravenous line", "Administration of narcotic analgesic", "Institution of an NPO diet status"]},
{"n": 15, "stem": "A nurse is caring for a client experiencing hypertensive crisis. The physician tells the nurse that medication will be prescribed to help reduce both preload and afterload. The nurse anticipates that the physician will prescribe which of the following medication?", "opts": ["Digoxin", "Nitroprusside sodium", "Morphine sulfate", "Furosemide"]},
{"n": 16, "stem": "It is best described as a systematic, rational method of planning and providing nursing care for individual, families, group and community:", "opts": ["Assessment", "Diagnosis", "Nursing process", "Implementation"]},
{"n": 17, "stem": "The nurse on duty identifies that a patient receiving chemotherapy has lost weight. Which is the best nursing intervention?", "opts": ["Providing low carbohydrate meals", "Explaining effect of chemotherapy", "Encouraging the intake of large meals", "Administering ordered antiemetics before meals"]},
{"n": 18, "stem": "A nurse is orientating a new nurse to the clinical unit. The nurse determines that the new nurse needs further teaching if which action performed by the new nurse during a routine hand washing procedure?", "opts": ["Keeps hands lower than elbows", "Dries from forearm down to fingers", "Washes continuously for 10 to 15 seconds", "Uses 3 to 5mls of soap from dispenser"]},
{"n": 19, "stem": "A nurse is caring for a 26-years-old male inpatient diagnosed with bipolar disorder and mania. What interventions should the nurse take?\n1. Encourage group activities\n2. Speak calmly and use slow interactions\n3. Avoid arguing with the patient\n4. Organize team sport activities for the patients", "opts": ["1, 4", "2 only", "3 only", "2, 3"]},
{"n": 20, "stem": "A 9-year-old boy is admitted to the Pediatric ward with a diagnosis of viral meningitis. He is experiencing a severe headache, a stiff neck, vomiting, photophobia and drowsiness. The nurse can make the patient comfortable by", "opts": ["providing him with large and soft pillow.", "teaching him deep breathing.", "encouraging him to drink fluids.", "closing the shades and dimming the lights."]},
{"n": 21, "stem": "A nurse calls a physician with the concern that a patient has developed pulmonary embolism. Which of the following symptoms has the nurse MOST likely observed?", "opts": ["The patient is somnolent with decreased response to the family.", "The patient suddenly complains of chest pain and shortness of breath.", "The patient has developed a wet cough and the nurse hears crackles on auscultation of lungs.", "The patient has a fever, chills and loss of appetite."]},
{"n": 22, "stem": "Which of the following is a characteristic of reassuring fetal heart rate pattern?", "opts": ["A fetal heart rate of 170-180bpm", "A baseline variability of 25-35bpm", "Ominous periodic changes", "Acceleration of FHR with fetal movements"]},
{"n": 23, "stem": "The patient with suspected meningitis is admitted to the ward. The doctor is performing an assessment to determine meningeal irritation and spinal nerve root inflammation. A positive Kernig’s sign is charted if the nurse notes", "opts": ["pain on flexion of the hip and knee.", "nuchal rigidity on flexion of the neck.", "pain when the head is turned to the left side.", "dizziness when changing positions."]},
{"n": 24, "stem": "A priority goal of involuntary hospitalization of the severely mentally ill patient is", "opts": ["re-orientation to reality.", "elimination of symptoms.", "protection from harm to self and others.", "return to independent functioning."]},
{"n": 25, "stem": "On admission to the Psychiatric ward, the patient is trembling and appears fearful. The nurse’s initial response should be to", "opts": ["give the patient orientation materials and review the rules and regulations.", "introduce him/herself and accompany the patient to the room.", "take the patient to the day room and introduce her to other patients.", "ask the nursing assistant to get the patient’s vital signs and complete admission procedure."]},
{"n": 26, "stem": "A nurse is administering a shot of vitamin K to a 30-day old infant. Which of the following target areas is the most appropriate?", "opts": ["Gluteus Maximus", "Gluteus Minimus", "Vastus lateralis", "Vastus Medialis"]},
{"n": 27, "stem": "Which of the following is accurate pertaining to physical exercise and type 2 Diabetes Mellitus?", "opts": ["A physical exercise can slow progression of type 2 diabetes mellitus", "Strenuous exercise is beneficial when blood glucose is high", "Patients who take insulin engage in strenuous physical exercise might experience hyperglycemia", "Adjusting insulin regimen allows for safe participation in all forms of exercise"]},
{"n": 28, "stem": "The principal goals of therapy for elderly patients who have poor glycemic control is/are", "opts": ["enhancing the quality of life.", "decreasing the chance of complications.", "improving self-care through education.", "All of the above"]},
{"n": 29, "stem": "A nurse would question an order to irrigate the ear canal in which of the following circumstances?", "opts": ["Ear pain", "Hearing loss", "Otitis externa", "Perforated tympanic membrane"]},
{"n": 30, "stem": "Nurse is assessing a patient admitted with second and third degree burns on face, arms and chest. Which finding indicates potential problem?", "opts": ["Partial pressure of arterial oxygen (PaO2) value of 80mm Hg", "Urine output of 20ml/hour", "White pulmonary secretions", "Rectal temperature of 100.6 °F (38 °C)"]}
]"""
KEY = {
    1: ("d", "The client must be able to chew safely before solid food; bowel sounds were checked before starting liquids."),
    2: ("b", "Chest pain must be treated as cardiac until ruled out: check vital signs first."),
    3: ("c", "A positive sputum culture for M. tuberculosis confirms the diagnosis."),
    4: ("a", "Severe hyperglycaemia leads to diabetic ketoacidosis - metabolic acidosis."),
    5: ("d", "Supine hypotension: the gravid uterus compresses the inferior vena cava."),
    6: ("c", "Daily weight tracks fluid retention (oedema) in nephrotic syndrome."),
    7: ("a", "Left lateral (Sims') position with the right leg flexed follows the anatomy of the rectum and sigmoid colon."),
    8: ("b", "HIV weakens immunity, so risk for infection is the priority."),
    9: ("d", "Signs of a transfusion reaction: stop the transfusion first, keep the line open with saline, then assess and call."),
    10: ("c", "Absence of fever shows that the client is free of infection."),
    11: ("a", "ADLs are basic self-care tasks: bathing, dressing, toileting, feeding, ambulating."),
    13: ("b", "Suctioning can splash secretions: goggles, mask and sterile gloves (sterile technique)."),
    14: ("c", "Narcotic analgesics may mask symptoms before the cause of an acute abdomen is found (traditional teaching)."),
    15: ("b", "Sodium nitroprusside dilates both veins and arteries, lowering preload and afterload."),
    16: ("c", "The nursing process is the systematic, rational method of planning and giving care."),
    17: ("d", "Antiemetics before meals control nausea so the patient can eat."),
    19: ("d", "A manic patient needs a calm approach without argument; group and competitive activities overstimulate."),
    20: ("d", "Photophobia: a dim, quiet room reduces discomfort."),
    21: ("b", "Sudden chest pain and breathlessness are typical of pulmonary embolism."),
    22: ("d", "Accelerations with fetal movement are reassuring; 170-180 bpm and variability over 25 bpm are not."),
    23: ("a", "Kernig's sign: with hip and knee flexed, trying to extend the knee causes pain and resistance."),
    24: ("c", "Involuntary admission aims first to protect the patient and others from harm."),
    25: ("b", "Introduce yourself and stay with the frightened patient to build trust and reduce anxiety."),
    26: ("c", "Vastus lateralis is the preferred IM site in infants."),
    27: ("a", "Regular exercise improves insulin sensitivity and can slow the progression of type 2 diabetes."),
    28: ("d", "In elderly patients with poor control the goals are quality of life, fewer complications and better self-care."),
    29: ("d", "Ear irrigation is contraindicated when the tympanic membrane is perforated."),
    30: ("b", "Urine output below 30 ml/hour (0.5 ml/kg/hour) shows inadequate fluid resuscitation in burns."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "A pregnant woman without known diabetes is usually screened for gestational diabetes with an oral glucose tolerance test at", ["8-12 weeks", "16-20 weeks", "24-28 weeks", "36-40 weeks"], "c",
            "Routine screening for gestational diabetes is done at 24-28 weeks, when insulin resistance rises."),
    new_mcq(2, T, "According to WHO, the whole procedure of handwashing with soap and water should take about", ["5-10 seconds", "15 seconds", "40-60 seconds", "3 minutes"], "c",
            "WHO: handwashing with soap and water takes 40-60 seconds; an alcohol hand rub takes 20-30 seconds."),
    saq(1, T, """Write short answers for the following questions on Basic Life Support (BLS).
a) What are the two maneuvers used by the rescuers to maintain an open airway during the airway management? (2 marks)
b) List the characteristics of a high-quality CPR. (3 marks)""",
        [("a) Head tilt-chin lift; jaw thrust (without head extension if spinal injury suspected)", 2),
         ("b) Rate 100-120/min; depth at least 5 cm (5-6 cm) in adults; full chest recoil; minimal interruptions (<10 s); avoid excessive ventilation, 30:2; rotate compressor every 2 min, hard flat surface", 3)],
        """a) Head tilt-chin lift, and jaw thrust (used when a cervical spine injury is suspected).
b) Push hard and fast: compressions at 100-120 per minute, at least 5 cm (not more than 6 cm) deep in adults, in the centre of the chest on a firm surface; allow full chest recoil after each compression; minimise interruptions (less than 10 seconds); avoid excessive ventilation (30:2 without an advanced airway, each breath over 1 second with visible chest rise); change the compressor every 2 minutes to avoid fatigue."""),
    saq(2, T, """Diagnosing is the second phase of the nursing process.
a) Define nursing diagnosis. (2 marks)
b) What are the three components of a nursing diagnosis label? (3 marks)""",
        [("a) A clinical judgement about the individual's, family's or community's responses to actual or potential health problems/ life processes, giving the basis for nursing interventions for which the nurse is accountable (NANDA-I)", 2),
         ("b) PES: Problem (diagnostic label), Etiology (related factors - 'related to'), Signs and symptoms/ defining characteristics ('as evidenced by')", 3)],
        """a) A nursing diagnosis is a clinical judgement about the human responses of an individual, family, group or community to actual or potential health problems or life processes; it provides the basis for selecting nursing interventions to achieve outcomes for which the nurse is accountable (NANDA International).
b) The PES format: (1) Problem - the diagnostic label, e.g. 'Acute pain'; (2) Etiology - the related factors, written 'related to ...', e.g. 'related to surgical incision'; (3) Signs and symptoms (defining characteristics), written 'as evidenced by ...', e.g. 'as evidenced by pain score 7/10 and guarding'."""),
    saq(3, T, """Write short answers for the questions on nasal irrigation.
a) What is nasal irrigation? (2 marks)
b) What are the indications of nasal irrigation? (3 marks)""",
        [("a) Rinsing/ flushing the nasal cavity with isotonic (or hypertonic) saline to wash out mucus, crusts, allergens and debris", 2),
         ("b) Any three: chronic/ acute rhinosinusitis, allergic rhinitis, after nasal/ sinus surgery (remove crusts), nasal crusting/ dryness (atrophic rhinitis), post-nasal drip, common cold, removal of irritants/ dust", 3)],
        """a) Nasal irrigation (nasal lavage/ douche) is the rinsing of the nasal cavity with a sterile isotonic or hypertonic saline solution, using a squeeze bottle, syringe or neti pot, so that the solution flows through one nostril and out of the other, washing away mucus, crusts, allergens and debris and moistening the mucosa.
b) Chronic and acute rhinosinusitis; allergic rhinitis; after nasal or sinus surgery (to clean crusts and blood clots and promote healing); atrophic rhinitis and nasal crusting or dryness; post-nasal drip and thick secretions; common cold; and removal of dust and irritants (occupational exposure)."""),
    saq(4, T, """Answer questions on pressure ulcer/injury.
a) Define pressure ulcer/injury. (1 mark)
b) Describe the stages of pressure ulcer. (4 marks)""",
        [("a) Localised damage to skin and/or underlying tissue, usually over a bony prominence (or under a device), from pressure or pressure with shear", 1),
         ("b) Stage 1 non-blanchable erythema of intact skin; Stage 2 partial-thickness skin loss with exposed dermis (shallow ulcer/ blister); Stage 3 full-thickness skin loss, fat visible, no bone/ tendon; Stage 4 full-thickness skin and tissue loss with exposed bone, tendon or muscle (also unstageable, deep tissue injury)", 4)],
        """a) A pressure ulcer (injury) is localised damage to the skin and/or underlying soft tissue, usually over a bony prominence or related to a medical device, resulting from intense or prolonged pressure, or pressure combined with shear (NPIAP).
b) Stage 1: intact skin with non-blanchable redness. Stage 2: partial-thickness loss of skin with exposed dermis - a shallow open ulcer with a pink wound bed or an intact/ ruptured serum-filled blister. Stage 3: full-thickness skin loss; subcutaneous fat may be visible, with slough or undermining, but no bone, tendon or muscle exposed. Stage 4: full-thickness skin and tissue loss with exposed or palpable bone, tendon, muscle or cartilage. Also: unstageable (base covered by slough or eschar) and deep tissue pressure injury (persistent deep red, maroon or purple discolouration)."""),
]
C1 = """CASE I: Client Profile
Mr. Tshewang was admitted to medical unit of the hospital 3 days ago with pneumonia and heart failure. Upon admission, the client was having difficulty in breathing and had an elevated temperature and white blood cell count. Claforan IV was ordered to treat the pneumonia. His weight had increased by 6 pounds in 5 days preceding admission and he had significant swelling in his lower extremities. Mr. Tshewang was receiving IV furosemide twice a day. He became very short of breath while ambulating to the bathroom. To promote rest, an indwelling catheter was inserted. During the last 24 hours, his condition deteriorated and he was transferred to the intensive care unit (ICU).
Case study:
Mr. Tshewang was admitted to the ICU seven hours ago in septic shock. His last set of vital signs were BP 82/66, pulse 82, labored respiration of 32 per minute, temperature of 101.2 °F and his oxygen saturation is 90% on 6 liters of oxygen via mask. Mr. Tshewang's skin is pale and moist, his radial pulse is fast and thready, capillary refill is 3 seconds, and he is complaining of nausea. The nurse auscultates crackles and wheezes in all lung fields and his bowel sound is hypoactive. Mr. Tshewang is restless and has difficulty answering questions at times because of slight confusion. The physician has ordered to monitor his urine output; his last hourly output was 18 ml."""
C2 = """CASE II
Deki, a 38-years-old female with POG of 36 weeks arrives to the Emergency department with severe headache. She says that her headache does not get relieved even after taking pain killers. She also informs the doctor that she keeps on seeing floaters and had 2 episodes of vomiting. On examination, patient has facial puffiness and some swelling in the feet. She also complains of pain in the upper abdomen.
The patient's vital signs are as follows:
BP: 165/98 mmHg
PR: 104 b/min
RR: 32 t/min
SpO2: 96% in room air
The nurse instructs the patient to give urine sample.
15 minutes after arrival to Emergency department
After handing over the urine sample, patient gets into the bed. The patient develops seizure. The nurse calls for help and other nurses enter the room. They call patient's name, apply oxygen and protect the patient. A nurse calls the doctor and explains that patient is having seizure."""
Q += case("nursing2022", 1, T, C1, items=[
    ("1. Define shock. Discuss the potential causes of septic shock; and state at least three risk factors for developing septic shock.", 10,
     [("Definition: life-threatening circulatory failure - inadequate tissue perfusion and oxygen delivery for cellular needs; septic shock = sepsis with persistent hypotension needing vasopressors (MAP ≥65) and lactate >2 mmol/L despite fluids", 3),
      ("Causes: bacterial (gram-negative and gram-positive), fungal, viral infections - pneumonia, UTI/ catheter, abdominal, wound, IV lines/ invasive devices", 4), ("Three risk factors: extremes of age, immunosuppression/ chronic disease (diabetes, heart failure, cancer), invasive devices (catheter), recent surgery/ hospitalisation, malnutrition", 3)],
     "Shock is a life-threatening state of circulatory failure in which tissue perfusion and oxygen delivery are not enough to meet cellular needs, leading to cell and organ dysfunction. Septic shock is sepsis with persistent hypotension that needs vasopressors to keep the MAP at or above 65 mmHg and a lactate above 2 mmol/L despite adequate fluids. Causes: infection by bacteria (gram-negative such as E. coli, Klebsiella, Pseudomonas; gram-positive such as Staphylococcus, Streptococcus), fungi or viruses, most often from pneumonia (as in Mr. Tshewang), urinary tract infection (including catheter-associated - he has an indwelling catheter), abdominal infections, wounds and infected IV lines. Risk factors: old age or infancy; weakened immunity and chronic illness (heart failure, diabetes, cancer, steroids); invasive devices such as urinary catheters, central lines and ventilators; recent surgery or long hospital stay; malnutrition."),
    ("2. Shock affects all body systems. Discuss the signs and symptoms the shock produces in the following systems: respiratory, cardiovascular, neurological, and hematological.", 10,
     [("Respiratory: tachypnoea, laboured breathing, hypoxaemia (SpO2 90%), crackles, ARDS, respiratory alkalosis then acidosis", 2.5), ("Cardiovascular: hypotension, tachycardia, weak thready pulse, delayed capillary refill, narrow pulse pressure, cold clammy (or early warm) skin, arrhythmias", 2.5),
      ("Neurological: restlessness, anxiety, confusion, lethargy progressing to coma", 2.5), ("Haematological: leucocytosis/ leucopenia, thrombocytopenia, DIC (bleeding, clotting), raised lactate", 2.5)],
     "Respiratory: rapid, laboured breathing (RR 32), hypoxaemia (SpO2 90% on oxygen), crackles and wheezes; acute respiratory distress syndrome may develop; early respiratory alkalosis, later acidosis and respiratory failure. Cardiovascular: hypotension (82/66), narrow pulse pressure, tachycardia with a weak, thready pulse, capillary refill of 3 seconds or more, pale, cool and moist skin (early septic shock may be warm and flushed), arrhythmias and myocardial depression. Neurological: restlessness and anxiety, then confusion and difficulty answering questions (as in Mr. Tshewang), lethargy and finally coma, because of reduced cerebral perfusion. Haematological: raised (or very low) white cell count, low platelets, disseminated intravascular coagulation with bleeding from sites and microthrombi, anaemia and raised lactate."),
    ("3. The physician evaluating Mr. Tshewang asks the nurse to determine the pulse pressure. What is a pulse pressure? Discuss the complications of septic shock.", 10,
     [("Pulse pressure = systolic - diastolic BP; Mr Tshewang 82 - 66 = 16 mmHg (narrow; normal about 40) - low stroke volume", 3),
      ("Complications: acute kidney injury (urine 18 ml/h), ARDS/ respiratory failure, DIC, multiple organ dysfunction syndrome, myocardial dysfunction/ arrhythmias, liver failure, stress ulcer/ GI bleeding, hyperglycaemia, death", 7)],
     "Pulse pressure is the difference between the systolic and diastolic blood pressure. For Mr. Tshewang: 82 - 66 = 16 mmHg, which is narrow (normal about 40 mmHg) and reflects a low stroke volume and vasoconstriction. Complications of septic shock: acute kidney injury (his urine output is only 18 ml/hour), acute respiratory distress syndrome and respiratory failure needing ventilation, disseminated intravascular coagulation, myocardial depression and arrhythmias, liver dysfunction (jaundice, coagulopathy), gastrointestinal ischaemia, stress ulcers and paralytic ileus (hypoactive bowel sounds), metabolic acidosis and hyperglycaemia, multiple organ dysfunction syndrome and death."),
    ("""4. A dopamine drip has been ordered.
(i) Discuss what this medication is for, and side effects that the nurse must monitor. (5 marks)
(ii) The order reads 8 mcg/kg/min of dopamine. The nurse has prepared 800 mg in 500 ml of 0.9% NaCl. Mr. Tshewang's weight is 60 kg. At what rate should the nurse program the IV pump to run (ml/hr)? (5 marks)""", 10,
     [("(i) Vasopressor/ inotrope (catecholamine): raises BP, cardiac output and perfusion in shock after fluids; side effects to monitor: tachycardia, arrhythmias, hypertension, chest pain/ ischaemia, nausea/ vomiting, headache, extravasation - tissue necrosis (give via central line, phentolamine), urine output", 5),
      ("(ii) 8 × 60 = 480 mcg/min = 28.8 mg/h; concentration 800/500 = 1.6 mg/ml; 28.8 ÷ 1.6 = 18 ml/h", 5)],
     """(i) Dopamine is a catecholamine vasopressor and inotrope. In moderate to high doses it stimulates beta-1 receptors (stronger heart contraction, higher cardiac output) and alpha receptors (vasoconstriction), raising blood pressure and organ perfusion in shock once fluids have been given. The nurse monitors BP, heart rate and rhythm continuously (tachycardia, arrhythmias, hypertension), chest pain or ischaemia, headache, nausea and vomiting, urine output and peripheral perfusion, and the IV site for extravasation, which causes tissue necrosis (give through a central line; phentolamine is the antidote). It must not be stopped suddenly.
(ii) Dose per minute = 8 mcg × 60 kg = 480 mcg/min; per hour = 480 × 60 = 28,800 mcg = 28.8 mg/hour. Concentration = 800 mg ÷ 500 ml = 1.6 mg/ml. Rate = 28.8 ÷ 1.6 = 18 ml/hour."""),
    ("5. List five priority nursing diagnoses for Mr. Tshewang.", 10,
     [("Five, 2 marks each, with related factor: ineffective tissue perfusion/ decreased cardiac output; impaired gas exchange/ ineffective breathing pattern; fluid volume imbalance (excess from heart failure/ deficient effective volume); hyperthermia; acute confusion/ risk for injury; risk for/ infection; impaired urinary elimination/ risk for kidney injury; nausea/ imbalanced nutrition; anxiety; activity intolerance", 10)],
     "(1) Ineffective peripheral (and renal, cerebral) tissue perfusion related to septic vasodilation and low cardiac output, as evidenced by BP 82/66, thready pulse, capillary refill 3 s and urine 18 ml/hour. (2) Impaired gas exchange related to pneumonia and pulmonary congestion, as evidenced by SpO2 90% on 6 L, RR 32, crackles and wheezes. (3) Decreased cardiac output related to heart failure and septic myocardial depression. (4) Hyperthermia related to infection (101.2 °F). (5) Acute confusion and risk for injury related to cerebral hypoperfusion. Others: excess fluid volume (heart failure, oedema), risk for spread of infection (catheter), nausea and imbalanced nutrition, anxiety, activity intolerance."),
])
Q += case("nursing2022", 2, T, C2, items=[
    ("1. Why is the patient advised to give urine sample?", 5,
     [("To test for proteinuria (dipstick ≥1+/ protein:creatinine ratio) - with BP ≥140/90 after 20 weeks it confirms preeclampsia", 3), ("Also severity/ other: urinalysis for infection, ketones (vomiting), glucose; baseline for monitoring output and renal function", 2)],
     "Deki has high blood pressure (165/98), headache, visual disturbance, oedema and epigastric pain at 36 weeks - features of preeclampsia. The urine sample is tested for protein (dipstick, protein:creatinine ratio or 24-hour collection): proteinuria with hypertension after 20 weeks confirms preeclampsia and helps judge severity and kidney involvement. Urinalysis also checks for ketones (after vomiting), glucose and infection, and gives a baseline for monitoring."),
    ("2. Why is the patient not advised intravenous fluid?", 5,
     [("Preeclampsia: endothelial damage, capillary leak and low plasma oncotic pressure - IV fluids move into tissues", 2), ("Risk of pulmonary oedema (RR 32 already), cerebral oedema, worsening oedema; fluids restricted (about 80 ml/h total), strict intake-output", 3)],
     "In preeclampsia the blood vessel lining is damaged, capillaries leak and plasma protein (oncotic pressure) is low, so extra intravenous fluid does not stay in the circulation but leaks into the tissues. This can cause pulmonary oedema (she already breathes at 32/min), cerebral oedema and worsening generalised oedema, even though the intravascular volume is low. Fluids are therefore restricted (total about 80 ml/hour or 1 ml/kg/hour) and intake and output are monitored strictly."),
    ("3. What happened to the patient after 15 minutes of arrival to the Emergency department? What is this condition known as?", 4,
     [("She had a generalised (tonic-clonic) seizure/ convulsion due to cerebral irritation (vasospasm, oedema) from severe preeclampsia", 2), ("Condition: eclampsia (seizure in a woman with preeclampsia, not due to another cause)", 2)],
     "Her severe preeclampsia progressed: cerebral vasospasm, oedema and irritation caused a generalised tonic-clonic seizure (convulsion). New-onset seizures in a woman with preeclampsia, with no other cause, is called eclampsia."),
    ("4. What are the drugs of choice to prevent seizure and to treat high BP in pregnant women?", 5,
     [("Seizure prevention/ treatment: magnesium sulphate (e.g. Pritchard or Zuspan regimen; 4 g IV loading then maintenance), antidote calcium gluconate; monitor reflexes, RR, urine", 2.5),
      ("Antihypertensives: labetalol IV/ oral, hydralazine IV, nifedipine oral (methyldopa for chronic/ less severe)", 2.5)],
     "To prevent and treat seizures: magnesium sulphate is the drug of choice - e.g. 4 g IV loading dose over 15-20 minutes followed by 1 g/hour infusion (Zuspan), or the Pritchard IM regimen - monitoring patellar reflexes, respiratory rate and urine output, with calcium gluconate as the antidote for toxicity. To lower severe high BP: labetalol IV or oral, hydralazine IV, or oral immediate/ modified-release nifedipine; methyldopa is used for less severe or chronic hypertension. ACE inhibitors are avoided in pregnancy."),
    ("""5. Define the following.
(i) Preeclampsia (3 marks)
(ii) Eclampsia (3 marks)""", 6,
     [("(i) New-onset hypertension (≥140/90 mmHg) after 20 weeks of gestation with proteinuria or other maternal organ dysfunction (renal, liver, neurological, haematological, uteroplacental)", 3),
      ("(ii) New-onset generalised tonic-clonic seizures in a woman with preeclampsia (antepartum, intrapartum or postpartum), not due to another cause", 3)],
     """(i) Preeclampsia is a pregnancy-specific disorder of new-onset hypertension (BP 140/90 mmHg or more on two occasions) after 20 weeks of gestation with proteinuria, or, without proteinuria, with signs of maternal organ dysfunction - kidney, liver, neurological (headache, visual disturbance), haematological (low platelets) - or fetal growth restriction.
(ii) Eclampsia is the occurrence of new generalised tonic-clonic seizures in a woman with preeclampsia, before, during or after delivery, that cannot be attributed to another cause such as epilepsy."""),
    ("6. What are the risk factors of preeclampsia?", 5,
     [("Any five: first pregnancy/ new partner; previous preeclampsia; age >35 (Deki 38) or <18; multiple pregnancy; chronic hypertension, diabetes, kidney disease, autoimmune disease (APS, SLE); obesity; family history; IVF; long interval between pregnancies; molar pregnancy", 5)],
     "First pregnancy or a new partner; preeclampsia in a previous pregnancy; maternal age over 35 years (Deki is 38) or teenage pregnancy; multiple pregnancy (twins); pre-existing hypertension, diabetes, chronic kidney disease or autoimmune disease (antiphospholipid syndrome, lupus); obesity (BMI over 30); family history of preeclampsia; pregnancy by assisted reproduction; a long interval (over 10 years) between pregnancies; and molar pregnancy."),
    ("7. What are the complications of preeclampsia?", 5,
     [("Maternal: eclampsia, HELLP syndrome, placental abruption, stroke/ cerebral haemorrhage, pulmonary oedema, acute kidney injury, liver rupture, DIC, death", 3), ("Fetal: growth restriction, oligohydramnios, preterm birth, hypoxia/ fetal distress, stillbirth", 2)],
     "Maternal: eclampsia; HELLP syndrome (haemolysis, elevated liver enzymes, low platelets); placental abruption; cerebral haemorrhage or stroke; pulmonary oedema; acute kidney injury; liver haematoma or rupture; disseminated intravascular coagulation; retinal detachment; long-term cardiovascular disease; maternal death. Fetal: intrauterine growth restriction, oligohydramnios, fetal distress (hypoxia), preterm birth (often iatrogenic) and stillbirth."),
    ("8. What are the two nursing diagnoses for this patient? Develop a nursing care plan including goals and nursing interventions for one of the mentioned nursing diagnoses. Provide rationale against each nursing intervention.", 15,
     [("Two diagnoses (2 each): risk for injury (maternal - seizures/ falls/ aspiration) related to cerebral irritability; risk for fetal injury/ impaired fetal gas exchange related to reduced placental perfusion; also ineffective tissue perfusion, excess fluid volume, acute pain (headache), anxiety", 4),
      ("Goals for one diagnosis (measurable, time-bound: no injury, no further seizure, BP <160/110/ target 140-150/90-100, airway patent)", 3),
      ("At least four interventions with rationale: seizure precautions (padded rails, low bed, suction and oxygen ready), left lateral position and airway, give magnesium sulphate and monitor toxicity (reflexes, RR ≥12, urine ≥30 ml/h, calcium gluconate ready), antihypertensives and BP every 15 min, quiet dim room, continuous fetal monitoring, strict intake-output, prepare for delivery", 8)],
     "Nursing diagnoses: (1) Risk for maternal injury (further seizures, falls, aspiration) related to cerebral irritability from eclampsia; (2) Risk for fetal injury (impaired fetal gas exchange) related to reduced uteroplacental perfusion and maternal seizures (also ineffective tissue perfusion, acute pain - headache, anxiety). Care plan for diagnosis 1. Goal: Deki will have no further seizures and no injury during hospital stay; airway stays clear; BP is kept below 160/110 (target about 140-150/90-100) within one hour. Interventions and rationale: place her on her left side and keep the airway clear with suction and oxygen ready - prevents aspiration and improves placental blood flow; keep the bed low with padded side rails and stay with her during a seizure - prevents falls and injury; give magnesium sulphate as ordered and check patellar reflexes, respiratory rate (at least 12/min) and urine output (at least 30 ml/hour) hourly, with calcium gluconate at hand - prevents seizures while detecting toxicity early; give antihypertensives as ordered and check BP every 15 minutes - lowers the risk of stroke and abruption; keep the room quiet with dim lights and group care - reduces stimuli that can trigger seizures; record strict intake and output and restrict fluids - prevents pulmonary oedema; monitor fetal heart continuously and prepare for delivery after stabilisation - delivery is the definitive treatment and protects the fetus; explain care to her and the family - reduces anxiety."),
])
PATTERN = STANDARD
