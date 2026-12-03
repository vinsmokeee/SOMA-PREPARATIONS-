"""ME Technical Paper III (Subject Specialisation Paper), Physiotherapy, BCSE 2013 (exam held 14 October 2013) - real paper
(PDF sent by the founder). Standard pattern, same as the 2025 Physiotherapy paper (the latest): 30 MCQs, four 5-mark short
answers, Case 1 or Case 2 x 50. It is ADDED to the pattern. No figures in this paper.
Re-layout: the short answers printed no part marks - parts and marks were set by Claude (1: 3 + 2; 2: 2 + 3; 3: 3 + 2;
4: 1 + 2 + 2). Case 2 is kept as printed (10 questions x 5 = 50; printed a)-j), numbered 1-10 here). Case 1 printed a) to l) (5/2/2/5/5/5/5/5/2/5/7/2 = 50);
d) (pathomechanics of the flexion-abduction deformity of the above-knee stump and its prevention) repeats the live
Physiotherapy 2022 short answer 1 b) ('Pathomechanical factors of the common deformities after the amputation', with c)
physiotherapy management), so it is left out; the other ten questions are renumbered 1-11 and re-marked so the case still
totals 50: a) 5 -> 6, e) 5 -> 6, f) 5 -> 6, h) 5 -> 6, k) 7 -> 8, the rest as printed.
Repeats (already live; recorded as 2013 appearances, not loaded again and not padded):
- Case 1 d) = live 2022 'Write a short note on above-knee amputation. b) Pathomechanical factors ...' (1 row).
Similar topics kept (different questions): Case 1 a) (why Lhamo's leg is to be amputated and five indications) beside the
live 2022 part a) 'Indications' of above-knee amputation; short answer 3 (describe the circle of Willis and its
distribution) beside the live part 'Illustrate a labelled diagram of circle of Willis'; MCQ 15 (what the Ponseti method
treats) beside the live 'which deformity is corrected LAST'; MCQ 10 and Case 2 Q2 (Glasgow Coma Scale) beside live GCS
MCQs and a 'grade his GCS' case part; MCQ 21 is replaced anyway.
Replaced by new MCQs (marked new), so Part I has 23 real + 7 new = 30:
- 3 (reflex detrusor contraction to filling: 'vesical reflex' and 'micturition (reflex)' are both used names - no single key);
- 18 (age when physiological bowing starts to resolve: sources give from about 12 to 24 months - 12, 15 and 18 months all
  defensible);
- 20 (stem flawed: rhomboid minor arises from the SPINOUS processes of C7-T1, not the transverse processes; levator
  scapulae arises from transverse processes of C1-C4);
- 21 (brace 'exclusively' to prevent kyphosis: the Jewett hyperextension brace and the Milwaukee brace (used for
  Scheuermann's kyphosis) are both defensible);
- 23 (poor prognostic features after stroke EXCEPT: high blood pressure soon after stroke is also linked with poor outcome,
  and aphasia is not a consistent independent predictor - no safe key);
- 27 (FALSE statement on pressure-garment rules: the 2-3 week healing rules are standard, but the rules for a wound that
  re-opens and for the lower leg/foot differ between burns units - key could not be confirmed);
- 29 ('which is true': the intended key is that bilingual children start to speak later, but research finds bilingual
  children reach first words within the normal range - no true option).
Keys noted: MCQ 5 (GMFCS level III: walks indoors and outdoors on a level surface with an assistive mobility device, may
climb stairs holding a railing - Palisano et al. 1997 descriptors); MCQ 8 (ATP-PC (phosphagen) system as the major source
in the first seconds up to about 30 s of all-out effort, as in Kisner and Colby); MCQ 11 (velocity spectrum rehabilitation is
an isokinetic regimen; DeLorme and Oxford are progressive resistance (isotonic) regimens; plyometrics is a dynamic
stretch-shortening regimen); MCQ 30 (vastus lateralis pulls about 12-15 degrees lateral to the femoral shaft, VMO 50-55
degrees medially).
Case 1 c): energy cost of walking with a below-knee prosthesis - about 25% more than normal after traumatic and about 40%
more after vascular amputation (Waters et al. 1976; later studies range 10-40%) - expert to check. Case 1 l): complaints
about health professionals go to the hospital's quality assurance/grievance desk and to the Bhutan Medical and Health
Council (set up under the Medical and Health Council Act 2002; since 9 January 2023 the Medical and Health Professionals
Council under BQPCA) - 'Rude behavior and medical negligence are the most common complaints received by JDWNRH and BMHC',
The Bhutanese, https://thebhutanese.bt/rude-behavior-and-medical-negligence-are-the-most-common-complaints-received-by-jdwnrh-and-bmhc/
and BQPCA, https://bqpca.education.gov.bt/ - expert to check the current body.
Small fixes to the printed wording: MCQ 2 'O'Donoughue's' -> 'O'Donoghue's'; MCQ 5 'can walks indoor' -> 'walks
indoors'; MCQ 25 'Night stick' -> 'nightstick'; MCQ 30 'femurs' -> 'femur'; MCQ 24 'Conus medularis' -> 'medullaris';
Case 2 'Nuero-surgeon' -> 'neurosurgeon', 'Glassgow' -> 'Glasgow'.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Physiotherapy): BCSE 2013, batch 1"
GROUP_TAG = "physio2013"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "physiotherapy"
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2013 Main Examination, Technical Paper III, Physiotherapy", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Physiotherapy"
ADDS_TO_PAPER = True

MCQ = r"""[
{
"n": 1,
"stem": "Loss of ability to correctly carry out certain movements in response to stimuli that normally elicit them, in the absence of weakness, other motor disorder or sensory loss is called:",
"opts": [
"Agnosia",
"Apraxia",
"Alexia",
"Anopia"
]
},
{
"n": 2,
"stem": "O’Donoghue’s unhappy triad comprises injuries of:",
"opts": [
"Lateral meniscus, lateral collateral ligament and PCL",
"Lateral meniscus, lateral collateral ligament and ACL",
"Medial meniscus, medial collateral ligament and PCL",
"Medial meniscus, medial collateral ligament and ACL"
]
},
{
"n": 3,
"stem": "Reflex contraction of detrusor muscle in response to bladder filling is known as:",
"opts": [
"Vesical reflex",
"Micturation",
"Visceral reflex",
"Autonomic reflex"
]
},
{
"n": 4,
"stem": "A lesion of the dorsal roots of the sacral segments interrupts the afferent reflex fibres and produces a(n) ________ bladder.",
"opts": [
"Atonic",
"Reflex",
"Spastic",
"Automatic"
]
},
{
"n": 5,
"stem": "A child with cerebral palsy who walks indoors and outdoors on a level surface with an assistive device and may climb stairs holding onto a railing would be classified on the GMFCS (Gross Motor Function Classification System) as:",
"opts": [
"Level I",
"Level II",
"Level III",
"Level IV"
]
},
{
"n": 6,
"stem": "All of the following are the most common causes of midfoot pain EXCEPT:",
"opts": [
"Navicular stress fracture",
"Extensor tendinopathy",
"Peroneal tendinopathy",
"Lisfranc’s joint injuries"
]
},
{
"n": 7,
"stem": "A dynamic form of exercise that is carried out against a constant or variable load as muscle lengthens or shortens through the available range of motion:",
"opts": [
"Isotonic exercise",
"Isokinetic exercise",
"Isometric exercise",
"Plyometric exercise"
]
},
{
"n": 8,
"stem": "The major source of energy during the first 30 seconds of intense exercise is provided through:",
"opts": [
"The aerobic system",
"The anaerobic glycolytic system",
"The ADP-PC system",
"The ATP-PC system"
]
},
{
"n": 9,
"stem": "Which of the following statements is FALSE regarding spondylolisthesis at L5-S1?",
"opts": [
"Must treat with flexion principle",
"Must treat with extension principle",
"Could result in spinal stenosis",
"Forward displacement of the superior vertebra over the inferior vertebra"
]
},
{
"n": 10,
"stem": "A score of 3 for verbal response corresponds to which response on the Glasgow Coma Scale?",
"opts": [
"Incomprehensible sound",
"Confused, disoriented words",
"Makes no sound",
"Utters inappropriate words"
]
},
{
"n": 11,
"stem": "All of the following are isotonic exercise regimens EXCEPT:",
"opts": [
"Velocity spectrum rehabilitation",
"DeLorme’s technique",
"Oxford technique",
"Plyometric training"
]
},
{
"n": 12,
"stem": "All of the following are deconditioning effects associated with bed rest EXCEPT:",
"opts": [
"Decreased strength",
"Decreased total blood volume",
"Increased plasma volume",
"Decreased orthostatic tolerance"
]
},
{
"n": 13,
"stem": "The formula for calculating ‘maximum heart rate’ is:",
"opts": [
"120 minus age",
"180 minus age",
"200 minus age",
"220 minus age"
]
},
{
"n": 14,
"stem": "The following are forces acting on the wall of the lungs EXCEPT:",
"opts": [
"Negative intra-pleural pressure",
"Positive intra-pleural pressure",
"Surface tension",
"Recoiling force of the lung"
]
},
{
"n": 15,
"stem": "The Ponseti method is commonly practised to",
"opts": [
"Treat congenital hip dislocation",
"Treat clubfoot",
"Treat shoulder dislocation",
"Treat Legg- Perthes disease"
]
},
{
"n": 16,
"stem": "The motion that occurs between the joint surfaces, as well as the distensibility or ‘give’ in the joint capsule, which allows the bones to move is called:",
"opts": [
"Joint play",
"Joint traction",
"Component motion",
"Physiologic movement"
]
},
{
"n": 17,
"stem": "On a strength-duration (SD) curve, chronaxie is:",
"opts": [
"The minimal stimulus strength that produces a response",
"The stimulus duration that produces a response",
"The minimal stimulus strength that produces a response when the stimulus duration is set to double the rheobase",
"The minimal stimulus duration that produces a response when the stimulus strength is set to double the rheobase"
]
},
{
"n": 18,
"stem": "Physiologic bowing of legs start to disappear around",
"opts": [
"9 months",
"12 months",
"15 months",
"18 months"
]
},
{
"n": 19,
"stem": "Jobe’s test is the special test for:",
"opts": [
"Subscapularis",
"Infraspinatus",
"Supraspinatus",
"Teres minor"
]
},
{
"n": 20,
"stem": "__________ muscle originates from transverse process of C7 and T1, and inserts into medial border of scapula.",
"opts": [
"Levator scapulae",
"Latissimus dorsi",
"Rhomboid major",
"Rhomboid minor"
]
},
{
"n": 21,
"stem": "Which spinal brace is exclusively used to prevent kyphosis?",
"opts": [
"Milwaukee brace",
"Jewett brace",
"Taylor brace",
"Knight Taylor brace"
]
},
{
"n": 22,
"stem": "Terry Thomas sign in radiograph is seen in________",
"opts": [
"Scapho-lunate dissociation",
"Scaphoid waist fracture",
"AVN of lunate",
"Carpal tunnel syndrome"
]
},
{
"n": 23,
"stem": "The following are the poor prognostic features after stroke EXCEPT:",
"opts": [
"Drowsiness",
"Aphasia",
"Hypertension soon after stroke",
"Swallowing difficulty"
]
},
{
"n": 24,
"stem": "Autonomic dysreflexia may occur in SCI patients with a lesion at:",
"opts": [
"C7 and above",
"Below T6",
"T6 and above",
"Conus medullaris"
]
},
{
"n": 25,
"stem": "A ‘nightstick’ fracture is a fracture of the:",
"opts": [
"Radius shaft",
"Tibia shaft",
"Fibula shaft",
"Ulna shaft"
]
},
{
"n": 26,
"stem": "The layer of the epidermis that is water repellent and sheds is the:",
"opts": [
"Stratum spinosum",
"Stratum corneum",
"Stratum lucidum",
"Stratum granulosum"
]
},
{
"n": 27,
"stem": "Which of the following statement is FALSE regarding pressure/ pressure garment therapy for burns?",
"opts": [
"If healed before 2 weeks- no pressure garment",
"If healed after 3 weeks – put in pressure garments",
"If healed but re-opens due to infection- no pressure garment",
"If wound is on lower leg or foot- put in pressure garments"
]
},
{
"n": 28,
"stem": "A manipulation in which the soft tissues (mainly muscles) are compressed either against underlying bone or against themselves:",
"opts": [
"Petrissage",
"Effleurage",
"Stroking",
"Tapotement"
]
},
{
"n": 29,
"stem": "Which of the following is true?",
"opts": [
"Development and growth are synonyms.",
"Preference for using the left or right hand is an important determinant of a child’s cognitive development",
"Bilingual children start to speak later than monolinguals",
"Speech and language are synonyms"
]
},
{
"n": 30,
"stem": "The pull of the vastus lateralis muscle lateral to the long axis of the femur is normally ______ degrees.",
"opts": [
"5-10",
"12-15",
"15-18",
"50-55"
]
}
]"""

KEY = {
    1: ("b", "Apraxia: inability to perform learned movements on command despite intact strength, coordination and sensation."),
    2: ("d", "O'Donoghue's unhappy triad: ACL, medial collateral ligament and medial meniscus."),
    4: ("a", "Loss of sacral afferent (sensory) fibres gives a sensory/ atonic bladder that overfills without reflex emptying."),
    5: ("c", "GMFCS level III: walks with a hand-held mobility device indoors and outdoors on level surfaces; may climb stairs holding a rail."),
    6: ("c", "Peroneal tendinopathy causes lateral ankle pain; navicular stress fracture, extensor tendinopathy and Lisfranc injury cause midfoot pain."),
    7: ("a", "Isotonic (dynamic) exercise moves the load through the range with concentric or eccentric contraction."),
    8: ("d", "The ATP-PC (phosphagen) system supplies energy for the first seconds of maximal effort."),
    9: ("b", "Spondylolisthesis is aggravated by extension; flexion-based exercises are used, so 'must treat with extension' is false."),
    10: ("d", "GCS verbal: 5 oriented, 4 confused, 3 inappropriate words, 2 incomprehensible sounds, 1 none."),
    11: ("a", "Velocity spectrum rehabilitation is an isokinetic regimen; DeLorme and Oxford are isotonic progressive resistance regimens."),
    12: ("c", "Bed rest decreases plasma and blood volume; increased plasma volume is not a deconditioning effect."),
    13: ("d", "Age-predicted maximum heart rate = 220 - age."),
    14: ("b", "Intrapleural pressure is normally negative; positive pressure is not a normal force keeping the lungs expanded."),
    15: ("b", "The Ponseti method (serial casting, tenotomy, bracing) treats congenital clubfoot (CTEV)."),
    16: ("a", "Joint play: accessory movements and capsular 'give' that allow normal joint motion."),
    17: ("d", "Chronaxie is the shortest pulse duration that produces a response at twice the rheobase strength."),
    19: ("c", "Jobe's (empty can) test assesses supraspinatus."),
    22: ("a", "A widened scapholunate gap (Terry Thomas sign) shows scapholunate dissociation."),
    24: ("c", "Autonomic dysreflexia occurs with spinal cord lesions at T6 and above."),
    25: ("d", "A nightstick fracture is an isolated ulnar shaft fracture from a blow on the raised forearm."),
    26: ("b", "The stratum corneum is the outer keratinised, water-repellent layer that is shed."),
    28: ("a", "Petrissage (kneading, picking up, wringing) compresses muscles against bone or against themselves."),
    30: ("b", "Vastus lateralis pulls about 12-15 degrees lateral to the femoral shaft; VMO pulls 50-55 degrees medially."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "After spinal shock has resolved, a complete spinal cord lesion above the sacral micturition centre (S2-S4) usually produces which type of bladder?",
            ["Reflex (spastic, upper motor neurone) bladder", "Autonomous (flaccid, lower motor neurone) bladder", "Normal bladder", "Sensory paralytic bladder with intact motor control"], "a",
            "The sacral reflex arc is intact but cut off from the brain, so the bladder empties reflexly in small amounts (often with detrusor-sphincter dyssynergia)."),
    new_mcq(2, T, "Physiological genu valgum (knock knees) in a normally developing child is usually most marked at about what age?",
            ["6 months", "1 year", "3-4 years", "10-12 years"], "c",
            "Infants are bow-legged; legs become straight around 18-24 months, valgus peaks at about 3-4 years and settles by about 7 years."),
    new_mcq(3, T, "Which muscle arises from the transverse processes of C1-C4 and inserts into the medial border of the scapula above the root of the spine?",
            ["Levator scapulae", "Rhomboid minor", "Rhomboid major", "Serratus anterior"], "a",
            "Levator scapulae: transverse processes C1-C4 to the superior angle/ upper medial border; the rhomboids arise from spinous processes."),
    new_mcq(4, T, "Which orthosis is classically used for idiopathic scoliosis with a high thoracic curve (apex above T7)?",
            ["Milwaukee brace (CTLSO)", "Jewett hyperextension brace", "Philadelphia collar", "Lumbosacral corset"], "a",
            "High thoracic curves need a cervico-thoraco-lumbo-sacral orthosis such as the Milwaukee brace; underarm TLSOs suit lower curves."),
    new_mcq(5, T, "Which finding at the onset of stroke is a strong predictor of poor functional recovery?",
            ["Reduced level of consciousness", "Age under 50 years", "Early return of voluntary finger extension", "Good sitting balance in the first week"], "a",
            "Impaired consciousness at onset predicts poor outcome; early finger extension and sitting balance predict good recovery."),
    new_mcq(6, T, "How are pressure garments usually worn for hypertrophic burn scars?",
            ["About 23 hours a day until the scar matures, often 12 months or more", "Only at night for two weeks", "Two hours a day during the first month", "Only during exercise sessions"], "a",
            "Pressure (about 20-30 mmHg) works only if continuous: garments are worn about 23 hours a day until scars mature, usually 12-18 months."),
    new_mcq(7, T, "Which of the following statements about child development is true?",
            ["Growth is an increase in body size, while development is an increase in skill and complexity of function", "Development stops when physical growth stops", "Speech and language mean exactly the same thing", "All children reach motor milestones at exactly the same age"], "a",
            "Growth is quantitative (size); development is qualitative (function and skill), continues through life and varies between children."),
    saq(1, T, """Answer the following questions on equilibrium reactions.
