"""ME Technical Paper III (Subject Specialisation Paper), Physiotherapy, BCSE 2022 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2025 Physiotherapy paper (the latest), so it is ADDED to the pattern.
Repeats (already in the bank; recorded as 2022 appearances, not loaded again and not padded):
- MCQ 16 (burning, swollen, blue arm = reflex sympathetic dystrophy), MCQ 25 (Osgood-Schlatter; 2023 says 17-year-old,
  2022 says 12-year-old) and MCQ 26 (ultrasound parameters for deep heating) = 2023 MCQs 18, 9 and 5. So Part I has 27 MCQs.
- Short answer 4 (biopsychosocial model of pain) = 2023 short answer 4. So Part II has 3 short answers.
- Case I Q3 (What is ACBT? Elaborate it, 5 marks) = 2024 Case II Q10 (Explain ACBT, 5 marks). To keep Case I at 50
  marks, Q1 is re-marked 10 -> 12 and the plan of care (printed Q7) 5 -> 8.
Re-layout notes: Case I is printed with questions 1-9 then 14-18 (no 10-13; marks still total 50); renumbered 1-13 here.
Case II's 21 small questions are kept as printed (marks unchanged, total 50).
Case II as printed: the opening line says 'right sciatica' but the rest of the case (history, signs, tests) describes the
left leg - kept as printed and explained in the model answers; 'touch her ties' and 'she amidst' corrected to 'toes' and
'admits'; 'Traub's area' (Case I) is Traube's space. Case II reports brisk knee jerks and unsustained left ankle clonus
alongside an S1 root picture (kept as printed; expert to review). 'Brudzinski test' is a meningeal/ dural sign; the model
answer explains it as a dural tension sign.
Replaced by new MCQs (marked new): 5 ('decreased stamina' and 'cannot do endurance activities' overlap - no single best
answer), 8 (weight-bearing treadmill or leg press both defensible for bone density), 9 (acute traumatic versus chronic
exertional compartment syndrome - two options defensible), 15 (normal peak ankle plantarflexion in gait quoted as 15-20
degrees - sources differ), 17 (parallel bar height: 15 to 30 degrees elbow flexion quoted - sources differ), 19
(screw-home: lateral tibial rotation over the last 10, 20 or 30 degrees - sources differ), 21 and 22 (several options
reasonable), 27 (best first step for a 12-month-old with Down syndrome - several reasonable), 28 (wording flawed:
'uppermost level of self-actualisation'; self-actualisation itself is the top level).
MCQ tidy-up: 3 ('1/2' written as 'half').
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Physiotherapy): BCSE 2022, batch 1"
GROUP_TAG = "physio2022"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "physiotherapy"
ADDS_TO_PAPER = True  # 2025 is the latest Physiotherapy paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2022 Main Examination, Technical Paper III, Physiotherapy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Physiotherapy"

MCQ = r"""[
{
"n": 1,
"stem": "If a magnetic resonance image (MRI) correctly identifies 95% of patients as positive for anterior cruciate ligament tears, then the MRI is:",
"opts": [
"Sensitive",
"Specific",
"Significant",
"Stable"
]
},
{
"n": 2,
"stem": "A physiotherapist is examining a patient who is recovering from a motor vehicle accident that injured the left forearm. The patient appears to have damaged the posterior interosseous nerve. Which of the following motions will be MOST impaired?",
"opts": [
"Wrist radial deviation",
"Wrist ulnar deviation",
"Wrist extension",
"MCP extension"
]
},
{
"n": 3,
"stem": "A patient receiving physiotherapy interventions for a recent shoulder injury demonstrates a 2+/5 manual muscle test for shoulder flexion. Which of the following BEST describes the amount of motion this patient can perform?",
"opts": [
"The patient is able to complete more than 1⁄2 of the available range of motion against gravity.",
"The patient is able to complete less than 1⁄2 of the available range of motion against gravity.",
"The patient is able to complete the available range of motion with gravity eliminated.",
"The patient is able to complete less than 1⁄2 of the available range of motion with gravity eliminated."
]
},
{
"n": 4,
"stem": "A 59-year-old male patient is being evaluated for left shoulder pain. The patient reports that his shoulder pain is closely associated with activity, including stress at work. The patient reports that at worst, the pain radiates into his neck, and he feels shortness of breath which subsides with rest. What would the MOST appropriate intervention be?",
"opts": [
"Begin passive range of motion exercises within the pain free range of motion.",
"Postpone treatment and refer the patient to his physician for further evaluation.",
"Apply modalities to the shoulder and instruct the patient on activity modification.",
"Begin the patient with rotator cuff exercises within the pain reduced range of motion and instruct the patient on activity modification."
]
},
{
"n": 5,
"stem": "A geriatric patient with “walking” pneumonia and a history of recent falls is receiving physiotherapy interventions for general strengthening. What part of this person’s treatment is affected MOST by his lung condition?",
"opts": [
"Decreased stamina/tolerance of activity",
"Inability to participate in endurance type activities",
"Diminished tidal volumes",
"Lower oxygen saturation with moderate activity"
]
},
{
"n": 6,
"stem": "After sustaining a traumatic brain injury, a patient presents to physical therapy with symptoms consistent with damage to the amygdala, hippocampus, and thalamic nuclei. Which of the following symptoms will MOST likely be present in this individual?",
"opts": [
"Impaired fine motor skills, including ataxia",
"Disrupted vision, hearing, and sensation to the face/tongue",
"Hemiparesis, with the upper extremity more affected than the lower extremity",
"Lack of behavior control and memory difficulties"
]
},
{
"n": 7,
"stem": "A physiotherapist is evaluating a patient with pain that radiates throughout his lower extremities. The patient has significant foot drop while ambulating and complains of numbness and tingling extending from the great toe up to the knee along the anterior leg. What is the MOST likely pathology underlying these symptoms?",
"opts": [
"Sciatic nerve entrapment",
"Deep peroneal nerve inflammation",
"Tibial nerve entrapment",
"L5 nerve root entrapment"
]
},
{
"n": 8,
"stem": "When treating a geriatric patient with osteoporosis, which of the following will be MOST important to include in a treatment plan to improve bone density?",
"opts": [
"Treadmill with high incline",
"Lumbar flexion resistance training",
"Seated rowing machine",
"Leg press resistance training"
]
},
{
"n": 9,
"stem": "Which of the following BEST describes the symptoms of anterior compartment syndrome of the lower leg?",
"opts": [
"Exercised-induced shin pain",
"Night pain associated with homoplastic osteoma",
"Acute anterior pain and paresthesia secondary to trauma",
"Exertional pain directly on the tibia secondary to stress fracture"
]
},
{
"n": 10,
"stem": "While evaluating a patient with a suspected Morton’s neuroma, which of the following differential diagnoses will be MOST important to rule out before continuing with treatment?",
"opts": [
"Calcaneal bone spur",
"Tarsal tunnel syndrome",
"Anterior talofibular ligament sprain",
"Achilles tendon paratenonitis"
]
},
{
"n": 11,
"stem": "A patient is being evaluated after a knee injury, and the examiner chooses to use the Reverse Pivot-Shift Test? Which of the following structures is BEST tested with this special test?",
"opts": [
"Anterior Cruciate Ligament",
"Posterior Cruciate Ligament",
"Medial Collateral Ligament",
"Lateral Collateral Ligament"
]
},
{
"n": 12,
"stem": "According to the American Red Cross, what is the appropriate ratio of chest compressions to rescue breaths for infants during single rescuer cardiopulmonary resuscitation (CPR)?",
"opts": [
"15 compressions: 2 breaths",
"20 compressions: 2 breaths",
"25 compressions: 2 breaths",
"30 compressions: 2 breaths"
]
},
{
"n": 13,
"stem": "Which one of the following cervical spine joints is primarily responsible for the flexion and extension of the cranium that occurs when a person is nodding “yes”?",
"opts": [
"Atlanto-occipital joint",
"Atlanto-axial joint",
"C2-3 zygapophyseal joint",
"C3-4 zygapophyseal joint"
]
},
{
"n": 14,
"stem": "In the daily SOAP note documentation of a physical therapy treatment session, which of the following categories will contain the patient’s complaints?",
"opts": [
"Subjective",
"Objective",
"Assessment",
"Plan"
]
},
{
"n": 15,
"stem": "A patient is having difficulty with heel cord tightness while walking. During ambulation, what is the normal range of motion for ankle plantar flexion?",
"opts": [
"0-5 degrees",
"0-10 degrees",
"0-15 degrees",
"0-20 degrees"
]
},
{
"n": 16,
"stem": "A 40-year-old female patient receiving treatment in the therapy gym begins to have a great increase in pain in her left arm which she describes as an “intense burning.” The arm also swells, turns slightly blue, and is extremely sensitive. The pain does not subside, despite several days’ rest. Which of the following is the MOST likely source of the pain?",
"opts": [
"Myocardial infarction",
"Systemic Lupus Erythematosus",
"Rheumatoid arthritis",
"Reflex sympathetic dystrophy"
]
},
{
"n": 17,
"stem": "When using the parallel bars for gait training, what is the appropriate adjustment of height that will optimize stability and security for the patient?",
"opts": [
"A height that allows for elbow flexion of approximately 0 degrees.",
"A height that allows for elbow flexion of approximately 10 degrees.",
"A height that allows for elbow flexion of approximately 15 degrees.",
"A height that allows for elbow flexion of approximately 20 degrees."
]
},
{
"n": 18,
"stem": "A patient is being examined for elbow/wrist pain which has been worsening for the last few weeks. The patient reports that he is losing strength in his thumb and is unable to perform a “tip to tip pinch grip” with the involved hand. Which of the following conditions is MOST likely present?",
"opts": [
"Anterior interosseous nerve syndrome",
"Carpal tunnel syndrome",
"De Quervain’s disease",
"Ulnar impaction syndrome"
]
},
{
"n": 19,
"stem": "A patient is having difficulty achieving full knee extension after arthroscopic surgery. The patient appears to have difficulty with the “screw-home” mechanism. Which of the following BEST describes the action of the screw-home mechanism?",
"opts": [
"The tibial plateau rotates medially during the final 10 degrees of extension.",
"The tibial plateau rotates medially during the final 20 degrees of extension.",
"The tibial plateau rotates laterally during the final 10 degrees of extension.",
"The tibial plateau rotates laterally during the final 20 degrees of extension."
]
},
{
"n": 20,
"stem": "A 79-year-old patient is receiving physical therapy for weakness and difficulty walking. Which of the following test results would BEST indicate that the patient is at a significant fall risk?",
"opts": [
"Tinetti Performance Oriented Mobility Assessment Score = 24",
"Timed Up and Go test = 21 seconds",
"Berg Balance Scale = 45",
"6 Minute Walk Test = 530 meters"
]
},
{
"n": 21,
"stem": "A patient with type II diabetes is coming to the physical therapy clinic for treatment after a total knee replacement. Which of the following will be most important when treating this individual with therapeutic exercise?",
"opts": [
"Include activities for large muscle groups to improve glucose absorption.",
"Encourage the patient to eat more than 1⁄2 hour before the therapy session.",
"Add appropriate exercises as tolerated, focusing on knee extension.",
"Instruct the individual to bring small snacks to eat throughout the session."
]
},
{
"n": 22,
"stem": "A patient with a body mass index of 34.9 is being treated for generalized weakness and difficulty walking. Which of the following will be MOST important when creating a therapeutic exercise routine for this patient?",
"opts": [
"Use recumbent and low impact drills to minimize jarring forces.",
"Monitor heart rate and blood pressure throughout treatment.",
"Add both strength and endurance activities to promote weight loss.",
"Instruct the patient to maintain a Borg RPE less than 13 during endurance activities."
]
},
{
"n": 23,
"stem": "A physiotherapist is performing a treadmill exercise stress test using the Bruce protocol. During stage 3 of the test, the P wave increases in height and the S-T segment begins to become significantly upsloping. What is the MOST appropriate course of action?",
"opts": [
"Stop the test and refer the patient to a physician.",
"Lower the stage back to stage 2 and monitor for improved electrocardiographic indicators.",
"Continue with the test without any modification, monitoring for symptoms of cardiac distress.",
"Discontinue the test, and monitor the patient’s vital signs for 10 minutes."
]
},
{
"n": 24,
"stem": "A patient is receiving cardiac rehab and has a heart rate of 110 during moderate intensity exercise. The patient reports a 16 on the Borg RPE scale. Which class of heart medications is MOST likely present?",
"opts": [
"Beta Blockers",
"Angiotensin-Converting Enzyme (ACE) Inhibitors",
"Calcium Channel Blockers",
"Angiotensin II Receptor Blockers"
]
},
{
"n": 25,
"stem": "A 12-year-old male athlete is being evaluated by a physiotherapist. The patient reports pain with running and has a sharp pain over the patellar tendon, particularly on the tibial tubercle. Which of the following disorders is MOST likely present?",
"opts": [
"Legg-Calvé-Perthes’ disease",
"Chondromalacia patellae",
"Osgood-Schlatter disease",
"Pes anserine bursitis"
]
},
{
"n": 26,
"stem": "A physiotherapist chooses to use therapeutic ultrasound for deep heating of the quadriceps muscle. Which set of ultrasound parameters will be MOST effective at increasing the temperature of tissue 3.0 centimeters deep?",
"opts": [
"1.0 MHz, 1.5 W/cm², 50% duty cycle",
"3.0 MHz, 1.5 W/cm², 100% duty cycle",
"1.0 MHz, 1.5 W/cm², 100% duty cycle",
"3.0 MHz, 1.5 W/cm², 50% duty cycle"
]
},
{
"n": 27,
"stem": "A physical therapist is treating a 12-month-old child who has been diagnosed with Down Syndrome. The parents report that the child still has not begun to stand or attempt to walk with help, but is able to sit upright without support. Which of the following will be the BEST initial treatment to help the child begin walking?",
"opts": [
"Begin by working on dynamic sitting balance to encourage core control.",
"Initiate simple weight bearing activities, such as unsupported standing or catching a ball while standing.",
"Place the child prone over a small ball and encourage the patient to use her legs to turn toward the therapist.",
"Practice crawling activities up/down small steps to progress crawling stability in preparation for walking."
]
},
{
"n": 28,
"stem": "According to Maslow’s Hierarchy of Needs, which of the following is the UPPERMOST level of self-actualization?",
"opts": [
"Affiliative needs",
"Physiological needs",
"Esteem needs",
"Psychosocial needs"
]
},
{
"n": 29,
"stem": "Which of the following is the BEST reason for pregnant women to avoid high intensity exercise?",
"opts": [
"Decreased cardiac output",
"Decreased oxygen availability",
"Morphological changes to the abdominal muscles",
"Preferential blood flow to working muscles"
]
},
{
"n": 30,
"stem": "A female patient is having difficulty with stress urinary incontinence and is seeking treatment from a physiotherapist. Which of the following treatment options will be MOST effective at decreasing the bouts of incontinence?",
"opts": [
"Perineal strengthening exercises",
"Limit fluid intake to 300 ml. every 4 hours",
"Instruct the patient to avoid stressful situations",
"Gluteal strengthening exercises"
]
}
]
"""

KEY = {
    1: ("a", "Correctly identifying people who have the condition (true positives) is sensitivity."),
    2: ("d", "The posterior interosseous nerve supplies the finger and thumb extensors; ECRL (radial nerve proper) keeps some wrist extension, so MCP extension is most impaired."),
    3: ("b", "Grade 2+ (poor plus): moves through less than half of the range against gravity."),
    4: ("b", "Shoulder and neck pain with exertion, stress and breathlessness relieved by rest suggests angina: refer to the physician before treatment."),
    6: ("d", "The amygdala, hippocampus and thalamic nuclei (limbic system) control emotion, behaviour and memory."),
    7: ("d", "Foot drop with numbness from the great toe up the anterior leg fits the L5 root (deep peroneal supplies only the first web space)."),
    10: ("b", "Tarsal tunnel syndrome (tibial/ plantar nerve compression) also causes burning and paraesthesia in the forefoot and must be ruled out."),
    11: ("b", "The reverse pivot-shift test detects posterolateral instability from a PCL (and posterolateral corner) injury."),
    12: ("d", "For a single rescuer, infant CPR uses 30 compressions to 2 breaths (15:2 with two rescuers)."),
    13: ("a", "Nodding 'yes' is mainly flexion and extension at the atlanto-occipital joint."),
    14: ("a", "The patient's complaints and history are recorded under Subjective."),
    18: ("a", "The anterior interosseous nerve supplies FPL and FDP to the index; loss of tip-to-tip pinch (OK sign) with no sensory loss."),
    20: ("b", "A Timed Up and Go of 13.5 seconds or more indicates fall risk; 21 seconds is high risk (the other scores are less worrying)."),
    23: ("c", "A taller P wave and upsloping ST segment are normal responses to exercise, so the test continues with monitoring."),
    24: ("a", "A heart rate of only 110 at an RPE of 16 is a blunted response typical of beta blockers."),
    29: ("d", "High-intensity exercise diverts blood to working muscles and away from the uterus and fetus."),
    30: ("a", "Pelvic floor (perineal) muscle training is the first-line, most effective treatment for stress urinary incontinence."),
}
FIX = {
    3: {"opts": ["The patient is able to complete more than half of the available range of motion against gravity.", "The patient is able to complete less than half of the available range of motion against gravity.",
                 "The patient is able to complete the available range of motion with gravity eliminated.", "The patient is able to complete less than half of the available range of motion with gravity eliminated."]},
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "An older patient recovering from pneumonia is walking on the ward. Which finding is the main reason to stop or reduce the exercise?",
            ["A small rise in heart rate", "Oxygen saturation falling below about 88-90%", "A Borg RPE of 11", "Mild sweating"], "b",
            "Desaturation below about 88-90% means the exercise demand exceeds oxygen supply; stop, rest and review oxygen needs."),
    new_mcq(2, T, "Which exercise should generally be AVOIDED in a patient with spinal osteoporosis?",
            ["Walking", "Back extensor strengthening", "Loaded spinal flexion such as sit-ups and toe-touches", "Balance training"], "c",
            "Loaded flexion raises the risk of vertebral compression fractures; extension, walking and balance work are encouraged."),
    new_mcq(3, T, "An early and important sign of acute compartment syndrome after a tibial fracture is",
            ["absent distal pulses as the first sign", "painless swelling of the leg", "bradycardia", "pain out of proportion to the injury, worse on passive stretch of the muscles in the compartment"], "d",
            "Severe pain on passive stretch comes early; loss of pulses is a late sign. It is a surgical emergency (fasciotomy)."),
    new_mcq(4, T, "During normal walking, the knee reaches its maximum flexion of about 60 degrees in",
            ["initial swing", "initial contact", "midstance", "terminal stance"], "a",
            "Peak knee flexion (about 60 degrees) occurs in initial swing to clear the foot."),
    new_mcq(5, T, "When measuring a walking stick or frame for a patient standing upright with arms relaxed by the side, the handgrip should be at the level of the",
            ["elbow joint", "wrist crease (ulnar styloid)", "lower ribs", "knee joint"], "b",
            "Handgrip at the wrist crease (about the greater trochanter) gives about 20-30 degrees of elbow flexion when holding the aid."),
    new_mcq(6, T, "In the open-chain 'screw-home' mechanism, as the knee moves into full extension the tibia",
            ["rotates medially on the femur", "glides posteriorly on the femur", "rotates laterally on the femur", "abducts on the femur"], "c",
            "In terminal open-chain extension the tibia rotates laterally on the femur, locking the knee (popliteus unlocks it)."),
    new_mcq(7, T, "A patient with diabetes who uses insulin becomes shaky, sweaty and confused during an exercise session. The first action is to",
            ["continue the exercise at a lower intensity", "give an extra dose of insulin", "tell the patient to eat a large meal after the session", "stop the exercise and give fast-acting carbohydrate"], "d",
            "These are signs of hypoglycaemia: stop, give 15-20 g fast-acting carbohydrate and recheck blood glucose."),
    new_mcq(8, T, "For an adult with obesity beginning an exercise programme, the preferred initial mode to limit joint loading is",
            ["low-impact activity such as cycling, swimming or brisk walking", "plyometric jumping", "sprint running", "heavy maximal lifting"], "a",
            "Low-impact aerobic exercise protects the joints while increasing energy expenditure; intensity is progressed gradually."),
    new_mcq(9, T, "The main motor feature of infants with Down syndrome that delays milestones such as standing and walking is",
            ["spasticity", "hypotonia with ligamentous laxity", "athetosis", "rigidity"], "b",
            "Low muscle tone and lax ligaments reduce postural control, delaying motor milestones."),
    new_mcq(10, T, "In Maslow's hierarchy of needs, the highest level is",
            ["esteem", "safety", "love and belonging", "self-actualisation"], "d",
            "Maslow's levels from the base: physiological, safety, love/ belonging, esteem and self-actualisation at the top."),
    saq(1, T, """Write a short note on above-knee amputation.
