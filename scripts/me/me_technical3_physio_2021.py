"""ME Technical Paper III (Subject Specialisation Paper), Physiotherapy, BCSE 2021 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2025 Physiotherapy paper (the latest), so it is ADDED to the pattern. The 2021 paper already
has the 2025 layout (30 MCQs, four 5-mark short answers, Case I or II x 50).
Repeats (already in the bank; recorded as 2021 appearances, not loaded again and not padded):
- MCQ 8 (comatose patient, breathing pattern = Cheyne-Stokes) = 2023 MCQ, same wording. So Part I has 29 MCQs.
- Case I Q2 (indications for a chest tube), Q4 (precautions when ambulating with a chest tube), Q14 (tracheal deviation
  and its inferences) and Q15 (define tactile fremitus) = 2022 Case I Q2, Q8, Q9 and Q3. To keep Case I at 50 marks the
  12 remaining questions are re-marked: Q1 7 -> 8, Q3 1 -> 2, Q5 2 -> 3, Q7 3 -> 4, Q8 3 -> 4, Q9 2 -> 3, Q10 3 -> 4,
  Q11 5 -> 6, Q12 4 -> 5 (Q6, Q13, Q16 unchanged); renumbered 1-12.
- Case II Q4 (stages of disc prolapse), Q7 (diurnal SLR), Q12 (stenosis versus disc root impingement), Q14 (five
  differential diagnoses of low back pain) and Q15 (one surgical indication) = 2022 Case II Q10, Q14, Q17, Q19 and Q20.
  The 11 remaining questions are re-marked to keep Case II at 50: Q1 1 -> 3 (asks for the supporting findings), Q2 4 -> 5,
  Q3 3 -> 4, Q5 4 -> 6, Q6 5 -> 6, Q8 3 -> 4, Q9 2 -> 3, Q10 2 -> 4, Q11 3 -> 4, Q16 6 -> 7 (Q13 unchanged); renumbered 1-11.
  Kept although the topic is similar to 2022 Case II (different patient, different answer): level of prolapse (L4-L5 here),
  trunk list (2021 asks both contralateral and ipsilateral mechanisms), malingering (2021 adds definition and signs),
  management plan (2021 adds drugs). Short answer 4 (ankle sprain with PEACE & LOVE) is a similar topic to 2022 short
  answer 2 (ligament sprain grades) but a different, case-based question: kept.
Replaced by new MCQs (marked new): 6 (synarthrodial: under the functional classification the tibiofibular syndesmosis and
the pubic symphysis are amphiarthroses, so three options are 'not synarthrodial'), 10 (myasthenia gravis is caused by
antibodies against acetylcholine receptors, not 'insufficient secretion of acetylcholine' - no correct option),
12 (thermal conductivity: textbooks give muscle and bone the same value - no single answer), 22 (direct-thrust
contraindications: 'spinal deformity' and 'atlanto-occipital dysfunction' both arguable), 25 (timing of chest
physiotherapy: 'before sleeping' and '2-3 hours after meals' both given in textbooks).
MCQ tidy-up: 20 'ase' -> 'base'; 23 'news' -> 'knees'.
No figures in this paper. Case I Q1 and Q5 and Case II Q2 ask candidates to draw diagrams (answer uploaded as a photo).
Case I Q1: the TBSA estimate (about 9-10% deep burns of both forearms and hands, plus superficial facial flash burns) is
approximate - an expert may accept a range.
Case II Q3: the two end-stage pathologies of internal disc disruption are given as isolated disc resorption and disc
herniation (Bogduk) - expert to check.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Physiotherapy): BCSE 2021, batch 1"
GROUP_TAG = "physio2021"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "physiotherapy"
ADDS_TO_PAPER = True  # 2025 is the latest Physiotherapy paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2021 Main Examination, Technical Paper III, Physiotherapy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Physiotherapy"

MCQ = r"""[
{
"n": 1,
"stem": "Shoulder abduction and adduction movement occurs in which plane and about which axis?",
"opts": [
"In the sagittal plane and about lateral axis.",
"In the coronal plane and about anteroposterior axis.",
"In the scapular plane and about anteroposterior axis.",
"In the transverse plane and about the vertical axis."
]
},
{
"n": 2,
"stem": "The maximum amount of air expelled from the lungs after a maximum inhalation is the vital capacity and ranges from 3 to 5 liters. Which of the following explains the vital capacity?",
"opts": [
"Inspiratory reserve volume + Tidal volume + Expiratory reserve volume.",
"Inspiratory reserve volume + Tidal volume.",
"Expiratory reserve volume + Residual volume.",
"Inspiratory reserve volume + Tidal volume + Expiratory reserve volume + Residual volume."
]
},
{
"n": 3,
"stem": "The metabolic equivalent (MET) is the amount of energy it costs to complete a task, and is determined by the amount of oxygen it requires. What is the MET value of a person who is sitting comfortably in a chair?",
"opts": [
"1 MET",
"2 METs",
"3 METs",
"4 METs"
]
},
{
"n": 4,
"stem": "A child holds the head steady and unsupported, pushes down on legs when the feet are on hard surfaces, rolls over from tummy to back, holds the toy and shakes it, brings hands to mouth, and pushes to elbow when lying on stomach. These are the physical development milestones for a child at which age?",
"opts": [
"2 months",
"4 months",
"6 months",
"8 months"
]
},
{
"n": 5,
"stem": "The largest parts of the motor homunculus are the lips, tongues, and toes, which means number of alpha motor neurons innervating these organs are:",
"opts": [
"Less than other regions of the body.",
"More than other regions of the body.",
"Equal to other regions of the body.",
"Motor homunculus and motor units do not have any relationship."
]
},
{
"n": 6,
"stem": "Which of the following is NOT an example of a synarthrodial joint in the body?",
"opts": [
"Coronal suture",
"The fibrous joint between shaft of tibia and fibula",
"Symphysis pubis",
"Metacarpophalangeal joint"
]
},
{
"n": 7,
"stem": "A patient is on Verapamil medication. As a calcium antagonist, which of the following is the action of Verapamil?",
"opts": [
"Causes decreased contractility of heart and vasodilation of coronary arteries.",
"Causes decreased contractility of heart and vasoconstriction of coronary arteries.",
"Causes increased contractility of heart and vasodilation of coronary arteries.",
"Causes increased contractility of heart and vasoconstriction of coronary arteries."
]
},
{
"n": 8,
"stem": "You are assessing a comatosed patient who is breathing independently in the intensive care unit. During the assessment of the range of motion of the right upper extremity, you notice that the patient is breathing unusually. The pattern shows an increase in breathing rate and depth followed by brief pauses in breathing. You should notify the appropriate personnel that the patient is exhibiting which of the following pattern?",
"opts": [
"Biot’s respiration",
"Cheyne-Stokes respiration",
"Kussmaul respiration",
"Paroxysmal nocturnal dyspnea"
]
},
{
"n": 9,
"stem": "On assessment of a patient who has had a stroke, you notice that the patient demonstrates contralateral weakness, contralateral sensory loss of the toes, foot and leg, and inability to make decisions. Urinary incontinence is also noted. The artery that was most likely affected is",
"opts": [
"Internal carotid artery",
"Vertebral artery",
"Anterior cerebral artery",
"Middle cerebral artery"
]
},
{
"n": 10,
"stem": "A patient who complains of fatigue, difficulty swallowing and weakness is diagnosed with myasthenia gravis. The physiotherapist, who is teaching the patient with various conservation methods, understands that this condition is most likely caused by which of the following?",
"opts": [
"Insufficient secretion of acetylcholine.",
"Insufficient dopamine levels.",
"Demyelination of the neurons.",
"Inflammation of the arachnoid and pia mater."
]
},
{
"n": 11,
"stem": "The following are the physiological responses to cold therapy during the first 15 to 20 minutes of cold exposure, EXCEPT",
"opts": [
"Decreased tissue stiffness",
"Decreased circulation",
"Decreased arthrogenic muscle inhibition",
"Decreased muscle spasm"
]
},
{
"n": 12,
"stem": "When utilizing heat modalities, the physiotherapist considers the different conductivity properties of each tissue type. Which of the following tissues has the highest thermal conductivity?",
"opts": [
"Muscle",
"Skin",
"Adipose tissue",
"Cortical bone"
]
},
{
"n": 13,
"stem": "You are assessing the skin of an elderly patient. Understanding the normal age-related changes of the integumentary system, an elderly patient is at risk of the following conditions, EXCEPT",
"opts": [
"Extravasation of blood into the skin and mucous membranes after a minor injury.",
"Heat exhaustion.",
"Skin infections.",
"Increased rate of wound healing."
]
},
{
"n": 14,
"stem": "The deep veins of the legs and the pelvis are the most hospitable sites for venous thrombosis, a condition where a clot forms on the wall of a vein. Which of the following veins is LEAST likely involved in deep vein thrombosis?",
"opts": [
"Peroneal vein",
"Popliteal vein",
"Posterior tibial vein",
"Great saphenous vein"
]
},
{
"n": 15,
"stem": "A woman at 12 weeks’ gestation is informed what to expect during labor and delivery. The patient is diagnosed with spinal cord injury affecting T1. The patient is informed that the following is more likely to occur during birth, EXCEPT",
"opts": [
"A painful birth",
"Ineffective uterine contraction",
"Autonomic hyperreflexia",
"Abnormal progression of labor"
]
},
{
"n": 16,
"stem": "The healing process is subtly or significantly influenced by external factors, which include various treatment modalities. The application of electrical stimulation has the following effects during rehabilitation, EXCEPT",
"opts": [
"Reduced tissue viscosity",
"Enhanced protein synthesis",
"Relaxed muscle spasm",
"Re-established lymphatic flow"
]
},
{
"n": 17,
"stem": "Which of the following drugs is prescribed as a first line therapy for trigeminal neuralgia?",
"opts": [
"Gabapentin",
"Carbamazepine",
"Phenytoin",
"Baclofen"
]
},
{
"n": 18,
"stem": "Which of the following is the correct way of performing the McMurray test?",
"opts": [
"Patient position: seated with the knee flexed at 90-degrees; Action: the therapist internally and externally rotates the tibia.",
"Patient position: prone with the knee flexed at 90-degrees; Action: the therapist applies an axial loads as the lower leg is internally and externally rotated.",
"Patient position: supine; Action: the therapist extends the knee with the tibia internally rotated and applies varus stress, and then extends the knee with tibia externally rotated and applies valgus stress.",
"Patient position: supine; Action: the therapist flexes the knee and medially rotates the tibia as the patella is pressed medially with the heel of the other hand, using the fingers to palpate for the medial femoral condyle."
]
},
{
"n": 19,
"stem": "On gait assessment and balance evaluation, the patient demonstrates difficulty in advancing the trunk forward in terminal stance. The pelvis flexes forward to maintain vertical orientation of the trunk. Increased lumbar spine extension is observed. Based on these findings and on the gait pattern of the patient, which of the following conditions is most likely?",
"opts": [
"Hip extensor weakness",
"Hip abductor weakness",
"Hip pain",
"Hip flexion contracture"
]
},
{
"n": 20,
"stem": "A patient with cervical pain that radiates to the deltoid area and anterior aspect of the entire arm to the ase of the thumb is being evaluated by the physiotherapist. Physical examination reveals a positive result for a foraminal compression test or spurling test. Cervical radiculopathy is suspected. Which of the following is the diagnostic method of choice for the evaluation of cervical radiculopathy?",
"opts": [
"Magnetic resonance imaging",
"Plain radiography",
"CT scan",
"Myelography with CT scanning"
]
},
{
"n": 21,
"stem": "A total rehabilitation program consists of two basic elements: therapeutic modalities and therapeutic exercise. For a therapeutic exercise to be effective, specific parameters must be followed sequentially. I. Flexibility and range of motion. II. Strength and muscle endurance. III. Proprioception, coordination, and agility. The parameters in their proper sequence are:",
"opts": [
"I, II, III",
"I, III, II",
"II, I, III",
"III, I, II"
]
},
{
"n": 22,
"stem": "Direct-thrust, a direct manipulation technique, requires well-localized and specifically-directed forces. This technique is contraindicated to the following patients, EXCEPT",
"opts": [
"A patient with spinal deformity.",
"A patient with osteomalacia.",
"A patient on systemic anticoagulation treatment.",
"A patient with atlanto-occipital dysfunction."
]
},
{
"n": 23,
"stem": "The child’s left leg is shorter than the right in supine position with the hips and news flexed. Assessment findings indicate that the child has developmental dysplasia of the hip. Before the surgery, traction is advised to the patient. Which of the following is the most appropriate traction for the patient?",
"opts": [
"Buck’s extension traction",
"Bryant’s traction",
"Russel traction",
"90-90 traction"
]
},
{
"n": 24,
"stem": "When suctioning the patient, the following actions by the physiotherapist ensures safety and maximal benefit of the therapy, EXCEPT",
"opts": [
"Use of sterile technique.",
"Suctioning intermittently for 10 seconds.",
"Lubricating the catheter with sterile water before suctioning.",
"Application of suction when inserting the catheter."
]
},
{
"n": 25,
"stem": "Chest physiotherapy intervention uses percussion and vibration over the thorax to loosen the respiratory secretions in the affected segments of the lung. Which of the following is the best time to perform chest physiotherapy manipulations?",
"opts": [
"Before sleeping.",
"2 to 3 hours before meals.",
"2 to 3 hours after meals.",
"After a morning exercise"
]
},
{
"n": 26,
"stem": "Non-steroidal anti-inflammatory drugs are the most frequently used anti-inflammatory drugs for the treatment of musculoskeletal injuries. Which of the following NSAIDs is the most recommended drug for a patient who has a history of peptic ulcer disease?",
"opts": [
"Ibuprofen",
"Celecoxib",
"Aspirin",
"Indomethacin"
]
},
{
"n": 27,
"stem": "Manipulative care is included in the comprehensive program for a female patient with a musculoskeletal problem involving the neck. Before the start of the therapy, the patient should be informed that which of the following is most likely to occur as a side effect of manipulation?",
"opts": [
"Increased or early menses",
"Weakness",
"Increased sweating",
"Increased neck discomfort"
]
},
{
"n": 28,
"stem": "You are looking at the complete blood count report of a patient who had come to you with complaints of severe right knee pain that is swollen and limited in range of motion. You observe that total white blood cells had raised over 13000/microlitre, Neutrophils count had raised over 70%, and the inflammatory markers the CRP level is raised more than normal and ESR is extremely high. From the blood report, which of the following will you suspect the most?",
"opts": [
"Acute stage septic arthritis of the right knee or the peri-articular infection.",
"Acute primary osteoarthritis of the right knee.",
"Secondary osteoarthritis.",
"Referred pain of the psoas abscess."
]
},
{
"n": 29,
"stem": "A patient complains of low back pain that radiates down to the leg. The patient reports that the pain is usually aggravated by bending or sitting and alleviated by standing. Which of the following tests is the most specific for disk herniation?",
"opts": [
"Straight-leg raise test",
"Contralateral-leg raise test",
"Slump test",
"Nachlas test"
]
},
{
"n": 30,
"stem": "A patient has limited knee extension owing to tight semimembranosus tendon of the hamstrings. You want to increase the extensibility of this tendon before applying stretching manipulation. Which of the following electrotherapy agents is most effective in heating this tendon?",
"opts": [
"Ultrasonotherapy",
"Shortwave diathermy",
"Microwave diathermy",
"Contrast bath"
]
}
]"""

KEY = {
    1: ("b", "Abduction and adduction take place in the coronal (frontal) plane about an anteroposterior (sagittal) axis."),
    2: ("a", "Vital capacity = inspiratory reserve volume + tidal volume + expiratory reserve volume; adding residual volume gives total lung capacity."),
    3: ("a", "1 MET is the resting energy cost of sitting quietly (about 3.5 mL O2/kg/min)."),
    4: ("b", "Steady head control, pushing down on the legs, rolling tummy to back, shaking a toy, hands to mouth and pushing up on the elbows are 4-month milestones."),
    5: ("b", "Large cortical areas for the lips, tongue and digits reflect many motor neurons with small motor units, giving fine control."),
    7: ("a", "Verapamil blocks L-type calcium channels: reduced myocardial contractility (and heart rate) and dilatation of the coronary and peripheral arteries."),
    9: ("c", "Anterior cerebral artery: contralateral leg-predominant weakness and sensory loss, frontal signs (abulia, poor judgement) and urinary incontinence."),
    11: ("a", "Cold increases tissue stiffness (reduces extensibility); it reduces circulation, muscle spasm and arthrogenic muscle inhibition."),
    13: ("d", "Ageing skin heals more slowly; bruising (senile purpura), heat illness and skin infection are all more likely."),
    14: ("d", "The great saphenous vein is a superficial vein; DVT involves the deep veins (peroneal, posterior tibial, popliteal, femoral)."),
    15: ("a", "With a T1 (above T6-T10) injury labour is usually painless; autonomic dysreflexia, weak contractions and abnormal progress are risks."),
    16: ("a", "Reducing tissue viscosity is a thermal effect of heating; electrical stimulation is used for muscle pumping (lymph flow), spasm relief and tissue healing."),
    17: ("b", "Carbamazepine is the first-line drug for trigeminal neuralgia."),
    18: ("c", "McMurray: supine, knee fully flexed, then extended with the tibia rotated and a varus or valgus stress, feeling for a click/ pain from the meniscus."),
    19: ("d", "A hip flexion contracture stops the hip extending in terminal stance, so the pelvis tilts forward and lumbar lordosis increases."),
    20: ("a", "MRI is the imaging method of choice for cervical radiculopathy (shows discs, roots and cord); CT myelography is used when MRI is not possible."),
    21: ("a", "Rehabilitation progresses from flexibility and range of motion to strength and endurance, then proprioception, coordination and agility."),
    23: ("b", "Bryant's (gallows) traction is used in young children (under about 2-3 years) with DDH or femoral fractures."),
    24: ("d", "Suction is applied only while withdrawing the catheter, never while inserting it."),
    26: ("b", "Celecoxib, a selective COX-2 inhibitor, causes less gastric mucosal damage than non-selective NSAIDs."),
    27: ("d", "Temporary local soreness or increased neck discomfort is the commonest side effect of spinal manipulation."),
    28: ("a", "A painful swollen joint with raised WBC and neutrophils and high CRP/ ESR suggests septic arthritis (or peri-articular infection) - urgent referral."),
    29: ("b", "The crossed (contralateral) SLR is the most specific test for disc herniation; the ipsilateral SLR is sensitive but not specific."),
    30: ("a", "Ultrasound is absorbed most by collagen-rich tissue such as tendon, so it heats the semimembranosus tendon best."),
}
FIX = {
    20: {"stem": "A patient with cervical pain that radiates to the deltoid area and anterior aspect of the entire arm to the base of the thumb is being evaluated by the physiotherapist. Physical examination reveals a positive result for a foraminal compression test or spurling test. Cervical radiculopathy is suspected. Which of the following is the diagnostic method of choice for the evaluation of cervical radiculopathy?"},
    23: {"stem": "The child’s left leg is shorter than the right in supine position with the hips and knees flexed. Assessment findings indicate that the child has developmental dysplasia of the hip. Before the surgery, traction is advised to the patient. Which of the following is the most appropriate traction for the patient?"},
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "The pubic symphysis is classified structurally as a",
            ["fibrous joint (suture)", "primary cartilaginous joint (synchondrosis)", "secondary cartilaginous joint (symphysis)", "synovial joint"], "c",
            "The pubic symphysis has hyaline cartilage on the bone ends joined by a fibrocartilage disc: a secondary cartilaginous joint, slightly movable."),
    new_mcq(2, T, "A patient with myasthenia gravis is starting an exercise programme. Exercise sessions are best scheduled",
            ["late in the evening, when the patient is most tired", "about an hour after the anticholinesterase dose, earlier in the day, with rest periods", "just before the next dose of medication is due", "immediately after a hot bath to relax the muscles"], "b",
            "Strength is best at the peak effect of pyridostigmine and earlier in the day; fatigue and heat worsen weakness, so short sessions with rests are used."),
    new_mcq(3, T, "Which superficial heating agent transfers heat mainly by convection?",
            ["Hot pack", "Paraffin wax bath", "Fluidotherapy", "Infrared lamp"], "c",
            "Fluidotherapy circulates heated air and particles (convection); hot packs and paraffin heat by conduction and infrared by radiation."),
    new_mcq(4, T, "Which of the following is a contraindication to high-velocity thrust manipulation of the cervical spine?",
            ["Mechanical neck pain", "Stiffness of a cervical facet joint", "Upper cervical (atlanto-axial) instability, as in rheumatoid arthritis or Down syndrome", "Mild muscle guarding"], "c",
            "Ligamentous instability of the upper cervical spine risks cord or vertebral artery damage; the other findings are reasons to treat."),
    new_mcq(5, T, "During chest physiotherapy, percussion (clapping) should NOT be applied over",
            ["the posterior basal area of the chest", "the lateral chest wall", "a fresh rib fracture", "a chest covered with a thin towel"], "c",
            "Percussion is avoided over fractures, surgical wounds, the spine, kidneys and breast tissue; a thin towel over the chest is normal practice."),
    saq(1, T, """Explain pain mechanisms and modulation of pain.
