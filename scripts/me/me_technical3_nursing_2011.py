"""ME Technical Paper III (Subject Specialisation Paper), Nursing, BCSE 2011 - real paper (RCSC PDF; the cover says 'Civil
Service Common Examination (CSCE) 2011' - it is the BCSE 2011 paper; exam held 30 October 2011).
This PDF has a text layer: the text was taken with pdftotext and compared with the page images (no figures or tables). The
cover says nine pages: pages 1-9 are all present (page 10 is blank). MCQs 1-30, Part II I-V, Case Study 1 and 2.
Standard pattern, same as the 2025 Nursing paper (the latest): 30 MCQs, 4 short answers x 5, Case I or Case II x 50.
Re-layout: Part I (30 x 1) and both cases (50 each; Case 1 3/5/2/5/10/15/10, Case 2 10/5/5/5/5/5/5/5/5) already match
and keep their printed marks. Part II printed FIVE short answers (I-V) under '5 x 4 = 20 marks'; short answer I is a
repeat (below), which leaves exactly four short answers of 5 marks (II-V). Short answer III printed five definitions
(a-e) with no marks: 1 mark each. Short answers II, IV and V are single 5-mark questions.
Repeats (already live; recorded as 2011 appearances, not loaded again and not padded):
- Short answer I ('What is nursing process? List down the steps of nursing process.') = live Nursing short answer 'What
  is nursing process? Briefly explain each of the five components of nursing process.' (also the live part pair 'Write
  short answers on the nursing process. a) What is the nursing process? b) Explain briefly the steps ...').
Similar topics kept (different questions): short answer III a)-b) (define subjective and objective data) beside the live
part 'b) Differentiate between objective and subjective data with examples'; MCQ 30 (single most effective way to break
the chain of infection - hand hygiene) beside the live 'The chain of infection contains all these components EXCEPT';
MCQ 13 (slurred speech and new disorientation after head injury - inform the neurosurgeon) beside the live head-injury
MCQs (position, early signs of raised ICP); Case Study 1 (COPD in Mr Tenzin, a smoker - definition, aetiology, why
expiration is difficult, care plan) beside the live 2015 Case I 'Acute exacerbation of COPD' (Mr Karma - different
questions); Case Study 2 (obstructive jaundice / cholecystectomy) beside the live MCQ on shoulder pain after laparoscopic
cholecystectomy.
Replaced by new MCQs (marked new), so Part I has 24 real + 6 new = 30:
- 7 (fluphenazine for paranoid schizophrenia - 'progress shown by': arriving for the injection (adherence), attending a
  family gathering (less paranoia) and insight into stress are all defensible; no source with a single key was found on
  the web) -> N1;
- 12 (severe pain with BP 170/90, pulse 108, RR 30, pale skin 4 hours after spinal anaesthesia - 'medicate for pain' and
  'call the physician' are both defended by question banks; no single key could be confirmed) -> N2;
- 17 (drug with 'extreme photosensitivity': tetracyclines (e.g. doxycycline, demeclocycline) and fluoroquinolones are
  both well-known photosensitisers - two right options) -> N3;
- 20 (question that shows a patient's coping strategy: options c and d are both defensible; no source found) -> N4;
- 25 (priority nursing diagnosis in atopic dermatitis: impaired skin integrity vs impaired comfort (itching) - both
  defended; 'Infection' is not a nursing diagnosis as written) -> N5;
- 26 (instruction NOT appropriate after cataract surgery: 'keep room cool and dry' and 'avoid climbing stairs' are both
  not standard advice - two possible keys) -> N6.
Small fixes to the printed wording: MCQ 3 'denies of having' -> 'denies having', 'the nurse first response' -> 'the
nurse's first response'; MCQ 4 'asking student' -> 'asking students', 'risk factor' -> 'risk factors'; MCQ 9 'Three
year old' -> 'A three-year-old', lead level '100g/dl' -> '100 micrograms/dL' (µg/dL is the unit for blood lead), 'immune
immune globulin' -> 'immune globulin'; MCQ 11 sentence repaired; MCQ 14 'rates his pain as has 8' -> 'rates his pain as
8', 'response no pain relief' -> 'reports no pain relief'; MCQ 15 option a 'Approaching the patient on the side' kept as
printed (key a: food on the left, the side of the intact visual field after a left-hemisphere stroke); MCQ 19 'which
components' -> 'Which components'; MCQ 23 'Foleys' -> 'Foley', 'solution irrigating' -> 'irrigating solution'; MCQ 24
'Brady cardia' -> 'Bradycardia'; MCQ 27 '30o' -> '30 degrees', 'prophalytic' -> 'prophylactic'; MCQ 29 'client's' ->
'clients', 'prolong period' -> 'prolonged period'; Case 2 'radiates to his back' -> 'her back', 'was send' -> 'was
sent', 'complain of' -> 'complaints of', 'board spectrum' -> 'broad-spectrum', temperatures written in °C.
Keys noted: MCQ 29 keyed b (60%): nursing texts give oxygen toxicity with FiO2 above 50-60% for more than 24-48 hours;
60% is the only option in that range. MCQ 18 keyed d: the femoral triangle contains the femoral nerve, artery and vein
(and lymph nodes); there is no 'femoral ligament' (the inguinal ligament forms its upper border).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Nursing): BCSE 2011, batch 1"
GROUP_TAG = "nurse2011"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "nursing"
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Nursing"
ADDS_TO_PAPER = True

_M = [
    (1, "The major risk factors for cardiac and vascular disease are smoking and:", ["Alcohol abuse", "Elevated high density lipoprotein (HDL) levels", "Hypertension", "Morbid obesity"]),
    (2, "Which is the most important consideration when preparing to administer thrombolytic therapy to a patient who is experiencing an acute myocardial infarction (MI)?", ["History of heart disease", "Sensitivity to aspirin", "Size and location of MI", "Time since the onset of symptoms"]),
    (3, "A man is pale, diaphoretic, and short of breath. He is rubbing his sternum and occasionally shakes his arm. When the man denies having chest pain, the nurse's first response is to:", ["Ask him to describe how his chest feels", "Emphasize the importance of reporting symptoms to the nurse", "Explore the possibility of denial as a coping mechanism", "Obtain a 12-lead electrocardiogram (ECG)"]),
    (4, "A learning objective in the cognitive domain includes asking students to:", ["Correctly remove a colostomy pouch", "Demonstrate drawing blood from the central line catheter", "Explain how they feel about caring for a patient with terminal illness", "Identify two risk factors for heart disease"]),
    (5, "Which tool provides a step by step guide or a set of instructions containing logic to solve a problem or accomplish a task?", ["Algorithm", "Clinical pathway", "Clinical practice guideline", "Standard"]),
    (6, "A nurse assesses a patient in the emergency department who complains of a swollen, painful leg. The patient denies any injury. Physical examination reveals a tense calf muscle, decreased sensation to the foot and leg, and absent pedal pulse. The nurse questions the patient about when these symptoms began because:", ["A compartment syndrome develops days after an arterial occlusion", "An arterial thrombosis is sudden and an embolism develops gradually", "Irreversible anoxic injury to muscles and nerves can occur in as few as 4 hours", "Metabolic alkalosis from muscle swelling is cardiotoxic"]),
    (7, "A female patient is diagnosed with chronic paranoid schizophrenia. The patient experiences auditory hallucinations and has a delusion that her family members are planning to harm her. After receiving outpatient supportive psychotherapy and fluphenazine (Prolixin) 25 mg intramuscularly once a week, the patient shows progress by:", ["Arriving for her weekly injection", "Attending a family gathering", "Requesting a lesser dose of injection", "Understanding that stress exacerbates her symptoms"]),
    (8, "After undergoing flap closure of an ischial wound from a chronic pressure ulcer, a patient requires wound care and rehabilitation. In planning for the postoperative course, what does the nurse first evaluate?", ["The level of care that is required", "The patient's guardianship status", "The patient's transportation options", "The variance analysis result"]),
    (9, "A three-year-old boy is hospitalized with a headache, projectile vomiting, decreased urinary output, and changes in level of consciousness. A blood test reveals a lead level of 100 micrograms/dL, and an abdominal x-ray shows lead deposits. The nurse anticipates that the physician's order will include:", ["Albumin", "Deferoxamine (Desferal)", "Edetate calcium disodium (calcium disodium versenate)", "Intravenous immune globulin (IVIG)"]),
    (10, "Which blood gas analysis is most indicative of respiratory acidosis?", ["pH 7.22, PCO2 55 mmHg, HCO3 30 mEq/L", "pH 7.28, PCO2 45 mmHg, HCO3 15 mEq/L", "pH 7.34, PCO2 35 mmHg, HCO3 25 mEq/L", "pH 7.40, PCO2 25 mmHg, HCO3 30 mEq/L"]),
    (11, "A female patient is receiving adjuvant chemotherapy for breast cancer and has been given information about her treatment regimen and expected side effects. Which symptom, if it occurs two weeks after treatment, warrants a prompt call to the doctor?", ["Alopecia", "Fatigue", "Fever", "Nausea"]),
    (12, "A patient received spinal anaesthesia 4 hours ago during surgery. The patient has been on the unit for 1 1/2 hours and now reports severe incisional pain. The patient's blood pressure is 170/90 mmHg, pulse is 108 beats/min, temperature is 99 °F (37.2 °C), and respirations are 30 breaths/min. The patient's skin is pale and the dressing is dry and intact. The most appropriate nursing intervention is to:", ["Call the physician and report the findings", "Medicate the patient for pain", "Place the patient in high Fowler's position and administer oxygen", "Place the patient in a Trendelenburg position and open the IV line"]),
    (13, "A patient suffered a head injury 24 hours ago. During a routine hourly neurologic assessment, the nurse notes that the patient's speech has become slurred and that the patient now is disoriented to time and place. The nurse's first action is to:", ["Continue the hourly neurologic assessment", "Inform the neurosurgeon of the patient's status", "Prepare the patient for emergency surgery", "Reassess the patient's neurologic status in 15 minutes"]),
    (14, "A 73-year-old male patient with cancer is in the hospital for pain control and rates his pain as 8 on a numeric pain rating scale of 0-10. Thirty minutes after the nurse administers IV pain medication, the patient reports no pain relief. The nurse calls the physician for additional pain medication. This nurse's action demonstrates:", ["Analgesic titration", "Empathy", "Independence", "Patient advocacy"]),
    (15, "Care for the patient who has had a left hemisphere stroke includes:", ["Approaching the patient on the side and placing food on the left side", "Assisting the patient to get on the right side and placing food on the right side", "Raising the left side rail and placing the television on the right side", "Talking into the patient's right ear and placing food on the right side"]),
    (16, "Which of the following is the primary site of activity for the drug warfarin?", ["Kidney", "Liver", "Blood", "Heart"]),
    (17, "Which of the following drugs is associated with the reaction of extreme photosensitivity?", ["Digitalis", "Niacin", "Tetracycline", "Fluoroquinolones"]),
    (18, "Which of the following is not included in the femoral triangle?", ["Femoral artery", "Femoral nerve", "Femoral vein", "Femoral ligament"]),
    (19, "A patient reports pain in his foot that moves up along his calf. The patient states, 'My right foot feels like it is on fire.' The patient further describes that he has no previous history of injuries or falls, and that his pain started yesterday. Which components of pain assessment has the patient reported?", ["Aggravating and alleviating factors", "Exacerbation, and associated signs and symptoms", "Intensity, temporal characteristics, and functional aspect", "Location, quality, and onset"]),
    (20, "During the nurse-patient interaction, which question does the nurse ask to determine the patient's coping strategy?", ["How are you feeling right now?", "Do you have anyone to take you home?", "What do you think will help you right now?", "How does your problem affect your life?"]),
    (21, "The level of anxiety that leads to personality disorganization is:", ["Mild", "Moderate", "Severe", "Panic"]),
    (22, "When caring for a patient who is on a mechanical ventilator, the nurse should monitor the patient for which of the following complications?", ["Flail chest", "Pleural effusion", "Pneumothorax", "Pulmonary embolism"]),
    (23, "A triple lumen Foley catheter is being used for a patient after transurethral resection of the prostate. The nurse is aware that one of the 3 lumens is used for balloon inflation and the other 2 are used for:", ["Continuous inflow of irrigating solution and continuous outflow of urine and irrigating solution", "Intermittent inflow of irrigating solution and intermittent outflow of urine and irrigating solution", "Prevention of haemorrhage and continuous flow of urine", "Intermittent inflow of irrigating solution and prevention of haemorrhage"]),
    (24, "Which of the following findings would a nurse identify as indicative of septic shock in a patient?", ["Bradycardia", "Flushed appearance", "Cool and clammy skin", "S3 gallop"]),
    (25, "Which nursing diagnosis would receive priority for a patient with atopic dermatitis?", ["Impaired skin integrity", "Alteration in comfort", "Infection", "Body image disturbance"]),
    (26, "A nurse is teaching an elderly patient about home care after cataract surgery. Which of the following instructions is not appropriate?", ["Elevate the head end of your bed when sleeping", "Keep the room environment cool and dry", "Avoid climbing stairs", "Take a stool softener daily at night"]),
    (27, "A patient with haemorrhagic stroke has undergone evacuation of the haematoma and is recovering in the ICU. Which of the following nursing interventions is not appropriate and may increase the intracranial pressure?", ["Placing the patient in supine position with the head elevated to 30 degrees", "Maintaining a patent airway by suctioning every hour", "Maintaining PaO2 at 100 mmHg", "Administering a prophylactic anticonvulsant as prescribed"]),
    (28, "What is the priority action when implementing a change in patient care delivery?", ["Announcing the change in a memorandum or newsletter", "Assessing the staff's readiness for change", "Conducting a forum to address staff concerns", "Proposing an educational plan for the new model"]),
    (29, "Oxygen toxicity is a medically induced, potentially fatal, progressive condition in which ventilatory failure occurs in clients who inspire a high concentration of oxygen for a prolonged period of time. A high concentration of oxygen can be defined as a fraction of inspired oxygen of greater than:", ["80%", "60%", "30%", "10%"]),
    (30, "The single most effective way of breaking the chain of infection is by:", ["Using personal protective equipment", "Placing the infectious patient in isolation", "Practising good hand hygiene", "Proper waste management"]),
]
import json as _json
MCQ = _json.dumps([{"n": n, "stem": s, "opts": o} for n, s, o in _M])
KEY = {
    1: ("c", "Smoking, hypertension and raised (LDL) cholesterol are the major modifiable risk factors for heart and vascular disease; a high HDL is protective."),
    2: ("d", "Thrombolytics work best when given early - ideally within 3 hours and generally within 12 hours of symptom onset - so the time since onset decides eligibility."),
    3: ("a", "Patients often call ischaemic pain 'pressure' or 'heaviness' rather than pain, so the nurse first asks him to describe the feeling, then acts (ECG)."),
    4: ("d", "The cognitive domain covers knowledge and thinking (identify, list, explain facts); removing a pouch or drawing blood is psychomotor and feelings are affective."),
    5: ("a", "An algorithm is a step-by-step set of logical instructions (often a flow chart) for solving a problem or completing a task."),
    6: ("c", "Signs of acute arterial occlusion/ compartment syndrome; irreversible muscle and nerve damage can begin within about 4-6 hours, so the time of onset is vital."),
    8: ("a", "Discharge planning begins by evaluating the level of care the patient needs (e.g. acute rehabilitation, skilled nursing or home care)."),
    9: ("c", "For lead encephalopathy (lead level 70 micrograms/dL or more with symptoms), chelation uses edetate calcium disodium (CaNa2EDTA), usually with dimercaprol."),
    10: ("a", "Low pH with a raised PCO2 (above 45 mmHg) is respiratory acidosis; the raised HCO3 shows partial metabolic compensation."),
    11: ("c", "Two weeks after chemotherapy is near the white-cell nadir; fever may mean neutropenic sepsis and needs urgent assessment."),
    13: ("b", "New slurred speech and disorientation mean the level of consciousness is falling (rising intracranial pressure); the neurosurgeon must be told at once."),
    14: ("d", "Acting for the patient by asking the physician for better pain relief is patient advocacy."),
    15: ("a", "A left-hemisphere stroke often causes right homonymous hemianopia; food and approach are placed on the left, in the intact field of vision."),
    16: ("b", "Warfarin acts in the liver: it blocks vitamin K epoxide reductase, reducing synthesis of clotting factors II, VII, IX and X."),
    18: ("d", "The femoral triangle contains the femoral nerve, artery and vein (lateral to medial) and lymph nodes; there is no 'femoral ligament' (the inguinal ligament is its upper border)."),
    19: ("d", "Foot and calf = location; 'on fire' (burning) = quality; started yesterday = onset."),
    21: ("d", "Panic is the extreme level of anxiety, in which the person cannot function and the personality becomes disorganised."),
    22: ("c", "Positive-pressure ventilation can cause barotrauma, so the nurse watches for pneumothorax (sudden distress, high airway pressure, absent breath sounds)."),
    23: ("a", "After TURP, continuous bladder irrigation runs fluid in through one lumen and drains urine and irrigant out through another, preventing clots."),
    24: ("b", "Early (warm) septic shock causes vasodilation: warm, flushed skin, fever and tachycardia; cool clammy skin appears later."),
    27: ("b", "Suctioning raises intracranial pressure; it should be done only when needed, briefly, after pre-oxygenation - not routinely every hour."),
    28: ("b", "Change management starts with assessing how ready the staff are for change; communication, education and forums follow."),
    29: ("b", "Oxygen toxicity is linked with an FiO2 above about 50-60% for more than 24-48 hours; 60% is the option in that range."),
    30: ("c", "Hand hygiene is the single most effective way to prevent the spread of infection (breaking the chain at the mode of transmission)."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T)
Q += [
    new_mcq(1, T, "A patient on long-acting fluphenazine decanoate injections develops a shuffling gait, a mask-like face and a fine tremor of the hands. The nurse recognises these as signs of",
            ["Pseudoparkinsonism (an extrapyramidal side effect)", "Neuroleptic malignant syndrome", "Tardive dyskinesia", "Serotonin syndrome"], "a",
            "First-generation antipsychotics block dopamine in the basal ganglia, causing drug-induced parkinsonism; it is treated by reducing the dose or with an anticholinergic."),
    new_mcq(2, T, "Two hours after abdominal surgery, which finding should the nurse report to the surgeon at once?",
            ["Blood pressure 86/50 mmHg, pulse 124/min and cool, clammy skin", "Incisional pain of 4 on a 0-10 scale", "Temperature of 37.4 °C", "A small amount of serosanguineous drainage on the dressing"], "a",
            "Low blood pressure, a fast pulse and cool clammy skin suggest hypovolaemic shock from bleeding; the other findings are expected soon after surgery."),
    new_mcq(3, T, "A patient is started on doxycycline. Which instruction should the nurse include in the teaching?",
            ["Avoid direct sunlight and use sunscreen and protective clothing", "Take each dose with a glass of milk", "Stop the drug as soon as the fever settles", "Lie down immediately after swallowing the capsule"], "a",
            "Tetracyclines such as doxycycline cause photosensitivity; they are taken with a full glass of water, not with milk, while upright, for the full course."),
    new_mcq(4, T, "Which question best helps the nurse assess a patient's usual coping strategies?",
            ["What have you done in the past when you were under a lot of stress?", "How are you feeling right now?", "Do you have anyone to take you home?", "Do you understand your diagnosis?"], "a",
            "Asking how the patient handled earlier stress shows the coping methods they use and the strengths the nurse can build on."),
    new_mcq(5, T, "Which instruction is most appropriate for the parents of a child with atopic dermatitis (eczema)?",
            ["Apply an emollient (moisturiser) right after bathing, at least twice a day", "Bathe the child in hot water with perfumed soap", "Dress the child in woollen clothing", "Let the child scratch to relieve the itching"], "a",
            "Emollients restore the skin barrier and reduce itching; hot water, perfumed soap, wool and scratching all make eczema worse."),
    new_mcq(6, T, "Which instruction should the nurse give a patient going home after cataract surgery?",
            ["Avoid bending below the waist, heavy lifting and rubbing the eye", "Sleep lying on the operated side", "Remove the eye shield at night", "Do not use any eye drops for two weeks"], "a",
            "Bending, lifting, straining and rubbing raise intraocular pressure or injure the eye; the shield is worn at night and the prescribed drops are used."),
]
Q += [
    saq(2, T, "List down the five moments of hand washing (hand hygiene).",
        [("Before touching a patient", 1), ("Before a clean/ aseptic procedure", 1), ("After body fluid exposure risk", 1), ("After touching a patient", 1), ("After touching patient surroundings", 1)],
        """WHO 'My five moments for hand hygiene':
