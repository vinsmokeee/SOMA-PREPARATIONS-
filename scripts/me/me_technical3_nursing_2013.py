"""ME Technical Paper III (Subject Specialisation Paper), Nursing, BCSE 2013 (exam held 14 October 2013) - real paper (PDF
sent by the founder). Re-laid to the 2025 Nursing layout (the latest, standard pattern: 30 MCQ x 1, 4 short answers x 5,
Case I or Case II x 50) and ADDED to the pattern. No figures in this paper.
Re-layout: Part II printed five short answers x 4 marks. Short answers 4 (purposes of skeletal traction and wound suture)
and 5 (four complications of immobility) are merged into one 5-mark short answer 4 (a) 1.5, b) 1.5, c) 2); short answer 1
(injection sites) is re-marked 2.5 + 2.5; short answer 2 (drip rate) 4 -> 5; short answer 3 (two drugs each for four
conditions) 1 x 4 -> 1.25 x 4. Short answer 2 prints the volumes in pints: the model answer takes 1 pint = 500 mL (the
usual IV bottle; a US pint is 473 mL, giving 16 drops/min instead of 17) - expert to check.
Case II is kept as printed (3/4/8/5/5/20/5 = 50). Case I: questions 1-5 repeat the live Nursing 2015 Case I (newly
diagnosed diabetes - glucose tests, HbA1c, lay explanation, type 1/2 differences, long-term complications, same patient
story with another name), so they are left out; the remaining questions 6, 7 and 8 (printed 5/2/20 = 27) are re-marked
10/4/36 = 50 and renumbered 1-3 (question 7 now also asks the drug group of each agent).
Repeats (already live; recorded as 2013 appearances, not loaded again and not padded):
- MCQ 25 (blind and deaf patient admitted to the ward - primary responsibility) = live Nursing 2021 MCQ 17 'A 56-year-old
  blind and deaf patient without an attendant ...', same question.
- Case I Q1-Q5 = live Nursing 2015 Case I Q1-Q5 (5 rows).
So Part I has 29 MCQs here (28 real + 1 new).
Similar topics kept (different questions): Case I Q3 (four nursing diagnoses with objectives, interventions and expected
outcomes - a care plan, 36 marks) beside the live 2015 Case I Q6 'List five nursing diagnoses'; Case I Q1 (culture and
diabetes management) beside the live 2015 Q7 (dietary recommendations); short answer 1 (how to locate the ventrogluteal
and deltoid sites) beside the live part 'Identify the sites of intradermal and intramuscular injections'; short answer 2
(drip rate) beside the live MCQ with other volumes; MCQ 26 (COPD discharge - cough after bronchodilator) beside the live
COPD discharge MCQ on preventing progression.
Replaced by a new MCQ (marked new): 7 (poor eater, 4-year-old: 'allow the child to feed herself' and 'specially designed
dishes' are both given as the answer in question banks; no single key could be confirmed on the web).
Small fixes to the printed wording: MCQ 4 'responsible for caring 13 years old male child' -> 'caring for a 13-year-old
boy'; MCQ 14 'Haemocrit' -> 'Haematocrit'; MCQ 19 'volkman's' -> 'Volkmann's', option d 'Numb' -> 'Numbness'; MCQ 21
'Sniffing morning air' -> 'Sniffing the morning air'; MCQ 22 'Increasing' -> 'Increase'; MCQ 27 'admitted to in the
pediatric ward due to' -> 'admitted to the paediatric ward for'; MCQ 29 'Hemophilus influenza type B' -> 'Haemophilus
influenzae type B (Hib) vaccine'; Case I 'Mr Karma is 61 year old man' and similar grammar; Case II '50x103/mm3' ->
'50 x 10^3/mm3'.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Nursing): BCSE 2013, batch 1"
GROUP_TAG = "nurse2013"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "nursing"
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Nursing"
ADDS_TO_PAPER = True

MCQ = r"""[
{
"n": 1,
"stem": "A client’s burn wounds are being cleaned twice a day in a hydrotherapy tub. Which of the following interventions should be included in the plan of care before a hydrotherapy treatment is initiated?",
"opts": [
"Limit food and fluids 45 minutes before therapy to prevent nausea and vomiting.",
"Increase the intravenous flow rate to offset fluids lost through the therapy.",
"Apply a topical antibiotic cream to burns to prevent infection.",
"Administer pain medication 30 minutes before therapy to help manage pain."
]
},
{
"n": 2,
"stem": "The nurse may be able to minimise the client’s discomfort during parenteral medication in the following ways EXCEPT:",
"opts": [
"Positioning the client as comfortable as possible",
"Diverting the client’s attention from the procedure through conversation",
"Injecting the medication as fast as possible",
"Selecting proper injection site."
]
},
{
"n": 3,
"stem": "The partial or total separation of a wound is called:",
"opts": [
"Fistula",
"Evisceration",
"Dehiscence",
"Decubitus ulcer"
]
},
{
"n": 4,
"stem": "You are a paediatric nurse caring for a 13-year-old boy. His mother states: “I think my son is sexually interested in girls”. Which is the most appropriate response?",
"opts": [
"I will talk to the doctor about it",
"Has this been going on for a while?",
"How do you know this?",
"Teenagers often show signs of sexual interest in girls"
]
},
{
"n": 5,
"stem": "When assessing a dark skinned client for cyanosis, the nurse should examine:",
"opts": [
"A client’s retina",
"A client’s nail bed",
"A client’s oral mucous membrane",
"A client’s palm"
]
},
{
"n": 6,
"stem": "Older adults with known cardiovascular disease must balance which of the following measures for optimum health?",
"opts": [
"Diet, exercise, and medication.",
"Stress, hypertension, and pain.",
"Mental health, diet, and stress.",
"Social events, diet, and smoking."
]
},
{
"n": 7,
"stem": "Tshomo, a mother of a 4-year-old child tells the nurse that her child is a very poor eater. What’s the nurse’s best recommendation for helping the mother increase her child’s nutritional intake?",
"opts": [
"Allow the child to feed herself",
"Use specially designed dishes for children – for example, a plate with the child’s favorite cartoon character",
"Only serve the child’s favorite foods",
"Allow the child to eat at a small table and chair by herself"
]
},
{
"n": 8,
"stem": "The time taken by a medicine to produce a therapeutic response is called:",
"opts": [
"Duration",
"Peak",
"Onset",
"Plateau"
]
},
{
"n": 9,
"stem": "An adolescent who sustained a tibia fracture in a motor vehicle accident has a cast. What should the nurse do to help relieve the itching?",
"opts": [
"Apply cool air under the cast with a blow-dryer",
"Use sterile applicators to scratch the itch",
"Apply cool water under the cast",
"Apply hydrocortisone cream under the cast using sterile applicator."
]
},
{
"n": 10,
"stem": "Which of the following nursing diagnostic statements is NOT correct?",
"opts": [
"Ineffective airway clearance related to obesity",
"Impaired skin integrity related to altered circulation",
"Self esteem disturbance related to low self esteem",
"Ineffective individual coping related to fear about unknown prognosis"
]
},
{
"n": 11,
"stem": "Measurement of vital signs is very important as it provides data to determine the patient’s",
"opts": [
"State of health",
"Response to medical therapy",
"Response to nursing therapy",
"All of the above"
]
},
{
"n": 12,
"stem": "The process of wound healing for a caesarean wound is:",
"opts": [
"Healing by primary intention",
"Healing by secondary intention",
"Healing by tertiary intention",
"None of the above"
]
},
{
"n": 13,
"stem": "Which of the following are the parts of a needle?",
"opts": [
"Hub, barrel, bevel",
"Bevel, plunger, shaft",
"Shaft, bevel, hub",
"None of the above"
]
},
{
"n": 14,
"stem": "The nurse receives the pre-operative blood reports for a client who is scheduled to undergo surgery. Which of the following laboratory findings should you report to the surgeon?",
"opts": [
"Haematocrit is 44%",
"Haemoglobin is 12.2 g/dl",
"BUN is 15 mg/dl",
"Creatinine is 2.6 mg/dl"
]
},
{
"n": 15,
"stem": "All of the following are the complications associated with immobility EXCEPT",
"opts": [
"Hypostatic pneumonia",
"Muscle atrophy",
"Osteoporosis",
"Empyema"
]
},
{
"n": 16,
"stem": "We should complete transfusion of whole blood within four hours to prevent",
"opts": [
"Haemolytic jaundice",
"Thrombophlebitis",
"Pyrogenic reaction",
"Extravasation of blood."
]
},
{
"n": 17,
"stem": "If a patient has a seizure, you will need to do all of the following EXCEPT",
"opts": [
"Help him lie down immediately",
"Loosen the clothing around his neck and abdomen",
"Force the patient’s mouth open during the seizure",
"Clear away the objects close to him"
]
},
{
"n": 18,
"stem": "Which of the following interventions is most appropriate to prevent bed sores in a bedridden elderly patient?",
"opts": [
"Slide or lift the patient when turning him",
"Apply lotion after bathing him and vigorously massage his skin",
"Turn or reposition him at least every 1-2 hourly",
"Make wrinkle free bed"
]
},
{
"n": 19,
"stem": "The signs and symptoms associated with Volkmann’s contracture are",
"opts": [
"Prolonged nausea, vomiting, and abdominal pain",
"Foot drop, wrist drop, stiff joint",
"Absence of finger and toe movement, absence of pulse",
"Numbness, persistent pain, motor paralysis"
]
},
{
"n": 20,
"stem": "Kegel exercises are done to strengthen the",
"opts": [
"Muscles of bladder",
"Muscles of perineum",
"Muscles of abdomen",
"Muscles of uterus"
]
},
{
"n": 21,
"stem": "“Sniffing the morning air” is the phrase which describes the appropriate position of a patient’s neck during the insertion of",
"opts": [
"Nasogastric tube",
"Tracheostomy tube",
"Endotracheal tube",
"Orogastric tube"
]
},
{
"n": 22,
"stem": "In the early postoperative period, the nurse notes a bright red, soaked dressing on the client’s surgical wound. What should the nurse do FIRST in response to this observation?",
"opts": [
"Ignore it because drainage is normal",
"Increase the IV flow rate",
"Take the client’s vital signs",
"Change the dressing"
]
},
{
"n": 23,
"stem": "You have just started the evening shift in the surgical ward. Which of the following patients should you check (attend to) first?",
"opts": [
"A 75 year old man who is scheduled for open cholecystectomy in 12 hours",
"A 34 year old man who is complaining of low back pain following back surgery and has an onset of urinary incontinence in the last hour",
"A 21 year old male who had amputation of his lower extremity yesterday, complaining of pain.",
"A 27 year old female who has received 2 units of RBC via transfusion half an hour ago."
]
},
{
"n": 24,
"stem": "A 68-year-old woman is diagnosed with thrombocytopenia due to acute lymphocytic leukemia. She is admitted to the hospital for treatment. The nurse should assign the patient",
"opts": [
"To a private room so she will not infect other patients and health care workers.",
"To a private room so she will not be infected by other patients and health care workers.",
"To a semiprivate room so she will have stimulation during her hospitalization.",
"To a semiprivate room so she will have the opportunity to express her feelings about her illness."
]
},
{
"n": 25,
"stem": "A fifty-year-old blind and deaf patient has been admitted to your ward (ENT ward). As a staff nurse your primary responsibility for this patient is?",
"opts": [
"Let others know about the patient's deficits",
"Communicate with your supervisor your concerns about the patient's deficits.",
"Continuously update the patient on the social environment.",
"Provide a secure environment for the patient."
]
},
{
"n": 26,
"stem": "A patient is getting discharged from the medical ward. The patient has a history of severe COPD. The patient is primarily concerned about his ability to breathe easily. Which of the following would be the best instruction for this patient?",
"opts": [
"Deep breathing techniques to increase O2 levels.",
"Cough regularly and deeply to clear airway passages.",
"Cough following bronchodilator utilization",
"Decrease CO2 levels by increasing oxygen intake during meals."
]
},
{
"n": 27,
"stem": "A 5-year-old boy has been admitted to the paediatric ward for abdominal surgery. When do discharge teaching and planning begin for him?",
"opts": [
"Following surgery.",
"Upon admission",
"Within 48 hours of discharge",
"Preoperative discussion"
]
},
{
"n": 28,
"stem": "Which of the following roles of the nurse in research is least appropriate for the beginning researcher?",
"opts": [
"Principal investigator",
"Evaluator of the research findings",
"User of research findings",
"Participant in studies"
]
},
{
"n": 29,
"stem": "Which one of the following is NOT an active immunising agent?",
"opts": [
"Haemophilus influenzae type B (Hib) vaccine",
"Varicella vaccine",
"MMR (measles, mumps, rubella)",
"Hepatitis B immune globulin"
]
},
{
"n": 30,
"stem": "The nurse teaches a group of mothers of toddlers how to prevent accidental poisoning. Which of the following suggestions should the nurse give regarding medications?",
"opts": [
"Lock all medications in a cabinet.",
"Child proof all the caps to medication bottles.",
"Store medications on the highest shelf in a cupboard.",
"Place medications in different containers."
]
}
]"""

KEY = {
    1: ("d", "Hydrotherapy wound cleaning is very painful: give analgesia about 30 minutes before so it acts during the procedure."),
    2: ("c", "Injecting slowly (about 10 seconds per mL) reduces pain; injecting fast increases tissue pressure and discomfort."),
    3: ("c", "Dehiscence is partial or total separation of wound layers; evisceration is protrusion of organs through the open wound."),
    4: ("d", "Interest in the opposite sex is a normal part of early adolescence; the nurse reassures the mother with this information."),
    5: ("c", "In dark-skinned clients cyanosis is best seen in the oral mucous membranes (and conjunctivae)."),
    6: ("a", "Diet, exercise and prescribed medication together control cardiovascular risk factors in older adults."),
    8: ("c", "Onset of action is the time from giving a drug to the start of its therapeutic effect."),
    9: ("a", "Cool air from a hair dryer on a cool setting relieves itching; never put objects, water or creams inside a cast."),
    10: ("c", "The problem and its cause say the same thing (low self-esteem related to low self-esteem), so the statement is incorrect."),
    11: ("d", "Vital signs show the state of health and the response to both medical and nursing care."),
    12: ("a", "A clean surgical incision closed with sutures, like a caesarean wound, heals by primary intention."),
    13: ("c", "A needle has a hub, a shaft and a bevel; the barrel and plunger are parts of the syringe."),
    14: ("d", "Normal creatinine is about 0.6-1.2 mg/dl; 2.6 mg/dl shows impaired kidney function and must be reported."),
    15: ("d", "Empyema (pus in the pleural space) is an infection, not a direct complication of immobility."),
    16: ("c", "Blood left at room temperature for more than 4 hours allows bacterial growth, causing pyrogenic (febrile/septic) reactions."),
    17: ("c", "Never force the mouth open or put anything in it during a seizure: it can injure teeth and soft tissues."),
    18: ("c", "Regular turning at least every 2 hours relieves pressure, the main cause of bed sores; vigorous massage and sliding damage skin."),
    19: ("d", "Volkmann's ischaemic contracture follows forearm compartment ischaemia: numbness, severe persistent pain and motor paralysis."),
    20: ("b", "Kegel exercises strengthen the pelvic floor (perineal) muscles."),
    21: ("c", "The sniffing position (neck flexed, head extended) aligns the airway axes for endotracheal intubation."),
    22: ("c", "Bright red soaked dressing suggests haemorrhage: first assess vital signs for shock, then reinforce the dressing and report."),
    23: ("b", "New urinary incontinence after back surgery may mean spinal cord or cauda equina compression - an emergency."),
    24: ("b", "Leukaemia and its treatment make her immunocompromised: a private room protects her from infection (protective isolation)."),
    26: ("c", "Coughing after using a bronchodilator clears secretions best because the airways are open."),
    27: ("b", "Discharge planning begins on admission."),
    28: ("a", "A beginning researcher is not prepared to lead a study as principal investigator."),
    29: ("d", "Hepatitis B immune globulin gives ready-made antibodies (passive immunity); the others are vaccines (active immunity)."),
    30: ("a", "Locking all medicines in a cabinet is the safest; child-resistant caps and high shelves are not child-proof."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "The mother of a 3-year-old says her child is a fussy eater who refuses new vegetables. What is the nurse's best advice?",
            ["Insist that the child finishes everything on the plate before leaving the table", "Offer the new food often in small amounts next to foods the child likes, without pressure", "Give milk or juice freely between meals so the child does not go hungry", "Promise sweets as a reward for eating the vegetables"], "b",
            "Young children often need many tastes before accepting a new food; repeated, pressure-free offers work best. Drinks between meals spoil appetite and food rewards create poor habits."),
    saq(1, T, """Explain how you will locate the correct site for giving an intramuscular injection in each of the following muscles.
