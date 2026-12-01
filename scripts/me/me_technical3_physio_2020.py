"""ME Technical Paper III (Subject Specialisation Paper), Physiotherapy, BCSE 2020 - real paper (exam held 27 February 2021;
PDF sent by the founder, 1 Dec 2026).
Standard pattern, same as the 2025 Physiotherapy paper (the latest), so it is ADDED to the pattern. The 2020 paper already
has the 2025 layout (30 MCQs, four 5-mark short answers, Case I or II x 50).
Repeats (already in the bank; recorded as 2020 appearances, not loaded again and not padded):
- MCQ 16 (suctioning - EXCEPT, suction applied while inserting the catheter) = 2021 MCQ 24, same wording. So Part I has
  29 MCQs.
- Case I Q12 (define neuroplasticity; principles of neuroplasticity, 5 marks) = 2024 Case I viii (TBI case), same question
  and answer. To keep Case I at 50 marks the 13 remaining questions are re-marked: Q1 3 -> 4 (also asks for the
  supporting findings), Q3 4 -> 5, Q9 2 -> 3, Q10 2 -> 3, Q11 7 -> 8 (stage of recovery now 2 marks, with
  justification); Q13 and Q14 renumbered 12 and 13.
Kept although the topic is close to a live question (different question, different answer): short answer 3 (sequence of
therapeutic exercise - 2021 has an MCQ asking only the order; here the rationale and progression criteria are asked),
MCQ 11 (initial imaging for stenosis) and MCQ 9 (diagnosis of stenosis) beside the 2021 stenosis MCQ on conservative
treatment, MCQ 20 (which approach uses diagonal patterns) beside the 2025 MCQ on the purpose of PNF diagonals, Case I Q11
(Brunnstrom stages, 8 marks) beside the short Brunnstrom MCQs.
Replaced by new MCQs (marked new): 5 (CAD risk factor: diabetes and a blood pressure of 140/90 mm Hg are both risk
factors - two answers), 6 (irregular breathing with pauses: the description fits both apneustic (pons) and ataxic
(medulla) breathing - no single answer), 8 (mobility assessment EXCEPT: option d 'definition of required word
assistance' is garbled; determining the level of assistance needed is part of a mobility assessment - no clear answer),
10 (nerve repair: both 'voluntary control returns before the response to faradic current' and 'deep sensibility returns
first' are classic textbook statements - two answers).
MCQ tidy-up: 3 'breadth' -> 'breath'; 4 'snaps at the affected knee back' -> 'snaps the affected knee back';
13 'metal images' -> 'mental images'; 15 'increase' -> 'increases'; 17 'One assessment' -> 'On assessment'.
Short answers: the paper prints only the mark split (1+4, 2+3, 1+3+1, 2+3); parts a), b), c) were written from the
question wording and that split.
Case I text: 'Truck control test' -> 'Trunk control test'; 'NIHSS of 8/44' -> '8/42' (the NIHSS maximum is 42);
'Brunstorms' -> 'Brunnstrom'. Kept as printed but odd (expert to check): 'Trunk control test of 25/25' (the TCT is
scored 0-100; Q10 itself asks 'if the trunk control test measured 53/100'), and 'FMA of 2/36 for UE and 26/28 for LL'
(the full Fugl-Meyer motor scores are 66 and 34) - the model answers read them as a near-absent arm and a good leg.
Case I Q11: the patient's Brunnstrom stage (arm stage I-II, leg stage V-VI) is inferred from these scores - expert to check.
Case II text: 'musculocutaneous cuff musculature' -> 'rotator cuff musculature' (the paper's slip). The paper's 'reverse
scapulothoracic rhythm' is kept; the model answer explains it as the reversed scapulohumeral rhythm.
Case II Q5: stage given as the painful 'freezing' stage (Reeves stage 1 / Hannafin stage 2) from 8 weeks of night pain and
an empty end feel - expert to check. Case II Q11: continuous 1 MHz ultrasound is given as the best modality (pulsed
shortwave diathermy is accepted as an alternative).
No figures in this paper. Case I Q6 asks for a diagram (answer uploaded as a photo).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Physiotherapy): BCSE 2020, batch 1"
GROUP_TAG = "physio2020"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "physiotherapy"
ADDS_TO_PAPER = True  # 2025 is the latest Physiotherapy paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2020 Main Examination, Technical Paper III, Physiotherapy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Physiotherapy"

MCQ = r"""[
{
"n": 1,
"stem": "A patient is scheduled for decompressive lumbar laminectomy due to significant lumbar radiculopathy. After the surgery, the physiotherapist encourages all of the following activities EXCEPT",
"opts": [
"Basic mobility activities",
"Immobilization",
"Proper body mechanics",
"Back safety techniques"
]
},
{
"n": 2,
"stem": "A physiotherapist is treating an elderly patient admitted in the acute care ward. The patient is maintained on pain medications and diuretics. Before starting an exercise session, the patient complains of fatigue, leg cramps and palpitations. The therapist suspects that these signs and symptoms are indicative of",
"opts": [
"Arterial claudication",
"Hyperglycemia",
"Hypokalemia",
"Deep vein thrombosis"
]
},
{
"n": 3,
"stem": "A physiotherapist is conducting a respiratory assessment on a patient before starting an exercise session. On auscultation, the therapist notes loud, high-pitched sounds over the sternum. The breadth sound is identified as which of the following?",
"opts": [
"Vesicular",
"Bronchovesicular",
"Bronchial",
"Tracheal"
]
},
{
"n": 4,
"stem": "On gait assessment and balance evaluation, the patient keeps the knee extended at heel strike and through the stance phase. Knee flexion is reduced. The movement into full knee extension snaps at the affected knee back. This finding indicates that the patient has",
"opts": [
"ankle dorsiflexion weakness.",
"quadriceps weakness.",
"hip extensor weakness.",
"knee flexion contracture."
]
},
{
"n": 5,
"stem": "A physiotherapist is evaluating a patient with coronary artery disease and stable angina is referred for an exercise program. Which of the following risk factors is noted for coronary artery disease?",
"opts": [
"Female gender",
"BMI of 28",
"Average blood pressure of 140/90 mm Hg",
"Diabetes mellitus"
]
},
{
"n": 6,
"stem": "A physiotherapist is assessing the respirations of a female patient with neurological deficits. The therapist notes irregular respiratory patterns with pauses at the end of inspiration and expiration. This finding indicates dysfunction in which of the following parts of the brain?",
"opts": [
"Cerebral hemisphere",
"Medulla",
"Pons",
"Basal ganglia"
]
},
{
"n": 7,
"stem": "A patient with history of head trauma is assessed using the Glasgow Coma Scale. The patient is able to localize painful stimulus, verbally respond in confused conversations, and open eyes in response to sound. The patient’s GCS score is",
"opts": [
"10",
"11",
"12",
"13"
]
},
{
"n": 8,
"stem": "A physiotherapist is assessing a patient who has had a stroke. A significant part of the evaluation consists of assessment of the ability to perform functional tasks. When assessing mobility, the therapist evaluates for the following EXCEPT",
"opts": [
"Ability to ambulate on various surfaces.",
"Ability to get on and off the floor.",
"Sitting and standing balance.",
"Definition of required word assistance."
]
},
{
"n": 9,
"stem": "A 50-year-old female evaluated for chronic pain in the lower back, weakness, and numbness in the legs during walking. The symptoms are usually resolved by rest. Bending forward diminishes the pain. On physical examination the patient is noted for wide-based gait, abnormal Romberg test, and thigh pain after 30 seconds of lumbar extension. The patient is positive for the stoop test and negative for straight leg raise test. Based on these assessment findings, the patient is most likely diagnosed with",
"opts": [
"lumbar spinal stenosis.",
"lumbar disc herniation.",
"arthritis of the spine.",
"intermittent claudication due to arterial disease."
]
},
{
"n": 10,
"stem": "A patient with nerve injury had a surgery that involved direct reconnection of the divided peripheral nerve. The physiotherapist is aware that the signs and symptoms on motor and sensory recovery follow a particular sequence and duration of time. The therapist expects",
"opts": [
"motor recovery of the distal muscles before motor recovery of the proximal muscles.",
"motor recovery before sensory recovery.",
"return of voluntary control before muscle response to faradic stimulation.",
"deep cutaneous sensibility as the first sign of sensory recovery."
]
},
{
"n": 11,
"stem": "A patient who complains of leg pain while walking is being evaluated. The pain is often relieved by rest and bending forward. The physiotherapist suspects lumbar stenosis. Which of the following tests is most likely initially ordered for the patient?",
"opts": [
"Magnetic resonance imaging",
"Plain radiography",
"CT scan",
"Nuclear imaging"
]
},
{
"n": 12,
"stem": "A female patient reports brief and paroxysmal facial pain, which is described as severe in intensity and stabbing in quality. The pain typically starts on one side of the cheek and then radiates to the jaw, top lip, teeth and gums, and to the side of the nose. The pain is usually triggered by vibration, light touch, and face washing. The patient is most likely diagnosed with",
"opts": [
"facial nerve palsy.",
"temporomandibular joint disorder.",
"trigeminal neuralgia.",
"migraine."
]
},
{
"n": 13,
"stem": "A 35-year-old male involved in a motorcycle accident is diagnosed with a complete spinal cord injury involving T5-T6. The patient asks if he can still have erection. Which of the following is informed to the patient?",
"opts": [
"An erection is not possible with direct stimulation of the genitalia and cognitive stimulation.",
"An erection is possible with direct stimulation of the genitalia and cognitive stimulation.",
"An erection is only possible with direct stimulation of the genitalia.",
"An erection may occur with metal images, but not with direct stimulation of the genitalia."
]
},
{
"n": 14,
"stem": "A patient admitted due to myocardial infarction is referred for cardiac rehabilitation. The program is divided into four stages and the physiotherapist is administering passive range of motion exercises. In which phase of cardiac rehabilitation is the passive range of motion interventions administered to the patient?",
"opts": [
"Acute phase",
"Convalescent phase",
"Training phase",
"Maintenance phase"
]
},
{
"n": 15,
"stem": "A patient sustained trauma to the chest complains of pain that increase with inspiration. Shallow respirations are noted. A rib fracture is considered. Which of the following interventions is the most appropriate for the patient?",
"opts": [
"Instruct the patient to self-splint with hands and arms.",
"Oxygen administration.",
"Mechanical ventilation with PEEP.",
"Encourage coughing."
]
},
{
"n": 16,
"stem": "When suctioning the patient, the following actions by the physiotherapist ensure safety and maximal benefit of the therapy EXCEPT",
"opts": [
"Use of sterile technique.",
"Suctioning intermittently for 10 seconds.",
"Lubricating the catheter with sterile water before suctioning.",
"Application of suction when inserting the catheter."
]
},
{
"n": 17,
"stem": "A physiotherapist is treating a patient who has had a stroke. One assessment, shoulder subluxation and pain in the affected arm are noted. Which of the following interventions is LEAST likely implemented to manage the affected shoulder?",
"opts": [
"Active weight bearing exercises",
"Passive range of motion exercises",
"Functional electrical stimulation",
"Reciprocal pulley"
]
},
{
"n": 18,
"stem": "A patient who is diagnosed with lumbar disk herniation is referred to the clinic for a therapy program. A review of patient record reveals signs of lumbar radiculopathy. The physiotherapist is correct to include which of the following activities to the program?",
"opts": [
"Bed rest for the first 5 days.",
"Encourage flexion bias.",
"Limit sports-specific plyometrics.",
"Maintenance of neutral spine position."
]
},
{
"n": 19,
"stem": "An injury involving the medial collateral ligament is suspected. On valgus stress test, a laxity of 7 mm is noted. Which of the following interventions is LEAST likely implemented to the patient?",
"opts": [
"Bracing with short-hinged knee orthosis that blocks 20-degrees of terminal extension but allows full flexion.",
"Initial non-weight bearing on the affected extremity.",
"Crutches for the first few days.",
"Closed-chain exercises."
]
},
{
"n": 20,
"stem": "Which of the following treatment approaches mainly focuses on the execution of diagonal, spiraled patterned movements to improve muscle strength and enhance neuromuscular control?",
"opts": [
"Neurodevelopmental treatment",
"Proprioceptive neuromuscular facilitation",
"Brunnstrom’s movement",
"Muscle re-education approach"
]
},
{
"n": 21,
"stem": "Slower the rate of temperature decay is more effective for the application of manual therapies especially to increase the flexibility of tissues. Which of the following modalities has slower rate of temperature decay following its application?",
"opts": [
"Ultrasonography",
"Moist heat packs",
"Infrared radiation",
"Pulsed shortwave diathermy"
]
},
{
"n": 22,
"stem": "A physiotherapist conducts sensory testing, mainly through light touch and pain sensation, on a patient with motor and sensory deficits. The therapist ensures to include which of the following areas in the test to determine whether or not patient has a motor incomplete injury?",
"opts": [
"Medial aspect of the dorsum of the foot",
"Anal sphincter",
"Posterior aspect of the thigh",
"Groin"
]
},
{
"n": 23,
"stem": "Pain description is an essential part of the patient’s history. During pain evaluation, the location of pain extension, on-set, frequency, progression, intensity, and aggravating or relieving factors are noted. Which of the following pain measurements uses a number, such as a 0 to 5 or 0 to 10, to reflect the decreasing or increasing degrees of pain?",
"opts": [
"The Visual Analog Scale",
"Verbal Rating Scale",
"Numerical Rating System",
"Wong-Baker FACES Pain Rating Scale"
]
},
{
"n": 24,
"stem": "A 3-month-old child who tested positive for Ortolani and Barlow tests is referred to the physiotherapist. The physiotherapist reviews the patient’s record, expecting to note which of the following details of information in the patient history?",
"opts": [
"The child is delivered in breech position.",
"The child’s posterior shoulder got caught on its mother’s sacrum during birth.",
"The therapist is treating a male child.",
"The child’s mother has record of G3P3."
]
},
{
"n": 25,
"stem": "Which of the following statements is TRUE with respect to ‘specificity’ of a test?",
"opts": [
"Ability of test to correctly identify patients with a disease.",
"Ability of a test to correctly identify patients without diseases.",
"Identify false positive.",
"Identify false negative."
]
},
{
"n": 26,
"stem": "Baclofen is a drug prescribed commonly to treat which of the following conditions?",
"opts": [
"Gastric spasm",
"Muscle strain",
"Muscle spasticity",
"Chronic pain"
]
},
{
"n": 27,
"stem": "Taylor brace is a spinal orthosis donned by the patient to protect the spine. A compression fracture at which of the following level will the Taylor brace be most appropriate?",
"opts": [
"C1-C7",
"T1-T6",
"T7-L2",
"L3-S1"
]
},
{
"n": 28,
"stem": "Aspirin fall into which class of antithrombics?",
"opts": [
"Thrombolytics",
"Platelet aggregator inhibitors",
"Anticoagulants",
"Fibrinolytics"
]
},
{
"n": 29,
"stem": "A female patient with low back pain comes to physiotherapy clinic. She also complains of having a rise in her body temperature. Her blood investigation shows a total white count of 15000 per microliter with raised neutrophils. Her urine report shows numerous white blood cells. From these reports, you suspect that the patient is most likely to have",
"opts": [
"low back pain.",
"acute low back pain.",
"probable urinary tract infection.",
"pelvic girdle pain."
]
},
{
"n": 30,
"stem": "Which of the following arterial blood gas values is MOST indicative of respiratory alkalosis?",
"opts": [
"PaO2 80 mmHg",
"PaO2 100 mmHg",
"PaCO2 25 mmHg",
"PaCO2 45 mmHg"
]
}
]"""

KEY = {
    1: ("b", "After decompressive laminectomy early mobility, body mechanics and back safety are taught; immobilisation is avoided."),
    2: ("c", "Diuretics cause potassium loss; fatigue, leg cramps and palpitations (arrhythmia) are signs of hypokalaemia."),
    3: ("c", "Bronchial breath sounds are loud and high-pitched and are normally heard over the manubrium (sternum)."),
    4: ("b", "With a weak quadriceps the patient locks (hyperextends) the knee at heel strike and in stance to keep it stable - genu recurvatum."),
    7: ("c", "Localises pain M5 + confused conversation V4 + eyes open to sound E3 = 12."),
    9: ("a", "Neurogenic claudication relieved by rest and flexion, wide-based gait, positive stoop test and negative SLR point to lumbar spinal stenosis."),
    11: ("b", "Plain radiographs are usually the first imaging ordered; MRI is used to confirm stenosis or before surgery."),
    12: ("c", "Brief, severe, stabbing paroxysms in the maxillary/ mandibular area triggered by light touch or washing = trigeminal neuralgia."),
    13: ("c", "A complete lesion above the sacral cord (T5-T6) keeps reflex erections with direct genital stimulation; psychogenic erections are lost."),
    14: ("a", "Passive range of motion is part of phase I (acute, inpatient) cardiac rehabilitation."),
    15: ("a", "Splinting the chest with the hands or a pillow reduces pain so the patient can breathe deeply and cough."),
    17: ("d", "Overhead (reciprocal) pulleys force uncontrolled elevation and cause hemiplegic shoulder pain and injury - avoid them."),
    18: ("d", "Keeping a neutral spine protects the disc; bed rest and flexion bias are not advised in disc herniation with radiculopathy."),
    19: ("b", "7 mm valgus laxity = grade II MCL sprain: weight bearing as tolerated with crutches and a hinged brace; non-weight bearing is not needed."),
    20: ("b", "PNF uses diagonal, spiral movement patterns to improve strength and neuromuscular control."),
    21: ("d", "Pulsed shortwave diathermy heats a larger tissue volume, which cools more slowly than tissue heated by ultrasound (a longer stretching window)."),
    22: ("b", "Sacral sparing (anal sensation, voluntary anal contraction) decides whether a spinal cord injury is incomplete."),
    23: ("c", "A numerical rating scale asks the patient to rate pain as a number, e.g. 0-10."),
    24: ("a", "Breech presentation is a major risk factor for developmental dysplasia of the hip (also female sex and first-born)."),
    25: ("b", "Specificity is the ability of a test to correctly identify people without the disease (true negative rate)."),
    26: ("c", "Baclofen, a GABA-B agonist, is used to reduce spasticity (e.g. spinal cord injury, multiple sclerosis)."),
    27: ("c", "The Taylor brace (thoracolumbosacral orthosis) controls flexion-extension of the lower thoracic and upper lumbar spine."),
    28: ("b", "Aspirin irreversibly inhibits cyclo-oxygenase in platelets - a platelet aggregation inhibitor."),
    29: ("c", "Fever, raised white count with neutrophilia and many white cells in the urine suggest a urinary tract infection (a non-musculoskeletal cause)."),
    30: ("c", "Respiratory alkalosis = low PaCO2 (below 35 mmHg) from hyperventilation; 25 mmHg fits."),
}
FIX = {
    3: {"stem": "A physiotherapist is conducting a respiratory assessment on a patient before starting an exercise session. On auscultation, the therapist notes loud, high-pitched sounds over the sternum. The breath sound is identified as which of the following?"},
    4: {"stem": "On gait assessment and balance evaluation, the patient keeps the knee extended at heel strike and through the stance phase. Knee flexion is reduced. The movement into full knee extension snaps the affected knee back. This finding indicates that the patient has"},
    13: {"opts": ["An erection is not possible with direct stimulation of the genitalia and cognitive stimulation.", "An erection is possible with direct stimulation of the genitalia and cognitive stimulation.", "An erection is only possible with direct stimulation of the genitalia.", "An erection may occur with mental images, but not with direct stimulation of the genitalia."]},
    15: {"stem": "A patient sustained trauma to the chest and complains of pain that increases with inspiration. Shallow respirations are noted. A rib fracture is considered. Which of the following interventions is the most appropriate for the patient?"},
    17: {"stem": "A physiotherapist is treating a patient who has had a stroke. On assessment, shoulder subluxation and pain in the affected arm are noted. Which of the following interventions is LEAST likely implemented to manage the affected shoulder?"},
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "A physiotherapist screens a patient before an exercise programme. Which of the following is a positive risk factor for atherosclerotic cardiovascular disease?",
            ["HDL cholesterol of 65 mg/dL", "Male aged 50 years", "BMI of 23 kg/m2", "150 minutes of moderate exercise every week"], "b",
            "Age (men 45 years or more, women 55 or more) is a risk factor; HDL of 60 mg/dL or more is protective (a negative risk factor); the other two are healthy."),
    new_mcq(2, T, "A patient with a head injury lies with the arms and legs extended, the forearms pronated and the feet plantarflexed (decerebrate posturing). This indicates damage at the level of the",
            ["cerebral cortex", "internal capsule and thalamus", "brainstem (midbrain to upper pons)", "cerebellum"], "c",
            "Decerebrate (extensor) posturing follows brainstem damage below the red nucleus; decorticate (arm flexion) posturing follows damage above it (hemispheres, internal capsule, thalamus)."),
    new_mcq(3, T, "Which outcome measure is designed mainly to assess static and dynamic balance and fall risk in older adults and people after stroke?",
            ["Berg Balance Scale", "Modified Ashworth Scale", "Montreal Cognitive Assessment", "Medical Research Council muscle power scale"], "a",
            "The Berg Balance Scale has 14 balance tasks scored 0-56; scores below about 45 suggest a higher fall risk. The others measure tone, cognition and strength."),
    new_mcq(4, T, "After surgical repair of a divided peripheral nerve, the physiotherapist explains that regenerating axons usually grow at about",
            ["0.1 mm per day", "1-2 mm per day (about an inch a month)", "1 cm per day", "1 cm per hour"], "b",
            "Axons regenerate at roughly 1-2 mm a day, so recovery is predicted from the distance between the repair and the target muscles or skin."),
    saq(1, T, """Write a short note on cardiac rehabilitation.
