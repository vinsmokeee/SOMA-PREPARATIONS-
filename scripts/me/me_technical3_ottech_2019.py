"""NOT LOADED (2 Dec 2026): the paper is Occupational THERAPY, not OT Technology (Operation Theatre); loading it under
ottech would put therapy questions in operation-theatre mocks. Load it only if the founder adds an Occupational
Therapy specialisation (then change SPECIALISATION and the pattern; the paper has 30 MCQs, not 50).

ME Technical Paper III (Subject Specialisation Paper), Occupational Technology, BCSE 2019 - real paper (exam held
13 October 2019; PDF sent by the founder). NOTE: RCSC lists it as 'Occupational Technology' but the paper itself is
headed 'Subject Specialisation Paper for OCCUPATIONAL THERAPY' and every question is occupational therapy (paediatric
sensory processing, hand therapy, splinting, stroke and TBI rehabilitation, CBR) - NOT operation theatre. It is built
under the OT Technology entry ('occupational-therapy-technology') as agreed for 2019; the founder should decide whether
it belongs to an Occupational Therapy specialisation instead.
Re-laid to the latest OT layout (2025): Part II 3 short answers x 10; Section B either Case I or II x 20.
- Part II: the 2019 paper had four short notes x 5. Notes 1 (thoracic outlet syndrome) and 2 (circle of Willis) become
  parts a) and b) of short answer 1 (5 + 5); note 3 (stages of play) and note 4 (Down syndrome) are re-marked 5 -> 10
  (short answers 2 and 3).
- Case I (ten questions, 50 marks) grouped and re-marked to 20: Q1 + Q4 + Q8 + Q9 (diagnosis, common physical problem,
  medical management of spasticity, evidence-based upper-limb intervention; 2+1+1+1) -> Q1 (i)-(iv), 2 marks;
  Q2 (assessment, 10) -> 4; Q3 (ADLs at 12 years, 5) -> 2; Q5 + Q6 (main goal; bilateral coordination activities, 5+5)
  -> Q4 (i)-(ii), 4; Q7 (school readiness, 10) -> 4; Q10 (classroom advice, 10) -> 4.
- Case II (eleven questions, 50 marks) grouped and re-marked to 20: Q1 + Q2 + Q3 (stroke definition/types, risk
  factors, TIA; 5+3+1) -> Q1, 4; Q4 + Q5 (neuroplasticity, aphasia; 3+5) -> Q2, 3; Q6 (MMT grades, 5) -> Q3, 2;
  Q7 + Q8 (problems, goals; 5+5) -> Q4, 4; Q9 + Q11 (OT rehabilitation plan, home programme; 10+3) -> Q5, 5;
  Q10 (CBR, 5) -> Q6, 2.
Part I has the paper's 30 MCQs (26 real + 4 new); the OT pattern asks 50 per mock - not padded with invented questions
(the mocks draw from the whole OT pool).
Replaced by new MCQs (marked new): 13 (sensory child - 'single-point swinging' and 'free play' both arguable as the
unsuitable activity), 21 (right-hemisphere damage EXCEPT - 'left motor praxis' and 'speech' both arguable), 26 (infant
with low tone - 'tightly swaddle' conflicts with current hip-safe swaddling advice; no single defensible key), 29 (drug
for cervical radiculopathy - paracetamol and gabapentin both defensible, guidance differs).
Typos fixed: MCQ 5 option b ('B manually'), MCQ 12 option a 'Opponens pollicis', MCQ 20 option d 'muscles'.
Kept, key checked on the web: MCQ 1 (prone reduces stress behaviours and promotes flexion - Grenier et al., 'Comparison
of motor self-regulatory and stress behaviors of preterm infants across body positions', AJOT 2003,
https://journals.sagepub.com/doi/10.5014/ajot.57.3.289).
No repeats: the live OT bank is operation-theatre content; the BLS MCQs (15, 17, 30) differ from the live CPR-rate item.
Case II Q1: the type of stroke (ischaemic or haemorrhagic) cannot be told without imaging - the model answer says so
(flagged). Model answers are general occupational-therapy textbook level: an occupational therapist should check them.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, OT Technologist): BCSE 2019, batch 1"
GROUP_TAG = "ottech2019"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "occupational-therapy-technology"
ADDS_TO_PAPER = True  # 2025 is the latest OT paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Technical Paper III, Occupational Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Occupational Therapy"
EXPERT = "Occupational-therapy content (2019 paper is Occupational Therapy, not operation theatre): an occupational therapist should check the model answer."

MCQ = r"""[
{
"n": 1,
"stem": "Prone is often the position of choice for which of the following?",
"opts": [
"Agitated, arching infant.",
"Infant with contractures.",
"To promote midline orientation.",
"Infant with newly repaired abdominal defect."
]
},
{
"n": 2,
"stem": "A unique therapy goal to address in a morning ADL with a patient following a recent below knee amputation is",
"opts": [
"lower limb dressing.",
"upper extremity exercise program.",
"item retrieval with a front-wheeled walker.",
"residual limb care using a long-handled mirror."
]
},
{
"n": 3,
"stem": "Loss of ability to correctly carry out certain movements in response to stimuli that normally elicit them, in an absence of weakness, other motor disorder or sensory loss is",
"opts": [
"Agnosia",
"Apraxia",
"Alexia",
"Ataxia"
]
},
{
"n": 4,
"stem": "A mother reports that her 16 months old child has meltdowns whenever water touches her and hears toilets flushing or hand dryers, when she sees curtains moving at home, and whenever she plays with toys that are too visually stimulating. This child most likely has",
"opts": [
"Sensory over-responsiveness",
"Sensory seeking behaviour",
"Sensory under-responsiveness",
"Gravitational insecurity"
]
},
{
"n": 5,
"stem": "An OT is developing an exercise program for a client with RSD in her right hand. The client is demonstrating pain, swelling and stiffness. Which initial exercise plan would be the BEST?",
"opts": [
"Relaxation training.",
"B manually manipulate the wrist and hand to increase ROM.",
"Protective sensory re-education.",
"Gentle active exercise and frequent massage."
]
},
{
"n": 6,
"stem": "Which of the following evaluation methods can NOT be used to test manual dexterity/motor function?",
"opts": [
"9-hole peg test.",
"Bay Area Functional Performance evaluation.",
"Minnesota Rate of Manipulation test.",
"Purdue pegboard."
]
},
{
"n": 7,
"stem": "A 45 years old patient comes to you with persistent numbness and tingling in the hypothenar eminence and small finger. The signs and symptoms are exacerbated and radiate proximally at night. The patient is likely suffering from",
"opts": [
"Compression of radial nerve at radial groove.",
"Compression of radial nerve at the arcade of frohse.",
"Compression of the ulnar nerve at the cubital tunnel.",
"Compression of median nerve at the carpal tunnel."
]
},
{
"n": 8,
"stem": "Terry Thomas sign is seen in _________________.",
"opts": [
"Scapho-lunate dissociation",
"Scaphoid waist fracture",
"AVN of lunate",
"Carpal tunnel syndrome"
]
},
{
"n": 9,
"stem": "______________ is a layer of epidermis that desquamates, links adjacent cells and helps keep skin hydrated by preventing water evaporation.",
"opts": [
"Stratum spinosum",
"Stratum lucidum",
"Stratum granulosum",
"Stratum corneum"
]
},
{
"n": 10,
"stem": "A therapist is fabricating a static splint that will assist with the maintenance of functional hand and finger position while keeping the soft tissues of the hand in mid-range position. Which splint would the therapist most likely select to address these needs?",
"opts": [
"Bivalved cast",
"Resting pan splint",
"Wrist cock-up splint",
"Dynamic extension splint"
]
},
{
"n": 11,
"stem": "How does a typical child with a brachial plexus injury present when entering an OT clinic for an evaluation?",
"opts": [
"Shoulder hiking and internal rotation, flexed elbow and flexed wrist.",
"Shoulder external rotation, extended elbow, extended wrist.",
"Shoulder in neutral, elbow flexion and wrist in neutral.",
"Shoulder internally rotated and depressed with extended elbow, wrist in flexion."
]
},
{
"n": 12,
"stem": "All of the following are the muscles of thenar compartment EXCEPT",
"opts": [
"Oppenen’s pollicis",
"Abductor pollicis brevis",
"Flexor pollicis brevis",
"Abductor pollicis longus"
]
},
{
"n": 13,
"stem": "A child has sensory processing issues, specifically in body awareness and modulation affecting attention and ability transition throughout the day. Which of the following is NOT an appropriate intervention for this child?",
"opts": [
"Jumping on a trampoline.",
"Joint compression/pressure massage.",
"Single-point platform swinging.",
"Free play/running in the play ground."
]
},
{
"n": 14,
"stem": "The ability to identify a body part as left or right in Graded Motor Imagery:",
"opts": [
"Motor imagery",
"Laterality",
"Mirror therapy",
"Motor relearning"
]
},
{
"n": 15,
"stem": "The initial Basic Life Support steps for adults are",
"opts": [
"assess the individual, give two rescue breaths, defibrillate, and start CPR.",
"assess the individual, activate EMS and get AED, check pulse, and start CPR.",
"check pulse, give rescue breaths, assess the individual and defibrillate.",
"assess the individual, start CPR, give two rescue breaths, and defibrillate."
]
},
{
"n": 16,
"stem": "A patient presents with stroke involving hypothalamus. Which of the following are not indicative of hypothalamus function?",
"opts": [
"Maintains body temperature.",
"Thirst centre.",
"Sensation of pain.",
"Control of hormone secretion."
]
},
{
"n": 17,
"stem": "The 2015 AHA guidelines for CPR recommended BLS sequence of steps are",
"opts": [
"airway, breathing, check pulse.",
"airway, breathing, chest compression.",
"chest compression, airway, breathing.",
"None of the above."
]
},
{
"n": 18,
"stem": "A person who is unable to maintain focus as an object moves closer and further away is having difficulty with what visual skills?",
"opts": [
"Smooth pursuits",
"Convergence",
"Accommodation",
"Saccades"
]
},
{
"n": 19,
"stem": "Handling techniques used in the NDT approach are utilized to obtain all of the following EXCEPT",
"opts": [
"Facilitation and inhibition of muscle groups",
"Normalization of movement patterns",
"Increasing ROM",
"Increasing associated reactions"
]
},
{
"n": 20,
"stem": "In COPD, one of the reasons less air flows in and out of the airways may be because of which of the following?",
"opts": [
"The alveoli do not exchange O2 and CO2 as efficiently.",
"The walls between many of the air sacs are destroyed.",
"The air sacs have decreased in size and numbers.",
"The thoracic muscled have become weak."
]
},
{
"n": 21,
"stem": "Damage to the right hemisphere would result in the following symptoms EXCEPT",
"opts": [
"Left motor praxis",
"Emotion",
"Speech",
"Visual spatial processing"
]
},
{
"n": 22,
"stem": "You are watching a child, present with biting reflex when eating. Which of the following type of utensils would be most appropriate to recommend?",
"opts": [
"Swivel utensils",
"Weighted utensils",
"Rubber coated utensils",
"Extended utensils"
]
},
{
"n": 23,
"stem": "A child has inadequate postural reactions resulting in poor independent sitting. Which activity would be most appropriate to use initially?",
"opts": [
"Sitting on a large ball.",
"Swing in a hammock.",
"Reaching for a suspended toy while using a wide base sitting.",
"Battling a ball while straddling a pillow."
]
},
{
"n": 24,
"stem": "What is the term used for safe position when positioning a hand into a splint?",
"opts": [
"Intrinsic plus position",
"Deformity prevention position",
"Neutral hand position",
"Extrinsic plus position"
]
},
{
"n": 25,
"stem": "All of the following are inhibition techniques EXCEPT",
"opts": [
"Brushing",
"Inversion",
"Reciprocal inhibition",
"Slow rocking"
]
},
{
"n": 26,
"stem": "What would you recommend to parents of an infant who demonstrates low tone, cries a lot, and has a difficult time being soothed?",
"opts": [
"Tightly swaddle the infant in blankets.",
"Loosely wrap the infant in a shirt that smells like the mother.",
"Do nothing, this is typical behaviour of an infant.",
"Provide frequent and rapid changes in movement to offer sensory input."
]
},
{
"n": 27,
"stem": "All of the following muscles are innervated by median nerve EXCEPT",
"opts": [
"Flexor pollicis brevis",
"Palmaris brevis",
"Flexor digitorum superficialis",
"Flexor digitorum profundus"
]
},
{
"n": 28,
"stem": "When working sensory defensive child, if they are fearful or hesitant when climbing stairs and hold railings tightly, which sensation are they having a reaction to?",
"opts": [
"Visual sensation",
"Vestibular/movement",
"Pain/tactile",
"Touch/tactile"
]
},
{
"n": 29,
"stem": "Which would be the most appropriate drugs for cervical radiculopathy?",
"opts": [
"Omeprazole",
"Parecetamol",
"Gabapentine",
"Vitamin B complex"
]
},
{
"n": 30,
"stem": "What is the correct compression-to-ventilation ratio for a single rescuer of a 3 years old child?",
"opts": [
"15 compressions to 1 breath",
"15 compressions to 2 breaths",
"20 compressions to 2 breaths",
"30 compressions to 2 breaths"
]
}
]"""
FIX = {5: {"opts": ["Relaxation training.", "Manually manipulate the wrist and hand to increase ROM.", "Protective sensory re-education.", "Gentle active exercise and frequent massage."]},
       12: {"opts": ["Opponens pollicis", "Abductor pollicis brevis", "Flexor pollicis brevis", "Abductor pollicis longus"]},
       20: {"opts": ["The alveoli do not exchange O2 and CO2 as efficiently.", "The walls between many of the air sacs are destroyed.", "The air sacs have decreased in size and numbers.", "The thoracic muscles have become weak."]}}
KEY = {
    1: ("a", "Prone (well supported) promotes flexion and reduces stress behaviours in an agitated, arching infant; it is avoided after abdominal repair."),
    2: ("d", "Residual-limb inspection and care with a long-handled mirror is specific to a person with a new amputation."),
    3: ("b", "Apraxia: inability to perform learned movements despite intact strength, sensation and comprehension."),
    4: ("a", "Strong reactions to ordinary touch, sound and visual input = sensory over-responsiveness."),
    5: ("d", "In early CRPS/ RSD, gentle active movement and oedema-control massage are used; forceful passive manipulation is avoided."),
    6: ("b", "The Bay Area Functional Performance Evaluation is a psychosocial/ task-performance test, not a dexterity test."),
    7: ("c", "Hypothenar and little-finger numbness, worse at night with elbow flexion = ulnar nerve at the cubital tunnel."),
    8: ("a", "Terry Thomas sign: widened scapholunate gap on X-ray = scapholunate dissociation."),
    9: ("d", "The stratum corneum is shed (desquamates), its cells are linked by corneodesmosomes and its lipids limit water loss."),
    10: ("b", "A resting pan (resting hand) splint keeps the wrist, hand and fingers in a functional, mid-range position."),
    11: ("d", "Erb's palsy 'waiter's tip': shoulder adducted/ internally rotated, elbow extended, wrist flexed."),
    12: ("d", "Abductor pollicis longus is a forearm (extensor compartment) muscle, not thenar."),
    14: ("b", "Laterality (left/ right judgement) is the first stage of Graded Motor Imagery."),
    15: ("b", "Check the scene/ person, call EMS and get an AED, check pulse/ breathing, then start CPR."),
    16: ("c", "Pain sensation is relayed by the thalamus and cortex, not a hypothalamic function."),
    17: ("c", "AHA 2010/2015: C-A-B (compressions, airway, breathing)."),
    18: ("c", "Accommodation keeps focus as an object moves nearer or farther."),
    19: ("d", "NDT handling aims to reduce, not increase, associated reactions."),
    20: ("b", "Destroyed walls between air sacs (emphysema) reduce elastic recoil and airflow."),
    22: ("c", "Rubber/ plastic-coated spoons protect the teeth and reduce stimulation of a tonic bite."),
    23: ("c", "Start with a stable, wide base and reaching within/ just beyond the base before unstable surfaces."),
    24: ("a", "Intrinsic plus (safe) position: wrist extended, MCPs flexed, IPs extended."),
    25: ("a", "Fast brushing (Rood) is facilitatory; inversion, reciprocal inhibition and slow rocking inhibit."),
    27: ("b", "Palmaris brevis is supplied by the superficial branch of the ulnar nerve."),
    28: ("b", "Fear of climbing/ height changes = gravitational insecurity (vestibular)."),
    30: ("d", "AHA: a single rescuer uses 30:2 for children; 15:2 is for two rescuers."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Which activity gives a child mainly proprioceptive ('heavy work') input?", ["Pushing a loaded cart or wheelbarrow", "Watching a cartoon", "Listening to soft music", "Finger painting"], "a",
            "Pushing, pulling and carrying heavy objects load the muscles and joints, giving proprioceptive input that helps body awareness and calming."),
    new_mcq(2, T, "Unilateral neglect of the left side of space is most often seen after a stroke affecting the", ["right parietal lobe", "left frontal lobe", "cerebellum", "left occipital lobe"], "a",
            "Left neglect is typical of right (non-dominant) parietal lobe damage."),
    new_mcq(3, T, "The Moro (startle) reflex normally disappears (is integrated) by about", ["1 month of age", "4-6 months of age", "12 months of age", "2 years of age"], "b",
            "The Moro reflex is present at birth and is usually integrated by 4-6 months; persistence suggests a neurological problem."),
    new_mcq(4, T, "Tinel's sign is elicited by", ["tapping over a nerve, producing tingling in its sensory distribution", "holding the wrist in full flexion for one minute", "measuring grip strength", "testing two-point discrimination"], "a",
            "Tinel's sign: tapping over a compressed or regenerating nerve gives tingling in its area (e.g. median nerve at the wrist)."),
    saq(1, T, """Write short notes on the following. Illustrate wherever necessary.