a) Ventrogluteal muscle (2.5 marks)
b) Deltoid muscle (2.5 marks)""",
        [("a) Patient lying on side (or supine/ prone); heel of the opposite hand on the greater trochanter (right hand for left hip), index finger on the anterior superior iliac spine, middle finger spread along the iliac crest", 1.5), ("a) Inject in the centre of the V (triangle) formed between the index and middle fingers, into gluteus medius/ minimus, needle at 90°", 1),
        ("b) Expose the whole upper arm; locate the acromion process; site is in the centre of the triangle 2.5-5 cm (2-3 finger breadths) below the acromion, above the axilla level", 1.5), ("b) Avoid the radial and brachial nerves/ artery (lower and posterior arm); small volume only (up to 1 mL); needle at 90°", 1)],
        """a) Ventrogluteal site: position the patient on the side (or supine) with the knee slightly bent to relax the muscle. Place the heel of your hand on the greater trochanter of the femur (use the left hand on the patient's right hip and the right hand on the left hip), point the index finger to the anterior superior iliac spine and spread the middle finger back along the iliac crest. The injection is given into the centre of the V-shaped triangle between the index and middle fingers (gluteus medius and minimus), with the needle at 90°. This site is free of major nerves and vessels and is preferred for adults and children.
b) Deltoid site: expose the whole upper arm (remove the sleeve) with the arm relaxed at the side. Find the lower edge of the acromion process; the site is in the centre of an inverted triangle whose base is 2-3 finger breadths (2.5-5 cm) below the acromion and whose apex is level with the axilla. Inject at 90° into the thickest part of the muscle, keeping well above and lateral to the lower arm to avoid the radial and brachial nerves and the brachial artery. Only small volumes (up to about 1 mL, e.g. vaccines) are given here."""),
    saq(2, T, "Pema is admitted to the maternity ward with hyperemesis gravidarum. She cannot take anything by mouth, so the physician orders 2 pints of 5% dextrose in water, 2 pints of dextrose normal saline (DNS) and 1 pint of 10% dextrose in water over 48 hours. Calculate the IV infusion rate in drops per minute (drip factor 20 drops/mL; take 1 pint as one 500 mL bottle).",
        [("Total volume: 2 + 2 + 1 = 5 pints x 500 mL = 2500 mL", 1), ("Time in minutes: 48 x 60 = 2880 min (or 52 mL/hour)", 1), ("Formula: drops/min = volume (mL) x drop factor / time (min)", 1), ("= 2500 x 20 / 2880 = 50 000 / 2880 = 17.4", 1), ("Answer about 17 drops per minute (with units; 16 drops/min if a 473 mL pint is used)", 1)],
        """Total volume = 2 pints (5% DW) + 2 pints (DNS) + 1 pint (10% DW) = 5 pints = 5 x 500 mL = 2500 mL.
