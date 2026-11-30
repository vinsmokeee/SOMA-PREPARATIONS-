"""ME Technical Paper III (Subject Specialisation Paper), Emergency Medical Response, BCSE 2023 - real paper (PDF sent by the founder, 30 Nov 2026).
Same layout as the 2025 paper (the latest): Section A Part I 30 MCQ, Part II 4 short answers x 5; Section B three
compulsory questions (20 + 20 + 10).
Fixed: Section B Q2 "40C" read as 4 °C (lost degree sign; the case mentions cold at 3:30 am); stray page text ('RESPONSE') removed from MCQs 6, 12, 18 and 25.
Replaced by new MCQs (marked new): 7 (inverting the bag is a valid fix, so the 'NOT' answer is unclear), 16 (order of
steps differs between sources), 19 (current guidance prefers a tourniquet - no single correct option), 21 (accessing vs
calling specialist rescue - both defensible), 30 ('reflexes' = reflex irritability/ grimace, so every option is part of APGAR).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Emergency Medical Response): BCSE 2023, batch 1"
GROUP_TAG = "emr2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "emergency-medical-response"
ADDS_TO_PAPER = True  # 2025 is the latest EMR paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, Emergency Medical Response", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Emergency Medical Response"

MCQ = r"""[
{
"n": 1,
"stem": "The EMS network begins",
"opts": [
"with citizen involvement.",
"by educating dispatchers.",
"when an injury has occurred.",
"when paramedics are notified."
]
},
{
"n": 2,
"stem": "Which of the following statements regarding the EMS system is the MOST correct?",
"opts": [
"The paramedic is usually the public's first contact with the EMS system.",
"The paramedic is a public servant who often responds to non-emergency calls.",
"The public's perception of an emergency is often the same as the paramedic's.",
"Dispatch information is usually an accurate depiction of what really happened."
]
},
{
"n": 3,
"stem": "You should prioritize the needs of your patient based on the",
"opts": [
"distance from the scene to the closest medical facility.",
"patient’s interpretation of the seriousness of the situation.",
"patient’s age and the results of his or her initial vital signs.",
"injury or illness that requires the most urgent treatment."
]
},
{
"n": 4,
"stem": "Children are at higher risk for serious injury than adults because of",
"opts": [
"a shorter body stature.",
"inadequate parental guidance.",
"a proportionately larger head.",
"a lack of personal responsibility."
]
},
{
"n": 5,
"stem": "The first rule of medical practice is to",
"opts": [
"do no harm.",
"provide medical care.",
"maintain a sympathetic attitude",
"recognize critically ill patients."
]
},
{
"n": 6,
"stem": "You are caring for a 66-year-old man with terminal cancer. He is conscious and alert without evidence of mental incapacitation. You offer him oxygen, but he refuses to accept it, stating “Just let me die with dignity!” You should",
"opts": [
"tell him that the oxygen is crucial in preventing him from experiencing cardiac arrest.",
"respect the patient's wishes and ask him if he wants to be transported to the hospital.",
"contact medical control and request permission to treat without the patient's consent.",
"recognize that patients with terminal illnesses do not have decision-making capacity. RESPONSE"
]
},
{
"n": 7,
"stem": "When preparing an IV administration set, you should NOT",
"opts": [
"invert the bag if the drip chamber contains too much fluid.",
"run iv fluid through the administration set to flush air out.",
"fill the drip chamber of the administration set with iv fluid.",
"cleanse the piercing spike before inserting it into the iv bag."
]
},
{
"n": 8,
"stem": "A 60-year-old woman with acute chest discomfort requires 0.4 mg of sublingual nitroglycerin. Prior to administering the medication, you should",
"opts": [
"assess her mucous membranes to ensure they are dry.",
"ask her if she wears a trans dermal nitroglycerin patch.",
"ensure that her systolic BP is greater than 120 mm Hg.",
"determine to which hospital she wishes to be transported."
]
},
{
"n": 9,
"stem": "Using the DOPE mnemonic, which of the following interventions would you MOST likely have to perform if you suspect O as the cause of acute deterioration in the intubated child?",
"opts": [
"Tracheo bronchial suctioning",
"Immediate extubation of the child",
"Needle decompression of the chest",
"Checking the bag-mask device for defects"
]
},
{
"n": 10,
"stem": "A 66-year-old woman is found to be unconscious and apneic. Her carotid pulse is weak and rapid. When ventilating this patient, you should deliver",
"opts": [
"each breath over 2 seconds at a rate of 8 to 10 breaths/min.",
"one breath over 1 second every 3 to 5 seconds",
"one breath over 2 seconds every 5 to 6 seconds.",
"each breath over 1 second at a rate of 10 to 12 breaths/min."
]
},
{
"n": 11,
"stem": "A young woman experienced massive facial trauma after being ejected from her car when it struck a tree. She is semiconscious, has blood draining from her mouth, and has poor respiratory effort. The MOST appropriate initial airway management for this patient involves:",
"opts": [
"vigorously suctioning her oropharynx for no longer than 15 seconds and then inserting a multilumen airway device.",
"alternating suctioning her oropharynx for 15 seconds and assisting her ventilations for 2 minutes until you can definitively secure her airway.",
"suctioning her oropharynx and performing direct laryngoscopy to assess the amount of upper airway damage or swelling that is present.",
"providing positive-pressure ventilatory support with a bag-mask device and making preparations to perform an open cricothyrotomy."
]
},
{
"n": 12,
"stem": "When caring for a patient who is mentally challenged,",
"opts": [
"it is highly unlikely that you will obtain a reliable medical history.",
"your priority should be to transport the patient to a psychiatric facility.",
"you should speak to the patient as though he or she is younger in age.",
"you may have to obtain the medical history from a family member. RESPONSE"
]
},
{
"n": 13,
"stem": "Proper documentation of your physical examination of a patient is MOST important because it",
"opts": [
"becomes a permanent part of the patient's medical record and may be subjected to legal issues.",
"reflects your subjective findings and forms the basis for your working field diagnosis of the patient.",
"facilitates the paramedic's definitive diagnosis of the patient, leading to the most appropriate care.",
"ensures an accurate historical accounting of the patient's problems prior to entering the hospital."
]
},
{
"n": 14,
"stem": "Which of the following actions would you likely NOT perform at the scene of a fall before engaging in the care of a conscious patient?",
"opts": [
"Gathering dispatch information",
"Speaking with immediate family",
"Assessing the scene for safety",
"Noting the mechanism of injury"
]
},
{
"n": 15,
"stem": "During your initial assessment of a 20-year-old man with blunt chest trauma, you note that he is semiconscious with rapid, shallow breathing. You do not see any obvious bleeding and note that his pulse is rapid and irregular, and his skin is cool and moist. An appropriate action would be to",
"opts": [
"quickly logroll the patient and assess his back.",
"perform a detailed physical exam while at the scene.",
"insert an oral airway and apply supplemental oxygen.",
"apply a cardiac monitor to assess for dysrhythmias."
]
},
{
"n": 16,
"stem": "After gathering information from the patient, scene, and any bystanders, you must next",
"opts": [
"formulate a care plan based on the information.",
"determine which information is valid and which may be invalid.",
"synthesize the information to form a thought process.",
"determine the most likely cause of the patient's problem."
]
},
{
"n": 17,
"stem": "When you introduce yourself to your patient and ask why 1-1-2 was called, the patient looks at you, shakes your hand, and answers your questions appropriately. From these findings, you can gather that the patient",
"opts": [
"has a glasgow coma scale score of 15.",
"has not experienced a traumatic injury.",
"will likely not require medication therapy.",
"does not have a life-threatening condition."
]
},
{
"n": 18,
"stem": "Prior to submitting a patient care report to the receiving hospital, it is MOST important for",
"opts": [
"your partner to review the report to ensure accuracy.",
"the ems medical director to review the report briefly.",
"the paramedic who authored the report to review it carefully.",
"the quality assurance team to review the report for accuracy RESPONSE"
]
},
{
"n": 19,
"stem": "A young woman attempted to commit suicide by cutting her wrist. Bright red blood is spurting from the injury site. After applying direct pressure, you should",
"opts": [
"apply supplemental oxygen and keep her warm.",
"apply a pressure dressing and start a large-bore IV.",
"elevate her extremity above the level of the heart.",
"locate and apply digital pressure to the brachial artery."
]
},
{
"n": 20,
"stem": "Primary treatment in the prehospital setting for an abrasion involves",
"opts": [
"covering it lightly with a sterile dressing.",
"administering a narcotic analgesic.",
"applying an antibiotic ointment or cream.",
"thoroughly cleaning it to prevent infection."
]
},
{
"n": 21,
"stem": "You are the first unit to arrive at the scene of a small building collapse. As you exit the ambulance, you can see a man pinned under a large metal beam. You should",
"opts": [
"free the patient first and then assess him.",
"carefully access the patient and assess him.",
"contact medical control for further guidance.",
"immediately request a special rescue team."
]
},
{
"n": 22,
"stem": "You are transporting a conscious but confused 29-year-old man after he was electrocuted. The patient is on high-flow oxygen, has an IV line of normal saline in place, is on a cardiac monitor, and has his spine fully immobilized. During transport, it is especially important for you to",
"opts": [
"remain alert for lethal cardiac dysrhythmias and be prepared to defibrillate.",
"administer at least 2 liters of normal saline solution to prevent renal failure.",
"thoroughly assess and clean the entry and exit wounds to prevent an infection.",
"reassess his vital signs every 15 minutes and treat any fractures or dislocations."
]
},
{
"n": 23,
"stem": "Upon arriving at the scene of a woman with chest pain, you enter the residence and begin to assess the patient. The patient’s husband, who is angry because of your response time, is standing in the corner clenching his fists. You should",
"opts": [
"tell the man that his behavior will not be tolerated.",
"quickly scan the area for the quickest escape route.",
"allow the patient to try to calm her husband down.",
"return to the ambulance and leave the scene at once."
]
},
{
"n": 24,
"stem": "Which of the following injuries or conditions should be assigned the HIGHEST triage priority?",
"opts": [
"Full-thickness burns",
"Respiratory distress",
"Cardiopulmonary arrest",
"Multiple long bone fractures"
]
},
{
"n": 25,
"stem": "According to the START triage system, a nonbreathing patient should be triaged as immediate",
"opts": [
"if he or she is in need of immediate intubation. RESPONSE",
"if the airway is completely blocked by swelling.",
"if a manual airway maneuver restores breathing.",
"if he or she does not respond to two rescue breaths."
]
},
{
"n": 26,
"stem": "After a helicopter lands and continues to keep its rotor blades active, you should",
"opts": [
"assign a firefighter to post near the tail rotor to keep bystanders away.",
"approach the aircraft from the front and keep the pilot in view at all times.",
"slowly approach the left side of the aircraft while keeping your head down.",
"not approach the aircraft until the pilot or a crew member signals you to do so."
]
},
{
"n": 27,
"stem": "Which of the following interventions is especially important when caring for a patient with a tracheostomy tube?",
"opts": [
"Suctioning",
"Mask ventilation",
"Hyperventilation",
"Head positioning"
]
},
{
"n": 28,
"stem": "You receive a call to a residence for an “unknown injury.” Upon arrival at the scene, you are greeted at the door by a well-dressed man, who tells you that his 39-year-old wife fell down the stairs and is in the living room. As you are assessing the patient, you note multiple bruises to the left side of her face and an area of redness to her anterior neck. When her husband leaves the room for a brief period, she states, “Dorji’s really a good man, but he does have somewhat of a temper.” You should",
"opts": [
"apprise her husband of the statement that she made about him.",
"not allow her husband to leave the premises until you speak to him.",
"continue your assessment as your partner notifies law enforcement.",
"summon the husband back into the room to comfort his injured wife."
]
},
{
"n": 29,
"stem": "You respond to the residence of a 68-year-old man with terminal cancer. As you begin your initial assessment, the patient’s wife tells you that he has an out-of-hospital do not resuscitate order, and hands you a document that appears to be valid. The patient, who is clearly emaciated, is conscious but is in severe pain. Your MOST appropriate action should be to",
"opts": [
"advise the wife that the do not resuscitate order prohibits you from rendering any prehospital care.",
"recall that do not resuscitate orders are invalid in the prehospital setting and be prepared to provide full acls.",
"provide supportive care, administer narcotic analgesia as indicated, and transport the patient to the hospital.",
"accept the stipulations of the do not resuscitate order, obtain a signed refusal from the wife, and return to service."
]
},
{
"n": 30,
"stem": "Which of the following is NOT a component of the APGAR score?",
"opts": [
"Reflexes",
"Activity",
"Pulse rate",
"Appearance RESPONSE"
]
}
]"""
FIX = {
    6: {"opts": ["tell him that the oxygen is crucial in preventing him from experiencing cardiac arrest.", "respect the patient's wishes and ask him if he wants to be transported to the hospital.",
                 "contact medical control and request permission to treat without the patient's consent.", "recognize that patients with terminal illnesses do not have decision-making capacity."]},
    12: {"opts": ["it is highly unlikely that you will obtain a reliable medical history.", "your priority should be to transport the patient to a psychiatric facility.",
                  "you should speak to the patient as though he or she is younger in age.", "you may have to obtain the medical history from a family member."]},
    18: {"opts": ["your partner to review the report to ensure accuracy.", "the EMS medical director to review the report briefly.", "the paramedic who authored the report to review it carefully.", "the quality assurance team to review the report for accuracy."]},
    25: {"opts": ["if he or she is in need of immediate intubation.", "if the airway is completely blocked by swelling.", "if a manual airway maneuver restores breathing.", "if he or she does not respond to two rescue breaths."]},
}
KEY = {
    1: ("a", "The EMS chain starts with a citizen recognising the emergency and calling for help."), 2: ("b", "Paramedics often respond to non-emergency calls as public servants."),
    3: ("d", "Prioritise the condition needing the most urgent treatment."), 4: ("c", "A proportionately larger, heavier head makes head injuries more likely."),
    5: ("a", "First, do no harm."), 6: ("b", "A competent adult may refuse treatment; respect his wishes."),
    8: ("b", "Check for an existing nitroglycerin patch to avoid overdose (and check BP, PDE-5 inhibitor use)."),
    9: ("a", "O = obstruction of the tube: suction it."), 10: ("d", "Apnoea with a pulse: one breath over 1 second every 5-6 s (10-12/min)."),
    11: ("b", "Alternate suctioning (≤15 s) and assisted ventilation until the airway is secured."), 12: ("d", "History may come from family or carers."),
    13: ("a", "The record is permanent and may be used in legal proceedings."), 14: ("b", "Talking with family comes after scene safety and initial care."),
    15: ("c", "Airway and oxygen are the first priorities."), 17: ("a", "Eyes open spontaneously, oriented speech, obeys (handshake): GCS 15."),
    18: ("c", "The author must check the report carefully before submitting it."), 20: ("a", "Cover lightly with a sterile dressing."),
    22: ("a", "Electrical injury causes lethal arrhythmias: be ready to defibrillate."), 23: ("b", "Personal safety first: know your escape route."),
    24: ("b", "Respiratory distress is immediate; cardiac arrest in an MCI is expectant."), 25: ("c", "START: if repositioning the airway restores breathing, tag immediate."),
    26: ("d", "Approach only when the pilot or crew signals."), 27: ("a", "Tracheostomy tubes block with secretions: suction."),
    28: ("c", "Suspected domestic violence: continue care while your partner notifies police."),
    29: ("c", "DNR does not mean 'do not treat': give comfort care, analgesia and transport."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Before connecting an IV administration set to a patient, air must be removed from the tubing mainly to prevent", ["air embolism", "phlebitis", "infiltration", "fluid overload"], "a",
            "Flushing (priming) the line removes air that could cause an air embolism."),
    new_mcq(2, T, "In the patient assessment process, the primary (initial) assessment is done mainly to", ["identify and treat immediate life threats (ABCs)", "take a full medical history", "complete a head-to-toe exam", "decide the hospital bill"], "a",
            "The primary survey finds and treats life threats to airway, breathing and circulation."),
    new_mcq(3, T, "For life-threatening bleeding from a limb that is not controlled by direct pressure, current prehospital guidelines recommend", ["applying a tourniquet", "elevating the limb only", "applying ice", "giving oral fluids"], "a",
            "A tourniquet placed proximal to the wound is recommended when direct pressure fails."),
    new_mcq(4, T, "At a structural collapse with a trapped patient, the FIRST priority for the arriving EMS crew is", ["the safety of the crew and bystanders", "immediately crawling under the debris", "starting an IV line", "moving the debris by hand"], "a",
            "Scene safety comes first; call specialist rescue for entrapment in unstable structures."),
    new_mcq(5, T, "An APGAR score is normally recorded at", ["1 and 5 minutes after birth", "30 minutes after birth only", "24 hours after birth", "before delivery"], "a",
            "APGAR is scored at 1 and 5 minutes (repeated every 5 min if below 7)."),
    saq(1, T, """a) What is Triage? (1 mark)