a) Pain mechanisms. (2.5 marks)
b) Modulation of pain. (2.5 marks)""",
        [("a) Nociceptive pathway: transduction (nociceptors - A-delta fast, C slow fibres), transmission (dorsal horn, spinothalamic tract, thalamus), perception (somatosensory and limbic cortex); types of pain mechanism: nociceptive (and inflammatory - peripheral sensitisation), neuropathic (nerve lesion), nociplastic/ central sensitisation", 2.5),
         ("b) Gate control theory (Melzack and Wall 1965: A-beta input via substantia gelatinosa closes the gate); descending inhibition from periaqueductal grey and rostral ventromedial medulla (serotonin, noradrenaline); endogenous opioids (endorphins, enkephalins, dynorphins); conditioned pain modulation/ DNIC; facilitation (wind-up); psychological factors; clinical use - TENS, exercise, education", 2.5)],
        """a) Pain mechanisms: pain follows four steps - transduction, transmission, perception and modulation. Transduction: a noxious mechanical, thermal or chemical stimulus activates nociceptors (free nerve endings); chemicals from damaged tissue (bradykinin, prostaglandins, histamine, substance P) lower their threshold (peripheral sensitisation, the basis of inflammatory pain). Transmission: fast, myelinated A-delta fibres carry sharp, well-localised 'first' pain and slow, unmyelinated C fibres carry dull, burning 'second' pain to the dorsal horn, where they synapse (glutamate, substance P) with second-order neurons that cross and ascend in the spinothalamic tract to the thalamus. Perception: the somatosensory cortex gives location and intensity, and the limbic system and prefrontal cortex give the emotional and cognitive meaning. Clinically, pain mechanisms are classed as nociceptive (tissue damage, e.g. sprain), neuropathic (lesion or disease of the somatosensory nervous system, e.g. radiculopathy, diabetic neuropathy) and nociplastic (altered processing with central sensitisation, e.g. fibromyalgia, some chronic low back pain).