1. Before touching a patient - to protect the patient from germs on the nurse's hands.
2. Before a clean or aseptic procedure (e.g. inserting a catheter, giving an injection, wound dressing) - to protect the patient from germs entering the body, including the patient's own germs.
3. After exposure to body fluids (blood, urine, secretions), or the risk of it, and after removing gloves - to protect the nurse and the environment.
4. After touching a patient - to protect the nurse and the health-care environment.
5. After touching the patient's surroundings (bed, linen, monitors), even without touching the patient."""),
    saq(3, T, """Define the following terms.
a) Subjective data (1 mark)
b) Objective data (1 mark)
c) Nosocomial infection (1 mark)
d) Stroke (1 mark)
e) Eclampsia (1 mark)""",
        [("a) Information given by the patient (or family) that only the patient can describe - feelings, symptoms, perceptions, e.g. pain, nausea ('symptoms')", 1),
         ("b) Information the nurse observes or measures with the senses or instruments, verifiable by others, e.g. BP, temperature, wound appearance, lab results ('signs')", 1),
         ("c) Infection acquired in a hospital/ health facility that was not present or incubating on admission (appears 48 hours or more after admission or within 30 days of surgery); healthcare-associated infection", 1),
         ("d) Sudden loss of brain function from interrupted blood supply to part of the brain - ischaemic (blockage) or haemorrhagic (bleeding) - lasting more than 24 hours or causing death (WHO)", 1),
         ("e) Onset of generalised (tonic-clonic) convulsions in a woman with pre-eclampsia (hypertension with proteinuria after 20 weeks) during pregnancy, labour or after delivery, not due to another cause", 1)],
        """a) Subjective data are information the patient (or family) reports, which only the patient can feel or describe - for example pain, nausea, anxiety, or 'I feel dizzy'. They are also called symptoms.
b) Objective data are information the nurse can observe, measure or test, which others can check - for example blood pressure 150/90 mmHg, temperature 38.5 °C, a red swollen wound or a haemoglobin result. They are also called signs.
c) A nosocomial (healthcare-associated) infection is an infection a patient acquires in a hospital or other health facility that was not present or incubating at admission - usually appearing 48 hours or more after admission (or within 30 days of surgery), e.g. catheter-associated urinary infection or surgical-site infection.
d) A stroke (cerebrovascular accident) is a sudden loss of brain function caused by interruption of the blood supply to part of the brain, either by blockage of an artery (ischaemic stroke) or by bleeding into the brain (haemorrhagic stroke), with signs lasting more than 24 hours or leading to death.
e) Eclampsia is the occurrence of generalised tonic-clonic convulsions in a woman with pre-eclampsia (hypertension with proteinuria or organ involvement after 20 weeks of pregnancy), during pregnancy, labour or the puerperium, that cannot be explained by another cause such as epilepsy."""),
    saq(4, T, "What are the four primary techniques used in the physical examination?",
        [("Inspection - looking/ observing carefully (colour, shape, symmetry, movement)", 1.25), ("Palpation - feeling with the hands (texture, temperature, tenderness, masses, pulses)", 1.25), ("Percussion - tapping to produce sounds (resonant, dull, tympanic) showing air, fluid or solid tissue", 1.25), ("Auscultation - listening with a stethoscope (heart, lung, bowel sounds, bruits)", 1.25)],
        """1. Inspection - careful, systematic looking (and smelling) at the body: colour, shape, size, symmetry, movement, lesions; always done first.
2. Palpation - using the hands and fingers to feel texture, temperature, moisture, swelling, tenderness, masses, organ size and pulses (light then deep palpation).
3. Percussion - tapping the body surface (usually with the fingers) to produce sounds that show whether underlying tissue contains air (resonant, tympanic), fluid or solid tissue (dull, flat), e.g. to find lung consolidation or organ borders.
4. Auscultation - listening with a stethoscope to sounds produced by the body: heart sounds, breath sounds, bowel sounds and bruits.
(In the abdomen the order is inspection, auscultation, percussion, palpation, so that touching does not change bowel sounds.)"""),
    saq(5, T, "What are the predisposing factors for non-communicable diseases like hypertension and diabetes?",
        [("Unhealthy diet: high salt (e.g. salted butter tea, suja, processed food), high sugar, refined carbohydrates and saturated fat; low fruit and vegetables", 1), ("Physical inactivity/ sedentary lifestyle; overweight and obesity (especially abdominal)", 1), ("Tobacco use and harmful use of alcohol", 1), ("Non-modifiable: increasing age, family history/ genetics, ethnicity; (gestational diabetes, previous high readings)", 1), ("Others: stress, poor sleep, dyslipidaemia, urbanisation/ lifestyle change, low awareness and no screening", 1)],
        """Modifiable (behavioural and metabolic) factors:
1. Unhealthy diet - too much salt (salted butter tea, dried meat, pickles, processed and instant foods), sugar and sugary drinks, refined carbohydrates and saturated or trans fats, and too few fruits and vegetables.
2. Physical inactivity and a sedentary lifestyle, leading to overweight and obesity, especially abdominal (central) obesity, which causes insulin resistance and raised blood pressure.
3. Tobacco use (smoking, chewing) and harmful use of alcohol.
4. Metabolic factors - raised blood lipids, impaired glucose tolerance, psychological stress and poor sleep.
Non-modifiable factors:
5. Increasing age, family history (genetic tendency), ethnicity, and for diabetes a history of gestational diabetes or a large baby; male sex for early hypertension.
Social factors such as urbanisation, low awareness and lack of regular screening also add to the risk."""),
]
C1 = """Case Study 1: Chronic obstructive pulmonary disease
Mr Tenzin is a 55-year-old retired policeman who had been coughing constantly for the last 2 weeks before he was brought to the hospital by his daughter. Lately, he has been having trouble breathing. He described it as difficulty in expiration during breathing. For this reason he asked his daughter to take him to hospital.
Mr Tenzin admits to being a chronic smoker, consuming two packs a day, and drinks alcoholic beverages regularly with his friends. After a thorough examination, his physician ordered a series of sputum tests and other lung tests. Chronic infection was detected in the lungs, most probably due to smoking, which irritates the bronchi and bronchioles. There was also obstruction of the airways, which is responsible for Mr Tenzin's difficulty in expiration. He was diagnosed with chronic obstructive pulmonary disease (COPD)."""
C2 = """Case Study 2: Common bile duct obstruction and cholecystectomy
Mrs X was sent from the emergency ward to the surgical ward with complaints of severe right upper quadrant (RUQ) abdominal pain that radiates to her back. She is nauseated and had a few episodes of vomiting at home. The pain is less intense if she walks around bent forward. The acute onset of pain started after eating pork curry at home. She reports having light-coloured stools for 1 week. Her urine is medium amber in colour. Bowel sounds are audible in all 4 quadrants, and abdominal guarding is noted with RUQ tenderness on palpation. Her sclerae are slightly jaundiced. Her vital signs show blood pressure 170/100 mmHg, pulse rate 126/min, temperature 37.9 °C and respiration 26/min."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. Define chronic obstructive pulmonary disease (COPD).", 3,
       [("A common, preventable and treatable chronic lung disease with persistent respiratory symptoms (breathlessness, cough, sputum)", 1), ("Due to airflow limitation that is not fully reversible and usually progressive, from airway (bronchitis/ bronchiolitis) and/ or alveolar (emphysema) abnormalities", 1), ("Caused by long exposure to noxious particles or gases - mainly tobacco smoke; includes chronic bronchitis and emphysema", 1)],
       "COPD is a common, preventable and treatable chronic lung disease marked by persistent respiratory symptoms (breathlessness, chronic cough and sputum) and airflow limitation that is not fully reversible and usually gets worse over time. It results from abnormalities of the airways (chronic bronchitis, bronchiolitis) and/or the alveoli (emphysema), usually caused by long exposure to noxious particles or gases, mainly tobacco smoke. Spirometry confirms it: a post-bronchodilator FEV1/FVC ratio below 0.70."),
    it("2. Describe the aetiology of COPD.", 5,
       [("Tobacco smoking - main cause (about 80-90%); also passive smoking", 1.5), ("Indoor air pollution - biomass fuel (wood, dung) smoke from cooking/ heating in poorly ventilated houses", 1), ("Occupational dusts and chemicals (mining, cement, fumes) and outdoor air pollution", 1), ("Genetic: alpha-1 antitrypsin deficiency; others: recurrent childhood respiratory infections/ TB, poor lung growth, ageing, asthma/ airway hyper-responsiveness", 1.5)],
       """1. Cigarette smoking is the main cause (about 80-90% of cases): smoke irritates the airways, causing chronic inflammation, mucus gland enlargement, paralysis of cilia and destruction of alveolar walls by proteases released from inflammatory cells. Passive smoking also contributes.