b) Briefly write about the START Triage. (4 marks)""",
        [("a) Sorting patients by severity/ priority of need for treatment and transport when resources are limited", 1),
         ("b) START: walking wounded → green; not breathing after airway opened → black, breathes → red; RR >30 → red; radial pulse absent/ cap refill >2 s → red (control bleeding); cannot follow commands → red; otherwise yellow; 30-2-can do", 4)],
        """a) Triage is the process of sorting patients according to the severity of their condition and urgency of need for treatment and transport, so that limited resources do the most good for the most people.
b) START (Simple Triage and Rapid Treatment) takes under 60 seconds per patient: (1) all who can walk are moved to one area - GREEN (minor). (2) Breathing: if not breathing, open the airway - if still not breathing, BLACK (dead/ expectant); if breathing starts, RED (immediate). If respiratory rate is over 30/min, RED. (3) Perfusion: absent radial pulse or capillary refill over 2 seconds - RED (control bleeding). (4) Mental status: cannot follow simple commands - RED; otherwise YELLOW (delayed). Remember '30-2-can do'."""),
    saq(2, T, """a) What is SMRD? (1 mark)
b) What are the procedures and equipment required for SMRD? (4 marks)""",
        [("a) Spinal Motion Restriction Device(s) - restricting spinal movement in suspected spinal injury (spinal motion restriction)", 1),
         ("b) Equipment: cervical collar, long spine board/ scoop stretcher/ vacuum mattress, KED, head blocks, straps; procedure: manual in-line stabilisation, assess PMS, size and apply collar, log-roll/ scoop onto board, secure torso then head, reassess PMS, document", 4)],
        """a) SMRD refers to spinal motion restriction (devices): reducing movement of the spine in patients with suspected spinal injury, using equipment to keep the head, neck and body aligned.