b) Modulation: the nervous system can increase or decrease the pain signal. Gate control theory (Melzack and Wall, 1965): activity in large A-beta touch fibres excites inhibitory interneurons in the substantia gelatinosa, which 'close the gate' on transmission cells - the basis of rubbing, massage and conventional TENS. Descending inhibition: the periaqueductal grey and rostral ventromedial medulla (nucleus raphe magnus) send serotonergic and noradrenergic fibres to the dorsal horn. Endogenous opioids (beta-endorphin, enkephalins, dynorphins) act on opioid receptors at spinal and supraspinal levels (acupuncture-like TENS, exercise-induced hypoalgesia). Conditioned pain modulation (diffuse noxious inhibitory controls): one painful stimulus reduces pain elsewhere. Facilitation also occurs - repeated C-fibre input causes wind-up and central sensitisation. Mood, attention, fear and beliefs change modulation, which is why education and graded activity help."""),
    saq(2, T, """Yongmin is a 50-year-old woman who recently suffered a hand injury. The flexor tendons of her 2nd, 3rd and 4th fingers are injured. She has now developed tingling and numbness in her hands and she has problems with manipulating and grasping objects. A hand therapist has fabricated a hand splint to support wound healing.
Assign the ICF nomenclature to the case in terms of Health condition, Body structure, Body function, Impairment, Activity and participation restriction, Personal factors and Environmental factors.""",
        [("Health condition: flexor tendon injury of the index, middle and ring fingers (hand injury, with probable nerve involvement); Body structure: flexor tendons (FDS/ FDP) of the 2nd-4th fingers, skin/ wound and digital (or median) nerves of the hand", 1),
         ("Body function and impairment: reduced finger flexion range and grip/ pinch strength, altered sensation (tingling, numbness), pain, wound healing; impairment = problem in body function or structure (loss of active finger flexion, sensory loss)", 1.5),
         ("Activity limitation and participation restriction: difficulty grasping, holding and manipulating objects (fine hand use), self-care (dressing, eating, washing), household tasks and cooking; restriction in work, domestic roles and social/ community life", 1.5),
         ("Personal factors: 50 years, female (also hand dominance, occupation, coping, motivation); Environmental factors: splint (assistive product - facilitator), hand therapist and health services, family support, access to care, home/ work demands (barriers or facilitators)", 1)],
        """Using the ICF (WHO, 2001):
Health condition: flexor tendon injury of the 2nd, 3rd and 4th fingers (hand injury), with tingling and numbness suggesting injury or irritation of the digital or median nerve.
Body structure: flexor digitorum superficialis and profundus tendons of the index, middle and ring fingers; the skin and wound of the hand; the digital nerves.
Body function: movement functions (active finger flexion, grip and pinch strength), sensory functions (touch, tingling and numbness) and pain; healing of skin and tendon.
Impairment (a problem in body function or structure): loss of active finger flexion and range of motion, reduced grip strength, sensory loss and paraesthesia, the wound and possible adhesions or stiffness.
Activity limitation and participation restriction: difficulty grasping, holding and manipulating objects (fine hand use, carrying), so self-care (buttoning, eating, washing), cooking and household work are limited; participation is restricted in her work, family and domestic roles and community or religious activities.
Personal factors: 50-year-old woman; also hand dominance, occupation, education, coping style and motivation (not stated in the case).
Environmental factors: the hand splint (assistive product - a facilitator), the hand therapist and health services, family support and access to follow-up (facilitators); demands of her home or workplace and distance to services (possible barriers)."""),
    saq(3, T, """A 30-year-old woman with a history of multiple pregnancies (gravida 6, para 3) presents with heaviness and pain in the vaginal region at 34 weeks of gestation. She reports urine leakage on sneezing, laughing and during sexual intercourse for the past two months. She wants to manage her urinary incontinence as soon as possible to stop the symptoms progressing.
a) List the topics that you find relevant to discuss in your interview with the patient. (1.5 marks)
b) Mention at least five healthy bladder habits as an early intervention to manage incontinence symptoms. (1.5 marks)
c) Explain how you would manage this case, from physiotherapy assessment to treatment and possible follow-up. (2 marks)""",
        [("a) Urinary symptoms: onset, type (stress/ urge/ mixed), frequency of leaks, amount, pads, triggers, frequency/ nocturia, bladder diary; fluid intake; bowel habits/ constipation; obstetric history (deliveries, birth weights, tears, instruments); prolapse symptoms (heaviness, bulge); sexual function; medical history, cough, weight, medicines; impact on quality of life; goals; red flags (blood in urine, pain, fever)", 1.5),
         ("b) Any five: drink 1.5-2 L of fluid a day (not restricting); limit caffeine, alcohol and fizzy drinks; avoid 'just in case' voiding - void about every 3-4 hours; sit fully on the toilet, relax, do not strain or hover; avoid constipation (fibre, fluids); 'the knack' (pelvic floor contraction before cough/ sneeze); healthy weight; stop smoking", 1.5),
         ("c) Assessment (consent; bladder diary, questionnaire e.g. ICIQ-UI SF; posture, abdominal and pelvic floor assessment - PERFECT/ Modified Oxford if trained and appropriate in pregnancy); treatment: supervised pelvic floor muscle training (slow and fast contractions, about 8-12 x 3 sets daily), the knack, bladder habits, avoid heavy lifting/ straining, lifestyle; liaise with obstetrician about prolapse/ heaviness; follow-up through delivery and postnatally (6 weeks), continue PFMT at least 3 months, refer if no improvement", 2)],
        """a) Interview topics: the urinary symptoms - when they started, what causes leakage (cough, sneeze, laugh, intercourse - stress incontinence), any urgency or urge leakage (mixed incontinence), frequency of leaks and amount, pad use, day and night frequency, a 3-day bladder diary; fluid intake (amount and type - caffeine, alcohol); bowel habits, constipation and straining; obstetric history - number and type of deliveries, birth weights, long labours, instrumental births, perineal tears; symptoms of pelvic organ prolapse (heaviness, dragging, a bulge); sexual function and pain; medical history (chronic cough, diabetes, urinary infections, obesity), medicines, smoking, occupation and lifting; the impact on daily life, mood and quality of life; her goals; and red flags (blood in the urine, pain on passing urine, fever, sudden change) that need medical review.
b) Healthy bladder habits: (1) drink about 1.5-2 litres of fluid a day - do not cut down fluids; (2) reduce caffeine (tea, coffee, cola), alcohol and fizzy drinks, which irritate the bladder; (3) avoid going 'just in case' - pass urine about every 3-4 hours (4-8 times a day) when the bladder is full; (4) sit fully on the toilet with the feet supported, relax and do not strain or hover; (5) prevent constipation with fibre, fluids and activity; (6) use 'the knack' - tighten the pelvic floor before coughing, sneezing, laughing or lifting; (7) keep a healthy weight and stop smoking.
c) Management: explain and take consent; assess with a bladder diary and a validated questionnaire (e.g. ICIQ-UI short form), observe posture and breathing, assess the abdominal wall and, if trained and appropriate at 34 weeks, the pelvic floor (Modified Oxford scale/ PERFECT scheme). Treatment: supervised pelvic floor muscle training - slow, maximal holds (6-10 seconds, 8-12 repetitions) and fast contractions, three times a day in different positions; the knack; bladder habits; avoid heavy lifting and straining; posture and breathing; lifestyle advice. Because of the heaviness and the history of several pregnancies, inform the obstetrician to rule out prolapse and other problems. Follow-up: review every few weeks until delivery, then after birth (from the first days and at about 6 weeks postnatally) continue PFMT for at least 3 months; re-measure the bladder diary and questionnaire; refer to a gynaecologist or urogynaecologist if symptoms persist or prolapse is found."""),
    saq(4, T, """An athlete sustained a left ankle injury during a game the previous night. The history suggests an inversion injury. He can barely put weight on his left foot. He complains of pain over the lateral aspect; the ankle is grossly swollen and ecchymotic.
