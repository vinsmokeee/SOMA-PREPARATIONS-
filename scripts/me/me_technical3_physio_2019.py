"""ME Technical Paper III (Subject Specialisation Paper), Physiotherapy, BCSE 2019 (exam held 13 October 2019) - real paper
(PDF sent by the founder). Standard pattern, same as the 2025 Physiotherapy paper (the latest), so it is ADDED to the
pattern. The 2019 paper already has the 2025 layout (30 MCQs, four 5-mark short answers, Case I or II x 50).
Repeats (already in the bank; recorded as 2019 appearances, not loaded again and not padded):
- MCQ 15 (effects of electrical stimulation EXCEPT) = the live 'The healing process is subtly or significantly influenced
  by external factors ... electrical stimulation ... EXCEPT', same question.
- MCQ 29 (trigeminal neuralgia diagnosis) = the live 'A female patient reports brief and paroxysmal facial pain', same.
- MCQ 30 (first-line drug for trigeminal neuralgia) = the live 'Which of the following drugs is prescribed as a first line
  therapy for trigeminal neuralgia?', same question. So Part I has 27 MCQs.
- Short answer 1 (define cerebral palsy, risk factors and types, 1+1+3) = the live 'Define cerebral palsy. Describe
  briefly the causes and types of cerebral palsy. (5 marks)', same question. So Part II has 3 short answers here.
- Case II Q8 (define and explain neuroplasticity for stroke rehabilitation, 1+4) = 2024 Case I viii (define
  neuroplasticity; principles of neuroplasticity, 5 marks), same question and answer (the 2020 paper's copy was also
  dropped). To keep Case II at 50 marks five 1-mark questions are re-marked to 2 marks each (with a short reason or
  explanation asked): Q4 (chest X-ray cause), Q5 (blood count), Q6 (why MCA stroke is common), Q9 (upper-limb pattern),
  Q14 (ischaemia v bleed on CT). Q9-Q17 are renumbered 8-16.
Kept although the topic is close to a live question (different question, different answer): MCQ 16 (modality using
convection - whirlpool) beside a newer live MCQ on the superficial agent that heats by convection (a Claude-written new
question, so the real 2019 item is kept); MCQ 10 (most commonly compressed cervical root) beside the C6 root-symptoms MCQ;
short answer 3 (vascular v neurogenic claudication) beside 2025 Case II Q13 (neurogenic claudication v the patient's
symptoms); short answer 4 (ibuprofen) beside 2025 Case II Q12 (why NSAIDs); Case II Q2 (CVA v TIA) beside 2020 Case I Q5
(lacunar infarct and TIA); Case II Q13 (ischaemia v bleed on CT) beside 2024 Case II (xi) (ischaemic v haemorrhagic
stroke causes and treatment); Case II Q14 (spasticity v rigidity) beside the live 'define spasticity' part.
Replaced by new MCQs (marked new):
- 2 (myasthenia gravis swallowing advice: 'carer gives cues while eating' and 'carer learns CPR' are both defended in
  question banks; no single answer);
- 9 (ligaments controlling the passive screw-home mechanism: sources credit the cruciates, the ACL alone, the shape of the
  medial femoral condyle and quadriceps pull - no single answer);
- 18 (lumbar traction technique: option d is garbled ('1/4 to 1/2 of the patient's lower extremity'), seated lumbar
  traction exists, and belt positions vary between texts - no clear answer);
- 19 (upper-limb orthosis that augments prehension with proximal joint movement: textbooks group orthoses as 'assistive/
  substitutive', protective, corrective, so a) and b) cannot be separated - checked: upper-limb orthotics teaching notes,
  AAPMR 'Upper Limb Orthotics', https://now.aapmr.org/upper-limb-orthotics/);
- 20 (most effective intervention for DVT: none of the options is the treatment (anticoagulation); 'elevation' and
  'ambulation' are both defended);
- 25 (clubfoot deformity corrected first 'traditionally': Kite's method corrects forefoot adduction first, the Ponseti
  method corrects cavus first by supinating the forefoot - two answers; checked: Ponseti method, Physiopedia and StatPearls
  'Clubfoot' https://www.ncbi.nlm.nih.gov/books/NBK551574/);
- 28 (irregular breathing with pauses at the end of inspiration and expiration: fits apneustic/ cluster (pons) and ataxic
  (medulla) breathing - no single answer; the 2020 paper's similar MCQ was replaced for the same reason).
Figure: Case I laboratory results (public/papers/me/tech3-physio-2019-labs.png, cropped from the paper) - also retyped in
the case text. The paper prints the enzyme units as 'microL'/'micro L' (read as U/L) and globulin as '21 gm' (probably 2.1
g/dl); kept as printed with a note - expert to check.
Text tidy-up: Case II 'right lims weakness' -> 'right limb weakness'; 'Transient Ischemic Stroke' -> 'Transient Ischaemic
Attack' (Q2); 'Hepato Billiary' -> 'hepatobiliary'; MCQ 3 'thromboangitis' -> 'thromboangiitis'; MCQ 17 'c1-c3' -> 'C1-C3'.
Case I Q7 and Case II Q10 ask for diagrams (answers uploaded as photos).
Case I is read as alcoholic liver disease/ cirrhosis (coarse liver echo texture, raised SGOT > SGPT, low albumin, HBsAg
negative) - expert to check.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Physiotherapy): BCSE 2019, batch 1"
GROUP_TAG = "physio2019"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "physiotherapy"
ADDS_TO_PAPER = True  # 2025 is the latest Physiotherapy paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Technical Paper III, Physiotherapy", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Physiotherapy"

MCQ = r"""[
{
"n": 1,
"stem": "A team of healthcare providers must work together to manage a patient with Parkinson’s disease. The physiotherapist is mainly tasked to promote which of the following activities?",
"opts": [
"Adaptation to changing abilities essential for work.",
"Domestic activities.",
"Mobility.",
"Effective swallowing."
]
},
{
"n": 2,
"stem": "A patient with myasthenia gravis would usually develop weakening of the laryngeal and pharyngeal muscles involved with swallowing. To ensure safety and good nutrition, the physiotherapist educates the patient and care provider to do which of the following?",
"opts": [
"Eat with bigger bites of food.",
"Schedule meals after an activity.",
"Care provider gives cues when the patient is eating.",
"Care provider should learn how to perform cardiopulmonary resuscitation properly."
]
},
{
"n": 3,
"stem": "A patient complains of aching pain in the left leg, which becomes more severe in intensity at night. Standing relieves the pain. On assessment, the affected extremity feels cool and appears red in dependent position. A diagnosis of thromboangitis obliterans is made. Which of the following interventions is the most important for this condition?",
"opts": [
"Vasodilator therapy.",
"Prevention of injuries on the upper and lower extremities.",
"Smoking cessation.",
"Keeping the extremities warm."
]
},
{
"n": 4,
"stem": "A physiotherapist is writing a questionnaire that is to be sent to and answered by patients after discharge. The therapist would like to create open-ended questions in the questionnaire. Which of the following is an example of an open-ended question?",
"opts": [
"“Did the physiotherapy sessions help you achieve your goals?”",
"“How have your motor and sensory functions changed after the treatment program?”",
"“Did the sessions of exercises help your pain level?”",
"“Did the interventions address your main concerns?”"
]
},
{
"n": 5,
"stem": "A female patient with swelling, redness, and pain in the leg is suspected of thrombophlebitis. There are three factors, called Virchow’s triad, associated with thrombophlebitis or venous thrombosis. Virchow's triad consists of the following EXCEPT",
"opts": [
"Stasis of blood.",
"Blood vessel damage.",
"Occlusion.",
"Coagulation of blood is increased."
]
},
{
"n": 6,
"stem": "Compared to an individual who lives a sedentary lifestyle, a physically-fit person usually demonstrates a different physiological profile. The following are the characteristic features of improved endurance EXCEPT",
"opts": [
"Greater muscle strength.",
"Better adaptation of circulation and respiration to effort.",
"Lower blood pressure on exercise.",
"Lower pulse rate on exercise."
]
},
{
"n": 7,
"stem": "Which of the following veins is least likely involved in deep vein thrombosis?",
"opts": [
"Peroneal vein",
"Popliteal vein",
"Posterior tibial vein",
"Great saphenous vein"
]
},
{
"n": 8,
"stem": "Which of the following is the strongest ligament in the knee?",
"opts": [
"Medial collateral",
"Posterior cruciate",
"Lateral collateral",
"Anterior cruciate"
]
},
{
"n": 9,
"stem": "Which of the following ligaments control the passive screw home mechanism or locking of the knee joint?",
"opts": [
"Medial and lateral collateral ligaments.",
"Anterior and posterior cruciate ligaments.",
"Medial collateral and posterior cruciate ligament.",
"Lateral collateral ligament and anterior cruciate ligament."
]
},
{
"n": 10,
"stem": "In the cervical region, which of the following nerve roots is the most commonly compressed?",
"opts": [
"C5",
"C6",
"C7",
"C8"
]
},
{
"n": 11,
"stem": "The cardiovascular system and pulmonary system show the most significant changes in response to increased activity or inactivity. A patient admitted for an exercise program is expected to demonstrate which of the following as a normal response to exercise?",
"opts": [
"Decreased systolic blood pressure.",
"Decreased cardiac output.",
"Increased peripheral vascular resistance.",
"Increased tidal volume."
]
},
{
"n": 12,
"stem": "A patient with angina is referred to the clinic after a total knee replacement. The patient has a history of angina, which is usually relieved by rest and intake of nitroglycerin. The pain occurs with increased activity or stress. Based on the above information, what type of angina that the patient has?",
"opts": [
"Unstable angina",
"Variant angina",
"Prinzmetal angina",
"Stable angina"
]
},
{
"n": 13,
"stem": "At higher altitudes, patient experiences dizziness, nausea, weakness, decreased vision, and headache. The physiotherapist informs the patient that these symptoms are mainly caused by lowered partial pressure of ambient oxygen at higher altitudes. Which of the following is a long- term response to decreased partial pressure of ambient oxygen?",
"opts": [
"Increased stroke volume.",
"Increased aerobic power.",
"Increased number of red blood cells.",
"Decreased amount of haemoglobin."
]
},
{
"n": 14,
"stem": "Which of the following findings a patient with chronic obstructive pulmonary disease is expected to have?",
"opts": [
"Decreased residual volume.",
"Increased forced vital capacity.",
"Increased total lung capacity.",
"Increased forced expiratory flow."
]
},
{
"n": 15,
"stem": "The application of electrical stimulation has the following effects during rehabilitation EXCEPT",
"opts": [
"Reduce tissue viscosity.",
"Enhanced protein synthesis.",
"Relaxed muscle spasm.",
"Re-establish lymphatic flow."
]
},
{
"n": 16,
"stem": "If a physiotherapist decides to use a modality that uses the convection mechanism of heat exchange, which of the following is most likely considered?",
"opts": [
"Electrical heating pad.",
"Whirlpool.",
"Warm compresses.",
"Ultrasound."
]
},
{
"n": 17,
"stem": "Which of the following is considered as the most effective orthosis for use in controlling rotation and lateral bending at c1-c3?",
"opts": [
"Sternal-occipital-mandibular orthosis.",
"Halo device.",
"Philadelphia collar.",
"4-poster brace."
]
},
{
"n": 18,
"stem": "A 30-year-old patient with chronic low back pain secondary to spinal stenosis is to have lumbar traction applied. Which of the following actions by the physiotherapist demonstrates the correct technique of applying this type of traction?",
"opts": [
"The patient is placed in a seated or supine position.",
"The pelvic belt is hooked around the patient; the top edge is around the iliac crest.",
"The thoracic belt is hooked around the patient; the inferior margin is slightly above the lower ribs.",
"A force of ¼ to ½ of the patient’s lower extremity is initially placed."
]
},
{
"n": 19,
"stem": "Upper-limb orthoses are classified according to their function. Which of the following upper-limb orthoses augments prehension with more proximal joint movements?",
"opts": [
"Assistive",
"Substitutive",
"Protective",
"Corrective"
]
},
{
"n": 20,
"stem": "Which of the following interventions is the most effective in the treatment of deep vein thrombosis?",
"opts": [
"Massage therapy.",
"Application of cold compress to the affected extremity at least four times daily.",
"Elevation of legs 10 to 20 minutes every few hours.",
"Ambulation."
]
},
{
"n": 21,
"stem": "Which of the following heating modalities is considered as the best method for large-area deep heating?",
"opts": [
"Microwave diathermy.",
"Hydrotherapy.",
"Ultrasonography.",
"Shortwave diathermy."
]
},
{
"n": 22,
"stem": "Which of the following accurately describes percutaneous electrical nerve stimulation (PENS)?",
"opts": [
"It is based on a summation of two alternating current signals that come in slightly different frequencies.",
"When the signals are in phase, they summate to an amplitude sufficient to cause stimulation.",
"It uses two, four, or six applicators, delivering higher currents than TENS.",
"It uses acupuncture-like needle probes to deliver electrical stimuli at the precise level."
]
},
{
"n": 23,
"stem": "Cryotherapy is contraindicated to patients with the following conditions EXCEPT",
"opts": [
"Hypertension",
"Raynaud’s disease",
"Upper motor neuron spasticity",
"Rheumatoid arthritis"
]
},
{
"n": 24,
"stem": "A long-leg cylindrical plaster cast is applied to a 12-year-old patient with a tibia-fibula fracture. Before discharge, the physiotherapist teaches the child on how to take care of the cast. The therapist is correct to instruct which of the following as a cast-care intervention?",
"opts": [
"Keep the cast and extremity flat on bed.",
"Petal the cast to prevent crumbling.",
"Use a blow dryer on a hot air setting to relieve itching.",
"Allow the cast to dry in 24 hours."
]
},
{
"n": 25,
"stem": "Which of the following deformities is corrected first in the traditional non-operative management of the club foot?",
"opts": [
"Equinus",
"Forefoot supination",
"Pronation",
"Forefoot adduction"
]
},
{
"n": 26,
"stem": "The therapist ensures to include which of the following areas in the test to determine whether or not a patient has a motor incomplete spinal cord injury?",
"opts": [
"Medial aspect of the dorsum of foot",
"Anal sphincter",
"Posterior aspect of the thigh",
"Groin"
]
},
{
"n": 27,
"stem": "A patient complains of achy pain in the lower back and sacroiliac joints. Morning stiffness is also reported. During evaluation, a physiotherapist evaluates for forward flexion and lumbar mobility. Which of the following tests are used to measure the lumbar flexion?",
"opts": [
"Schober test",
"Slump test",
"Hip drop test",
"Nachlas test"
]
},
{
"n": 28,
"stem": "A physiotherapist is assessing the respirations of a female patient with neurological deficits. The therapist notes irregular respiratory pattern with pauses at the end of inspiration and expiration. This finding indicates dysfunction in which of the following parts of the brain?",
"opts": [
"Cerebral hemisphere",
"Medulla",
"Pons",
"Basal ganglia"
]
},
{
"n": 29,
"stem": "A patient reports brief and paroxysmal facial pain, which is described as severe in intensity and stabbing in quality. The pain typically starts on one side of the cheek and then radiates to the jaw, top lip, teeth, and gums, and to the side of the nose. The pain is usually triggered by vibration, light touch, and face washing. The patient is most likely diagnosed with",
"opts": [
"multiple sclerosis.",
"temporomandibular joint disorder.",
"trigeminal neuralgia.",
"migraine."
]
},
{
"n": 30,
"stem": "Which of the following medications is most likely prescribed to the patient as it is considered the first-line therapy for trigeminal neuralgia?",
"opts": [
"Gabapentin",
"Carbamazepine",
"Phenytoin",
"Baclofen"
]
}
]
"""
FIX = {
    3: {"stem": "A patient complains of aching pain in the left leg, which becomes more severe in intensity at night. Standing relieves the pain. On assessment, the affected extremity feels cool and appears red in dependent position. A diagnosis of thromboangiitis obliterans is made. Which of the following interventions is the most important for this condition?"},
    17: {"stem": "Which of the following is considered as the most effective orthosis for use in controlling rotation and lateral bending at C1-C3?"},
}
KEY = {
    1: ("c", "In the Parkinson's team the physiotherapist's main role is mobility - gait, balance, transfers, posture and falls prevention; work and domestic adaptation are occupational therapy, swallowing is speech therapy."),
    3: ("c", "Thromboangiitis obliterans (Buerger's disease) is strongly linked to tobacco; complete smoking cessation is the only measure that halts progression and prevents amputation."),
    4: ("b", "An open-ended question cannot be answered 'yes' or 'no' and invites the patient to describe ('How have ... changed?'); the other three are closed questions."),
    5: ("c", "Virchow's triad is venous stasis, endothelial (vessel wall) injury and hypercoagulability; occlusion is the result of thrombosis, not one of the triad."),
    6: ("a", "Endurance training improves cardiorespiratory adaptation and lowers heart rate and blood pressure at a given workload; greater muscle strength is a result of resistance (strength) training, not a feature of endurance."),
    7: ("d", "DVT affects the deep veins (peroneal, posterior tibial, popliteal, femoral); the great saphenous vein is a superficial vein - clot there is superficial thrombophlebitis."),
    8: ("b", "The posterior cruciate ligament is the strongest knee ligament (about twice as strong as the ACL); it prevents posterior displacement of the tibia."),
    10: ("c", "C7 is the most commonly compressed cervical root (about 45-60% of cervical radiculopathy, from the C6-7 disc), followed by C6."),
    11: ("d", "Normal responses to exercise: tidal volume, respiratory rate, heart rate, cardiac output and systolic pressure rise, and peripheral vascular resistance falls."),
    12: ("d", "Stable angina is predictable chest pain brought on by exertion or stress and relieved by rest or nitroglycerin; unstable angina occurs at rest or is worsening; variant (Prinzmetal) angina is due to coronary spasm, often at rest."),
    13: ("c", "Long-term acclimatisation to low oxygen partial pressure: the kidney releases erythropoietin, increasing red cell mass and haemoglobin; stroke volume and aerobic power fall at altitude."),
    14: ("c", "In COPD air trapping and hyperinflation increase residual volume and total lung capacity, while FEV1, FVC and expiratory flow fall."),
    16: ("b", "A whirlpool heats by convection (moving warm water over the skin); heating pads and warm compresses heat by conduction, ultrasound by conversion."),
    17: ("b", "The halo device (halo vest) gives the most rigid control of flexion, extension, rotation and lateral bending of the upper cervical spine (C1-C3); collars and cervicothoracic braces control much less."),
    21: ("d", "Shortwave diathermy heats large areas of deep tissue (e.g. a whole joint, back or thigh); ultrasound heats small deep areas; microwave diathermy is more superficial; hydrotherapy is superficial."),
    22: ("d", "PENS (percutaneous electrical nerve stimulation) uses acupuncture-like needle electrodes inserted near the nerve or dermatome to deliver stimulation; (a) and (b) describe interferential current."),
    23: ("c", "Cryotherapy is used to reduce spasticity in upper motor neuron lesions; it is contraindicated or used with great caution in Raynaud's disease, cold sensitivity (as in rheumatoid arthritis) and hypertension (cold raises blood pressure)."),
    24: ("b", "'Petalling' the rough cast edges with tape protects the skin and stops crumbling. The limb is elevated (not flat), no heat is used on the cast, and a plaster cast takes 24-72 hours to dry fully."),
    26: ("b", "Sacral sparing decides whether an SCI is incomplete: voluntary anal sphincter contraction (motor) and S4-5 sensation/ deep anal pressure are tested (ASIA/ ISNCSCI)."),
    27: ("a", "The (modified) Schober test measures lumbar flexion - the increase in distance between skin marks over the lumbar spine on forward bending; it is used in ankylosing spondylitis."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "During a physiotherapy session, a patient with myasthenia gravis develops increasing breathlessness, a weak cough and difficulty swallowing. The physiotherapist should FIRST",
            ["Continue the exercises at a lower intensity", "Stop the session and get urgent medical help - this may be a myasthenic crisis", "Teach the patient diaphragmatic breathing and send him home", "Give the patient a glass of water to ease swallowing"], "b",
            "Worsening bulbar and respiratory weakness suggests myasthenic crisis, which can cause respiratory failure; exercise is stopped and urgent medical review arranged (oral fluids are unsafe when swallowing is impaired)."),
    new_mcq(2, T, "The 'unlocking' of the fully extended knee at the start of flexion is produced mainly by which muscle?",
            ["Rectus femoris", "Popliteus", "Gastrocnemius", "Sartorius"], "b",
            "Popliteus laterally rotates the femur on the fixed tibia (or medially rotates the tibia) to unlock the knee from the screw-home (locked) position."),
    new_mcq(3, T, "In mechanical lumbar traction, the force usually needed to produce separation of the lumbar vertebrae is about",
            ["5% of body weight", "10% of body weight", "50% of body weight", "150% of body weight"], "c",
            "Vertebral separation in the lumbar spine needs about half the body weight; lower forces (about 25%) are used at first and for muscle relaxation, and a split table reduces friction."),
    new_mcq(4, T, "A wrist-driven (tenodesis) flexor hinge orthosis for a patient with C6 tetraplegia works by",
            ["Using active wrist extension to close the fingers against the thumb for grasp", "Using active finger flexion to extend the wrist", "Holding the wrist fully flexed at all times", "Using an electric motor driven by the shoulder"], "a",
            "With C6 the wrist extensors work but the finger flexors do not; the tenodesis orthosis transmits active wrist extension to the fingers to produce pinch (prehension)."),
    new_mcq(5, T, "A patient with a confirmed acute deep vein thrombosis of the leg has started therapeutic anticoagulation. Which advice about activity is correct?",
            ["Strict bed rest for at least 7 days", "Early walking as tolerated once anticoagulation has started", "Firm massage of the calf to disperse the clot", "Vigorous resisted exercise of the affected leg on the first day"], "b",
            "Current guidance: once anticoagulation is started, early ambulation (with compression for symptoms) is safe and reduces pain and swelling; bed rest is not needed, and the calf is never massaged."),
    new_mcq(6, T, "In the Ponseti method of clubfoot correction, which deformity is corrected LAST, often with a percutaneous Achilles tenotomy?",
            ["Cavus", "Forefoot adduction", "Hindfoot varus", "Equinus"], "d",
            "Ponseti order is CAVE: cavus, adductus, varus, then equinus last - by casting in dorsiflexion, usually after a percutaneous tenotomy of the tendo Achilles."),
    new_mcq(7, T, "Kussmaul breathing - deep, rapid, regular breathing - is typically seen in",
            ["Diabetic ketoacidosis (metabolic acidosis)", "Opioid overdose", "Lesion of the pons", "Pleural effusion only"], "a",
            "Kussmaul respiration is a compensatory response to metabolic acidosis (e.g. diabetic ketoacidosis, renal failure): deep, fast breaths blow off carbon dioxide."),
    saq(2, T, """Answer the following on complete spinal cord injury at the L1 neurological level.