b) Equipment: rigid cervical collar, head blocks, long spine board or scoop stretcher or vacuum mattress, Kendrick extrication device (KED) for seated patients, and straps. Procedure: maintain manual in-line stabilisation of the head; check pulse, motor and sensory function in all limbs; measure and apply a correctly sized collar; log-roll (with enough rescuers) or use a scoop to place the patient on the board/ mattress; secure the torso first, then legs, then head with blocks and tape; reassess pulse, motor and sensation; document and keep monitoring airway (be ready to log-roll if vomiting)."""),
    saq(3, T, """a) What are the basic airway adjuncts? (1 mark)
b) Mention their indication, contraindication and the procedure to insert. (4 marks)""",
        [("a) Oropharyngeal airway (OPA) and nasopharyngeal airway (NPA)", 1),
         ("b) OPA: indication unconscious without gag reflex; contraindication gag reflex/ conscious; insertion - size corner of mouth to earlobe, insert upside down and rotate 180° (adult) or with tongue depressor (child). NPA: indication semi-conscious with gag reflex, clenched teeth; contraindication suspected base-of-skull fracture/ severe facial trauma; insertion - size nostril to earlobe, lubricate, bevel to septum, gentle insertion", 4)],
        """a) The basic airway adjuncts are the oropharyngeal airway (OPA) and the nasopharyngeal airway (NPA).