a) Indications. (1 mark)
b) Pathomechanical factors of the common deformities after the amputation. (2 marks)
c) Physiotherapy management. (2 marks)""",
        [("a) Indications: peripheral vascular disease/ diabetes (gangrene), severe trauma, malignant tumour, severe infection, congenital deformity, failed limb salvage", 1),
         ("b) Hip flexion, abduction and external rotation contracture: unopposed flexors (iliopsoas) and abductors (gluteus medius/ minimus, TFL) after loss of adductor and hamstring insertions; sitting/ pillow under stump, lying with stump on pillow", 2),
         ("c) Pre-/ post-operative: positioning (prone lying, no pillow under stump), stump bandaging/ shaping, desensitisation, ROM and strengthening (hip extensors, adductors), bed mobility, transfers, balance, crutch gait; prosthetic training (donning, weight shift, gait); phantom pain care, education", 2)],
        """a) Indications: peripheral vascular disease and diabetes (gangrene, non-healing ulcers) - the commonest; severe trauma (crush injury, uncontrollable bleeding); malignant bone or soft tissue tumours; life-threatening infection (gas gangrene, osteomyelitis); congenital limb deficiency; and failed limb salvage or a useless, painful limb.
b) The common deformity is a flexion, abduction and external rotation contracture of the hip. After a transfemoral amputation the adductors (adductor magnus) and hamstrings lose their distal attachments, while the hip flexors (iliopsoas), abductors (gluteus medius and minimus, TFL) and external rotators remain intact and unopposed, so the stump is pulled into flexion and abduction. Pain, prolonged sitting, lying with a pillow under the stump or between the legs, and a short residual limb (less lever arm for the remaining adductors) make it worse. The contracture makes prosthetic fitting and gait difficult.
c) Physiotherapy: pre-operative assessment, education and strengthening; post-operatively - chest care and circulation exercises, positioning (prone lying 15-30 minutes several times a day, no pillow under the stump, stump kept in adduction and extension), stump bandaging in a figure-of-eight or a shrinker to shape and reduce oedema, desensitisation (tapping, massage), active hip extension and adduction exercises and stretching of the hip flexors and abductors, strengthening of the trunk, upper limbs and the other leg, bed mobility, transfers, balance and crutch walking; then prosthetic training (donning and doffing, weight shifting, gait training, stairs and ramps), skin care, management of phantom limb pain (mirror therapy, TENS) and home and community reintegration."""),
    saq(2, T, "Write a short note on ligament sprain: the clinical features and management of the different grades of ligament sprain, with recent evidence on soft tissue management.",
        [("Grades with clinical features: I - microscopic tear, mild pain/ swelling, no laxity, firm end feel; II - partial tear, moderate pain/ swelling/ bruising, some laxity with end point, loss of function; III - complete rupture, severe swelling, gross laxity with no end point, instability (pain may be less)", 2),
         ("Management by grade: I - short protection, early movement and return; II - protection/ brace, progressive ROM, strengthening, proprioception; III - immobilisation/ bracing or surgical repair/ reconstruction (e.g. ACL), longer rehabilitation", 1.5),
         ("Recent evidence: PEACE & LOVE (Dubois & Esculier 2020) - Protect, Elevate, Avoid anti-inflammatories, Compress, Educate; Load, Optimism, Vascularisation, Exercise; replaces RICE/ PRICE; early functional loading, avoid prolonged ice/ rest", 1.5)],
        """A sprain is an injury to a ligament caused by stretching beyond its normal range (e.g. ankle lateral ligaments in inversion).