Provide your management plan, including the assessment findings, radiological investigations, pharmacological and non-pharmacological pain management (the types and doses), and the PEACE and LOVE protocols.""",
        [("Assessment: mechanism, previous sprains, ability to bear weight; swelling, bruising; palpation of ATFL, CFL, PTFL, malleoli, base of 5th metatarsal, navicular, syndesmosis; ROM, strength; special tests - anterior drawer (ATFL), talar tilt (CFL), squeeze/ external rotation tests (high ankle sprain); grade (likely grade II-III lateral ligament sprain)", 1.5),
         ("Radiology: Ottawa ankle rules - X-ray (AP, lateral, mortise) if malleolar bone tenderness or unable to bear weight four steps (he can barely bear weight, so X-ray); 5th metatarsal/ navicular tenderness - foot X-ray; ultrasound/ MRI for ligament or osteochondral injury if not settling", 1),
         ("Pharmacological (by the doctor): paracetamol 1 g every 6 hours (max 4 g/day) first; NSAIDs (e.g. ibuprofen 400 mg three times daily with food, short course, or topical NSAID) only if needed - PEACE advises avoiding anti-inflammatories in the first days", 1),
         ("PEACE (immediately): Protect, Elevate, Avoid anti-inflammatories, Compress, Educate; LOVE (later): Load, Optimism, Vascularisation, Exercise; plus crutches/ brace or taping, progressive ROM, strengthening (peroneals), proprioception/ balance, sport-specific training and return-to-sport criteria", 1.5)],
        """Assessment: history - mechanism (inversion and plantarflexion), a 'pop', immediate swelling, previous sprains, ability to walk; observation - gross swelling and bruising over the lateral ankle, gait (barely weight-bearing); palpation - tenderness over the anterior talofibular ligament (ATFL), calcaneofibular ligament (CFL) and posterior talofibular ligament, and over bone (posterior edge and tip of both malleoli, base of the 5th metatarsal, navicular) and the syndesmosis; range of motion and strength as pain allows; special tests - anterior drawer (ATFL), talar tilt (CFL), squeeze and external rotation tests (high ankle/ syndesmosis sprain), neurovascular check. Likely finding: a grade II-III lateral ligament sprain (ATFL with or without CFL); delayed examination at 4-5 days is more accurate for laxity.