a) What will be the functional level of a patient with complete spinal cord injury with L1 neurological level? (1 mark)
b) Mention four goals and the therapeutic interventions toward these goals. (4 marks)""",
        [("a) Independent wheelchair user for community mobility; independent in self-care, transfers and bed mobility; can do household/ therapeutic ambulation with bilateral KAFOs and crutches or a walker (swing-to/ swing-through gait) - high energy cost; bowel and bladder: areflexic (lower motor neuron) - manual evacuation and intermittent catheterisation", 1),
         ("b) Four goals, each with interventions (1 each), e.g.: (1) strengthen upper limbs and trunk - progressive resisted exercise of shoulder depressors, triceps, latissimus dorsi, push-ups; (2) independent transfers and wheelchair skills - transfer training, wheelies, kerbs, ramps; (3) ambulation with KAFOs and crutches/ walker - standing in parallel bars, balance, gait training (swing-to, swing-through, stairs); (4) prevent complications - pressure-relief lifts every 15-30 min, skin checks, ROM and stretching of hamstrings/ hip flexors to prevent contracture, chest care, bladder and bowel training; also cardiovascular fitness and home/ vocational reintegration", 4)],
        """a) A person with a complete L1 injury has full use of the arms and trunk with hip flexors weak or absent. He is expected to be independent in bed mobility, self-care, transfers and in a manual wheelchair, which remains the main means of community mobility. Household or therapeutic walking is possible with bilateral knee-ankle-foot orthoses (KAFOs) and crutches or a walker using a swing-to or swing-through gait, but the energy cost is high. Bladder and bowel are usually areflexic (lower motor neuron) and are managed with intermittent catheterisation and manual evacuation.