a) Thoracic outlet syndrome. (5 marks)
b) The circle of Willis. (5 marks)""",
        [("a) Definition: compression of the brachial plexus, subclavian artery/ vein in the thoracic outlet; sites (interscalene triangle, costoclavicular space, behind pectoralis minor); causes (cervical rib, posture, muscle hypertrophy, trauma)", 2),
         ("a) Features: pain, paraesthesia along ulnar side of arm/ hand, weakness, vascular signs (pallor, swelling, cold); tests (Adson, Roos/ EAST, Wright); management: posture correction, stretching/ strengthening, activity modification, ergonomic advice, surgery if severe", 3),
         ("b) Arterial ring at the base of the brain (around the optic chiasm/ pituitary) joining the internal carotid and vertebrobasilar systems; labelled diagram", 2),
         ("b) Components: anterior cerebral arteries, anterior communicating artery, internal carotid arteries, posterior communicating arteries, posterior cerebral arteries (from basilar); function: collateral flow if one artery blocked; common site of berry aneurysms", 3)],
        """a) Thoracic outlet syndrome is compression of the neurovascular bundle (brachial plexus, mostly the lower trunk C8-T1, and the subclavian artery and vein) as it passes from the neck to the arm through the thoracic outlet: the interscalene triangle, the costoclavicular space between the clavicle and first rib, and the space under pectoralis minor. Causes include a cervical rib or fibrous band, poor posture with drooping shoulders, hypertrophy of the scalenes, repetitive overhead work and trauma such as whiplash or clavicle fracture. Neurogenic TOS (most common) gives pain, numbness and tingling along the ulnar side of the forearm and hand, weakness and clumsiness of the hand muscles; vascular TOS gives coldness, pallor or cyanosis, swelling and fatigue of the arm. Tests: Adson's, Wright's (hyperabduction) and Roos (elevated arm stress) tests. Management: posture correction, stretching of scalenes and pectoralis minor, strengthening of scapular stabilisers, nerve gliding, ergonomic changes and avoiding prolonged overhead work; surgery (rib resection) for severe or vascular cases.