a) How would you elicit a normal equilibrium reaction in sitting? (3 marks)
b) What would the normal reaction be? (2 marks)""",
        [("a) Patient sitting unsupported on a tilt board, gym ball or high plinth with feet off the floor, eyes open, relaxed; therapist tilts the support slowly to one side (and forwards/ backwards) or displaces the patient at the shoulder/ pelvis; test both sides", 3), ("b) Head rights to vertical, trunk curves (laterally flexes) towards the raised side with concavity uphill, arm and leg on the raised side abduct and extend; protective extension of the arm on the lower side if displacement is large; present from about 7-8 months, persists for life", 2)],
        """a) Seat the patient (or child) unsupported on a tilt board, a gym ball or the edge of a high plinth with the feet off the floor and the hands resting on the thighs, eyes open and relaxed. The therapist stands in front or behind and either tilts the supporting surface slowly to one side, or gently displaces the patient sideways by pushing at the shoulder or pelvis; then forwards and backwards. The test is repeated to both sides and the response is compared.
b) Normal response: the head rights itself to the vertical and the trunk curves towards the raised (uphill) side, so that the trunk is concave on that side; the arm and leg on the raised side abduct and extend to counterbalance. If the tilt is large, the arm on the lower side extends to protect (protective extension). Sitting equilibrium reactions appear at about 7-8 months and persist throughout life."""),
    saq(2, T, """Answer the following questions on neurophysiological facilitation of respiration.