2. Indoor air pollution - smoke from burning wood or other biomass for cooking and heating in poorly ventilated houses (an important cause in rural Bhutan and among women).
3. Occupational exposure to dusts, chemicals and fumes (mining, quarrying, cement, textiles) and outdoor air pollution.
4. Genetic factors - alpha-1 antitrypsin deficiency, which allows proteases to destroy lung tissue and causes early emphysema.
5. Other factors - repeated respiratory infections in childhood, previous tuberculosis, poor lung growth (low birth weight), asthma and airway hyper-responsiveness, and ageing."""),
    it("3. What are the risk behaviours of Mr Tenzin leading to COPD?", 2,
       [("Heavy chronic cigarette smoking - two packs a day (about 40 cigarettes) - the main risk", 1.5), ("Regular alcohol drinking with friends (impairs lung defences, increases infection and aspiration risk; often goes with smoking)", 0.5)],
       "1. Heavy, long-term smoking - two packs (about 40 cigarettes) a day - which is the main cause of his chronic bronchitis and airway obstruction. 2. Regular drinking of alcohol with friends, which weakens the lungs' defences (cilia, cough reflex, immunity), increases chest infections and is often linked with smoking."),
    it("4. Why is Mr Tenzin having difficulty in expiration during breathing?", 5,
       [("Expiration is passive and depends on lung elastic recoil; smoking destroys alveolar walls and elastic fibres (emphysema), so recoil is lost", 1.5), ("Chronic inflammation thickens the bronchial walls and excess mucus narrows/ blocks the small airways", 1.5), ("Without support from surrounding tissue the small airways collapse during expiration (dynamic airway compression), trapping air", 1), ("Air trapping/ hyperinflation: prolonged expiration, use of accessory muscles, pursed-lip breathing", 1)],
       """In COPD the main problem is getting air OUT of the lungs:
1. Normal expiration is passive - it depends on the elastic recoil of the lungs. Smoking releases proteases that destroy alveolar walls and elastic fibres (emphysema), so the lungs lose their recoil and air is not pushed out.
2. Chronic inflammation from smoking thickens the walls of the bronchi and bronchioles, and enlarged mucus glands produce excess thick mucus that narrows and plugs the small airways (chronic bronchitis), increasing resistance to airflow.
3. The small airways normally are held open by the alveolar walls attached around them; when these are destroyed, the airways collapse during expiration as pressure in the chest rises (dynamic airway collapse).
4. As a result air is trapped in the lungs (hyperinflation): expiration is prolonged and laboured, he uses accessory muscles and may breathe through pursed lips to keep the airways open."""),
    it("5. List three nursing diagnoses and the assessment criteria (defining characteristics) for Mr Tenzin.", 10,
       [("Ineffective airway clearance related to excess mucus, bronchial inflammation and smoking - evidenced by persistent cough, sputum, abnormal breath sounds (wheeze, crackles)", 3.5), ("Ineffective breathing pattern/ impaired gas exchange related to airflow obstruction, air trapping - evidenced by difficulty in expiration, dyspnoea, prolonged expiration, use of accessory muscles, tachypnoea, low SpO2/ abnormal ABG", 3.5), ("Third diagnosis with criteria: activity intolerance (fatigue, dyspnoea on exertion), risk for infection, imbalanced nutrition, deficient knowledge/ health-seeking behaviour about smoking cessation, anxiety", 3)],
       """1. Ineffective airway clearance related to excessive mucus production, bronchial inflammation and smoking, as evidenced by constant cough for 2 weeks, sputum production and abnormal breath sounds (wheezes, crackles). Assessment: cough, amount and colour of sputum, breath sounds, respiratory rate.