b) Goal 1 - strong upper limbs and trunk: progressive resisted exercises for shoulder depressors, latissimus dorsi, triceps and grip; push-ups in sitting and on blocks; trunk strengthening and balance in sitting.
Goal 2 - independence in transfers and wheelchair skills: training in bed-to-chair, car and toilet transfers (with and without a sliding board), wheelchair propulsion, wheelies, kerbs, ramps and rough ground.
Goal 3 - standing and ambulation: tilt table and standing in parallel bars, balance training, then gait training with KAFOs and elbow crutches or a walker (swing-to, swing-through, stairs and falls recovery).
Goal 4 - prevention of secondary complications: pressure relief lifts every 15-30 minutes and daily skin inspection; range of motion and stretching (hamstrings, hip flexors, calf) to prevent contractures; chest care; help with bladder and bowel programmes; aerobic fitness (arm ergometer); and education for return to home, work and community."""),
    saq(3, T, "Mention at least five differences between vascular and neurogenic claudication. (5 marks)",
        [("Any five differences (1 each): cause - arterial insufficiency (peripheral arterial disease) v nerve root compression from lumbar spinal stenosis; pain relief - stopping/ standing still relieves vascular quickly, neurogenic needs sitting or bending forward (minutes); posture - vascular not affected by posture, neurogenic worse on standing/ extension, better on flexion (stooped walking, cycling tolerated, uphill easier); pain distance - fixed walking distance in vascular, variable in neurogenic; pulses - absent/ reduced in vascular, normal in neurogenic; skin - cold, pale, hairless, shiny, ulcers in vascular, normal in neurogenic; sensory - none in vascular, numbness/ paraesthesia/ weakness, dermatomal in neurogenic; pain type - cramping calf pain v burning/ radiating from back to legs; cycling causes pain in vascular but not neurogenic; investigations - ABI/ Doppler v MRI of lumbar spine", 5)],
        """Vascular and neurogenic claudication differ as follows:
1. Cause: vascular claudication is due to arterial insufficiency (peripheral arterial disease); neurogenic claudication is due to compression of the cauda equina or nerve roots in lumbar spinal stenosis.
2. Relief: vascular pain is relieved within a few minutes simply by standing still; neurogenic pain needs sitting down or bending forward (lumbar flexion) and takes longer to settle.
3. Posture: vascular pain is not affected by posture; neurogenic pain is brought on by standing and walking upright (extension) and eased by flexion - patients walk stooped, can cycle, and walk uphill more easily than downhill.
4. Walking distance: vascular pain comes on at a fairly constant distance; neurogenic pain varies and may occur on standing alone.
5. Pulses and skin: in vascular claudication the foot pulses are weak or absent and the skin may be cool, pale, shiny and hairless with poor healing; in neurogenic claudication pulses and skin are normal.
6. Symptoms: vascular pain is cramping, usually in the calf (or buttock/ thigh); neurogenic symptoms are burning, numbness, tingling and weakness spreading from the back and buttock down the legs in a dermatomal pattern, often with back pain.
7. Tests: ankle-brachial index and Doppler are abnormal in vascular claudication; MRI shows spinal stenosis in neurogenic claudication."""),
    saq(4, T, """Answer the following on the drug Ibuprofen.
a) List the indications and uses of Ibuprofen. (2 marks)
b) List the side effects of Ibuprofen. (1 mark)
c) List the precautions when using Ibuprofen. (1 mark)
d) List the interactions of Ibuprofen. (1 mark)""",
        [("a) Any four (0.5 each): NSAID - analgesic, anti-inflammatory, antipyretic; mild to moderate pain (musculoskeletal pain, sprains and strains, back pain, post-operative and dental pain, headache); inflammatory joint disease (rheumatoid arthritis, osteoarthritis, ankylosing spondylitis); dysmenorrhoea; fever; soft-tissue injuries/ tendinitis, bursitis", 2),
         ("b) Any two (0.5 each): dyspepsia, nausea, heartburn, abdominal pain; peptic ulcer and GI bleeding; fluid retention/ raised BP; kidney impairment; rash/ hypersensitivity, bronchospasm; dizziness/ headache", 1),
         ("c) Any two (0.5 each): take with food; lowest effective dose for shortest time; caution/ avoid in peptic ulcer or GI bleeding history, asthma (NSAID-sensitive), kidney, liver or heart failure, hypertension, elderly, pregnancy (avoid in third trimester), bleeding disorders", 1),
         ("d) Any two (0.5 each): anticoagulants (warfarin) and antiplatelets/ aspirin - bleeding risk; other NSAIDs and corticosteroids - GI ulcer; antihypertensives (ACE inhibitors, ARBs) and diuretics - reduced effect, kidney injury; lithium and methotrexate - raised levels/ toxicity; SSRIs - bleeding; alcohol", 1)],
        """a) Ibuprofen is a non-steroidal anti-inflammatory drug (NSAID) that inhibits cyclo-oxygenase and so reduces prostaglandins; it is analgesic, anti-inflammatory and antipyretic. It is used for mild to moderate pain - musculoskeletal pain, sprains and strains, low back pain, post-operative and dental pain and headache; inflammatory joint conditions such as rheumatoid arthritis, osteoarthritis and ankylosing spondylitis; soft-tissue inflammation such as tendinitis and bursitis; dysmenorrhoea; and fever.
b) Side effects: indigestion, nausea, heartburn and abdominal pain; peptic ulcer and gastrointestinal bleeding; fluid retention and raised blood pressure; reduced kidney function; hypersensitivity reactions such as rash and bronchospasm; dizziness and headache.
c) Precautions: take it with or after food; use the lowest effective dose for the shortest time; avoid or use with caution in people with a history of peptic ulcer or bleeding, NSAID-sensitive asthma, kidney, liver or heart failure, hypertension, bleeding disorders, the elderly, and in pregnancy (avoid in the third trimester).
d) Interactions: anticoagulants such as warfarin, aspirin and other antiplatelet drugs and SSRIs increase the risk of bleeding; other NSAIDs and corticosteroids increase the risk of ulcers; it reduces the effect of antihypertensives and diuretics and, with ACE inhibitors or ARBs and diuretics, can cause kidney injury; it raises lithium and methotrexate levels (toxicity); alcohol increases stomach irritation."""),
]
C1 = """CASE I
Mr. Nado, a 52-year-old male is admitted in the ward with complaints of abdominal distension for the last four days, generalized weakness for last 14 days, decreased appetite and weight loss for over 15 days. On examination, the patient is conscious and oriented, no cyanosis or clubbing. The vitals recorded were: BP: 120/80, RR: 20 b/m, PR: 80 b/m and SpO2: 89% in RA. He is not diagnosed with any other conditions in the past. He is a chronic smoker, alcoholic, comes from low socioeconomic status, and is married. He doesn’t have any allergies to any medications.
The lab investigations revealed the following (see figure):
CBC - Hb 12 g/dL; RBC 3.2 million/microlitre; WBC 6700/mm3; ESR 20 mm/hr
LFT - SGOT 169; SGPT 162; ALP 58 (units printed as 'micro L', read as U/L); Albumin 3.1 g/dl; Globulin '21 gm' (as printed)
RFT - BUN 12 mg/dL; Sr. Cr. 0.7 mg/dL
The HBsAg was negative and ultrasonography showed coarse echo texture, enlarged liver mass and wall thickening of the gallbladder."""
C2 = """CASE II
A 70-year-old man, a known case of right limb weakness has been admitted to the ward with complaints of cough, fever, loss of appetite and decreased activity for a week. The family members deny any changes in his behaviour or his mental status. He has been diagnosed with left middle cerebral artery stroke due to hypertension. He underwent rehabilitation therapy in the physiotherapy outpatient department since he lives with his children near the hospital. Upon examination his power in the right hand is grossly 2/5 across all the joints with marked flexor tone and right leg has the power of 4/5 with less tone. He used a cane initially but he can now manage to walk independently without using walking aids. Investigation findings included increased cholesterol level in his lab report; A-fib in the ECG; and homogenous opacities on the upper lobe of his left lung in the chest X-ray. Other system evaluation was unremarkable."""
LABS = "/papers/me/tech3-physio-2019-labs.png"
Q += case("physio2019", 1, T, C1, image=LABS, items=[
    ("1. Define liver Cirrhosis.", 2,
     [("Chronic, irreversible (late-stage) liver disease in which liver cells are destroyed and replaced by diffuse fibrosis (scar tissue) and regenerative nodules (1)", 1),
      ("Distorting the normal architecture and blood flow, causing loss of liver function and portal hypertension; causes - alcohol, hepatitis B/ C, fatty liver (1)", 1)],
     """Liver cirrhosis is the late stage of chronic liver disease in which liver cells are progressively destroyed and replaced by diffuse fibrosis (scar tissue) and regenerative nodules. This distorts the normal lobular architecture and blood flow, leading to loss of liver function (liver failure) and portal hypertension. Common causes are chronic alcohol use, hepatitis B and C and non-alcoholic fatty liver disease."""),
    ("2. Mention four functions of liver.", 4,
     [("Any four (1 each): metabolism of carbohydrate (glycogen storage, gluconeogenesis), fat and protein; synthesis of plasma proteins (albumin, clotting factors); production of bile (fat digestion) and excretion of bilirubin; detoxification of drugs, alcohol, ammonia (urea formation); storage of vitamins (A, D, B12) and iron; immune function (Kupffer cells); hormone breakdown; heat production", 4)],
     """1. Metabolism: stores glucose as glycogen and releases it (glycogenolysis, gluconeogenesis) to keep blood sugar normal; metabolises fats and proteins.
2. Synthesis: makes plasma proteins such as albumin and most clotting factors (prothrombin, fibrinogen).
3. Bile production and excretion: forms bile for fat digestion and excretes bilirubin.
4. Detoxification: breaks down drugs, alcohol and hormones and converts ammonia to urea.
(Others: storage of vitamins A, D, B12 and iron; immune defence by Kupffer cells; heat production.)"""),
    ("3. What are the cardinal signs or clinical manifestations of liver disease?", 4,
     [("Any eight (0.5 each): jaundice; ascites/ abdominal distension; peripheral oedema; fatigue, weakness, anorexia, weight loss; hepatomegaly/ splenomegaly; spider naevi; palmar erythema; gynaecomastia, testicular atrophy; easy bruising/ bleeding; caput medusae, varices, haematemesis; pruritus; clubbing/ leukonychia; hepatic encephalopathy - confusion, flapping tremor (asterixis); dark urine, pale stools", 4)],
     """The main clinical manifestations are: jaundice (yellow skin and sclera, dark urine, pale stools, itching); ascites and abdominal distension, with peripheral oedema; fatigue, weakness, loss of appetite and weight loss; an enlarged (or later shrunken) liver and enlarged spleen; skin signs - spider naevi, palmar erythema, leukonychia and clubbing; easy bruising and bleeding (low clotting factors); signs of portal hypertension - caput medusae, oesophageal varices and vomiting of blood; hormonal changes - gynaecomastia and testicular atrophy in men; and hepatic encephalopathy - confusion, drowsiness and flapping tremor (asterixis)."""),
    ("4. What are the stages of liver failure?", 2,
     [("Stages of (alcoholic/ chronic) liver disease (0.5 each): 1. inflammation/ fatty liver (steatosis, hepatitis); 2. fibrosis (scarring); 3. cirrhosis (compensated then decompensated); 4. end-stage liver disease/ liver failure (may progress to liver cancer)", 2)],
     """Chronic liver disease progresses in stages: (1) inflammation - fatty liver (steatosis) and hepatitis, when the liver is enlarged and tender but damage can still be reversed; (2) fibrosis - scar tissue starts to replace healthy tissue; (3) cirrhosis - severe scarring with nodules, first compensated (few symptoms) and then decompensated (ascites, jaundice, bleeding, encephalopathy); and (4) end-stage liver disease or liver failure, which may also lead to hepatocellular carcinoma. (Clinically liver failure is also divided into acute and chronic, and its severity is graded by the Child-Pugh or MELD score.)"""),
    ("5. How will you ensure and institute safe mobility program for such patients?", 4,
     [("Assess first: vital signs, SpO2 (89% on room air - give supplemental oxygen as prescribed and monitor; stop if SpO2 falls below about 88-90%), fatigue, muscle strength, balance and fall risk, ascites, oedema, encephalopathy/ confusion, bleeding risk and platelets", 1.5),
      ("Start low and progress gradually: bed exercises, sitting, standing, walking short distances with rest; low-intensity, short frequent sessions; Borg/ RPE 11-13", 1),
      ("Safety measures: assist/ walking aid, non-slip footwear, clear environment, avoid falls (bleeding risk), avoid Valsalva and heavy lifting/ abdominal strain (varices, ascites), monitor during and after, stop signs - dyspnoea, dizziness, chest pain, confusion", 1.5)],
     """Before mobilising I would assess Mr. Nado's vital signs and oxygen saturation (89% on room air is low, so mobilise only with supplemental oxygen as prescribed and keep SpO2 at or above about 90%), his level of fatigue, muscle strength, balance and risk of falls, the size of the ascites and leg oedema, any confusion (encephalopathy) and his bleeding risk (platelets, clotting).