Grade I (mild): stretching or microscopic tearing of a few fibres; mild pain, tenderness and swelling, little or no loss of function, no abnormal laxity, firm end feel. Management: brief protection, early weight bearing and movement, return to activity within 1-2 weeks.
Grade II (moderate): partial tear; moderate pain, swelling and bruising, some loss of function, increased laxity but a definite end point. Management: protection (brace, taping, crutches if needed), early protected movement, progressive range-of-motion, strengthening, proprioceptive and balance training, return in about 3-6 weeks.
Grade III (severe): complete rupture; marked swelling and bruising, gross instability with no end point (pain may be less than in grade II), loss of function. Management: immobilisation or a functional brace, or surgical repair or reconstruction for some ligaments (e.g. ACL in active people), followed by a longer, staged rehabilitation programme.
Recent evidence: the PEACE & LOVE approach (Dubois and Esculier, 2020) has replaced RICE/ PRICE. Immediately: Protect (limit painful movement for 1-3 days), Elevate, Avoid anti-inflammatories (and long icing, which may impair healing), Compress, Educate. Afterwards: Load (early, pain-guided mechanical loading), Optimism, Vascularisation (pain-free aerobic exercise) and Exercise (mobility, strength and proprioception). Functional treatment with early loading gives better outcomes than prolonged rest or immobilisation, and exercise therapy with bracing reduces re-injury."""),
    saq(3, T, """Mention five cardiovascular and five respiratory responses to aerobic exercise.
