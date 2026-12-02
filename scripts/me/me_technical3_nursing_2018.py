"""ME Technical Paper III (Subject Specialisation Paper), Nursing, BCSE 2018 (exam held 7 October 2018) - real paper (PDF
sent by the founder). Standard pattern, same as the 2025 Nursing paper (the latest), so it is ADDED to the pattern. The
2018 layout already matches it (30 MCQ x 1, 4 SAQ x 5 with parts, Case I or II x 50). Case I keeps its printed marks
(10/10/5/5/5/5/5/5 = 50). Case II: Q2 (risk factors for pre-eclampsia) and Q4 (complications of pre-eclampsia) repeat
the live Nursing 2022 Case II Q6 and Q7 word for word, so they are left out; the remaining Q1, Q3, Q5, Q6, Q7 (printed
5/5/5/10/15 = 40) are re-marked 6/7/7/13/17 = 50 and renumbered 1-5. No figures in this paper.
Repeats (already in the bank; recorded as 2018 appearances, not loaded again and not padded, so Part I has 26 MCQs here):
- MCQ 2 (change agent EXCEPT consumer) = live 'The nurse plays a key role by serving as change agent ...' (2019 MCQ 6).
- MCQ 6 (number of steps in the nursing process) = live 'Nursing process consists of' (2019 MCQ 10).
- MCQ 7 (three areas of the Glasgow Coma Scale) = live 'The “Glasgow Coma Scale”, which is used to assess ...'.
- MCQ 14 (WHO hand hygiene with soap and water, 40-60 seconds) = live 'According to WHO, the whole procedure of
  handwashing with soap and water should take about'.
- Case II Q2 and Q4 (above).
Similar topics only (kept): MCQ 1 (gate control theory and coping with pain) beside the live new MCQ on how the gate
control theory works; MCQ 13 (cleft lip - sucking) beside the live MCQ on care after cleft lip repair; Case II Q1 (define
pre-eclampsia and preterm labour) beside the live 2022 Case II Q5 (define preeclampsia and eclampsia); Case II Q5 (oral
anti-hypertensives and their indications) beside the live 2022 Case II Q4 (drugs of choice for seizures and high BP).
Replaced by new MCQs (marked new):
- 4 (the 'three essential elements' of nursing critical thinking - wording differs between textbooks; options a and d
  are both defensible, could not be confirmed);
- 5 (WHO Global Patient Safety Challenges are Clean Care is Safer Care (2005), Safe Surgery Saves Lives (second) and
  Medication Without Harm (2017); 'safe childbirth' is a WHO checklist, not a Global Challenge, so the intended key b is not right and
  'none of the above' is arguable - flawed);
- 20 (RDS 'caused by all EXCEPT' - the same flawed item as 2019 MCQ 30: 'formation of surfactant' is intended, but
  'immaturity of the respiratory centre' is not a cause of RDS either - two answers);
- 21 (missed handover leading to a pressure ulcer: 'negligence' and 'malpractice' (professional negligence) are both
  defensible);
- 22 (placenta accreta spectrum: all forms cause severe haemorrhage, increta/ percreta worst - 'accreta and increta' and
  'increta and percreta' both arguable).
Facts checked on the web / standard sources (founder rule, 1 Dec 2026):
- MCQ 5 / new MCQ 2: WHO Global Patient Safety Challenges - WHO 'Clean Care is Safer Care' (first Global Patient Safety
  Challenge, launched 2005), https://www.who.int/teams/integrated-health-services/infection-prevention-control/hand-hygiene;
  'Medication Without Harm' (third challenge, 2017), https://www.who.int/initiatives/medication-without-harm
- Case II Q3 (oral anti-hypertensives): NICE guideline NG133 'Hypertension in pregnancy' (2019, updated 2023) - offer
  treatment at 140/90 mmHg or more, target 135/85; labetalol, then nifedipine, then methyldopa,
  https://www.nice.org.uk/guidance/ng133; ACE inhibitors and ARBs avoided in pregnancy.
- SAQ 4 Baby-friendly Hospital Initiative: WHO/UNICEF 'Ten Steps to Successful Breastfeeding' (revised 2018),
  https://www.who.int/teams/nutrition-and-food-safety/food-and-nutrition-actions-in-health-systems/ten-steps-to-successful-breastfeeding
Small fixes to the printed wording: MCQ 1 'Relate the theory to' -> 'Which theory relates to'; MCQ 12 'advice' ->
'advise'; MCQ 17 'what type of surgical is' -> 'what type of surgery is'; MCQ 24 'syntocinon' -> 'Syntocinon (oxytocin)';
MCQ 27 the multiplication signs lost in the PDF text restored ('Stroke volume × heart rate'); Case I 'Neut/Grain' ->
'Neut/Gran' (neutrophils/ granulocytes), 'discharge' -> 'discharged'.
Case I: the scenario has signs of infection (fever, RR 30, pulse 100, raised WBC) and raised liver enzymes/ bilirubin
(alcohol-related liver disease) - model answers use these; Case II: pre-eclampsia diagnosed at 23 weeks, preterm labour
at 32 weeks, BP 140/100 - as printed.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Nursing): BCSE 2018, batch 1"
GROUP_TAG = "nursing2018"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "nursing"
ADDS_TO_PAPER = True  # 2025 is the latest Nursing paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2018 Main Examination, Technical Paper III, Nursing", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Nursing"

MCQ = r"""[
{
"n": 1,
"stem": "Relate the theory to “coping with pain”",
"opts": [
"Contingency Theory",
"Freudian Psychoanalytic Theory",
"Gate control Theory",
"Hawthorne Theory"
]
},
{
"n": 2,
"stem": "The nurses play a key role by serving as change agent within the healthcare system as mentioned below, Except as",
"opts": [
"consumer",
"educator",
"researcher",
"leader"
]
},
{
"n": 3,
"stem": "A 2-year-old girl is brought to the clinic by her parents after they noticed blood in her urine. The parents say the patient has had intermittent abdominal pain during the past two months but has been otherwise well. On physical examination, the abdomen is slightly distended and a mass is palpated in the right upper quadrant. Results of urinalysis are positive for blood and protein. Which of the following is the most likely diagnosis?",
"opts": [
"Cystic nephroma",
"Wilm’s tumor",
"Cystitis",
"Neuroblastoma"
]
},
{
"n": 4,
"stem": "The three essential elements involved in the nursing critical thinking process are",
"opts": [
"collection of information, analysis of situation and evaluation of alternatives.",
"nursing assessment, diagnosis and implementation.",
"collection of information, diagnosis and evaluation of alternatives.",
"nursing assessment, analysis of situation and evaluation of alternatives."
]
},
{
"n": 5,
"stem": "WHO Patient Safety Challenges includes",
"opts": [
"safe Admission of Patient in the Hospital",
"safe Childbirth",
"safe Health Education",
"none of the above"
]
},
{
"n": 6,
"stem": "Nursing process constitutes of",
"opts": [
"3 steps",
"4 steps",
"5 steps",
"6 steps"
]
},
{
"n": 7,
"stem": "The “Glasgow Coma Scale”, used to assess the level of consciousness of the patient evaluate which of the following three areas?",
"opts": [
"Eye opening, orientation to time and place, and best motor response.",
"Eye opening, verbal response, and best motor response.",
"Verbal response, best motor response, and orientation to time and place.",
"None of the above"
]
},
{
"n": 8,
"stem": "What is the MOST common long-term sequela of bacterial meningitis in a child?",
"opts": [
"Seizure disorder",
"Intellectual disability",
"Hearing loss",
"Hemiparesis"
]
},
{
"n": 9,
"stem": "The priority diet modification for patient with Heart Failure would be",
"opts": [
"a low-sodium diet",
"a moderate intake of red wine",
"reduce dietary saturated fat and cholesterol",
"All of the above"
]
},
{
"n": 10,
"stem": "Which is a primary power of labour?",
"opts": [
"Pushing of the mother",
"Abdominal contractions",
"Uterine contractions",
"Intrathoracic pressure"
]
},
{
"n": 11,
"stem": "The immunization recommended for aging adult to proactively prevent potential severe illnesses are",
"opts": [
"BCG and Rubella Vaccines",
"BCG and Pneumococcal Vaccines",
"Influenza and Rubella Vaccines",
"Influenza and Pneumococcal Vaccines"
]
},
{
"n": 12,
"stem": "The nurse giving the capsule formulated drug for oral intake should advice the patient not to crush, dissolve or remove the capsule cover because",
"opts": [
"the medicine will not be able to keep its steadier levels in the bloodstream.",
"the medicine will lose its coated vitamins.",
"the unfavorable taste of the medicine will cause discomfort to patient over long time.",
"the medicine will react with other drugs."
]
},
{
"n": 13,
"stem": "While assessing a newborn with cleft lip, the nurse would be alert that which of the following will most likely be compromised?",
"opts": [
"Sucking ability",
"Respiratory status",
"Locomotion",
"GI function"
]
},
{
"n": 14,
"stem": "According to WHO, the entire procedure for hand hygiene technique with soap and water should take",
"opts": [
"20 to 30 seconds",
"30 to 40 seconds",
"40 to 60 seconds",
"60 to 120 seconds"
]
},
{
"n": 15,
"stem": "The intravenous Fluid Flow Rate Determination is used to calculate",
"opts": [
"the number of drops of fluid to be infused in the body.",
"the type of fluids to be infused in the body.",
"the amount of fluid to be delivered over specific time period.",
"the type of fluid to be delivered over specific time period."
]
},
{
"n": 16,
"stem": "One of the hormones responsible for regulating the sodium level in the extracellular fluid of human being is",
"opts": [
"Estrogen",
"Progesterone",
"Testosterone",
"Aldosterone"
]
},
{
"n": 17,
"stem": "What is the surgical suffix used for surgical creation of a permanent opening that can help the nurse to understand what type of surgical is to be performed?",
"opts": [
"Plasty",
"Ostomy",
"Scopy",
"Otomy"
]
},
{
"n": 18,
"stem": "A direct cause of mismanagement of third stage of labour is",
"opts": [
"Inversion of the uterus",
"Cord prolapse",
"Prolonged labor",
"All of the above"
]
},
{
"n": 19,
"stem": "A patient exhibits a cheerful behaviour as coping mechanism when he was diagnosed with cancer and was told death is inevitable, but he refuses to talk about his illness. According to Freud’s conceptualized personality structure this personality falls under the component of",
"opts": [
"Id",
"Ego",
"Superego",
"Self"
]
},
{
"n": 20,
"stem": "Respiratory Distress Syndrome is a disease of preterm infant which is caused due to all of the following EXCEPT:",
"opts": [
"Atelectasis of alveoli",
"Immaturity of respiratory center",
"Formation of surfactant substances",
"Hypoxia"
]
},
{
"n": 21,
"stem": "The nurse during admission categorized patient under high risk for developing pressure ulcer but forgot to hand over patient status during the change of shift, consequently patient developed pressure ulcer. Before the Law, this nurse will be charged under",
"opts": [
"malpractice",
"criminal",
"negligence",
"will not be charged because “to err is human”"
]
},
{
"n": 22,
"stem": "Which of these implantations of the placenta would most likely cause excessive bleeding?",
"opts": [
"Normal implantation and accreta",
"Acreta and increta",
"Increta and percreta",
"None of the above"
]
},
{
"n": 23,
"stem": "Refractive errors are common eye problems in Bhutan and are caused by eye’s inability to properly bend light as it passes into the retina, resulting in a blurred image. The most common disorder developed during the adolescent is",
"opts": [
"Hyperopia",
"Astigmatism",
"Myopia",
"Presbyopia"
]
},
{
"n": 24,
"stem": "The most important intervention the nurse must perform in the labour room to prevent prolonged labour is",
"opts": [
"be with the patient",
"maintain partograph",
"give syntocinon",
"assess maternal and fetal well-being"
]
},
{
"n": 25,
"stem": "The nurse is to administer an iron injection to an adult. How should this be administered?",
"opts": [
"Subcutaneous in the arm",
"Intradermal in the forearm",
"Intramuscular in the deltoid",
"Z track intramuscular in the gluteal"
]
},
{
"n": 26,
"stem": "A 72 year old man is being discharged on the diuretic spironolactone. What is the major adverse effect of this type of medication?",
"opts": [
"Hyperkalemia",
"Gastric irritation",
"Hypokalemia",
"Hypertension"
]
},
{
"n": 27,
"stem": "A nurse is going to assess cardiac output of her patient. Which one of the following equation is correct for the nurse to make this assessment?",
"opts": [
"Systemic vascular resistance stroke volume",
"Stroke volume heart rate",
"Systolic blood pressure heart rate",
"Mean arterial pressure stroke volume"
]
},
{
"n": 28,
"stem": "The nurse is administering medications to the patient with liver failure resulting from end-stage cirrhosis. The nurse is aware that patient would most likely have problems with which pharmacokinetic phase?",
"opts": [
"Absorption",
"Distribution",
"Metabolism",
"Excretion"
]
},
{
"n": 29,
"stem": "Which of the following assessment findings would lead the nurse to suspect Down's syndrome in an infant?",
"opts": [
"Transverse palmar crease",
"Small tongue",
"Large nose",
"Restricted joint movement"
]
},
{
"n": 30,
"stem": "Bluish discoloration of the cervix, vagina, and labia resulting from increased blood flow during pregnancy is known as",
"opts": [
"Hegar’s sign",
"Chadwick’s sign",
"Osiander’s sign",
"Jacquemier's sign"
]
}
]
"""
FIX = {
    1: {"stem": "Which theory relates to “coping with pain”?"},
    12: {"stem": "The nurse giving the capsule formulated drug for oral intake should advise the patient not to crush, dissolve or remove the capsule cover because"},
    17: {"stem": "What is the surgical suffix used for surgical creation of a permanent opening that can help the nurse to understand what type of surgery is to be performed?"},
    24: {"opts": ["be with the patient", "maintain partograph", "give Syntocinon (oxytocin)", "assess maternal and fetal well-being"]},
    27: {"opts": ["Systemic vascular resistance × stroke volume", "Stroke volume × heart rate", "Systolic blood pressure × heart rate", "Mean arterial pressure × stroke volume"]},
}
KEY = {
    1: ("c", "Melzack and Wall's gate control theory explains how pain can be modified - touch, massage, distraction and emotions open or close a 'gate' in the spinal cord - and is the basis of many coping and non-drug pain relief methods."),
    3: ("b", "Wilms tumour (nephroblastoma) is the commonest kidney tumour of children aged about 2-5: a smooth abdominal (flank) mass, often with haematuria, abdominal pain and hypertension, in an otherwise well child; neuroblastoma usually makes the child unwell and rarely causes haematuria."),
    8: ("c", "Sensorineural hearing loss is the commonest long-term complication of bacterial meningitis in children, so every child has a hearing test after recovery."),
    9: ("a", "Restricting sodium (salt) reduces fluid retention, oedema and the workload of the failing heart; alcohol is avoided, so 'all of the above' is wrong."),
    10: ("c", "The primary power of labour is the involuntary contractions of the uterus, which efface and dilate the cervix; the mother's bearing down (abdominal and diaphragm muscles) is the secondary power."),
    11: ("d", "Older adults are advised annual influenza vaccine and pneumococcal vaccine to prevent severe pneumonia and its complications; BCG and rubella are not routine for them."),
    12: ("a", "Many capsules are sustained- or extended-release (or enteric-coated): crushing or opening them releases the whole dose at once, so the drug no longer keeps steady blood levels and toxicity or loss of effect can follow."),
    13: ("a", "A cleft lip prevents the baby from sealing the lips around the nipple or teat, so sucking and feeding are the main problem; special feeding techniques and bottles are used."),
    15: ("c", "The IV flow rate is the volume of fluid to be given over a set time (e.g. ml per hour), from which the drip rate (drops per minute) is worked out with the drop factor."),
    16: ("d", "Aldosterone, from the adrenal cortex, acts on the distal tubule and collecting duct to retain sodium (and water) and excrete potassium."),
    17: ("b", "-ostomy means surgical creation of an opening (stoma), e.g. colostomy, tracheostomy; -otomy is cutting into, -plasty repair, -scopy viewing."),
    18: ("a", "Pulling on the cord or pressing on the fundus when the uterus is not contracted (mismanaged third stage) can turn the uterus inside out - acute uterine inversion."),
    19: ("b", "Defence (coping) mechanisms such as denial - keeping cheerful and refusing to talk about a fatal illness - are unconscious functions of the ego, which protects the person from anxiety."),
    23: ("c", "Myopia (short-sightedness) usually develops or progresses in school-age children and adolescents; presbyopia comes after about 40 and hyperopia is more common in young children."),
    24: ("b", "The WHO partograph records the progress of labour (cervical dilatation against time, alert and action lines) with maternal and fetal condition, so prolonged labour is detected and acted on early."),
    25: ("d", "Iron injections (e.g. iron dextran) are given deep intramuscular by the Z-track technique into a large muscle such as the gluteal (ventrogluteal) site to prevent leakage and brown staining of the skin."),
    26: ("a", "Spironolactone is a potassium-sparing diuretic (aldosterone antagonist), so hyperkalaemia is the major adverse effect, especially in the elderly or with kidney disease."),
    27: ("b", "Cardiac output = stroke volume × heart rate (normally about 70 ml × 70/min ≈ 5 litres/min)."),
    28: ("c", "Most drugs are metabolised by the liver, so in cirrhosis metabolism is reduced, drugs accumulate and doses must be adjusted."),
    29: ("a", "A single transverse palmar (simian) crease is a typical finding in Down syndrome, with a large protruding tongue, flat nose bridge, upward-slanting eyes and hypotonia (very flexible joints)."),
    30: ("b", "Chadwick's sign is the bluish-purple colour of the cervix, vagina and vulva at about 6-8 weeks from increased blood flow; Hegar's sign is softening of the lower uterine segment, Osiander's sign pulsation in the lateral fornices."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "In the nursing process, the step in which the nurse compares the patient's actual response with the expected outcomes is",
            ["Assessment", "Nursing diagnosis", "Implementation", "Evaluation"], "d",
            "Evaluation measures whether the expected outcomes have been met and decides whether the plan is continued, changed or ended."),
    new_mcq(2, T, "The first WHO Global Patient Safety Challenge, 'Clean Care is Safer Care' (2005), focused mainly on",
            ["Hand hygiene to reduce health care-associated infection", "Safe surgery checklists", "Reducing medication errors", "Safe blood transfusion only"], "a",
            "Clean Care is Safer Care promoted hand hygiene to cut health care-associated infections; Safe Surgery Saves Lives was the second challenge and Medication Without Harm (2017) the third."),
    new_mcq(3, T, "A preterm baby loses body heat more easily than a term baby mainly because it has",
            ["A large body surface area with little brown fat and subcutaneous fat", "Too much brown fat", "A thick layer of skin", "A slow breathing rate"], "a",
            "Preterm babies have a large surface area for their weight, thin skin and little brown and subcutaneous fat, so they need warmth (kangaroo care, incubator, drying and covering)."),
    new_mcq(4, T, "Before a planned operation, the nurse makes sure the patient has signed a consent form after the procedure, risks and alternatives were explained. This mainly respects the ethical principle of",
            ["Autonomy", "Beneficence", "Justice", "Fidelity"], "a",
            "Informed consent respects the patient's right to decide about his own body and treatment (autonomy)."),
    new_mcq(5, T, "The most important risk factor for placenta accreta spectrum (accreta, increta, percreta) is",
            ["Previous caesarean section, especially with placenta praevia in the present pregnancy", "First pregnancy", "Low maternal age", "Male fetus"], "a",
            "Scarring of the uterus from previous caesarean section(s) lets the placenta invade the uterine wall, especially when it implants low over the scar (placenta praevia); it causes severe bleeding at delivery."),
    saq(1, T, """During the course of patient care, the nurse is expected to use effective communication skills so that patient attains highest level of satisfaction with the healthcare service. In relation to effective communication, briefly answer the following questions.
