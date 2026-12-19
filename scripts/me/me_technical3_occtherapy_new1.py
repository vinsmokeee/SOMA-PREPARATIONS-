"""ME Technical Paper III (Subject Specialisation Paper), Occupational Therapy: NEW questions, batch 1.
Written by Claude (not from a real paper) to reach the founder's target of 5 fresh Occupational Therapy mocks (founder,
19 Dec 2026: "5 mocks"). After the BCSE 2018-2022 papers were loaded (repeats left out), MCQs (150) and cases (10)
were enough but short answers were 15 of 20, so 5 new short answers (5 marks each) were written on topics no loaded
paper asks as a question: ICF, wheelchair measurement, pressure injury prevention in spinal cord injury, energy
conservation for a client with COPD, constraint-induced movement therapy.
Facts are standard textbook facts with sources recorded in each question's issues (WHO ICF, NPIAP, CDC/ standard OT
texts). Everything is in Claude's own words. No Bhutan-specific facts.
Answer keys and model answers were written by Claude: an occupational therapist must check them before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, saq_new = _c["RUBRIC"], _c["STANDARD"], _c["saq_new"]

BATCH = "ME Paper III (Technical, Occupational Therapy): new questions, batch 1"
GROUP_TAG = "occthnew1"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "occupational-therapy"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Occupational Therapy"
T = TOPIC
UNCERTAIN = []
REPEATS = []

Q = [
    saq_new(1, T, "Describe the components of the WHO International Classification of Functioning, Disability and Health (ICF), with an example of each for a client with stroke.",
            [("Body functions and structures (impairments): e.g. right hemiparesis, aphasia, reduced sensation", 1.5),
             ("Activities (limitations) and participation (restrictions): e.g. cannot dress or cook; cannot return to farm work or community events", 1.5),
             ("Contextual factors - environmental (barriers/ facilitators: stairs, family support, services) and personal (age, motivation, coping)", 1.5),
             ("Biopsychosocial model: components interact both ways; health condition (stroke) linked to all", 0.5)],
            "The ICF (WHO, 2001) describes functioning and disability with a biopsychosocial model in which the health condition, body, activity, participation and context all affect each other. 1. Body functions (physiological and mental functions) and body structures (anatomical parts); problems are impairments - in stroke, right-sided weakness and spasticity, loss of sensation, aphasia, poor attention, damage to the left middle cerebral artery territory. 2. Activities - carrying out a task; problems are activity limitations - difficulty walking, dressing, eating with the right hand, writing. 3. Participation - involvement in life situations; problems are participation restrictions - unable to work on the farm, look after grandchildren, attend religious ceremonies or community meetings. 4. Contextual factors: environmental factors (physical, social and attitudinal - steep paths and a traditional toilet, a supportive family, access to rehabilitation services, assistive devices) can be facilitators or barriers; personal factors (age, gender, education, coping style, motivation) also shape outcome. The OT uses the ICF to look beyond the diagnosis and set goals for activity and participation.",
            issues=["Source: WHO, International Classification of Functioning, Disability and Health (ICF) https://www.who.int/standards/classifications/international-classification-of-functioning-disability-and-health"]),
    saq_new(2, T, "What body measurements are taken when prescribing a wheelchair, and how is each used to choose the wheelchair size?",
            [("Seat width: hip width (widest point) + about 5 cm (2 cm each side)", 1),
             ("Seat depth: back of buttock to back of knee (popliteal fossa) minus about 5 cm (2-3 finger widths)", 1),
             ("Seat height/ footrest: popliteal fossa to heel (leg length) with footrest clearing the ground about 5 cm", 1),
             ("Back height: seat to lower angle of scapula (or higher for poor trunk control); armrest height: seat to elbow (90 degrees) + about 2.5 cm", 1),
             ("Other: client's posture, function, transfers, propulsion, environment and pressure risk (cushion)", 1)],
            "Measurements are taken with the client sitting upright on a firm surface, wearing usual clothes and any orthoses. 1. Seat width: measure across the widest part of the hips or thighs and add about 5 cm, so there is a little space on each side without the chair being too wide to propel or fit through doors. 2. Seat depth: measure from the back of the buttocks to the back of the knee and subtract about 5 cm (two to three fingers), so the seat supports the thighs but does not press behind the knee. 3. Leg length/ seat height: measure from the back of the knee to the heel; the footrest is set so the thighs lie level and the footplate clears the ground by about 5 cm. 4. Back height: measure from the seat to just below the lower angle of the scapula for an active user, or higher (to the shoulders or head) for a client with poor trunk control. 5. Armrest height: measure from the seat to the bottom of the elbow with the arm by the side and the elbow bent to 90 degrees, and add about 2.5 cm. The OT also considers the diagnosis, posture, ability to transfer and self-propel, pressure-injury risk (cushion), and where the chair will be used (home, terrain, transport).",
            issues=["Source: WHO, Wheelchair Service Training Package - Basic Level (body measurements) https://www.who.int/publications/i/item/9789241503471"]),
    saq_new(3, T, "Why are people with spinal cord injury at risk of pressure injuries? List the common sites and describe the measures an OT teaches to prevent them.",
            [("Causes: loss of sensation and movement, prolonged pressure, shear and friction, moisture/ incontinence, poor nutrition, spasticity", 1.5),
             ("Common sites: sacrum, ischial tuberosities (sitting), heels, greater trochanters, occiput, elbows, scapulae", 1),
             ("Pressure relief: weight shifts/ push-ups or leaning every 15-30 minutes in the wheelchair; turning every 2 hours in bed", 1),
             ("Equipment and care: pressure-relieving cushion and mattress, correct seating; daily skin inspection with a mirror; keep skin clean and dry; good nutrition and fluids; safe transfers to avoid shear", 1.5)],
            "After spinal cord injury the person cannot feel pain from prolonged pressure and cannot move to relieve it. Pressure on skin over bony areas squeezes blood vessels, so tissue becomes ischaemic and breaks down; shear and friction during transfers, moisture from incontinence or sweat, poor nutrition, anaemia and spasticity add to the risk. Common sites: in sitting - the ischial tuberosities, sacrum and coccyx; in lying - the sacrum, heels, greater trochanters, occiput, scapulae and elbows. Prevention taught by the OT: (1) regular pressure relief - in the wheelchair, a push-up, forward lean or side lean for about 1-2 minutes every 15-30 minutes (or a tilt-in-space chair); in bed, turning at least every 2 hours with pillows to keep bony points apart; (2) the right equipment - a prescribed pressure-relieving cushion and mattress, correct wheelchair fit and posture; (3) daily skin checks of all at-risk areas with a long-handled mirror or a carer, and acting at once on redness that does not fade; (4) keeping skin clean and dry and managing continence; (5) safe transfer techniques with a slide board to avoid dragging; (6) a balanced diet with enough protein and fluids, and no smoking.",
            issues=["Source: National Pressure Injury Advisory Panel (NPIAP), pressure injury stages and prevention https://npiap.com/ ; Paralyzed Veterans of America, Pressure Ulcer Prevention and Treatment Following Spinal Cord Injury (clinical practice guideline)"]),
    saq_new(4, T, "Explain the principles of energy conservation and work simplification you would teach a client with chronic obstructive pulmonary disease (COPD).",
            [("Plan and prioritise: plan the day/ week, do essential tasks, delegate or drop others, spread heavy tasks", 1),
             ("Pace: work slowly, rest before becoming tired, alternate heavy and light tasks, use pursed-lip breathing and breathe out on effort", 1.5),
             ("Position and organise: sit for tasks, keep items between shoulder and hip height, avoid bending, reaching overhead and lifting", 1.5),
             ("Equipment and environment: trolley, long-handled aids, shower chair, avoid heat/ steam and smoke; adapted methods", 1)],
            "COPD causes breathlessness and fatigue, so the aim is to do daily activities with less effort. The OT teaches the '4 Ps': 1. Plan - organise the day and week ahead, collect everything needed before starting, and spread heavy jobs (washing clothes, cleaning) over the week. 2. Prioritise - decide which tasks are really necessary, which can be done less often, and which family members can help with. 3. Pace - work at a steady, slow rate, take rests before becoming exhausted, alternate heavy and light tasks, and coordinate breathing with activity: use pursed-lip breathing and breathe out during the effort part of a task (lifting, standing up). 4. Position - sit to wash, dress, prepare food or iron; keep frequently used items between waist and shoulder height so there is no bending or reaching overhead; avoid carrying heavy loads (use a trolley) and avoid holding the arms up for long. Work simplification: use labour-saving equipment (long-handled sponge, shower chair, sock aid, electric kettle), wear a towelling robe after a bath instead of drying, prepare simple meals, and avoid heat, steam, smoke and dust. Advice also covers activity at the best time of day and when to use prescribed inhalers or oxygen.",
            issues=["Source: standard OT text (Pedretti's Occupational Therapy, cardiopulmonary dysfunction: energy conservation and work simplification); Global Initiative for Chronic Obstructive Lung Disease (GOLD) report, non-pharmacological management https://goldcopd.org/"]),
    saq_new(5, T, "What is constraint-induced movement therapy (CIMT)? Describe its principle, who it is suitable for, and the main components of the programme.",
            [("Principle: overcome learned non-use by restraining the unaffected arm and forcing intensive use of the affected arm; neuroplasticity", 1.5),
             ("Suitability: e.g. chronic stroke (or hemiplegic CP) with some active wrist extension (about 10-20 degrees) and finger extension, good balance and cognition", 1.5),
             ("Components: restraint (mitt) of the unaffected hand for most waking hours; intensive task practice/ shaping several hours a day for about 2 weeks; transfer package (diary, home practice)", 2)],
            "CIMT is an intensive rehabilitation method for the arm after stroke (and in modified form for children with hemiplegic cerebral palsy). Principle: after a stroke the person tries to use the weak arm, fails and learns to rely on the good arm ('learned non-use'). By restraining the unaffected arm and making the person use the affected arm in many repetitions of graded tasks, CIMT reverses learned non-use and drives use-dependent reorganisation of the brain (neuroplasticity). Suitable clients: those who have some active movement in the affected hand - commonly at least about 10-20 degrees of active wrist extension and some finger extension - with adequate balance to walk safely while restrained, enough cognition to follow the programme, and no severe pain or spasticity. Components of the classic programme: (1) the unaffected hand is placed in a padded mitt for most (about 90%) of waking hours; (2) intensive, supervised task practice with the affected arm about 6 hours a day for 2 weeks, using shaping (tasks made gradually harder with feedback) and repetitive functional tasks; (3) a transfer package - a behavioural contract, daily diary and home practice so that use carries over into daily life. Modified CIMT uses shorter daily sessions over a longer period.",
            issues=["Source: Taub E, Uswatte G et al., Constraint-Induced Movement Therapy (EXCITE trial, JAMA 2006) https://jamanetwork.com/journals/jama/fullarticle/204084 ; AHA/ASA Guidelines for Adult Stroke Rehabilitation and Recovery 2016 https://www.ahajournals.org/doi/10.1161/STR.0000000000000098"]),
]
PATTERN = STANDARD
