"""ME Technical Paper III (Subject Specialisation Paper), Nursing, BCSE 2016 - real paper (PDF sent by the founder), held on
2 October 2016. Same layout as the 2025 Nursing paper (the latest: 30 MCQs, 4 short answers x 5, two 50-mark cases,
answer one), so it is ADDED to the pattern. The automatic parse numbered the MCQs wrongly and lost options; all 30 MCQs
were typed again from the paper. No figures in this paper.
Repeats (already live for Nursing; not loaded again, recorded as 2016 appearances, not padded):
- MCQ 5 ('Relate the theory to coping with pain', gate control theory) = live 'Which theory relates to “coping with
  pain”?' (Nursing 2018 MCQ 1, same options).
- Short answer 2 c) ('Name the stages of grief', 1.5 marks) = live part 'a) What are the stages of grief? (2 marks)'
  (end-of-life care short answer). Left out; parts a) and b) are re-marked 2.5 + 2.5 = 5.
So Part I has 29 MCQs here (22 real + 7 new).
Replaced by new MCQs (marked new):
- 2 (health education EXCEPT: 'reduce the frequency of hospital visits' is meant, but fewer visits/ readmissions is
  also a recognised benefit of education, and 'continuity of care' is not a usual stated purpose - no single answer);
- 11 (purpose of tracheal intubation/ tracheostomy: establishing an airway, allowing oxygenation and mechanical
  ventilation and preventing aspiration are all accepted purposes - several right options);
- 16 (infant with a congenital heart defect: none of the options (slow pulse, weight gain, low systolic pressure,
  irregular WBC) is a typical sign - infants show tachycardia, tachypnoea, feeding difficulty and poor weight gain;
  checked: AAFP 'Caring for Infants with Congenital Heart Disease and Their Families',
  https://www.aafp.org/pubs/afp/issues/1999/0401/p1857.html);
- 23 (oxygen flow by simple face mask: usual range is 5-10 L/min (flows below 5 L/min avoided because of CO2
  rebreathing); some references give 5-12 L/min, so '8 to 12 L' and 'none of the above' are both arguable; checked:
  UCSF Hospital Handbook 'Oxygen therapy', https://hospitalhandbook.ucsf.edu/12-oxygen-therapy/12-oxygen-therapy);
- 24 (charge nurse and dressing change: 'discuss later' is the usual key, but the nurse changed gloves without hand
  hygiene, so 'interrupt to remind her to wash her hands' (d) is also defensible);
- 26 (most important nursing order before bolus enteral feeding in major head trauma: none of the options (I/O,
  albumin, glucose, increase feed) is clearly the priority - checking tube position/ residual and raising the head are
  the usual answers; key could not be confirmed);
- 27 (best indicator of imminent death: weak pulse, decreased muscle tone, dilated pupils and slow shallow breathing
  are all signs of approaching death; key could not be confirmed).
Similar topics kept (not the same question): MCQ 18 (who is responsible for obtaining informed consent; live MCQs ask
the nurse's role under the code of ethics and the ethical principle), MCQ 19 (meaning of palliative care; a live short
answer asks to define it as one part of a palliative care question), MCQ 21 (first priority in infection prevention;
live MCQ asks how long WHO handwashing takes), MCQ 14 (hyperkalaemia sign not expected; live MCQ asks ECG change),
short answer 1 (define nursing process and explain its steps; live parts ask to list the five phases, and other
aspects), Case 1 (pressure ulcers and negligence: live items ask the most common contributing factor (MCQ), define and
stage pressure ulcers (short answer), and causes of nursing negligence; the 2016 questions ask other things).
Fixes to the printed wording: MCQ 2 'a important' -> 'an important'; MCQ 4 'a AIDS positive' -> 'an HIV-positive';
MCQ 9 organism names (S. pneumoniae, H. influenzae, N. meningitidis, C. difficile); MCQ 10 'fragile' -> 'frail';
MCQ 14 'Migranes' -> 'Migraines'; MCQ 22 'Erickson' -> 'Erikson'; MCQ 1 'patents' -> 'patients'; MCQ 30 'RBC'
-> 'red blood cells'; Case 2 vital signs 'BP: 130/110mm2Hg, PR/90min' -> 'BP 130/110 mmHg, pulse 90/min'.
Re-layout: the paper already matches the latest marks. Case parts printed a)-h) (Case 1: 5+5+10+5+10+5+5+5 = 50) and
a)-i) (Case 2: 3+6+6+12+2+6+8+6+1 = 50) are numbered 1.-8. and 1.-9.; their sub-parts use (i), (ii), (iii).
Notes in model answers: Case 2 - sublingual nifedipine (as ordered in the paper) is no longer recommended for
lowering blood pressure because it can drop it suddenly (stroke, heart attack); the model answer says so. Hypertension
classifications given: JNC 7 (still used in many Indian/ Bhutanese texts) and the ACC/AHA 2017 and ESH/ WHO grades.
FLAGGED for a Nursing expert: Case 1 Q3 (whether the hospital should act against the nurses) refers to the Bhutan
Medical and Health Council's role in general terms only.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Nursing): BCSE 2016, batch 1"
GROUP_TAG = "nursing2016"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "nursing"
ADDS_TO_PAPER = True  # 2025 is the latest Nursing paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Nursing"

MCQ = r"""[
{"n": 1, "stem": "Nurses must function within the nurses' Code of Ethics. The Code of Ethics is a set of formal guidelines for governing professional action and it assists the nurse in", "opts": ["compromising patient care during time constraint.", "problem solving where judgment is required.", "socialising with patients and their relatives.", "None of the above."]},
{"n": 2, "stem": "Health education is an important component during nursing interventions because of all the reasons EXCEPT:", "opts": ["Reduce the patient's frequency of hospital visits.", "Provide continuity of care.", "Encourage patient participation in goal selection and implementation programme.", "Increase patient's knowledge to promote compliance with health regimen."]},
{"n": 3, "stem": "Which of the following factors contributes to susceptibility to infections?", "opts": ["Literacy status", "Economic status", "Nutritional status", "Social status"]},
{"n": 4, "stem": "A second year nursing student has just suffered a needle stick injury while working with an HIV-positive (AIDS) patient. Which of the following is the most important action that the nursing student should take?", "opts": ["Immediately see a social worker", "Start prophylactic ART treatment", "Start prophylactic pentamidine treatment", "Seek counselling"]},
{"n": 5, "stem": "Relate the theory to “coping with pain”.", "opts": ["Gate control Theory", "Contingency Theory", "Freudian Psychoanalytic Theory", "Hawthorne Theory"]},
{"n": 6, "stem": "After injection of these drugs, the site should not be massaged.", "opts": ["Dexamethasone and Heparin", "Insulin and Ranitidine", "Heparin and Insulin", "Ranitidine and Dexamethasone"]},
{"n": 7, "stem": "A COPD patient on oxygen therapy should be monitored for", "opts": ["Oxygen narcosis", "Carbon dioxide narcosis", "Both a & b are correct", "Both a & b are wrong"]},
{"n": 8, "stem": "A thirty-five-year-old male has been an insulin-dependent diabetic for five years and now is unable to urinate. Which of the following would you most likely suspect?", "opts": ["Atherosclerosis", "Diabetic nephropathy", "Autonomic neuropathy", "Somatic neuropathy"]},
{"n": 9, "stem": "A nurse is putting together a presentation on meningitis. Which of the following microorganisms has not been linked to meningitis in humans?", "opts": ["S. pneumoniae", "H. influenzae", "N. meningitidis", "C. difficile"]},
{"n": 10, "stem": "A frail 87-year-old female has recently been admitted to the hospital with increased confusion and falls over the last 2 weeks. She is also noted to have a mild left hemiparesis. Which of the following tests is most likely to be performed?", "opts": ["FBC (full blood count)", "ECG (electrocardiogram)", "Thyroid function tests", "CT scan"]},
{"n": 11, "stem": "The purpose of tracheal intubation/ tracheostomy tube placement is to", "opts": ["establish a patient's airway.", "provide oxygenation.", "provide mechanical ventilation.", "prevent aspiration."]},
{"n": 12, "stem": "During blood transfusion, what must the nurse monitor for as a possible transfusion reaction?", "opts": ["Resistance reaction", "Leucocyte reaction", "Inflammatory reaction", "Haemolytic reaction"]},
{"n": 13, "stem": "A nurse is making rounds taking vital signs. Which of the following sets of vital signs is abnormal?", "opts": ["11-year-old male – 90 b.p.m., 22 resp/min, 100/70 mmHg", "13-year-old female – 105 b.p.m., 22 resp/min, 105/60 mmHg", "5-year-old male – 102 b.p.m., 24 resp/min, 90/65 mmHg", "6-year-old female – 100 b.p.m., 26 resp/min, 90/70 mmHg"]},
{"n": 14, "stem": "A patient's chart indicates a history of hyperkalaemia. Which of the following would you not expect to see if this condition were acute?", "opts": ["Decreased heart rate", "Paraesthesias", "Muscle weakness of the extremities", "Migraines"]},
{"n": 15, "stem": "You are taking the history of a 14-year-old girl who has a body mass index (BMI) of 18. The girl reports inability to eat, induced vomiting and severe constipation. Which of the following would you most likely suspect?", "opts": ["Multiple sclerosis", "Anorexia nervosa", "Bulimia", "Systemic sclerosis"]},
{"n": 16, "stem": "A nurse is caring for an infant that has recently been diagnosed with a congenital heart defect. Which of the following clinical signs would most likely be present?", "opts": ["Slow pulse rate", "Weight gain", "Decreased systolic pressure", "Irregular WBC lab values"]},
{"n": 17, "stem": "The chain of infection contains all these components EXCEPT:", "opts": ["Reservoir", "Body's natural defences", "Susceptible host", "Mode of transmission"]},
{"n": 18, "stem": "Even though the nurse may obtain the patient's signature on a form, obtaining informed consent is the responsibility of the", "opts": ["Patient", "Physician", "Student nurse", "Supervising nurse"]},
{"n": 19, "stem": "A patient's family member says to the nurse, “The doctor said he will provide palliative care. What does that mean?” The nurse's correct reply is:", "opts": ["“Palliative care is given to those who have less than 3 months to live.”", "“Palliative care aims to relieve or reduce the symptoms of a disease.”", "“The goal of palliative care is to effect a cure of a serious illness or a disease.”", "“Palliative care means the patient and family take a more active role in caring for the patient.”"]},
{"n": 20, "stem": "The nurse is obligated to follow a physician's order unless", "opts": ["the order is a verbal order.", "the physician's order is illegible.", "the order has not been transcribed.", "the order is an error, violates hospital policy, or would be detrimental to the patient."]},
{"n": 21, "stem": "Which of the following is the FIRST priority in preventing infections when providing care for a patient?", "opts": ["Hand washing", "Wearing gloves", "Using a barrier between a patient and the nurse", "Wearing gowns and goggles"]},
{"n": 22, "stem": "A child is 5 years old and has been recently admitted into the hospital. According to Erikson, which of the following stages is the child in?", "opts": ["Trust vs. mistrust", "Initiative vs. guilt", "Autonomy vs. shame", "Intimacy vs. isolation"]},
{"n": 23, "stem": "When the patient is administered oxygen through a simple face mask, the oxygen flow should be delivered at", "opts": ["1 to 2 L", "3 to 4 L", "8 to 12 L", "None of the above"]},
{"n": 24, "stem": "The charge nurse observes a new staff nurse who is changing a dressing on a surgical wound. After carefully washing her hands, the nurse dons sterile gloves to remove the old dressing. After removing the dirty dressing, the nurse removes the gloves and dons a new pair of sterile gloves in preparation for cleaning and redressing the wound. The most appropriate action for the charge nurse is to", "opts": ["interrupt the procedure to inform the staff nurse that sterile gloves are not needed to remove the old dressing.", "congratulate the nurse on the use of good technique.", "discuss dressing change technique with the nurse at a later date.", "interrupt the procedure to inform the nurse of the need to wash her hands after removal of the dirty dressing and gloves."]},
{"n": 25, "stem": "The nurse assesses a prolonged late deceleration of the fetal heart rate while the patient is receiving oxytocin IV to stimulate labour. The priority nursing intervention would be to", "opts": ["turn off the infusion", "turn the patient to the left", "change the fluid to Ringer's Lactate", "increase the IV rate"]},
{"n": 26, "stem": "What do you think is the most important nursing order in a patient with major head trauma who is about to receive bolus enteral feeding?", "opts": ["Measure intake and output", "Check albumin level", "Monitor glucose level", "Increase enteral feeding"]},
{"n": 27, "stem": "Which of the following symptoms is the best indicator of imminent death?", "opts": ["A weak, slow pulse", "Decreased muscle tone", "Fixed, dilated pupils", "Slow, shallow respiration"]},
{"n": 28, "stem": "The nurse writes an expected outcome statement in measurable terms. An example is", "opts": ["Patient will have less pain.", "Patient will be pain free.", "Patient will report pain acuity less than 4 on a scale of 0-10.", "Patient will take pain medication every 4 hours around the clock."]},
{"n": 29, "stem": "After assessing the patient, the nurse formulates the following diagnoses. Place them in order of priority, with the most important (classified as high) listed first: 1. Constipation; 2. Anticipated grieving; 3. Ineffective airway clearance; 4. Ineffective tissue perfusion.", "opts": ["3, 4, 2, 1", "4, 3, 2, 1", "1, 3, 2, 4", "3, 4, 1, 2"]},
{"n": 30, "stem": "A nurse is administering blood to a patient who has a low haemoglobin count. The patient asks how long red blood cells last in his body. The correct response is", "opts": ["The life span of red blood cells is 45 days.", "The life span of red blood cells is 60 days.", "The life span of red blood cells is 90 days.", "The life span of red blood cells is 120 days."]}
]"""

KEY = {
    1: ("b", "A code of ethics guides the nurse's professional judgement and decision-making in ethical problems (it does not allow care to be compromised)."),
    3: ("c", "Poor nutrition weakens immunity (protein, vitamins, zinc) and skin integrity, so nutritional status is a direct host factor in susceptibility to infection."),
    4: ("b", "After first aid (wash the wound with soap and water), the key step is to report and start post-exposure prophylaxis with antiretroviral drugs as soon as possible, ideally within 2 hours and no later than 72 hours."),
    6: ("c", "Heparin sites are not massaged (bruising/ haematoma); insulin sites are not massaged (it changes the rate of absorption)."),
    7: ("b", "In COPD with chronic CO2 retention, high-flow oxygen can reduce the hypoxic drive and worsen ventilation-perfusion mismatch, raising CO2 - CO2 narcosis (drowsiness, confusion). Oxygen is titrated to a target saturation of 88-92%."),
    8: ("c", "Diabetic autonomic neuropathy affects the bladder nerves (neurogenic bladder), causing urinary retention."),
    9: ("d", "Clostridioides (Clostridium) difficile causes antibiotic-associated diarrhoea and colitis, not meningitis; the other three are the classic causes of bacterial meningitis."),
    10: ("d", "New confusion, falls and a one-sided weakness in an elderly person suggest an intracranial lesion such as a chronic subdural haematoma or stroke, so a CT scan of the head is done."),
    12: ("d", "The most dangerous transfusion reaction is the acute haemolytic reaction (ABO incompatibility): fever, chills, back pain, hypotension, dark urine - stop the transfusion at once."),
    13: ("b", "A heart rate of 105/min is above the normal range for a 13-year-old (about 60-100/min); the other sets are within normal ranges for their ages."),
    14: ("d", "Acute hyperkalaemia causes muscle weakness, paraesthesias, bradycardia and arrhythmias; migraine is not a feature."),
    15: ("b", "Low BMI (18), refusal/ inability to eat, self-induced vomiting and constipation in an adolescent girl suggest anorexia nervosa (binge-purge type); in bulimia the weight is usually normal."),
    17: ("b", "The chain of infection: infectious agent, reservoir, portal of exit, mode of transmission, portal of entry, susceptible host. Natural defences are not a link (they break the chain)."),
    18: ("b", "The physician (or the person doing the procedure) must explain the procedure, risks and alternatives and obtain informed consent; the nurse's signature only witnesses the patient's signature."),
    19: ("b", "Palliative care relieves pain and other symptoms and improves quality of life for patients with serious illness and their families; it is not limited to the last months and does not aim at cure."),
    20: ("d", "A nurse must question and not carry out an order that is wrong, against hospital policy or harmful to the patient; verbal or illegible orders are clarified, not simply refused."),
    21: ("a", "Hand hygiene is the single most important measure to prevent the spread of infection; gloves, gowns and goggles are added according to the risk."),
    22: ("b", "Erikson: initiative vs guilt is the preschool stage (about 3-6 years)."),
    25: ("a", "Prolonged late decelerations show uteroplacental insufficiency; oxytocin increases contractions, so it is stopped first, then the woman is turned to the left side, given oxygen and IV fluids, and the doctor informed."),
    28: ("c", "An outcome must be measurable and observable: a pain score below 4 on a 0-10 scale can be measured; 'less pain' and 'pain free' are vague."),
    29: ("d", "Airway first (3), then circulation/ tissue perfusion (4), then the other physiological need (constipation, 1), and the psychosocial need (anticipated grieving, 2) last: 3, 4, 1, 2."),
    30: ("d", "Red blood cells live about 120 days before they are removed by the spleen and liver."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "The main purpose of health education given by the nurse to a patient is to", ["help the patient gain knowledge and skills to take part in his own care and maintain or improve his health", "make the patient depend on the nurse for all decisions", "replace the treatment prescribed by the doctor", "shorten the time the nurse spends with the patient"], "a",
            "Patient education promotes health, prevents illness, helps recovery and coping, and makes the patient an active partner in care (better compliance with treatment)."),
    new_mcq(2, T, "To prevent damage to the tracheal wall, the cuff pressure of an endotracheal or tracheostomy tube in an adult is usually kept at", ["20-30 cm H₂O", "5-10 cm H₂O", "40-50 cm H₂O", "60-80 cm H₂O"], "a",
            "A cuff pressure of about 20-30 cm H₂O seals the airway; higher pressures reduce blood flow to the tracheal mucosa (ischaemia, stenosis), lower pressures allow aspiration."),
    new_mcq(3, T, "An infant with a large ventricular septal defect is developing heart failure. Which sign is the nurse most likely to observe?", ["Fast breathing and sweating during feeds, with poor weight gain", "Slow pulse rate and rapid weight gain from good feeding", "High blood pressure in the arms only", "A low white blood cell count"], "a",
            "Infants in heart failure tire and sweat while feeding, breathe fast and have a fast heart rate, so they feed poorly and fail to gain weight."),
    new_mcq(4, T, "For an adult receiving oxygen through a simple face mask, the usual flow rate is", ["5-10 L/min", "1-4 L/min", "0.5-1 L/min", "20-30 L/min"], "a",
            "A simple face mask is run at about 5-10 L/min (oxygen about 35-55%); flows below 5 L/min are avoided because exhaled carbon dioxide may be rebreathed."),
    new_mcq(5, T, "During a sterile dressing change, the correct way to remove the soiled dressing is to", ["wear clean (non-sterile) gloves, discard them with the dressing and perform hand hygiene before putting on sterile gloves", "remove it with bare hands and then put on sterile gloves", "wear sterile gloves and keep the same gloves on to clean and dress the wound", "remove it with sterile forceps without any gloves or hand hygiene"], "a",
            "Clean gloves are enough to remove the soiled dressing; after removing them, hand hygiene is done and sterile gloves or instruments are used for cleaning and dressing the wound."),
    new_mcq(6, T, "In a patient with a head injury, which position helps to reduce intracranial pressure?", ["Head of the bed raised about 30 degrees with the head and neck in a neutral (straight) position", "Flat on the back with the head turned to one side", "Trendelenburg position (head down)", "Prone position with the neck flexed"], "a",
            "Raising the head about 30 degrees with the neck straight helps venous drainage from the brain; neck flexion or rotation and head-down positions raise intracranial pressure."),
    new_mcq(7, T, "In a dying patient, Cheyne-Stokes respiration is best described as", ["cycles of breathing that become deeper and faster, then shallower, followed by a period of apnoea", "regular, deep and rapid breathing", "a high-pitched sound on inspiration", "continuous slow and regular breathing at 12 breaths per minute"], "a",
            "Cheyne-Stokes breathing is a cyclic waxing and waning of breathing with periods of apnoea; it is common as death approaches."),
    saq(1, T, """Write short answers on the nursing process.