a) What is neurophysiological facilitation of respiration? (2 marks)
b) Explain three neurophysiological facilitatory stimuli. (3 marks)""",
        [("a) Use of external proprioceptive and tactile (exteroceptive) stimuli to produce reflex respiratory responses - increased depth/ rate, better air entry - in patients who cannot cooperate (unconscious, neurological, ventilated), Bethune 1975", 2), ("b) Three stimuli, 1 each, with method and response: perioral pressure (firm pressure on upper lip - deeper breaths, sighs); vertebral pressure (upper thoracic T2-T5 / lower thoracic T7-T10 - epigastric excursion, deeper breathing); intercostal stretch (stretch on rib in expiration - inspiration into that area); anterior stretch basal lift (lifting posterior basal ribs - basal expansion); abdominal co-contraction (pressure on lower ribs/ abdomen); moderate/ maintained manual pressure", 3)],
        """a) Neurophysiological facilitation of respiration is the use of external proprioceptive and tactile stimuli to produce reflex changes in the breathing pattern - deeper breaths, a change in rate and improved air entry and secretion clearance - in patients who cannot follow instructions, such as unconscious, head-injured, neurological or ventilated patients (described by Bethune in 1975).
b) 1. Perioral pressure: firm, maintained pressure with a finger on the upper lip (philtrum) produces sustained deep breathing and sighs, often with mouth closure and swallowing. 2. Vertebral pressure: firm pressure on the upper thoracic spinous processes (about T2-T5) increases upper chest (epigastric) movement, while pressure on the lower thoracic spine (about T7-T10) increases lower chest and abdominal breathing. 3. Intercostal stretch: a quick stretch along the upper border of a rib, applied at the end of expiration and held, increases inspiratory movement in that area. Others: anterior stretch basal lift (lifting the posterior basal ribs with the patient supine increases basal expansion), co-contraction of the abdomen (pressure on the lower ribs and abdomen) and moderate maintained manual pressure."""),
    saq(3, T, """Answer the following questions on the circle of Willis.
