"""ME Technical Paper III (Subject Specialisation Paper), Physiotherapy, BCSE 2023 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2025 Physiotherapy paper (the latest), so it is ADDED to the pattern.
Short answer 1 printed no part marks: five parts x 1 mark. Case I's 14 small questions are grouped into 5 parts and
Case II's 12 into 6 parts (marks unchanged).
Repeat (already in the bank; recorded as a 2023 appearance): MCQ 30 (meningocele).
Replaced by new MCQs (marked new): 2 (age of pretend play - sources differ), 3 (Brunnstrom hand stage - V and VI both
defensible), 8 (most important vital sign - several defensible), 10 (myasthenia gravis is antibodies against ACh receptors,
not low ACh secretion), 11 (toe walking tests the calf plantarflexors, not listed), 17 (grade I or II both 'within range'),
19 (first step of BLS - scene safety/ responsiveness not listed).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Physiotherapy): BCSE 2023, batch 1"
GROUP_TAG = "physio2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "physiotherapy"
ADDS_TO_PAPER = True  # 2025 is the latest Physiotherapy paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, Physiotherapy", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Physiotherapy"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]

MCQ = r"""[
{
"n": 1,
"stem": "A 46 years old patient was diagnosed with ARDS. The patient is on lung protective ventilation. ABG shows pH-7.1, paO2 – 47mmHg, paCO2 – 60mmHg, HCO3 – 18 mEq/L. What type of respiratory failure does the patient show?",
"opts": [
"COPD",
"Hypoxic respiratory failure",
"Hypercapnic respiratory failure",
"Mixed respiratory failure"
]
},
{
"n": 2,
"stem": "At what age does the child starts ‘Pretend Play’ eg: making a cup of tea and feeding the doll;",
"opts": [
"12 months to < 18 months",
"24 months",
"25 months to < 30 months",
"30 months to < 36 months"
]
},
{
"n": 3,
"stem": "Sangay has suffered from stroke a month ago and she can now hold water bottle and yarn balls as well as fully release objects from her hand. What stage of Brunnstorm recovery stage is she in?",
"opts": [
"Stage III",
"Stage IV",
"Stage V",
"Stage VI"
]
},
{
"n": 4,
"stem": "This type of spinal cord injury is most associated with increased upper limb functional impairments compared to lower limbs.",
"opts": [
"Brown-Sequard syndrome",
"Posterior cord syndrome",
"Anterior cord syndrome",
"Central cord syndrome"
]
},
{
"n": 5,
"stem": "A physiotherapist chooses to use therapeutic ultrasound for deep heating of the quadriceps muscle. Which set of ultrasound parameters will be MOST effective at increasing the temperature of tissue 3.0 centimeters deep?",
"opts": [
"1.0 MHz, 1.5 W/cm², 50% duty cycle",
"3.0 MHz, 1.5 W/cm², 100% duty cycle",
"1.0 MHz, 1.5 W/cm², 100% duty cycle",
"3.0 MHz, 1.5 W/cm², 50% duty cycle"
]
},
{
"n": 6,
"stem": "Which of the following tendons are inflamed or involved in the De Quervains tenosynovitis?",
"opts": [
"APL and EPB",
"ECRL and APB",
"FPL and EPB",
"FPL and APL"
]
},
{
"n": 7,
"stem": "You are assessing a traumatic brain injury patient and notes that the patient is very agitated, moving around his bed almost non-stop, requiring restraints at times. The patient is also very confused and follows very few one-step commands. According to the Rancho Los Amigos Levels of Cognitive Function Scale, your patient is at:",
"opts": [
"Level II",
"Level III",
"Level IV",
"Level V"
]
},
{
"n": 8,
"stem": "What is the most important vital sign that indicates a patient is critically ill?",
"opts": [
"Tachycardia",
"Tachypnea",
"Hypotension",
"Altered mental state"
]
},
{
"n": 9,
"stem": "A 17-year-old male athlete is being evaluated by a physiotherapist. The patient reports pain with running and has a sharp pain over the patellar tendon, particularly on the tibial tubercle. Which of the following disorders is MOST likely present?",
"opts": [
"Legg-Calvé-Perthes’ disease",
"Chondromalacia patellae",
"Osgood-Schlatter disease",
"Pes anserine bursitis"
]
},
{
"n": 10,
"stem": "A patient who complains of fatigue, difficulty swallowing, and weakness is diagnosed with myasthenia gravis. The physiotherapist, who is teaching the patient with various conservation methods, understands that this condition is most likely caused by which of the following?",
"opts": [
"Insufficient secretion of acetylcholine",
"Insufficient dopamine level",
"Demyelination of the neurons",
"Inflammation of the arachnoid and pia matter of the central nervous system"
]
},
{
"n": 11,
"stem": "A physiotherapist asks a female patient suspected of S1 nerve root compression to try waling on her toes. This test aims to check for muscle weakness. Walking on toes aims to tests which of the following muscles of the lower extremity?",
"opts": [
"Flexor digitorum longus",
"Flexor digitorum brevis",
"Sartorius",
"Extensor hallucis longus"
]
},
{
"n": 12,
"stem": "A physiotherapist is planning a treatment program for a patient who is recently diagnosed with lumbar spinal stenosis. The program would consist of conservative treatment modalities, including exercise and activity. Which of the following is LEAST likely included in the exercise program?",
"opts": [
"Spinal flexion exercise",
"Abdominal muscle strengthening",
"Lumbar extension exercise",
"Inclined treadmill testing"
]
},
{
"n": 13,
"stem": "You are assessing a comatosed patient who is breathing independently in the intensive care unit. During the assessment of the range of motion of the right upper extremity, you notice that the patient is breathing unusually. The pattern is an increase in breathing rate and depth followed by brief pauses in breathing. You should notify the appropriate personnel that the patient is exhibiting which of the following patterns?",
"opts": [
"Biot’s respiration",
"Cheyne-Stokes respiration",
"Kussmaul respiration",
"Paroxysmal nocturnal dyspnea"
]
},
{
"n": 14,
"stem": "A 35 years old patient was found unconscious on the medical floor. The nurse on the floor called for your help. You have checked for pulse and it was present. Patient has no chest movement and no lung sounds on auscultation, what intervention do you do next instantly?",
"opts": [
"CPR",
"Defibrillate",
"Bag mask ventilation",
"Wait for physician to arrive"
]
},
{
"n": 15,
"stem": "Healing of injuries occurs in three phases: inflammation phase, proliferation phase, and remodelling phase. Which of the following occurs during the inflammation phase?",
"opts": [
"Wound contraction",
"Increased proteoglycans",
"Increased extracellular collagen synthesis",
"Neutrophil migration"
]
},
{
"n": 16,
"stem": "A female patient reveals that there are times when her hands usually fall asleep. On history taking, the patient says that things usually slip from her gingers, without her noticing. The numbness is usually severe at night. Which of the following statements relate to these symptoms?",
"opts": [
"Cubital tunnel syndrome",
"Carpal tunnel syndrome",
"Guyon’s tunnel syndrome",
"Radial groove syndrome"
]
},
{
"n": 17,
"stem": "Which type of joint mobilization technique involves rhythmic oscillations within the available range of motion?",
"opts": [
"Grade IV",
"Grade III",
"Grade II",
"Grade I"
]
},
{
"n": 18,
"stem": "A 40-year-old female patient receiving treatment in the therapy gym begins to have a great increase in pain in her left arm which she describes as an “intense burning.” The arm also swells, turns slightly blue, and is extremely sensitive. The pain does not subside, despite several days’ rest. Which of the following is the MOST likely source of the pain?",
"opts": [
"Myocardial infarction",
"Systemic Lupus Erythematosus",
"Rheumatoid arthritis",
"Reflex sympathetic dystrophy"
]
},
{
"n": 19,
"stem": "What is the first step in Basic Life Support?",
"opts": [
"Chest compression",
"Check for pulse",
"Rescue breaths",
"Activate emergency services"
]
},
{
"n": 20,
"stem": "What is the appropriate depth of chest compression for an adult in BLS?",
"opts": [
"1 inch",
"2 inches",
"3 inches",
"4 inches"
]
},
{
"n": 21,
"stem": "A physiotherapist is treating an elderly patient after a prolonged admission in an acute care facility. The patient is maintained on pain medications and diuretics. Before starting an exercise session, the patient complains of fatigue, leg cramps and palpitations. The therapist suspects that these signs and symptoms are indicative of:",
"opts": [
"Arterial claudication",
"Hyperglycemia",
"Hypokalemia",
"Deep vein thrombosis"
]
},
{
"n": 22,
"stem": "Which muscle of the rotator cuff is the primary muscle force for external rotation of the shoulder?",
"opts": [
"Teres minor",
"Infraspinatus",
"Subscapularis",
"Supraspinatus"
]
},
{
"n": 23,
"stem": "The presence of increased amount of reduced Hb in blood causes:",
"opts": [
"Anoxia",
"Asphyxia",
"Anorexia",
"Cyanosis"
]
},
{
"n": 24,
"stem": "Usually dry, leathery and painless are the characteristic features of ____burns",
"opts": [
"First degree burn",
"Partial thickness burn",
"Full thickness burn",
"Fourth degree burn"
]
},
{
"n": 25,
"stem": "Dorsal subluxation of the lower end of the ulna due to the retarded growth of the lower end of radius is called:",
"opts": [
"Madelung’s deformity",
"Haglund’s deformity",
"Gun stock deformity",
"Dinner fork deformity"
]
},
{
"n": 26,
"stem": "Which statement is NOT TRUE about the International Classification of Functioning and Disability (ICF) model?",
"opts": [
"The ICF model does not include environmental factors because the environment is not important in people’s functioning.",
"Body function and structure impairments can limit a person’s ability to complete activities, such as sitting, walking, transferring in and out of bed.",
"Activity limitations can affect a person’s ability to participate in life such as working, going to school or playing.",
"The ICF model can describe a person’s level of functioning no matter what type of health condition or disease they have."
]
},
{
"n": 27,
"stem": "When the capsuloligamentous tension is sufficient and articular surfaces are drawn into full contact, it is called",
"opts": [
"Closed kinematic chain",
"Closed packing of joint",
"Strain",
"Sprain"
]
},
{
"n": 28,
"stem": "TFCC is found in",
"opts": [
"shoulder",
"wrist",
"Hip",
"ankle"
]
},
{
"n": 29,
"stem": "Formation of nodules on the tendons of flexors and thickening of annular pulleys due to repeated trauma is",
"opts": [
"Bursitis",
"DISI",
"Trigger Finger",
"VISI"
]
},
{
"n": 30,
"stem": "A cystic swelling of the dura and arachnoid, that protrudes through the neural tube defect is____________.",
"opts": [
"Spina bifida occulta",
"Meningomyelocele",
"Meningocele",
"Myeloschisis"
]
}
]"""
FIX = {16: {"stem": "A female patient reveals that there are times when her hands usually fall asleep. On history taking, the patient says that things usually slip from her fingers, without her noticing. The numbness is usually severe at night. Which of the following statements relate to these symptoms?"}}
KEY = {
    1: ("d", "Low PaO₂ (hypoxaemia) and high PaCO₂ (hypercapnia) together: mixed (type I and II) failure."), 4: ("d", "Central cord syndrome affects the arms more than the legs."),
    5: ("c", "1 MHz reaches deep tissue (3-5 cm); continuous (100%) mode gives thermal effects."), 6: ("a", "APL and EPB in the first dorsal compartment."),
    7: ("c", "Rancho level IV: confused-agitated."), 9: ("c", "Osgood-Schlatter: tibial tubercle apophysitis in adolescent athletes."),
    12: ("c", "Lumbar extension narrows the canal and worsens stenosis symptoms; flexion-based exercises are used."), 13: ("b", "Cheyne-Stokes: waxing-waning breathing with apnoeic pauses."),
    14: ("c", "Pulse present but no breathing: give rescue ventilation with a bag-mask."), 15: ("d", "Neutrophil migration happens in the inflammatory phase."),
    16: ("b", "Night numbness and dropping objects: carpal tunnel syndrome (median nerve)."), 18: ("d", "Burning pain, swelling, colour change and hypersensitivity: CRPS/ reflex sympathetic dystrophy."),
    20: ("b", "Adult compressions about 2 inches (5-6 cm)."), 21: ("c", "Diuretics cause hypokalaemia: fatigue, cramps, palpitations."),
    22: ("b", "Infraspinatus is the main external rotator."), 23: ("d", "More than 5 g/dL reduced Hb causes cyanosis."), 24: ("c", "Full-thickness burns are dry, leathery and painless."),
    25: ("a", "Madelung's deformity."), 26: ("a", "The ICF does include environmental factors."), 27: ("b", "Close-packed position."), 28: ("b", "The triangular fibrocartilage complex is at the wrist."),
    29: ("c", "Trigger finger (stenosing tenosynovitis)."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "A typically developing child usually starts walking independently at about", ["6 months", "12 months", "24 months", "30 months"], "b",
            "Independent walking usually begins around 12 months (normal range about 9-18 months)."),
    new_mcq(2, T, "In the Brunnstrom stages of motor recovery after stroke, stage I is characterised by", ["flaccidity with no voluntary movement", "full isolated movement", "spasticity at its peak", "normal coordination"], "a",
            "Stage I is flaccid; spasticity develops in stage II and peaks in stage III."),
    new_mcq(3, T, "In adults, a resting respiratory rate above which value is considered tachypnoea?", ["12 breaths/min", "16 breaths/min", "20 breaths/min", "8 breaths/min"], "c",
            "Normal adult RR is about 12-20/min; above 20 is tachypnoea."),
    new_mcq(4, T, "Myasthenia gravis is caused by", ["autoantibodies against acetylcholine receptors at the neuromuscular junction", "loss of dopamine in the substantia nigra", "degeneration of anterior horn cells", "demyelination of peripheral nerves"], "a",
            "Antibodies block and destroy post-synaptic ACh receptors, causing fatigable weakness."),
    new_mcq(5, T, "Heel walking is used to screen the strength of the", ["ankle dorsiflexors (L4-L5)", "plantar flexors (S1)", "hip abductors", "quadriceps"], "a",
            "Heel walking tests tibialis anterior/ dorsiflexors (L4-L5); toe walking tests the calf (S1)."),
    new_mcq(6, T, "In Maitland's grades of joint mobilisation, grade IV is a", ["large-amplitude movement at the start of range", "small-amplitude movement at the limit of range", "high-velocity thrust", "sustained stretch beyond the anatomical limit"], "b",
            "Grade IV: small-amplitude oscillation at the limit of available range."),
    new_mcq(7, T, "The recommended adult chest compression rate in BLS is", ["60-80 per minute", "80-100 per minute", "100-120 per minute", "130-150 per minute"], "c",
            "100-120 compressions per minute, depth 5-6 cm, full recoil."),
    new_mcq(8, T, "Spina bifida occulta is characterised by", ["a bony defect of the vertebral arch without protrusion of meninges or cord", "protrusion of meninges only", "protrusion of meninges and spinal cord", "an open neural plate"], "a",
            "Occulta is a hidden vertebral defect, sometimes with a tuft of hair or dimple over it."),
    saq(1, T, """Pema Choden, a 25-year-old archer, visited the physiotherapy clinic complaining of persistent pain in her right shoulder. She described the pain as a dull ache that was exacerbated when she reached overhead or performed repetitive movements. She also noticed difficulty raising her arm fully and clicking sensation in her shoulder during certain movements. Upon examination, you noted tenderness around her right shoulder joint, particularly in the front and outer aspects. You also observed limited ROM, especially during abduction and flexion, the Neer and Hawkins-Kennedy tests were positive.