b) OPA - indication: unconscious patient with no gag reflex who cannot keep the airway open; contraindication: conscious patient or intact gag reflex; insertion: choose size from the corner of the mouth to the earlobe (or angle of jaw), open the mouth, insert with the tip toward the roof of the mouth and rotate 180° as it reaches the back of the tongue (in children insert right way up using a tongue depressor), flange resting on the lips. NPA - indication: patient with altered consciousness who still has a gag reflex, or clenched jaw; contraindication: suspected base-of-skull fracture or severe mid-facial trauma, nasal obstruction; insertion: size from the nostril to the earlobe, lubricate with water-soluble gel, insert into the larger nostril with the bevel toward the septum, advance gently along the floor of the nose; reassess breathing after insertion."""),
    saq(4, T, """a) What is CPR? (1 mark)
b) Elaborate how a CPR is performed on a child. (4 marks)""",
        [("a) Cardiopulmonary resuscitation: chest compressions with rescue breaths to maintain circulation and oxygenation in cardiac arrest", 1),
         ("b) Child (1 yr-puberty): check response/ breathing/ pulse ≤10 s, call for help/ AED; compressions on lower half of sternum with one or two hands, depth about 5 cm (1/3 chest), rate 100-120/min, full recoil; 30:2 (single rescuer) or 15:2 (two rescuers); open airway head tilt-chin lift, breaths over 1 s with visible rise; AED with paediatric pads as soon as available", 4)],
        """a) CPR (cardiopulmonary resuscitation) is an emergency procedure of chest compressions combined with rescue breaths that keeps blood and oxygen flowing to the brain and heart in a person in cardiac arrest until defibrillation or advanced care is available.