a) Describe the circle of Willis. (3 marks)
b) Describe its distribution. (2 marks)""",
        [("a) Arterial ring (anastomosis) at the base of the brain around the optic chiasma and pituitary stalk in the interpeduncular fossa, formed by: anterior communicating artery, two anterior cerebral arteries (A1), terminal internal carotid arteries, two posterior communicating arteries, two posterior cerebral arteries (from the basilar)", 2), ("a) Supplied by the two internal carotid and the vertebrobasilar systems; allows collateral circulation if one vessel is blocked; many variations", 1), ("b) Cortical branches: ACA - medial frontal and parietal lobes (leg area, paracentral lobule); MCA (continuation of ICA) - lateral hemisphere (face, arm, speech areas); PCA - occipital lobe (visual cortex), inferior temporal lobe; central (perforating) branches - basal ganglia, thalamus, internal capsule, hypothalamus, midbrain", 2)],
        """a) The circle of Willis (cerebral arterial circle) is a ring of arteries at the base of the brain, in the interpeduncular fossa, surrounding the optic chiasma and the stalk of the pituitary gland. It is formed in front by the anterior communicating artery joining the two anterior cerebral arteries; on each side by the terminal part of the internal carotid artery and the posterior communicating artery; and behind by the two posterior cerebral arteries, the terminal branches of the basilar artery (formed by the two vertebral arteries). It links the carotid and vertebrobasilar systems, so it can provide collateral blood flow if one artery is narrowed or blocked; its form varies a lot between people.
b) Distribution: cortical branches - the anterior cerebral artery supplies the medial surface of the frontal and parietal lobes (including the leg area of the motor and sensory cortex); the middle cerebral artery (the continuation of the internal carotid) supplies most of the lateral surface of the hemisphere (face and arm areas, Broca's and Wernicke's speech areas, auditory cortex); the posterior cerebral artery supplies the occipital lobe (visual cortex) and the inferior temporal lobe. Central (perforating) branches from the circle supply the basal ganglia, thalamus, internal capsule, hypothalamus and midbrain."""),
    saq(4, T, """Answer the following questions on adhesive capsulitis.
a) Define adhesive capsulitis. (1 mark)
b) Describe its pathomechanics and clinical features. (2 marks)
c) Mention four physiotherapy managements. (2 marks)""",
        [("a) Frozen shoulder: painful, progressive loss of active and passive glenohumeral movement (capsular pattern) from inflammation and fibrosis of the joint capsule, primary (idiopathic) or secondary", 1), ("b) Pathomechanics: synovial inflammation then fibroblastic proliferation/ fibrosis and contracture of the capsule (rotator interval, coracohumeral ligament, axillary pouch), reduced joint volume; risk factors diabetes, thyroid, immobilisation, age 40-60, women", 1), ("b) Clinical features: phases freezing (pain), frozen (stiffness), thawing (recovery), lasting 1-3 years; capsular pattern ER > abduction > IR; night pain, cannot lie on side; reverse scapulohumeral rhythm/ shrug; difficulty combing hair, dressing; normal X-ray", 1), ("c) Four managements (0.5 each): pain relief (TENS, heat/ ice, ultrasound/ SWD), gentle mobilisation (Maitland grades I-II painful stage, III-IV stiff stage), stretching and ROM exercises (pendulum/ Codman, wand, pulley, wall climbing), strengthening rotator cuff/ scapular muscles, home programme and education, posture", 2)],
        """a) Adhesive capsulitis (frozen shoulder) is a condition in which the glenohumeral joint becomes painful and progressively stiff, with loss of both active and passive movement in a capsular pattern, due to inflammation followed by fibrosis and contracture of the joint capsule. It may be primary (idiopathic) or secondary to injury, surgery, immobilisation, diabetes or thyroid disease.