a) Five cardiovascular responses. (2.5 marks)
b) Five respiratory responses. (2.5 marks)""",
        [("a) Any five: increased heart rate, increased stroke volume, increased cardiac output, increased systolic BP (diastolic same or slightly lower), vasodilation in working muscles and redistribution of blood (vasoconstriction in viscera), increased a-vO2 difference, increased venous return, increased coronary blood flow", 2.5),
         ("b) Any five: increased respiratory rate, increased tidal volume, increased minute ventilation, increased oxygen uptake (VO2) and CO2 output, increased pulmonary blood flow/ diffusion and better V/Q matching, recruitment of accessory muscles, oxygen-haemoglobin curve shift to the right (Bohr effect)", 2.5)],
        """a) Cardiovascular responses (acute): 1. heart rate rises roughly in proportion to intensity; 2. stroke volume increases (greater venous return and contractility); 3. cardiac output increases (up to 4-6 times resting); 4. systolic blood pressure rises while diastolic stays the same or falls slightly; 5. blood is redistributed - vasodilation in working muscles and skin, vasoconstriction in the gut and kidneys; also a wider arteriovenous oxygen difference and increased coronary blood flow.
b) Respiratory responses: 1. respiratory rate increases; 2. tidal volume increases; 3. minute ventilation rises (from about 6 to over 100 L/min in hard exercise); 4. oxygen uptake (VO2) and carbon dioxide output increase; 5. pulmonary blood flow and gas diffusion increase with better ventilation-perfusion matching; also accessory muscles are recruited and the oxyhaemoglobin curve shifts to the right (Bohr effect), releasing more oxygen to muscles."""),
]
C1 = """Case I
A 57-year-old woman who underwent exploratory laparotomy after a road traffic accident, having sustained a duodenal injury and multiple rib fractures on the right side, is admitted to the surgical ward. It is her third postoperative day and she has been bedridden since the operation. The charts show that a midline incision was made and the abdominal cavity was approached to repair the duodenum. She is on therapeutic enoxaparin for deep vein thrombosis, and thrombocytopenia was noted. She also has a chest drain. She is unable to expectorate sputum because of incisional pain, says she is feverish, and becomes short of breath without oxygen. On percussion there is dullness over the right lower lobe, with reduced air entry on auscultation. She is on antibiotics after an organism was grown on sputum culture."""
C2 = """Case II
A 40-year-old female physician presents with low back pain, right sciatica, and the following history. During the last 3 of her 4 pregnancies, she experienced left sciatica that resolved, with subsequent mild and occasional low back discomfort. This did not restrict her activities until about 8 months ago, when she had greater pain than usual, which required 9 days of bed rest until symptoms decreased. Several days ago she had a second bout of spontaneous back pain but, as she could not take off work, remained at her job. Pain was aggravated by bending, sitting in a soft chair or straining, and relieved by lying down, sitting in a firm upright chair and walking. After several days the pain eased, but she suddenly developed severe pain radiating from her low back to her left buttock, ischial tuberosity, down the back of her left thigh and leg and the lateral side of her foot. She believes this started when she bent down to pick up a heavy object. When asked, she admits that this area feels numb and tingles at times. Now sitting in any type of chair aggravates the pain, as do sneezing, coughing and walking, in addition to bending and lifting. Back symptoms are relieved considerably by lying supine with her left knee bent and supported by a pillow, although leg symptoms persist.
Observation: a left trunk list is observed in the direction of the sciatica, abolished when she lies down. There is significant flattening of the lumbar spine. No swelling.
Palpation: mild lumbosacral tenderness; no 'step' palpable. The paraspinal muscles feel 'tight' and in spasm.
Range of motion: lateral bending and extension are unremarkable, but forward flexion is markedly restricted and aggravates pain. She says that before the recent symptoms she could touch her toes with ease.
Strength: she walks on tiptoe but cannot maintain the equinus posture on the left because of gastrocnemius weakness. She can walk on her heels and on the lateral but not the medial borders of the left foot. Mild weakness of the left gluteus maximus and hamstrings compared with the right. Left extensor hallucis is normal. There is a suggestion of mild weakness of resisted knee flexion on the left.
Flexibility: the prone bend test for psoas extensibility shows reduced flexibility on the left (a higher, more protruding left buttock). Thomas test positive on both sides.
Pulses: intact.
Girth: the left thigh and calf are 1 cm and 1.5 cm smaller, respectively, than the right.
Sensation: blunting to pinprick over the left heel and lateral border of the foot including the lateral two toes.
Deep tendon reflexes: both knee jerks brisk and equal; both ankle jerks present, the left diminished. The distal medial and lateral hamstring reflexes are diminished on the left. Unsustained clonus of the left ankle. Plantar responses downward.
Special tests: right SLR 70 degrees, left 45 degrees; a few days later the left SLR had improved to 65 degrees. Lasegue positive on the left, not the right. Bowstring sign and Brudzinski test positive on the left. Left heel drop test weakly positive. Squatting normal. Diurnal SLR and crossed-leg sign positive."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("physio2022", 1, T, C1, items=[
    it("1. List the five most common postoperative complications of upper abdominal surgery and briefly describe the physiotherapy management of each.", 12,
       [("Five complications: atelectasis/ reduced lung volumes (hypoxaemia), sputum retention and chest infection/ pneumonia, DVT/ pulmonary embolism, deconditioning/ reduced mobility (pressure sores, muscle weakness), pain-limited breathing/ coughing (and pleural effusion, wound complications)", 5),
        ("Management: deep breathing/ thoracic expansion, incentive spirometry, positioning (upright, side lying), early mobilisation; airway clearance (ACBT, supported huff/ cough with wound support, humidification, suction if needed); DVT - ankle pumps, early ambulation, compression; mobility and strengthening; coordinate pain relief before treatment", 7)],
       "Common complications after upper abdominal surgery: (1) atelectasis and reduced lung volumes (FRC) from pain, splinting of the diaphragm and supine lying, causing hypoxaemia; (2) sputum retention leading to chest infection or pneumonia (as in this patient); (3) deep vein thrombosis and pulmonary embolism; (4) deconditioning from bed rest - muscle weakness, orthostatic intolerance and pressure sores; (5) pain-limited breathing and ineffective cough (also pleural effusion, wound dehiscence and incisional hernia). Physiotherapy: for atelectasis - upright positioning, thoracic expansion and deep breathing exercises with end-inspiratory hold, incentive spirometry and early sitting out and walking; for sputum retention and pneumonia - active cycle of breathing techniques, supported huffing and coughing with a pillow over the wound, positioning to drain the right lower lobe as tolerated, humidification and, if needed, suction; for DVT/PE - ankle pumps and leg exercises, early ambulation and compression as prescribed (here on therapeutic anticoagulation); for deconditioning - early mobilisation, bed exercises, sitting out of bed, progressive walking and pressure care; and for pain - coordinate treatment with analgesia and teach wound support. Monitor SpO2, breathlessness and vital signs throughout."),
    it("2. What are the indications for a chest drain in this type of case?", 2,
       [("Pneumothorax (rib fractures/ lung puncture), haemothorax or haemopneumothorax after chest trauma; also pleural effusion/ empyema, post-thoracic surgery; prophylaxis in ventilated patients with rib fractures", 2)],
       "In a patient with multiple right rib fractures after a road traffic accident, a chest drain is indicated for a traumatic pneumothorax (lung punctured by the fractured ribs, including tension pneumothorax after decompression), haemothorax or haemopneumothorax. Other indications are a large pleural effusion or empyema and, in some centres, prophylaxis in a patient with rib fractures who needs positive pressure ventilation."),
    it("3. Write a brief note on tactile fremitus.", 3,
       [("Definition: palpable vibration transmitted to the chest wall when the patient speaks ('ninety-nine'); method - palms/ ulnar border placed symmetrically, compare sides top to bottom", 1.5),
        ("Interpretation: increased - consolidation (pneumonia); decreased/ absent - pleural effusion, pneumothorax, collapse with blocked bronchus, obesity/ thick chest wall; here likely increased if consolidation, decreased if effusion/ collapse", 1.5)],
       "Tactile (vocal) fremitus is the vibration felt on the chest wall when the patient speaks, as sound is transmitted from the larynx through the airways and lung to the chest wall. Method: place the palms or the ulnar borders of the hands symmetrically on both sides of the chest and ask the patient to say 'ninety-nine' (or 'one, one, one'); compare both sides from top to bottom, front and back. Interpretation: increased fremitus means solid lung conducting sound better - consolidation (pneumonia), as possibly in this patient's right lower lobe; decreased or absent fremitus occurs when air or fluid separates lung from chest wall or the bronchus is blocked - pleural effusion, haemothorax, pneumothorax, collapse with a blocked bronchus - and with a thick chest wall."),
    it("4. When using SOAP notes, what would you look for under observation while assessing this patient?", 3,
       [("General: level of consciousness, distress, posture/ position in bed, colour (cyanosis, pallor), sweating, fever signs", 1),
        ("Respiratory: rate and pattern, use of accessory muscles, chest shape and symmetry of movement (splinting on right), oxygen therapy device and flow, SpO2, cough and sputum (amount, colour)", 1),
        ("Attachments and wounds: chest drain (bubbling, swinging, drainage amount/ colour), midline wound/ dressing, IV lines, catheter, NG tube; legs (calf swelling, redness - DVT), bruising/ bleeding (thrombocytopenia, enoxaparin)", 1)],
       "Under observation (O in SOAP): general appearance - alertness, distress, position in bed and posture, colour (cyanosis, pallor), sweating or flushing from fever; respiratory - rate, depth and pattern of breathing, use of accessory muscles, chest shape and symmetry of movement (reduced movement and splinting on the right), oxygen device and flow rate with the SpO2 reading, cough and the amount and colour of sputum; attachments - chest drain (bubbling, swinging, amount and colour of drainage), midline abdominal wound and dressing, intravenous lines, urinary catheter, nasogastric tube; the legs for swelling, redness or warmth of the calf (DVT); and any bruising or bleeding from the anticoagulant and low platelets. Also note the observation chart: temperature, heart rate and blood pressure."),
    it("5. What is Traube's area?", 2,
       [("Traube's (semilunar) space: area of tympanic percussion note over the gastric fundus in the left lower anterior chest", 1), ("Boundaries: 6th rib above, left costal margin below, anterior/ mid-axillary line laterally (spleen), left lobe of liver medially; dull in splenomegaly, left pleural effusion, full stomach", 1)],
       "Traube's (semilunar) space is an area in the left lower anterior chest where percussion is normally tympanic (resonant) because the air-filled fundus of the stomach lies beneath. It is bounded above by the 6th rib, below by the left costal margin, laterally by the anterior (or mid-) axillary line (spleen) and medially by the left lobe of the liver. Dullness over Traube's space suggests splenomegaly, a left pleural effusion or a full stomach. (The paper writes 'Traub's area'.)"),
    it("6. Design a plan of care for this patient from the first postoperative day.", 8,
       [("Assessment and goals: respiratory status, pain, mobility, drain, anticoagulation and platelets; goals - clear secretions, re-expand right base, prevent complications, restore mobility and independence", 2),
        ("Day 1-2: positioning (high sitting, side lying), deep breathing, incentive spirometry, supported cough/ huff with wound support, ACBT, ankle pumps, bed exercises, sit on edge of bed/ out in chair with drain care, coordinate analgesia", 3),
        ("Day 3 onwards: airway clearance for pneumonia (right lower lobe), progressive ambulation with oxygen and drain precautions, strengthening, upper limb/ shoulder mobility, monitoring SpO2/ vitals; avoid heavy lifting/ straining; discharge - home exercises, walking programme, education", 3)],
       "Assessment: chest (auscultation, SpO2, sputum, chest X-ray), pain, wound and drain, anticoagulation and platelet count, mobility and baseline function. Goals: relieve pain-limited breathing, clear secretions, re-expand the right lower lobe, prevent DVT and other complications, and restore independent mobility. Postoperative day 1: coordinate treatment with analgesia; high sitting and side-lying positions; thoracic expansion and deep breathing with end-inspiratory holds, incentive spirometry hourly; supported huffing and coughing with a pillow over the midline wound; ankle pumps, quadriceps and gluteal setting, leg and arm exercises; sitting on the edge of the bed and out in a chair with the drain kept below chest level. Days 2-3: progress to walking short distances with oxygen as needed, increasing distance and frequency; continue airway clearance (ACBT) several times a day, now focused on the right lower lobe consolidation (positioning left side lying if tolerated), with humidification; shoulder mobility on the side of the rib fractures. Day 4 onwards (after drain removal): progressive walking, stairs, general strengthening and endurance, posture, avoid heavy lifting and straining for 6-8 weeks to protect the wound. Monitor SpO2, heart rate, blood pressure, bleeding and temperature every session. Discharge: home exercise and walking programme, breathing exercises, wound and lifting advice, and follow-up."),
    it("7. As the patient is on an anticoagulant, is it advisable to ambulate her? Why or why not?", 2,
       [("Yes: once therapeutically anticoagulated, early ambulation is safe and recommended - does not increase PE risk, reduces new DVT, improves lung function and recovery", 1),
        ("With precautions: check platelets (thrombocytopenia - bleeding/ falls risk, possible HIT), haemodynamic stability, no active bleeding; avoid trauma; monitor symptoms of PE", 1)],
       "Yes, generally. Once a patient with DVT is on therapeutic anticoagulation (enoxaparin), early ambulation is recommended: evidence shows it does not increase the risk of pulmonary embolism, it reduces leg pain and swelling and the risk of new clots, and it helps lung expansion and secretion clearance, which this patient needs. However, she has thrombocytopenia, so check the platelet count and clearance with the medical team first (low platelets raise bleeding risk and heparin-induced thrombocytopenia must be considered), make sure she is haemodynamically stable with no active bleeding, prevent falls and knocks, and watch for signs of PE (sudden breathlessness, chest pain, tachycardia)."),
    it("8. List a few precautions you would take while ambulating a patient with a chest drain.", 2,
       [("Keep the drain bottle upright and below chest level; never lift above chest; do not clamp routinely (unless instructed)", 1), ("Secure tubing (no kinks, pulling or disconnection), check swinging/ bubbling, carry suction or disconnect only as advised, monitor SpO2/ breathing/ pain; have an assistant", 1)],
       "Keep the drainage bottle upright and below the level of the chest at all times (to prevent backflow), and never lift it above the chest; do not clamp the drain unless the medical team instructs it (clamping a bubbling drain can cause tension pneumothorax); secure the tubing so it is not kinked, pulled or disconnected and check that it is swinging or bubbling as before; if on suction, ask whether it may be disconnected for walking; have an assistant carry the bottle or use a stand; give analgesia beforehand; and monitor SpO2, breathlessness, pain and the wound and drain site during and after walking."),
    it("9. List the inferences that can be drawn from a contralateral tracheal deviation.", 2,
       [("Trachea pushed away from the affected side by a space-occupying lesion: tension/ large pneumothorax, large pleural effusion/ haemothorax (here possible on the right), large mass", 1),
        ("Or pulled towards the opposite side by collapse/ fibrosis/ pneumonectomy of the other lung; tension pneumothorax is an emergency - inform the team", 1)],
       "A trachea deviated away from the affected side means that something is pushing the mediastinum across: a tension or large pneumothorax, a large pleural effusion or haemothorax (possible here on the right with rib fractures), or a large tumour. Alternatively, the trachea may be pulled towards the other side by collapse, fibrosis or removal (pneumonectomy) of the other lung. With a chest drain and rib fractures, sudden contralateral deviation with breathlessness and hypotension suggests a tension pneumothorax - a medical emergency to report immediately."),
    it("10. Broadly classify antibiotics.", 4,
       [("By mechanism: cell wall synthesis inhibitors (penicillins, cephalosporins, carbapenems, vancomycin); protein synthesis inhibitors (aminoglycosides, macrolides, tetracyclines, chloramphenicol, linezolid); nucleic acid synthesis inhibitors (fluoroquinolones, rifampicin, metronidazole); antimetabolites/ folate inhibitors (sulphonamides, trimethoprim); cell membrane (polymyxins)", 2.5),
        ("By spectrum: narrow vs broad; by effect: bactericidal vs bacteriostatic; by chemical structure (beta-lactams etc.)", 1.5)],
       "By mechanism of action: (1) inhibitors of cell wall synthesis - beta-lactams (penicillins, cephalosporins, carbapenems) and glycopeptides (vancomycin); (2) inhibitors of protein synthesis - aminoglycosides (gentamicin), tetracyclines, macrolides (azithromycin), chloramphenicol, linezolid; (3) inhibitors of nucleic acid synthesis - fluoroquinolones (ciprofloxacin), rifampicin, metronidazole; (4) antimetabolites (folate synthesis inhibitors) - sulphonamides and trimethoprim; (5) agents damaging the cell membrane - polymyxins. By spectrum: narrow-spectrum (e.g. penicillin G) versus broad-spectrum (e.g. tetracyclines, carbapenems). By effect: bactericidal (beta-lactams, aminoglycosides, fluoroquinolones) versus bacteriostatic (tetracyclines, macrolides, sulphonamides)."),
    it("11. What are the non-pharmacological ways to manage DVT?", 3,
       [("Early ambulation/ mobilisation, active ankle pumps and leg exercises, deep breathing", 1), ("Compression: graduated compression stockings, intermittent pneumatic compression (on the unaffected leg/ when advised)", 1), ("Elevation of the leg, hydration, avoid prolonged sitting/ immobility; IVC filter if anticoagulation contraindicated", 1)],
       "Non-drug measures: early mobilisation and walking once anticoagulated; active ankle pumping and calf and quadriceps exercises; leg elevation to reduce swelling; graduated compression stockings (for symptom relief and to reduce post-thrombotic syndrome) and intermittent pneumatic compression devices as advised (generally not on a leg with an acute untreated clot); adequate hydration; avoiding prolonged sitting, crossing the legs and immobility; deep breathing to aid venous return; and, where anticoagulation is contraindicated (e.g. severe thrombocytopenia or bleeding), an inferior vena cava filter placed by the surgical team."),
    it("12. List the clinical features present in this patient that support the diagnosis of pneumonia.", 2,
       [("Fever, breathlessness/ oxygen requirement, sputum that cannot be expectorated, dull percussion and reduced air entry over the right lower lobe, positive sputum culture (also postoperative, bedridden, rib fractures - risk factors)", 2)],
       "Features supporting pneumonia: fever (she feels feverish); shortness of breath with a need for supplemental oxygen; retained sputum; dullness to percussion over the right lower lobe with reduced air entry on auscultation; and a positive sputum culture for which she is on antibiotics. Risk factors are also present: postoperative upper abdominal surgery, rib fractures and pain limiting coughing, and being bedridden for three days."),
    it("13. What is an ideal incision? With the help of a diagram, show the different types of abdominal incisions.", 5,
       [("Ideal incision: gives adequate access, can be extended, heals well and strongly (low risk of hernia/ dehiscence), along Langer's lines/ cosmetic, spares nerves and muscles, least pain and least effect on respiration", 2),
        ("Diagram of abdomen with incisions: midline (upper/ lower), paramedian, Kocher's subcostal, transverse, McBurney's gridiron/ Lanz, Pfannenstiel, inguinal, rooftop (chevron), thoracoabdominal", 3)],
       "An ideal incision gives good access to the organ and can be extended if needed; it heals quickly and strongly with a low risk of dehiscence and incisional hernia; it follows skin tension (Langer's) lines for a good scar; it avoids cutting nerves and muscles; and it causes as little pain and interference with breathing as possible (transverse and lower incisions affect lung function less than upper midline ones). Diagram: draw the front of the abdomen and mark - upper and lower midline incisions (through the linea alba, as in this patient); right or left paramedian; Kocher's (right subcostal) for the gallbladder; bilateral subcostal (rooftop or chevron); transverse incisions; McBurney's gridiron or Lanz incision in the right iliac fossa for appendicectomy; Pfannenstiel (suprapubic transverse) for pelvic and caesarean surgery; inguinal incision for hernia repair; and thoracoabdominal incisions."),
])
Q += case("physio2022", 2, T, C2, items=[
    it("1. Read the case carefully, including the observations and tests, and give two inferences on the probable pathological cause of the patient's symptoms.", 2,
       [("Lumbar disc herniation (prolapse/ extrusion) at L5-S1, posterolateral, probably axillary (list towards the painful side)", 1), ("Compressing/ irritating the left S1 nerve root - S1 radiculopathy with dural tension (weak calf, reduced ankle jerk, S1 sensory loss, positive SLR/ crossed SLR)", 1)],
       "1. A lumbar intervertebral disc herniation (prolapse), most likely at L5-S1, provoked by bending and lifting and worsened by sitting, flexion and raised intradiscal pressure (coughing, sneezing). 2. The herniation is compressing the left S1 nerve root, causing S1 radiculopathy with nerve root and dural tension: calf (gastrocnemius) weakness, a reduced left ankle jerk, sensory loss over the heel and lateral foot, and positive SLR, crossed SLR and bowstring signs. (The opening line says 'right sciatica', but all the history and findings describe the left leg.)"),
    it("2. Why does the patient complain of increased pain with sneezing, coughing, laughing or straining?", 1,
       [("Valsalva raises intra-abdominal, intrathecal and intradiscal pressure, pushing the disc further against the root and stretching the dural sleeve", 1)],
       "Sneezing, coughing, laughing and straining are Valsalva-type manoeuvres: they raise intra-abdominal and intrathoracic pressure, which raises intradiscal pressure and the pressure of cerebrospinal fluid in the dural sac (epidural venous engorgement). This pushes the herniated disc further against the irritated nerve root and stretches the dural sleeve, causing pain."),
    it("3. The patient has tenderness and paraspinal muscle spasm in the lower back. Mention some ways to relieve the pain and reduce the muscle spasm.", 2,
       [("Relative rest in a position of comfort (supine with knee supported), heat/ cold, TENS/ IFT, gentle soft tissue massage, relaxation and breathing, gentle pain-free movement, analgesics/ muscle relaxants as prescribed", 2)],
       "Relative rest in a position of comfort (supine with the knees bent and supported, as she finds helpful) for short periods while staying as active as possible; superficial heat (hot packs) or ice in the acute phase; electrotherapy such as TENS or interferential therapy; gentle soft tissue massage; relaxation and diaphragmatic breathing; gentle pain-free movements (e.g. pelvic tilts, supported positions, McKenzie-type positioning if it centralises symptoms); a lumbar support for short periods; and analgesics or muscle relaxants prescribed by the doctor."),
    it("4. The patient is not able to walk on the medial border of her left foot. Why?", 1,
       [("Walking on the medial border needs foot eversion by peroneus longus and brevis (superficial peroneal nerve, L5-S1, mainly S1); weakness from the S1 root lesion", 1)],
       "Walking on the medial border of the foot requires active eversion by peroneus longus and brevis (superficial peroneal nerve, root values L5-S1, mainly S1). Compression of the left S1 root weakens these evertors, so she cannot hold the foot on its medial border."),
    it("5. The examiner found her distal pulses intact. Name two distal arteries where you can check the pulses. Why is it important to check the pulses in this patient?", 2,
       [("Dorsalis pedis and posterior tibial (also popliteal)", 1), ("To rule out a vascular cause of leg pain (peripheral arterial disease/ vascular claudication) and confirm the pain is neurogenic; baseline before treatment", 1)],
       "Pulses: dorsalis pedis (on the dorsum of the foot, lateral to the extensor hallucis longus tendon) and posterior tibial (behind the medial malleolus); also the popliteal. Checking them rules out a vascular cause of leg pain such as peripheral arterial disease or vascular claudication, confirming that the leg pain and numbness are neurogenic (from the nerve root), and gives a baseline before treatment."),
    it("6. Describe how the Thomas test is performed. This patient has a positive Thomas test on both sides - comment briefly.", 3,
       [("Procedure: patient sits at the end of the couch, lies back holding both knees to chest, then holds one knee to chest (flattens lumbar lordosis) and lowers the other leg; observe the lowered thigh and knee", 2),
        ("Positive = thigh lifts off the couch (iliopsoas tightness), knee extends (rectus femoris), thigh abducts (TFL/ ITB); bilateral positive = bilateral hip flexor tightness (prolonged sitting, protective posture) - contributes to altered lumbopelvic mechanics; include stretching", 1)],
       "Procedure: the patient sits at the very end of the couch, then lies back while the therapist helps her hug both knees to the chest. She keeps one knee held to the chest (to flatten the lumbar lordosis and fix the pelvis) and lowers the other leg towards the couch. The therapist observes the lowered leg: if the back of the thigh rises off the couch, the hip flexors (iliopsoas) are tight; if the knee extends (cannot stay flexed about 90 degrees), the rectus femoris is tight; if the thigh drifts into abduction, the TFL/ iliotibial band is tight. Then test the other side. Comment: a positive test on both sides shows bilateral hip flexor tightness, common with prolonged sitting (her job) and protective postures; tight hip flexors alter lumbopelvic mechanics and can load the lumbar spine, so gentle hip flexor stretching should be included once acute pain settles - it is not itself caused by the disc lesion."),
    it("7. The patient has a diminished left ankle jerk. What could be the reason?", 1,
       [("Compression of the left S1 nerve root (reflex arc of the ankle jerk, S1) by the L5-S1 disc - lower motor neuron conduction loss", 1)],
       "The ankle (Achilles) reflex is mediated mainly by the S1 nerve root. Compression of the left S1 root by the L5-S1 disc herniation reduces conduction in the reflex arc (a lower motor neuron sign), so the ankle jerk is diminished."),
    it("8. This patient has a positive bowstring sign and Brudzinski sign. Describe how to perform these two tests. What does a positive sign indicate?", 4,
       [("Bowstring: SLR to the point of pain, flex the knee slightly to ease pain, then press on the tibial (sciatic) nerve in the popliteal fossa; positive if radiating pain is reproduced - sciatic nerve root tension (disc)", 2),
        ("Brudzinski: patient supine, examiner passively flexes the neck; positive if it reproduces/ increases back or leg pain or causes involuntary hip and knee flexion - dural/ meningeal irritation (here dural tension from root compression; classically meningitis)", 2)],
       "Bowstring (popliteal compression) test: with the patient supine, perform a straight leg raise until the radiating pain is felt, then flex the knee slightly (about 20 degrees) until the pain eases; keeping that position, press firmly with the thumb over the tibial nerve in the middle of the popliteal fossa (the 'bowstring'). A positive test is reproduction of the radiating leg pain, showing sciatic nerve root tension, usually from a disc herniation. Brudzinski (neck flexion) test: with the patient supine, the examiner passively flexes the head onto the chest (the patient may also actively flex the neck). Positive if it causes involuntary flexion of the hips and knees, or reproduces or increases the back and leg pain; it stretches the spinal cord and dura from above, so it indicates meningeal or dural irritation - classically meningitis, and in this patient dural tension from the inflamed, compressed nerve root."),
    it("9. The examiner measured a smaller girth of the left calf and thigh than the right. What do you infer?", 2,
       [("Muscle wasting (atrophy) of the left lower limb", 1), ("Due to denervation (S1 radiculopathy - gastrocnemius, hamstrings, gluteus maximus) and disuse from pain; shows chronicity/ significant root compression", 1)],
       "It shows muscle wasting (atrophy) of the left thigh and calf. It is due partly to denervation from the S1 root lesion (gastrocnemius, soleus, hamstrings and gluteus maximus are S1-supplied and weak) and partly to disuse because of pain. It suggests significant and probably longer-standing nerve root compression, and should be re-measured to monitor recovery."),
    it("10. What are the progressive stages of disc prolapse?", 3,
       [("Degeneration (disc dehydration, annular tears)", 0.5), ("Protrusion/ bulge: nucleus pushes outer annulus, annulus intact", 1), ("Extrusion: nucleus passes through annulus but still connected to disc", 1), ("Sequestration: free fragment separated in the canal", 0.5)],
       "1. Disc degeneration: the nucleus pulposus dries out and radial tears develop in the annulus fibrosus. 2. Protrusion (prolapse/ bulge): the nucleus pushes into the torn annulus, bulging it outwards, but the outer annulus is intact (contained). 3. Extrusion: the nuclear material breaks through the annulus (under the posterior longitudinal ligament or through it) but remains connected to the disc. 4. Sequestration: a fragment separates completely and lies free in the spinal canal, where it may migrate."),
    it("11. What is the difference between radicular symptoms and radiculopathy? Relate both to this patient.", 3,
       [("Radicular symptoms/ pain: pain (and paraesthesia) from an irritated, inflamed nerve root, shooting along a dermatomal band, without necessarily loss of function", 1),
        ("Radiculopathy: conduction loss along the root - numbness, weakness, reflex loss; this patient has both - radicular pain down the back of the thigh, leg and lateral foot plus S1 radiculopathy (weak calf/ evertors, reduced ankle jerk, sensory loss heel/ lateral foot)", 2)],
       "Radicular symptoms (radicular pain) arise from irritation or inflammation of a nerve root: shooting, lancinating pain (and tingling) travelling along a narrow band in the leg, not necessarily with loss of nerve function. Radiculopathy means a loss of conduction along the root: objective signs such as numbness, muscle weakness and reduced reflexes in its distribution. This patient has both: radicular pain radiating from the back to the left buttock, the back of the thigh and leg and the lateral foot, with tingling; and S1 radiculopathy - gastrocnemius and evertor weakness, a diminished ankle jerk and hamstring reflexes, blunted sensation over the heel, lateral border of the foot and lateral two toes, and wasting."),
    it("12. Her SLR is 70 degrees on the right and 45 degrees on the left. Give your inference.", 2,
       [("Left SLR limited to 45 degrees (pain between 30-70 degrees) = positive - left lumbosacral nerve root tension (L5/ S1) from disc; right 70 degrees within normal", 1), ("Improvement to 65 degrees days later shows reducing root irritation - good sign; compare sides/ use sensitising manoeuvres", 1)],
       "The right SLR of 70 degrees is within normal limits. On the left, reproduction of radiating pain at 45 degrees (within the 30-70 degree range, where the lower roots are stretched over the disc) is a positive SLR, showing tension and irritation of the left L5/S1 nerve roots, in keeping with a disc herniation. The later improvement to 65 degrees shows that the nerve root irritation is settling, a good prognostic sign."),
    it("13. Explain how you would perform the crossed SLR test on this patient. She has a positive crossed leg sign: explain the pathophysiology.", 3,
       [("Procedure: patient supine, raise the unaffected (right) straight leg; positive if pain is felt in the affected (left) leg/ buttock", 1),
        ("Pathophysiology: raising the opposite leg pulls the dura and its roots caudally and towards that side, drawing the left root across against a large (often axillary/ central) herniation; highly specific for disc herniation (often large, may need surgery)", 2)],
       "Procedure: with the patient supine and relaxed, passively raise the unaffected right leg with the knee straight (ankle in neutral, then dorsiflexion to sensitise). The test is positive if it reproduces the patient's pain in the opposite (left) buttock or leg. Pathophysiology: raising one leg pulls its nerve roots and, through them, the dural sac downwards and slightly towards that side; this moves the opposite (left) nerve root, which is already trapped against a herniated disc, so it is stretched or pressed further against the herniation. A positive crossed SLR is very specific for a disc herniation - usually a large, central or axillary (medial to the root) prolapse - and is associated with a poorer response to conservative care."),
    it("14. This patient also has a positive diurnal SLR sign. What does this mean?", 3,
       [("SLR varies through the day: more limited in the morning, better later in the day", 1), ("Because the disc absorbs fluid overnight when unloaded (higher disc height and pressure), so the herniation presses more on the root in the morning; loses fluid with upright loading", 1), ("Supports a discogenic (disc herniation) cause; useful for timing of assessment/ advice (avoid bending in early morning)", 1)],
       "A diurnal (positive) SLR sign means the range of straight leg raising changes over the day: it is more limited in the morning and improves later in the day. Overnight, without load, the disc imbibes fluid and its height and internal pressure increase, so the herniated material presses harder on the nerve root and SLR is reduced in the morning; during upright activity the disc loses fluid and the tension falls. It therefore supports a discogenic cause (disc herniation) rather than, say, stenosis; it also means SLR should be measured at a consistent time of day, and patients should avoid heavy bending and lifting soon after getting up."),
    it("15. This patient has a trunk list (shift) towards her left, the painful side, which disappears when she lies down. Briefly explain the pathophysiology of the list.", 2,
       [("Sciatic (protective) list: reflex muscle spasm moves the trunk to reduce tension/ compression on the irritated root", 1), ("Herniation medial to the root (axillary) - list towards the painful side; lateral to the root (shoulder) - list away; abolished lying down because load and spasm are removed (not structural)", 1)],
       "A sciatic list is a protective (antalgic) shift produced by reflex muscle spasm: the trunk moves to the position that takes pressure or tension off the irritated nerve root. When the herniation lies medial to the nerve root (in the axilla of the root), leaning towards the painful side moves the root away from the disc, so the list is towards the painful side, as here; when the herniation lies lateral to the root (at its shoulder), the list is away from the painful side. It disappears on lying down because the spinal load and muscle spasm are removed - it is functional, not structural."),
    it("16. What is the most likely level of disc prolapse in this patient? Identify the traversing nerve root and the exiting nerve root at this level.", 3,
       [("Level: L5-S1 disc (posterolateral)", 1), ("Traversing root: S1 (the root compressed by a posterolateral L5-S1 disc)", 1), ("Exiting root: L5 (leaves through the L5-S1 foramen above the disc)", 1)],
       "The most likely level is the L5-S1 disc (a posterolateral herniation), because the findings are those of the S1 root: weakness of gastrocnemius (cannot stay on tiptoe), evertors, hamstrings and gluteus maximus, a diminished ankle jerk, and sensory loss over the heel, lateral foot and lateral two toes, with extensor hallucis (L5) normal. At L5-S1 the traversing root is S1 (it crosses the back of the disc to leave through the first sacral foramen, so a posterolateral herniation compresses it); the exiting root is L5, which leaves through the L5-S1 intervertebral foramen above the disc and is affected by a far-lateral (foraminal) herniation."),
    it("17. How can you differentiate nerve root impingement due to spinal stenosis from that due to disc pathology?", 2,
       [("Stenosis: older (over 50-60), gradual, neurogenic claudication - leg pain/ heaviness on walking/ standing, relieved by sitting/ flexion (shopping trolley sign), extension aggravates, SLR often negative, bilateral", 1),
        ("Disc: younger (30-50), often sudden after bending/ lifting, worse with sitting/ flexion/ coughing, relieved by lying/ standing; positive SLR/ crossed SLR, often unilateral dermatomal; MRI confirms", 1)],
       "Spinal stenosis: usually older people (over 50-60); gradual onset; neurogenic claudication - leg pain, heaviness or numbness on walking or standing, relieved by sitting or bending forward (e.g. leaning on a shopping trolley); extension aggravates; SLR often normal; symptoms often bilateral. Disc herniation: usually younger adults (30-50 years, like this patient); often sudden onset after bending or lifting; worse with sitting, flexion, coughing and sneezing, eased by lying or walking; positive SLR and crossed SLR; usually one-sided dermatomal pain. Imaging (MRI) confirms."),
    it("18. How would you test whether the patient is malingering?", 2,
       [("Waddell's non-organic signs: superficial/ non-anatomical tenderness, simulation (axial loading, en bloc rotation), distraction (seated vs supine SLR - flip test), regional disturbance (non-dermatomal sensory/ give-way weakness), overreaction; 3 or more positive suggests non-organic component", 1.5),
        ("Hoover's test for leg weakness; consistency between observed and tested function; interpret carefully, not proof of malingering", 0.5)],
       "Use Waddell's non-organic signs: (1) tenderness - superficial or widespread non-anatomical tenderness; (2) simulation - pain on light axial loading of the head or on rotating the shoulders and pelvis together; (3) distraction - compare SLR in lying with a 'distracted' SLR in sitting (flip test: extending the knee while checking the foot); a genuine root lesion is positive in both; (4) regional disturbances - non-dermatomal sensory loss or 'give-way' weakness; (5) overreaction during examination. Three or more positive signs suggest a non-organic component. Hoover's test (feeling for downward pressure from the opposite heel when the patient tries to lift the 'weak' leg) and checking consistency between observed function (e.g. walking, dressing) and tests also help. These signs show psychosocial influence, not proof of malingering; this patient's consistent objective neurological signs indicate genuine pathology."),
    it("19. Mention five differential diagnoses of low back pain.", 2,
       [("Any five (0.4 each): lumbar spinal stenosis, spondylolisthesis/ spondylolysis, facet joint syndrome, sacroiliac joint dysfunction, piriformis syndrome, ankylosing spondylitis, vertebral fracture, tumour/ metastasis, infection (TB, discitis), hip osteoarthritis, visceral/ referred (renal, gynaecological, aortic aneurysm)", 2)],
       "Any five of: lumbar spinal stenosis; spondylolisthesis or spondylolysis; facet joint syndrome; sacroiliac joint dysfunction; piriformis syndrome; ankylosing spondylitis (inflammatory back pain); osteoporotic vertebral fracture; tumour or metastasis; infection (spinal tuberculosis, discitis); hip osteoarthritis; and referred visceral pain (kidney stones or infection, gynaecological disease, abdominal aortic aneurysm)."),
    it("20. Mention a single surgical indication related to disc pathology.", 1,
       [("Cauda equina syndrome (saddle anaesthesia, bladder/ bowel dysfunction) - emergency decompression (or progressive/ severe motor deficit; intractable radicular pain despite 6-12 weeks of conservative care)", 1)],
       "Cauda equina syndrome (saddle anaesthesia, bladder or bowel dysfunction, bilateral leg weakness) caused by a large central disc - an emergency for surgical decompression. (Other indications: progressive or severe motor deficit, or disabling radicular pain not improving after about 6-12 weeks of good conservative care.)"),
    it("21. Provide your management plan for this patient.", 6,
       [("Assessment/ goals and education: explain condition and good prognosis, red flag (cauda equina) advice, stay active, avoid prolonged sitting/ bending/ lifting; outcome measures (VAS, ODI, SLR, neuro signs)", 1.5),
        ("Acute: pain and spasm relief (positioning, heat/ TENS), lateral shift correction then McKenzie extension if centralising, gentle neural mobilisation, walking, short rest periods, posture and sitting advice (firm chair, lumbar roll)", 2),
        ("Sub-acute/ return: core stabilisation, strengthening (gastrocnemius, gluteals, hamstrings), flexibility (hip flexors), endurance, lifting technique/ ergonomics at work, graded return; monitor neuro signs, refer if deteriorating or no improvement", 2.5)],
       "Assessment and goals: record pain (VAS), function (Oswestry Disability Index), SLR, neurological signs and girth; goals - reduce pain and nerve root irritation, correct the list, restore movement, strength and function, return to work and prevent recurrence. Education: explain the condition and its usually good natural history, reassure, encourage staying active, avoid prolonged sitting, bending and lifting in the acute stage, and teach red flags (saddle numbness, bladder or bowel change, worsening weakness) requiring urgent review. Acute phase: positions of comfort (supine with the knees supported), heat or ice, TENS or interferential for pain and spasm; correction of the lateral shift (manual or self-correction) followed by McKenzie extension exercises (prone lying, prone on elbows, press-ups) if they centralise symptoms; gentle neural mobilisation (sliders); short regular walks; sitting on a firm, upright chair with a lumbar roll. Sub-acute and return to function: progressive core stabilisation (transversus abdominis, multifidus), strengthening of the calf, hamstrings and gluteals, stretching of the hip flexors and hamstrings, aerobic conditioning, proprioception, lifting technique and ergonomic advice for her clinical work, graded return to full duties, and a home exercise programme. Monitor neurological signs every visit; refer to the orthopaedic surgeon if the deficit progresses or there is no improvement after 6-12 weeks."),
])
PATTERN = STANDARD