a) What is your diagnosis for Pema Choden's shoulder pain complaint? (1 mark)
b) Give two differential diagnoses for her condition. (1 mark)
c) Name two muscles that can potentially be involved with your diagnosis. (1 mark)
d) Write the origin, insertion, nerve supply and action of one of those muscles involved in your diagnosis. (1 mark)
e) What is your treatment/management for her shoulder condition? (1 mark)""",
        [("a) Subacromial (shoulder) impingement syndrome / rotator cuff tendinopathy", 1), ("b) Any two: rotator cuff tear, subacromial bursitis, biceps tendinopathy, SLAP/ labral lesion, adhesive capsulitis, AC joint pathology, cervical radiculopathy", 1),
         ("c) Supraspinatus and biceps long head (also infraspinatus)", 1), ("d) Supraspinatus: origin supraspinous fossa; insertion superior facet of greater tubercle; suprascapular nerve (C5-C6); action initiates abduction (first 15°), stabilises humeral head", 1),
         ("e) Relative rest/ activity modification (archery load), ice/ NSAIDs, manual therapy, posture and scapular stabilisation, rotator cuff strengthening, stretching posterior capsule, gradual return to archery", 1)],
        """a) Subacromial impingement syndrome with rotator cuff (supraspinatus) tendinopathy.