2. Impaired gas exchange / ineffective breathing pattern related to airflow obstruction and air trapping, as evidenced by difficulty in expiration, breathlessness, prolonged expiration, use of accessory muscles, tachypnoea and (on testing) low oxygen saturation or abnormal blood gases. Assessment: rate, depth and pattern of breathing, SpO2, ABG, colour (cyanosis), level of consciousness.
3. Deficient knowledge (or ineffective health maintenance) related to smoking and alcohol use and lack of information about COPD, as evidenced by heavy smoking of two packs a day and regular drinking. Assessment: what he knows about COPD, his readiness to stop smoking, family support. (Activity intolerance related to imbalance between oxygen supply and demand, risk for infection, or imbalanced nutrition are also accepted, with their criteria.)"""),
    it("6. Write the nursing interventions for all the nursing diagnoses listed for Mr Tenzin.", 15,
       [("Airway clearance: high Fowler's/ sitting position, encourage fluids 2-3 L/day (if no restriction) to thin secretions, controlled/ huff coughing, chest physiotherapy/ postural drainage, steam inhalation, suction if needed, give bronchodilators/ mucolytics/ antibiotics as ordered, monitor sputum and breath sounds", 5), ("Gas exchange/ breathing: monitor RR, SpO2, ABG; low-flow controlled oxygen (target SpO2 88-92%) as ordered; pursed-lip and diaphragmatic breathing; nebulised bronchodilators/ steroids; pace activities, rest; watch for CO2 retention (drowsiness, headache)", 5), ("Knowledge/ health maintenance: smoking cessation counselling and support, avoid alcohol and smoke/ dust, explain disease and medicines/ inhaler technique, vaccines (influenza, pneumococcal), nutrition, pulmonary rehabilitation, involve daughter (or interventions for the third diagnosis chosen)", 5)],
       """1. Ineffective airway clearance: place him in a sitting or high Fowler's position; encourage 2-3 litres of fluid a day (unless restricted) to thin secretions; teach deep breathing and controlled or 'huff' coughing; give chest physiotherapy (percussion, vibration, postural drainage) and steam inhalation as ordered; suction only if he cannot clear secretions; give bronchodilators, mucolytics and antibiotics as prescribed; monitor the amount, colour and consistency of sputum and the breath sounds; send sputum for culture as ordered.