a) What is the nursing process? (2 marks)
b) Explain briefly the steps of the nursing process. (3 marks)""",
        [("a) A systematic, scientific, problem-solving method used by nurses to plan and give individualised, holistic patient care", 1),
         ("a) Features: patient-centred, goal-directed, cyclic/ continuous, uses critical thinking, evaluated and documented", 1),
         ("b) Assessment (collect and organise subjective and objective data) and diagnosis (identify actual/ risk problems - nursing diagnoses)", 1),
         ("b) Planning (set priorities, goals/ expected outcomes, choose interventions - care plan) and implementation (carry out the interventions, document)", 1),
         ("b) Evaluation (compare the patient's response with the expected outcomes; continue, modify or end the plan)", 1)],
        """a) The nursing process is a systematic, scientific problem-solving method that nurses use to identify a patient's health needs and to plan, give and evaluate individualised care. It is patient-centred, goal-directed, cyclic and continuous, based on critical thinking, and it provides a framework for documentation and accountability.
b) Steps of the nursing process:
1. Assessment - collecting, organising, validating and recording data about the patient (subjective data from the patient's history and objective data from observation, examination and investigations).
2. Nursing diagnosis - analysing the data to identify the patient's actual or potential (risk) health problems, written as nursing diagnoses (e.g. 'Acute pain related to surgical incision').
3. Planning - setting priorities, writing measurable goals/ expected outcomes and choosing nursing interventions; the written nursing care plan.
4. Implementation - carrying out the planned interventions, involving the patient and family, and documenting the care given.
5. Evaluation - measuring the patient's response against the expected outcomes and deciding whether to continue, change or end the plan; the process starts again with reassessment."""),
    saq(2, T, """During the course of nursing interventions, the nurse on duty observed Mr. Karma Dorji praying quietly on his bed after he was informed of his disease condition (advanced colon cancer). The nurse also observed him instructing his son to visit temples and monasteries on his behalf.
a) What is the stage of grief Mr. Karma Dorji is going through? Give reasons. (2.5 marks)
b) What is the appropriate nursing intervention for him? (2.5 marks)""",
        [("a) Bargaining stage (Kübler-Ross)", 1.5),
         ("a) Reason: he tries to postpone death/ gain more time through prayer and religious offerings (bargaining with God/ a higher power) after hearing of advanced cancer", 1),
         ("b) Listen actively and allow him to express feelings and fears; accept his behaviour without false reassurance or judgement; stay with him/ be available", 1),
         ("b) Respect and support his spiritual/ religious practices (privacy for prayer, arrange visits by a lama/ religious person, involve family); give honest information; control symptoms; involve family and refer for palliative/ counselling support", 1.5)],
        """a) Mr. Karma Dorji is in the bargaining stage of grief (Kübler-Ross's five stages: denial, anger, bargaining, depression and acceptance). After learning that he has advanced colon cancer, he is praying and asking his son to visit temples and monasteries on his behalf - he is trying, through prayer and religious merit, to 'make a deal' with God or a higher power to postpone death, gain more time or be cured.
b) Nursing interventions:
1. Spend time with him, listen actively and encourage him to talk about his feelings, fears and hopes; do not judge the bargaining or give false reassurance.
2. Respect and support his spiritual and religious beliefs: provide privacy and a quiet time for prayer, help arrange a visit by a lama or religious person, and allow religious objects at the bedside.
3. Give honest, simple information about his condition and treatment when he is ready, together with the doctor.
4. Involve his family in his care and support them in their own grief.
5. Relieve pain and other symptoms so that he is comfortable, and refer him for palliative care and counselling; watch for depression as he moves to the next stage."""),
    saq(3, T, """Define the following.
a) Placenta praevia (2.5 marks)
b) Abruptio placentae (2.5 marks)""",
        [("a) Placenta implanted wholly or partly in the lower uterine segment, over or near the internal os (in front of the presenting part)", 1.5),
         ("a) Presents as painless, recurrent, bright red vaginal bleeding in the later part of pregnancy; degrees/ types: low-lying, marginal, partial, complete (major/ minor)", 1),
         ("b) Premature separation of a normally situated placenta from the uterine wall after 20 (28) weeks of pregnancy and before delivery of the baby", 1.5),
         ("b) Presents with painful bleeding (revealed, concealed or mixed), tender hard uterus, fetal distress; risk factors: hypertension/ pre-eclampsia, trauma, smoking", 1)],
        """a) Placenta praevia is a condition in which the placenta is implanted partly or wholly in the lower uterine segment, so that it lies over or close to the internal os of the cervix, in front of the presenting part. As the lower segment stretches in late pregnancy, the placenta separates and causes painless, recurrent, bright red vaginal bleeding, usually in the third trimester. It is graded by how much of the os is covered: low-lying, marginal, partial and complete (or minor and major placenta praevia).
b) Abruptio placentae (placental abruption, accidental haemorrhage) is the premature separation of a normally situated placenta from the uterine wall after about 20 weeks (28 weeks in some texts) of pregnancy and before the birth of the baby. It causes bleeding that may be revealed (visible vaginal bleeding), concealed (blood trapped behind the placenta) or mixed, with abdominal pain, a tender, hard uterus, signs of shock and fetal distress or death. Risk factors include hypertension and pre-eclampsia, abdominal trauma, smoking, cocaine use and a previous abruption."""),
    saq(4, T, """Explain the responsibility of nurses for the following.
a) Prevention of fall injury (1.5 marks)
b) Foley's catheterisation (1.5 marks)
c) Medication (2 marks)""",
        [("a) Assess fall risk on admission and regularly (e.g. Morse scale); safe environment - bed low and brakes on, side rails, call bell and items within reach, lighting, dry floors, non-slip footwear; assist and supervise mobility; review drugs; educate patient/ family", 1.5),
         ("b) Check order, explain and get consent, privacy; strict aseptic technique, correct size; secure the catheter, closed drainage, bag below bladder level; catheter and perineal care, fluid intake, monitor output and signs of infection; remove as early as possible; document", 1.5),
         ("c) Follow the rights of medication administration (right patient, drug, dose, route, time, documentation) and check allergies", 1),
         ("c) Know the drug's action, side effects and contraindications; monitor and report reactions; educate the patient; question unclear/ wrong orders; store drugs safely; document; report errors", 1)],
        """a) Prevention of fall injury: assess every patient's risk of falling on admission and regularly (e.g. with the Morse Fall Scale), especially the elderly, sedated, confused or weak; keep the bed at the lowest level with brakes on and side rails up where needed; keep the call bell, spectacles and personal items within reach; ensure good lighting, dry and clutter-free floors and non-slip footwear; help patients to walk and to the toilet; review drugs that cause drowsiness or low blood pressure; teach patients and families; report and document any fall.
b) Foley's catheterisation: confirm the order and the indication; explain the procedure, get consent and provide privacy; use strict aseptic technique and the smallest suitable catheter; inflate the balloon correctly; secure the catheter to the thigh; keep a closed drainage system with the bag below the bladder and off the floor; give daily catheter and perineal care and encourage fluids; monitor urine output, colour and signs of infection; remove the catheter as soon as it is no longer needed; document the procedure and output.
c) Medication: follow the 'rights' of medication administration - right patient, right drug, right dose, right route, right time, right documentation (also right reason and response); check allergies; know the action, dose range, side effects and interactions of the drug; prepare and give drugs safely and never give a drug prepared by someone else; observe and report adverse reactions; teach the patient about the drug; question any order that is unclear or wrong; store drugs (especially controlled drugs) safely; record the drug at once and report any medication error."""),
]