b) Pathomechanics: synovial inflammation is followed by fibroblast proliferation and laying down of collagen, so the capsule (especially the rotator interval, coracohumeral ligament and the inferior axillary pouch) thickens, contracts and adheres; joint volume falls and movement is blocked, most of all external rotation. Clinical features: usually age 40-60, more often women and diabetics; three phases - freezing (increasing pain, night pain, cannot lie on the affected side), frozen (pain less, marked stiffness) and thawing (gradual recovery), over about 1-3 years; capsular pattern - external rotation most limited, then abduction, then internal rotation; shoulder 'hitching' or reverse scapulohumeral rhythm; difficulty with combing hair, dressing and reaching behind; X-rays are normal.
c) Physiotherapy: 1. Pain relief - heat or ice, TENS, ultrasound or short-wave diathermy before exercise. 2. Joint mobilisation - Maitland grades I-II for pain in the painful phase, grades III-IV and capsular stretching (especially inferior and posterior glides) in the stiff phase. 3. Range-of-motion and stretching exercises - Codman's pendulum, wand (stick) exercises, pulleys, finger-ladder or wall climbing, cross-body and sleeper stretches. 4. Strengthening of the rotator cuff and scapular muscles as range returns, with posture correction, education and a daily home exercise programme."""),
]
C1 = """Case 1: Planned below-knee amputation after an infected leg wound
Lhamo is a 50-year-old woman admitted to hospital with an infected leg after trauma. The wound extends from a few centimetres below her left knee to the foot. It smells very bad and has purulent exudate, though she can actively move her toes. The surgeons think she should have an amputation, but Lhamo is confused. Her sons and daughters are annoyed for two main reasons: she was not referred on time from the district hospital, and after she arrived at the referral hospital the surgeons saw her only after two days. So the family believes there was gross negligence on the part of the health workers."""
C2 = """Case 2: Traumatic brain injury in the ICU
Chencho is a 35-year-old man who was involved in a road traffic accident. The neurosurgeon performed an emergency left parietal craniotomy. You are seeing him in the ICU on the first postoperative day. He is breathing with the help of a ventilator. His GCS is 8/15 and his cognitive function is at Level II on the Rancho Los Amigos Scale."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("physio2013", 1, T, C1, items=[
    it("1. Why do you think the surgeons are planning to amputate Lhamo's leg? Mention five indications for amputation.", 6,
       [("Reason: severe spreading infection (purulent, foul-smelling - wet gangrene/ possible osteomyelitis) of non-viable tissue below the knee, risk of septicaemia and death; delayed treatment, limb salvage unlikely; 'dead, dangerous or a damned nuisance'", 2), ("Five indications (0.8 each): peripheral vascular disease/ diabetic gangrene; severe trauma (crushed, irreparable); life-threatening infection (gas gangrene, chronic osteomyelitis); malignant tumour; congenital deformity/ limb deficiency; frostbite/ burns/ electrical injury; nerve injury with useless, painful limb", 4)],
       "The leg below the knee has a severe, spreading infection - purulent, foul-smelling exudate suggests wet gangrene with dead tissue and possibly osteomyelitis - after a delay in treatment. Such a limb can lead to septicaemia and death, and the damaged tissue is unlikely to heal or be saved, so amputation removes the source of infection to save her life and give a healthy stump for a prosthesis (the limb is 'dead, dangerous or a damned nuisance'). Indications for amputation: 1. peripheral vascular disease and diabetes with gangrene (the commonest); 2. severe trauma - crushed or irreparable limbs, uncontrollable bleeding; 3. life-threatening infection such as gas gangrene, wet gangrene or chronic osteomyelitis; 4. malignant tumours of bone or soft tissue (e.g. osteosarcoma); 5. congenital deformity or limb deficiency; also frostbite, burns and electrical injury, and nerve injury leaving a useless, painful limb."),
    it("2. Lhamo is confused. How can you help her understand and agree to the surgery?", 2,
       [("Explain simply in her language (Dzongkha/ Sharchop), why amputation is needed, benefits, risks of not operating, life after amputation - prosthesis, walking, function", 1), ("Involve family, allow time/ questions, use pictures/ meet a successful amputee, counselling, respect decision and informed consent by doctor", 1)],
       "Speak calmly in a language she understands, with simple words and pictures: why the leg cannot be saved, what will happen if the infection spreads, what the operation involves and how life will be afterwards - she can walk again with an artificial limb and return to daily activities. Involve her family (and others she trusts) in the discussion, give her time to ask questions and voice fears, and if possible let her meet a person who walks well with a below-knee prosthesis. Offer counselling and respect her right to decide; the surgeon obtains her informed consent."),
    it("3. What is the common level of amputation? What is the extra energy cost of walking with a below-knee amputation?", 2,
       [("Common level: transtibial (below-knee) - commonest major lower-limb amputation; ideal BK level in middle third of tibia, about 12.5-17.5 cm below the knee joint line", 1), ("Energy cost: about 25% more than normal walking after traumatic BK (up to about 40% after vascular BK); AK much higher (about 65-100%)", 1)],
       "The commonest major lower-limb amputation is the transtibial (below-knee) amputation, ideally at the junction of the upper and middle thirds of the tibia (about 12.5-17.5 cm below the knee joint), which keeps the knee joint. Walking with a below-knee prosthesis uses about 25% more energy than normal walking after a traumatic amputation and about 40% more after a vascular amputation (above-knee: about 65-100% more), which is why preserving the knee matters."),
    it("4. Mention five pre-operative programmes for Lhamo. Which component of lung function will you aim to improve?", 6,
       [("Five pre-operative programmes (1 each): assessment and counselling/ education about surgery and rehabilitation; chest physiotherapy - breathing exercises, effective coughing, incentive spirometry; upper-limb strengthening (triceps, shoulder depressors) for crutches; strengthening and ROM of the sound leg and hip/ knee of the affected side, prevent contractures; bed mobility, transfers, balance and teaching crutch/ walker walking (non-weight-bearing); positioning", 5), ("Lung function: vital capacity/ tidal volume (lung expansion) and effective cough (expiratory flow) - prevent atelectasis and pneumonia after anaesthesia", 1)],
       "1. Assessment, explanation and counselling about the operation, phantom sensations and the rehabilitation plan. 2. Chest physiotherapy - deep breathing (diaphragmatic and thoracic expansion) exercises, incentive spirometry and supported coughing. 3. Strengthening of the upper limbs (triceps, shoulder depressors, grip) for crutch or walker use. 4. Exercises for the sound leg and for the hip and knee of the affected leg (range of motion, quadriceps and hip extensors) to prevent contractures, with circulation exercises. 5. Training in bed mobility, transfers, sitting and standing balance and non-weight-bearing walking with a walker or crutches, plus positioning advice. Lung function: I would aim to improve lung volume - especially vital capacity (tidal volume and inspiratory capacity) - and an effective cough (peak expiratory flow), to prevent atelectasis and chest infection after the anaesthetic."),
    it("5. Briefly describe your management of Lhamo and her below-knee stump for the first few days after surgery.", 6,
       [("Monitor vitals, wound, pain; chest physiotherapy (breathing, coughing), circulation exercises for sound leg", 1.5), ("Stump positioning: knee kept extended (no pillow under knee or between thighs), prone lying, avoid hanging stump over bed edge; elevate stump on board/ foot of bed for oedema first 24-48 h", 1.5), ("Oedema control and shaping: rigid dressing/ crepe bandage figure-of-eight or shrinker when allowed; isometric quadriceps/ gluteal exercises, active hip/ knee exercises as pain allows", 1.5), ("Early mobility: bed mobility, sitting, transfers, standing balance, NWB walking with walker/ crutches from day 1-2; phantom pain/ sensation management, education", 1.5)],
       "Day 1-3: check vital signs, the wound and drain, and pain (coordinate analgesia). Chest care - breathing exercises and coughing; circulation and active exercises for the sound leg. Stump care - keep the knee straight (no pillow under the knee or under the stump, no hanging the stump over the bed edge), encourage prone or side lying with the knee extended, and elevate the stump on a board or by raising the foot of the bed (not a pillow under the knee) to control oedema in the first 24-48 hours; apply the rigid dressing or a figure-of-eight elastic bandage/shrinker as the surgeon allows, to reduce oedema and shape the stump. Exercises - isometric quadriceps and gluteal contractions, then active hip and knee exercises within comfort. Mobility - bed mobility, sitting out, transfers, standing balance and early non-weight-bearing walking with a walker or crutches from day 1-2. Explain and manage phantom sensations and pain (desensitisation, TENS later), and reassure her and her family."),
    it("6. Mention five characteristics of an ideal stump.", 5,
       [("Five (1 each): conical/ cylindrical shape, adequate length (BK about 12.5-17.5 cm, middle third), well-healed non-adherent scar away from the weight-bearing area, good muscle padding (myoplasty) with bone ends rounded/ bevelled, no oedema, no neuroma/ bony spurs, full ROM of proximal joints - no contracture, good strength, normal sensation and circulation, painless", 5)],
       "1. Conical or cylindrical shape, firm, without oedema or redundant tissue ('dog ears'). 2. Adequate length - for a below-knee stump about 12.5-17.5 cm (middle third of the tibia), giving good leverage. 3. A well-healed, mobile scar that is not adherent to bone and is away from weight-bearing areas. 4. Good soft tissue and muscle cover (myoplasty/myodesis) with smooth, bevelled bone ends - no spurs, no tender neuroma. 5. Full range of motion and good strength in the proximal joints, with no flexion contracture. Also: normal sensation, good circulation and no pain."),
    it("7. List the important crutch muscles and describe a progressive ambulation training programme for Lhamo.", 6,
       [("Crutch muscles: shoulder depressors (latissimus dorsi, lower trapezius, pectoralis major/ minor), elbow extensors (triceps), wrist extensors and finger flexors (grip), shoulder flexors/ extensors; hip extensors/ abductors and quadriceps of the sound leg", 2), ("Progression: sitting balance and standing in parallel bars - weight shift and balance on sound leg - hopping/ walking NWB in bars - walker - crutches (three-point NWB / swing-to, swing-through) on level ground - turns, ramps, stairs, kerbs, uneven ground, falls and getting up; then prosthetic gait training (PWB to FWB, two-point/ four-point, one stick); endurance, safety, home", 4)],
       "Crutch muscles: the shoulder depressors (latissimus dorsi, lower trapezius, pectoralis major and minor), the elbow extensors (triceps), wrist extensors and finger flexors for grip, and shoulder flexors and extensors to swing the crutches; in the sound leg, the hip extensors and abductors, quadriceps and calf. Progressive ambulation: 1. sitting balance and sit-to-stand; 2. standing in the parallel bars, weight shifting and balance on the sound leg; 3. walking (hopping) non-weight-bearing in the bars; 4. walker on level ground; 5. axillary or elbow crutches - three-point non-weight-bearing gait, then swing-to and swing-through, with turning; 6. ramps, kerbs, stairs (up with the sound leg, down with the crutches), uneven ground, getting up from the floor and fall prevention; 7. after the prosthesis is fitted, gait training in the bars - weight shifting onto the prosthesis, partial to full weight-bearing, four-point then two-point crutch gait, then one stick or no aid; increasing distance and endurance and practice at home and in the community."),
    it("8. Which muscle is responsible for pushing the body forward during crutch walking? During crutch walking, in which position does the patient tend to hold the residual limb?", 2,
       [("Triceps brachii (elbow extension) with the shoulder depressors (latissimus dorsi) - push down on handgrips and lift/ propel body forward", 1), ("Residual limb tends to be held in flexion (hip flexion and, for BK, knee flexion; with abduction above knee) - must be corrected to prevent contracture", 1)],
       "The triceps brachii (extending the elbows), helped by the shoulder depressors such as latissimus dorsi, pushes down on the handgrips to lift and swing the body forward between the crutches. During crutch walking the patient tends to hold the residual limb in flexion (hip flexion, and knee flexion in a below-knee stump), which must be corrected because it leads to flexion contractures."),
    it("9. Mention five specific stump exercises for Lhamo, who will have a below-knee amputation of her left leg.", 5,
       [("Five (1 each): static quadriceps (knee pressed into towel roll), straight-leg raise, knee extension against resistance in sitting (quadriceps), knee flexion/ hamstring strengthening, prone hip extension, side-lying hip abduction and adduction, bridging with towel roll under stump, stump desensitisation/ massage, balance/ weight-bearing on stump through soft pad", 5)],
       "1. Static quadriceps: press the back of the knee down into a rolled towel and hold 5-10 seconds. 2. Straight-leg raising in supine. 3. Knee extension against resistance in sitting (theraband or weight cuff above the stump end), especially end-range extension. 4. Prone hip extension and knee flexion/extension (hamstrings) in prone. 5. Bridging with a towel roll under the stump, and side-lying hip abduction and adduction. Also stump desensitisation (tapping, rubbing with different textures) and gradual pressure through the stump on a soft pad."),
    it("10. What prosthesis will Lhamo get? Describe briefly the comprehensive pre-prosthetic and prosthetic assessment and physiotherapy programme for Lhamo.", 8,
       [("Prosthesis: transtibial (below-knee) prosthesis - patellar tendon bearing (PTB) or total surface bearing socket with a liner, suspension (cuff/ sleeve/ pin), pylon and SACH or dynamic foot", 2), ("Pre-prosthetic assessment: stump (length, shape, oedema/ circumference, scar, skin, sensation, pain, phantom), ROM, strength, balance, cardiorespiratory fitness, sound limb, cognition, motivation, home/ work needs", 2), ("Pre-prosthetic programme: stump shaping (bandaging/ shrinker), desensitisation, contracture prevention, strengthening, balance, endurance, transfers, ADL", 2), ("Prosthetic assessment and training: check fit/ alignment/ length, donning/ doffing, sock ply, skin inspection, weight shift, gait training in bars to aids to independent, stairs/ slopes/ uneven ground, falls, ADL, follow-up", 2)],
       """Prosthesis: a transtibial (below-knee) prosthesis - a patellar-tendon-bearing (PTB) or total-surface-bearing socket with a soft liner, a suspension (supracondylar cuff, sleeve or pin-lock liner), a pylon and a SACH (solid ankle cushion heel) or dynamic foot.