2. Impaired gas exchange / ineffective breathing pattern: monitor respiratory rate and pattern, SpO2, pulse, colour and level of consciousness, and arterial blood gases as ordered; give low-flow, controlled oxygen as prescribed (target saturation about 88-92%) and watch for carbon dioxide retention (drowsiness, headache, confusion); teach pursed-lip breathing and diaphragmatic breathing to slow breathing and empty the lungs; give nebulised bronchodilators and corticosteroids as ordered; plan rest periods and help with activities so he is not exhausted; keep the room well ventilated and free of smoke.
3. Deficient knowledge / ineffective health maintenance: explain COPD, its cause and that stopping smoking is the most effective way to slow it; give smoking-cessation counselling (brief advice, set a quit date, nicotine replacement if available, quitline/ follow-up) and advise him to stop alcohol; teach correct inhaler use and the purpose of each medicine; advise influenza and pneumococcal vaccination; encourage a nutritious diet with small frequent meals; refer for pulmonary rehabilitation and graded exercise; involve his daughter in the teaching. Evaluate: clear airway, less breathlessness, SpO2 in target, and a commitment to stop smoking."""),
    it("7. What health education would you provide to Mr Tenzin and his family?", 10,
       [("Stop smoking completely (most important), avoid second-hand smoke; support/ cessation services; stop alcohol", 2), ("Avoid smoke, dust, wood-fire smoke indoors (ventilate kitchen, improved stoves), cold air, crowds/ people with infections; wear mask", 2), ("Medicines: correct inhaler/ spacer technique, take as prescribed, home oxygen safety (no smoking/ fire near oxygen) if prescribed", 2), ("Breathing exercises (pursed-lip, diaphragmatic), effective coughing, fluids, nutrition (small frequent high-protein meals), regular exercise/ walking within tolerance, rest", 2), ("Prevent infection: influenza and pneumococcal vaccines, hand hygiene; recognise warning signs of exacerbation (more breathlessness, change in sputum colour/ amount, fever, confusion, cyanosis) and seek care early; follow-up visits", 2)],
       """1. Stop smoking completely - this is the single most important step to slow the disease; the family should support him, keep the home smoke-free and help him use cessation services. Stop drinking alcohol.