C1 = """Case 1
Patient profile: 22-year-old Ms. Pema Lhaden was admitted to the Orthopaedic Ward after a hit-and-run motor accident. She is the only daughter of Mr. Langa, who owns a hardware shop. Ms. Lhaden had just graduated from India and was preparing for the RCSC examination before the incident.
Scenario: Ms. Pema Lhaden was admitted to the Orthopaedic Ward from the Operation Theatre after surgery for a fractured right femur. While hospitalised, the patient developed several pressure ulcers, one severe enough to cause her left leg to be amputated. Mr. Langa approached the Bhutan Medical and Health Council (BMHC) with a written complaint of breach of duty on the part of the Orthopaedic nurses. Examining the records, the investigation team determined that the patient was turned 14 times and should have been turned 120 times. The nurses were charged with medical negligence. Most cases will be judged on the basis of “if it was not documented, it was not done”."""
C2 = """Case 2
A 50-year-old man is admitted to the Medical Ward for treatment of hypertension. He is obese and weighs around 80 kg. On admission, he appeared anxious and asked the nurse, “Why am I here?” His vital signs are BP 130/110 mmHg, pulse 90/min and respiration 20/min. The physician has asked for blood tests for CBC, LFT and RFT with serum electrolytes, and fasting and postprandial blood sugar. The medications advised are Tab. Nifedipine 20 mg sublingual stat and Tab. Esidrex 25 mg OD."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. What is medical negligence?", 5,
       [("Failure of a health professional to give the standard of care that a reasonably skilled and careful professional would give in the same situation (an act or omission)", 2),
        ("Elements: duty of care owed; breach of that duty; harm/ injury to the patient; the breach caused the harm (causation)", 2),
        ("Examples: failure to turn/ monitor, medication errors, failure to report changes - applied to this case", 1)],
       """Medical (professional) negligence is the failure of a doctor, nurse or other health professional to provide the standard of care that a reasonably competent and careful professional with the same training would provide in the same situation, causing harm to the patient. It may be an act (doing something wrongly) or an omission (failing to do what should be done).