a) Define cardiac rehabilitation and state its aims. (1 mark)
b) Describe the phases of cardiac rehabilitation and the main activities in each phase. (4 marks)""",
        [("a) Definition (WHO): the sum of activities needed to favourably influence the underlying cause of heart disease and give the best physical, mental and social conditions so patients can, by their own efforts, regain and keep optimal function in the community; aims - improve functional capacity, reduce symptoms, modify risk factors, reduce further events and mortality, return to work/ normal life, psychological well-being", 1),
         ("b) Phase I acute/ inpatient (education, breathing, passive then active ROM, sitting, self-care, short walks, stairs before discharge; 1-2 progressing to 3-4 METs, HR rise below about 20 beats/min); Phase II convalescent/ early outpatient (supervised, ECG-monitored exercise, 3 sessions a week for about 6-12 weeks, 40-80% heart-rate reserve, RPE 11-14, education); Phase III training/ community (less supervised, progressive aerobic and resistance training, risk-factor control); Phase IV maintenance (lifelong independent exercise and healthy lifestyle); throughout - risk-factor modification, psychosocial support, medicines adherence; stop if angina, dyspnoea, arrhythmia, abnormal BP response", 4)],
        """a) Cardiac rehabilitation is defined by WHO as the sum of activities required to influence favourably the underlying cause of cardiovascular disease, and to provide patients with the best possible physical, mental and social conditions so that they may, by their own efforts, preserve or resume optimal functioning in their community. Its aims are to improve exercise capacity and reduce symptoms, control risk factors (smoking, blood pressure, lipids, diabetes, weight, inactivity), reduce further cardiac events, hospital readmissions and deaths, support psychological well-being and help the patient return to work and normal life.