b) Child (1 year to puberty): ensure scene safety; check responsiveness and breathing, and pulse for no more than 10 seconds; shout for help and send for an AED (if alone and the arrest was not witnessed, do 2 minutes of CPR before leaving to call). Start compressions: heel of one hand (or two hands for a larger child) on the lower half of the breastbone, depth about one-third of the chest (about 5 cm), rate 100-120 per minute, allowing full recoil and minimising interruptions. Ratio 30:2 for a single rescuer, 15:2 with two rescuers. Open the airway with head tilt-chin lift and give breaths over 1 second each, just enough to make the chest rise. Attach the AED with paediatric pads/ attenuator as soon as possible and follow its prompts; continue until help arrives or the child recovers."""),
]
B = [
    ("""Question 1: You are dispatched at 4:30 pm to attend a case of 32-year-old woman with POG of 38+3 weeks in labor pain. You're at the scene with your partner. As you approach near the patient and examine her you find that she is already in the crowning phase.
a) Based upon the scenario mentioned above, how do you approach the scene? (5 marks)
b) Briefly explain on the conduct of patient assessment on this woman. (5 marks)
c) How do you manage this patient? (10 marks)""", 20, "Clinical cases 20",
     [("a) Scene safety, standard precautions/ PPE (gloves, gown, eye protection), privacy, prepare OB kit and neonatal equipment, decide deliver on scene (crowning - imminent), request backup if needed", 5),
      ("b) History: gravida/ para, EDD, contractions, rupture of membranes/ colour of liquor, bleeding, antenatal problems, multiple pregnancy; vitals; inspect perineum for crowning/ presentation/ cord", 5),
      ("c) Delivery: position, support head with gentle pressure, check cord around neck, deliver shoulders and body, dry/ warm/ stimulate, clear airway if needed, APGAR at 1 and 5 min, clamp and cut cord, deliver placenta, uterine massage, check bleeding/ oxytocin per protocol, skin-to-skin and breastfeeding, transport and documentation", 10)],
     """a) Ensure scene safety and use standard precautions (gloves, gown, eye protection); introduce yourselves, ensure privacy, and quickly decide that with crowning birth is imminent, so delivery will take place on scene, not during transport. Prepare the obstetric kit, warm towels and neonatal resuscitation equipment (bag-mask, suction), and call for backup/ inform the hospital.