Pre-prosthetic phase - assessment: general health and cardiorespiratory fitness; stump length, shape, circumference (oedema), scar and skin, sensation, pain and phantom pain; range of motion (knee and hip flexion contractures), muscle strength, balance and mobility; the sound leg; cognition, mood and motivation; home, work and terrain. Programme: stump shaping with elastic bandage or shrinker, scar mobilisation and desensitisation, skin care; positioning and stretching to prevent contractures; strengthening of the stump (quadriceps, hamstrings, hip extensors and abductors), trunk, upper limbs and sound leg; balance, transfers and walking with aids; endurance training; education.
Prosthetic phase - check the prosthesis: socket fit, comfort, length, alignment and suspension, and the skin after wearing. Training: donning and doffing, sock management and a wearing schedule that increases gradually with skin checks; weight shifting and balance on the prosthesis; gait training in the parallel bars, then with crutches or a stick, then independently, correcting gait deviations; stairs, slopes, uneven ground, getting up from the floor; ADL and return to work; care of the prosthesis and regular follow-up with the prosthetist and physiotherapist."""),
    it("11. In what ways do you think there was negligence on the part of the health workers? Where will you direct the patient's family to make their complaint (appeal)?", 2,
       [("Negligence: duty of care breached - delayed referral from district hospital and 2-day delay before surgical review at the referral hospital allowed infection to progress, possibly causing loss of the limb (duty, breach, causation, harm)", 1), ("Direct the family to the hospital's management/ patient grievance or quality assurance desk (Medical Superintendent) and to the Bhutan Medical and Health Council (now Medical and Health Professionals Council, BQPCA), which investigates complaints of negligence", 1)],
       "Possible negligence: health workers owed Lhamo a duty of care; the delay in referring her from the district hospital and the two-day wait before the surgeons saw her at the referral hospital may have been a breach of the expected standard, allowing the infection to spread so that the leg could no longer be saved (duty, breach, causation and harm must all be shown). The family should first raise the complaint with the hospital management (Medical Superintendent, patient grievance or quality assurance desk), and can take it to the Bhutan Medical and Health Council - since 2023 the Medical and Health Professionals Council under the Bhutan Qualifications and Professionals Certification Authority - which receives and investigates complaints of negligence against health professionals."),
])
Q += case("physio2013", 2, T, C2, items=[
    it("1. Mention five observations you will make before you touch Chencho, and why.", 5,
       [("Five observations with reasons (1 each): ventilator settings/ mode, FiO2, alarms, airway (ETT/ tracheostomy position); vital signs and monitor - HR, BP, SpO2, RR, temperature; ICP/ CPP and head position (30° elevation), wound/ craniotomy site, bone flap removed?; lines and tubes - IV, arterial line, catheter, NG, drains; level of consciousness, posture/ spasticity, colour, chest movement/ breathing pattern, secretions; medical notes - CT, sedation, restrictions, ABG, X-ray", 5)],
       "1. Ventilator - mode, FiO2, PEEP, pressures and alarms, and the airway (endotracheal tube position and cuff) - to know his respiratory support and avoid dislodging the tube. 2. Monitor and vital signs - heart rate, rhythm, BP, SpO2, respiratory rate and temperature - for a baseline and to judge if treatment is safe. 3. Intracranial pressure and cerebral perfusion pressure (if monitored), head position (head up 30°, neutral neck) and the craniotomy wound or missing bone flap - because handling, suctioning and positioning can raise ICP. 4. Lines, tubes and drains - IV and arterial lines, NG tube, catheter, wound drain - so they are not pulled during treatment. 5. His general state - level of consciousness, posture and tone (abnormal posturing), skin colour, chest movement and breathing pattern, secretions; plus the notes: CT findings, sedation, ABGs, chest X-ray and any precautions."),
    it("2. Explain the Glasgow Coma Scale.", 5,
       [("Purpose: objective scale (Teasdale and Jennett 1974) to assess level of consciousness in brain injury; total 3-15; severity: 13-15 mild, 9-12 moderate, ≤ 8 severe (coma, intubate)", 1.5), ("Eye opening (1-4): spontaneous 4, to sound/ speech 3, to pain/ pressure 2, none 1", 1), ("Verbal (1-5): oriented 5, confused 4, inappropriate words 3, incomprehensible sounds 2, none 1 (T if intubated)", 1), ("Motor (1-6): obeys commands 6, localises 5, normal flexion/ withdrawal 4, abnormal flexion (decorticate) 3, extension (decerebrate) 2, none 1", 1.5)],
       "The Glasgow Coma Scale (Teasdale and Jennett, 1974) is an objective scale to assess and monitor the level of consciousness after brain injury. Three responses are scored and added (total 3-15). Eye opening (E, 1-4): spontaneous 4, to sound/speech 3, to pain/pressure 2, none 1. Verbal response (V, 1-5): oriented 5, confused 4, inappropriate words 3, incomprehensible sounds 2, none 1 (recorded as 'T' when intubated, as in Chencho). Best motor response (M, 1-6): obeys commands 6, localises pain 5, normal flexion/withdrawal 4, abnormal flexion (decorticate) 3, extension (decerebrate) 2, none 1. Severity: 13-15 mild, 9-12 moderate, 8 or less severe head injury (coma; the airway usually needs protection). Chencho's GCS of 8 means a severe injury; repeated scores show improvement or deterioration."),
    it("3. Mention five anticipated problems and their prevention for Chencho.", 5,
       [("Five problems with prevention (1 each): chest complications/ retained secretions, pneumonia, atelectasis (positioning, suction, chest physiotherapy, VAP bundle); raised ICP (head up 30°, neutral neck, avoid excessive handling, short sessions); pressure sores (2-hourly turning, mattress); contractures/ abnormal tone (positioning, passive ROM, splints); DVT (passive movements, stockings); muscle wasting/ deconditioning; heterotopic ossification; shoulder subluxation; agitation", 5)],
       "1. Chest complications - retained secretions, atelectasis and ventilator-associated pneumonia: positioning, chest physiotherapy, suctioning when needed (brief, with pre-oxygenation), head-up position. 2. Raised intracranial pressure: head up 30° with the neck neutral, avoid long or vigorous handling, monitor ICP and vital signs during treatment. 3. Pressure sores: two-hourly turning, pressure-relieving mattress, skin care. 4. Joint contractures and abnormal tone (spasticity, decerebrate/decorticate posturing): good positioning, passive range-of-motion exercises, splints for ankles and wrists. 5. Deep vein thrombosis and muscle wasting/deconditioning: passive and assisted movements, compression stockings, early mobilisation when stable. Others: heterotopic ossification, shoulder subluxation and pain on the weak side, and later agitation and falls."),
    it("4. Explain the Rancho Los Amigos (RLA) scale.", 5,
       [("Purpose: scale of cognitive and behavioural recovery after traumatic brain injury - guides rehabilitation, 8 levels (revised 10)", 1), ("Levels described: I no response; II generalised response; III localised response; IV confused-agitated; V confused-inappropriate; VI confused-appropriate; VII automatic-appropriate; VIII purposeful-appropriate (revised IX-X purposeful with standby/ modified independence)", 3), ("Chencho at Level II: generalised, inconsistent, non-purposeful responses to stimuli (gross movement, vocalisation, physiological changes) - sensory stimulation", 1)],
       "The Rancho Los Amigos Levels of Cognitive Functioning Scale describes how people recover cognitively and behaviourally after traumatic brain injury; it guides therapy and is not a score of severity. Original levels: I - no response; II - generalised response (inconsistent, non-purposeful reactions to stimuli, the same whatever the stimulus); III - localised response (specific but inconsistent responses, e.g. turns to sound, follows simple commands at times); IV - confused-agitated (heightened activity, aggressive, bizarre behaviour); V - confused-inappropriate (responds to simple commands, easily distracted, poor memory); VI - confused-appropriate (goal-directed with cues, follows simple directions); VII - automatic-appropriate (routine tasks done automatically, poor insight and judgement); VIII - purposeful-appropriate (alert, oriented, recalls and integrates; the revised scale adds IX and X, purposeful with standby assistance and modified independence). Chencho at Level II shows generalised reflex responses (movement, groaning, changes in heart rate or breathing) to stimuli such as pain, so treatment focuses on positioning, preventing complications and structured sensory stimulation."),
    it("5. Write a brief assessment of Chencho. What impairments, including speech, do you expect from his injury?", 5,
       [("Brief assessment: history, GCS, RLA, vitals/ ventilator, chest (auscultation, secretions, ABG/ X-ray), tone (Modified Ashworth), posture/ reflexes, ROM, motor response, pupils, skin, sensation when possible", 2), ("Expected impairments (left parietal, dominant hemisphere): right hemiplegia/ hemiparesis (motor), right-sided sensory loss (cortical - astereognosis, position sense), aphasia (Wernicke/ conduction, alexia/ agraphia, Gerstmann - acalculia, finger agnosia, left-right confusion), apraxia, right visual field defect (inferior quadrant), cognitive/ memory/ attention, behaviour", 3)],
       "Assessment: history and medical notes (mechanism, CT findings, surgery); GCS and Rancho level; vital signs and ventilator settings; respiratory examination - chest movement, auscultation, secretions, chest X-ray and ABGs; pupils; muscle tone (Modified Ashworth), posture and reflexes; passive range of motion; motor responses to stimuli; skin and pressure areas; sensation and cognition when he can respond. Expected impairments of a left (dominant) parietal injury: right hemiplegia or hemiparesis with changing tone (first flaccid, then spastic); right-sided sensory loss, especially cortical sensation (position sense, two-point discrimination, astereognosis); speech and language problems - aphasia (fluent or conduction type if the temporo-parietal speech areas are involved), difficulty reading and writing, and Gerstmann features (acalculia, finger agnosia, right-left confusion); apraxia; a right visual field defect (lower quadrantanopia); attention, memory and other cognitive problems and behavioural changes; poor balance and endurance."),
    it("6. Mention progressive mobility programmes to stimulate Chencho's body systems.", 5,
       [("Early, stable: positioning (2-hourly turns, side lying, head up), passive ROM, chest physiotherapy, sensory stimulation (multimodal - touch, sound, familiar voices)", 1.5), ("Progress: sitting up in bed, cardiac chair, tilt table to gradually increase upright tolerance (cardiovascular, respiratory, bone, autonomic), assisted active exercises", 1.5), ("Then sitting over the edge of bed (balance, head/ trunk control), transfers to chair, standing with support/ frame, weight-bearing, stepping/ walking with aids as consciousness improves; monitor vitals, ICP, ventilator", 2)],
       "1. Positioning and turning every 2 hours (supine with head up, side lying), with passive range-of-motion exercises of all joints and chest physiotherapy. 2. Multisensory stimulation (touch, familiar voices and music, smells, visual objects), done in short structured sessions with the family. 3. Gradual verticalisation - sitting up in bed, then out in a cardiac chair, then on a tilt table with increasing angle and time - to stimulate the cardiovascular, respiratory, autonomic and musculoskeletal systems and arousal, monitoring BP, heart rate, SpO2 and ICP. 4. Sitting over the edge of the bed with support for head and trunk control and sitting balance, and assisted-active movements as he responds. 5. Transfers to a chair, supported standing with a frame or standing table, weight-bearing and stepping, then assisted walking with aids as his consciousness and strength improve, even while on (or weaning from) the ventilator if safe."),
    it("7. Mention the progressive steps to rehabilitate Chencho after he leaves the ICU.", 5,
       [("Ward/ inpatient rehab: reassess, goals with team (doctor, nurse, OT, speech therapist, psychologist, family), manage agitation/ cognition (structured, quiet environment per RLA level)", 1.5), ("Motor recovery: tone management, bed mobility, sitting/ standing balance, transfers, gait training (parallel bars, aids), task-specific training, upper-limb function (right hand), constraint/ motor relearning, strengthening and endurance", 2), ("Cognitive/ communication/ ADL, family training, home visit/ modification, discharge, community-based rehab, vocational return, follow-up", 1.5)],
       "1. On the ward: reassess and set goals with the multidisciplinary team (doctor, nurses, occupational and speech therapists, psychologist) and the family; keep a calm, structured routine matched to his Rancho level, especially if he becomes agitated. 2. Continue chest care and prevention of complications; manage tone with positioning, stretching and splints. 3. Motor training: bed mobility, sitting and standing balance, transfers, then gait training in the parallel bars and with aids, stairs; task-specific training and motor relearning for the right arm and hand (including constraint-induced movement therapy when appropriate); strengthening, coordination and endurance. 4. Cognitive, communication and ADL training with occupational and speech therapy - attention, memory, problem solving, self-care. 5. Family education and training, a home visit and modifications, discharge to the community with a home programme, outpatient or community-based rehabilitation, and help with returning to work, driving and social life, with regular follow-up."),
    it("8. What is high-repetition, high-intensity exercise? Mention some high-intensity, high-repetition exercises for Chencho in acute rehabilitation.", 5,
       [("Definition: task-specific, intensive practice with many repetitions (hundreds per session) at challenging effort/ near maximal, to drive neuroplasticity and motor learning (use it and improve it, repetition matters, intensity matters)", 2), ("Examples (as tolerated, with monitoring): repeated sit-to-stand, stepping/ treadmill or overground walking with body-weight support, repeated reaching/ grasping and hand tasks for right arm, bridging, rolling, cycling (ergometer), circuit class training, constraint-induced therapy; progress by speed, load, time", 3)],
       "High-repetition, high-intensity exercise is task-specific practice in which the patient performs a large number of repetitions (often hundreds per session) of a meaningful movement at a challenging level of effort (for example a heart rate of about 70-80% of the age-predicted maximum or near-maximal effort), because repetition and intensity drive neuroplasticity and motor learning after brain injury. Examples for Chencho once he is medically stable and can take part: repeated sit-to-stand practice; repeated bridging and rolling; stepping practice and treadmill or overground walking with body-weight support; stationary cycling (lower-limb ergometer); repeated reaching, grasping and release tasks with the right hand (constraint-induced practice); and circuit class training - progressed by number, speed, load and time, with vital signs and fatigue monitored."),
    it("9. Chencho might develop right hemiplegia. Describe the resulting deformity at the various joints.", 5,
       [("Upper limb (flexor pattern): shoulder adduction and internal rotation (depression/ retraction of scapula, possible subluxation), elbow flexion, forearm pronation, wrist and finger flexion with ulnar deviation, thumb adducted/ flexed in palm", 2.5), ("Lower limb (extensor pattern): hip extension, adduction and internal rotation (pelvis retracted/ elevated), knee extension (hyperextension), ankle plantarflexion and inversion (equinovarus), toe flexion; trunk lateral flexion to affected side", 2.5)],
       "With spasticity the right side typically takes the Wernicke-Mann posture. Upper limb (flexor synergy): scapula retracted and depressed; shoulder adducted and internally rotated (and at risk of subluxation); elbow flexed; forearm pronated; wrist and fingers flexed with ulnar deviation; thumb flexed and adducted into the palm. Trunk: side-flexed towards the affected side, pelvis retracted and hitched. Lower limb (extensor synergy): hip extended, adducted and internally rotated; knee extended, often hyperextended; ankle plantarflexed and inverted (equinovarus); toes flexed - producing a circumducted gait."),
    it("10. Give Chencho and his family members five home exercise and educational programmes.", 5,
       [("Five (1 each): positioning and daily stretching/ ROM of right limbs (prevent contracture, shoulder care); strengthening, balance and walking practice with aid; use of the right arm in daily tasks/ ADL practice; safety - falls prevention, home modification, supervision, seizure first aid; education on head injury recovery, cognitive/ behaviour changes, communication strategies, medication, warning signs, follow-up; caregiver lifting/ transfer techniques, community/ support", 5)],
       "1. Daily stretching and range-of-motion exercises for the right arm and leg, with correct positioning in bed and sitting, and shoulder protection (support the arm, no pulling on it). 2. Strengthening and balance exercises - sit-to-stand, bridging, standing weight shift, stepping - and a daily walking programme with his aid, increasing distance. 3. Use the right arm and hand in everyday tasks (eating, washing, dressing) and practise self-care to regain independence. 4. Safety: fall prevention at home (clear floors, rails, good light), supervision as needed, no alcohol or driving until cleared, and what to do if a seizure occurs. 5. Education for the family: how brain injury recovery happens, how to handle memory, attention and behaviour changes with patience and routine, how to communicate simply, safe lifting and transfer techniques, taking medicines, warning signs (severe headache, vomiting, drowsiness, fits) and regular follow-up and therapy appointments."),
])
PATTERN = STANDARD