b) Phases (four-phase model):
Phase I - acute (inpatient) phase, from the first days after a myocardial infarction or cardiac surgery until discharge: education about the condition and risk factors, breathing exercises, passive then active range of motion of the limbs, sitting out of bed, self-care activities, short supervised walks progressing in distance and stair climbing before discharge. Activity starts at about 1-2 METs and progresses to about 3-4 METs; the heart rate should not rise by more than about 20 beats/min above rest, and the session stops with angina, breathlessness, arrhythmia or a fall in blood pressure.
Phase II - convalescent (early outpatient) phase, starting 1-3 weeks after discharge for about 6-12 weeks: supervised, often ECG-monitored, exercise about three times a week - warm-up, aerobic exercise (walking, cycling) at about 40-80% of heart-rate reserve or RPE 11-14, light resistance training, cool-down - after an exercise test; plus education, diet, smoking cessation and stress management.
Phase III - training (intermediate, community) phase: less supervision, progressive aerobic and resistance training in a community or home programme, with continued risk-factor control and return to work.
Phase IV - maintenance phase: lifelong independent exercise (at least 150 minutes of moderate activity a week) and a healthy lifestyle, with periodic review.
In every phase the programme is individualised, includes psychosocial support and medicines adherence, and is stopped or modified if warning signs appear."""),
    saq(2, T, """Write a short note on clubfoot deformity.
a) Describe the deformities. (2 marks)
b) Explain the management process and the sequence of corrections. (3 marks)""",
        [("a) Congenital talipes equinovarus (CTEV): CAVE - midfoot Cavus (high arch, plantarflexed first ray), forefoot Adductus, hindfoot Varus (inversion of the heel/ subtalar joint), ankle Equinus; with medial rotation of the foot under the talus, small foot and thin calf; often bilateral, boys more often", 2),
         ("b) Ponseti method started in the first weeks: gentle manipulation and weekly long-leg plaster casts (about 5-7); sequence - cavus first (supinate the forefoot/ lift the first metatarsal to line up forefoot and hindfoot), then adductus and varus together (abduct the foot around the head of the talus with counter-pressure on its lateral side; never pronate or press on the calcaneus), equinus last (percutaneous Achilles tenotomy in most children, then a cast for 3 weeks); then foot abduction brace (boots and bar, 60-70 degrees external rotation) 23 hours a day for 3 months, then at night and naps until 4-5 years; parent education, follow-up for relapse (repeat casting, tibialis anterior transfer); Pirani score to monitor", 3)],
        """a) Clubfoot (congenital talipes equinovarus, CTEV) is a congenital deformity of the foot. The components are remembered as CAVE: midfoot Cavus (a high medial arch with the forefoot pronated relative to the hindfoot and the first metatarsal plantarflexed); forefoot Adductus (the forefoot turned in); hindfoot Varus (the heel inverted at the subtalar joint); and ankle Equinus (plantarflexion). The whole foot is rotated medially under the talus, and the foot is small and the calf thin. It is often bilateral and is about twice as common in boys.
b) Management (Ponseti method, the standard of care), started as soon as possible after birth: the foot is gently manipulated and held in a long-leg plaster cast, changed every week (usually 5-7 casts). The sequence of correction is: (1) cavus first - the forefoot is supinated (the first metatarsal lifted) to line it up with the hindfoot; (2) adductus and varus together - the foot is gradually abducted around the head of the talus, with the thumb giving counter-pressure on the lateral side of the talar head; the heel varus corrects as the foot abducts (the foot must never be pronated, and the calcaneus must not be pushed); (3) equinus last - when the foot abducts about 60-70 degrees, residual equinus is corrected, usually by a percutaneous Achilles tenotomy followed by a cast for about 3 weeks. Maintenance: a foot abduction brace (boots on a bar, the affected foot at 60-70 degrees of external rotation) is worn 23 hours a day for 3 months, then at night and during naps until 4-5 years of age, because relapse is common without it. The physiotherapist educates and supports the parents, checks brace use and skin, and monitors the foot with the Pirani score; relapses are treated by repeat casting and, in older children, tibialis anterior tendon transfer."""),
    saq(3, T, """For therapeutic exercises to be effective, specific parameters must be followed sequentially. Write a short note on the sequence of (I) flexibility and range of motion; (II) strength and muscle endurance; and (III) proprioception, coordination and agility.
a) Explain each stage of the sequence in brief. (1 mark)
b) Give the rationale for this sequence. (3 marks)
c) State what will indicate that the patient can move to the next stage. (1 mark)""",
        [("a) I - restore pain-free range and tissue extensibility (stretching, joint mobilisation, ROM exercises); II - restore strength and endurance (isometric, then isotonic/ concentric-eccentric, progressive resistance, closed and open chain); III - restore neuromuscular control (balance, joint position sense, coordination, then speed, agility and sport/ work-specific drills)", 1),
         ("b) Rationale: strength is gained only in the range that is trained - full ROM first prevents compensation and abnormal movement; adequate strength and endurance are needed to control and protect the joint (dynamic stability) before fast, unstable, high-load proprioceptive and agility tasks; it follows tissue healing (protect, then load, then return to function) and motor learning (simple to complex, slow to fast, stable to unstable); reduces re-injury risk", 3),
         ("c) Criteria to progress: full or functional pain-free ROM with no increase in pain or swelling after exercise before strengthening; strength about 70-80% (later 90%) of the other side with good endurance and control before agility/ sport drills; able to do the current level without pain, effusion or compensation", 1)],
        """a) The three stages: (I) Flexibility and range of motion - restoring pain-free joint range and soft-tissue extensibility with stretching, joint mobilisation and active-assisted and active range of motion exercises. (II) Strength and muscle endurance - rebuilding muscle strength and endurance, starting with isometric exercise and progressing to isotonic (concentric and eccentric), progressive resistance and closed- and open-chain exercises, with more repetitions for endurance. (III) Proprioception, coordination and agility - restoring neuromuscular control: balance and joint position sense exercises (wobble board, single-leg stance), coordination, then faster, multi-directional agility, plyometric and sport- or work-specific drills.
b) Rationale: (1) strength develops mainly in the range in which a muscle is trained, so full range must be regained first, otherwise the patient strengthens in a limited range and compensates with abnormal movement; (2) a muscle must have enough strength and endurance to control and protect the joint (dynamic stability) before the patient performs fast, unstable and high-load proprioceptive and agility tasks - attempting these too early risks re-injury; (3) the sequence follows tissue healing - protection and controlled motion while tissue is repairing, progressive loading during remodelling, then return to function; (4) it follows the principles of motor learning and progression - simple to complex, slow to fast, stable to unstable, single-plane to multi-plane - so that each stage builds on the one before.
c) Moving on: the patient progresses when the goals of the current stage are met without adverse effects - full or functional, pain-free range of motion with no increase in pain or swelling after exercise before strengthening; strength of about 70-80% of the other side (and good endurance and movement quality) before agility and sport-specific drills; and, finally, symmetrical strength (about 90%) and good functional test results (e.g. hop tests) before return to sport or full work."""),
    saq(4, T, """Write a short note on the phases of tissue healing.