The programme starts at a low level and progresses gradually: breathing exercises and active limb exercises in bed, then sitting out of bed, standing, and walking short distances with rest periods, in short, frequent sessions at light intensity (Borg rating of perceived exertion about 11-13), increasing time and distance as tolerated.
For safety he walks with a therapist's assistance or a walking frame, in non-slip footwear, in an uncluttered area; falls are avoided because of bleeding risk; he avoids breath-holding, straining and heavy lifting (varices and ascites); and SpO2, pulse and symptoms are monitored during and after activity. The session is stopped if he becomes breathless, dizzy, sweaty, confused or has chest pain or a fall in SpO2."""),
    ("6. What are the guiding principles of starting rehabilitation in acute stage for such patients?", 5,
     [("Medical stability and team approach: start when stable, after discussing with the doctor; review lab results (Hb, platelets, INR, electrolytes, albumin), SpO2, oxygen needs; work with the team", 1),
      ("Individual assessment and goals: assess function, strength, endurance, nutrition, cognition; set realistic short-term goals with patient and family", 1),
      ("Start low, go slow: low-intensity, short frequent sessions, gradual progression; energy conservation; adequate rest; avoid fatigue", 1),
      ("Safety and precautions: monitor vital signs/ SpO2; bleeding risk, falls, ascites, oedema, skin care; avoid Valsalva; positioning", 1),
      ("Prevent complications and holistic care: breathing exercises and chest care, prevent DVT, pressure sores, deconditioning; nutrition support; patient education - stop alcohol and smoking; psychosocial support", 1)],
     """1. Medical stability and teamwork: start rehabilitation once the patient is medically stable and after discussion with the doctor; review haemoglobin, platelets, clotting, electrolytes, albumin and oxygen needs; work as part of the multidisciplinary team.
2. Individual assessment and realistic goals: assess function, strength, endurance, breathing, nutrition and cognition, and set short-term, achievable goals with the patient and family.
3. Start low, go slow: begin with low-intensity, short, frequent sessions and progress gradually, with rest periods and energy conservation, avoiding exhaustion.
4. Safety: monitor vital signs and SpO2 before, during and after exercise; take precautions for bleeding, falls, ascites, oedema and fragile skin; avoid breath-holding and straining; position to ease breathing.
5. Prevention and holistic care: breathing exercises and chest clearance to prevent chest infection; early mobility to prevent DVT, pressure injuries and deconditioning; support good nutrition; educate about stopping alcohol and smoking; and give psychological and social support."""),
    ("7. Define jaundice. Draw a clear and labelled diagram of hepatobiliary tree.", 4,
     [("Definition: yellow discoloration of the skin, sclera and mucous membranes due to raised serum bilirubin (above about 2-3 mg/dl) (1)", 1),
      ("Diagram (3): liver with right and left hepatic ducts -> common hepatic duct; gallbladder and cystic duct; common bile duct (cystic + common hepatic); pancreatic duct joining at the ampulla of Vater/ sphincter of Oddi into the duodenum; clear labels (about 0.5 each for six correct labels)", 3)],
     """Jaundice is yellow discoloration of the skin, sclera and mucous membranes caused by a raised level of bilirubin in the blood (hyperbilirubinaemia, usually visible above about 2-3 mg/dl). It may be pre-hepatic (haemolytic), hepatic (hepatocellular) or post-hepatic (obstructive).
Diagram of the hepatobiliary tree (labelled): the liver with the right and left hepatic ducts joining to form the common hepatic duct; the gallbladder with its cystic duct; the cystic duct joining the common hepatic duct to form the common bile duct; the common bile duct passing behind the duodenum and through the head of the pancreas, where it joins the main pancreatic duct at the ampulla of Vater (hepatopancreatic ampulla), opening into the second part of the duodenum through the sphincter of Oddi (major duodenal papilla). (The diagram is drawn and uploaded as a photo.)"""),
    ("8. List four Physiotherapy Goals for such warded patients.", 4,
     [("Any four (1 each): improve oxygenation and lung function, clear secretions and prevent chest complications (SpO2 89%); maintain/ improve muscle strength and prevent deconditioning; improve functional mobility and independence in bed mobility, transfers and walking; improve endurance/ exercise tolerance with energy conservation; prevent complications of bed rest - DVT, pressure sores, contractures; prevent falls and improve balance; reduce oedema; educate on lifestyle - alcohol, smoking, activity", 4)],
     """1. Improve oxygenation and lung function and prevent chest complications - breathing exercises, positioning, airway clearance (his SpO2 is 89%).
2. Maintain and improve muscle strength and prevent deconditioning and muscle wasting.
3. Improve functional mobility and independence in bed mobility, transfers and walking, with improved balance and prevention of falls.
4. Prevent complications of bed rest such as deep vein thrombosis, pressure injuries and contractures, and improve endurance through graded activity with energy conservation (and educate him on stopping alcohol and smoking)."""),
    ("9. What gait abnormalities will you observe in patients with distended abdomen? Which group of muscles will you focus to strengthen?", 2,
     [("Gait (1): shift of centre of gravity forward -> increased lumbar lordosis and backward lean of the trunk; wide base of support, short slow steps, waddling/ side-to-side sway, reduced trunk rotation and arm swing; poor balance", 1),
      ("Muscles (1): core/ trunk muscles - abdominals (as tolerated) and back extensors, plus hip extensors and abductors (gluteus maximus, medius) and quadriceps for stability", 1)],
     """With a distended abdomen the centre of gravity shifts forward, so the patient leans the trunk backward with an increased lumbar lordosis; he walks with a wide base of support, short slow steps and a waddling, side-to-side sway, with reduced trunk rotation and arm swing and poor balance (similar to late pregnancy). Strengthening focuses on the trunk/ core muscles - the back extensors and, as tolerated, the abdominals - and the hip extensors and abductors (gluteus maximus and medius) and quadriceps to stabilise the pelvis and improve gait."""),
    ("10. The patient complained of tingling and numbness while you made him walk around the bed. Explain the patho-physiology of the complaint.", 2,
     [("Alcoholic peripheral neuropathy: direct toxic effect of alcohol and its metabolite acetaldehyde on peripheral nerves plus nutritional deficiency (thiamine/ B1, B12, folate) -> axonal degeneration and demyelination, starting in the longest nerves (feet) - stocking-glove distribution (1)", 1),
      ("Damaged sensory fibres fire abnormally/ conduct poorly -> paraesthesia (tingling) and numbness, worse on weight-bearing/ walking; liver disease (toxins, malnutrition) and low SpO2/ ischaemia add to it (1)", 1)],
     """The likely cause is alcoholic peripheral neuropathy. Chronic alcohol and its metabolite acetaldehyde are directly toxic to peripheral nerves, and alcoholics are often deficient in thiamine (vitamin B1), B12, folate and other nutrients, which nerves need. This leads to axonal degeneration and demyelination, first in the longest nerve fibres, so symptoms start in the feet in a 'stocking' distribution. Damaged sensory fibres conduct poorly and fire abnormally, producing tingling (paraesthesia) and numbness, which are noticed on weight-bearing and walking. Liver failure (toxins, malnutrition) and poor oxygenation may add to the nerve dysfunction; it also impairs balance and increases the risk of falls."""),
    ("11. Mention four conditions besides alcohol that can cause liver disease.", 4,
     [("Any four (1 each): viral hepatitis (B, C, also A, E); non-alcoholic fatty liver disease (obesity, diabetes); drugs and toxins (paracetamol overdose, anti-TB drugs, herbal medicines, aflatoxin); autoimmune hepatitis; primary biliary cholangitis/ primary sclerosing cholangitis/ biliary obstruction (gallstones); genetic/ metabolic - haemochromatosis, Wilson's disease, alpha-1 antitrypsin deficiency; liver cancer; heart failure (congestive hepatopathy); parasites", 4)],
     """1. Viral hepatitis - hepatitis B and C (chronic), also A and E (acute).
2. Non-alcoholic fatty liver disease, linked to obesity, diabetes and high cholesterol.
3. Drugs and toxins - paracetamol overdose, anti-tuberculosis drugs, some herbal medicines, aflatoxin.
4. Autoimmune and biliary diseases - autoimmune hepatitis, primary biliary cholangitis, primary sclerosing cholangitis, gallstone obstruction.
(Others: inherited conditions such as haemochromatosis and Wilson's disease, liver cancer, and congestive heart failure.)"""),
    ("12. The literature says that fatty liver with alcohol consumption will increase the risk of ALD. As a physiotherapist, what advice will you give to the patient?", 3,
     [("Stop alcohol completely (abstinence is the most important step - fatty liver can reverse); refer/ seek help - counselling, de-addiction services, support groups, family support (1)", 1),
      ("Regular physical activity - aerobic exercise (walking, cycling) about 150 min/ week plus resistance exercise, increased gradually; reduce sedentary time; weight control (1)", 1),
      ("Healthy diet as advised by the dietitian (balanced, adequate protein, less fat and sugar), stop smoking, avoid unnecessary drugs/ herbal remedies, regular follow-up (1)", 1)],
     """I would advise Mr. Nado to stop drinking alcohol completely - abstinence is the single most important step and fatty liver can still reverse - and help him get support through counselling, de-addiction services and his family. I would encourage regular physical activity: moderate aerobic exercise such as brisk walking or cycling, building up gradually to about 150 minutes a week, plus simple resistance exercises twice a week, and less sitting time, to reduce liver fat, keep a healthy weight and improve fitness. I would also advise a healthy balanced diet as guided by the dietitian, stopping smoking, avoiding unnecessary medicines and herbal remedies, and attending regular follow-up."""),
    ("13. Changing the lifestyle of patient is important to promote health. What is the difference between the sedentary lifestyle and physical inactivity?", 3,
     [("Sedentary behaviour/ lifestyle: any waking behaviour in a sitting, reclining or lying posture with very low energy expenditure (1.5 METs or less) - e.g. long sitting, TV, screens, driving (1)", 1),
      ("Physical inactivity: not meeting recommended physical activity levels - less than 150 minutes of moderate (or 75 min vigorous) activity per week for adults (WHO) (1)", 1),
      ("They are different and independent: a person can be physically active (meet guidelines) yet sedentary for most of the day, or inactive without sitting much; both are health risks, so advise both to move more and to sit less/ break up sitting (1)", 1)],
     """A sedentary lifestyle (sedentary behaviour) means spending much of the waking day sitting, reclining or lying with very low energy expenditure (1.5 METs or less) - for example long hours of sitting, watching television, using screens or driving. Physical inactivity means not doing enough physical activity to meet recommendations - for adults less than 150 minutes of moderate-intensity (or 75 minutes of vigorous) activity a week, as defined by WHO. The two are separate risk factors: a person can exercise enough each week and still be sedentary for most of the day, or can be inactive without sitting much. So advice should cover both - do more physical activity and sit less, breaking up long periods of sitting."""),
    ("14. Mention three medical complications the patient will develop if he does not stop drinking alcohol?", 3,
     [("Any three (1 each): progression to cirrhosis and liver failure; portal hypertension with ascites and bleeding oesophageal varices; hepatic encephalopathy; hepatocellular carcinoma; alcoholic hepatitis; pancreatitis; cardiomyopathy, hypertension, arrhythmias; peripheral neuropathy, Wernicke-Korsakoff syndrome; gastritis/ peptic ulcer; malnutrition; cancers of mouth, throat, oesophagus; infections; death", 3)],
     """If he continues to drink, Mr. Nado is likely to develop: (1) progression to decompensated cirrhosis and liver failure, with worsening ascites, jaundice and hepatic encephalopathy; (2) portal hypertension with bleeding oesophageal varices, which can be fatal; and (3) liver cancer (hepatocellular carcinoma). Other complications are alcoholic hepatitis, pancreatitis, cardiomyopathy and arrhythmias, worsening peripheral neuropathy, Wernicke-Korsakoff syndrome, malnutrition and infections."""),
    ("15. If the patient scored very badly on Child Pugh Score which measures the prognosis of patient, mention three ways to break the news to family members or the patient?", 2,
     [("Any three good practices (SPIKES protocol), about 0.67 each: right setting - private, quiet, seated, enough time, family present if the patient wishes; find out what they know/ want to know; warn and give information clearly and honestly in simple language, small amounts, no jargon; show empathy - allow silence, emotions, listen; check understanding, answer questions; plan next steps, hope and support, follow-up/ referral to doctor/ counsellor; (physiotherapist works with the doctor who leads)", 2)],
     """Bad news is best given by the treating doctor with the team, using a structured approach such as SPIKES:
1. Choose the right setting: a quiet, private place, seated, with enough time and the family members the patient wants present.
2. Find out what the patient and family already know and how much they want to know, give a warning that serious news is coming, and then give the information honestly and clearly, in simple words and small amounts, without medical jargon.
3. Respond with empathy - allow silence and emotions, listen and acknowledge feelings - then check understanding, answer questions and agree on a plan with continued support (symptom care, counselling, follow-up)."""),
    ("16. Provide three pieces of advice to people with chronic alcohol user.", 2,
     [("Any three (about 0.67 each): stop or cut down alcohol - seek help from health worker, counselling, de-addiction centre, support groups; do not stop suddenly without medical advice if heavily dependent (withdrawal risk); eat a balanced, nutritious diet and take vitamins (thiamine) as advised; regular health check-ups (liver tests); regular physical activity; avoid drinking and driving; stop smoking; involve family support; avoid self-medication (paracetamol/ herbal) with alcohol", 2)],
     """1. Stop or cut down drinking, with help: talk to a health worker, counsellor or de-addiction service and involve the family; heavy drinkers should not stop suddenly without medical advice because of the risk of withdrawal.
2. Look after your health: eat regular, nutritious meals and take vitamins (such as thiamine) if prescribed, be physically active, stop smoking and have regular health check-ups including liver tests.
3. Stay safe: never drink and drive, avoid mixing alcohol with medicines (paracetamol, sleeping pills) or herbal remedies, and seek help early for warning signs such as yellow eyes, swelling of the abdomen or vomiting blood."""),
])
Q += case("physio2019", 2, T, C2, items=[
    ("1. What is WHO definition of Stroke?", 2,
     [("WHO: rapidly developing clinical signs of focal (or global) disturbance of cerebral function (1), lasting more than 24 hours or leading to death, with no apparent cause other than vascular origin (1)", 2)],
     """According to the WHO, a stroke is 'rapidly developing clinical signs of focal (or global) disturbance of cerebral function, with symptoms lasting 24 hours or longer or leading to death, with no apparent cause other than of vascular origin'."""),
    ("2. Differentiate between CVA and Transient Ischaemic Attack.", 2,
     [("CVA (stroke): neurological deficit lasting more than 24 hours (or causing death) with permanent brain damage/ infarction on imaging (1)", 1),
      ("TIA: temporary episode of focal neurological dysfunction from ischaemia, usually resolving within minutes to an hour and fully within 24 hours, with no infarction on imaging; a warning sign of stroke (1)", 1)],
     """A cerebrovascular accident (stroke) causes a focal neurological deficit that lasts more than 24 hours or leads to death and causes permanent brain damage - an infarct or haemorrhage can be seen on imaging. A transient ischaemic attack (TIA) is a brief episode of focal neurological dysfunction caused by temporary ischaemia of the brain, spinal cord or retina; symptoms usually last minutes to an hour and resolve completely within 24 hours, with no infarction on imaging. A TIA is a warning sign: the risk of stroke is high in the following days, so urgent assessment is needed."""),
    ("3. Explain patho-physiology of A-Fib and ischaemic Stroke.", 2,
     [("In AF the atria quiver irregularly instead of contracting -> blood stagnates, especially in the left atrial appendage -> clot (thrombus) forms (Virchow's stasis) (1)", 1),
      ("The clot breaks off (embolus), travels through the left ventricle and aorta into the carotid and cerebral arteries - commonly the middle cerebral artery - and blocks it -> ischaemia and infarction of the brain tissue it supplies (cardioembolic stroke) (1)", 1)],
     """In atrial fibrillation the atria fibrillate (quiver) irregularly instead of contracting effectively, so blood flows sluggishly and stagnates, especially in the left atrial appendage. Stasis allows a thrombus to form. A piece of this clot can break off as an embolus, pass through the left ventricle into the aorta and up the carotid artery into the brain, where it lodges in a cerebral artery - most often the middle cerebral artery. The blocked artery stops blood flow, the brain tissue it supplies becomes ischaemic and, within minutes to hours, infarcts, producing a cardioembolic ischaemic stroke. AF increases stroke risk about five times, so anticoagulation is used for prevention."""),
    ("4. What could have led to abnormal findings in his Chest X-ray which was clinically explained by cough, fever and body ache? Give a reason.", 2,
     [("Pneumonia (lobar consolidation of the left upper lobe) - most likely aspiration pneumonia (1)", 1),
      ("Reason: post-stroke dysphagia/ impaired cough and swallow lets food, fluid or secretions enter the airway; reduced activity, age and weak cough add to the risk (1) (tuberculosis is a differential for upper-lobe opacity - sputum tests)", 1)],
     """The homogeneous opacity in the left upper lobe with cough, fever and body ache suggests pneumonia (lobar consolidation), most likely aspiration pneumonia. After a stroke, swallowing may be impaired (dysphagia) and cough reflexes weakened, so food, fluids or secretions enter the airway; old age, reduced activity and poor chest expansion add to the risk. Pulmonary tuberculosis should also be excluded (upper-lobe opacity) with sputum tests."""),
    ("5. Can you predict the complete blood count abnormalities in this case? Give a reason.", 2,
     [("Raised white blood cell count (leucocytosis) with neutrophilia (1)", 1),
      ("Because of bacterial infection (pneumonia); ESR/ CRP may also be raised; mild anaemia of chronic disease possible (1)", 1)],
     """I would expect a raised total white blood cell count (leucocytosis) with a high proportion of neutrophils (neutrophilia), because the pneumonia is most likely bacterial. ESR and CRP would also be raised; a mild anaemia of chronic disease or poor intake is possible."""),
    ("6. State why MCA Stroke is more common. Explain briefly.", 2,
     [("The middle cerebral artery is the largest branch of the internal carotid artery and a direct continuation of it (1)", 1),
      ("So it receives most of the carotid blood flow (about 80% of the hemisphere's supply) and emboli from the heart/ carotids pass straight into it; it supplies a large territory, so blockage is common and noticed (1)", 1)],
     """The middle cerebral artery is the largest branch of the internal carotid artery and runs almost straight on from it. It therefore carries most of the internal carotid blood flow and supplies a large area of the lateral hemisphere and deep structures (including the internal capsule). Emboli from the heart (as in AF) or from carotid plaques follow the main flow straight into the MCA, and its large territory means blockages are common and produce obvious deficits."""),
    ("7. Mention at least five guiding principles of neuro-rehabilitation.", 5,
     [("Any five (1 each): early start once medically stable; patient-centred, goal-directed (SMART goals with patient and family); multidisciplinary team approach; task-specific, functional training; high repetition and intensity (practice, dosage); use of neuroplasticity - motor learning principles (feedback, variability, progression); active participation and motivation; prevention of secondary complications (contracture, shoulder pain, pressure sores, aspiration); compensation when recovery is limited - assistive devices, environment; regular outcome measurement; family/ caregiver education and community reintegration", 5)],
     """1. Early start: begin rehabilitation as soon as the patient is medically stable.
2. Patient-centred and goal-directed: set specific, measurable goals together with the patient and family.
3. Multidisciplinary teamwork: physiotherapy, occupational and speech therapy, nursing and medical care work together.
4. Task-specific, functional training with enough repetition and intensity, using motor learning principles (practice, feedback, progression) to drive neuroplasticity.
5. Active participation and motivation of the patient.
6. Prevention of secondary complications - contractures, shoulder pain, pressure sores, aspiration, falls and deconditioning.
7. Compensation and adaptation when recovery is limited - assistive devices, orthoses, home modification.
8. Regular reassessment with outcome measures, and education of caregivers for discharge and community reintegration."""),
    ("8. Predict the pattern of movement of his right upper limb in this case. Explain briefly.", 2,
     [("Flexor synergy pattern of the upper limb: shoulder retraction/ elevation, abduction and internal rotation (adduction), elbow flexion, forearm pronation (or supination in pure flexor synergy), wrist and finger flexion (1)", 1),
      ("Reason: left MCA stroke -> upper motor neuron lesion with arm affected more than leg, marked flexor tone (spasticity) and weakness (2/5), so movement occurs in mass flexor synergy (Brunnstrom stage 2-3) (1)", 1)],
     """His right upper limb is likely to move in the flexor synergy (typical hemiplegic posture): scapular retraction and elevation, shoulder adduction and internal rotation, elbow flexion, forearm pronation, and wrist and finger flexion. This is because the left MCA stroke is an upper motor neuron lesion in which the arm is affected more than the leg; the arm has power of 2/5 with marked flexor tone (spasticity), so voluntary movement occurs as a mass flexor pattern rather than isolated joint movement (about Brunnstrom stage 2-3)."""),
    ("9. Explain in detail the chief components of neurological assessment.", 10,
     [("Subjective: history - presenting complaint, onset, course, past history, risk factors, medications, social/ home situation, patient's goals (1)", 1),
      ("Observation and general: posture, attitude of limbs, wasting, oedema, aids; vital signs; level of consciousness (GCS) and higher mental functions - orientation, memory, attention, speech/ language, perception, cognition (MMSE) (1.5)", 1.5),
      ("Cranial nerves including vision, facial movement, swallowing (1)", 1),
      ("Motor: tone (MAS for spasticity), power (MRC/ Oxford), ROM, reflexes - deep tendon, superficial, Babinski; involuntary movements (2)", 2),
      ("Sensory: superficial (touch, pain, temperature), deep (proprioception, vibration), cortical (stereognosis, two-point discrimination) (1.5)", 1.5),
      ("Coordination and balance: finger-nose, heel-shin, dysdiadochokinesia; sitting/ standing balance (Berg); motor recovery stage (Brunnstrom), voluntary control (1.5)", 1.5),
      ("Function and outcome: gait analysis, transfers, ADL (Barthel/ FIM), outcome measures; problem list, goals (ICF) (1.5)", 1.5)],
     """A neurological assessment has the following components:
1. Subjective examination: presenting complaint, onset (sudden or gradual), progression, past history, risk factors (hypertension, AF, high cholesterol, smoking), medications, previous function, home and social situation, and the patient's own goals.
2. General observation and vital signs: posture and attitude of the limbs, muscle wasting, oedema, deformities, use of aids; blood pressure, pulse, breathing and oxygen saturation.
3. Higher mental functions: level of consciousness (Glasgow Coma Scale), orientation, attention, memory, communication (aphasia, dysarthria), perception (neglect, apraxia) and cognition (e.g. MMSE).
4. Cranial nerves: vision and visual fields, eye movements, facial sensation and movement, hearing, swallowing, tongue and palate.
5. Motor examination: muscle tone (hypotonia, spasticity graded with the Modified Ashworth Scale, rigidity), muscle power (MRC/ Oxford 0-5), range of motion and contractures, deep tendon reflexes, superficial reflexes and the plantar (Babinski) response, clonus, and involuntary movements; stage of motor recovery (Brunnstrom) and selective control.
6. Sensory examination: superficial sensation (light touch, pain, temperature), deep sensation (joint position sense, vibration) and cortical sensation (stereognosis, two-point discrimination, graphaesthesia).
7. Coordination and balance: finger-nose and heel-shin tests, rapid alternating movements; sitting and standing balance (e.g. Berg Balance Scale), postural reactions.
8. Functional assessment: bed mobility, transfers, gait analysis (pattern, speed, aids), upper limb function, activities of daily living (Barthel Index, FIM).
9. Analysis: problem list using the ICF (impairments, activity limitations, participation restrictions), goals and treatment plan, with baseline outcome measures for re-evaluation."""),
    ("10. Draw a clear and labeled diagram of the brain showing the primary functional areas of brain.", 5,
     [("Lateral view of the cerebral hemisphere correctly drawn with frontal, parietal, temporal and occipital lobes, central and lateral sulci, cerebellum and brainstem (1)", 1),
      ("Labelled functional areas (0.5 each, any eight): primary motor cortex (precentral gyrus, area 4); premotor area (6); prefrontal cortex (personality, judgement); Broca's motor speech area (44, 45); primary somatosensory cortex (postcentral gyrus, 3,1,2); somatosensory association area; Wernicke's area (22); primary auditory cortex (41, 42); primary visual cortex (17) and visual association; frontal eye field (8); cerebellum - coordination", 4)],
     """The diagram is a lateral view of the left cerebral hemisphere showing the frontal, parietal, temporal and occipital lobes separated by the central sulcus and lateral (Sylvian) fissure, with the cerebellum and brainstem below. Labelled functional areas: the primary motor cortex in the precentral gyrus (area 4, voluntary movement of the opposite side), the premotor cortex in front of it (area 6, planning movement), the frontal eye field (area 8), the prefrontal cortex (personality, judgement, planning), Broca's motor speech area in the inferior frontal gyrus (areas 44, 45); the primary somatosensory cortex in the postcentral gyrus (areas 3, 1, 2) and the somatosensory association area behind it; the primary auditory cortex in the superior temporal gyrus (areas 41, 42) and Wernicke's area for understanding language (area 22); the primary visual cortex in the occipital lobe (area 17) with the visual association areas (18, 19); and the cerebellum for coordination and balance. (The diagram is drawn and uploaded as a photo.)"""),
    ("11. Describe speech and swallowing assessment for the patient described in the case above.", 2,
     [("Speech/ communication (1): comprehension (follows commands), expression (naming, fluency, repetition), reading/ writing for aphasia (left MCA - dominant hemisphere); articulation for dysarthria; refer to speech-language therapist", 1),
      ("Swallowing (1): alertness, sitting upright; oral motor exam - lip, tongue, palate, voluntary cough, voice quality; bedside water swallow test (e.g. sips then 50-100 ml) watching for cough, wet voice, delay, drop in SpO2; if failed - nil by mouth, SLT, videofluoroscopy/ FEES; especially as aspiration pneumonia suspected", 1)],
     """Speech: because this is a left (dominant hemisphere) MCA stroke, I would screen for aphasia - comprehension (following one-, two- and three-step commands), expression (naming objects, fluency, repetition), reading and writing - and for dysarthria (clarity of articulation, voice, breath support), and refer to the speech-language therapist.
Swallowing: with the patient alert and sitting upright, check lip, tongue and palate movement, voluntary cough and voice quality, then do a bedside water swallow screen (teaspoons of water, then a larger amount) watching for coughing, choking, a wet or gurgly voice, delayed swallow or a drop in SpO2. If he fails, he is kept nil by mouth and referred for a full swallowing assessment (videofluoroscopy or FEES) - especially important since aspiration pneumonia is suspected."""),
    ("12. What will be his short term and long-term goals?", 3,
     [("Short-term goals (any three, 0.5 each): clear chest secretions, improve air entry and SpO2, resolve pneumonia; safe swallowing/ prevent aspiration; maintain ROM of right arm, reduce flexor tone and prevent contracture and shoulder pain; improve right arm/ hand activation; regain pre-admission mobility and endurance", 1.5),
      ("Long-term goals (any three, 0.5 each): functional use of right upper limb in ADLs (assisted or bimanual); independence in ADLs and safe independent community walking; improved fitness and endurance; prevent recurrence - control BP, AF, cholesterol, active lifestyle; family education and participation in social life", 1.5)],
     """Short-term goals (during this admission): clear chest secretions, improve air entry and oxygenation and help resolve the pneumonia; ensure safe swallowing and prevent further aspiration; maintain range of motion of the right arm, reduce flexor tone and prevent contractures and shoulder pain; encourage active movement of the right arm and hand; and regain his previous level of mobility and endurance after a week of reduced activity.
Long-term goals: functional use of the right upper limb in daily activities (at least as an assisting hand); independence in self-care and safe independent walking in the community; better fitness and endurance; prevention of another stroke through control of blood pressure, AF and cholesterol and an active lifestyle; and educated family support with participation in family and social life."""),
    ("13. How will you differentiate between ischemia and bleed on Computer Tomographic Scan of human brain? Explain briefly.", 2,
     [("Ischaemic infarct: hypodense (dark) area in a vascular territory; may look normal in the first hours (early signs - loss of grey-white differentiation, hyperdense MCA sign); becomes clearer after 24-48 h (1)", 1),
      ("Haemorrhage: hyperdense (bright/ white) area seen immediately, with possible mass effect, midline shift, surrounding oedema or blood in ventricles (1); CT is done first to exclude bleeding before thrombolysis", 1)],
     """On a non-contrast CT, fresh blood appears hyperdense (bright, white) immediately after an intracerebral haemorrhage, often with surrounding oedema, mass effect or midline shift and sometimes blood in the ventricles. An ischaemic infarct appears hypodense (dark) in the territory of the blocked artery; in the first few hours the CT may look normal or show only early signs (loss of grey-white differentiation, a hyperdense middle cerebral artery sign), and the dark area becomes clear after 24-48 hours. This is why CT is done first - to exclude bleeding before thrombolysis."""),
    ("14. How will you differentiate between spasticity and rigidity?", 2,
     [("Spasticity: upper motor neuron (pyramidal) lesion; velocity-dependent increase in tone; clasp-knife phenomenon; affects antigravity muscles (UL flexors, LL extensors); exaggerated reflexes, clonus, Babinski positive (1)", 1),
      ("Rigidity: extrapyramidal (basal ganglia) lesion, e.g. Parkinson's; not velocity dependent - uniform resistance through the range in both directions (agonist and antagonist); lead-pipe or cogwheel (with tremor); reflexes normal (1)", 1)],
     """Spasticity follows an upper motor neuron (pyramidal) lesion such as stroke: the increased resistance is velocity-dependent (greater with faster stretch), shows a clasp-knife release, mainly affects the antigravity muscles (arm flexors, leg extensors) and comes with brisk reflexes, clonus and a positive Babinski sign. Rigidity follows an extrapyramidal (basal ganglia) lesion such as Parkinson's disease: the resistance is not velocity-dependent but uniform throughout the range in both directions (flexors and extensors) - 'lead-pipe', or 'cogwheel' when tremor is superimposed - and reflexes are normal."""),
    ("15. What are the benefits of using outcome measures? Explain any two outcome measures to explain patient’s improved chest clearance and right upper limb movement pattern. (1+1.5+1.5 marks)", 4,
     [("Benefits (any two, 0.5 each): objective baseline and measurement of change/ effectiveness; guide goal setting and treatment planning; communication between team/ documentation; motivate patient; evidence-based practice, audit, research", 1),
      ("Chest clearance measure (1.5): e.g. auscultation and SpO2/ respiratory rate, sputum volume and character, chest X-ray, peak cough flow, Breathlessness (Borg/ MRC dyspnoea) - name, what it measures, how/ interpretation", 1.5),
      ("Upper limb measure (1.5): e.g. Fugl-Meyer Assessment upper extremity (0-66), Action Research Arm Test (0-57), Modified Ashworth Scale for tone, Brunnstrom stage, MRC power, Motor Assessment Scale - name, what it measures, how/ interpretation", 1.5)],
     """Benefits of outcome measures: they give an objective baseline and show change over time, so the effectiveness of treatment can be judged; they help set goals and plan or modify treatment; they improve communication and documentation within the team; they motivate the patient by showing progress; and they support evidence-based practice, audit and research.
Chest clearance: a combination of objective respiratory measures - oxygen saturation and respiratory rate, auscultation (air entry, crackles), the amount and colour of sputum produced, peak cough flow (an effective cough is above about 270 L/min) and the chest X-ray. Improvement is shown by higher SpO2 on less oxygen, a normal respiratory rate, clearer breath sounds, less and clearer sputum, a stronger cough and resolution of the left upper lobe opacity.
Right upper limb movement: the Fugl-Meyer Assessment, upper extremity motor section (0-66), scores reflex activity, movement within and out of synergy, wrist, hand and coordination; a rising score shows recovery from the flexor synergy pattern toward isolated movement. (Alternatives: Action Research Arm Test, 0-57, for grasp, grip, pinch and gross movement; Modified Ashworth Scale for tone; Brunnstrom stages.)"""),
    ("16. What are common neuro-physiotherapeutic approaches that you will apply to this patient to improve his upper limb power and better swallowing?", 3,
     [("Upper limb (any three approaches with brief use, 0.5 each, max 2): Bobath/ neurodevelopmental treatment - inhibit flexor tone, facilitate normal movement; PNF - diagonal patterns, rhythmic initiation; Brunnstrom movement therapy; motor relearning programme/ task-oriented training; constraint-induced movement therapy (if some wrist/ finger extension); functional electrical stimulation/ NMES; mirror therapy; Rood's sensory stimulation; strengthening with resistance", 2),
      ("Swallowing (1): with the speech therapist - oro-motor exercises (lip, tongue, jaw), Rood's stimulation (ice, brushing, pressure) for facilitation, positioning (upright, chin tuck), compensatory strategies, NMES for swallowing (VitalStim), Shaker/ Mendelsohn exercises", 1)],
     """Upper limb power and movement: the Bobath (neurodevelopmental) approach to reduce flexor tone (reflex-inhibiting positions, weight-bearing through the arm) and facilitate normal movement patterns; PNF diagonal patterns with techniques such as rhythmic initiation and repeated contractions; Brunnstrom movement therapy to use and then break out of synergies; the motor relearning programme and task-oriented training with high repetition; constraint-induced movement therapy once some wrist and finger extension returns; functional or neuromuscular electrical stimulation of the wrist and finger extensors; mirror therapy; and graded strengthening.
Swallowing (with the speech-language therapist): oro-motor exercises for lips, tongue and jaw; Rood's sensory stimulation (icing, brushing, pressure) to facilitate the oral and pharyngeal muscles; upright positioning with a chin tuck and safe swallowing strategies; exercises such as the Shaker and Mendelsohn manoeuvres; and neuromuscular electrical stimulation for dysphagia where available."""),
])

PATTERN = STANDARD