Time = 48 hours = 48 x 60 = 2880 minutes (hourly rate 2500 / 48 = about 52 mL/hour).
Drops per minute = total volume (mL) x drop factor (drops/mL) / time (minutes) = 2500 x 20 / 2880 = 50 000 / 2880 = 17.4.
So the infusion should run at about 17 drops per minute. (If a US pint of 473 mL is used, 2365 x 20 / 2880 = 16.4, about 16 drops per minute.) The bottles are given one after another as ordered, and the rate is checked regularly."""),
    saq(3, T, """Write down the names of two drugs each that are used to treat the following conditions.
a) Hypotension (1.25 marks)
b) Malaria (1.25 marks)
c) HIV/AIDS (1.25 marks)
d) Constipation (1.25 marks)""",
        [("a) Two of: dopamine, noradrenaline (norepinephrine), adrenaline (epinephrine), ephedrine, phenylephrine, dobutamine, midodrine", 1.25), ("b) Two of: artemether-lumefantrine, artesunate, chloroquine, primaquine, quinine, mefloquine", 1.25), ("c) Two antiretrovirals: tenofovir, lamivudine, dolutegravir, efavirenz, zidovudine, nevirapine", 1.25), ("d) Two of: lactulose, bisacodyl, senna, liquid paraffin, ispaghula (psyllium), polyethylene glycol, glycerine suppository", 1.25)],
        """a) Hypotension: dopamine and noradrenaline (norepinephrine) - also adrenaline, ephedrine, phenylephrine or midodrine.