b) The circle of Willis is a ring of arteries on the base of the brain, around the optic chiasm and pituitary stalk, that joins the anterior (internal carotid) and posterior (vertebrobasilar) circulations. It is formed by the two anterior cerebral arteries joined by the anterior communicating artery, the two internal carotid arteries, the two posterior communicating arteries, and the two posterior cerebral arteries arising from the basilar artery (a labelled diagram shows this ring). Its function is to provide collateral blood flow: if one supplying artery is narrowed or blocked, blood can reach the brain through the other vessels. Its branches (anterior, middle and posterior cerebral arteries) supply the cerebral hemispheres. Clinically it is a common site of berry aneurysms (subarachnoid haemorrhage), and the pattern of stroke depends on which of its branches is affected.""", marks=10, issues=[EXPERT]),
    saq(2, T, "List down the stages of play and briefly describe each stage. (10 marks)",
        [("Names the stages in order (e.g. Parten: unoccupied, solitary, onlooker, parallel, associative, cooperative)", 3),
         ("Brief description and typical age of each stage", 5),
         ("Relevance to OT: play as the main occupation of children, used for assessment and as therapy; developmental (sensorimotor, symbolic/ pretend, constructive, games with rules) types may also be mentioned", 2)],
        """Stages of social play (Mildred Parten, 1932): (1) Unoccupied play (birth to about 3 months) - random movements, looking around, no clear play. (2) Solitary (independent) play (to about 2 years) - the child plays alone, absorbed in own toys, little interest in others. (3) Onlooker play (about 2 years) - the child watches other children play, may talk or ask questions but does not join. (4) Parallel play (about 2-3 years) - the child plays beside others with similar toys but not with them; little interaction. (5) Associative play (about 3-4 years) - children play together, share materials and talk, but there is no common goal or organisation. (6) Cooperative play (about 4 years and above) - organised group play with shared goals, rules and roles, such as games and make-believe. Developmental types of play run alongside: sensorimotor/ exploratory play in infancy, functional and constructive play, symbolic or pretend play (2-6 years) and games with rules (school age). For an occupational therapist, play is the child's main occupation: the stage of play reached helps assess development, and play activities are used as the medium of therapy to build motor, sensory, cognitive and social skills.""", marks=10, issues=[EXPERT]),
    saq(3, T, "Write a short note on Down syndrome. (10 marks)",
        [("Definition and cause: trisomy 21 (non-disjunction ~95%, translocation, mosaicism); risk rises with maternal age; diagnosis (screening, karyotype)", 2.5),
         ("Features: hypotonia, joint laxity, characteristic face (upslanting palpebral fissures, epicanthic folds, flat nasal bridge, protruding tongue), single palmar crease, short stature, intellectual disability, delayed milestones", 3),
         ("Associated problems: congenital heart disease, atlanto-axial instability, hearing/ vision problems, hypothyroidism, leukaemia risk, early Alzheimer's disease", 2),
         ("OT role: early intervention, motor and fine-motor development, feeding/ oral-motor, sensory processing, ADL and self-care training, play and school readiness, family education, vocational skills", 2.5)],
        """Down syndrome is a genetic condition caused by an extra copy of chromosome 21 (trisomy 21): about 95% from non-disjunction during meiosis, a few from translocation or mosaicism. The risk increases with maternal age. It can be screened for in pregnancy and confirmed by karyotype. Features: generalised hypotonia and joint laxity, typical facial appearance (upward-slanting eyes, epicanthic folds, flat nasal bridge, small ears, protruding tongue), short broad hands with a single palmar crease, a sandal gap between the toes, short stature, and mild to moderate intellectual disability with delayed motor, speech and social milestones. Associated problems: congenital heart defects (atrioventricular septal defect), atlanto-axial instability, hearing loss and visual problems, hypothyroidism, gastrointestinal defects, higher risk of leukaemia and of early-onset Alzheimer's disease. Occupational therapy: early intervention to promote gross and fine motor development and postural control; oral-motor and feeding training; sensory processing activities; training in self-care (dressing, feeding, toileting) with adapted methods; play, handwriting and school-readiness skills; parent education and home programmes; and, later, pre-vocational and independent-living skills with community inclusion. Care must be taken with neck positions because of atlanto-axial instability.""", marks=10, issues=[EXPERT]),
]
C1 = """CASE I
Tenzin is a 12 years old boy who had a traumatic brain injury after a fall from a height. He has a remarkably increased tone in his right arm, though no abnormal tone in his left. Before the injury Tenzin was right hand dominant. Tenzin is a very happy boy who is determined to be independent in his daily activities and wants to go back to school. He has received physiotherapy intervention for past 3 months and has been very tolerant to the exercise and play activities. Physiotherapy interventions are particularly based on gait training. At this stage Tenzin can walk without the help of assistive devices on a level ground only. While walking he has a slight toeing in with circumduction at the right hip. Tenzin can communicate his wants and needs easily and sometimes gets frustrated when he is not able to perform activities with his right hand. Now Tenzin wants to go back to his school and his parents are concerned if he would be able to go to school as before. The pediatrician, who initially evaluated Tenzin, recommended an occupational therapy evaluation."""
C2 = """CASE II
Mr. Pema, a 37 years old man who suffered stroke 3 months ago visits OT out-patient clinic for rehabilitation program as advised by his physician. He has been admitted for a month in a hospital for the same and thereby discharged upon being medically stable. He is an IT professional working with the Ministry of Information and Communications. It has been learnt that, upon discharge from the hospital, he was left by his wife and a 6 years old son due to his disabling condition. His younger brother has accompanied him as his attendant and Pema could walk independently with a unilateral crutch. Upon examination, Pema could barely move his right hand with muscle power of 2 on MMT and right lower limb with 3+. He understands commands, and communicates with gestures and incomprehensible blabbers."""
Q += case("ottech2019", 1, T, C1, issues=[EXPERT], items=[
    ("1. Answer briefly: (i) What is Tenzin's most likely diagnosis besides traumatic brain injury? (ii) What is the one most common physical problem that can develop in a child like Tenzin? (iii) Name one medical management that can be given to reduce spasticity. (iv) Name one evidence-based intervention to improve upper extremity function.", 2,
     [("(i) Right-sided spastic hemiplegia/ hemiparesis (upper limb more affected)", 0.5), ("(ii) Contracture/ deformity of the spastic limb (e.g. elbow, wrist and finger flexion contracture; also equinus)", 0.5),
      ("(iii) Botulinum toxin A injection (or oral baclofen/ tizanidine)", 0.5), ("(iv) Constraint-induced movement therapy (CIMT) or bimanual intensive training (HABIT)", 0.5)],
     "(i) Right spastic hemiplegia (hemiparesis), with the right arm more affected than the leg, after the brain injury. (ii) Contractures of the spastic limb - typically elbow, wrist and finger flexion with forearm pronation and thumb-in-palm, and tightness of the calf (equinus). (iii) Botulinum toxin type A injection into the spastic muscles (other options: oral baclofen, tizanidine). (iv) Constraint-induced movement therapy (or intensive bimanual training such as HABIT)."),
    ("2. Since Tenzin has been recommended for OT evaluation, write in detail and describe the areas that an OT would assess in a child like Tenzin. (Mention, if required, any scale or standard assessment tool which can be used during the assessment.)", 4,
     [("Occupational profile/ history: interview with child, parents and teacher; roles, interests, goals, school demands", 1),
      ("Body functions: tone/ spasticity (Modified Ashworth), ROM, strength, sensation, hand function and dexterity (Box and Block, Nine-Hole Peg, Jebsen-Taylor, Assisting Hand Assessment), coordination, balance", 1.5),
      ("Cognition, perception, vision and behaviour (attention, memory, problem solving, visual perception e.g. TVPS/ Beery VMI), communication and emotions", 0.75),
      ("Occupations: ADL/ self-care (WeeFIM, PEDI), school skills (handwriting, School Function Assessment), play/ leisure, social participation; home and school environment", 0.75)],
     "The OT starts with an occupational profile - interviewing Tenzin, his parents and, if possible, his teacher about his routine, roles, interests, priorities and school demands. Body functions: muscle tone and spasticity of the right arm (Modified Ashworth Scale), passive and active range of motion, muscle strength, sensation (touch, proprioception, stereognosis), hand function, grasp and release, in-hand manipulation and dexterity (Box and Block, Nine-Hole Peg, Jebsen-Taylor Hand Function Test, Assisting Hand Assessment for how the affected hand helps in two-handed tasks), bilateral coordination, sitting and standing balance and functional mobility. Cognitive-perceptual and behaviour: attention, memory, problem solving, executive function, visual perception and visual-motor integration (e.g. Beery VMI, TVPS), frustration tolerance and emotional adjustment, communication. Occupations: self-care and ADLs (WeeFIM or PEDI), handwriting and other school tasks (School Function Assessment), play and leisure, and social participation. Environment: home and school access, seating and equipment needs. The findings give a baseline and set goals."),
    ("3. What are the activities of daily living that a child of 12 years should typically be doing independently?", 2,
     [("Personal ADL: feeding with knife/ fork/ spoon, dressing and undressing incl. buttons, zips, laces, grooming (brushing teeth, hair, washing), bathing/ showering, toileting and hygiene", 1), ("Instrumental/ school-age tasks: preparing a simple snack, managing school bag and belongings, simple household chores, handling money, using phone/ computer, moving in the community/ to school safely", 1)],
     "By 12 years a typical child is independent in all basic self-care: eating with spoon, fork and knife (cutting food), drinking from an open cup; dressing and undressing including buttons, zips, shoelaces and choosing clothes for the weather; brushing teeth, combing hair, washing and bathing/ showering; toileting and hygiene. The child also manages many instrumental tasks: preparing a simple snack or drink, packing the school bag and looking after belongings, helping with simple chores (making the bed, tidying the room, washing dishes), handling small amounts of money, using a phone or computer, following a timetable and moving safely to school and around the neighbourhood."),
    ("4. (i) After your assessment, what would be your main goal for Tenzin? (ii) List down some activities to encourage bilateral coordination.", 4,
     [("(i) Main goal (client-centred, SMART): independence in self-care and school activities with improved use of the right hand as the assisting hand/ in two-handed tasks (and adapted methods/ handwriting with left hand if needed) so he can return to school", 2),
      ("(ii) Bilateral activities: catching/ throwing a large ball, tearing/ cutting paper (hold and cut), stringing beads, opening containers, rolling dough, clapping games, tying laces, ball games, folding clothes, carrying a tray, playing drums, jumping jacks", 2)],
     "(i) Main goal: Tenzin will be independent in his daily self-care and school tasks and return to school, by improving the use of his right arm and hand as an assisting hand in two-handed activities (for example, dressing himself including buttons within six weeks, and stabilising paper with the right hand while writing), while learning adapted or left-hand methods where the right hand cannot yet perform. (ii) Bilateral coordination activities: throwing and catching a large ball with both hands, holding paper with one hand while cutting or tearing with the other, stringing beads, opening jars and lunch boxes, rolling dough or clay with a rolling pin, folding clothes or paper, carrying a tray, clapping and rhythm games, playing a drum, tying shoelaces, construction toys (Lego) and jumping jacks."),
    ("5. Before going back to school, what are the areas/ activities that Tenzin needs to be able to do? Describe these areas/ activities in detail and the interventions you would provide.", 4,
     [("Areas: self-care at school (toileting, eating lunch, dressing for PE), mobility (stairs, uneven ground, carrying bag), classroom work (handwriting/ keyboard, organising materials, attention), social participation, safety", 2),
      ("Interventions: task-specific training and practice, handwriting with left hand or adaptive tools (pencil grips, slant board, keyboard), CIMT/ bimanual training, adapted equipment (one-handed techniques, Velcro), energy conservation, cognitive strategies (planners), coordination with physiotherapy for stairs, school visit, social and emotional support", 2)],
     "Tenzin must manage: (1) self-care at school - toileting, opening and eating his lunch, changing for physical education; (2) mobility - walking on uneven ground and stairs, carrying his bag, getting to and around classrooms safely; (3) classroom work - writing or keyboarding at a useful speed, organising books and materials, paying attention, following instructions and completing work; (4) play and social participation with classmates; (5) safety and managing frustration. Interventions: task-specific practice of these activities; handwriting training (left hand if the right is not functional, or adapted grips, slant board, weighted pen) and keyboard skills; CIMT or bimanual training to improve the right hand; one-handed techniques and adapted equipment (Velcro shoes, elastic laces, adapted cutlery, backpack with two straps); cognitive strategies such as checklists and a planner; coordination with the physiotherapist for stairs and endurance; a school visit to check the environment; and support for self-esteem and coping with frustration."),
    ("6. If Tenzin goes back to his school, what are the classroom assessment, accommodations and advice that should be given to the teachers in the school?", 4,
     [("Classroom assessment: seating, desk height, access, distance to board, writing speed and legibility, fatigue, attention, peer interaction, safety (stairs, playground)", 1.5),
      ("Accommodations: extra time for writing/ exams, reduced written load, use of computer/ scribe, copies of notes, preferential seating, adapted tools, rest breaks, help with bag/ lunch, PE adaptations, accessible classroom", 1.5),
      ("Advice to teachers: understand TBI effects (fatigue, memory, attention, frustration), encourage use of right hand, positive feedback, inclusion, report problems, communication with OT/ parents, emergency/ seizure plan", 1)],
     "Classroom assessment: observe Tenzin in class - seating and desk height, posture, distance from the board, access to the classroom, toilets and playground, writing speed, legibility and fatigue, how he organises materials, attention and memory in lessons, and interaction with peers. Accommodations: extra time for written work and examinations, reduced copying (printed notes or photos of the board), use of a computer or a scribe when needed, preferential seating near the front and the door, adapted pencils, slant board and non-slip mat, rest breaks, a buddy to help carry his bag and with lunch, adapted physical education, and a classroom on the ground floor if stairs are difficult. Advice to teachers: explain the effects of brain injury - fatigue, slower processing, memory and attention problems, frustration - and that these are not laziness; give instructions in small steps and check understanding; encourage him to use his right hand as a helper; praise effort and include him in group activities to prevent isolation; watch for headaches or seizures; and keep regular contact with the parents and the occupational therapist."),
])
Q += case("ottech2019", 2, T, C2, issues=[EXPERT, "The stroke type cannot be confirmed from the case; the model answer reasons from the signs."], items=[
    ("1. Define stroke (cerebrovascular accident) and describe the types of stroke. What type of stroke has Pema suffered? List some risk factors and causes of stroke. What is a transient ischaemic attack (TIA)?", 4,
     [("Definition (WHO): rapidly developing focal/ global loss of brain function lasting >24 h or leading to death, of vascular origin", 0.5),
      ("Types: ischaemic (thrombotic, embolic, lacunar) ~80-85%; haemorrhagic (intracerebral, subarachnoid); Pema: left-hemisphere (left MCA territory) stroke - right hemiplegia with aphasia; ischaemic most likely but needs CT/ MRI", 1.5),
      ("Risk factors/ causes: hypertension, diabetes, smoking, alcohol, high cholesterol, obesity, inactivity, atrial fibrillation/ heart disease, previous TIA, age, family history; causes - atherosclerosis, emboli, aneurysm/ AVM rupture", 1.5),
      ("TIA: temporary focal neurological deficit from ischaemia, resolving (usually within minutes/ <24 h) without infarction - warning sign of stroke", 0.5)],
     "Stroke (WHO definition): rapidly developing clinical signs of focal (or global) disturbance of brain function lasting more than 24 hours or leading to death, with no apparent cause other than vascular. Types: (1) ischaemic stroke (about 80-85%) - thrombotic (clot on an atherosclerotic artery), embolic (clot from the heart, e.g. atrial fibrillation) or lacunar (small vessel); (2) haemorrhagic stroke - intracerebral haemorrhage (usually hypertension) or subarachnoid haemorrhage (aneurysm, AVM). Pema has right hemiplegia with aphasia, so he has had a left-hemisphere stroke, most likely in the left middle cerebral artery territory; ischaemic stroke is the most common type, but whether it was ischaemic or haemorrhagic can only be confirmed by CT/ MRI. Risk factors: hypertension, diabetes, smoking, heavy alcohol use, high cholesterol, obesity, physical inactivity, atrial fibrillation and other heart disease, previous TIA, older age and family history; in a young adult also consider heart defects, clotting disorders, drug use. Causes: atherosclerosis and thrombosis, cardiac emboli, rupture of a vessel, aneurysm or AVM. A TIA is a brief episode of focal neurological dysfunction caused by ischaemia without infarction, with symptoms that resolve fully, usually within minutes to an hour (by definition within 24 hours); it is a warning sign of a future stroke."),
    ("2. Describe briefly neuroplasticity. Define aphasia, describe briefly the different types of aphasia, and state the type Pema is affected with.", 3,
     [("Neuroplasticity: ability of the brain to reorganise - forming new connections, unmasking pathways, other areas taking over; driven by repetitive, task-specific, meaningful practice; basis of rehabilitation", 1),
      ("Aphasia: acquired language disorder from brain damage (usually left hemisphere) affecting speaking, understanding, reading, writing; types - Broca's (expressive, non-fluent), Wernicke's (receptive, fluent), global, conduction, anomic, transcortical", 1.5),
      ("Pema: understands commands but cannot speak meaningfully (gestures, unclear speech) = Broca's (expressive/ motor) aphasia", 0.5)],
     "Neuroplasticity is the ability of the nervous system to change its structure and function in response to experience and injury: undamaged neurons form new synapses and connections, unused pathways are unmasked and nearby or opposite areas take over lost functions. It is promoted by early, intensive, repetitive, task-specific and meaningful practice ('use it or lose it', 'use it and improve it') and is the basis of stroke rehabilitation. Aphasia is an acquired disorder of language caused by brain damage, usually of the left (dominant) hemisphere, affecting speaking, understanding, reading and writing. Types: Broca's (expressive, motor, non-fluent) - halting, effortful speech with good comprehension; Wernicke's (receptive, sensory, fluent) - fluent but meaningless speech with poor comprehension; global - severe loss of both; conduction - poor repetition; anomic - word-finding difficulty; transcortical motor and sensory types. Pema understands commands but communicates with gestures and unintelligible speech, so he has Broca's (expressive) aphasia."),
    ("3. Describe the Manual Muscle Test (MMT) grades.", 2,
     [("Grades 0-5 (Oxford/ MRC): 0 no contraction; 1 flicker/ trace; 2 full range with gravity eliminated; 3 full range against gravity; 4 against gravity with some resistance; 5 normal - full resistance (+/- modifiers)", 2)],
     "MMT grades (Medical Research Council/ Oxford scale): 0 (zero) - no contraction felt or seen; 1 (trace) - flicker of contraction, no movement; 2 (poor) - full range of movement with gravity eliminated; 3 (fair) - full range against gravity but no added resistance; 4 (good) - full range against gravity with moderate resistance; 5 (normal) - full range against gravity with full resistance. Plus and minus signs refine the grades (e.g. 3+ = holds against slight resistance). Pema's right hand is grade 2 and right lower limb 3+."),
    ("4. What are the probable problems of Pema that need to be addressed? Set goals of rehabilitation for Pema.", 4,
     [("Problems: right hemiparesis (weak hand grade 2), reduced hand function and dexterity (dominant hand?), dependence in ADLs/ IADLs, Broca's aphasia/ communication, gait with crutch/ balance and falls risk, possible spasticity/ shoulder pain/ subluxation, psychosocial - depression, loss of family support, return to work (IT job), financial and housing needs", 2),
      ("Goals (SMART, short- and long-term): independent self-care with adapted methods; improve right arm/ hand function; safe mobility; communication strategies (with speech therapist); emotional coping; home programme; vocational rehabilitation - return to IT work with keyboard adaptations; community reintegration", 2)],
     "Problems: right hemiparesis with very weak hand (grade 2) and weaker leg (3+), loss of fine motor skills and dexterity (probably his dominant hand), risk of shoulder subluxation, pain, spasticity and contractures; dependence in self-care and household activities; Broca's aphasia limiting communication, reading and writing; walking with a crutch with balance problems and fall risk; psychological distress and depression after being left by his wife and son, loss of role as husband and father; possible loss of his job as an IT professional and financial difficulty; dependence on his brother. Goals: short term (4-6 weeks) - independent eating, grooming and upper-body dressing with one-handed methods; prevent shoulder pain and contracture; increase active movement of the right hand; establish a reliable communication method (gestures, picture board) with the speech therapist. Long term (3-6 months) - independent in all personal ADLs and simple IADLs (shopping, simple cooking, managing money), safe community mobility, use of the right hand as an assist, coping and emotional well-being, and return to work with keyboard and workplace adaptations or re-training."),
    ("5. Describe in detail the OT rehabilitation plan for Pema, including three home programme exercises to enhance ADLs.", 5,
     [("Upper limb: positioning and shoulder protection, ROM and stretching, task-specific practice, CIMT/ mirror therapy/ electrical stimulation, graded grasp-release and fine-motor activities, splint (resting hand splint) to prevent contracture", 1.5),
      ("ADL training with one-handed techniques and adaptive devices; IADLs; energy conservation; home assessment and modifications (grab bars, shower chair), fall prevention", 1),
      ("Cognition/ communication support with speech therapist, psychological support/ counselling, family (brother) education, social support/ disability services", 1),
      ("Vocational rehabilitation: workplace assessment, one-handed keyboard/ voice software, phased return to work, liaison with employer", 0.5),
      ("Three home exercises for ADLs (e.g. towel slides/ table wiping, picking up and placing objects (cups, pegs), squeezing a ball/ putty, practice buttoning, sit-to-stand, combing hair with assisted arm)", 1)],
     "Plan (client-centred, reviewed regularly): (1) Upper limb recovery - correct positioning and support of the right arm in lying, sitting and walking to protect the shoulder; passive and active-assisted range of motion and stretching; a resting hand splint at night if tone rises; task-specific, repetitive practice using the right hand (reaching, grasping and releasing cups, blocks, pegs), mirror therapy, functional electrical stimulation and, as movement returns, modified constraint-induced movement therapy; graded fine-motor tasks (putty, coins, buttons) and coordination. (2) ADL and IADL training - one-handed techniques for dressing (affected side first), bathing, grooming and eating; adaptive aids (non-slip mats, plate guard, long-handled sponge, elastic laces, button hook); simple cooking, money management and shopping; energy conservation. (3) Mobility and safety - transfers, balance in standing tasks, fall prevention, home visit and modifications (grab bars, shower chair, raised toilet seat, removing loose rugs), coordinated with physiotherapy. (4) Communication and psychosocial - work with a speech therapist (gestures, picture/ alphabet boards, writing with the left hand), counselling and peer support for depression and family loss, educating and involving his brother, linking him to disability and social support services. (5) Vocational rehabilitation - assess job demands, train one-handed typing or voice-recognition software, adapted mouse and workstation, discuss a phased return to work or redeployment with his employer. Home programme examples: (i) towel slides - wiping the table with both hands with the right hand on a towel, to improve reach for washing and cleaning; (ii) picking up and placing objects (cups, clothes pegs, coins) into containers to improve grasp and release for eating and dressing; (iii) squeezing a soft ball or putty and practising buttoning a shirt on the table, for grip and dressing; also sit-to-stand practice and combing hair with the right arm assisted."),
    ("6. Define Community Based Rehabilitation (CBR). State four principles of CBR.", 2,
     [("Definition (WHO/ ILO/ UNESCO): a strategy within general community development for rehabilitation, equalisation of opportunities, poverty reduction and social inclusion of people with disabilities, implemented by people with disabilities, families, communities and services", 1),
      ("Four principles (CBR guidelines 2010): inclusion, participation, self-advocacy/ empowerment, accessibility, sustainability, equal opportunity, non-discrimination, gender equality, respect for difference (any four)", 1)],
     "Community Based Rehabilitation is a strategy within general community development for the rehabilitation, equalisation of opportunities, poverty reduction and social inclusion of all people with disabilities, carried out through the combined efforts of people with disabilities, their families, organisations and communities and the relevant government and non-government health, education, vocational and social services (WHO/ ILO/ UNESCO joint position paper, 2004). Principles (from the CRPD as used in the WHO CBR Guidelines 2010): inclusion, participation, self-advocacy and empowerment, accessibility, sustainability, and also equality of opportunity, non-discrimination, respect for difference, gender equality and respect for the evolving capacities of children. Any four, briefly explained, are accepted."),
])
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 50, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 3, "marks_each": 10, "answer_any": None},
    {"title": "Section B: Case study (answer either Case I or Case II)", "type": "passage", "count": 2, "marks_each": 20, "answer_any": 1},
]