a) What is therapeutic communication? (1 mark)
b) To prevent biases and conflicts, what self-awareness factors must the nurse herself/ himself consider while engaging in therapeutic communication? (2 marks)
c) Why are family support and spirituality important in therapeutic communication? (2 marks)""",
        [("a) Purposeful, patient-centred communication between nurse and patient (verbal and non-verbal) that builds a trusting helping relationship and promotes the patient's physical and emotional well-being", 1),
         ("b) Any four (0.5 each): own values, beliefs and attitudes; personal biases/ prejudices and stereotypes (culture, religion, gender, age, illness such as alcoholism/ HIV); own feelings and emotions/ stress; own communication style and body language; limits of own knowledge and role; personal needs not imposed on patient", 2),
         ("c) Family support: source of information, comfort and security, helps decisions and follow-up care, reduces anxiety, involves family in teaching (1); spirituality: gives meaning, hope and strength to cope with illness/ death, respects beliefs and rituals, builds trust and holistic care (1)", 2)],
        """a) Therapeutic communication is purposeful, patient-centred communication, verbal and non-verbal, used by the nurse to build a trusting, helping relationship with the patient, understand his needs and feelings, and promote his physical and emotional well-being and recovery.
b) The nurse should be aware of: her own values, beliefs and attitudes (so she does not impose them); her personal biases, prejudices and stereotypes about culture, religion, gender, age, social status or conditions such as alcoholism or HIV; her own feelings, emotions, stress and tiredness, which can affect how she reacts; her own communication style and body language; and the limits of her knowledge and role. Recognising these helps her stay non-judgemental and prevent conflict.
c) Family support is important because the family knows the patient, gives information, comfort and security, helps in making decisions, reduces the patient's anxiety and continues care at home, so involving them improves cooperation and outcomes. Spirituality is important because a person's beliefs give meaning, hope and strength to cope with illness, suffering and death; respecting the patient's beliefs, prayers and rituals builds trust and allows holistic care."""),
    saq(2, T, """During the patient’s stay in the hospital, it is the responsibility of every nurse to address patient’s fundamental needs which includes the ability to cleanse and dress. Personal cleansing and dressing is also important in promoting psychological, social, cultural and overall well-being of the patient. In relation to personal hygiene, briefly answer the following questions.
a) Why skin is an important organ? (2 marks)
b) State two factors that may affect cleansing and dressing. (1 mark)
c) What is the role of nurse in meeting the patient’s fundamental needs for self-care? (2 marks)""",
        [("a) Any four functions (0.5 each): protection (barrier against microbes, injury, UV), temperature regulation (sweat, blood vessels), sensation (touch, pain, temperature), prevents water loss/ fluid balance, vitamin D synthesis, excretion (sweat), body image/ communication", 2),
         ("b) Any two (0.5 each): physical condition/ illness, pain, weakness, immobility or surgery; cognitive state/ confusion; age (very young/ elderly); culture, religion and personal preference; socio-economic status (water, soap, clothes); knowledge and motivation/ depression; equipment such as IV lines/ casts", 1),
         ("c) Assess self-care ability and preferences; give or assist with bathing, oral, hair, nail and perineal care and dressing as needed; maintain privacy, dignity and culture; encourage independence and teach patient/ family; inspect skin and prevent pressure injury; document", 2)],
        """a) The skin is the largest organ of the body and is important because it protects the body as a barrier against microorganisms, injury, chemicals and ultraviolet light; regulates body temperature through sweating and changes in blood flow; contains nerve endings for touch, pain, pressure and temperature; prevents loss of water and helps fluid balance; makes vitamin D in sunlight; excretes some wastes in sweat; and affects body image and self-esteem.
b) Factors (any two): the patient's physical condition - illness, pain, weakness, fatigue, surgery or immobility (e.g. IV lines, casts, paralysis); mental state such as confusion or depression; age (infants and the elderly); cultural and religious practices and personal preferences; socio-economic factors such as water, soap and clean clothes; and knowledge and motivation.
c) The nurse assesses how much the patient can do for himself and his preferences; provides or assists with bathing, mouth, hair, nail, eye and perineal care and with dressing, according to his level of dependence; maintains privacy, dignity, warmth and respect for cultural practices; encourages the patient to do as much as possible to promote independence; uses the time to inspect the skin and prevent pressure injuries; teaches the patient and family about hygiene; and records and reports findings."""),
    saq(3, T, """Define the following:
a) Hegar’s sign (1.5 marks)
b) Moro reflex (1.5 marks)
c) Asphyxia neonatorum (2 marks)""",
        [("a) Softening and compressibility of the lower uterine segment (isthmus) felt on bimanual examination at about 6-10 weeks of pregnancy - a probable sign of pregnancy", 1.5),
         ("b) Startle reflex of the newborn: a sudden loud noise or a drop of the head causes the arms to extend and abduct with hands open, then come together (embrace), often with crying; present at birth, disappears by about 4-6 months; absence/ asymmetry suggests injury", 1.5),
         ("c) Failure of the newborn to start or maintain regular breathing at birth, causing hypoxia, hypercapnia and acidosis (low Apgar score); causes and need for immediate resuscitation", 2)],
        """a) Hegar's sign is softening and compressibility of the lower uterine segment (the isthmus) felt on bimanual examination at about 6-10 weeks of pregnancy, so that the fingers of the two hands seem almost to meet; it is a probable sign of pregnancy.
b) The Moro (startle) reflex is a normal newborn reflex: when the baby is startled by a sudden loud noise or a sudden drop of the head, the arms extend and move outward with the hands open and fingers spread, then come together as if embracing, often with crying. It is present at birth and disappears by about 4-6 months; an absent or one-sided reflex suggests brain or nerve injury (e.g. brachial plexus injury, fractured clavicle).
c) Asphyxia neonatorum (birth asphyxia) is the failure of a newborn to start or maintain regular breathing at birth, leading to lack of oxygen (hypoxia), build-up of carbon dioxide and acidosis; the baby is limp, pale or blue, with slow heart rate and a low Apgar score. It may be due to problems before or during birth (placental insufficiency, prolonged labour, cord compression, maternal drugs) and needs immediate resuscitation."""),
    saq(4, T, "Explain the concept of baby friendly hospital initiative to promote successful breastfeeding. (5 marks)",
        [("Concept: WHO/ UNICEF initiative (1991, revised 2018) in which maternity facilities protect, promote and support breastfeeding; hospitals meeting the Ten Steps are accredited 'baby-friendly'", 1),
         ("Management steps: comply with the International Code of Marketing of Breast-milk Substitutes; written infant-feeding policy; trained staff competent to support breastfeeding; monitoring", 1),
         ("Clinical steps: antenatal counselling; immediate skin-to-skin contact and breastfeeding within the first hour; help mothers start and maintain breastfeeding and manage difficulties; no food/ fluid other than breast milk unless medically indicated", 2),
         ("Rooming-in 24 h; responsive (on-demand) feeding; counsel on risks of bottles, teats and pacifiers; coordinated discharge with ongoing support; benefits - exclusive breastfeeding 6 months, lower infant illness and death", 1)],
        """The Baby-friendly Hospital Initiative (BFHI) was launched by WHO and UNICEF in 1991 (revised in 2018) to make maternity facilities centres that protect, promote and support breastfeeding. A hospital that carries out the 'Ten Steps to Successful Breastfeeding' is assessed and accredited as 'baby-friendly'.
Critical management steps: (1) follow the International Code of Marketing of Breast-milk Substitutes, have a written infant-feeding policy known to staff and parents, and monitor it; (2) ensure staff have the knowledge and skills to support breastfeeding.
Key clinical steps: (3) discuss the importance and management of breastfeeding with pregnant women and families; (4) give immediate and uninterrupted skin-to-skin contact and help mothers start breastfeeding as soon as possible after birth (within the first hour); (5) help mothers to start and maintain breastfeeding and manage common difficulties; (6) give newborns no food or fluids other than breast milk unless medically indicated; (7) let mothers and babies stay together 24 hours a day (rooming-in); (8) help mothers recognise and respond to the baby's feeding cues (responsive feeding); (9) counsel mothers on the use and risks of bottles, teats and pacifiers; (10) coordinate discharge so parents have continuing support.
In this way the initiative increases early initiation and exclusive breastfeeding for six months, which reduces infections, malnutrition and infant deaths and benefits the mother's health."""),
]
C1 = """CASE I
Patient’s Profile:
During peak of a winter, 50 years old Mr. Tshering sustained a moderate burn injury on his left arm from electric heater while he was sitting down to warm his body. Two weeks later he was brought to the hospital with high fever, unbearable pain and swelling with continuous discharge from the wound. According to his nephew, Mr. Tshering is known to the neighbourhood as an alcoholic because of his habit of excessive consumption of alcohol. He works as a gardener in a private organization. The nurse in the surgical ward received him for further treatment and management.
Scenario:
On the second day of his admission, the nurse who was responsible for Mr. Tshering’s care went through the report which was just collected from the laboratory. The nurse noticed the WBC level slightly raised along with Neut/Gran of 70.5%. The nurse also observed SGOT (AST) of 120 IU/L (Normal 5-40), ALT of 80 IU/L (Normal 5-40), Alkaline Phosphatase of 150 IU/L (Normal 40-129), Total Bilirubin of 5.0 mg/dl (Normal 0.1-1.2 mg/dl) and Direct Bilirubin of 3.0 mg/dl (Normal <0.2 mg/dl) and informed the treating doctor for further treatment. During the routine dressing of the wound the nurse monitored the vital signs. BP 130/90 mmHg, PR 100/min, RR 30/min, Temp. 37.8°C (100.04°F) and pain of 7 out of 10 was noted in the pain score.
Patient was discharged from the hospital after 3 days with oral antibiotics and daily dressing in the Out Patient Department and was recommended for alcohol detox care."""
C2 = """CASE II
A 26 years old Mrs. Kinley Wangmo, was brought to labour room by her husband with complain of contractions every 3 to 4 minutes. She is a primigravida at 32 weeks gestation. On admission, the nurse found her in active labour and her vitals were; BP: 140/100 mmHg, pulse: 96/min, and respiration 20/min. The nurse observed Mrs. Kinley to be obese and weighed 84kgs. During further assessment she was also found to be edematous. Her past medical history is unremarkable and on further enquiry by the nurse, Mrs. Kinley has no history of treatment and medication for any underlying diseases. At 23 weeks of gestation, Mrs. Kinley was diagnosed with pre-eclampsia and was prescribed medication. Her antenatal record book status during the diagnosis were; BP: 140/100 mmHg and protein in urine. During the successive antenatal check-ups, her BP was recorded within the normal range with continued medication. The admission nurse stated Mrs. Kinley is a housewife and did not attend any level of education at the time of handing over of the shift."""
Q += case("nursing2018", 1, T, C1, items=[
    ("1. In accordance with the case profile and scenario, write three nursing diagnosis and related expected outcomes for Mr. Tshering.", 10,
     [("Three correctly written diagnoses (problem related to cause, as evidenced by data from the case), e.g. acute pain related to infected burn wound and inflammation AEB pain score 7/10; impaired skin integrity/ infection (risk of sepsis) related to burn wound AEB swelling, discharge, fever 37.8 °C, raised WBC; hyperthermia; ineffective health maintenance/ risk of injury related to alcohol misuse and liver dysfunction AEB raised AST/ALT/ bilirubin; deficient knowledge of wound care", 6),
      ("One measurable, time-bound expected outcome for each (e.g. pain reduced to ≤3/10 within 24-48 h; wound shows no discharge, temperature and WBC normal, healing within set days; patient agrees to detox care, states effects of alcohol, LFTs improve)", 4)],
     """1. Acute pain related to the infected burn wound and tissue inflammation, as evidenced by a pain score of 7/10, swelling and the patient's complaint of unbearable pain. Expected outcome: the patient reports pain reduced to 3/10 or less within 24-48 hours of analgesia and comfort measures, and can rest and take part in dressing.
2. Impaired skin integrity with wound infection (risk of sepsis) related to the untreated burn wound, as evidenced by swelling, continuous discharge, fever 37.8 °C, pulse 100/min, respiratory rate 30/min and raised WBC with neutrophils 70.5%. Expected outcome: within 3-5 days of antibiotics and dressing the wound discharge and swelling decrease, temperature, pulse, respiration and WBC return to normal, and the wound shows healthy granulation without spread of infection.
3. Ineffective health management (risk of further liver damage) related to excessive alcohol consumption, as evidenced by raised AST 120, ALT 80, alkaline phosphatase 150 IU/L and total bilirubin 5.0 mg/dl (direct 3.0). Expected outcome: before discharge the patient explains the effects of alcohol on his liver and wound healing, agrees to stop drinking and to attend alcohol detox care, and his liver function tests improve on follow-up.
(Other correct diagnoses, such as hyperthermia, deficient knowledge of wound care or imbalanced nutrition, with suitable outcomes, are accepted.)"""),
    ("2. State the physiology of wound healing.", 10,
     [("Haemostasis (immediately): vasoconstriction, platelet plug, clotting - fibrin clot seals wound", 2),
      ("Inflammatory phase (about 0-4/6 days): vasodilation, increased permeability - redness, heat, swelling, pain; neutrophils then macrophages remove bacteria and debris, release growth factors", 2.5),
      ("Proliferative phase (about day 4 to 3 weeks): fibroblasts make collagen, new capillaries (angiogenesis) - granulation tissue, wound contraction (myofibroblasts), epithelialisation from the edges", 3),
      ("Maturation/ remodelling (3 weeks to 1-2 years): collagen reorganised and cross-linked, scar becomes paler, flatter and stronger (up to ~80% of original strength); primary vs secondary/ tertiary intention", 2.5)],
     """Wound healing occurs in overlapping phases:
1. Haemostasis (immediately after injury): blood vessels constrict, platelets stick together to form a plug and the clotting cascade forms a fibrin clot that stops bleeding and seals the wound; platelets release growth factors.
2. Inflammatory phase (about the first 4-6 days): blood vessels dilate and become leaky, so the area becomes red, warm, swollen and painful. Neutrophils arrive first to kill bacteria, then macrophages remove dead tissue and debris and release growth factors that start repair.
3. Proliferative (reconstruction) phase (from about day 4 to 3 weeks): fibroblasts lay down collagen, new capillaries grow (angiogenesis) and form red, granular granulation tissue that fills the wound; myofibroblasts pull the edges together (contraction) and epithelial cells migrate from the edges to cover the surface (epithelialisation).
4. Maturation (remodelling) phase (from about 3 weeks up to 1-2 years): collagen is reorganised and strengthened, blood vessels decrease, and the scar becomes paler, flatter and stronger, though it reaches only about 70-80% of the strength of normal skin.
Clean wounds with edges brought together heal by primary intention with little scarring; open or infected wounds, like Mr. Tshering's burn, heal by secondary intention, with more granulation tissue, contraction and scarring, and take longer."""),
    ("3. State ten factors that can effect wound healing?", 5,
     [("Ten factors, 0.5 each: infection; poor blood supply/ oxygenation (anaemia, PVD, smoking); poor nutrition (protein, vitamin C, zinc); age (elderly); diabetes/ chronic illness (liver disease); alcohol abuse; drugs (steroids, cytotoxics, immunosuppressants); obesity; foreign body/ necrotic tissue; moisture/ dryness, pressure or movement of wound; stress and lack of sleep; poor wound care/ hygiene", 5)],
     """Factors affecting wound healing: (1) infection of the wound; (2) poor blood supply and oxygenation - anaemia, vascular disease, shock; (3) smoking; (4) poor nutrition - lack of protein, calories, vitamins A and C and zinc; (5) old age; (6) chronic diseases such as diabetes, liver disease (as in Mr. Tshering) and kidney failure; (7) alcohol abuse; (8) drugs such as corticosteroids, cytotoxic and immunosuppressive drugs; (9) obesity; (10) foreign bodies, dead tissue (slough) or a large wound; (11) too much moisture, dryness, pressure or movement of the wound; (12) stress, pain and lack of sleep; (13) poor hygiene and improper wound care. (Any ten.)"""),
    ("4. How will you perform the assessment of wound for Mr. Tshering?", 5,
     [("Preparation: explain, consent, privacy, analgesia before dressing, hand hygiene, aseptic technique/ PPE, remove old dressing (soak if stuck)", 1),
      ("Wound features: site, size (length, width, depth, % burn area/ depth), wound bed tissue (granulation, slough, necrotic), exudate amount, colour, consistency, odour", 1.5),
      ("Signs of infection and surroundings: redness, warmth, swelling, tenderness, cellulitis, edges/ surrounding skin, pain score; systemic signs (fever, pulse, RR, WBC); wound swab for culture and sensitivity", 1.5),
      ("Function and records: movement/ circulation of the arm (contracture, sensation), compare with previous, photograph/ measure, document and report", 1)],
     """Before assessing, explain the procedure, ensure privacy, give the prescribed analgesic beforehand (pain 7/10), wash hands and use aseptic technique and PPE; remove the old dressing gently, soaking it if it is stuck, and note the discharge on it.
Then assess and record: the location of the burn on the left arm and its size (length, width, depth, and the percentage and depth of the burn); the wound bed - healthy red granulation, yellow slough or black necrotic tissue; the exudate - amount, colour (e.g. purulent, green), consistency and odour; the wound edges and surrounding skin - redness, warmth, swelling, tenderness, spreading cellulitis or blistering; the pain score during and after dressing; and systemic signs of infection - temperature, pulse, respiratory rate and the WBC count. Take a wound swab for culture and sensitivity as ordered. Check the function of the arm - movement of the elbow, wrist and fingers, circulation and sensation, and early contracture. Compare with previous findings (measure or photograph), document clearly and report any worsening to the doctor."""),
    ("5. Why is pain management important?", 5,
     [("Comfort and human right; relieves suffering and anxiety; allows rest and sleep", 1.5),
      ("Physiological: unrelieved pain increases stress response - tachycardia, raised BP and RR, oxygen demand, immunity suppressed, delays wound healing", 1.5),
      ("Function and recovery: allows movement/ physiotherapy (prevents contractures, complications), cooperation with dressing, appetite; shorter stay; prevents chronic pain; satisfaction and trust", 2)],
     """Pain management is important because relief of pain is a basic human right and a key part of nursing care. Unrelieved pain causes suffering, anxiety, fear and sleeplessness. It also triggers a stress response - faster heart rate and breathing, raised blood pressure (as in Mr. Tshering: pulse 100, RR 30, BP 130/90), higher oxygen demand and release of stress hormones that suppress immunity and delay wound healing. Good pain control lets the patient rest and sleep, eat better, cooperate with dressings and move the arm and do exercises, which prevents stiffness, contractures and other complications; it shortens the hospital stay, prevents acute pain becoming chronic and improves the patient's satisfaction and trust in care. Pain should be assessed regularly with a pain scale and treated with drugs and non-drug methods."""),
    ("6. What are the challenges the nurse must consider before giving health education on self-care at home to Mr. Tshering?", 5,
     [("Alcohol dependence: motivation, denial, possible withdrawal, poor adherence to antibiotics/ dressings, risk of further injury", 1.5),
      ("Health and physical: pain, infection, liver disease, fatigue, use of the injured arm for self-care and work", 1),
      ("Social and economic: lives alone?/ family support (nephew), occupation as gardener (dirt, gardening, contamination of wound), time and cost of daily OPD visits, distance, winter heating with electric heater", 1.5),
      ("Learning factors: literacy, language, understanding, readiness to learn, beliefs/ culture, short stay (3 days) to teach", 1)],
     """Challenges: (1) his alcohol dependence - he may deny the problem, lack motivation, forget instructions, miss antibiotics and dressings, mix alcohol with drugs, and risk further burns or falls; withdrawal may occur after discharge; (2) his health - pain, infection and liver disease cause fatigue and poor concentration, and the injured arm limits self-care; (3) his job as a gardener - soil and water may contaminate the wound, and he may need to work to earn, so may not rest the arm; (4) social support - whether he has family at home (only his nephew is mentioned) to help him and support abstinence; (5) economic and access factors - time, cost and distance for daily dressing at the OPD, and buying medicines and a nutritious diet; (6) home safety - continued use of an electric heater in winter; (7) learning factors - his education, literacy and language, readiness to learn, beliefs, and the short hospital stay (3 days) for teaching. The nurse must plan simple, repeated teaching, involve the family and link him to detox services."""),
    ("7. What advices will you provide to Mr. Tshering about the wound care when he gets discharged from the hospital?", 5,
     [("Attend daily dressing at OPD; keep dressing clean, dry and intact; do not remove/ touch the wound; hand hygiene; no home remedies (toothpaste, oil, herbs)", 1.5),
      ("Take the full course of oral antibiotics and analgesics as prescribed; avoid alcohol (interacts, delays healing)", 1.5),
      ("Report warning signs: fever, increased pain, redness, swelling, pus/ bad smell, bleeding", 1),
      ("Healthy diet rich in protein, vitamins, fluids; rest and elevate the arm, gentle exercises to prevent stiffness; protect wound at work (gloves/ cover, avoid soil); safe use of heaters", 1)],
     """Advice on discharge: come to the OPD every day for the dressing as advised and keep follow-up appointments; keep the dressing clean, dry and intact, do not open it, scratch or touch the wound, and wash your hands before and after any contact; do not apply home remedies such as toothpaste, oil, ash or herbs; take the full course of oral antibiotics and the painkillers exactly as prescribed, even if you feel better; avoid alcohol completely, as it interferes with the antibiotics and delays healing; eat a balanced diet rich in protein (eggs, meat, dal, milk), fruits and vegetables and drink enough fluids; rest and keep the arm raised to reduce swelling, but move the fingers, wrist and elbow gently to prevent stiffness; protect the wound at work - avoid soil and dirty water and cover the dressing; use the heater safely, keeping a safe distance; and come back at once if you have fever, increasing pain, redness, swelling, pus, a bad smell or bleeding."""),
    ("8. What care will you provide to Mr. Tshering for Alcohol Liver Disease?", 5,
     [("Assessment and monitoring: vital signs, jaundice, LFTs, nutrition, fluid balance/ ascites, bleeding, confusion (encephalopathy), alcohol withdrawal (CIWA - tremor, sweating, agitation, seizures)", 1.5),
      ("Treatment care: give prescribed thiamine and vitamins, nutrition (adequate calories/ protein, small frequent meals, low salt if oedema), rest, avoid hepatotoxic drugs (e.g. paracetamol limits, sedatives with care), prevent infection and injury", 1.5),
      ("Alcohol: complete abstinence, brief counselling/ motivational interviewing, referral to detox/ rehabilitation and support groups, involve family", 1.5),
      ("Education and follow-up: effects of alcohol on liver, warning signs (jaundice, vomiting blood, black stools, confusion, swelling), regular LFT follow-up", 0.5)],
     """Care for alcohol-related liver disease: (1) Monitoring - vital signs, level of consciousness and orientation (early hepatic encephalopathy), jaundice, liver function tests, fluid intake and output, weight, abdominal girth/ oedema, signs of bleeding (gums, vomiting blood, black stools) and signs of alcohol withdrawal (tremor, sweating, anxiety, hallucinations, seizures) using a withdrawal scale, reporting to the doctor. (2) Treatment and comfort - give prescribed thiamine and other vitamins (to prevent Wernicke's encephalopathy), withdrawal medication as ordered, adequate calories and protein in small frequent meals (salt restriction if oedema or ascites), plenty of rest; avoid drugs that harm the liver and use sedatives and paracetamol only as prescribed; prevent infection and falls; skin care for itching. (3) Alcohol - explain that complete abstinence is the most important treatment; give brief counselling and motivational support, involve his family, and refer him to alcohol detox and rehabilitation services and support groups. (4) Education and follow-up - teach the effects of alcohol on the liver, a healthy diet, avoiding self-medication and herbal remedies, warning signs needing urgent care, and regular follow-up with liver function tests."""),
])
Q += case("nursing2018", 2, T, C2, items=[
    ("1. Define pre-eclampsia and preterm labour.", 6,
     [("Pre-eclampsia: new-onset hypertension (BP ≥140/90 mmHg on two occasions) after 20 weeks of gestation with proteinuria, or with other maternal organ dysfunction (kidney, liver, neurological, blood) or fetal growth restriction", 3),
      ("Preterm labour: regular uterine contractions with progressive cervical change (effacement and dilatation) after viability (about 20-28 weeks, per local definition) and before 37 completed weeks of gestation", 3)],
     """Pre-eclampsia is a pregnancy-specific multi-system disorder with new-onset high blood pressure (140/90 mmHg or more on two occasions at least 4 hours apart) after 20 weeks of gestation, together with proteinuria, or, without proteinuria, with signs of maternal organ dysfunction (kidney, liver, brain, blood) or uteroplacental dysfunction such as fetal growth restriction. Mrs. Kinley had BP 140/100 and protein in the urine at 23 weeks.
Preterm labour is the onset of regular, painful uterine contractions causing progressive effacement and dilatation of the cervix after the age of viability and before 37 completed weeks of pregnancy. Mrs. Kinley is in active preterm labour at 32 weeks."""),
    ("2. List down the clinical features of pre-eclampsia.", 7,
     [("Main signs: hypertension ≥140/90 (severe ≥160/110), proteinuria, oedema (face, hands, generalised - non-dependent), rapid weight gain", 3),
      ("Symptoms of severe disease: severe persistent headache, visual disturbances (blurring, flashing lights), epigastric/ right upper quadrant pain, nausea and vomiting, reduced urine output (oliguria), breathlessness (pulmonary oedema), hyperreflexia/ clonus, confusion", 3),
      ("Laboratory/ fetal: low platelets, raised liver enzymes, raised creatinine/ uric acid; fetal growth restriction, reduced fetal movements, oligohydramnios", 1)],
     """Clinical features of pre-eclampsia: high blood pressure of 140/90 mmHg or more (severe if 160/110 or more); protein in the urine; oedema, especially of the face and hands and generalised oedema not relieved by rest, with rapid weight gain (as in Mrs. Kinley, who is oedematous). Features of severe pre-eclampsia (warning signs of eclampsia): severe, persistent headache; visual disturbances such as blurred vision or flashing lights; epigastric or right upper abdominal pain; nausea and vomiting; reduced urine output; breathlessness from pulmonary oedema; brisk reflexes and clonus; restlessness or confusion. Laboratory findings: low platelets, raised liver enzymes, raised serum creatinine and uric acid. Fetal features: growth restriction, reduced amniotic fluid, reduced fetal movements and abnormal fetal heart patterns. Many women have no symptoms, so BP and urine checks at every antenatal visit are important."""),
    ("3. What are the common oral anti-hypertensive used for pre-eclampsia during pregnancy and state the indications for using the anti-hypertensive?", 7,
     [("Drugs (any three with a note): labetalol (alpha/ beta blocker, first line), nifedipine (extended/ modified release calcium-channel blocker), methyldopa (central alpha agonist, long safety record); oral hydralazine as add-on", 3.5),
      ("Indications: BP persistently ≥140/90 mmHg in pre-eclampsia (target about 135/85); severe hypertension ≥160/110 needs urgent treatment (oral nifedipine/ labetalol or IV) to prevent stroke and other maternal complications; to prolong pregnancy safely; ACE inhibitors/ ARBs contraindicated", 3.5)],
     """Common oral antihypertensives in pregnancy: (1) labetalol - a combined alpha- and beta-blocker, usually first choice (avoided in asthma); (2) nifedipine - a calcium-channel blocker, used as modified-release tablets, also used orally for severe hypertension; (3) methyldopa - a centrally acting alpha-agonist with a long safety record in pregnancy (may cause drowsiness and depression); oral hydralazine may be added. ACE inhibitors, angiotensin receptor blockers and diuretics are avoided because they harm the fetus or reduce placental blood flow.
Indications: antihypertensive treatment is given when the blood pressure in pre-eclampsia stays at 140/90 mmHg or more, aiming at about 135/85 mmHg (national/ local protocols may use other thresholds); severe hypertension (160/110 mmHg or more) must be treated urgently, with oral nifedipine or labetalol or intravenous drugs, to prevent maternal stroke, heart failure, placental abruption and other complications. Treatment allows the pregnancy to continue more safely to a better gestation; it does not cure pre-eclampsia (only delivery does) and magnesium sulphate is still needed to prevent seizures in severe disease."""),
    ("4. What are the nursing cares for preterm baby?", 13,
     [("Immediate care at birth: resuscitation ready, dry, clear airway if needed, delayed cord clamping, assess (Apgar), vitamin K, identification; neonatal team present", 2),
      ("Thermoregulation: warm room, drying and wrapping, cap, skin-to-skin/ kangaroo mother care, incubator/ radiant warmer, monitor temperature, avoid bathing early", 2.5),
      ("Breathing: position, monitor RR, SpO₂, apnoea, signs of respiratory distress; oxygen/ CPAP as ordered, surfactant if prescribed (antenatal steroids for mother)", 2.5),
      ("Nutrition and fluids: early breast milk - expressed milk by cup, spoon or tube if sucking weak, small frequent feeds, IV fluids if needed, monitor blood glucose, weight daily", 2.5),
      ("Infection prevention: hand hygiene, asepsis, cord and skin care, minimal handling, separate equipment; watch for jaundice, hypoglycaemia, sepsis signs", 2),
      ("Family and development: support and teach parents (KMC, feeding, warmth, danger signs), minimal handling/ quiet environment, immunisation, follow-up (eyes, hearing, growth)", 1.5)],
     """Nursing care of the preterm (32-week) baby:
1. At birth: keep resuscitation equipment and the neonatal team ready; dry the baby, clear the airway if needed, start resuscitation if not breathing; delay cord clamping if the baby is well; assess Apgar score; give vitamin K and identify the baby.
2. Warmth: preterm babies lose heat easily - keep the room warm, dry and wrap the baby with a cap, give skin-to-skin contact (kangaroo mother care) or nurse in an incubator or under a radiant warmer, monitor temperature regularly (36.5-37.5 °C) and postpone bathing.
3. Breathing: position to keep the airway open; monitor respiratory rate, oxygen saturation, colour and apnoea; watch for respiratory distress (grunting, chest indrawing, nasal flaring) and give oxygen or CPAP and surfactant as ordered; the mother should receive antenatal corticosteroids if delivery can be delayed.
4. Feeding and fluids: start breast milk early - breastfeed if the baby can suck, otherwise give expressed breast milk by cup, spoon or nasogastric tube in small, frequent feeds; give IV fluids if ordered; monitor blood glucose to prevent hypoglycaemia, intake and output, and weigh daily.
5. Infection prevention: strict hand hygiene and asepsis, clean cord and skin care, minimal handling and separate equipment; watch for signs of sepsis.
6. Monitoring for complications: jaundice (phototherapy as ordered), hypoglycaemia, hypothermia, apnoea, feeding intolerance and bleeding.
7. Development and family: reduce noise and light, cluster care and handle gently; support and involve the parents, teach kangaroo care, breastfeeding, keeping warm and danger signs; arrange immunisation and follow-up of growth, eyes (retinopathy screening) and hearing."""),
    ("5. Prepare three priority nursing care process with interventions for Mrs. Kinley.", 17,
     [("Diagnosis 1 with goal and interventions (with rationale): risk for maternal injury (eclampsia, stroke, abruption) related to pre-eclampsia (BP 140/100, oedema) - monitor BP, pulse, reflexes, headache/ visual/ epigastric symptoms, urine protein and output; give antihypertensives and magnesium sulphate as ordered and watch for toxicity; quiet, dim room, side rails, left lateral position, emergency tray and calcium gluconate ready", 6),
      ("Diagnosis 2 with goal and interventions: risk for fetal injury/ impaired fetal gas exchange related to reduced placental perfusion and preterm labour at 32 weeks - continuous/ frequent FHR monitoring, left lateral position, oxygen if needed, give corticosteroids (and magnesium for neuroprotection) as ordered, partograph, inform paediatric team, prepare for preterm birth", 6),
      ("Diagnosis 3 with goal and interventions: anxiety/ fear and deficient knowledge related to preterm labour, pre-eclampsia and no formal education - simple explanations in her language, involve husband, emotional support, teach about condition and baby care; or acute pain related to contractions - comfort measures, analgesia as ordered", 3),
      ("Correct format: assessment data, diagnosis, measurable goal, interventions with rationale, evaluation", 2)],
     """Care plan 1 - Assessment: BP 140/100 mmHg, oedema, obesity (84 kg), history of pre-eclampsia since 23 weeks, now in labour. Nursing diagnosis: risk for maternal injury (eclampsia, stroke, placental abruption) related to pre-eclampsia and the stress of labour. Goal: BP kept below about 150/100 (target as ordered) and no seizures or complications during labour and delivery. Interventions: monitor BP and pulse every 15-30 minutes, respiration, reflexes, urine output and protein (catheter, intake-output chart) - to detect worsening; ask about headache, visual disturbance and epigastric pain - warning signs of eclampsia; give prescribed antihypertensives and magnesium sulphate, checking reflexes, respiratory rate (12/min or more) and urine output (30 ml/h or more), with calcium gluconate ready - to prevent seizures safely; keep her in left lateral position in a quiet, dimly lit room with padded side rails, suction, oxygen and the eclampsia tray ready - to reduce stimulation and protect her if a fit occurs; report to the doctor promptly. Evaluation: BP controlled, no fits, normal urine output.
Care plan 2 - Assessment: preterm labour at 32 weeks with pre-eclampsia (reduced placental blood flow). Nursing diagnosis: risk for fetal injury (fetal hypoxia, complications of prematurity) related to reduced uteroplacental perfusion and preterm birth. Goal: fetal heart rate stays 110-160/min and the baby is born in the best possible condition. Interventions: monitor the fetal heart rate every 15-30 minutes in the first stage (or continuous CTG) and after each contraction in the second stage - to detect distress early; keep her in left lateral position and give oxygen if fetal distress - to improve placental blood flow; record progress on the partograph; give antenatal corticosteroids (and magnesium sulphate for fetal neuroprotection) as ordered - to mature the baby's lungs and protect its brain; inform the paediatrician and prepare the neonatal resuscitation corner, warm towels and incubator - to receive the preterm baby. Evaluation: normal fetal heart rate, baby received promptly and safely.
Care plan 3 - Assessment: first baby, preterm, frightening diagnosis, no formal education. Nursing diagnosis: anxiety related to preterm labour, pre-eclampsia and lack of knowledge, as evidenced by her situation and questions/ worry. Goal: she and her husband express understanding of what is happening and appear calmer within a few hours. Interventions: explain the condition and every procedure in simple words in her own language, using pictures if needed - for an uneducated mother this improves understanding and cooperation; allow the husband to stay and support her; give emotional support and answer questions honestly; teach breathing and relaxation for contractions and give analgesia as ordered; prepare them for the baby's possible admission to the neonatal unit. Evaluation: she cooperates with care and states what to expect. (Other priority diagnoses - e.g. acute pain related to contractions, excess fluid volume - with goals and rationale are accepted.)"""),
])
PATTERN = STANDARD