b) Malaria: artemether-lumefantrine and chloroquine - also artesunate, primaquine (radical cure of P. vivax) and quinine.
c) HIV/AIDS: tenofovir and lamivudine (with dolutegravir, the usual first-line combination) - also efavirenz, zidovudine.
d) Constipation: lactulose and bisacodyl - also senna, liquid paraffin, ispaghula husk or polyethylene glycol."""),
    saq(4, T, """Answer the following questions on immobility and surgical care.
a) Write down two purposes of skeletal traction. (1.5 marks)
b) Write down two purposes of suturing a wound. (1.5 marks)
c) List four complications associated with immobility. (2 marks)""",
        [("a) Two purposes: reduce and keep alignment of a fracture/ dislocation, immobilise and rest the part, relieve muscle spasm and pain, prevent/ correct deformity and contracture, allow healing before surgery", 1.5), ("b) Two purposes: bring wound edges together for healing by primary intention, stop bleeding (haemostasis), prevent infection, reduce scarring, restore function/ appearance", 1.5), ("c) Four complications (0.5 each): pressure sores, hypostatic pneumonia/ atelectasis, DVT/ embolism, muscle atrophy, contractures, osteoporosis, constipation, urinary stasis/ infection/ stones, orthostatic hypotension, depression", 2)],
        """a) Skeletal traction (a pull applied through a pin or wire in the bone): 1. to reduce a fracture or dislocation and keep the bone ends in correct alignment (e.g. femoral shaft fracture); 2. to immobilise and rest the part, relieving muscle spasm and pain - also to prevent or correct deformities and contractures.