a) Describe the phases of tissue healing. (2 marks)
b) Mention two electrotherapy modalities you would use in each phase of healing and give the rationale for each. (3 marks)""",
        [("a) Inflammatory phase (immediately to about day 5-7: haemostasis, vasodilatation, exudate, neutrophils then macrophages; pain, swelling, redness, heat, loss of function); proliferative/ repair phase (about day 3 to 3-6 weeks: fibroblasts, type III collagen, angiogenesis, granulation tissue, wound contraction, epithelialisation); remodelling/ maturation phase (about week 3 to 12 months or more: type III replaced by type I collagen, cross-linking, fibres aligned along stress lines, tensile strength increases)", 2),
         ("b) Inflammatory: TENS (pain relief - gate control), pulsed low-intensity (non-thermal) ultrasound or pulsed shortwave/ PEMF (speeds the inflammatory phase - mast cell degranulation, cell membrane effects), cryotherapy (reduces pain, metabolism, secondary injury, swelling); proliferative: pulsed ultrasound (stimulates fibroblasts, collagen synthesis, angiogenesis), low-level laser (photobiostimulation), electrical stimulation e.g. high-voltage pulsed current for wounds, interferential for pain and swelling; remodelling: continuous (thermal) ultrasound or shortwave diathermy (increase collagen extensibility before stretching), NMES (strengthening), superficial heat", 3)],
        """a) Tissue healing has three overlapping phases:
1. Inflammatory phase (from injury to about 5-7 days): bleeding is controlled by vasoconstriction and a platelet plug and clot (haemostasis); then vasodilatation and increased permeability give exudate and swelling; neutrophils and then macrophages remove debris and release growth factors. Clinically there is pain, swelling, redness, heat and loss of function.
2. Proliferative (repair) phase (from about day 3 to 3-6 weeks): fibroblasts lay down type III collagen, new capillaries form (angiogenesis), granulation tissue fills the defect, myofibroblasts contract the wound and epithelium covers it. The new tissue is weak and easily damaged.
3. Remodelling (maturation) phase (from about week 3 up to 12 months or more): type III collagen is replaced by stronger type I collagen, cross-links form and the fibres line up along the lines of stress, so tensile strength increases with controlled loading.
b) Electrotherapy in each phase:
Inflammatory phase - (1) TENS: relieves pain through the gate control mechanism and endogenous opioids, so the patient can move gently; (2) pulsed, low-intensity (non-thermal) ultrasound or pulsed shortwave/ pulsed electromagnetic field: non-thermal effects (cavitation, acoustic streaming, mast cell degranulation) speed up the inflammatory phase so repair starts sooner. (Cryotherapy may be added to reduce pain, metabolism and swelling.)
Proliferative phase - (1) pulsed ultrasound: stimulates fibroblast activity, collagen synthesis and angiogenesis; (2) low-level laser therapy or electrical stimulation (e.g. high-voltage pulsed current for wounds; interferential for pain and oedema): promotes cell activity, circulation and tissue repair.
Remodelling phase - (1) continuous (thermal) ultrasound or shortwave diathermy: heats deep collagen tissue to increase its extensibility, so stretching and mobilisation can lengthen scar and capsule; (2) neuromuscular electrical stimulation: re-educates and strengthens muscle as loading increases (superficial heat may also be used before exercise)."""),
]

C1 = """Case I
A 35-year-old male patient is admitted in the National Referral Hospital with complaints of left-sided weakness for 3 days. He was referred from Sarpang district hospital. He was recently diagnosed with hypertension and has a habit of smoking and taking alcohol. There is no significant medical and surgical history. The Magnetic Resonance Imaging (MRI) finding showed an ischaemic infarct in the right capsulo-ganglionic region. Other investigations - electrocardiogram (ECG) and echocardiogram (ECHO) - were unremarkable, and blood tests showed raised liver function tests (LFT).
On neurological examination the GCS was 15/15, with left-sided weakness, dysphagia and slurred speech, without any signs of inattention or cognitive disorder. The rehabilitation assessment showed the following: NIHSS of 8/42, modified Rankin Scale 4, MoCA 30/30 and modified Barthel Index 55/100. The BBS was 38/56, Trunk Control Test 25/25 and FMA 2/36 for the UE and 26/28 for the LL. Rehabilitation was started with physiotherapy and occupational therapy on the 4th day, one hour per session for four days, until the patient was discharged from hospital with a plan for rehabilitation to be continued at Phuentsholing hospital, where his daughter lives."""
C2 = """Case II
A 60-year-old female presents with a history of a left rib fracture 8 weeks ago while she was sleeping. She reports a history of osteoporosis as well as insulin-dependent diabetes. Her side no longer hurts, yet she complains of a diffuse aching left shoulder pain by day, which also wakes her up at night, especially when she rolls onto the shoulder. When asked, she reports that she is unable to sleep on her left side. Pain is vaguely reported over the area of the deltoid muscle. Dressing and grooming have become nearly impossible because of the pain. There is no complaint of pain in the neck, upper back, elbow or hand. She complains that she can no longer unbuckle her brassiere from behind and has a lot of difficulty in tightening the kera (belt), though she can perform most functional activities with her right dominant upper extremity.
Observation: her left arm is held close against her body in shoulder internal rotation, adduction and elbow flexion. When asked to elevate her left shoulder, she hikes the shoulder upward approximately 40 degrees. Slight muscle wasting is observed over the bellies of the rotator cuff musculature.
Palpation: point tenderness over the bicipital groove.
Active and passive movements: an empty end feel is appreciated. Specific ranges are difficult to measure because of the gross limitation of left shoulder movement in virtually all ranges. Approximate ranges: external rotation (ER) 45 degrees, abduction 80 degrees and internal rotation (IR) 70 degrees.
Joint play: anterior and inferior glides are particularly limited, as is lateral distraction. The scapulothoracic joint feels partially bound: retraction and protraction are grossly limited to one half of their normal range compared with the other scapula.
Resistive testing: the left shoulder is painful at end range but not at mid-range. Sensation: normal. Reflexes: normal.
Arthrogram of the left shoulder: reduced volume of the glenohumeral joint capsule, with an inapparent axillary fold and biceps brachii sheath."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. Provide and define the medical diagnosis for the above patient, and give the findings that support it. (1 + 2 + 1)", 4,
       [("Diagnosis: acute ischaemic stroke - right capsulo-ganglionic (internal capsule/ basal ganglia, deep subcortical, probably lacunar/ small-vessel) infarct with left hemiparesis, dysarthria and dysphagia", 1),
        ("Definition: stroke (WHO) - rapidly developing clinical signs of focal (or global) disturbance of cerebral function lasting more than 24 hours or leading to death, with no apparent cause other than vascular; ischaemic = caused by occlusion of a cerebral artery, giving infarction of brain tissue", 2),
        ("Supporting findings: sudden left-sided weakness, slurred speech, dysphagia; MRI infarct in the right capsulo-ganglionic region; risk factors - hypertension, smoking, alcohol; normal GCS and cognition (subcortical, not cortical)", 1)],
       """Diagnosis: acute ischaemic stroke (cerebral infarction) in the right capsulo-ganglionic region (the internal capsule and basal ganglia), giving a left hemiparesis with dysarthria and dysphagia; the deep, subcortical site in a young hypertensive smoker suggests small-vessel (lacunar-type) disease of the lenticulostriate arteries, branches of the middle cerebral artery.
Definition: a stroke is defined by WHO as rapidly developing clinical signs of focal (or global) disturbance of cerebral function, lasting more than 24 hours or leading to death, with no apparent cause other than of vascular origin. An ischaemic stroke is caused by blockage of a cerebral artery (thrombosis or embolism), so the brain tissue it supplies is deprived of blood and dies (infarction).
Supporting findings: sudden onset of left-sided weakness three days ago with slurred speech and difficulty swallowing; the MRI shows an ischaemic infarct in the right capsulo-ganglionic region (the opposite side to the weakness); vascular risk factors (new hypertension, smoking, alcohol); and a normal GCS, MoCA 30/30 and no inattention, showing that the cortex is spared."""),
    it("2. Mention four modifiable and four non-modifiable risk factors of stroke. (2 + 2)", 4,
       [("Modifiable (any four): hypertension (most important), smoking, alcohol excess, diabetes, dyslipidaemia, atrial fibrillation/ heart disease, physical inactivity, obesity, unhealthy diet (high salt), stress/ depression, oral contraceptives, drug abuse", 2),
        ("Non-modifiable (any four): age (risk doubles each decade after 55), male sex (women at older ages), family history/ genetics, ethnicity, previous stroke or TIA, low birth weight", 2)],
       """Modifiable risk factors: (1) hypertension - the most important (as in this patient); (2) smoking (this patient); (3) excess alcohol (this patient); (4) diabetes mellitus; also dyslipidaemia, atrial fibrillation and other heart disease, physical inactivity, obesity, unhealthy diet high in salt, stress and depression.
Non-modifiable risk factors: (1) increasing age - the risk roughly doubles every decade after 55; (2) male sex (women have more strokes at older ages); (3) family history/ genetic factors; (4) previous stroke or transient ischaemic attack; also ethnicity and low birth weight."""),
    it("3. Correlate the region of the brain affected and the clinical symptoms shown by the patient.", 5,
       [("Right internal capsule, posterior limb: corticospinal fibres (densely packed) - a small lesion gives contralateral (left) hemiparesis of arm and leg; arm more affected (FMA UE 2) than leg", 2),
        ("Genu: corticobulbar fibres - UMN weakness of the face, tongue, palate and pharynx: dysarthria (slurred speech) and dysphagia", 1.5),
        ("Basal ganglia (lentiform nucleus, caudate) involvement - tone and motor control; no cortical signs: GCS 15, MoCA 30/30, no inattention/ neglect or aphasia because the cortex is spared; no sensory loss reported (thalamocortical fibres spared) - pure motor/ dysarthria picture of a subcortical (lacunar) stroke", 1.5)],
       """The lesion is in the right capsulo-ganglionic region - the internal capsule and the basal ganglia (lentiform nucleus and caudate), supplied by the lenticulostriate branches of the middle cerebral artery.
Motor weakness: the posterior limb of the internal capsule carries the corticospinal fibres to the opposite side of the body. Because the fibres are packed tightly, even a small infarct gives a dense contralateral (left) hemiparesis of the face, arm and leg; here the arm is much more affected (FMA UE 2) than the leg (FMA LL 26/28).
Dysarthria and dysphagia: the genu of the internal capsule carries the corticobulbar fibres to the cranial nerve nuclei; damage gives upper motor neuron weakness of the lower face, tongue, palate and pharynx - slurred speech and difficulty swallowing.
Basal ganglia: involvement of the lentiform nucleus and caudate can alter tone and motor planning and contribute to poor control of movement.
What is absent: the cortex is spared, so consciousness (GCS 15), cognition (MoCA 30/30) and language are normal and there is no inattention or neglect; no sensory loss is reported, so the thalamocortical (sensory) fibres are largely spared. This is the typical picture of a subcortical (lacunar-type) pure motor stroke with dysarthria."""),
    it("4. Differentiate between the clinical presentation of thrombotic, embolic and haemorrhagic stroke. (2 + 2 + 2)", 6,
       [("Thrombotic: atherosclerotic thrombus on a narrowed artery; gradual or stepwise onset over hours/ days, often during sleep or on waking; often preceded by TIAs; consciousness usually preserved; older patients with risk factors; lacunar (small vessel) or large artery", 2),
        ("Embolic: embolus from the heart (atrial fibrillation, valve disease, recent MI) or a proximal artery; sudden onset, deficit maximal at once, often during activity; cortical signs (aphasia, neglect, hemianopia); may involve several territories; may improve quickly or become haemorrhagic", 2),
        ("Haemorrhagic: intracerebral (hypertensive) or subarachnoid (aneurysm); sudden onset during activity, severe headache, vomiting, raised BP, early decrease in consciousness, neck stiffness (SAH), seizures; deficit may progress over minutes-hours; CT shows blood", 2)],
       """Thrombotic stroke: a thrombus forms on an atherosclerotic plaque in a cerebral artery (large artery) or a small penetrating artery (lacunar). The onset is gradual or stepwise over hours or days, often during sleep or noticed on waking; it is often preceded by transient ischaemic attacks; consciousness is usually preserved and headache is mild or absent; patients are usually older with risk factors such as hypertension, diabetes and smoking.
Embolic stroke: an embolus from the heart (atrial fibrillation, valve disease, recent myocardial infarction, endocarditis) or from a proximal artery (carotid plaque) blocks a cerebral artery. The onset is sudden, with the deficit maximal at once, often during activity; cortical signs (aphasia, neglect, hemianopia) are common; infarcts may be in more than one vascular territory; the deficit may improve rapidly as the embolus breaks up, or the infarct may become haemorrhagic.
Haemorrhagic stroke: bleeding into the brain (intracerebral haemorrhage, usually from hypertension) or into the subarachnoid space (ruptured aneurysm, arteriovenous malformation). The onset is sudden, usually during activity or exertion, with severe headache ('the worst ever' in subarachnoid haemorrhage), vomiting, very high blood pressure, early reduction in consciousness, neck stiffness and sometimes seizures; the deficit may worsen over minutes to hours as the haematoma grows; a CT scan shows blood."""),
    it("5. Explain the terms lacunar infarct and TIA in stroke. (1 + 1)", 2,
       [("Lacunar infarct: small (below about 15 mm) deep infarct from occlusion of a single penetrating artery (lipohyalinosis from hypertension, diabetes) in the basal ganglia, internal capsule, thalamus or pons; classic lacunar syndromes - pure motor, pure sensory, sensorimotor, ataxic hemiparesis, dysarthria-clumsy hand; no cortical signs", 1),
        ("TIA: a transient episode of neurological dysfunction caused by focal brain, spinal cord or retinal ischaemia without acute infarction (symptoms usually resolve within an hour; classically within 24 hours); a warning sign of stroke - urgent assessment (ABCD2) and prevention", 1)],
       """Lacunar infarct: a small (less than about 15 mm) deep infarct caused by occlusion of a single small penetrating artery (e.g. lenticulostriate), usually due to lipohyalinosis from long-standing hypertension or diabetes. Lacunes occur in the basal ganglia, internal capsule, thalamus and pons and give classic lacunar syndromes - pure motor stroke, pure sensory stroke, sensorimotor stroke, ataxic hemiparesis and dysarthria-clumsy hand - without cortical signs such as aphasia or neglect.
TIA (transient ischaemic attack): a brief episode of neurological dysfunction (e.g. weakness, speech disturbance, loss of vision in one eye) caused by focal ischaemia of the brain, spinal cord or retina, without acute infarction on imaging. Symptoms usually last minutes and resolve within an hour (the older definition allowed up to 24 hours). A TIA is a warning: the risk of stroke is high in the following days, so the patient needs urgent assessment (e.g. ABCD2 score) and secondary prevention."""),
    it("6. Explain the anatomy of the internal capsule with the help of a diagram.", 5,
       [("Definition and position: compact band of projection fibres (white matter) between the caudate nucleus and thalamus medially and the lentiform nucleus laterally; continues above as corona radiata and below as the cerebral peduncle (crus cerebri); V-shaped (open laterally) in horizontal section", 1),
        ("Parts and contents: anterior limb (between caudate head and lentiform: frontopontine fibres, anterior thalamic radiation); genu (corticobulbar fibres); posterior limb (between thalamus and lentiform: corticospinal fibres - arm, trunk, leg from front to back; superior thalamic (somatosensory) radiation); retrolenticular part (optic radiation, parietopontine); sublenticular part (auditory radiation, temporopontine)", 2),
        ("Blood supply: lenticulostriate branches of the middle cerebral artery (most), recurrent artery of Heubner (anterior cerebral) to the anterior limb/ genu, anterior choroidal artery to the lower posterior limb and retrolenticular part; clinical importance - small lesion gives dense contralateral hemiplegia", 1),
        ("Labelled diagram: horizontal section showing caudate, thalamus, lentiform (putamen, globus pallidus), the V-shaped capsule with anterior limb, genu, posterior limb, retro- and sublenticular parts and the fibres in each", 1)],
       """The internal capsule is a compact band of projection fibres (white matter) that carries fibres between the cerebral cortex and the brainstem and spinal cord. It lies between the caudate nucleus and thalamus medially and the lentiform nucleus (putamen and globus pallidus) laterally. Above, its fibres fan out as the corona radiata; below, they continue as the crus cerebri of the midbrain.
In a horizontal section it is V-shaped, with the angle (genu) pointing medially. Its parts and main fibres are:
- Anterior limb (between the head of the caudate nucleus and the lentiform nucleus): frontopontine fibres and the anterior thalamic radiation (to the prefrontal cortex).
- Genu: corticobulbar (corticonuclear) fibres to the motor nuclei of the cranial nerves.
- Posterior limb (between the thalamus and the lentiform nucleus): corticospinal fibres, arranged from front to back for the upper limb, trunk and lower limb; corticorubral fibres; and the superior thalamic radiation carrying sensation from the thalamus to the postcentral gyrus.
- Retrolenticular part (behind the lentiform nucleus): the optic radiation and parietopontine and occipitopontine fibres.
- Sublenticular part (below the lentiform nucleus): the auditory radiation and temporopontine fibres.
Blood supply: mostly the lenticulostriate branches of the middle cerebral artery; the recurrent artery of Heubner (from the anterior cerebral artery) supplies the lower anterior limb and genu, and the anterior choroidal artery the lower posterior limb and retrolenticular part.
Clinical importance: because the fibres are packed tightly, a small infarct or haemorrhage here causes a dense contralateral hemiplegia, with facial and bulbar weakness and sometimes hemisensory loss and hemianopia.
Diagram: a horizontal section of the cerebral hemisphere showing the caudate nucleus and thalamus medially, the lentiform nucleus laterally and the V-shaped internal capsule between them, labelled anterior limb, genu, posterior limb, retrolenticular and sublenticular parts, with the fibre tracts listed in each part."""),
    it("7. List three significant impairments of the patient.", 3,
       [("Any three, each with evidence from the case: (1) left hemiparesis/ motor impairment, worse in the arm (FMA UE 2 - severe, LL 26/28); (2) impaired balance with fall risk (BBS 38/56 - below 45); (3) dysphagia (swallowing impairment - aspiration risk); (4) dysarthria (slurred speech); also reduced independence in ADL (MBI 55/100 - an activity limitation)", 3)],
       """Three significant impairments: (1) left hemiparesis - impaired voluntary motor control and strength, much worse in the upper limb (FMA 2 for the arm) than the lower limb (26/28); (2) impaired balance - Berg Balance Scale 38/56, below the cut-off of about 45, so he is at risk of falls; (3) dysphagia - difficulty swallowing, with a risk of aspiration and poor nutrition. Dysarthria (slurred speech) is another impairment. These impairments lead to activity limitation, shown by the modified Barthel Index of 55/100 (moderate dependence in daily activities)."""),
    it("8. What is the NIHSS (National Institutes of Health Stroke Scale) used for? Explain its use in stroke management. (1 + 1)", 2,
       [("What it is: a standardised 11-item (15 sub-item) clinician scale of stroke severity, 0-42 (level of consciousness, gaze, visual fields, facial palsy, arm and leg motor, limb ataxia, sensation, language, dysarthria, extinction/ inattention); 1-4 minor, 5-15 moderate (this patient 8), 16-20 moderately severe, 21-42 severe", 1),
        ("Use: quick objective measure of severity at admission (including decisions on thrombolysis/ thrombectomy), monitoring improvement or deterioration, predicting outcome and planning rehabilitation and discharge, communication between staff and research", 1)],
       """The NIHSS is a standardised, quick clinical scale that measures the severity of the neurological deficit after a stroke. It has 11 items (15 with sub-items): level of consciousness, best gaze, visual fields, facial palsy, motor arm and leg (each side), limb ataxia, sensation, language, dysarthria, and extinction and inattention, giving a total of 0-42. A score of 1-4 is a minor stroke, 5-15 moderate (this patient scores 8), 16-20 moderate to severe and 21-42 severe.
Use in stroke management: it gives an objective baseline measure of severity on admission and helps decide on acute treatment such as thrombolysis or thrombectomy; repeated scoring shows improvement or deterioration (e.g. extension of the infarct); it helps to predict outcome and plan rehabilitation and discharge; and it gives staff and researchers a common language."""),
    it("9. The mRS score mentioned is 4/6. What is the level of disability in this patient?", 3,
       [("mRS 4 = moderately severe disability", 1),
        ("Meaning: unable to walk without assistance and unable to attend to own bodily needs (toileting, bathing, dressing) without assistance; needs help but not constant care (5 = severe, bedridden, constant nursing care)", 1),
        ("Relates to this patient: needs a carer/ family member (daughter) for ADL and mobility; consistent with MBI 55/100 and BBS 38/56; goal - move to mRS 3 or less (walking independently) with rehabilitation", 1)],
       """A modified Rankin Scale (mRS) score of 4 means moderately severe disability: the patient is unable to walk without assistance and unable to attend to his own bodily needs (toileting, washing, dressing) without assistance, although he does not need constant nursing care (score 5 = severe disability, bedridden and incontinent, needing constant care; 6 = death).
For this patient it means he needs physical help from a carer (his daughter) for walking and daily self-care, which agrees with his modified Barthel Index of 55/100 (moderate dependence) and Berg score of 38/56 (fall risk). The rehabilitation goal is to reduce dependence - for example to mRS 3 (needs some help but walks without assistance) or better."""),
    it("10. If the trunk control test measured 53/100, how can you improve it?", 3,
       [("Interpretation: TCT tests rolling to the weak and strong side, sitting balance and lying to sitting (0/12/25 each); 53/100 = poor trunk control, a predictor of poor balance and walking", 1),
        ("Interventions: task-oriented trunk training - rolling to both sides, supine-to-sit practice, sitting balance with weight shifts and reaching beyond arm's length in all directions, selective trunk flexion/ extension/ rotation, pelvic tilts and bridging, core stabilisation, sitting on a gym (Swiss) ball/ unstable surface, sit-to-stand; mirror/ visual feedback, NMES if needed; progress from supported to unsupported, stable to unstable; dose - daily, repeated practice; transfer to standing balance and gait", 2)],
       """The Trunk Control Test has four items - rolling to the weak side, rolling to the strong side, balance in sitting and moving from lying to sitting - each scored 0, 12 or 25, for a total of 100. A score of 53/100 shows poor trunk control, which predicts poor balance, walking and ADL outcome, so trunk training is a priority.
To improve it: (1) practise the test tasks themselves - rolling to both sides and lying to sitting, with less help over time; (2) sitting balance training - weight shifts forwards, backwards and sideways, reaching beyond arm's length in all directions, lifting the legs, sitting without back support and then on a gym (Swiss) ball or other unstable surface; (3) selective trunk exercises - pelvic tilts, bridging, trunk flexion, extension, lateral flexion and rotation, core stabilisation; (4) sit-to-stand practice and early standing; (5) use a mirror or therapist feedback, and electrical stimulation of the trunk muscles if needed. Training is task-oriented, repeated daily with a high number of repetitions, and progressed from supported to unsupported and from stable to unstable surfaces, then carried over into standing balance and walking."""),
    it("11. Explain the Brunnstrom stages of motor recovery and the physiotherapy interventions during each stage. What stage of recovery is this patient in? Justify your answer. (6 + 2)", 8,
       [("Stage 1: flaccidity, no voluntary movement - positioning, PROM, shoulder protection/ support, sensory stimulation (tapping, brushing, quick ice), facilitation, bed mobility. Stage 2: synergies begin as associated reactions, spasticity starts - use associated reactions and reflexes (tonic neck, Raimiste), facilitate synergies, weight bearing, anti-spastic positioning", 2),
        ("Stage 3: voluntary control of synergies, spasticity peaks - voluntary practice of synergies, reduce spasticity (prolonged stretch, weight bearing), begin combining synergy components, functional use (e.g. hand to mouth). Stage 4: some movements out of synergy (hand behind back, arm forward to 90 degrees with elbow straight, pronation-supination with elbow at 90 degrees), spasticity declines - break up synergies, isolated movements, task practice", 2),
        ("Stage 5: more complex movement combinations independent of synergies (arm to side 90 degrees, overhead, pronation-supination with elbow extended) - strengthening, speed, functional and fine tasks. Stage 6: isolated joint movements, near-normal coordination, spasticity minimal - coordination, speed, endurance, fine motor and community tasks (stage 7 normal function)", 2),
        ("This patient: upper limb stage I-II (FMA UE 2 - almost no voluntary movement, flaccid or early synergy) and hand stage I; lower limb stage V-VI (FMA LL 26/28 - near-normal selective control); so overall early recovery in the arm with good leg recovery - justification from FMA scores and day of onset (1 week)", 2)],
       """Brunnstrom described the stages of motor recovery after stroke as movement passing from flaccidity, through synergies and spasticity, to isolated control:
Stage 1 - flaccidity; no voluntary movement and no reflexes. Interventions: correct positioning in bed and chair, passive range of motion, support and protection of the shoulder (prevent subluxation), sensory stimulation (tapping, brushing, quick stretch, quick ice) and facilitation of muscle activity, bed mobility training.
Stage 2 - basic limb synergies (flexor and extensor) appear as associated reactions; spasticity begins. Interventions: use associated reactions and reflexes (tonic neck and labyrinthine reflexes, Raimiste's phenomenon, homolateral limb synkinesis) to bring out movement, facilitate synergy patterns, weight bearing through the limb, positioning against spasticity.
Stage 3 - the patient gains voluntary control of the synergies; spasticity is at its peak. Interventions: voluntary practice of synergy movements, reduce spasticity (sustained stretch, weight bearing, rhythmic rotation), start combining components of the two synergies and use the synergy for function (e.g. hand to mouth).
Stage 4 - some movements out of synergy (hand behind the back, arm forward to 90 degrees with the elbow straight, pronation and supination with the elbow at 90 degrees); spasticity begins to decline. Interventions: break up synergies, practise isolated movements and functional tasks, active reaching, grasp and release.
Stage 5 - more difficult movement combinations independent of the synergies (arm out to the side to 90 degrees, arm overhead, pronation-supination with the elbow straight); spasticity continues to decline. Interventions: strengthening, speed, functional and fine motor tasks, balance and gait training.
Stage 6 - isolated joint movements with near-normal coordination; spasticity minimal. Interventions: coordination, speed and endurance training, fine motor and community activities. (A stage 7 - normal function - is sometimes added.)
This patient: in the upper limb he is in stage I-II (FMA UE 2 shows almost no voluntary movement - flaccid or only beginning synergy), and the hand is probably stage I; in the lower limb he is in stage V-VI (FMA LL 26/28 shows near-normal selective movement). So the arm is in early recovery while the leg has recovered well, one week after onset."""),
    it("12. Mention three assistive products this patient needs, and why.", 3,
       [("Any three with a reason: walking aid - quad (tripod) stick or hemi-walker (BBS 38/56, fall risk, mRS 4); wheelchair for longer distances/ community; arm sling or shoulder support/ lap tray (flaccid arm - prevent subluxation and pain); resting hand/ wrist-hand splint (prevent contracture and oedema); adapted eating utensils/ plate guard (one-handed eating; with dysphagia advice, thickened fluids); shower chair, grab bars, raised toilet seat (safe self-care)", 3)],
       """(1) A walking aid such as a quadripod (four-point) stick or hemi-walker: his Berg score of 38/56 and mRS 4 show a high fall risk and that he cannot walk without help; the aid widens the base of support and allows safer walking. (A wheelchair may also be needed for longer distances.)
(2) An arm sling or shoulder support (or a lap tray on the wheelchair): the left arm is almost flaccid (FMA 2), so the shoulder needs support to prevent subluxation and hemiplegic shoulder pain.
(3) A resting hand or wrist-hand splint: to keep the wrist and fingers in a functional position and prevent contracture and oedema while the hand has no active movement.
Other suitable products: adapted cutlery and a plate guard for one-handed eating, a shower chair, grab bars and a raised toilet seat for safe self-care at home."""),
    it("13. Mention four major Brodmann areas of the brain.", 2,
       [("Any four (0.5 each): area 4 - primary motor cortex (precentral gyrus); areas 3, 1, 2 - primary somatosensory cortex (postcentral gyrus); area 17 - primary visual cortex; areas 41, 42 - primary auditory cortex; areas 44, 45 - Broca's motor speech area; area 22 (posterior) - Wernicke's area; area 6 - premotor and supplementary motor cortex; area 8 - frontal eye field", 2)],
       """Four major Brodmann areas: (1) area 4 - primary motor cortex in the precentral gyrus; (2) areas 3, 1 and 2 - primary somatosensory cortex in the postcentral gyrus; (3) area 17 - primary visual cortex in the occipital lobe; (4) areas 41 and 42 - primary auditory cortex in the superior temporal gyrus. Others: areas 44 and 45 - Broca's motor speech area; area 22 - Wernicke's area; area 6 - premotor and supplementary motor cortex; area 8 - frontal eye field."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. What disorder is most likely affecting this patient?", 1,
       [("Adhesive capsulitis (frozen shoulder) of the left shoulder", 1)],
       """Adhesive capsulitis (frozen shoulder) of the left glenohumeral joint: painful, global restriction of both active and passive movement (capsular pattern, external rotation most limited), night pain, limited joint play and an arthrogram showing a reduced capsular volume with loss of the axillary fold, in a 60-year-old diabetic woman."""),
    it("2. How is this disorder classified? In which category does this woman fall, and why? (1 + 1 + 2)", 4,
       [("Classification: primary (idiopathic) - no cause found; secondary - systemic (diabetes, thyroid disease), extrinsic (cause outside the shoulder: trauma/ fracture elsewhere, cardiopulmonary disease, cervical disc, stroke, Parkinson's, immobilisation), intrinsic (shoulder pathology: rotator cuff, biceps tendinopathy, calcific tendinitis, AC arthritis)", 1),
        ("Category: secondary adhesive capsulitis - systemic type (with an extrinsic contribution)", 1),
        ("Why: insulin-dependent diabetes (strong association, 2-4 times the risk, more severe and resistant); followed a left rib fracture with pain and reduced use of the arm (extrinsic trigger, immobilisation); bicipital groove tenderness may reflect an intrinsic component", 2)],
       """Classification (Zuckerman): primary (idiopathic) adhesive capsulitis has no known cause; secondary adhesive capsulitis is associated with another condition and is divided into (a) systemic - diabetes mellitus, thyroid disease and other metabolic conditions; (b) extrinsic - a cause outside the shoulder, such as trauma or fracture elsewhere, cardiopulmonary disease, cervical disc disease, stroke, Parkinson's disease or immobilisation of the arm; and (c) intrinsic - shoulder pathology such as rotator cuff tendinopathy or tear, biceps tendinopathy, calcific tendinitis or acromioclavicular arthritis.
This woman has secondary adhesive capsulitis, mainly of the systemic type: she has insulin-dependent diabetes, which raises the risk 2-4 times and gives a more severe and longer-lasting condition. There is also an extrinsic trigger: the left rib fracture 8 weeks ago, with pain and reduced use of the left arm, preceded the shoulder symptoms. (The tenderness over the bicipital groove may show some intrinsic involvement of the biceps tendon.)"""),
    it("3. List the anatomical structures that form the shoulder joint and its peri-articular structures.", 4,
       [("Joint: glenohumeral joint - ball-and-socket synovial joint between the head of the humerus and the glenoid cavity of the scapula, deepened by the glenoid labrum; fibrous capsule (lax inferiorly - axillary fold/ recess) lined by synovial membrane; shoulder complex also includes the acromioclavicular, sternoclavicular and scapulothoracic joints", 2),
        ("Peri-articular: glenohumeral ligaments (superior, middle, inferior), coracohumeral ligament, transverse humeral ligament, coracoacromial ligament/ arch; rotator cuff (supraspinatus, infraspinatus, teres minor, subscapularis); long head of biceps tendon in the bicipital groove (with its synovial sheath) and long head of triceps; subacromial-subdeltoid bursa, subscapular bursa; deltoid; rotator interval", 2)],
       """The shoulder (glenohumeral) joint is a synovial ball-and-socket joint between the head of the humerus and the shallow glenoid cavity of the scapula, which is deepened by the fibrocartilaginous glenoid labrum. A loose fibrous capsule, lined by synovial membrane, surrounds the joint; it is lax inferiorly, forming the axillary fold (recess) that allows elevation. The shoulder complex also includes the acromioclavicular, sternoclavicular and scapulothoracic articulations.
Peri-articular structures: the superior, middle and inferior glenohumeral ligaments (thickenings of the capsule); the coracohumeral ligament and the rotator interval; the transverse humeral ligament over the bicipital groove; the coracoacromial ligament forming, with the acromion and coracoid, the coracoacromial arch; the rotator cuff muscles and tendons - supraspinatus, infraspinatus, teres minor and subscapularis - blending with the capsule; the long head of biceps tendon running through the joint and the bicipital groove in its synovial sheath, and the long head of triceps; the subacromial-subdeltoid bursa and the subscapular bursa (which communicates with the joint); and the overlying deltoid muscle."""),
    it("4. Infer from the case above the epidemiological characteristics of this disorder.", 4,
       [("Age 40-65 years (she is 60); rare below 40", 1),
        ("Female sex more often affected (she is a woman)", 1),
        ("Diabetes mellitus - prevalence about 10-20% in diabetics (2-4 times the general population of about 2-5%), often bilateral and more severe; also thyroid disease", 1),
        ("Non-dominant arm more often affected (her left; she is right-dominant); follows trauma/ fracture, surgery or immobilisation (rib fracture, reduced use); about one in five later affects the other shoulder", 1)],
       """From the case: (1) age - adhesive capsulitis mainly affects people aged 40-65 years, and this patient is 60; (2) sex - it is more common in women; (3) diabetes - it is strongly associated with diabetes mellitus: about 10-20% of people with diabetes develop it, compared with about 2-5% of the general population, and in diabetics it is more often bilateral, more severe and slower to recover (thyroid disease is another association); (4) side and triggers - the non-dominant arm is more often affected (her left; she is right-dominant), and it often follows trauma, fracture, surgery or a period of reduced use or immobilisation of the arm, as after her rib fracture. Osteoporosis is not a recognised cause, but reflects her age and sex."""),
    it("5. Explain in brief the distinct stages of this disorder. What stage of the disorder is this patient in? (6 + 1)", 7,
       [("Stage 1 - painful/ freezing stage (about 2-9 months): gradual onset of diffuse shoulder pain, worse at night and lying on the side, pain at end range, progressive loss of movement (ER first), synovitis (Hannafin stage 1 'pre-adhesive' 0-3 months: pain, little loss of motion)", 2),
        ("Stage 2 - frozen/ adhesive stage (about 4-12 months): pain lessens (mainly at end range), marked stiffness in a capsular pattern (ER > abduction > IR), muscle wasting, reverse scapulohumeral rhythm, function very limited; capsular fibrosis and contraction", 2),
        ("Stage 3 - thawing/ resolution stage (about 5-26 months or more): gradual return of movement, little pain; recovery may be incomplete; total course 1-3 years", 2),
        ("This patient: painful freezing stage (Reeves stage 1/ Hannafin stage 2 'freezing') - 8 weeks' history, constant aching and night pain, empty (pain-limited) end feel, progressive loss of motion", 1)],
       """Adhesive capsulitis passes through three clinical stages (Reeves; Hannafin describes four):
1. Painful (freezing) stage - about 2-9 months: gradual onset of diffuse, aching shoulder pain, worse at night and when lying on the affected side; pain at the end of range; progressive loss of movement, external rotation first. Pathologically there is synovitis with early capsular fibrosis (Hannafin stage 1 'pre-adhesive', 0-3 months, with pain but little loss of motion; stage 2 'freezing', 3-9 months).
2. Frozen (adhesive) stage - about 4-12 months: pain lessens and is felt mainly at the end of range, but stiffness is marked, in a capsular pattern (external rotation most limited, then abduction, then internal rotation); muscle wasting and a reversed scapulohumeral rhythm (shoulder hiking) appear and daily activities are very limited. The capsule is fibrosed and contracted (Hannafin stage 3).
3. Thawing (resolution) stage - about 5-26 months or more: movement gradually returns and pain is minimal; recovery may be incomplete, especially in diabetics (Hannafin stage 4). The whole course usually takes 1-3 years.
This patient is in the painful 'freezing' stage (Reeves stage 1, Hannafin stage 2): the history is only 8 weeks, pain is constant with night pain and inability to lie on the side, the end feel is empty (limited by pain rather than a firm capsular stop) and movement is being lost."""),
    it("6. List the signs and symptoms of the disorder from the case above.", 4,
       [("Symptoms: diffuse aching shoulder pain over the deltoid area by day; night pain, woken when rolling onto the shoulder, cannot sleep on the left side; difficulty dressing and grooming, reaching behind the back (bra), tightening the kera", 2),
        ("Signs: arm held in IR, adduction and elbow flexion; shoulder hiking on elevation; slight wasting of the rotator cuff; tender bicipital groove; global loss of active and passive motion (ER 45, abduction 80, IR 70), empty end feel; limited anterior and inferior glides and lateral distraction; scapular movement half normal; pain at end-range resisted testing; normal sensation and reflexes; arthrogram - reduced capsular volume, loss of axillary fold", 2)],
       """Symptoms: diffuse aching pain in the left shoulder, felt over the deltoid area during the day; night pain - she is woken when she rolls onto the shoulder and cannot sleep on her left side; dressing and grooming have become nearly impossible; she cannot unbuckle her brassiere behind her back (loss of internal rotation and extension) and has difficulty tightening her kera.
Signs: the arm is held close to the body in internal rotation, adduction and elbow flexion (a protective posture); she hikes the shoulder about 40 degrees when trying to elevate the arm (reversed scapulohumeral rhythm); slight wasting of the rotator cuff muscles; point tenderness over the bicipital groove; gross loss of both active and passive movement in nearly all directions (ER about 45 degrees, abduction 80, IR 70) with an empty end feel; limited anterior and inferior glides and lateral distraction; scapular retraction and protraction limited to half the normal range; pain at the end of range on resisted testing but not in mid-range (the muscles themselves are not the source); normal sensation and reflexes; and an arthrogram showing a small-volume capsule with loss of the axillary fold and the biceps sheath."""),
    it("7. Why would this woman demonstrate a reverse scapulothoracic rhythm of movement?", 2,
       [("Normal scapulohumeral rhythm: about 2:1 glenohumeral to scapulothoracic movement during elevation (120 + 60 degrees)", 0.5),
        ("In her case the glenohumeral capsule is contracted (limited inferior glide, loss of axillary fold) and painful, so the humerus cannot move on the glenoid; she lifts the arm mainly by elevating and upwardly rotating the scapula (shoulder hiking with upper trapezius/ levator scapulae) - the scapula moves first and more than the humerus, i.e. the rhythm is reversed; weak, wasted rotator cuff cannot depress and stabilise the head", 1.5)],
       """In normal elevation of the arm the glenohumeral joint and the scapula move together in a ratio of about 2:1 (about 120 degrees at the glenohumeral joint and 60 degrees of scapular upward rotation) - the scapulohumeral rhythm. In this patient the glenohumeral capsule is contracted and thickened (the arthrogram shows a small capsule with loss of the axillary fold, and the inferior glide is limited), and movement is painful, so the humeral head cannot glide and roll on the glenoid. To lift the arm she has to move the whole shoulder girdle: the scapula elevates and upwardly rotates early and more than the humerus (she 'hikes' the shoulder with the upper trapezius and levator scapulae). The scapula moves first and most, so the normal rhythm is reversed. Weakness and wasting of the rotator cuff, which normally depresses and stabilises the humeral head, add to this."""),
    it("8. List six differential diagnoses of this case.", 3,
       [("Any six (0.5 each): rotator cuff tendinopathy or tear; subacromial impingement/ bursitis; calcific tendinitis; bicipital tendinopathy; glenohumeral osteoarthritis; posterior shoulder dislocation (missed); fracture of the proximal humerus (osteoporosis) or avascular necrosis; cervical radiculopathy (C5-C6); referred pain - cardiac (angina), diaphragmatic/ pleural (after rib fracture), Pancoast (lung apex) tumour; malignancy/ bone metastasis; polymyalgia rheumatica; complex regional pain syndrome", 3)],
       """Six differential diagnoses: (1) rotator cuff tendinopathy or tear (pain on resisted movement, but passive range is preserved); (2) subacromial impingement or subacromial bursitis; (3) calcific tendinitis; (4) bicipital tendinopathy (she has bicipital groove tenderness); (5) glenohumeral osteoarthritis (crepitus, X-ray changes); (6) a missed posterior shoulder dislocation (loss of external rotation - check X-ray); also a fracture of the proximal humerus or avascular necrosis in an osteoporotic woman, cervical radiculopathy (C5-C6), referred pain from the heart, diaphragm or pleura (after the rib fracture) or a Pancoast tumour, bone metastasis, polymyalgia rheumatica and complex regional pain syndrome."""),
    it("9. Describe in brief how you will rule out pathologies of the neck and cervical spine.", 2,
       [("History: no neck pain, no arm pain below the elbow, no paraesthesia, no symptoms with neck movement or coughing; pain is with shoulder movement", 0.5),
        ("Examination: active cervical ROM with overpressure and quadrant test (do not reproduce shoulder pain); Spurling (foraminal compression) and distraction tests; upper limb neurodynamic tests (ULTT); neurological screen - dermatomes, myotomes (C5-T1), reflexes (biceps, brachioradialis, triceps) - normal here; palpation of the cervical spine; if doubt, cervical imaging", 1.5)],
       """History: she has no neck or upper back pain, no pain below the elbow, no pins and needles or numbness, and the pain is related to shoulder movement and lying on the shoulder, not to neck movement, coughing or sneezing.
Examination: active cervical movements with overpressure and the quadrant test - if they do not reproduce her shoulder pain, the neck is an unlikely source; Spurling's (foraminal compression) test and the cervical distraction test for nerve root irritation; upper limb neurodynamic (tension) tests; a full neurological screen - dermatomes, myotomes (C5-T1) and reflexes (biceps, brachioradialis, triceps), which are normal here; palpation of the cervical spine. Shoulder pain that is reproduced by passive shoulder movement in a capsular pattern, with a normal neck examination, confirms a local shoulder problem. Cervical imaging is needed only if doubt remains."""),
    it("10. List the manual therapies, electrotherapy modalities and analgesics that you would use to alleviate the pain in this patient. (2 + 2 + 2)", 6,
       [("Manual therapy: Maitland glenohumeral mobilisation grades I-II for pain (painful stage), later III-IV for stiffness - inferior, anterior and posterior glides, lateral distraction; Mulligan mobilisation with movement; scapulothoracic mobilisation; soft-tissue massage/ myofascial release of the deltoid, pectorals and upper trapezius; gentle low-load stretching within pain (osteoporosis - gentle force)", 2),
        ("Electrotherapy: TENS (conventional, high frequency) or interferential therapy for pain; superficial heat (hot packs) before exercise; ultrasound (pulsed for pain, continuous for tissue extensibility); cryotherapy after treatment; check sensation and skin (diabetes)", 2),
        ("Analgesics (prescribed by the doctor): paracetamol; NSAIDs (e.g. ibuprofen, diclofenac, topical NSAID) with caution in diabetes (kidneys); intra-articular corticosteroid injection (raises blood glucose - monitor in diabetes) or hydrodilatation; short course of oral steroid only with caution; occasionally weak opioid or nerve block (suprascapular) at night", 2)],
       """Manual therapy: in the painful stage, gentle Maitland glenohumeral mobilisations grades I-II (small amplitude, within pain) to relieve pain, progressing to grades III-IV (to the end of available range) for stiffness as pain settles - inferior, anterior and posterior glides and lateral distraction, which are limited here; Mulligan mobilisation with movement; scapulothoracic mobilisation (retraction, protraction, upward rotation); soft-tissue techniques (massage, myofascial release) for the deltoid, pectoral and upper trapezius muscles; and gentle, low-load stretching within pain. Forces are kept gentle because of her osteoporosis.
Electrotherapy: TENS (conventional high-frequency) or interferential therapy for pain relief; superficial moist heat (hot packs) before exercise to relax muscles; ultrasound (pulsed for pain, continuous for tissue extensibility); cryotherapy after treatment if pain increases. Because she is diabetic, skin sensation and skin condition are checked before heat or electrical modalities.
Analgesics (prescribed by the doctor): paracetamol as the first line; an NSAID (e.g. ibuprofen or diclofenac, or a topical NSAID) for a short course, with caution because diabetes affects the kidneys; an intra-articular corticosteroid injection (or hydrodilatation) gives good short-term pain relief in the painful stage, but blood glucose must be monitored after it; a short course of oral steroids is used only with caution in diabetes; a suprascapular nerve block may be used for severe night pain."""),
    it("11. As shown by the arthrogram and the limited joint play, the capsule and surrounding structures have become tight. Choose the best electro-modality to increase tissue extensibility. Describe the method of administration of the chosen modality for this patient, and give the dosage parameters. (1 + 5)", 6,
       [("Choice: continuous (thermal) therapeutic ultrasound at 1 MHz - deep heating of the glenohumeral capsule (pulsed shortwave/ shortwave diathermy acceptable as an alternative for a larger area)", 1),
        ("Before: explain, consent, check contraindications/ precautions (diabetes - test thermal sensation and skin; no malignancy, infection, DVT, implants over the area), thermal sensation test", 1),
        ("Method: position sitting or supine with the arm supported and placed in as much abduction/ external rotation as tolerated to expose the anterior and inferior capsule (axilla), coupling gel, transducer kept moving slowly over an area about twice the ERA, perpendicular to the skin; treat anterior, inferior (axillary) and posterior capsule", 2),
        ("Dosage: frequency 1 MHz, continuous mode (100% duty cycle), intensity about 1.5-2.0 W/cm2, about 8-10 minutes per area to raise tissue temperature 3-4 degrees C; 3 times a week; then stretch/ mobilise (grade III-IV glides) within the stretching window of about 3-5 minutes while the tissue is warm; monitor for burning or pain", 2)],
       """Choice: continuous (thermal) therapeutic ultrasound at 1 MHz, which heats deep collagen-rich tissue such as the glenohumeral capsule and increases its extensibility. (Pulsed or continuous shortwave diathermy, which heats a larger volume and cools more slowly, is an acceptable alternative.)
Preparation: explain the treatment and obtain consent; check for contraindications and precautions - because she is diabetic, test thermal sensation and inspect the skin; exclude malignancy, infection, deep vein thrombosis and metal implants in the area; check the machine.
Method of administration: the patient sits or lies supine with the arm supported, placed in as much abduction and external rotation as she can tolerate so that the anterior and inferior (axillary) capsule is accessible. Coupling gel is applied, and the transducer head is kept in full contact, perpendicular to the skin, and moved slowly and continuously over an area about twice the effective radiating area (ERA) - over the anterior capsule, the axillary (inferior) capsule and the posterior capsule in turn.
Dosage parameters: frequency 1 MHz (depth about 2.5-5 cm); continuous mode (100% duty cycle); intensity about 1.5-2.0 W/cm2; about 8-10 minutes for each treatment area (to raise the tissue temperature by about 3-4 degrees C, a vigorous heating dose); three times a week. Immediately afterwards, while the tissue is still warm (the 'stretching window' of about 3-5 minutes), apply grade III-IV inferior, anterior and posterior glides and sustained stretches. Stop if she reports burning or deep aching pain (periosteal pain)."""),
    it("12. List three simple exercise programmes that you would advise this patient to perform at home on her own.", 3,
       [("Any three, with how to do them: pendulum (Codman) exercises - lean forward, let the arm hang and swing in small circles/ to and fro; table slides or wall walking (finger ladder) for flexion and abduction; stick (wand/ T-bar) assisted external rotation and flexion with the good arm; towel stretch behind the back for internal rotation; cross-body (horizontal adduction) stretch; scapular retraction/ setting; done several times a day, pain-free or mild discomfort, 10 repetitions", 3)],
       """(1) Pendulum (Codman) exercises: she leans forward supported on a table with the good arm, lets the left arm hang relaxed and swings it gently forwards and backwards, side to side and in small circles for 1-2 minutes - relieves pain and gently distracts the joint.
(2) Wand (stick) exercises: holding a stick in both hands, the right arm pushes the left arm into external rotation (elbow at the side) and into flexion overhead, holding each stretch for 20-30 seconds; table slides or wall (finger-ladder) walking for flexion and abduction are similar.
(3) Towel stretch for internal rotation: a towel held behind the back, the right hand above pulls the left hand up the back - helps with fastening the brassiere and tightening the kera.
Also suitable: cross-body stretch and scapular setting (shoulder blades back and down). Each exercise is done for about 10 repetitions, several times a day, to mild discomfort but not sharp pain."""),
    it("13. List the functions of the rotator cuff muscles. Give the position in which you would place the patient to strengthen each rotator cuff muscle against gravity.", 4,
       [("Functions: supraspinatus - initiates and assists abduction, compresses the humeral head; infraspinatus and teres minor - external rotation, posterior stability, depress the head; subscapularis - internal rotation, anterior stability; together - dynamic stability, keep the humeral head centred in the glenoid, force couple with deltoid (prevent upward migration)", 2),
        ("Positions against gravity: supraspinatus - sitting/ standing, abduction or scaption (thumb up, 0-90 degrees); infraspinatus and teres minor - side-lying on the right (unaffected) side, elbow at 90 degrees with a towel at the side, rotate the forearm upward (ER) (or prone, shoulder 90 degrees abduction); subscapularis - supine with the shoulder abducted (as tolerated) and elbow at 90 degrees, rotate from ER toward IR against gravity (side-lying on the affected side avoided because of pain)", 2)],
       """Functions of the rotator cuff: supraspinatus initiates and assists abduction and compresses the humeral head into the glenoid; infraspinatus and teres minor externally rotate the humerus, give posterior stability and help depress the humeral head; subscapularis internally rotates the humerus and gives anterior stability. Together they hold the humeral head centred in the glenoid (dynamic stability) and form a force couple with the deltoid, preventing the head from riding upward during elevation.
Positions for strengthening against gravity: supraspinatus - sitting or standing, raising the arm in abduction or in the scapular plane (scaption) with the thumb up, from 0 to 90 degrees within the pain-free range; infraspinatus and teres minor - side-lying on the right (unaffected) side with a small towel under the left elbow at 90 degrees, rotating the forearm upward into external rotation (or prone with the shoulder abducted to 90 degrees, rotating the forearm upward); subscapularis - supine with the shoulder abducted as far as tolerated and the elbow at 90 degrees, rotating the forearm from external rotation up toward internal rotation against gravity (side-lying on the left, affected side is avoided because she cannot lie on it)."""),
])
PATTERN = STANDARD