b) Rotator cuff tear; subacromial bursitis (also biceps tendinopathy, labral/ SLAP lesion, adhesive capsulitis).
c) Supraspinatus and the long head of biceps (infraspinatus may also be involved).
d) Supraspinatus - origin: supraspinous fossa of the scapula; insertion: superior facet of the greater tubercle of the humerus; nerve: suprascapular nerve (C5, C6); action: initiates abduction (first 15°) and stabilises the humeral head in the glenoid.
e) Relative rest from aggravating overhead activity and archery load, ice and NSAIDs for pain; manual therapy and joint mobilisation, posterior capsule stretching; posture correction and scapular stabilisation (serratus anterior, lower trapezius); progressive rotator cuff strengthening; technique review and gradual return to archery."""),
    saq(2, T, """Mr. Dophu, a 42-year-old farmer comes to you with his MRI reports. You observe that he can hardly bear weight on his left leg and his trunk is bent on to the right side. You find that there is a massive prolapse of disc at the level of L4 and L5.
a) Make a detailed assessment of Mr. Dophu. (2 marks)
b) Name two special tests that you will perform on him. (1 mark)
c) Describe your management plan for him. (2 marks)""",
        [("a) Subjective (pain history, radiation, paraesthesia, aggravating/ easing, red flags - bowel/ bladder, saddle anaesthesia), objective: posture (sciatic scoliosis/ lateral shift), ROM, neuro exam (L5 myotome - EHL, dermatome, reflexes), palpation, gait, outcome measures", 2),
         ("b) Straight leg raise (Lasègue), slump test (also crossed SLR, femoral nerve stretch)", 1), ("c) Red flags → urgent surgical referral; pain relief, positioning, correction of lateral shift (McKenzie), core stabilisation, nerve mobilisation, graded activity, ergonomic advice for farming, surgery if progressive deficit", 2)],
        """a) Subjective: onset and mechanism, pain location and radiation down the left leg, numbness or tingling, aggravating (sitting, bending, coughing) and easing factors, 24-hour pattern, work demands; red flags - bladder/ bowel changes, saddle anaesthesia, progressive weakness. Objective: posture (lateral shift of the trunk to the right - sciatic scoliosis), gait and weight bearing, lumbar range of motion, neurological examination of L4-S1 (power of ankle dorsiflexion and great toe extension, sensation over the dorsum of the foot, knee and ankle reflexes), palpation, outcome measures (pain score, Oswestry Disability Index).