Radiological investigation: apply the Ottawa ankle rules - an ankle X-ray (AP, lateral and mortise views) is needed if there is bone tenderness at the posterior edge or tip of either malleolus or the patient cannot bear weight for four steps; he can barely bear weight, so an X-ray is indicated to rule out a fracture. Foot X-rays if the base of the 5th metatarsal or navicular is tender. Ultrasound or MRI if symptoms persist (ligament tear, osteochondral lesion, syndesmosis injury).
Pharmacological pain management (prescribed by the doctor): paracetamol 1 g every 4-6 hours, maximum 4 g a day, is first line; a topical NSAID gel, or a short course of an oral NSAID such as ibuprofen 400 mg three times a day with food (maximum 1.2 g a day over the counter), may be added if pain is not controlled - but PEACE advises avoiding anti-inflammatories in the first days because they may impair tissue healing.
Non-pharmacological: relative rest and crutches, a compression bandage or brace, elevation, gentle pain-free movement; ice can be used briefly for pain (not emphasised in PEACE).
PEACE and LOVE (Dubois and Esculier, 2020): immediately after injury - P Protect (limit painful movement and loading for 1-3 days), E Elevate (above the heart), A Avoid anti-inflammatories, C Compress (bandage, taping), E Educate (active approach, avoid over-treatment, realistic recovery time). After the first days - L Load (early, pain-guided weight bearing and exercise), O Optimism (positive expectations), V Vascularisation (pain-free aerobic activity such as cycling), E Exercise (range of motion, strengthening of peroneals and calf, proprioception and balance training on wobble board, then agility, hopping and sport-specific drills). Return to sport when pain-free, with full range, strength and balance equal to the other side and functional hop tests passed; use a brace or taping for the next season to prevent re-injury."""),
]

C1 = """Case I
A young man was brought to the hospital after a gas cylinder exploded while he was cooking in the kitchen. He sustained burn injuries to both forearms including the digits. There are also signs of flash burns on his face. The burn sites have broken blisters and non-blanching areas, and are white, leathery and relatively painless (mild or no pain). Although he has no abdominal burn, he complains of abdominal pain. Family members recall that the patient was thrown several metres away from the blast. He is now admitted and managed in the surgical ward. He has an underwater-seal chest drain on the right side, where he sustained multiple rib fractures."""
C2 = """Case II
A 51-year-old male construction worker with no previous history of back pain experienced sudden stabbing pain in the low back several weeks ago after lifting a heavy hose. He dropped the hose and could not immediately straighten because of severe pain. After 10 minutes the pain subsided somewhat and he continued working, using a 30 kg jackhammer in a flexed posture. After half an hour of operating the jackhammer, his back pain recurred and became increasingly severe over the next several hours, until he could not bend or straighten. A co-worker drove him home and he went to bed, as lying down, while still painful, felt more comfortable than standing or sitting. After several days in bed he was able to get up for trips to the toilet and meals, although sitting in either a hard or a soft chair aggravated the pain.
Ten days after the onset of symptoms, while walking up a hill, he experienced a sudden severe pain in the middle of the right buttock radiating down the posterolateral thigh and the lateral leg and ankle, while his back pain diminished. Once leg symptoms became dominant, pain was aggravated by sitting and changing position and relieved by standing and walking. Coughing, sneezing, laughing and straining during bowel movements aggravated the buttock pain.
Observation: the patient is strong and muscular and normally stands erect without deformity. No muscle wasting. Loss of lumbar lordosis.
Palpation: mild pain to firm palpation in the lumbosacral region. No palpable step.
Range of motion: spinal flexion is markedly restricted and causes radiating pain to the right buttock. Extension is negative, as is bilateral lateral bending, although pain occurs in the right buttock when bending to that side.
Strength: walks on heels, toes and the lateral and medial borders of the feet without difficulty. The right extensor hallucis longus (EHL) is slightly weaker than the left. The right gluteus medius is graded Good minus (4-).
Flexibility: normal soft tissue extensibility in the lower limb muscles.
Girth: no muscle wasting at mid-thigh or mid-calf level.
Sensation: normal except for a small area over the dorsomedial aspect of the right forefoot, where pinprick is diminished.
Deep tendon reflexes: knee and ankle reflexes brisk and equal; plantar responses downward. Mild diminution of the right tibialis posterior reflex.
Special tests: right straight leg raise (SLR) limited to 30 degrees with a positive Lasegue sign, pain radiating down the posterior thigh. Left SLR 75 degrees with a negative Lasegue sign. Positive slump test on the right. Femoral nerve stretch test negative on both sides. A prone press-up somewhat relieves and centralises the pain.
Sacroiliac and hip joints: Gaenslen test and FABER manoeuvre negative. Peripheral circulation: lower limb pulses intact."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. What is the Wallace rule of nines? Draw a diagram showing the burn percentages of the different body parts. Give an approximate TBSA burn percentage and the degree of burns for this patient. (1 + 4 + 3)", 8,
       [("Rule of nines: quick estimate of total body surface area (TBSA) burned in adults - body divided into areas of 9% or multiples of 9 (palm with fingers about 1% for small/ patchy burns; Lund and Browder chart more accurate, especially in children)", 1),
        ("Diagram (adult): head and neck 9%, each upper limb 9%, front of trunk 18%, back of trunk 18%, each lower limb 18% (9% front, 9% back), perineum 1% = 100%", 4),
        ("This patient: both forearms and hands about 4.5% each = about 9% (Lund-Browder about 11%); white, leathery, painless, non-blanching = full-thickness (third-degree) with some deep partial-thickness (broken blisters); face flash burns superficial (first-degree/ superficial partial - erythema alone not counted in TBSA)", 3)],
       """The Wallace rule of nines is a quick bedside method to estimate the percentage of total body surface area (TBSA) burned in adults: the body is divided into regions that are 9% or multiples of 9%. For patchy or small burns the patient's palm with fingers is about 1% TBSA; the Lund and Browder chart is more accurate, especially in children (larger head, smaller legs).
Diagram (adult, front and back outline): head and neck 9%; each upper limb 9% (front 4.5%, back 4.5%); anterior trunk 18%; posterior trunk 18%; each lower limb 18% (front 9%, back 9%); perineum/ genitalia 1% - total 100%.
This patient: both forearms including the hands and digits - roughly half of each upper limb, about 4.5% x 2 = about 9% TBSA (about 10-11% using Lund and Browder: forearm 3% and hand 2.5% each side). The burns are white, leathery, non-blanching and relatively painless, which means full-thickness (third-degree) burns, with deep partial-thickness areas where blisters have broken. The facial flash burns are usually superficial (first-degree or superficial partial-thickness); simple erythema is not counted in the TBSA. So: about 9-10% TBSA, mainly full-thickness burns of both forearms and hands, plus superficial facial flash burns. The hands and face are special areas that need specialist burn care."""),
    it("2. How will you tell, by looking at the chest drain, whether it is draining a pleural collection or a pneumothorax?", 2,
       [("Pneumothorax: air bubbles through the underwater seal (bubbling, especially on coughing/ expiration) - an air leak; little or no fluid", 1),
        ("Pleural collection (haemothorax/ effusion): fluid (blood or serous) collecting in the drainage bottle without bubbling; swinging of the fluid level with breathing in both shows the drain is patent", 1)],
       """In a pneumothorax the drain removes air: bubbling is seen in the underwater-seal chamber (continuous, or on expiration and coughing), showing an air leak from the lung, with little fluid. In a pleural collection (haemothorax, effusion, empyema) fluid - blood, serous fluid or pus - drains into the bottle and the volume rises, without bubbling. In both, the fluid level in the tube swings (rises on inspiration, falls on expiration in a spontaneously breathing patient), which shows the tube is patent; no swinging suggests a blocked or kinked tube or a re-expanded lung. Bubbling stops once the air leak has sealed."""),
    it("3. Will you suggest this patient for a skin graft? Substantiate your answer with clinical reasoning. (1 + 2)", 3,
       [("Yes - for the full-thickness (white, leathery, painless) areas", 1),
        ("Reasoning: full-thickness burns destroy the dermis and its appendages (hair follicles, sweat glands), so they cannot re-epithelialise except slowly from the edges, with severe scarring and contracture; early excision and grafting of the hands/ forearms preserves function, reduces infection and hypertrophic scarring; superficial facial burns heal without grafting", 2)],
       """Yes. The forearm and hand burns are white, leathery, non-blanching and painless - full-thickness (or deep dermal) burns. All of the dermis, including the hair follicles and sweat glands from which new epithelium grows, is destroyed, so these areas cannot heal by themselves except slowly by contraction and growth from the edges, which produces thick hypertrophic scars and contractures. Over the hands and digits this would cause severe loss of function (claw deformity, web-space contractures). Early tangential excision and skin grafting (sheet split-thickness grafts on the hands) gives faster closure, less infection and fluid loss, less scarring and better function and appearance. The superficial facial flash burns will heal by themselves in about 1-2 weeks and do not need grafting."""),
    it("4. Differentiate the degrees of burns with the help of a labelled skin diagram.", 5,
       [("Labelled diagram: epidermis, dermis (papillary and reticular, hair follicles, sweat glands, nerve endings, blood vessels), subcutaneous fat, muscle/ bone; depth line for each degree", 2),
        ("First-degree/ superficial (epidermis): red, dry, blanches, painful, no blisters, heals in about 7 days without scar; superficial partial-thickness (papillary dermis): blisters, moist, pink, blanching, very painful, heals in 2-3 weeks", 1.5),
        ("Deep partial-thickness (reticular dermis): mottled red/ white, slow capillary refill, less pain, heals over 3+ weeks with scarring - often grafted; full-thickness/ third-degree (whole dermis): white, brown or black, leathery, non-blanching, painless, needs grafting; fourth-degree: muscle, tendon, bone", 1.5)],
       """Diagram: a cross-section of skin labelled epidermis, dermis (upper papillary and deeper reticular layers, with hair follicles, sweat and sebaceous glands, nerve endings and blood vessels), subcutaneous tissue (fat), and muscle/ bone below, with lines showing the depth of each degree of burn.
First-degree (superficial): epidermis only; red, dry, blanches on pressure, painful, no blisters (e.g. sunburn, flash burn); heals in 3-7 days without scarring.
Second-degree superficial partial-thickness: epidermis and papillary dermis; blisters, moist, pink or red, blanches with brisk capillary refill, very painful; heals in 10-21 days with little scarring.
Second-degree deep partial-thickness: into the reticular dermis; blisters may be broken, mottled red and white, slow or absent blanching, reduced pain (pressure sensation kept); heals slowly (over 3 weeks) with hypertrophic scarring - usually excised and grafted.
Third-degree (full-thickness): the whole epidermis and dermis destroyed; white, brown or black, leathery and dry (eschar), non-blanching, painless (nerve endings destroyed), thrombosed vessels may be seen; cannot heal on its own - needs grafting; circumferential burns may need escharotomy.
Fourth-degree: extends into fat, muscle, tendon or bone (e.g. electrical burns); needs debridement, flaps or amputation."""),
    it("5. Define burn shock. Enumerate the clinical features of burn shock. (1 + 3)", 4,
       [("Definition: hypovolaemic and distributive shock after major burns (usually >15-20% TBSA) from massive capillary leak of fluid and protein into tissues, plus inflammatory mediators and myocardial depression - inadequate tissue perfusion", 1),
        ("Features: tachycardia, hypotension (late), cool clammy peripheries, delayed capillary refill, thirst, restlessness/ anxiety then confusion, low urine output (<0.5 mL/kg/h), raised haematocrit (haemoconcentration), metabolic acidosis/ raised lactate, oedema, tachypnoea", 3)],
       """Burn shock is a combined hypovolaemic and distributive shock that develops in the first 24-48 hours after a major burn (usually over about 15-20% TBSA in adults, 10% in children). Burn injury releases inflammatory mediators that increase capillary permeability throughout the body, so plasma water, electrolytes and protein leak into the tissues; together with evaporative loss from the wound and myocardial depression, this reduces circulating volume and cardiac output, giving inadequate tissue perfusion.
Clinical features: tachycardia and a weak, thready pulse; hypotension (a late sign); pale, cool, clammy peripheries with delayed capillary refill; thirst; anxiety, restlessness, then confusion and drowsiness; tachypnoea; reduced urine output (oliguria, below 0.5 mL/kg/h in adults); haemoconcentration (raised haematocrit), metabolic acidosis and raised lactate; marked oedema of burned and unburned tissues; and, if untreated, multi-organ failure (acute kidney injury)."""),
    it("6. Write a short note on fluid resuscitation after burn injury (include the Parkland formula).", 4,
       [("Indication: adults with burns >15% TBSA (children >10%) need IV fluid; large-bore IV cannulae; crystalloid - Ringer's lactate (Hartmann's)", 1),
        ("Parkland formula: 4 mL x body weight (kg) x %TBSA over the first 24 hours from the time of the burn; half in the first 8 hours, half over the next 16 hours; children add maintenance fluid (with dextrose); example calculation", 2),
        ("Monitoring and titration: urine output 0.5 mL/kg/h in adults (1 mL/kg/h in children; 1-1.5 for electrical burns) via catheter; vital signs, mental state, lactate; adjust rate to avoid under-resuscitation and fluid creep (compartment syndromes); colloid may be added after 12-24 h", 1)],
       """Fluid resuscitation replaces the large fluid losses caused by capillary leak after a burn and prevents burn shock and kidney failure. It is needed for burns over about 15% TBSA in adults (10% in children), or smaller burns with inhalation injury or other trauma. Two large-bore cannulae are placed (through unburned skin if possible) and a warmed crystalloid - Ringer's lactate (Hartmann's solution) - is given.
Parkland formula: total fluid in the first 24 hours = 4 mL x body weight (kg) x %TBSA burned (partial- and full-thickness only). Half is given in the first 8 hours, counted from the time of the burn (not of arrival), and the other half over the next 16 hours. Example: a 60 kg man with 20% TBSA needs 4 x 60 x 20 = 4800 mL - 2400 mL in the first 8 hours (300 mL/h) and 2400 mL over the next 16 hours (150 mL/h). Children also receive maintenance fluid containing dextrose. Many centres now start at 2-4 mL/kg/%TBSA (modified formulas).
The formula is only a starting point: the rate is titrated hourly to the urine output via a urinary catheter - 0.5 mL/kg/h in adults (about 30-50 mL/h), 1 mL/kg/h in children (higher in electrical burns) - together with heart rate, blood pressure, mental state and lactate. Under-resuscitation causes shock and kidney injury; over-resuscitation ('fluid creep') causes oedema, pulmonary oedema and abdominal or limb compartment syndromes. In this patient (about 9-10% TBSA) oral or modest IV fluids may suffice, but the blast injury and abdominal pain (possible internal bleeding) need close monitoring."""),
    it("7. How is a mesh graft different from a split-thickness graft?", 3,
       [("Split-thickness skin graft (STSG): epidermis plus part of the dermis harvested with a dermatome (usually thigh); can be applied as a sheet (unmeshed) - better appearance, used on face and hands, but fluid/ blood can collect under it", 1.5),
        ("Mesh graft: an STSG passed through a mesher to cut a lattice of slits so it expands (1:1.5 to 1:3 or more) - covers larger areas when donor skin is limited, allows drainage of blood/ serum, conforms to uneven beds; heals with a mesh (crocodile-skin) pattern, more contraction and poorer cosmetic result - avoided on face and hands where possible", 1.5)],
       """A split-thickness skin graft (STSG) contains the epidermis and part of the dermis, harvested with a dermatome, usually from the thigh; the donor site heals by itself from the remaining dermal appendages. It can be applied as a sheet graft (unmeshed), which gives a better appearance and less contraction and is preferred for the face, hands and joints, but blood or serum can collect underneath and lift it.
A mesh graft is a split-thickness graft that has been passed through a mesher, which cuts a regular pattern of slits so that it can be stretched like a net (ratios such as 1:1.5, 1:2 or 1:3). It therefore covers a much larger area when donor skin is limited (large burns), lets blood and exudate drain through the holes, and conforms to irregular surfaces, so graft take is reliable. The gaps heal by epithelialisation, leaving a permanent mesh ('crocodile skin') pattern with more wound contraction and a poorer cosmetic and functional result, so meshed grafts are avoided on the face and hands when possible."""),
    it("8. List the early and late complications of burn injury. (2 + 2)", 4,
       [("Early: burn (hypovolaemic) shock, airway obstruction/ inhalation injury, acute kidney injury, wound infection and sepsis, electrolyte imbalance, hypothermia, compartment syndrome (circumferential burns), Curling's ulcer, DVT, ARDS/ pneumonia, rhabdomyolysis", 2),
        ("Late: hypertrophic scars and keloids, contractures and deformities (claw hand, web-space contracture), joint stiffness, heterotopic ossification, chronic pain and itch, psychological problems (PTSD, depression, body image), Marjolin's ulcer, reduced function and return to work", 2)],
       """Early complications: burn (hypovolaemic) shock; airway obstruction and inhalation injury (carbon monoxide poisoning); acute kidney injury (hypovolaemia, myoglobinuria); wound infection and sepsis; electrolyte and acid-base disturbance and hypothermia; compartment syndrome under circumferential eschar; respiratory complications - pneumonia, ARDS; stress (Curling's) ulcer and paralytic ileus; hypermetabolism and muscle wasting; deep vein thrombosis and pressure sores from immobility.
Late complications: hypertrophic scars and keloids; scar contractures and deformities (for this patient - claw hand, flexion contractures of the wrist and fingers, web-space contractures, microstomia or ectropion after facial burns); joint stiffness, muscle weakness and heterotopic ossification; chronic pain, itching and altered sensation; psychological effects - post-traumatic stress, depression, anxiety, altered body image; Marjolin's ulcer (squamous cell carcinoma in an old burn scar); and long-term loss of hand function and difficulty returning to work."""),
    it("9. If you were the first person to assess this burn patient, what would your assessment look like? Write a brief note on your assessment.", 6,
       [("Primary survey (ABCDE): airway with C-spine control (facial burns, inhalation signs), breathing (rib fractures, chest drain, SpO2), circulation (pulse, BP, capillary refill, bleeding - blast and abdominal pain may mean internal injury), disability (GCS), exposure with temperature control; stop the burning, cool the burn", 2),
        ("Secondary survey and history: AMPLE, mechanism (explosion, thrown several metres - blast and blunt injury), time of injury; head-to-toe examination including abdomen; TBSA and depth (rule of nines), circumferential burns and distal circulation, eyes (facial burns), pain score", 2),
        ("Physiotherapy assessment: respiratory (breathing pattern, cough, sputum, auscultation, drain), oedema, ROM and strength of hands/ wrists/ elbows, hand function and sensation, positioning, mobility and function, psychosocial; outcome measures; problem list and goals", 2)],
       """As the first person to see him I would use the standard trauma approach, then a physiotherapy assessment.
Primary survey (ABCDE): stop the burning process and cool the burns with cool running water for 20 minutes if still within 3 hours; Airway with cervical spine protection - look for facial burns, singed nasal hair, soot, hoarseness or stridor (inhalation injury); Breathing - rate, chest movement, SpO2, the right-sided rib fractures and the chest drain (bubbling, swinging, output); Circulation - pulse, blood pressure, capillary refill, IV access; abdominal pain after being thrown by a blast suggests internal injury and bleeding; Disability - consciousness (GCS/ AVPU), pupils; Exposure - remove clothing and jewellery, keep warm.
Secondary survey: AMPLE history (allergies, medicines, past history, last meal, events - time and mechanism of the explosion, enclosed space); head-to-toe examination for other injuries (head, abdomen, spine, fractures); burn size (rule of nines) and depth, circumferential burns and distal circulation, eyes; pain score; urine output.
Physiotherapy assessment (once stable): subjective - pain, function, hand dominance, occupation; respiratory - breathing pattern, cough, sputum, auscultation, SpO2, chest drain; oedema of the hands and forearms; active and passive range of motion of the fingers, wrists, elbows and shoulders, and mouth opening/ face; strength, sensation and hand function (grip, pinch); positioning and splints; bed mobility, transfers and gait; psychological state and family support. Then a problem list, goals and outcome measures (e.g. ROM, hand function scores, Vancouver Scar Scale later)."""),
    it("10. What are the clinical signs of inhalation injury? Mention the risk factors. (2.5 + 2.5)", 5,
       [("Signs: facial/ neck burns, singed eyebrows and nasal hair, soot in mouth/ nose, carbonaceous sputum, hoarseness, stridor, dyspnoea, wheeze, cough, oral/ pharyngeal oedema, tachypnoea, low SpO2 (may be falsely normal with CO), confusion/ headache (CO poisoning)", 2.5),
        ("Risk factors: burn/ fire in an enclosed space (kitchen), explosion/ flash burns, prolonged exposure to smoke, loss of consciousness, alcohol/ drugs, extremes of age, inhalation of toxic chemicals (cyanide, carbon monoxide), large burns and facial burns", 2.5)],
       """Clinical signs of inhalation injury: burns of the face and neck; singed eyebrows, eyelashes and nasal hairs; soot around the mouth and nose or in the pharynx; carbonaceous (black) sputum; hoarse voice, brassy cough, stridor (upper airway oedema - a warning of impending obstruction); dyspnoea, tachypnoea, wheeze and crackles; swelling of the lips, tongue and pharynx; hypoxaemia; and signs of carbon monoxide or cyanide poisoning - headache, confusion, drowsiness, cherry-red skin (pulse oximetry may read falsely normal). Bronchoscopy confirms it.
Risk factors: fire or explosion in an enclosed space such as a kitchen; flash burns of the face; prolonged exposure to smoke or hot gases; loss of consciousness or being trapped; intoxication with alcohol or drugs; extremes of age; burning of plastics and chemicals (cyanide, toxic gases); large burns. This patient has flash facial burns from a gas explosion in a kitchen, so inhalation injury must be suspected and the airway watched closely."""),
    it("11. What are tendon gliding exercises? Mention their components. (1 + 2)", 3,
       [("Definition: a sequence of hand positions that make the flexor tendons (FDS and FDP) glide maximally and differentially within their sheaths and relative to each other and bone - prevents adhesions, keeps ROM, reduces oedema", 1),
        ("Components (5 positions, from the straight hand): straight hand, hook fist (MCP extended, IP flexed - FDP), full (composite) fist (FDS and FDP), tabletop (MCP flexed, IP extended - intrinsics), straight fist (MCP and PIP flexed, DIP extended - FDS); about 10 repetitions, 5-second holds, several times a day", 2)],
       """Tendon gliding exercises are a set of active hand positions that make the long finger flexor tendons (flexor digitorum superficialis and profundus) glide as far as possible within their sheaths, and differentially - each tendon relative to the other and to bone. They are used after hand injuries, burns, fractures and tendon or nerve surgery (and in carpal tunnel syndrome) to prevent adhesions, keep range of motion and reduce oedema.
Components: starting from the straight hand (all joints extended), the patient moves into (1) the hook fist - MCP joints extended, PIP and DIP joints flexed (maximum FDP glide relative to FDS); (2) the full or composite fist - all joints flexed (maximum glide of both tendons over the bones); (3) the tabletop position - MCP joints flexed, IP joints extended (intrinsic action); (4) the straight fist - MCP and PIP joints flexed, DIP joints extended (maximum FDS glide); and back to the straight hand. Each position is held for about 5 seconds, 5-10 repetitions, several times a day; in this burns patient, within the limits of the grafts and dressings."""),
    it("12. Define the following terms: (i) Neovascularisation; (ii) Inosculation; (iii) Imbibition. (3 x 1)", 3,
       [("(i) Neovascularisation: ingrowth of new blood vessels (capillary buds) from the wound bed into the graft, establishing new circulation (from about day 4-5)", 1),
        ("(ii) Inosculation: connection (end-to-end alignment) of the graft's existing capillaries with capillaries of the recipient bed (about 48-72 hours)", 1),
        ("(iii) Imbibition (plasmatic imbibition): the graft survives the first 24-48 hours by absorbing nutrients and oxygen by diffusion from plasma (fibrin layer) of the wound bed", 1)],
       """These are the stages of skin graft 'take':
(i) Neovascularisation: the growth of new blood vessels from the recipient bed into the graft, giving it a permanent new blood supply (from about day 4-7, together with fibroblast ingrowth that anchors the graft).
(ii) Inosculation: the joining up of the graft's own cut capillaries with capillaries in the recipient bed (a 'kissing' of vessel ends), so blood flow into the graft begins at about 48-72 hours.
(iii) Imbibition (plasmatic imbibition): in the first 24-48 hours the graft has no blood supply and survives by absorbing plasma, nutrients and oxygen by diffusion from the wound bed through a thin fibrin layer, which also sticks the graft to the bed; the graft swells and looks pale. This is why the bed must be well vascularised and the graft immobilised and free of haematoma or infection."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. What is the most likely cause of this patient's symptoms? Give the findings that support it.", 3,
       [("Cause: right posterolateral disc herniation/ prolapse at L4-L5 compressing the right L5 nerve root (discogenic radiculopathy/ sciatica)", 1),
        ("Support: lifting/ flexion onset with back pain then sudden leg pain as back pain eased; pain worse with sitting/ flexion and cough/ sneeze/ strain, relieved by standing/ walking; loss of lordosis; right SLR 30 degrees, positive Lasegue and slump; centralisation with press-up; L5 signs (weak EHL and gluteus medius, reduced tibialis posterior reflex, dorsomedial forefoot sensory loss)", 2)],
       """The most likely cause is a right posterolateral lumbar disc herniation (prolapse) at L4-L5 compressing the right L5 nerve root - discogenic low back pain progressing to L5 radiculopathy (sciatica).
Supporting findings: onset with lifting and sustained flexion (jackhammer) in a manual worker; first central back pain (annular injury), then a sudden onset of buttock and leg pain as the back pain decreased (nuclear material moving out to the root); pain worse with sitting, flexion and changing position and with coughing, sneezing and straining (raised intradiscal and intrathecal pressure), relieved by standing and walking; loss of lumbar lordosis and markedly limited, painful flexion; right SLR limited to 30 degrees with positive Lasegue and slump tests (nerve root tension); centralisation with prone press-ups (a reducible disc derangement); and neurological signs of the L5 root - weak EHL and gluteus medius, diminished tibialis posterior reflex and reduced sensation over the dorsomedial forefoot - with normal knee and ankle jerks, negative femoral stretch test and negative sacroiliac and hip tests."""),
    it("2. What are the structural components of the intervertebral disc? Draw a labelled diagram of the cross-section of an intervertebral disc.", 5,
       [("Nucleus pulposus: central gel - proteoglycans (aggrecan) and water (70-90%), type II collagen; distributes pressure", 1),
        ("Annulus fibrosus: 15-25 concentric lamellae of type I (outer) and II collagen, fibres at about 65 degrees, alternating direction in each layer; outer third innervated (sinuvertebral nerve); thinner posteriorly/ posterolaterally", 1),
        ("Vertebral (cartilaginous) end plates: hyaline/ fibrocartilage above and below, nutrition by diffusion; disc largely avascular", 1),
        ("Labelled transverse-section diagram: nucleus pulposus (centre, slightly posterior), annulus lamellae with alternating fibre direction, posterior longitudinal ligament, spinal canal/ nerve roots, anterior longitudinal ligament", 2)],
       """The intervertebral disc has three parts:
1. Nucleus pulposus - the central, gel-like core (slightly posterior to the centre) made of a proteoglycan (aggrecan) matrix that binds water (70-90% water in the young), with loose type II collagen and few cells; it resists compression and spreads load evenly to the annulus and end plates. It dries out with age.
2. Annulus fibrosus - 15-25 concentric lamellae of collagen (type I outer, type II inner) whose fibres run at about 65 degrees to the vertical, alternating in direction in adjacent layers, so it resists rotation, tension and bulging. It is thinner posteriorly and posterolaterally (where herniations occur) and its outer third is innervated by the sinuvertebral nerve (a source of discogenic pain).
3. Vertebral (cartilaginous) end plates - thin layers of hyaline cartilage and fibrocartilage covering the upper and lower surfaces, attaching the disc to the vertebral bodies; the adult disc is largely avascular and is nourished by diffusion through the end plates.
Diagram (transverse section): the central nucleus pulposus surrounded by the rings of annular lamellae with fibres in alternating directions; label the anterior and posterior aspects, the anterior and posterior longitudinal ligaments, the spinal canal and the nerve roots posterolaterally (and the end plates in a sagittal view)."""),
    it("3. What is internal disc disruption? What are the two end-stage pathologies that may result from internal disc disruption? (1 + 3)", 4,
       [("Internal disc disruption (IDD): degradation of the nucleus pulposus with radial fissures extending from the nucleus into the annulus, while the outer contour of the disc stays normal (no herniation); causes discogenic pain (chemical/ mechanical irritation of outer annulus); diagnosed by CT discography; often after end-plate injury/ compression", 1),
        ("End-stage 1 - disc herniation/ prolapse: nuclear material escapes through a radial fissure that reaches the outer annulus, producing protrusion/ extrusion and possible root compression", 1.5),
        ("End-stage 2 - isolated disc resorption: progressive loss of nuclear material and disc height (narrowed disc space, sclerotic end plates, intact annulus) - end-stage degeneration with mechanical back pain and possible foraminal narrowing", 1.5)],
       """Internal disc disruption (IDD), described by Crock, is a condition in which the internal structure of the disc breaks down - the nucleus pulposus is degraded and radial fissures run from the nucleus out into the annulus fibrosus - while the external shape of the disc remains essentially normal (no herniation). It often follows an end-plate fracture from compression loading. The fissure reaching the innervated outer third of the annulus produces chemical and mechanical irritation and discogenic low back pain, often worse with sitting and flexion. Plain X-rays and MRI may be normal (or show a high-intensity zone); CT discography confirms it.
End-stage pathologies (Bogduk): (1) Disc herniation (prolapse) - when a radial fissure extends through the whole annulus, nuclear material can escape, giving protrusion, extrusion or sequestration and possible nerve root compression and radicular pain. (2) Isolated disc resorption - progressive loss of the degraded nucleus with marked loss of disc height and a narrowed disc space, sclerosis of the end plates and an intact annulus; it causes mechanical back pain and may narrow the intervertebral foramina. (Both are end points of degeneration that starts with internal disruption.)"""),
    it("4. Explain the disc pathogenesis of the symptoms in this patient.", 6,
       [("First episode: lifting/ flexion loads the posterior annulus - annular tear/ fissure and nuclear migration posteriorly; sudden central back pain via sinuvertebral nerve, muscle spasm, unable to straighten; continued flexed jackhammer use extended the fissure (worse over hours)", 2),
        ("Aggravating/ easing: sitting and flexion raise intradiscal pressure and push nucleus posteriorly (worse); lying unloads the disc; coughing/ sneezing/ straining raise intra-abdominal and epidural/ intrathecal pressure, stretching the inflamed root", 1.5),
        ("Second episode: nucleus herniated through the annulus posterolaterally onto the right L5 root - leg pain dominant (radicular, chemical radiculitis plus compression), back pain decreased as annular tension was released; L5 deficits, positive SLR/ slump; centralisation with press-up shows the derangement is reducible (annulus still competent)", 2.5)],
       """Stage 1 - annular injury: lifting the heavy hose in flexion loaded the posterior annulus, producing a tear or radial fissure and posterior movement of nuclear material. The innervated outer annulus and the posterior longitudinal ligament (sinuvertebral nerve) were irritated, giving sudden, stabbing central low back pain with protective muscle spasm, so he could not straighten. Continuing to work in flexion with a 30 kg jackhammer added repeated compressive and flexion loading, enlarging the fissure and pushing more nucleus posteriorly, so the pain built up over the next hours (inflammation and swelling).
Aggravating and easing factors: sitting and flexion increase intradiscal pressure and push the nucleus backwards, so pain is worse; lying down unloads the disc (lowest intradiscal pressure), so he was more comfortable in bed.
Stage 2 - herniation and radiculopathy: ten days later, walking uphill (trunk flexed, loaded), the nucleus broke through the posterolateral annulus (or extruded further) onto the right L5 nerve root. Pain now spread into the right buttock, posterolateral thigh and lateral leg and ankle (radicular pain), while the back pain decreased because the pressure on the annulus fell once the nucleus had escaped. The root pain comes from mechanical compression plus chemical inflammation (phospholipase A2, cytokines) and reduced blood flow, giving the L5 motor, reflex and sensory deficits and positive tension tests (SLR 30 degrees, slump). Coughing, sneezing, laughing and straining raise intra-abdominal and epidural venous pressure and move the dura, stretching the inflamed root. Standing and walking (lordotic postures) move the nucleus forward and ease the pain, and the prone press-up centralises the pain, showing that the derangement is still reducible (the outer annulus is still able to contain the nucleus)."""),
    it("5. The SLR is 30 degrees on the right and 75 degrees on the left. Explain how you will administer the SLR test on this patient, and how you will elicit a positive slump test on the right. (3 + 3)", 6,
       [("SLR: supine, no pillow (or small), neck neutral; examiner lifts the straight leg (knee extended, hip neutral rotation/ adduction) slowly, other leg flat; note the angle and symptoms produced; positive if radicular pain below the knee reproduced between about 30 and 70 degrees; sensitising - ankle dorsiflexion (Bragard), hip adduction/ medial rotation, neck flexion; test the left leg first (unaffected side); right positive at 30 degrees", 3),
        ("Slump: sitting at the edge of the couch, thighs supported, hands behind back; sequence - slump trunk (thoracic and lumbar flexion) with overpressure, neck flexion, knee extension of the right leg, ankle dorsiflexion; note symptoms at each step; release neck flexion - positive (neural) if the right leg symptoms are reproduced and ease with neck extension (structural differentiation); compare with the left", 3)],
       """SLR (Lasegue) test: explain the test and start with the unaffected left leg. The patient lies supine, with the head on a small pillow or flat and the other leg straight. The examiner holds the heel and keeps the knee fully extended and the hip in neutral rotation, then slowly flexes the hip, lifting the straight leg until the patient reports pain or tightness; the angle is measured with a goniometer or inclinometer and the type and location of symptoms recorded. Sensitising manoeuvres: lower the leg slightly until the pain eases, then dorsiflex the ankle (Bragard's sign) or add hip adduction and medial rotation or neck flexion - if the radicular pain returns, it is neural. A positive test is reproduction of the patient's buttock and leg (below-knee) pain between about 30 and 70 degrees. Here the right leg reproduces posterior thigh pain at 30 degrees (strongly positive, marked root tension), while the left reaches 75 degrees without symptoms (normal; negative crossed SLR).
Slump test: the patient sits upright at the edge of the couch with the thighs fully supported and the hands clasped behind the back. Step by step, asking about symptoms at each stage: (1) slump the thoracic and lumbar spine into flexion (examiner gives overpressure, keeping the sacrum vertical); (2) add neck flexion (chin to chest) with overpressure; (3) actively extend the right knee; (4) add right ankle dorsiflexion. When the right buttock and leg pain is reproduced, release the neck flexion (structural differentiation): if the leg pain eases, the symptoms are neural. The test is positive on the right if it reproduces his radicular pain and is changed by neck movement, and when it is compared with the left side, which is asymptomatic."""),
    it("6. What is a trunk list? Explain the mechanism of the lateral shift for contralateral and ipsilateral disc pathology. (1 + 3)", 4,
       [("Trunk list (lateral shift): a lateral deviation of the trunk (shoulders shifted relative to the pelvis) in standing, usually antalgic, seen in acute disc herniation; named by the direction of the shoulders; abolished when lying", 1),
        ("Contralateral list (away from the painful side): protrusion lateral to the nerve root (at its shoulder) - leaning away pulls the root medially away from the disc, reducing compression", 1.5),
        ("Ipsilateral list (towards the painful side): protrusion medial to the root (in its axilla) - leaning towards the painful side moves the root laterally away from the protrusion and opens the space between them", 1.5)],
       """A trunk list (lateral shift) is a sideways deviation of the trunk relative to the pelvis in standing - the shoulders shift to one side - that the patient cannot correct voluntarily without pain. It is named by the direction of the shoulders (or upper trunk). It is usually an antalgic posture of acute disc herniation (sciatic scoliosis) and typically disappears on lying down.
Mechanism: the patient leans in whichever direction moves the irritated nerve root away from the disc protrusion.
Contralateral list (shift away from the painful side): when the protrusion lies lateral to the nerve root (at the shoulder of the root), bending away from the painful side pulls the root medially and away from the protrusion and reduces tension and compression.
Ipsilateral list (shift towards the painful side): when the protrusion lies medial to the root (in the axilla between the root and the dural sac), leaning towards the painful side moves the root laterally away from the protrusion and opens the space between them, reducing compression; leaning the other way would press the root against the disc.
(Other explanations include the direction of nuclear displacement within the disc and muscle spasm; McKenzie corrects the shift before extension exercises.)"""),
    it("7. The left SLR in this patient is 75 degrees, which means the crossed SLR test does not reproduce symptoms in his right leg although he has a disc protrusion. Explain why the crossed SLR test does not reproduce right leg symptoms in this patient.", 3,
       [("Mechanism of crossed SLR: raising the unaffected leg pulls the dural sac and contralateral roots caudally and medially (towards the raised side); a positive crossed SLR usually means a large or medial (axillary) herniation that the symptomatic root is pulled against", 1.5),
        ("In this patient: a smaller posterolateral protrusion lateral to (at the shoulder of) the right L5 root; left SLR moves the right root medially away from the protrusion, so no tension or compression is added - negative; high specificity but low sensitivity of crossed SLR", 1.5)],
       """In the crossed (well-leg) SLR, raising the unaffected leg tensions its own roots and, through the dural sac, pulls the opposite (symptomatic) nerve roots caudally and medially towards the side being raised. If the protrusion is large, central or lies medial to the symptomatic root (in the axilla), the root is pulled against the disc and the patient's leg pain is reproduced - so a positive crossed SLR is very specific for a disc herniation, usually a large or axillary one.
In this patient the protrusion is most likely posterolateral, lying lateral to (at the shoulder of) the right L5 root, and of moderate size (it still centralises with press-ups). When the left leg is raised, the right L5 root is drawn medially away from the protrusion, so its tension and compression do not increase and the right leg symptoms are not reproduced. The crossed SLR has low sensitivity (about 25-30%), so a negative test does not rule out a herniation."""),
    it("8. The patient has a diminished tibialis posterior reflex, Good minus (4-) power of the right gluteus medius, a weak right EHL, and diminished sensation to pinprick over the dorsomedial aspect of the right forefoot. Interpret these findings.", 4,
       [("All are L5 root signs: EHL (L5 myotome, deep peroneal nerve), gluteus medius (L5, superior gluteal nerve), tibialis posterior reflex (L5), dorsum of foot/ first web space and medial forefoot (L5 dermatome)", 2),
        ("Interpretation: a right L5 radiculopathy with mild motor and sensory deficit (lower motor neuron - normal knee/ ankle reflexes, plantars down, no wasting), not a peripheral nerve lesion (muscles from different peripheral nerves - superior gluteal and deep peroneal - share only the L5 root); fits an L4-L5 posterolateral disc; monitor for progression", 2)],
       """All these findings localise to the right L5 nerve root:
- Extensor hallucis longus is the key L5 myotome (deep peroneal nerve).
- Gluteus medius is supplied by the superior gluteal nerve (L4, L5, S1) and is mainly L5; weakness gives a Trendelenburg tendency.
- The tibialis posterior reflex is an L5 reflex (the ankle jerk, S1, and knee jerk, L3-L4, are normal here).
- The dorsum and dorsomedial forefoot and great toe/ first web space are in the L5 dermatome.
Interpretation: because muscles supplied by different peripheral nerves (superior gluteal and deep peroneal) are affected together, with an L5 reflex and dermatome, this is a right L5 radiculopathy (root compression), not a peripheral nerve lesion such as a common peroneal palsy (which would spare gluteus medius and tibialis posterior). The deficit is mild (4- power, slight EHL weakness, no wasting) and of lower motor neuron type (plantars downgoing). It fits a posterolateral L4-L5 disc herniation compressing the traversing L5 root. The neurological signs must be monitored; progressive weakness needs urgent medical review."""),
    it("9. What is the most likely level of disc prolapse in this patient? Identify the traversing nerve root and the exiting nerve root at this level. (2 + 1 + 1)", 4,
       [("Level: L4-L5 disc (posterolateral), because the signs are of the L5 root (EHL, gluteus medius, tibialis posterior reflex, dorsomedial forefoot) with normal L4 (knee jerk) and S1 (ankle jerk, calf) function", 2),
        ("Traversing root: L5 (compressed by a posterolateral L4-L5 disc)", 1),
        ("Exiting root: L4 (leaves through the L4-L5 foramen above the disc; affected only by a far-lateral/ foraminal herniation)", 1)],
       """The most likely level is the L4-L5 disc, with a posterolateral (paracentral) herniation on the right. The deficits are those of the L5 root - weak EHL and gluteus medius, a diminished tibialis posterior reflex and reduced sensation over the dorsomedial forefoot - while the knee jerk (L4) and ankle jerk and calf strength (S1) are normal and the femoral stretch test is negative.
Traversing nerve root: L5 - it crosses the back of the L4-L5 disc to exit below the L5 pedicle and is the root compressed by a posterolateral L4-L5 herniation.
Exiting nerve root: L4 - it leaves through the L4-L5 intervertebral foramen above the level of the disc and would be affected only by a far-lateral (foraminal or extraforaminal) herniation."""),
    it("10. What is malingering? What are the signs and symptoms of malingering? How will you test whether the patient is malingering? (1 + 2 + 1)", 4,
       [("Malingering: deliberate faking or exaggeration of symptoms for external gain (compensation, time off work, drugs, avoiding duty) - conscious, unlike somatic symptom or functional disorders", 1),
        ("Signs: inconsistency between history and examination or between observed and tested function, non-anatomical pain or sensory loss, give-way weakness, overreaction (Waddell non-organic signs - tenderness, simulation, distraction, regional, overreaction), symptoms out of proportion, poor cooperation, refusing tests, secondary gain", 2),
        ("Testing: Waddell signs (axial loading, simulated rotation, distracted/ seated SLR - flip test), Hoover test, Burns bench test, Magnuson (repeat point tenderness) test; observe function when unaware; but positive non-organic signs show behavioural/ psychosocial factors, not proof of malingering", 1)],
       """Malingering is the intentional production or exaggeration of physical or psychological symptoms for an external gain - such as compensation, sick leave, avoiding work or duty, or obtaining drugs. It is conscious and deliberate, unlike somatic symptom or functional disorders.
Signs and symptoms: inconsistency - between the history and the findings, between repeated tests, or between what the patient does when observed formally and informally (e.g. cannot flex in the clinic but bends easily to pick up a bag); pain or sensory loss that does not follow anatomical (dermatomal) patterns; 'give-way' or jerky weakness; widespread superficial tenderness; exaggerated pain behaviour (groaning, grimacing, collapsing); symptoms out of proportion to the pathology; reluctance to take part in tests or treatment; and obvious secondary gain.
Testing: Waddell's non-organic signs - superficial or non-anatomical tenderness; simulation (axial loading on the head or simulated rotation of the shoulders and pelvis together causing back pain); distraction (a positive supine SLR but a normal seated SLR when the knee is extended while 'examining the foot' - the flip test); regional disturbances (non-dermatomal sensory loss, give-way weakness); and overreaction. Others: Hoover's test (no downward pressure from the 'good' heel when the patient tries to lift the 'weak' leg), the Burns bench test, Magnuson's test (pain points re-marked after distraction). Three or more Waddell signs suggest a non-organic component, but they do not prove malingering - this patient has consistent organic findings."""),
    it("11. How will you manage this patient? Give a sequence of management strategies, and name three drugs with the reason for their use in this patient, in addition to non-pharmacological management. (5 + 2)", 7,
       [("Assessment and education: explain diagnosis and good natural history, stay active, avoid prolonged sitting and loaded flexion; red flags (cauda equina, progressive weakness) for urgent referral; outcome measures (pain scale, ODI, SLR, neurological signs)", 1),
        ("Acute phase: pain control (positions of ease, ice/ heat, TENS), McKenzie extension (prone lying, prone on elbows, press-ups) since pain centralises, monitoring centralisation/ peripheralisation; gentle neural mobilisation, walking, posture/ lumbar roll, short rest only", 2),
        ("Sub-acute/ return to work: core stabilisation, strengthening (gluteus medius, EHL/ ankle, trunk), flexibility, aerobic conditioning, lifting technique and ergonomics for the jackhammer/ hose (avoid sustained flexion, job rotation), graded return to work, home programme; refer for surgery if deficits progress or no improvement after 6-12 weeks", 2),
        ("Three drugs (prescribed by the doctor): paracetamol (analgesic); an NSAID such as ibuprofen/ naproxen (anti-inflammatory for radicular inflammation and pain, with GI precautions); a short course of a muscle relaxant such as tizanidine/ diazepam (painful spasm) - or a neuropathic agent (gabapentin/ pregabalin/ amitriptyline) for radicular pain (evidence limited); oral steroid or epidural injection in selected cases", 2)],
       """Assessment, goals and education: record pain (VAS/ NPRS), function (Oswestry Disability Index), SLR range, slump test and the L5 neurological signs at every visit. Explain the diagnosis and the usually good natural history of disc herniation (most improve in 6-12 weeks), reassure, and encourage him to stay active while avoiding prolonged sitting, sustained flexion and heavy lifting at first. Teach the red flags needing urgent review - saddle numbness, bladder or bowel changes, bilateral symptoms, progressive weakness (cauda equina syndrome).
Acute phase (first 1-2 weeks): pain relief - positions of ease, ice or heat, TENS; McKenzie approach because the pain centralises: prone lying, prone on elbows, then prone press-ups (extension in lying), repeated several times a day, stopping anything that peripheralises symptoms; posture correction with a lumbar roll in sitting and short, frequent walks; gentle neural mobilisation (sciatic nerve sliders) once irritability falls; avoid prolonged bed rest.
Sub-acute and return to function (weeks 2-12): progressive core stabilisation (transversus abdominis, multifidus), strengthening of gluteus medius, the ankle dorsiflexors/ EHL and trunk muscles, hamstring and hip flexibility, aerobic conditioning (walking, cycling, swimming); lifting technique and ergonomics for his construction work - avoiding sustained flexion with the jackhammer, using mechanical aids, job rotation and rest breaks; graded return to work and a home exercise programme to prevent recurrence. Refer for a surgical opinion if the neurological deficit progresses, cauda equina signs appear, or disabling leg pain does not improve after 6-12 weeks of good conservative care.
Three drugs (prescribed by the doctor; the physiotherapist reinforces safe use): (1) paracetamol - simple analgesic for pain relief so he can move and exercise; (2) an NSAID such as ibuprofen or naproxen - reduces the inflammatory (chemical) component of the radicular and back pain, given with food or a gastroprotective agent for a short course; (3) a short course of a muscle relaxant such as tizanidine or diazepam - relieves painful paraspinal spasm. Alternatively a neuropathic pain agent (gabapentin, pregabalin or amitriptyline) may be tried for radicular pain, although evidence in sciatica is limited; a short course of oral steroids or an epidural steroid injection may be used for severe radicular pain in selected cases."""),
])
PATTERN = STANDARD