2. Avoid other irritants: smoke from wood fires or bukhari stoves indoors (keep the kitchen well ventilated), dust, fumes, very cold air and crowded places during flu seasons; wear a mask when needed.
3. Medicines: use inhalers correctly (with a spacer if given), take medicines regularly as prescribed and do not stop them on his own; if home oxygen is prescribed, use it at the ordered flow and never smoke or allow fire near it.
4. Breathing and activity: practise pursed-lip and diaphragmatic breathing and effective coughing; drink enough fluids; eat small, frequent, nutritious high-protein meals; walk and exercise regularly within tolerance and balance activity with rest.
5. Prevent infections: get influenza (yearly) and pneumococcal vaccines, wash hands often and avoid people with colds.
6. Warning signs: return to hospital early if breathlessness increases, sputum becomes yellow, green or bloody or increases, or there is fever, chest pain, swelling of the legs, blue lips or confusion.
7. Attend regular follow-up and pulmonary rehabilitation if available."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. What are Mrs X's clinical manifestations, and how do you interpret the meaning of these findings?", 10,
       [("Severe RUQ pain radiating to the back after a fatty meal (pork curry), nausea, vomiting - biliary colic/ acute cholecystitis from gallstones (fat stimulates CCK and gallbladder contraction against a stone)", 2), ("Light (clay)-coloured stools for a week - no bile reaching the gut (obstruction of the common bile duct)", 2), ("Dark amber urine and yellow sclerae - conjugated bilirubin rising in blood and excreted in urine: obstructive jaundice", 2), ("RUQ tenderness with guarding - inflamed gallbladder/ peritoneal irritation (Murphy's sign); pain eased bending forward may suggest pancreatic involvement (gallstone pancreatitis - check lipase)", 2), ("Fever 37.9 °C, pulse 126, RR 26 - inflammation/ infection (cholecystitis or cholangitis), pain, possible dehydration; BP 170/100 - pain/ anxiety or underlying hypertension, needs monitoring", 2)],
       """1. Severe right upper quadrant pain radiating to the back, starting after a fatty meal (pork curry), with nausea and vomiting: typical of biliary colic or acute cholecystitis from gallstones - fat releases cholecystokinin, the gallbladder contracts against a stone and becomes inflamed. Pain eased by bending forward can also point to pancreatic involvement (gallstone pancreatitis), so pancreatic enzymes should be checked.
2. Light (clay-coloured) stools for a week: bile is not reaching the intestine, which means the common bile duct is obstructed (stercobilin is missing).
3. Dark amber urine and slightly yellow sclerae: conjugated bilirubin is backing up into the blood and being excreted in the urine - obstructive (post-hepatic) jaundice.
4. RUQ tenderness with guarding (and probably a positive Murphy's sign): inflammation of the gallbladder with local peritoneal irritation. Bowel sounds are present, so there is no ileus.
5. Temperature 37.9 °C, pulse 126/min and respirations 26/min: inflammation or infection (acute cholecystitis; fever with jaundice and pain also raises concern for cholangitis - Charcot's triad), plus pain, anxiety and possible fluid loss from vomiting. Blood pressure 170/100 mmHg may be due to severe pain and anxiety or to undiagnosed hypertension and must be rechecked once pain is controlled."""),
    it("2. What laboratory and diagnostic studies need to be ordered for her?", 5,
       [("Blood: CBC (WBC raised in infection), liver function tests - total/ direct bilirubin, ALP, GGT, AST/ ALT", 1.5), ("Serum amylase/ lipase (pancreatitis), urea/ creatinine and electrolytes, blood glucose, coagulation (PT/ INR), blood culture if febrile, group and crossmatch", 1.5), ("Imaging: abdominal ultrasound (first choice - stones, gallbladder wall thickening, dilated CBD); MRCP, ERCP (diagnostic and therapeutic), CT abdomen, HIDA scan; ECG/ chest x-ray before surgery; urine for bilirubin, pregnancy test if relevant", 2)],
       """Laboratory: complete blood count (raised white cells with infection); liver function tests - total and direct (conjugated) bilirubin, alkaline phosphatase and GGT (raised in obstruction), AST and ALT; serum amylase and lipase (to rule out gallstone pancreatitis); urea, creatinine and electrolytes (vomiting); blood glucose; prothrombin time/INR (vitamin K absorption is reduced in obstructive jaundice); blood culture if fever is high; blood grouping and crossmatch before surgery; urine for bilirubin and a pregnancy test if she is of child-bearing age.
Diagnostic imaging: abdominal ultrasound first (gallstones, thickened gallbladder wall, dilated common bile duct); MRCP to show common bile duct stones; ERCP, which can also remove stones; CT scan if complications are suspected; HIDA scan if the diagnosis is unclear. Pre-operative ECG and chest x-ray as indicated."""),
    it("3. Upon arrival to the ward, what are the nurse's assessment priorities?", 5,
       [("Airway, breathing, circulation: vital signs (pulse 126, RR 26, BP 170/100, temp), SpO2, signs of shock/ sepsis", 1.5), ("Pain assessment: site, severity (0-10), radiation, character; give analgesia as ordered", 1), ("Abdominal assessment: tenderness, guarding, rigidity, distension, bowel sounds, Murphy's sign", 1), ("Fluid and electrolyte status: vomiting, intake-output, hydration, IV access; jaundice, stool/ urine colour, mental status, allergies, NPO status", 1.5)],
       """1. Airway, breathing and circulation - a full set of vital signs and oxygen saturation, looking for signs of sepsis or shock (her pulse is 126, respirations 26 and she is febrile); recheck the high blood pressure.
2. Pain - location, severity on a 0-10 scale, radiation and character, and response to analgesia given as ordered.
3. Abdomen - tenderness, guarding, rigidity, distension, bowel sounds and Murphy's sign, to detect worsening inflammation or peritonitis.
4. Fluid and electrolyte status - vomiting, hydration (mucous membranes, skin turgor), urine output and intake-output chart; secure IV access and keep her nil by mouth as ordered.
5. Signs of obstruction and complications - jaundice of skin and sclerae, colour of urine and stools, itching, bleeding tendency and level of consciousness; also allergies, medical history and medicines in preparation for surgery."""),
    it("4. What data found in the assessment above are consistent with common bile duct obstruction, and why?", 5,
       [("Jaundiced sclerae - conjugated bilirubin cannot drain into the duodenum, backs up into the blood", 1.5), ("Dark (medium amber) urine - water-soluble conjugated bilirubin is excreted by the kidneys", 1.5), ("Light/ clay-coloured stools for 1 week - no bile pigment (stercobilin) reaching the intestine", 1.5), ("RUQ pain after a fatty meal - stone in the biliary tree", 0.5)],
       "1. Yellow (jaundiced) sclerae - bile cannot flow from the liver into the duodenum, so conjugated bilirubin backs up into the blood and is deposited in tissues. 2. Dark, medium amber urine - conjugated bilirubin is water-soluble and is excreted by the kidneys, darkening the urine. 3. Light-coloured (clay) stools for 1 week - no bile pigment (stercobilin) reaches the intestine to colour the stool. 4. RUQ pain after a fatty meal is consistent with a gallstone that has moved into the common bile duct. (Itching from bile salts in the skin may also occur.)"),
    it("5. List four pre-operative preparations that need to be done, and why.", 5,
       [("Informed consent after explanation - legal and ethical requirement, reduces anxiety", 1.25), ("NPO (nil by mouth) as ordered, usually 6-8 h for solids - prevents aspiration under anaesthesia", 1.25), ("Correct fluids/ electrolytes and coagulation: IV fluids, vitamin K for raised INR in obstructive jaundice, investigations, group and crossmatch, antibiotics as ordered", 1.25), ("Physical preparation: skin preparation/ hair clipping, bladder emptied, remove jewellery/ dentures, ID band, pre-medication, teach deep breathing/ coughing and leg exercises (prevent atelectasis/ DVT)", 1.25)],
       """1. Informed consent - after the surgeon explains the operation; it is a legal and ethical requirement, and explanation reduces her anxiety.
2. Nil by mouth (usually 6-8 hours for food) as ordered - to prevent vomiting and aspiration during anaesthesia; keep IV fluids running.
3. Correct fluid, electrolyte and clotting problems - IV fluids and electrolytes for vomiting, vitamin K injection if the INR is prolonged (fat-soluble vitamin K is poorly absorbed in obstructive jaundice), prophylactic antibiotics as ordered, and blood grouping and crossmatch - to reduce bleeding and infection risk.
4. Physical preparation and teaching - skin preparation (hair clipping if needed), bath, empty the bladder, remove jewellery, dentures and nail polish, check the identity band, give the pre-medication on time, and teach deep breathing, coughing and leg exercises to prevent chest complications and deep vein thrombosis after surgery."""),
    it("6. Why is a drain inserted during surgery? Describe the drainage you would expect to find post-operatively in this case.", 5,
       [("Purpose: remove blood, serous fluid and bile from the gallbladder bed/ subhepatic space, prevent collection (haematoma, biloma, abscess); detect early bile leak or bleeding; (T-tube after CBD exploration drains bile and keeps the duct open)", 2.5), ("Expected: small amount serosanguineous (blood-tinged) fluid at first, becoming serous and decreasing over 24-72 h; if T-tube, bile drainage greenish-brown, about 300-500 mL in the first 24 h, decreasing as the duct opens", 1.5), ("Report: frank blood or large volumes, sudden increase of bile, cloudy/ foul drainage, or sudden stop with pain", 1)],
       """Purpose: a drain (e.g. a closed suction drain in the gallbladder bed) is placed to remove blood, serous fluid and any bile that collects in the subhepatic space, so that a haematoma, bile collection (biloma) or abscess does not form, and to give early warning of bleeding or a bile leak. Because her common bile duct was obstructed, the surgeon may also explore the duct and place a T-tube, which drains bile and keeps the duct open while swelling settles.
Expected drainage: from a wound drain - a small amount of serosanguineous (blood-tinged) fluid at first, becoming serous and decreasing over 24-72 hours. From a T-tube - bile, greenish-brown, often 300-500 mL in the first 24 hours, gradually decreasing as bile flows into the duodenum again.
Report at once: bright red blood or large volumes, sudden increase of bile from a wound drain (bile leak), cloudy or foul-smelling drainage, or a sudden stop of drainage with pain."""),
    it("7. Mrs X undergoes a cholecystectomy. Her estimated blood loss during surgery was minimal (100 mL). She has a nasogastric tube in place for intermittent low wall suction. What are the nursing care priorities for post-operative management of the nasogastric tube?", 5,
       [("Ensure correct position and patency: check placement, secure tube, keep suction at ordered low intermittent setting, irrigate with normal saline only as ordered", 1.5), ("Monitor and record drainage amount, colour, consistency; intake-output; report blood or large volumes", 1.5), ("Fluid and electrolyte balance: IV replacement, monitor electrolytes (K+, Cl-) and signs of alkalosis/ dehydration; NPO", 1), ("Comfort and safety: nostril and mouth care, keep head raised 30 degrees (aspiration), check bowel sounds/ flatus for removal", 1)],
       """1. Position and patency: check tube placement (aspirate, pH, marking at the nostril) and secure it; keep suction at the ordered low intermittent setting; irrigate only as ordered with normal saline; check that the tube is not kinked or blocked and that the stomach is not distended.
2. Monitor drainage: record the amount, colour and consistency of gastric drainage every shift and include it in the intake and output chart; report bright red blood, coffee-ground material or unusually large volumes.
3. Fluid and electrolyte balance: she is nil by mouth, so maintain IV fluids as prescribed and monitor electrolytes (loss of potassium, chloride and acid can cause hypokalaemia and metabolic alkalosis) and signs of dehydration.
4. Comfort and safety: frequent mouth care and nostril care (cleaning, lubrication, prevent pressure sores), keep the head of the bed raised to about 30 degrees to prevent aspiration, and assess bowel sounds and passage of flatus so the tube can be removed when gut function returns."""),
    it("8. Mrs X spikes a temperature of 39.8 °C. She is started on broad-spectrum antibiotics: imipenem (Primaxin) 500 mg intravenously every 6 hours. What would a nurse do before administering the antibiotics?", 5,
       [("Check the order and the rights of medication (patient, drug, dose, route, time); identify the patient", 1), ("Ask about allergies - especially penicillins/ cephalosporins/ carbapenems (cross-sensitivity), history of seizures (imipenem lowers seizure threshold)", 1.5), ("Collect specimens for culture BEFORE the first dose: blood cultures, wound/ drain fluid, urine as ordered", 1.5), ("Check renal function (dose adjusted), IV site patency; reconstitute/ dilute correctly and infuse over 20-30 min (or 40-60 min) as directed; record baseline vital signs", 1)],
       """1. Check the prescription and the rights of medication - right patient (identity band), drug, dose, route and time - and the drug's expiry.
2. Ask about allergies, particularly to penicillins, cephalosporins or carbapenems (cross-sensitivity), and about a history of seizures, because imipenem can lower the seizure threshold.
3. Collect specimens for culture before the first dose, as ordered - blood cultures, drain or wound fluid, urine - so the organism and its sensitivity can be found.
4. Check kidney function (creatinine), because the dose of imipenem is reduced in renal impairment, and check the IV site for patency and signs of phlebitis.
5. Prepare the drug correctly - reconstitute and dilute as directed and infuse 500 mg over about 20-30 minutes (not as a push) - and record baseline vital signs so the response and any reaction can be monitored."""),
    it("9. Mrs X recovers uneventfully and will be discharged with the drain in place. Develop a teaching plan for her.", 5,
       [("Drain care: keep drain and bag below the insertion site, secured, no kinks; empty and record amount/ colour daily; hand hygiene; clean the site and change dressing as taught; keep dry", 1.5), ("Warning signs to report: fever, increased pain, redness/ swelling/ pus at site, sudden increase or change in drainage (bile, blood, foul smell), drain falls out, jaundice, clay stools/ dark urine", 1.5), ("Activity, wound and diet: no heavy lifting for 4-6 weeks, gradual walking; low-fat diet initially then normal, small frequent meals, fluids; medicines/ analgesics, complete antibiotics", 1), ("Follow-up appointment for drain removal/ review; involve family; teach-back to check understanding", 1)],
       """Goal: Mrs X and her family will care for the drain safely and recognise complications.
1. Drain care: wash hands before and after handling; keep the drain secured and the bag below the insertion site, without kinks or pulling; empty the bag at the same time each day and record the amount and colour; clean the site and change the dressing as taught; keep the site dry when bathing (sponge bath).
2. Warning signs - report at once: fever or chills, increasing pain, redness, swelling or pus at the site, a sudden increase or change in drainage (more bile, blood or foul smell), the drain falling out, or yellow eyes, dark urine or pale stools again.
3. Activity and wound: walk daily and increase activity gradually; avoid heavy lifting for 4-6 weeks; keep the incision clean and dry.
4. Diet and medicines: a low-fat, light diet at first, then a normal balanced diet in small frequent meals with plenty of fluids; take analgesics and complete any antibiotics as prescribed.
5. Follow-up: attend the clinic on the given date for review and drain removal. Use teach-back and a demonstration by Mrs X or her family to confirm understanding."""),
])
PATTERN = STANDARD