To prove negligence, four elements must be shown:
1. Duty - the nurse owed a duty of care to the patient (a nurse-patient relationship existed).
2. Breach of duty - the nurse failed to meet the standard of care (e.g. did not turn the patient as required).
3. Harm - the patient suffered injury or damage (pressure ulcers and amputation).
4. Causation - the harm was a direct result of the breach.
In this case the duty to reposition Ms. Pema two-hourly (about 120 turns) was breached (only 14 recorded), and the resulting pressure ulcers led to amputation, so all four elements appear to be present."""),
    it("2. Explain patient safety.", 5,
       [("Definition: prevention of errors and avoidable harm to patients during health care (WHO: reducing the risk of unnecessary harm to an acceptable minimum)", 2),
        ("Key areas: hand hygiene/ infection prevention, safe medication, prevention of falls and pressure ulcers, correct patient identification, safe surgery, communication/ handover", 2),
        ("Safety culture: reporting and learning from incidents, teamwork, standard protocols, involving patients", 1)],
       """Patient safety is the prevention of errors and avoidable harm to patients while they receive health care; WHO describes it as reducing the risk of unnecessary harm associated with health care to an acceptable minimum. It is a basic right of every patient and a core duty of every nurse.
Important areas of patient safety:
1. Correct patient identification and clear communication, including handover between shifts.
2. Safe medication practice (rights of drug administration).
3. Infection prevention - hand hygiene, asepsis.
4. Prevention of falls and pressure ulcers through risk assessment and care plans.
5. Safe surgery (WHO Surgical Safety Checklist) and safe blood transfusion.
6. A safety culture - reporting incidents and near misses without blame, learning from them, teamwork, standard protocols and involving patients and families in their care.
In Ms. Pema's case, failure of pressure-ulcer prevention was a serious patient-safety event."""),
    it("3. Should the hospital administration take action against the Orthopaedic nurses for medical negligence? Justify your answer.", 10,
       [("Yes, accountability is needed: the nurses owed a duty of care; turning 14 of 120 times is a clear breach; harm (pressure ulcers, amputation) followed - negligence appears proven", 3),
        ("But follow due process: fair investigation, hear the nurses, check the records, staffing, workload, equipment (pressure-relieving mattresses), supervision and systems; refer professional misconduct to the BMHC", 3),
        ("Action in proportion: counselling, retraining, warning, suspension or referral for licensing action depending on findings; individual and supervisory responsibility", 2),
        ("System action as well: staffing, protocols, risk assessment tools, documentation, audit, training - to prevent recurrence; support/ compensation for the patient", 2)],
       """Yes - action is justified, but it must be fair and must also fix the system.
Why action is justified:
1. The nurses had a clear duty of care to an immobile post-operative patient, whose risk of pressure ulcers is high.
2. The records show only 14 turns instead of about 120 - a serious breach of the standard of care, and under the principle 'if it was not documented, it was not done', the nurses cannot show that the care was given.
3. Serious, permanent harm resulted (pressure ulcers and amputation of the left leg), directly linked to the breach.
4. Accountability protects patients, maintains public trust in nursing and upholds professional standards.
How it should be done:
5. A fair, transparent investigation (due process): hear the nurses, examine records, staffing levels, workload, availability of pressure-relieving equipment, supervision and orders, to decide individual and supervisory responsibility.
6. Professional misconduct is dealt with by the BMHC, the regulatory body for health professionals, while the hospital takes administrative action according to its rules; action should be proportionate - counselling, retraining, written warning, suspension or referral for licensing action.
7. System improvements must follow, because negligence often has system causes: adequate staffing, pressure-ulcer risk assessment (e.g. Braden scale) and turning charts, pressure-relieving mattresses, clear protocols, documentation audits and in-service training.
8. The patient and family should receive an honest explanation, an apology, support and rehabilitation."""),
    it("4. Why is documentation so important?", 5,
       [("Legal record: evidence of care given; protects patient and nurse; 'not documented = not done'", 2),
        ("Communication and continuity of care among the team; basis for planning and evaluation", 2),
        ("Quality assurance/ audit, accountability, research, education, statistics/ billing", 1)],
       """1. Legal evidence - the patient record is a legal document; it proves what care was given and when. In court or an inquiry, care that is not recorded is taken as not given ('if it was not documented, it was not done'). Good records protect both the patient and the nurse.
2. Communication - it passes information between nurses, doctors and other staff across shifts, ensuring continuity and coordination of care.
3. Planning and evaluation of care - it shows the patient's progress and response, helping to change the care plan.
4. Accountability and professional standards - it shows that the nurse met the standard of care.
5. Quality assurance and audit - records are reviewed to improve the quality and safety of care.
6. Research, education, statistics and planning of health services, and for insurance or billing where relevant.
Records must be accurate, complete, timely, legible, objective, dated, timed and signed."""),
    it("5. If you were to attend to Ms. Pema Lhaden as a nurse, what actions would you take to change this case scenario?", 10,
       [("Assess pressure-ulcer risk on admission and regularly (Braden/ Norton scale), skin inspection every shift, especially bony prominences", 2),
        ("Reposition at least every 2 hours (turning chart), within limits of the fracture/ orthopaedic orders; pressure-relieving mattress, pillows, heel protection; avoid shearing/ friction", 3),
        ("Skin care: keep skin clean and dry, manage moisture/ incontinence, no massage of reddened areas; nutrition and hydration (protein, calories, fluids); early mobilisation and physiotherapy", 2.5),
        ("Document every turn and finding; report early changes; involve and teach the family; handover and teamwork; escalate staffing/ equipment problems", 2.5)],
       """1. Risk assessment - on admission and at least daily, assess her pressure-ulcer risk with the Braden or Norton scale (she is immobile after femur surgery and in pain, so her risk is high), and plan care.
2. Skin inspection - inspect the skin at least every shift, especially over the sacrum, heels, hips, elbows and back of the head; record and report any redness that does not fade.
3. Repositioning - change her position at least every 2 hours (more often if needed), following the orthopaedic instructions for the fracture, using a turning schedule; use the 30-degree tilt, lift rather than drag to avoid shear and friction.
4. Pressure-relieving devices - an alternating-pressure or foam mattress, pillows between the knees, heel offloading; avoid long periods sitting.
5. Skin care - keep the skin clean, dry and moisturised, manage sweating and incontinence promptly, keep sheets dry and wrinkle-free; do not massage reddened bony areas.
6. Nutrition and fluids - adequate protein, calories, vitamins and fluids; involve the dietitian.
7. Early mobilisation - with the physiotherapist, as allowed after surgery; pain control so she can move.
8. Documentation - record every turn, skin assessment and intervention on the chart at the time it is done.
9. Communication and teamwork - clear handover, report early skin changes to the doctor, ask for extra staff or equipment when needed, and involve and teach her family to help with care and to report problems.
With these actions the ulcers could have been prevented or detected early and treated, avoiding amputation and the negligence complaint."""),
    it("6. What are the factors that contribute to the development of pressure ulcers?", 5,
       [("Main (extrinsic) factors: prolonged pressure, shearing forces, friction, moisture (sweat, incontinence)", 2.5),
        ("Intrinsic factors: immobility/ reduced sensation, poor nutrition and dehydration, old age, poor circulation/ anaemia, diabetes, low BP, fever, decreased consciousness/ sedation, oedema", 2.5)],
       """Extrinsic (external) factors:
1. Pressure - prolonged pressure over bony prominences (the main cause), compressing blood vessels.
2. Shearing force - when the skin stays still and deeper tissues slide (e.g. sliding down in bed).
3. Friction - rubbing of skin against sheets when dragged.
4. Moisture - sweat, urine and faeces soften the skin and make it break down easily.
Intrinsic (patient) factors:
5. Immobility and inactivity (fractures, paralysis, sedation, coma, pain).
6. Reduced sensation (spinal injury, neuropathy) so the patient does not feel discomfort.
7. Poor nutrition and dehydration, low protein (albumin), anaemia.
8. Poor circulation and low blood pressure, diabetes, smoking, oedema.
9. Old age (thin, fragile skin), obesity or emaciation, fever and infection.
10. Decreased consciousness or confusion; incontinence."""),
    it("7. State the at-risk individuals needing pressure ulcer preventive measures.", 5,
       [("Immobile/ bedridden or chair-bound people: fractures, orthopaedic and post-operative patients, ICU and unconscious patients, paralysis/ spinal cord injury, stroke", 2.5),
        ("Elderly/ frail, malnourished or dehydrated, incontinent, diabetic or with poor circulation, sedated, obese or very thin, terminally ill; neonates/ critically ill children", 2.5)],
       """Individuals at risk who need preventive measures include:
1. Bedridden or chair-bound patients - after fractures and orthopaedic surgery (like Ms. Pema), long operations and other surgery.
2. Patients in intensive care, unconscious, sedated or under anaesthesia for long periods.
3. People with paralysis or loss of sensation - spinal cord injury, stroke, multiple sclerosis, diabetic neuropathy.
4. Elderly and frail people, especially those in long-term care.
5. Malnourished or dehydrated patients, and those with low albumin or anaemia.
6. Patients with urinary or faecal incontinence or heavy sweating.
7. Patients with poor circulation - diabetes, peripheral vascular disease, heart failure, shock.
8. Very thin (cachectic) or obese patients, and terminally ill patients.
9. Critically ill neonates and children, and patients with casts, splints or other devices pressing on the skin."""),
    it("8. Explain the formation of a pressure ulcer.", 5,
       [("Sustained pressure over a bony prominence exceeds capillary pressure (about 32 mmHg) and compresses blood vessels → reduced blood flow (ischaemia) and hypoxia of tissues", 2),
        ("Accumulation of waste products, cell death (necrosis); shear and friction add damage; moisture weakens skin", 1.5),
        ("Progression through stages: non-blanchable redness (stage 1) → partial-thickness skin loss (2) → full-thickness skin loss (3) → exposed muscle/ bone (4); deep tissue injury", 1.5)],
       """A pressure ulcer forms when soft tissue is compressed between a bony prominence and an external surface for a long time:
1. Pressure on the skin over the bone (sacrum, heels, hips) is greater than the pressure in the capillaries (about 32 mmHg), so the small blood vessels collapse.
2. Blood flow to the tissue falls (ischaemia); the cells receive less oxygen and nutrients and waste products build up.
3. If the pressure is relieved early, the area becomes red and then recovers (reactive hyperaemia). If it continues, the cells die (necrosis), deeper tissues (muscle, fat) being damaged first because they are more sensitive.
4. Shearing forces stretch and tear the blood vessels, friction removes the top layer of skin, and moisture softens the skin, all speeding the damage.
5. The damage shows as stages: stage 1 - non-blanchable redness of intact skin; stage 2 - partial-thickness skin loss (blister, shallow ulcer); stage 3 - full-thickness skin loss into fat; stage 4 - full-thickness loss with exposed muscle, tendon or bone; plus unstageable ulcers and deep tissue injury.
6. Infection of the necrotic tissue can spread to bone (osteomyelitis) and blood (sepsis), which in severe cases - as with Ms. Pema - can lead to amputation."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. State the definition of hypertension.", 3,
       [("Persistently raised blood pressure in the arteries: systolic ≥ 140 mmHg and/ or diastolic ≥ 90 mmHg (WHO/ JNC 7), measured on two or more occasions", 2),
        ("Note: ACC/AHA 2017 uses ≥ 130/80 mmHg; this patient's diastolic 110 mmHg is clearly hypertensive", 1)],
       """Hypertension is a persistent elevation of the blood pressure in the systemic arteries, defined (WHO, JNC 7, ESH) as a systolic blood pressure of 140 mmHg or more and/ or a diastolic blood pressure of 90 mmHg or more, confirmed by repeated measurements on two or more separate occasions. (The 2017 ACC/AHA guideline uses a lower threshold of 130/80 mmHg.) This patient's BP of 130/110 mmHg is hypertensive because of the high diastolic pressure."""),
    it("2. Write down the different classifications of hypertension.", 6,
       [("By cause: primary (essential, about 90-95%, no single cause) and secondary (due to kidney disease, endocrine causes, drugs, pregnancy, coarctation)", 2),
        ("By level (JNC 7): normal < 120/< 80; prehypertension 120-139/ 80-89; stage 1 140-159/ 90-99; stage 2 ≥ 160/ ≥ 100 mmHg (or ESH/ WHO grades 1-3, or ACC/AHA 2017 stages)", 3),
        ("Other: isolated systolic hypertension; hypertensive urgency/ emergency (malignant hypertension); white-coat/ resistant hypertension", 1)],
       """1. By cause:
- Primary (essential) hypertension - about 90-95% of cases; no single identifiable cause; linked to genetics, age, obesity, salt and lifestyle.
- Secondary hypertension - due to an identifiable cause: kidney disease, renal artery stenosis, endocrine disorders (Cushing's, phaeochromocytoma, hyperaldosteronism, thyroid disease), drugs (oral contraceptives, steroids, NSAIDs), pregnancy (pre-eclampsia), coarctation of the aorta, sleep apnoea.
2. By level of blood pressure (JNC 7, adults):
- Normal: < 120 and < 80 mmHg
- Prehypertension: 120-139 or 80-89 mmHg
- Stage 1: 140-159 or 90-99 mmHg
- Stage 2: ≥ 160 or ≥ 100 mmHg
(ESH/ WHO: grade 1 140-159/90-99, grade 2 160-179/100-109, grade 3 ≥ 180/≥ 110; ACC/AHA 2017: elevated 120-129/< 80, stage 1 130-139/80-89, stage 2 ≥ 140/≥ 90.) This patient (diastolic 110) is stage 2 (grade 3 by diastolic pressure).
3. Other types: isolated systolic hypertension (common in the elderly), hypertensive crisis - urgency (very high BP without organ damage) and emergency/ malignant hypertension (with acute organ damage), white-coat hypertension and resistant hypertension."""),
    it("3. Explain the rationale of these investigations: (i) LFT, (ii) RFT, (iii) CBC.", 6,
       [("(i) LFT: baseline liver function before starting drugs metabolised by the liver; detect liver disease, fatty liver/ alcohol use linked with obesity and hypertension", 2),
        ("(ii) RFT with electrolytes: kidney damage from hypertension or kidney disease as a cause (secondary hypertension); baseline creatinine, urea, potassium/ sodium before diuretics (thiazides cause low K, Na)", 2),
        ("(iii) CBC: baseline; anaemia, infection, polycythaemia (raised haematocrit can raise BP); general health assessment", 2)],
       """(i) Liver function tests (LFT): give a baseline before starting long-term drugs that are metabolised by the liver; detect liver disease, fatty liver (common in obesity) or alcohol-related damage, since alcohol is a risk factor for hypertension; and help in choosing and monitoring drugs.
(ii) Renal function tests (RFT) with serum electrolytes: hypertension damages the kidneys, and kidney disease is a common cause of secondary hypertension, so urea and creatinine show kidney function and target-organ damage. Sodium and potassium give a baseline before diuretics such as Esidrex (hydrochlorothiazide), which can cause low potassium and sodium; a low potassium may also suggest hyperaldosteronism.
(iii) Complete blood count (CBC): a general baseline; detects anaemia, infection, or polycythaemia (a high haematocrit increases blood viscosity and blood pressure) and helps assess overall health before treatment."""),
    it("4. Discuss the risk factors for hypertension.", 12,
       [("Non-modifiable: age (risk rises after 40-50), family history/ genetics, sex (men more before menopause), ethnicity", 3),
        ("Modifiable lifestyle: obesity/ overweight (this patient), high salt intake (e.g. salt and butter tea, dried/ processed foods), low fruit and vegetable intake, high fat diet", 3),
        ("Physical inactivity, alcohol use, tobacco use/ smoking and chewing (doma), stress", 3),
        ("Medical: diabetes, high cholesterol, kidney disease, sleep apnoea, drugs (contraceptive pills, steroids, NSAIDs), pregnancy", 3)],
       """Non-modifiable risk factors
1. Age - blood pressure rises with age as arteries stiffen; the risk increases after about 40-50 years (this patient is 50).
2. Family history and genetics - hypertension runs in families.
3. Sex - more common in men before middle age; in women risk rises after menopause.
4. Ethnicity - some populations have higher rates.
Modifiable (lifestyle) risk factors
5. Overweight and obesity - like this patient; extra weight raises cardiac output and peripheral resistance.
6. High salt intake - e.g. salty foods, salted butter tea (suja), pickles, processed and dried foods; salt causes water retention.
7. Unhealthy diet - high in saturated fat and low in fruit, vegetables and potassium.
8. Physical inactivity - sedentary lifestyle and desk jobs.
9. Alcohol - heavy drinking (including local ara) raises blood pressure.
10. Tobacco - smoking and chewing tobacco (and doma/ betel nut use) damage blood vessels.
11. Stress - chronic psychological stress and poor sleep.
Medical conditions and other causes
12. Diabetes mellitus and high blood cholesterol (atherosclerosis).
13. Chronic kidney disease, endocrine disorders and sleep apnoea.
14. Drugs - oral contraceptives, corticosteroids, NSAIDs, decongestants.
15. Pregnancy (pregnancy-induced hypertension).
Controlling the modifiable factors (weight loss, low-salt diet, exercise, stopping tobacco and alcohol, stress management) is the basis of prevention and treatment."""),
    it("5. State the clinical manifestations of uncontrolled hypertension.", 2,
       [("Often no symptoms ('silent killer'); headache (morning, occipital), dizziness, blurred vision, nosebleed, palpitations, fatigue", 1),
        ("Target-organ signs: chest pain, breathlessness (heart failure), confusion/ weakness (stroke), reduced urine/ oedema (kidney damage), retinopathy", 1)],
       """Uncontrolled hypertension is often silent ('the silent killer'), but it may cause: headache (often occipital and in the morning), dizziness, blurred vision, nosebleeds, palpitations, fatigue, anxiety and flushing. With target-organ damage: chest pain and breathlessness (left ventricular hypertrophy, heart failure, myocardial infarction), confusion, weakness or speech problems (stroke, hypertensive encephalopathy), reduced urine output and oedema (kidney damage), and visual loss (hypertensive retinopathy)."""),
    it("6. What will be the three priority nursing diagnoses for this patient?", 6,
       [("Risk for decreased cardiac output/ ineffective tissue perfusion related to increased vascular resistance (high BP)", 2),
        ("Anxiety related to hospital admission and lack of knowledge of the illness ('Why am I here?')", 2),
        ("Deficient knowledge about hypertension and its management; or Imbalanced nutrition: more than body requirements related to excess intake/ inactivity (obesity); or Risk for injury (dizziness, sudden fall in BP)", 2)],
       """1. Risk for decreased cardiac output (or ineffective cerebral/ renal tissue perfusion) related to increased peripheral vascular resistance and raised blood pressure.
2. Anxiety related to sudden hospital admission, unfamiliar environment and uncertainty about his condition, as shown by his anxious look and the question 'Why am I here?'
3. Deficient knowledge about hypertension, its treatment and lifestyle changes, related to lack of information - as shown by his question.
(Other acceptable diagnoses: Imbalanced nutrition: more than body requirements related to excess intake and inactivity, as shown by obesity; Risk for injury (falls) related to dizziness or a sudden fall in BP after nifedipine.)"""),
    it("7. Develop a nursing care plan for one of these nursing diagnoses.", 8,
       [("Assessment data (subjective/ objective) and the nursing diagnosis stated correctly", 1.5),
        ("Goal/ expected outcomes, measurable and time-bound (e.g. BP reduced towards target, patient explains his condition, reports reduced anxiety)", 2),
        ("Nursing interventions with rationale (at least 4-5 appropriate actions)", 3),
        ("Evaluation criteria linked to the outcomes", 1.5)],
       """Example - Nursing diagnosis: Anxiety related to hospital admission and lack of knowledge of his condition, as evidenced by an anxious appearance and the question 'Why am I here?'
Assessment: subjective - 'Why am I here?'; objective - anxious look, pulse 90/min, BP 130/110 mmHg.
Goal: within 24 hours the patient will say he feels less anxious, explain in his own words why he was admitted and appear calm, with pulse and BP falling towards normal.
Interventions and rationale:
1. Build rapport; greet him, introduce yourself and orient him to the ward - a trusting relationship reduces fear.
2. Explain simply why he has been admitted (high blood pressure that needs control and tests), the purpose of each investigation and medicine - knowledge reduces anxiety and improves cooperation.
3. Encourage him to express his worries and answer questions honestly - ventilation of feelings reduces stress.
4. Provide a calm, quiet environment, limit unnecessary disturbance and allow family support - reduces sympathetic stimulation and BP.
5. Teach relaxation: slow deep breathing, rest - lowers anxiety and BP.
6. Give medicines as ordered and monitor BP, pulse and response - shows progress, detects a sudden fall in BP.
7. Begin teaching about lifestyle (salt, weight, exercise, tobacco, alcohol) when he is ready.
Evaluation: the patient states he understands why he is in hospital, appears relaxed, sleeps well, and his pulse and BP are lower; goal met (or the plan is revised)."""),
    it("8. State the actions and the nursing considerations for the following: (i) Tab. Esidrex, (ii) Tab. Nifedipine.", 6,
       [("(i) Esidrex (hydrochlorothiazide) - thiazide diuretic: blocks sodium (and chloride) reabsorption in the distal tubule → more sodium and water excreted, lower blood volume and BP", 1.5),
        ("(i) Considerations: give in the morning; monitor BP, intake/ output, weight; check electrolytes (low K, Na, Mg), blood sugar and uric acid (can rise); encourage potassium-rich foods; watch for dizziness/ postural hypotension", 1.5),
        ("(ii) Nifedipine - calcium channel blocker: blocks calcium entry into vascular smooth muscle → vasodilatation, lower peripheral resistance and BP", 1.5),
        ("(ii) Considerations: monitor BP and pulse (reflex tachycardia), headache, flushing, ankle oedema, dizziness; rise slowly; avoid grapefruit; sublingual/ immediate-release nifedipine is no longer recommended (sudden fall in BP - stroke/ MI risk) - clarify the order with the doctor", 1.5)],
       """(i) Tab. Esidrex (hydrochlorothiazide) 25 mg OD
Action: a thiazide diuretic; it inhibits the reabsorption of sodium and chloride in the distal convoluted tubule, so more sodium and water are excreted; blood volume falls at first, and in the long term peripheral resistance falls, lowering blood pressure.
Nursing considerations: give in the morning to avoid night-time urination; record BP, intake and output and daily weight; monitor serum potassium, sodium and magnesium (risk of hypokalaemia - watch for muscle weakness, cramps, irregular pulse), blood sugar and uric acid (may rise - care in diabetes and gout); encourage potassium-rich foods (banana, oranges, potatoes) unless restricted; warn about dizziness on standing (rise slowly); watch for allergic reactions (sulphonamide-type drug).
(ii) Tab. Nifedipine 20 mg
Action: a calcium channel blocker (dihydropyridine); it blocks the entry of calcium into the smooth muscle of the arteries, causing vasodilatation and reduced peripheral resistance, so blood pressure falls.
Nursing considerations: check BP and pulse before and after giving it (it can cause reflex tachycardia and a sharp fall in BP); watch for headache, flushing, dizziness, palpitations and ankle oedema; ask the patient to rise slowly and keep him in bed after the dose; avoid grapefruit juice; long-acting tablets must be swallowed whole. Sublingual or immediate-release nifedipine for a quick fall in BP is no longer recommended, because a sudden, uncontrolled drop can cause stroke, myocardial infarction or death; with no signs of organ damage, BP should be lowered gradually - the nurse should clarify such an order with the physician."""),
    it("9. Why do you think the physician has advised fasting and postprandial blood sugar?", 1,
       [("To screen for diabetes mellitus (common with obesity and hypertension; raises cardiovascular risk and affects drug choice; thiazides can raise blood sugar) - baseline", 1)],
       """To screen for diabetes mellitus: diabetes is common in obese, hypertensive patients of this age, the two together greatly increase the risk of heart, kidney and eye damage, and the result affects the choice of drugs (thiazides such as Esidrex can raise blood sugar), so a baseline fasting and postprandial sugar is needed."""),
])
PATTERN = STANDARD