b) Straight leg raise test and slump test (also crossed SLR).
c) If cauda equina signs or progressive weakness, urgent referral for surgery. Otherwise: pain relief (rest in comfortable positions, ice/ heat, TENS, medicines by the doctor), correction of the lateral shift and directional preference exercises (McKenzie), neural mobilisation, core and lumbar stabilisation exercises, gradual return to activity, education on lifting and bending in farm work, and review for surgery if no improvement in 6-12 weeks."""),
    saq(3, T, "Define cerebral palsy. Describe briefly the causes and types of cerebral palsy. (5 marks)",
        [("Definition: group of permanent, non-progressive disorders of movement and posture caused by injury to the developing brain (before, during or soon after birth), often with sensory/ cognitive/ communication problems", 1.5),
         ("Causes: prenatal (infection, hypoxia, maternal disease), perinatal (birth asphyxia, prematurity, low birth weight, kernicterus), postnatal (meningitis, head injury)", 1.5), ("Types: spastic (hemiplegic, diplegic, quadriplegic), dyskinetic/ athetoid, ataxic, mixed", 2)],
        "Cerebral palsy is a group of permanent but non-progressive disorders of movement and posture, caused by damage to the developing brain before, during or shortly after birth, often accompanied by problems with sensation, cognition, communication, behaviour and epilepsy. Causes: prenatal - maternal infections (rubella, CMV), placental insufficiency, malformations; perinatal - birth asphyxia, prematurity and low birth weight, neonatal jaundice (kernicterus), difficult labour; postnatal - meningitis, encephalitis, head injury, near-drowning. Types: spastic (most common - hemiplegic, diplegic, quadriplegic) from cortical/ pyramidal damage; dyskinetic (athetoid, dystonic) from basal ganglia damage; ataxic from cerebellar damage; and mixed types."),
    saq(4, T, "Explain biopsychosocial model of pain. (5 marks)",
        [("Pain is an individual experience shaped by interacting biological, psychological and social factors (Engel), not tissue damage alone", 1.5), ("Biological: tissue injury, nociception, central sensitisation, genetics; psychological: beliefs, fear-avoidance, catastrophising, mood, coping; social: family, work, culture, support", 2.5),
         ("Implications for physiotherapy: holistic assessment, pain education, graded activity, CBT approaches, addressing work/ social factors", 1)],
        "The biopsychosocial model (Engel) sees pain as a personal experience produced by the interaction of biological, psychological and social factors, not just tissue damage. Biological: tissue injury and inflammation, nociception, nerve damage, central sensitisation, genetics and general health. Psychological: thoughts and beliefs about pain, fear-avoidance, catastrophising, anxiety, depression, stress and coping style. Social: family and work situation, cultural meaning of pain, social support, compensation and economic factors. These interact - for example fear of movement leads to inactivity, deconditioning and more pain. For physiotherapists it means holistic assessment, pain neuroscience education, graded activity and exposure, cognitive-behavioural approaches, and addressing work and social barriers, especially in chronic pain."),
]
C1 = """CASE I
Patient information: Name: Tshering Penjor; Age: 32; Gender: Male; Occupation: Construction worker; Date of injury: June 15, 2023; Level of injury: T6 complete spinal cord injury; Cause: fall from height at a construction site.
Initial assessment: Tshering Penjor was admitted to the hospital with a spinal cord injury resulting from a fall at work. He sustained a T6 level complete spinal cord injury. He is currently wheelchair-bound and experiences paralysis from the waist down. The initial assessment also revealed muscle weakness, decreased sensation, and impaired balance. Answer all questions. Illustrate with diagrams wherever necessary."""
C2 = """CASE II
Kinley Tshering, a 58-year-old male, was admitted to the medical ward with multiple issues. He had a history of below knee amputation on his left leg due to peripheral vascular disease. Additionally, he had a history of chronic obstructive pulmonary disease and had recently suffered a stroke resulting in right side hemiparesis. Answer all questions. Illustrate with diagrams wherever necessary."""
Q += case("physio2023", 1, T, C1, items=[
    ("(i) Describe the level and completeness of Tshering Penjor's cord injury. (4)\n(ii) Identify four potential complications associated with spinal cord injuries. (2)\n(iii) Explain the importance of proper positioning and transfer techniques for Tshering Penjor. (3)", 9,
     [("(i) T6: neurological level - lowest segment with normal sensory and motor function bilaterally; complete (ASIA A) - no sensory or motor function in S4-S5; paraplegia, arms and upper trunk spared, loss of trunk/ abdominal control below T6, at risk of autonomic dysreflexia", 4),
      ("(ii) Any four: pressure ulcers, DVT/ PE, autonomic dysreflexia, orthostatic hypotension, respiratory infection, neurogenic bladder/ bowel, UTI, spasticity, contractures, osteoporosis/ heterotopic ossification, pain, depression", 2),
      ("(iii) Positioning: prevent pressure ulcers, contractures, maintain alignment, respiratory function, regular turning 2-hourly; transfers: safe independence, prevent shear/ skin damage and shoulder overuse, sliding board, protect skin", 3)],
     "(i) T6 is the neurological level of injury - the lowest segment with normal sensation and antigravity motor function on both sides. Complete (ASIA A) means no motor or sensory function preserved in the sacral segments S4-S5. He has paraplegia: arms, shoulders and upper chest are normal, but there is loss of control of the lower trunk and abdominal muscles and both legs; injuries at or above T6 also carry the risk of autonomic dysreflexia and reduced cough. (ii) Pressure ulcers, deep vein thrombosis and pulmonary embolism, autonomic dysreflexia, neurogenic bladder and bowel with UTIs (also orthostatic hypotension, chest infection, spasticity and contractures, osteoporosis and depression). (iii) Correct positioning and 2-hourly turning prevent pressure ulcers and contractures, keep the spine aligned during healing, help breathing and control spasticity. Safe transfer techniques (sliding board, depression lifts) prevent falls, skin shearing and shoulder overuse injury, build independence, and protect carers' backs."),
    ("(iv) Discuss two goals of wheelchair mobility training during the rehabilitation process. (4)\n(v) Provide two examples of exercises to improve upper body strength for Tshering Penjor. (2)\n(vi) What is functional electrical stimulation (FES) and how can it benefit him? (2)\n(vii) Describe two benefits of aquatic therapy for individuals with spinal cord injuries. (4)", 12,
     [("(iv) Independent, safe mobility in home and community (propulsion, turning, kerbs, ramps, wheelies, falls recovery); pressure relief and posture/ seating; return to work and participation", 4),
      ("(v) Any two: shoulder press/ depression push-ups, triceps dips, latissimus pull-downs, resistance band rows, arm ergometer", 2), ("(vi) FES: electrical stimulation of paralysed muscles to produce functional movement (cycling, standing); benefits - muscle bulk, circulation, bone density, cardiovascular fitness, reduce spasticity/ pressure sores", 2),
      ("(vii) Buoyancy allows movement and standing/ walking practice, warmth reduces spasticity/ pain, hydrostatic pressure aids circulation/ breathing, cardiovascular fitness, psychological wellbeing", 4)],
     "(iv) Goals: (1) independent, safe mobility indoors and in the community - efficient propulsion, turning, ramps, kerbs, rough ground, wheelie balance and getting back into the chair after a fall; (2) correct seating, posture and regular pressure relief to prevent pressure sores and deformity, enabling return to work and social life. (v) Depression push-ups/ dips in the wheelchair, resistance band rows and latissimus pull-downs, shoulder presses with weights, arm ergometer. (vi) FES applies electrical pulses to paralysed muscles to produce useful contractions such as cycling, standing or stepping; it maintains muscle bulk, improves circulation and cardiovascular fitness, may reduce bone loss and spasticity, and helps prevent pressure sores. (vii) Buoyancy supports the body so he can move, sit and even stand and practise walking movements more easily; warm water reduces spasticity and pain; hydrostatic pressure helps circulation and strengthens breathing muscles; it improves fitness, balance and confidence and mood."),
    ("(viii) What are the key components of a home exercise program for Tshering Penjor to maintain and further improve his functional abilities? (4)\n(ix) Describe the stage wise physiotherapy treatment plan for Tshering Penjor. (8)", 12,
     [("(viii) Upper limb strengthening, trunk balance, passive ROM/ stretching of legs, cardiovascular (arm ergometer/ wheeling), transfers and pressure relief practice, skin checks, respiratory exercises; safe, simple, progressed, carer training", 4),
      ("(ix) Acute: positioning, turning, chest physio, PROM, DVT prevention, spinal precautions; sub-acute/ rehabilitation: sitting balance, mat skills, transfers, wheelchair skills, upper limb strengthening, standing in frame/ tilt table, FES; community: home/ work reintegration, fitness, sport, education and follow-up", 8)],
     "(viii) A simple, safe daily programme taught to him and his family: upper limb strengthening (bands, weights, push-ups), trunk and sitting balance exercises, passive range-of-motion and stretching of the legs to prevent contractures, cardiovascular exercise (wheeling, arm ergometer), practice of transfers and pressure relief every 15-30 minutes, breathing exercises, standing in a frame if available, and daily skin checks - with clear progression and follow-up. (ix) Acute stage: spinal precautions, positioning and 2-hourly turning, chest physiotherapy (breathing exercises, assisted cough), passive ROM of all joints, DVT prevention, orthostatic hypotension management with tilt table. Rehabilitation stage: sitting balance and mat activities (rolling, long sitting), transfers, wheelchair skills, progressive upper limb and trunk strengthening, standing in a frame or with orthoses, FES cycling, bladder and bowel routine with the team. Community stage: home modification, return-to-work planning, fitness and adapted sports, peer support, education on complications and lifelong follow-up."),
    ("(x) What is an autonomic dysreflexia? State 4 symptoms of autonomic dysreflexia. (3)\n(xi) Illustrate with diagram the ascending and descending pathways. (5)\n(xii) What is neurological level? (1)", 9,
     [("(x) Uncontrolled sympathetic reflex response to a noxious stimulus below the injury in lesions at/ above T6, causing dangerous hypertension; symptoms - pounding headache, sweating and flushing above lesion, blurred vision, nasal congestion, bradycardia, goosebumps", 3),
      ("(xi) Diagram: ascending - dorsal column-medial lemniscus (fine touch, proprioception), spinothalamic (pain, temperature), spinocerebellar; descending - lateral/ anterior corticospinal, rubrospinal, vestibulospinal, reticulospinal; positions in cord cross-section", 5), ("(xii) Most caudal segment of the cord with normal sensory and motor function on both sides", 1)],
     "(x) Autonomic dysreflexia is a medical emergency in injuries at or above T6: a noxious stimulus below the lesion (full bladder, constipation, tight clothing, pressure sore) triggers an uncontrolled sympathetic reflex causing sudden severe hypertension that the brain cannot control. Symptoms: pounding headache, sweating and flushing above the lesion, blurred vision, nasal stuffiness, slow heart rate, goosebumps. (xi) Diagram of a spinal cord cross-section: ascending tracts - dorsal columns (fasciculus gracilis and cuneatus: fine touch, vibration, proprioception), lateral and anterior spinothalamic tracts (pain, temperature, crude touch), spinocerebellar tracts; descending tracts - lateral and anterior corticospinal (voluntary movement), rubrospinal, reticulospinal, vestibulospinal and tectospinal. (xii) The neurological level is the most caudal segment of the spinal cord with normal sensory and motor function on both sides of the body.", ),
    ("(xiii) Describe ASIA impairment scale. (4)\n(xiv) Describe briefly the types of neurological bladder dysfunctions. (4)", 8,
     [("(xiii) A - complete (no motor/ sensory in S4-S5); B - sensory incomplete (sensation but no motor below level incl. S4-S5); C - motor incomplete, more than half key muscles below level grade <3; D - motor incomplete, at least half grade ≥3; E - normal", 4),
      ("(xiv) Upper motor neuron/ reflex (spastic) bladder - lesions above S2-S4, detrusor overactivity, detrusor-sphincter dyssynergia; lower motor neuron/ areflexic (flaccid) bladder - conus/ cauda equina, retention with overflow; also uninhibited (cortical) and mixed; management (CIC)", 4)],
     "(xiii) ASIA Impairment Scale: A - complete: no sensory or motor function in the sacral segments S4-S5; B - sensory incomplete: sensory but no motor function below the neurological level, including S4-S5; C - motor incomplete: motor function preserved below the level and more than half of key muscles below the level have grade less than 3; D - motor incomplete: at least half of key muscles below the level have grade 3 or more; E - normal sensory and motor function. (xiv) Neurogenic bladder types: (1) upper motor neuron (reflex, spastic) bladder - lesion above the sacral micturition centre (S2-S4), as in T6 injury: detrusor overactivity with small capacity, reflex emptying and often detrusor-sphincter dyssynergia (risk of high pressure and kidney damage); (2) lower motor neuron (areflexic, flaccid) bladder - lesion of the conus or cauda equina: large atonic bladder with retention and overflow incontinence; (3) uninhibited (cortical) bladder in brain lesions; and mixed types. Managed with clean intermittent catheterisation, medicines and regular urological review."),
])
Q += case("physio2023", 2, T, C2, items=[
    ("(i) Define peripheral vascular disease and briefly explain its underlying pathophysiology. (3)\n(ii) Discuss some measures to prevent PVD/PAD. (2)", 5,
     [("(i) Narrowing/ occlusion of peripheral arteries (mainly legs) usually from atherosclerosis: endothelial damage, lipid plaque, narrowing, ischaemia → claudication, rest pain, ulcers, gangrene", 3), ("(ii) Stop smoking, control diabetes/ BP/ lipids, exercise (walking), healthy diet and weight, foot care, antiplatelets", 2)],
     "(i) Peripheral vascular (arterial) disease is narrowing or blockage of arteries outside the heart and brain, mostly in the legs, usually due to atherosclerosis: damage to the arterial lining allows cholesterol, inflammatory cells and calcium to form plaques that narrow the lumen and may cause thrombosis, reducing blood flow - leading to intermittent claudication, rest pain, non-healing ulcers and gangrene (as in Kinley's amputation). (ii) Stop smoking; control diabetes, blood pressure and cholesterol; regular walking exercise; healthy diet and weight; daily foot care; antiplatelet and statin therapy as prescribed."),
    ("(iii) Enumerate the differences between emphysema and chronic bronchitis. (5)\n(iv) What is obstructive and restrictive lung disease? Give two examples each. (5)", 10,
     [("(iii) Emphysema: alveolar wall destruction, 'pink puffer', thin, marked dyspnoea, little cough/ sputum, hyperinflation, reduced DLCO; chronic bronchitis: productive cough ≥3 months for 2 years, 'blue bloater', cyanosis, oedema, mucus gland hypertrophy, normal DLCO", 5),
      ("(iv) Obstructive: airflow limitation, reduced FEV1/FVC (<0.7) - COPD, asthma, bronchiectasis; restrictive: reduced lung volumes/ compliance, normal or high FEV1/FVC - interstitial lung disease/ pulmonary fibrosis, kyphoscoliosis, obesity, neuromuscular disease", 5)],
     "(iii) Emphysema: permanent enlargement of air spaces with destruction of alveolar walls; 'pink puffer' - thin, marked breathlessness, pursed-lip breathing, little cough or sputum, barrel chest and hyperinflation, reduced gas transfer (DLCO), late cyanosis. Chronic bronchitis: productive cough for at least 3 months in 2 consecutive years from mucus gland hypertrophy and airway inflammation; 'blue bloater' - often overweight, cyanosed, with peripheral oedema and cor pulmonale, frequent infections, DLCO near normal. (iv) Obstructive lung disease reduces airflow out of the lungs - FEV1/FVC below 0.7 - e.g. COPD, asthma, bronchiectasis. Restrictive lung disease reduces lung expansion and volumes with a normal or high FEV1/FVC - e.g. pulmonary fibrosis/ interstitial lung disease, kyphoscoliosis, obesity, neuromuscular weakness."),
    ("(v) Discuss the primary risk factors for COPD, including both modifiable and non-modifiable factors. How does smoking play a significant role in the development and progression of the disease? (5)\n(vi) What are the potential risk factors for the development of pressure ulcer with Kinley Tshering and what measures can be taken to prevent it? (5)", 10,
     [("(v) Modifiable: smoking, biomass/ indoor smoke (bukhari), occupational dust, air pollution, infections; non-modifiable: age, alpha-1 antitrypsin deficiency, genetics, low birth weight; smoking - inflammation, protease imbalance, mucus hypersecretion, ciliary damage, accelerated FEV1 decline; quitting slows decline", 5),
      ("(vi) Risk factors: immobility/ hemiparesis, amputation and stump, sensory loss, poor circulation (PVD), age, malnutrition, incontinence, COPD hypoxia; prevention - 2-hourly repositioning, pressure-relieving mattress/ cushions, skin inspection, nutrition, moisture control, Braden scale, mobilisation", 5)],
     "(v) Modifiable: tobacco smoking (main cause), indoor smoke from wood stoves (bukhari), occupational dust and fumes, outdoor air pollution, repeated childhood chest infections. Non-modifiable: older age, alpha-1 antitrypsin deficiency and other genetics, poor lung growth (low birth weight). Smoking causes chronic airway inflammation, increases proteases that destroy alveolar walls (emphysema), causes mucus hypersecretion and paralyses cilia (bronchitis), and makes FEV1 decline much faster; stopping smoking at any stage slows the decline and is the most effective intervention. (vi) Kinley's risk factors: reduced mobility from hemiparesis and amputation, possible sensory loss, poor peripheral circulation, older age, possible poor nutrition, incontinence and hypoxia from COPD. Prevention: reposition at least every 2 hours, pressure-relieving mattress and wheelchair cushion, daily skin and stump inspection, keep skin clean and dry, good nutrition and hydration, avoid friction and shear in transfers, risk assessment (Braden scale), and early mobilisation."),
    ("(vii) Describe corticospinal tract with a diagram. (5)\n(viii) Illustrate a labelled diagram of circle of Willis. (3)", 8,
     [("(vii) Origin motor cortex (Betz cells, area 4/6), corona radiata, posterior limb of internal capsule, cerebral peduncle, pons, medullary pyramids, decussation (~85-90%) → lateral corticospinal tract; uncrossed anterior tract; synapse on anterior horn cells; function voluntary skilled movement; diagram", 5),
      ("(viii) Labelled: anterior communicating, anterior cerebral arteries, internal carotid arteries, middle cerebral, posterior communicating, posterior cerebral, basilar (vertebral) arteries", 3)],
     "(vii) The corticospinal tract starts from pyramidal (Betz) cells of the primary motor cortex (area 4) and premotor areas, descends through the corona radiata and the posterior limb of the internal capsule, the cerebral peduncles of the midbrain and the pons, and forms the pyramids of the medulla; about 85-90% of fibres cross at the pyramidal decussation to form the lateral corticospinal tract, while the rest descend as the anterior corticospinal tract and cross at spinal level; they synapse on anterior horn cells to control voluntary, skilled movement, especially of the distal limbs. A diagram shows this path and the decussation. (viii) Circle of Willis diagram: anterior communicating artery joining the two anterior cerebral arteries; internal carotid arteries giving middle cerebral arteries; posterior communicating arteries linking to the posterior cerebral arteries from the basilar artery (formed by the vertebral arteries).", ),
    ("(ix) Describe Modified Rankin Scale (mRS). Expand the acronym: FMA and ARAT. (5)\n(x) Expand the Acronym FAST in stroke. How does timely recognition impact patient outcomes? (3)\n(xi) Explain the difference between an ischemic and a hemorrhagic stroke including their underlying causes and potential treatments. (4)", 12,
     [("(ix) mRS 0-6: 0 no symptoms, 1 no significant disability, 2 slight, 3 moderate (walks unassisted), 4 moderately severe, 5 severe (bedridden), 6 dead; FMA = Fugl-Meyer Assessment, ARAT = Action Research Arm Test", 5),
      ("(x) Face drooping, Arm weakness, Speech difficulty, Time to call emergency; early recognition → thrombolysis/ thrombectomy within time window, less brain damage ('time is brain'), lower disability and death", 3),
      ("(xi) Ischaemic (~85%): thrombosis/ embolism (atherosclerosis, AF) - thrombolysis (alteplase), thrombectomy, antiplatelets, statins; haemorrhagic: rupture of vessel (hypertension, aneurysm, AVM, anticoagulants) - BP control, reverse anticoagulation, surgery/ coiling", 4)],
     "(ix) The modified Rankin Scale measures global disability after stroke: 0 no symptoms; 1 no significant disability despite symptoms; 2 slight disability, independent; 3 moderate disability, needs some help but walks unaided; 4 moderately severe, cannot walk or attend to bodily needs without help; 5 severe, bedridden, incontinent, constant care; 6 dead. FMA = Fugl-Meyer Assessment; ARAT = Action Research Arm Test. (x) FAST = Face drooping, Arm weakness, Speech difficulty, Time to call emergency services. Quick recognition allows treatment within the time window (thrombolysis within 4.5 hours, thrombectomy) - 'time is brain' - reducing brain damage, disability and death. (xi) Ischaemic stroke (about 85%) is caused by a blocked artery from thrombosis (atherosclerosis) or embolism (e.g. atrial fibrillation); treatment: thrombolysis with alteplase, mechanical thrombectomy, antiplatelets, statins, risk factor control. Haemorrhagic stroke is bleeding into or around the brain from a ruptured vessel - hypertension, aneurysm, AVM, anticoagulant use; treatment: blood pressure control, reversal of anticoagulation, neurosurgery or aneurysm clipping/ coiling."),
    ("(xii) Draw a comprehensive physiotherapy management plan for Kinley Tshering. (5)", 5,
     [("Assessment and goals (problem list: hemiparesis, amputation, COPD, PVD)", 1), ("Respiratory: breathing exercises, airway clearance, pacing, oxygen monitoring", 1), ("Stroke rehab: positioning, task-specific training, balance, upper limb function (CIMT), spasticity management", 1),
      ("Amputee: stump care/ bandaging, contracture prevention, strengthening, prosthetic training/ gait with aids, transfers", 1), ("Pressure care, cardiovascular safety, education, home/ community reintegration, MDT", 1)],
     "Assessment and problem list with short- and long-term goals. Respiratory care for COPD: breathing control, pursed-lip breathing, airway clearance (ACBT), energy conservation, monitoring SpO2 during exercise. Stroke rehabilitation: positioning to prevent shoulder pain and contractures, bed mobility, sitting balance, task-specific training, upper limb rehabilitation (e.g. constraint-induced movement therapy), spasticity management. Amputee care: stump bandaging and care, preventing hip and knee flexion contractures, strengthening of both legs and the upper limbs, transfers, wheelchair skills and prosthetic gait training with aids when suitable (considering hemiparesis). Pressure ulcer prevention, gradual cardiovascular conditioning within PVD and COPD limits, education of patient and family, home modification and multidisciplinary follow-up.", ),
])
for x in Q:
    if x.get("key") in ("C1Q4", "C2Q4"):
        x["issues"] = DRAW
PATTERN = STANDARD