b) Quick focused history: number of pregnancies and deliveries, expected date, timing and frequency of contractions, rupture of membranes and colour of liquor (meconium), vaginal bleeding, problems in pregnancy (hypertension, twins, breech), urge to push; check vital signs; inspect the perineum for crowning, presenting part, visible cord or bleeding.
c) Position the mother semi-sitting or lying with knees bent; support the baby's head with gentle pressure to prevent explosive delivery and tearing; once the head is out, check for the cord around the neck and slip it over if loose (clamp and cut if tight); support the head as it rotates, guide down to deliver the anterior shoulder and up for the posterior shoulder; deliver the body, noting time of birth. Dry, warm and stimulate the baby, clear the airway only if needed, keep skin-to-skin, assess APGAR at 1 and 5 minutes and resuscitate if not breathing. Clamp and cut the cord after 1-3 minutes between two clamps. Deliver the placenta (do not pull the cord), check it is complete and keep it; massage the uterus, give oxytocin per protocol and control bleeding; check for tears; keep mother and baby warm, encourage breastfeeding, monitor vitals and transport both to hospital; document."""),
    ("""Question 2: Your unit is dispatched to attend to a motor vehicle collision on a well-traveled road. You are the EMRO in-charge. The dispatch time is 3:30 am and the temperature outside is 4 °C. The informer has stated that the collision didn't involve any other car. You are the first emergency unit to reach the scene. You observe that a passenger car had a head on collision with the safety walls near the road. You see a victim entrapped in the car, and there is a strong smell of petrol in the air.
a) What scene size-up considerations should you bear in mind as you approach the scene? (5 marks)
b) What actions should you take, based on scene size-up? (15 marks)""", 20, "Clinical cases 20",
     [("a) Scene safety (fuel leak/ fire risk, traffic, darkness, cold, unstable vehicle), PPE/ standard precautions, number of patients, mechanism of injury (head-on, high energy), resources needed (fire, police, rescue/ extrication)", 5),
      ("b) Park safely upwind/ uphill away from fuel, lights/ cones, no smoking/ ignition sources; call fire service, police, rescue; stabilise vehicle, switch off ignition/ battery; extinguisher ready", 6),
      ("b) Patient: gain safe access, manual c-spine stabilisation, primary survey ABCDE, oxygen, control bleeding, KED/ rapid extrication if fire risk, protect from cold (blankets, hypothermia), log-roll to board", 6), ("b) Transport to appropriate trauma facility, pre-alert hospital, reassess, document", 3)],
     """a) Scene safety - strong petrol smell means fire and explosion risk; traffic on a busy road in the dark; cold (4 °C) and possibly ice; unstable vehicle and broken glass. Standard precautions and PPE (gloves, reflective vest, helmet, eye protection). Number of patients (check all seats and around the car). Mechanism of injury - head-on collision with a wall is high-energy, so suspect serious head, chest, abdominal and spinal injuries. Additional resources needed - fire service (fuel leak and extrication), police (traffic), more ambulances if needed.
b) Park the ambulance at a safe distance upwind and uphill of the fuel, with lights on and cones/ warning triangles to protect the scene; no smoking or flames; request fire service, police and rescue immediately; keep a fire extinguisher ready; stabilise the vehicle (chocks), switch off the ignition and, if safe, disconnect the battery. Gain safe access to the patient (through a door or window), give manual in-line stabilisation of the head, perform a primary survey (airway, breathing, circulation, disability, exposure), give oxygen, control bleeding, and keep the patient warm with blankets (hypothermia risk). Because of the fire hazard, use rapid extrication with spinal precautions if the scene becomes unsafe; otherwise apply a cervical collar and KED and extricate with the fire service onto a long board. Perform a rapid trauma assessment, treat shock (IV access, fluids as per protocol), reassess vitals, pre-alert the receiving hospital and transport to the appropriate trauma centre, documenting everything."""),
    ("""Question 3: A case of a young man who has fallen from the tree has been reported to the emergency unit. Your team has been assigned to attend to this patient at Chaskar Gewog around 11:30 am. You and your team are informed that the victim fell from a height of approximately 10 feet while chopping tree leaves for fodder. The patient is having difficulty breathing and has a deep lacerated wound on his head with a GCS of 14/15. After you approach the scene and conducted physical examination, the following were your assessment: emphysema on the right side of the chest; deformed left foot; cut on the left side of the head; pain over the lower back; discolored abdominal region. Vitals: BP 80/40 mmHg, PR 140 beats/minute, RR 36 breaths/min, SpO2 84% on room air, pain score 8/10.
How do you manage this patient? (10 marks)""", 10, "Clinical case 10",
     [("Scene safety, PPE, manual c-spine stabilisation, primary survey ABCDE - recognise shock and respiratory compromise (pneumothorax/ possible tension, intra-abdominal haemorrhage)", 3),
      ("Airway/ breathing: high-flow oxygen via non-rebreather (15 L), assist ventilation if needed, check for tension pneumothorax - needle decompression per protocol, cover any open chest wound", 2), ("Circulation: control head bleeding with pressure dressing, two large-bore IVs, permissive hypotension fluids (target SBP ~90/ radial pulse), keep warm", 2),
      ("Spinal motion restriction (collar, board/ scoop), splint the deformed foot, analgesia per protocol, monitor GCS/ vitals every 5 min", 2), ("Rapid transport (load and go) to trauma centre/ hospital with surgery, pre-alert, document", 1)],
     "Ensure scene safety and PPE; this is a time-critical trauma patient (shock and hypoxia) - 'load and go'. Primary survey with manual in-line stabilisation of the cervical spine. Airway: open with jaw thrust, suction blood. Breathing: RR 36 and SpO2 84% with surgical emphysema on the right chest suggest rib fractures with pneumothorax (possibly tension) - give high-flow oxygen 15 L/min via non-rebreather mask, assist with bag-mask if needed, check for absent breath sounds, tracheal deviation and distended neck veins and perform needle decompression (2nd intercostal space mid-clavicular or 4th-5th intercostal space mid-axillary) if tension pneumothorax is present and permitted by protocol. Circulation: BP 80/40 and pulse 140 with abdominal discolouration indicate haemorrhagic shock from internal abdominal bleeding - control external bleeding from the head wound with a pressure dressing, insert two large-bore IV lines and give crystalloid in small boluses to a systolic of about 90 mmHg (permissive hypotension), keep warm. Disability: monitor GCS and pupils (head injury). Apply spinal motion restriction (collar, scoop/ board) for the back pain; splint the deformed left foot; give analgesia per protocol once BP allows. Rapid transport to the nearest hospital with surgical capability, pre-alert the team, reassess vitals every 5 minutes en route, and document."),
]
for i, (s, mk, top, kp, m) in enumerate(B):
    Q.append(dict(key=f"B{i + 1}", real=True, type="long_answer", marks=mk, topic=top, stem=s, key_points=kp, model=m))
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 4, "marks_each": 5, "answer_any": None},
    {"title": "Section B: Questions 1 and 2 (compulsory)", "type": "long_answer", "count": 2, "marks_each": 20, "answer_any": None, "topic": "clinical-cases-20"},
    {"title": "Section B: Question 3 (compulsory)", "type": "long_answer", "count": 1, "marks_each": 10, "answer_any": None, "topic": "clinical-case-10"},
]