b) Suturing a wound: 1. to bring and hold the wound edges together so that it heals by primary intention with less scarring; 2. to control bleeding (haemostasis) - also to reduce the risk of infection and restore function and appearance.
c) Any four: pressure sores; hypostatic pneumonia and atelectasis; deep vein thrombosis and pulmonary embolism; muscle atrophy and weakness; joint contractures; osteoporosis; constipation; urinary stasis, infection and renal stones; orthostatic hypotension; depression and loss of independence."""),
]
C1 = """Case I: Newly diagnosed diabetes
Patient's profile: Mr Karma is a 61-year-old man who comes to the emergency department with his wife Pema. He complains of nausea and vomiting for two days and confusion. His blood sugar level is 700 mg/dL. Regular insulin is prescribed and he is admitted for further evaluation.
Scenario: Mr Karma is newly diagnosed with diabetes. His haemoglobin A1c is 10.3%. He is slightly overweight: he is 5 feet 8 inches tall and weighs 79 kg. He reports no regular exercise. He does not follow a special diet at home. He says, "I eat whatever my wife cooks for me. She is a very good cook." For the past few months Mrs Pema has noticed that her husband is very thirsty and goes to the toilet "a hundred times a day". She says the condition seems to be getting worse and worse."""
C2 = """Case II: Leukaemia on chemotherapy
Patient's profile: Lhamo is a 13-year-old girl with leukaemia. She lives at home with her parents and younger siblings. She has been receiving chemotherapy for the past three months. She has a central venous access device that is cared for by her parents and herself. She has missed school many times because of hospital admissions, chemotherapy and its effects. She has alopecia and has been admitted before with a line infection, stomatitis and bleeding needing platelet transfusion. She refuses to meet her friends, although she speaks with them on the phone; she tells them she is prone to infection and does not want to risk exposure and be admitted again.
Scenario: Lhamo is now admitted to the paediatric ward with a temperature of 39 °C that has not responded to the paracetamol prescribed since yesterday. On admission her lungs are clear and heart sounds normal; she has alopecia and white patches in her mouth. Laboratory results: Hb 9 g/dL; haematocrit 25%; platelets 50 x 10^3/mm3; white blood cell count 2000/mm3."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("nurse2013", 1, T, C1, items=[
    it("1. Discuss how culture may influence Mr Karma's diabetes management in terms of choice of food, diet and exercise.", 10,
       [("Food and diet: traditional diet high in white rice (large portions), butter/ fat (suja, fatty pork/ beef), salty ezay/ cheese dishes, sweet tea, alcohol (ara) at social/ religious events; wife cooks for the family - she must be included", 4), ("Social and religious occasions (festivals, tshechus, offerings, hospitality - refusing food impolite), fasting/ vegetarian days, beliefs about illness, traditional medicine/ rituals, gender roles in cooking", 3), ("Exercise: farming/ walking culture vs sedentary urban life, limited culture of planned exercise, use of archery, walking, circumambulation (kora), prostrations as acceptable activity; nurse adapts advice to culture rather than forbidding foods", 3)],
       "Culture shapes what, how much and when Mr Karma eats and how active he is. Food: the Bhutanese diet is based on large servings of white rice, often three times a day, with dishes cooked with cheese, butter and oil (ema datshi, kewa datshi), fatty meat (pork, beef), salty ezay, butter tea (suja) and sweet milk tea; ara and beer are part of hospitality. He eats what his wife cooks, so family cooking habits decide his diet and his wife must be part of the teaching. Social and religious life: festivals (tshechu, Losar), rituals and family gatherings involve rich food and alcohol, and refusing food offered by hosts can be seen as impolite; there may be days of fasting or vegetarian meals, which affect insulin timing. Beliefs about illness (karma, spirits) may lead him to rely on lamas, rituals or traditional medicine and to miss treatment. Exercise: older people may see farm work as enough activity and planned exercise as unusual; in towns life is more sedentary. The nurse should respect these beliefs, use local foods to plan meals (smaller rice portions, red rice, more vegetables and dal, less butter and cheese, tea without sugar), plan for festivals rather than forbid foods, and suggest culturally accepted activities such as daily walking, kora around a temple, prostrations or archery."),
    it("2. Name at least two hypoglycaemic agents, besides insulin, used to control diabetes, and give the drug group of each.", 4,
       [("Two agents named (1 each): metformin, glibenclamide/ gliclazide/ glimepiride, pioglitazone, sitagliptin, dapagliflozin/ empagliflozin, acarbose", 2), ("Correct group for each (1 each): biguanide, sulphonylurea, thiazolidinedione, DPP-4 inhibitor, SGLT2 inhibitor, alpha-glucosidase inhibitor", 2)],
       "1. Metformin - a biguanide (reduces glucose production by the liver and improves insulin sensitivity; first-line in type 2 diabetes). 2. Glibenclamide or gliclazide - sulphonylureas (stimulate insulin release from the pancreas; risk of hypoglycaemia). Others: pioglitazone (thiazolidinedione), sitagliptin (DPP-4 inhibitor), empagliflozin or dapagliflozin (SGLT2 inhibitors), acarbose (alpha-glucosidase inhibitor), and injectable GLP-1 agonists such as liraglutide."),
    it("3. Write four nursing diagnoses applicable to Mr Karma in his current condition, in order of priority, with the nursing objective, nursing interventions and expected outcome for each.", 36,
       [("Diagnosis 1: risk for/ deficient fluid volume related to osmotic diuresis (glucose 700 mg/dL), vomiting, as evidenced by polyuria, thirst, nausea; objective, interventions (IV fluids, I/O, vitals, electrolytes/ potassium, insulin infusion and hourly glucose) and outcome (stable vitals, urine output > 30 mL/h, glucose falling safely)", 9), ("Diagnosis 2: unstable blood glucose/ risk for injury related to hyperglycaemia and insulin therapy (risk of hypoglycaemia, confusion); objective, interventions (glucose monitoring, insulin as ordered, signs of hypo/ hyperglycaemia, safety/ fall precautions, neuro checks), outcome", 9), ("Diagnosis 3: acute confusion/ risk for injury related to hyperosmolar state; or imbalanced nutrition: more than body requirements / nausea and vomiting; objective, interventions, outcome", 9), ("Diagnosis 4: deficient knowledge related to new diagnosis of diabetes (diet, exercise, medicines, monitoring, foot care) and/ or risk for ineffective health management; objective, teaching interventions with wife, outcome (demonstrates glucose testing, explains diet/ hypo management)", 9)],
       """1. Deficient fluid volume related to osmotic diuresis from severe hyperglycaemia (700 mg/dL) and vomiting, as evidenced by polyuria, excessive thirst and nausea.
Objective: to restore fluid and electrolyte balance within 24 hours. Interventions: give IV fluids (normal saline) as prescribed; keep an intake and output chart and hourly urine output (catheter if needed); check vital signs, skin turgor and mucous membranes; monitor electrolytes, especially potassium, as insulin moves potassium into cells; give antiemetics as ordered. Expected outcome: stable BP and pulse, urine output above 30 mL/hour, moist mucous membranes and normal electrolytes.
2. Unstable blood glucose level (risk of hypoglycaemia during treatment) related to new diabetes and insulin therapy.
Objective: to bring blood glucose down gradually to the target range without hypoglycaemia. Interventions: give regular insulin as prescribed (often by infusion); check capillary glucose every hour at first; watch for signs of hypoglycaemia (sweating, tremor, confusion) and give glucose if below 70 mg/dL; when glucose falls to about 250 mg/dL change to dextrose-containing fluids as ordered; check ketones and HbA1c results. Expected outcome: glucose falls steadily (about 50-75 mg/dL per hour) to 140-180 mg/dL with no hypoglycaemia.
3. Risk for injury (acute confusion) related to hyperosmolar hyperglycaemic state and altered level of consciousness.
Objective: the patient stays free from injury and his confusion clears as glucose and fluids are corrected. Interventions: assess level of consciousness, orientation and GCS regularly; keep the bed low with side rails, call bell in reach and wife at the bedside; reorient him calmly; assist with walking to the toilet; report worsening confusion or seizures. Expected outcome: no falls or injury; oriented to time, place and person within 24-48 hours.
4. Deficient knowledge related to the new diagnosis of diabetes and its management, as evidenced by no diet control or exercise and his statement that he eats whatever his wife cooks.
Objective: by discharge Mr Karma and his wife will explain and show how to manage diabetes at home. Interventions: assess their understanding and readiness to learn; teach both of them in simple Dzongkha or their language - what diabetes is, healthy meal planning with local foods (plate method, smaller rice portions, less butter, oil and sugar), regular exercise such as a 30-minute daily walk, medicines and insulin technique if prescribed, glucose self-monitoring, signs and first aid of hypoglycaemia and hyperglycaemia, foot care, and follow-up; give written or picture materials; use teach-back. Expected outcome: they correctly describe a day's meals, demonstrate glucose testing and say what to do for hypoglycaemia; he agrees to attend the diabetes clinic. (Imbalanced nutrition - more than body requirements, related to high intake and inactivity, is another accepted diagnosis.)"""),
])
Q += case("nurse2013", 2, T, C2, items=[
    it("1. Discuss the significance of Lhamo's laboratory findings.", 3,
       [("Hb 9 g/dL and haematocrit 25% low - anaemia from bone marrow suppression (chemotherapy, leukaemia): fatigue, breathlessness, may need transfusion", 1), ("Platelets 50 x 10^3/mm3 low - thrombocytopenia, risk of bleeding (bleeding precautions)", 1), ("WBC 2000/mm3 low - leucopenia/ neutropenia, high infection risk; with fever 39 °C = febrile neutropenia, an emergency", 1)],
       "All three cell lines are low (pancytopenia) because chemotherapy and leukaemia suppress the bone marrow. Hb 9 g/dL and haematocrit 25% (normal about 12-16 g/dL and 36-46%) show anaemia: fatigue, pallor, breathlessness; she may need packed red cells. Platelets 50 x 10^3/mm3 (normal 150-400 x 10^3) is thrombocytopenia: risk of bleeding from gums, nose and skin, so bleeding precautions are needed (no IM injections, soft toothbrush). WBC 2000/mm3 (normal 4000-11 000) is leucopenia, probably with neutropenia: she cannot fight infection, and with a fever of 39 °C this is febrile neutropenia - a medical emergency needing cultures and IV antibiotics at once."),
    it("2. Lhamo is diagnosed with a central venous access device line infection. Discuss how these infections occur and how they can be prevented.", 4,
       [("How they occur: organisms from skin at the insertion site migrate along the catheter; contaminated hub/ connectors during handling (parents, staff); contaminated infusions; spread from other infection; risk higher with neutropenia, long dwell time", 2), ("Prevention: hand hygiene and aseptic non-touch technique, sterile dressing (chlorhexidine), scrub the hub before access, minimise line access, regular flushing, change dressings/ sets as per policy, teach family, daily review, remove when not needed", 2)],
       "How they occur: bacteria (often skin organisms such as Staphylococcus) from the skin at the insertion site travel along the outside of the catheter, or enter the inside through a contaminated hub, cap or connector each time the line is opened for flushing, infusions or blood sampling; less often through contaminated fluids or from infection elsewhere in the blood. Lhamo's low white cell count and long-term line, cared for at home, increase the risk. Prevention: careful hand hygiene and aseptic non-touch technique whenever the line is handled; clean the skin with chlorhexidine and keep a sterile, dry, intact transparent dressing changed as per policy; scrub the hub (needleless connector) for at least 15 seconds with alcohol or chlorhexidine before each access; keep access to a minimum and use closed systems; flush as per protocol and change administration sets on time; check the site daily for redness, swelling, discharge and fever; teach Lhamo and her parents these steps and when to report; and remove the line when it is no longer needed."),
    it("3. What are the common complications of chemotherapy? Mention at least four and the nursing interventions (care) for each of them.", 8,
       [("Four complications named with nursing care (2 each): bone marrow suppression - infection (neutropenic precautions, hand hygiene, fever monitoring, no raw food), bleeding (platelet precautions, soft brush, no IM, watch bleeding), anaemia (rest, transfusion); nausea and vomiting (antiemetics before chemo, small bland meals, fluids); stomatitis/ mucositis (oral care, saline rinses, soft food, analgesia); alopecia (prepare, scarf/ cap, body-image support); fatigue; diarrhoea/ constipation; nephrotoxicity/ tumour lysis (fluids, I/O); extravasation; infertility, psychological effects", 8)],
       """1. Bone marrow suppression - infection (neutropenia): protective isolation, strict hand hygiene, avoid sick visitors, well-cooked food and safe water, check temperature 4-hourly and report fever at once; bleeding (thrombocytopenia): soft toothbrush, no IM injections or rectal temperatures, pressure on puncture sites, watch for bruising, nosebleeds and blood in urine or stools, platelet transfusion as ordered; anaemia: rest periods, iron-rich diet, red cell transfusion as ordered.
2. Nausea and vomiting: give antiemetics before and after chemotherapy, small frequent bland meals, cold foods, avoid strong smells, oral fluids, monitor intake-output and weight.
3. Stomatitis (mucositis): oral assessment daily, gentle mouth care with a soft brush and saline or bicarbonate rinses after meals, avoid hot, spicy and acidic foods, soft or liquid diet, analgesic or local anaesthetic gel, treat thrush with antifungals.
4. Alopecia: prepare her before hair loss, encourage a scarf, cap or wig, protect the scalp from sun and cold, reassure that hair grows back, support body image and self-esteem.
Others: fatigue (plan rest and activity), diarrhoea or constipation, kidney damage and tumour lysis (fluids, intake-output, uric acid), extravasation at the site, loss of fertility and psychological distress (counselling, school and peer support)."""),
    it("4. Lhamo tells the nurse that sores have developed in her mouth and throat and she cannot eat or drink anything. Discuss your impression of Lhamo's complaints and the appropriate nursing actions to help her.", 5,
       [("Impression: stomatitis/ mucositis from chemotherapy with oral candidiasis (white patches) due to neutropenia; risk of dehydration, malnutrition, infection, pain", 2), ("Actions: assess mouth and pain, mouth care (soft brush/ swabs, saline/ bicarbonate rinses), antifungal (nystatin/ fluconazole) and analgesics/ topical anaesthetic as ordered, soft bland cool foods and fluids, IV fluids if unable, monitor intake/ weight, avoid irritants, report", 3)],
       "Impression: Lhamo has chemotherapy-induced stomatitis (oral mucositis) together with oral candidiasis (thrush) - the white patches - made worse by her low white cell count. The pain stops her eating and drinking, so she is at risk of dehydration, weight loss and spread of infection (including oesophageal candidiasis, as her throat is affected). Nursing actions: inspect the mouth daily and assess pain with a scale; give gentle oral care after meals and at bedtime with a soft toothbrush or swabs and saline or sodium bicarbonate rinses (no alcohol mouthwashes); give prescribed antifungals (nystatin suspension or fluconazole) and analgesics, including a local anaesthetic gel before meals; offer cool, soft, bland, high-protein foods and drinks (porridge, soups, milk, curd, jelly) in small amounts often, using a straw, and avoid hot, spicy, rough and acidic foods; keep an intake-output chart and weigh her; give IV fluids or nutritional support as ordered if she still cannot take enough; keep lips moist; and report bleeding or worsening sores."),
    it("5. Lhamo is prescribed gentamicin 100 mg IV every 8 hours and cefoxitin 1 g IV every 6 hours. Briefly discuss these agents, including their mechanism of action and side effects.", 5,
       [("Gentamicin: aminoglycoside, bactericidal, binds 30S ribosomal subunit - stops protein synthesis; mainly Gram-negative; side effects nephrotoxicity, ototoxicity (hearing/ balance), neuromuscular block; monitor levels, renal function, hearing", 2.5), ("Cefoxitin: second-generation cephalosporin (cephamycin), beta-lactam, bactericidal, inhibits cell wall synthesis (binds penicillin-binding proteins); Gram-negative and anaerobes; side effects hypersensitivity/ rash/ anaphylaxis (penicillin cross-allergy), diarrhoea/ C. difficile, phlebitis, blood disorders", 2.5)],
       "Gentamicin is an aminoglycoside antibiotic. It is bactericidal: it binds to the 30S subunit of bacterial ribosomes and causes misreading and stops protein synthesis; it acts mainly on Gram-negative bacteria (e.g. Pseudomonas, E. coli) and works with beta-lactams. Side effects: nephrotoxicity (rising creatinine, low urine output), ototoxicity (hearing loss, tinnitus, dizziness) and, rarely, neuromuscular blockade. Nursing care: monitor blood levels, kidney function, urine output and hearing, and keep her well hydrated. Cefoxitin is a second-generation cephalosporin (a cephamycin), a beta-lactam antibiotic. It is bactericidal: it binds penicillin-binding proteins and blocks bacterial cell wall synthesis; it covers many Gram-negative organisms and anaerobes. Side effects: allergic reactions from rash to anaphylaxis (ask about penicillin allergy), diarrhoea and C. difficile colitis, phlebitis at the IV site, and rarely blood disorders or raised liver enzymes. Both are given on time to keep effective levels, infused as directed and not mixed in the same line."),
    it("6. Write four nursing diagnoses in order of priority, with the nursing interventions against each diagnosis and appropriate nursing objectives and expected outcomes.", 20,
       [("Diagnosis 1: risk for infection/ hyperthermia related to neutropenia (WBC 2000), CVAD and chemotherapy as evidenced by temperature 39 °C; objective, interventions (cultures, IV antibiotics on time, protective isolation, hand hygiene, line care, tepid sponging, fluids), outcome", 5), ("Diagnosis 2: impaired oral mucous membrane/ imbalanced nutrition: less than body requirements related to stomatitis and candidiasis; objective, interventions (oral care, antifungal, analgesia, soft diet, fluids, weight), outcome", 5), ("Diagnosis 3: risk for bleeding/ injury related to thrombocytopenia (50 x 10^3); objective, interventions (bleeding precautions, monitor, platelets as ordered), outcome", 5), ("Diagnosis 4: disturbed body image/ social isolation/ risk for delayed development related to alopecia, illness and fear of infection; objective, interventions (support, counselling, safe contact with friends, school/ education support, family), outcome", 5)],
       """1. Hyperthermia and risk for (spreading) infection related to neutropenia (WBC 2000/mm3), the central line and chemotherapy, as evidenced by temperature 39 °C.
Objective: control the infection and bring the temperature to normal within 48-72 hours. Interventions: take blood cultures (from the line and a vein) and give prescribed IV antibiotics on time; protective isolation with strict hand hygiene; aseptic line care; check vital signs 2-4 hourly; tepid sponging, light clothing and paracetamol as ordered; oral or IV fluids. Expected outcome: temperature below 37.5 °C, no signs of sepsis, cultures cleared.
2. Impaired oral mucous membrane with imbalanced nutrition (less than body requirements) related to stomatitis and oral thrush, as evidenced by mouth and throat sores and inability to eat or drink.
Objective: healing of the mouth and adequate intake within a week. Interventions: oral care with saline rinses and soft brush after meals; antifungal and analgesic gel as ordered; soft, cool, high-energy, high-protein food in small frequent amounts; intake-output chart and daily weight; IV fluids or supplements if needed. Expected outcome: less pain, takes at least 75% of meals and enough fluids, no weight loss.
3. Risk for bleeding related to thrombocytopenia (platelets 50 x 10^3/mm3).
Objective: Lhamo will have no bleeding episodes. Interventions: check skin, gums, urine and stools for bleeding; avoid IM injections, rectal temperatures and hard toothbrushes; apply pressure to puncture sites for 5 minutes; prevent falls; give platelet transfusion as ordered and monitor counts. Expected outcome: no bruising, bleeding or blood in excreta; stable haemoglobin.
4. Disturbed body image and social isolation related to alopecia, repeated admissions and fear of infection, as evidenced by refusing to meet her friends and missing school.
Objective: Lhamo will express her feelings and keep safe contact with friends and school. Interventions: let her talk about her feelings; give her choices (scarf, cap); explain how to meet friends safely (healthy friends, hand-washing, outdoor or short visits when counts allow); arrange schoolwork or hospital teaching; involve parents, counsellor and support groups. Expected outcome: Lhamo talks about her feelings, keeps in touch with friends, takes part in schoolwork and accepts her appearance."""),
    it("""7. Define the following:
(i) Sarcoma
(ii) Carcinoma
(iii) Lymphoma
(iv) Leukaemia
(v) Benign tumour""", 5,
       [("(i) Sarcoma: malignant tumour of connective/ mesenchymal tissue (bone, muscle, cartilage, fat)", 1), ("(ii) Carcinoma: malignant tumour of epithelial tissue (skin, lining of organs, glands)", 1), ("(iii) Lymphoma: malignant tumour of lymphocytes in lymph nodes/ lymphoid tissue (Hodgkin, non-Hodgkin)", 1), ("(iv) Leukaemia: malignant proliferation of white blood cell precursors in the bone marrow, abnormal cells in blood", 1), ("(v) Benign tumour: non-cancerous growth, slow, well-defined/ encapsulated, does not invade or metastasise", 1)],
       "(i) Sarcoma: a malignant tumour arising from connective (mesenchymal) tissue such as bone (osteosarcoma), cartilage, muscle or fat. (ii) Carcinoma: a malignant tumour arising from epithelial cells that line the skin, organs and glands (e.g. carcinoma of the cervix, stomach or breast) - the commonest type of cancer. (iii) Lymphoma: a malignant tumour of lymphocytes, arising mainly in lymph nodes and lymphoid tissue (Hodgkin and non-Hodgkin lymphoma). (iv) Leukaemia: a malignant disease of the bone marrow in which immature white blood cells multiply uncontrollably, crowd out normal blood cells and appear in the blood (acute or chronic, lymphoid or myeloid). (v) Benign tumour: a non-cancerous growth that grows slowly, is usually encapsulated and well defined, does not invade nearby tissue and does not spread (metastasise), e.g. lipoma, fibroid."),
])
PATTERN = STANDARD
