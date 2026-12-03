"""ME Technical Paper III (Subject Specialisation Paper), Nursing, BCSE 2015 - real paper (PDF sent by the founder; exam
held 11 October 2015). Same layout as the 2025 paper (the latest: 30 MCQ x 1, 4 short answers x 5, Case I or Case II x
50; the 2015 short answers already have parts adding to 5 marks and both cases total 50), so no re-layout was needed and
the paper is ADDED to the pattern.
Repeats: none found (all items checked against the live Nursing stems of 2016 and 2018-2025).
Similar topic kept (not the same question): MCQ 11 (postpartum fever with a tender, sub-involuted uterus - assess
lochia; a live MCQ asks which finding suggests endometritis); MCQ 26 (IV drip rate; live drip-rate MCQs use other
volumes and drop factors); short answer 2 a) (prevention of pressure sore; live short answer asks definition and
stages); short answer 4 (head injury definition and nursing diagnoses; live MCQs ask position and ICP signs); Case I
(newly diagnosed diabetes, 795 mg/dl; live diabetes cases are about other patients and questions); Case II
(pulmonary TB nursing care; live TB items are MCQs only).
Replaced MCQs (each by a new question of the same kind, marked new):
- 14 (artery supplying the stomach: "gastric artery" and "celiac artery" are both defensible - the gastric arteries
  are branches of the celiac trunk) -> new MCQ on the hepatic portal vein.
- 27 (dressing of an incision wound: all four options are things the nurse does - no single answer) -> new MCQ on
  cleaning a surgical incision.
Keys confirmed on the web: MCQ 22 (severe febrile respiratory illness spreading person to person, including to health
workers, mode unknown: WHO advises airborne and contact precautions on top of standard precautions - WHO, Infection
prevention and control of epidemic- and pandemic-prone acute respiratory infections in health care,
https://www.ncbi.nlm.nih.gov/books/NBK214359/ ); MCQ 20 (quality improvement starts by identifying/ selecting the
process or problem to improve - FOCUS-PDSA, https://www.dphhs.mt.gov/assets/publichealth/EMSTS/PSDA_Model.pdf ).
Case I: the paper calls Mr Dorji "slightly overweight", but 70 kg at 5 ft 10 in (1.78 m) is a BMI of about 22 kg/m²
(normal; Asian overweight cut-off 23); the model answer says so. With glucose 795 mg/dl and confusion in a 60-year-old
the model answer points to hyperosmolar hyperglycaemic state of type 2 diabetes. Case II: answers follow current WHO TB
guidance (new-patient regimen 2HRZE/4HR, formerly "Category I"; preventive treatment for household contacts after
active TB is excluded); Bhutan programme details are not stated as facts.
Typing errors in the paper were corrected (e.g. "Hyperkalamia", "papillary response", "acculturated", "2 litters").
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Nursing): BCSE 2015, batch 1"
GROUP_TAG = "nursing2015"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "nursing"
ADDS_TO_PAPER = True  # 2025 is the latest Nursing paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Nursing"

MCQ = r"""[
{"n": 1, "stem": "What is the priority nursing assessment in the first 24 hours after admission of a patient with a thrombotic cerebrovascular accident (CVA)?", "opts": ["Pupil size and pupillary response", "Cholesterol", "Echocardiogram", "Bowel sounds"]},
{"n": 2, "stem": "After 5 days of diuretic therapy with 20 mg frusemide (Lasix) daily, a patient begins to show fatigue, muscle cramps and muscle weakness. These symptoms probably indicate that the patient is experiencing", "opts": ["Hyperkalaemia", "Hypokalaemia", "Anorexia", "Dysphagia"]},
{"n": 3, "stem": "Most bones in the human body are found in the", "opts": ["Feet", "Cranium", "Face", "Hands"]},
{"n": 4, "stem": "Which of the following white blood cell (WBC) counts clearly indicates leucocytosis?", "opts": ["4,500/mm³", "7,000/mm³", "10,000/mm³", "25,000/mm³"]},
{"n": 5, "stem": "What does the Rule of Nines refer to?", "opts": ["A chart used to assess the total body surface area burned", "An allergy test", "A tool used to assess a person's eyesight", "A test used to work out a person's nutritional status"]},
{"n": 6, "stem": "Which division of the nervous system initiates the response known as fight or flight?", "opts": ["The sympathetic nervous system", "The parasympathetic nervous system", "The somatic nervous system", "None of the above"]},
{"n": 7, "stem": "Thyroid hormone", "opts": ["Increases basal metabolic rate", "Decreases basal metabolic rate", "Has no effect on basal metabolic rate", "Has an unknown effect on basal metabolic rate"]},
{"n": 8, "stem": "The priority assessment for signs of circulatory impairment in a patient with a fractured femur is to determine whether the patient can", "opts": ["Cough and deep breathe", "Turn himself in bed", "Perform biceps exercises", "Wriggle his toes"]},
{"n": 9, "stem": "The P wave on the electrocardiogram corresponds to", "opts": ["Atrial depolarisation", "Atrial repolarisation", "Ventricular depolarisation", "Ventricular repolarisation"]},
{"n": 10, "stem": "The signs and symptoms of retinal detachment include all of the following EXCEPT", "opts": ["Sudden severe pain in the eye", "A curtain falling across the field of vision", "Flashes of light across the visual field", "Floaters in the field of vision"]},
{"n": 11, "stem": "A postpartum mother has a temperature of 101.4 °F with a large uterus that is tender on palpation and not descending as normally expected. Which of the following should the nurse assess next?", "opts": ["Breasts", "Lochia", "Incision", "Urine"]},
{"n": 12, "stem": "Lymph leaves the lymph node via the", "opts": ["Afferent lymphatic vessel", "Efferent lymphatic vessel", "Superior vena cava", "Aorta"]},
{"n": 13, "stem": "Which of the following stimulates erythropoiesis?", "opts": ["Decreased tissue demand for oxygen", "Increased tissue demand for oxygen", "Increased red blood cell count", "Increased white blood cell count"]},
{"n": 14, "stem": "Which artery supplies the stomach with oxygenated blood?", "opts": ["Carotid artery", "Gastric artery", "Coeliac artery", "Cephalic artery"]},
{"n": 15, "stem": "Which part of the digestive tract has small adaptations called microvilli?", "opts": ["The oesophagus", "The stomach", "The small intestine", "The large intestine"]},
{"n": 16, "stem": "The functional units of the kidneys are the", "opts": ["Vasa recta", "Nephrons", "Ureters", "Glomeruli"]},
{"n": 17, "stem": "Sperm are produced at a temperature that is", "opts": ["Higher than body temperature", "Immaterial", "Lower than body temperature", "The same as body temperature"]},
{"n": 18, "stem": "How many chromosomes are there altogether in a normal human body cell?", "opts": ["44", "46", "22", "26"]},
{"n": 19, "stem": "A new nurse manager is holding her first meeting. She greets the staff and says that she has been employed to bring about performance improvement. She provides a plan that she developed and a list of tasks and activities for each staff member to perform. In addition, she instructs the staff to report any problem directly to her. What type of leadership style do the new manager's actions suggest?", "opts": ["Autocratic", "Democratic", "Laissez-faire", "Situational"]},
{"n": 20, "stem": "The first step in applying the quality improvement process to an activity in a clinical setting is to", "opts": ["Assemble a team to review and revise the activity", "Collect data to measure the status of the activity", "Select an activity for improvement", "Set a measurable standard for the activity"]},
{"n": 21, "stem": "Nursing diagnoses mostly differ from medical diagnoses in that they are", "opts": ["Dependent upon the medical diagnosis for the direction of appropriate interventions", "Primarily concerned with caring, while medical diagnoses are concerned with curing", "Primarily concerned with human responses, while medical diagnoses are primarily concerned with pathology", "Primarily concerned with psychosocial parameters, while medical diagnoses are primarily concerned with physiological parameters"]},
{"n": 22, "stem": "A large number of patients present with febrile respiratory illness, many with respiratory failure. Public health monitoring suggests person-to-person spread, including spread to health workers. Which of the following strategies is most appropriate?", "opts": ["Standard precautions", "Contact precautions", "Droplet precautions", "Airborne precautions including negative pressure isolation"]},
{"n": 23, "stem": "A 53-year-old female patient has returned to the unit after laparoscopic cholecystectomy and complains of right shoulder pain. The nurse would explain to the patient that this pain is", "opts": ["Common following this type of operation", "Expected after general anaesthesia", "Unusual and will be reported to the surgeon", "An indication of a need to use the incentive spirometer"]},
{"n": 24, "stem": "A patient is admitted to the surgical ward with renal calculi and complains of moderate to severe flank pain and nausea. The patient's temperature is 100.8 °F. The priority nursing goal for this patient is to", "opts": ["Maintain fluid and electrolyte balance", "Control nausea", "Manage pain", "Prevent urinary tract infection"]},
{"n": 25, "stem": "The nurse would expect to find an improvement in which of the following blood values as a result of dialysis treatment?", "opts": ["High serum creatinine level", "Low haemoglobin", "Hypocalcaemia", "Hypokalaemia"]},
{"n": 26, "stem": "The nurse calculates the IV flow rate for a post-operative patient. The patient is to receive 3000 ml of Ringer's lactate solution over 24 hours. The IV infusion set delivers 20 drops/ml. The nurse should regulate the IV to deliver how many drops per minute?", "opts": ["18 drops", "21 drops", "35 drops", "42 drops"]},
{"n": 27, "stem": "Which nursing intervention is done when changing the dressing of an incision wound?", "opts": ["Observe the dressing, and the type and odour of any drainage", "Get the patient's consent", "Wash hands", "Ask the patient to expose the wound"]},
{"n": 28, "stem": "A patient on anticoagulant therapy for deep vein thrombosis is being prepared for discharge. Which of the following instructions should the nurse provide?", "opts": ["Continue the medication regularly", "Have the Hb% blood test done regularly as prescribed", "Report to the physician if there is any pain", "Be aware of and report signs and symptoms of bleeding"]},
{"n": 29, "stem": "Which of the following is NOT an objective of decontamination?", "opts": ["Prevent further injury to the patients", "Prevent injury to the staff", "Provide evidence for criminal prosecution", "Protect the hospital and maintain ongoing operations"]},
{"n": 30, "stem": "Colposcopy is done to determine the", "opts": ["Distribution of abnormal squamous epithelium", "Control of bleeding", "Packing of the vagina", "Removal of abnormal cells"]}
]"""

KEY = {
    1: ("a", "In the first 24-48 hours after a stroke the priority is neurological status - level of consciousness (GCS), pupil size and reaction, motor function and vital signs - to detect rising intracranial pressure or extension of the stroke early."),
    2: ("b", "Frusemide is a loop diuretic that causes loss of potassium in the urine; fatigue, muscle cramps and weakness (also arrhythmias) are signs of hypokalaemia. Potassium levels are monitored and supplements or potassium-rich foods given."),
    3: ("d", "Each hand (with the wrist) has 27 bones - 54 for both hands - against 26 in each foot (52), 8 cranial and 14 facial bones."),
    4: ("d", "The normal adult WBC count is about 4,000-11,000/mm³; 25,000/mm³ is clearly above this (leucocytosis). 4,500, 7,000 and 10,000 are within the normal range."),
    5: ("a", "The Rule of Nines (Wallace) estimates the percentage of total body surface area burned in adults: head 9%, each arm 9%, each leg 18%, front and back of trunk 18% each, perineum 1%. It guides fluid resuscitation."),
    6: ("a", "The sympathetic (thoracolumbar) division prepares the body for fight or flight: raised heart rate and BP, bronchodilation, dilated pupils, raised blood glucose. The parasympathetic division is 'rest and digest'."),
    7: ("a", "Thyroid hormones (T3, T4) increase the basal metabolic rate, oxygen consumption and heat production; hyperthyroidism raises and hypothyroidism lowers the BMR."),
    8: ("d", "Wriggling the toes (with colour, warmth, capillary refill, pulses and sensation of the foot) checks the neurovascular status distal to the fracture, detecting circulatory impairment or compartment syndrome."),
    9: ("a", "The P wave is atrial depolarisation; the QRS complex is ventricular depolarisation (it hides atrial repolarisation); the T wave is ventricular repolarisation."),
    10: ("a", "Retinal detachment is painless: patients see flashes of light, a shower of floaters and a shadow or curtain across the visual field. Sudden severe eye pain suggests another condition such as acute angle-closure glaucoma."),
    11: ("b", "Fever with a large, tender, poorly involuting uterus suggests endometritis (puerperal infection); the nurse next assesses the lochia - amount, colour and especially foul odour - which is typically abnormal in uterine infection."),
    12: ("b", "Lymph enters a lymph node through several afferent vessels and leaves through the efferent lymphatic vessel at the hilum."),
    13: ("b", "Tissue hypoxia (increased oxygen demand or low oxygen delivery) makes the kidneys release erythropoietin, which stimulates red cell production in the bone marrow. A high red cell count reduces it."),
    15: ("c", "The absorptive cells (enterocytes) of the small intestine have microvilli forming the brush border, which, with folds and villi, greatly increases the surface for absorption."),
    16: ("b", "The nephron (glomerulus, Bowman's capsule and tubules) is the structural and functional unit of the kidney; each kidney has about one million. The glomerulus is only part of it."),
    17: ("c", "The scrotum keeps the testes about 2-3 °C below core body temperature, which is needed for normal spermatogenesis; this is why undescended testes cause infertility."),
    18: ("b", "A normal human body (somatic) cell has 46 chromosomes: 22 pairs of autosomes (44) and one pair of sex chromosomes. Gametes have 23."),
    19: ("a", "The manager decides the plan and the tasks herself and requires all problems to come directly to her - centralised decision-making and control, typical of the autocratic style. A democratic leader would involve the staff in planning."),
    20: ("c", "Quality improvement models (e.g. FOCUS-PDSA) start by identifying and selecting the process or activity to improve; then a team is formed, standards/ indicators set, data collected and changes tested."),
    21: ("c", "A nursing diagnosis is a clinical judgement about a person's response to actual or potential health problems or life processes (e.g. impaired gas exchange), which nurses treat independently; a medical diagnosis names the disease or pathology."),
    22: ("d", "For a severe acute respiratory illness spreading person to person, including to health workers, with an unknown or possibly airborne route (as with SARS), WHO advises airborne and contact precautions on top of standard precautions - an airborne infection isolation (negative pressure) room and N95 respirators - until the route is known."),
    23: ("a", "Shoulder-tip pain is common after laparoscopic surgery: the carbon dioxide used to inflate the abdomen irritates the diaphragm and the pain is referred to the shoulder (phrenic nerve, C3-C5). Walking and position changes help it settle in a day or two."),
    24: ("c", "Renal colic is among the most severe types of pain; the priority goal is pain relief (prescribed analgesics such as NSAIDs or opioids, warmth, position), which also reduces nausea. Fluids and infection prevention come next."),
    25: ("a", "Dialysis removes waste products such as urea and creatinine (and excess potassium and fluid), so a high serum creatinine improves. Dialysis does not correct anaemia (needs erythropoietin/ iron) or hypocalcaemia directly, and it lowers rather than raises potassium."),
    26: ("d", "Drops/min = volume (ml) x drop factor / time (min) = 3000 x 20 / (24 x 60) = 60,000 / 1440 = 41.7, about 42 drops per minute."),
    28: ("d", "Bleeding is the main danger of anticoagulants; the patient must recognise and report bleeding gums, nosebleeds, blood in urine or black stools, easy bruising, and also attend INR checks, use a soft toothbrush and avoid aspirin/ NSAIDs."),
    29: ("c", "Decontamination (of casualties after chemical or biological exposure) aims to remove the contaminant to prevent further harm to patients, protect staff and keep the hospital functioning. Collecting criminal evidence is not its objective."),
    30: ("a", "Colposcopy magnifies the cervix (after acetic acid/ Lugol's iodine) to see the extent and distribution of abnormal (atypical) squamous epithelium and the transformation zone, usually after an abnormal Pap smear, and to guide biopsy."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "The hepatic portal vein carries blood to the liver from the", [
        "stomach, intestines, spleen and pancreas",
        "heart",
        "kidneys",
        "lungs"], "a",
            "The hepatic portal vein, formed by the superior mesenteric and splenic veins, carries nutrient-rich, deoxygenated blood from the stomach, intestines, spleen and pancreas to the liver. The liver receives oxygenated blood from the hepatic artery, a branch of the coeliac trunk."),
    new_mcq(2, T, "When cleaning a clean, closed linear surgical incision during a sterile dressing change, the nurse should", [
        "clean from the incision line outwards, using a new swab for each stroke",
        "clean from the surrounding skin towards the incision line",
        "clean back and forth along the incision with the same swab",
        "clean in circles starting from the outer edge of the wound"], "a",
            "Cleaning moves from the least contaminated area (the incision) to the more contaminated surrounding skin, top to bottom, with one stroke per swab, so that microorganisms are not carried back into the wound."),
    saq(1, T, """Write short answers on the following.
a) Define maternal mortality rate. (2 marks)
b) List five danger signs during pregnancy. (3 marks)""",
        [("a) Number of maternal deaths (death while pregnant or within 42 days of the end of pregnancy, from causes related to or aggravated by pregnancy or its management, not accidental) in a year per 100,000 live births (maternal mortality ratio; strictly the rate is per women of reproductive age)", 2),
         ("b) Five danger signs (0.6 each): vaginal bleeding; severe headache/ blurred vision; convulsions/ fits; severe abdominal pain; high fever; swelling of face and hands; reduced or absent foetal movements; leaking of fluid; difficulty breathing", 3)],
        """a) Maternal death is the death of a woman while pregnant or within 42 days of the end of the pregnancy, irrespective of the duration and site of the pregnancy, from any cause related to or aggravated by the pregnancy or its management, but not from accidental or incidental causes. The maternal mortality rate (commonly expressed as the maternal mortality ratio) is the number of maternal deaths in a given period (usually a year) per 100,000 live births in the same period. (Strictly, the maternal mortality rate uses the number of women of reproductive age, 15-49 years, as the denominator.)
b) Any five: 1. vaginal bleeding; 2. severe headache with blurred vision; 3. convulsions (fits) or loss of consciousness; 4. severe abdominal pain; 5. high fever; also swelling of the face and hands, reduced or absent foetal movements, leaking of fluid (rupture of membranes) before labour, and fast or difficult breathing."""),
    saq(2, T, """Explain the nurse's responsibility for the following.
a) Prevention of pressure sores. (2 marks)
b) Prevention of nosocomial infection. (2 marks)
c) Prevention of medical errors. (1 mark)""",
        [("a) Risk assessment (Braden/ Norton) and daily skin inspection; reposition at least every 2 hours, pressure-relieving mattress/ cushions; keep skin clean and dry (incontinence care); good nutrition and hydration; avoid friction/ shear, lift not drag; educate patient/ family", 2),
         ("b) Hand hygiene (5 moments), standard and transmission-based precautions/ PPE; aseptic technique for procedures, lines and catheters (care bundles); cleaning, disinfection/ sterilisation, waste and sharps management; isolation, surveillance, staff immunisation, patient education", 2),
         ("c) Follow the rights of medication administration and double checks; correct patient identification; clear documentation and handover; follow protocols, know high-alert drugs; report incidents/ near misses without blame", 1)],
        """a) Prevention of pressure sores: assess every patient's risk on admission and regularly (Braden or Norton scale) and inspect the skin over bony prominences at least daily; relieve pressure by turning and repositioning at least every 2 hours (30° tilt), using pressure-relieving mattresses, cushions and pillows and keeping heels off the bed; keep the skin clean and dry, manage incontinence and use barrier creams; avoid friction and shearing (lift, do not drag; keep the head of the bed below 30° when possible); ensure adequate nutrition (protein, calories, vitamins) and fluids; encourage mobility; teach the patient and family; document findings.
b) Prevention of nosocomial (healthcare-associated) infection: perform hand hygiene at the WHO five moments; follow standard precautions (gloves, gowns, masks, eye protection as needed) and transmission-based isolation precautions; use strict aseptic technique for invasive procedures, wound care, IV lines and urinary catheters (and remove devices as early as possible); ensure cleaning, disinfection and sterilisation of equipment and the environment; segregate waste and handle sharps safely; take part in surveillance, staff immunisation and patient education.
c) Prevention of medical errors: follow the 'rights' of medication administration (right patient, drug, dose, route, time, documentation) with double checks for high-alert drugs; identify patients with two identifiers; clarify unclear orders; communicate clearly at handover (e.g. SBAR) and document accurately; follow protocols and checklists (e.g. surgical safety checklist); report errors and near misses so that systems can be improved."""),
    saq(3, T, """Write the following.
a) Principles of bed making. (1 mark)
b) Principles of nursing ethics. (2 marks)
c) Principles of documentation. (2 marks)""",
        [("a) Bed making: hand hygiene/ asepsis - do not shake linen or let it touch the uniform/ floor; bed safe, comfortable, wrinkle-free, firm mitred corners; use body mechanics (bed at working height); economy of time, energy and linen; patient privacy and safety", 1),
         ("b) Ethics: autonomy (respect choices, informed consent); beneficence (do good); non-maleficence (do no harm); justice (fair, equal care); also veracity (truth), fidelity (keep promises), confidentiality, accountability", 2),
         ("c) Documentation: accurate, factual and objective; complete; concise and clear (approved abbreviations); timely/ contemporaneous, chronological with date and time; legible, in ink, signed with name and designation; errors corrected by a single line and initialled (no erasing); confidential; legal record", 2)],
        """a) Principles of bed making: maintain asepsis - wash hands, do not shake linen, keep clean and soiled linen away from the uniform and the floor; make the bed safe, comfortable and free of wrinkles and crumbs with firm (mitred) corners to prevent pressure sores; use good body mechanics (bed at working height, work on one side then the other); save time, energy and linen; respect the patient's privacy, comfort and safety (bed rails, brakes, call bell within reach).
b) Principles of nursing ethics: 1. Autonomy - respect the patient's right to make informed decisions (informed consent). 2. Beneficence - act for the good of the patient. 3. Non-maleficence - do no harm (safe practice). 4. Justice - treat all patients fairly and equally, and distribute care and resources fairly. Others: veracity (truthfulness), fidelity (keeping promises), confidentiality and privacy, and accountability for one's own actions.
c) Principles of documentation: record facts accurately and objectively (what was seen, heard, done - not opinions); be complete and concise, using only approved abbreviations; record promptly after care is given, in chronological order with date and time, never in advance; write legibly in permanent ink (or in the electronic record) and sign with name and designation; correct errors by drawing a single line through them, writing 'error' and initialling - never erase, use correction fluid or leave blank spaces; keep the record confidential; remember that it is a legal document and a communication tool for the team ('not documented = not done')."""),
    saq(4, T, """Mr Sonam, 26 years old, had a head injury in a road accident.
a) Define head injury. (2 marks)
b) List three nursing diagnoses, in order of priority. (3 marks)""",
        [("a) Any trauma to the scalp, skull or brain (with or without loss of consciousness) caused by an external force; traumatic brain injury = alteration in brain function or other evidence of brain pathology caused by an external force; classified by GCS mild 13-15, moderate 9-12, severe 3-8", 2),
         ("b) Three diagnoses in priority (1 each): 1. Ineffective airway clearance/ risk of ineffective breathing pattern related to reduced consciousness; 2. Ineffective cerebral tissue perfusion/ decreased intracranial adaptive capacity related to cerebral oedema/ raised ICP; 3. Acute pain/ risk for injury (seizures, agitation)/ risk for infection/ deficient fluid volume", 3)],
        """a) A head injury is any trauma to the scalp, skull or brain caused by an external force such as a blow, fall or road accident, with or without loss of consciousness. When the brain is involved it is called traumatic brain injury - an alteration in brain function, or other evidence of brain pathology, caused by an external force. It is graded by the Glasgow Coma Scale as mild (13-15), moderate (9-12) or severe (3-8).
b) In order of priority:
1. Ineffective airway clearance (or risk of ineffective breathing pattern) related to decreased level of consciousness and loss of protective reflexes.
2. Ineffective cerebral tissue perfusion (decreased intracranial adaptive capacity) related to cerebral oedema, haemorrhage and raised intracranial pressure.
3. Risk for injury related to altered consciousness, restlessness or seizures (other acceptable diagnoses: acute pain related to head trauma; risk for infection related to scalp wound or CSF leak; risk for imbalanced fluid volume)."""),
]

C1 = """Case I: Newly diagnosed diabetes
Patient's profile: Mr Dorji, 60 years old, accompanied by his wife, presents to the emergency department complaining of nausea and vomiting for two days and symptoms of confusion. His blood glucose is 795 mg/dl. Intravenous regular insulin is prescribed and he is admitted for further evaluation.
Scenario: Mr Dorji is newly diagnosed with diabetes. His haemoglobin A1c is 10.3%. He is slightly overweight; he is 5 feet 10 inches tall and weighs 70 kg. He reports no form of regular exercise. He does not follow a special diet at home; he eats whatever his wife puts in front of him. His wife says that for the past few months he has been very thirsty and has been going to the toilet several times a day, and now it is getting worse."""
C2 = """Case II: Pulmonary tuberculosis
Patient's profile: Mr Nado, 26 years old, from Trashigang, came to the outpatient department. He lives with his wife and one child. He complains of cough with purulent sputum, progressive fatigue, weight loss of 20 pounds in the last three months and night sweats. His PPD (purified protein derivative) test was positive 2 weeks ago. On assessment, the lungs are auscultated and reveal bronchial breath sounds and crackles, mostly in the left lung fields. In the right lung fields, the breath sounds are clear but diminished.
Scenario: Mr Nado is admitted to the medical ward with a provisional diagnosis of pulmonary tuberculosis. On admission his vital signs are: temperature 37.3 °C (99.2 °F), heart rate 89/minute in sinus rhythm, respiration 26/minute and SpO2 83%. He was given 2 litres of oxygen via nasal prongs. Sputum for culture and a chest X-ray were advised to confirm the diagnosis of tuberculosis."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. Describe the following serum glucose tests used to help confirm the diagnosis of diabetes mellitus: casual, fasting, postprandial and oral glucose tolerance test.", 5,
       [("Casual (random): any time regardless of meals; ≥ 200 mg/dl with classic symptoms (polyuria, polydipsia, weight loss) = diabetes", 1.25),
        ("Fasting: after at least 8 hours without calories; normal < 100 mg/dl, 100-125 impaired fasting glucose, ≥ 126 mg/dl (on two occasions) = diabetes", 1.25),
        ("Postprandial: 2 hours after a meal; normal < 140 mg/dl; ≥ 200 mg/dl suggests diabetes (used mainly for monitoring)", 1.25),
        ("OGTT: after overnight fast, 75 g glucose in 250-300 ml water over 5 min, plasma glucose at 2 hours (and fasting); 2-h ≥ 200 mg/dl = diabetes, 140-199 = impaired glucose tolerance; normal diet 3 days before, rest during test", 1.25)],
       """1. Casual (random) plasma glucose: taken at any time of day without regard to the last meal. A value of 200 mg/dl or more with the classic symptoms of hyperglycaemia (polyuria, polydipsia, weight loss) or a hyperglycaemic crisis confirms diabetes - as in Mr Dorji (795 mg/dl).
2. Fasting plasma glucose: taken after no caloric intake for at least 8 hours (usually overnight). Normal is below 100 mg/dl; 100-125 mg/dl is impaired fasting glucose (prediabetes); 126 mg/dl or more, confirmed on a repeat test, is diabetes.
3. Postprandial plasma glucose: taken 2 hours after the start of a meal. Normally it returns below 140 mg/dl; a value of 200 mg/dl or more suggests diabetes. It is used mostly for screening and monitoring control.
4. Oral glucose tolerance test (OGTT): after 3 days of normal diet and an overnight fast, a fasting sample is taken, then the person drinks 75 g of anhydrous glucose dissolved in about 250-300 ml of water within 5 minutes and rests; plasma glucose is measured 2 hours later. A 2-hour value of 200 mg/dl or more = diabetes; 140-199 mg/dl = impaired glucose tolerance; below 140 = normal. (HbA1c of 6.5% or more is also a diagnostic criterion.)"""),
    it("2. Explain what the haemoglobin A1c (HbA1c) laboratory test tells the health care provider.", 5,
       [("HbA1c = percentage of haemoglobin with glucose attached (glycated) - proportional to blood glucose over the red cell life", 1.5),
        ("Shows average blood glucose over the previous 2-3 months, not a single moment; no fasting needed", 1.5),
        ("Values: normal < 5.7%, 5.7-6.4% prediabetes, ≥ 6.5% diabetes; target usually < 7%; Mr Dorji's 10.3% ≈ average glucose about 250 mg/dl - poorly controlled for months, confirms long-standing diabetes", 1.5),
        ("Used for diagnosis, monitoring control (every 3-6 months) and risk of complications; affected by anaemia/ haemoglobinopathies", 0.5)],
       """Glucose in the blood attaches irreversibly to haemoglobin in red cells, forming glycated haemoglobin (HbA1c). The higher the blood glucose over time, the greater the percentage of haemoglobin that is glycated. Because red cells live about 120 days, HbA1c reflects the average blood glucose over the previous 2-3 months, rather than the level at one moment, and it does not need fasting.
Interpretation: normal below 5.7%; 5.7-6.4% prediabetes; 6.5% or more diabetes. For most people with diabetes the treatment target is below 7%.
Mr Dorji's HbA1c of 10.3% corresponds to an average blood glucose of about 250 mg/dl. It tells the provider that his high glucose is not just a short-term rise from acute illness: he has had uncontrolled diabetes for at least the past 2-3 months (fitting his months of thirst and frequent urination), and he is at high risk of complications. HbA1c is repeated every 3 months to judge whether treatment is working. It may be misleading in anaemia, blood loss, recent transfusion or haemoglobin variants."""),
    it("3. How would you explain to Mr Dorji and his wife, in lay terms, what diabetes is?", 5,
       [("Simple words: food is changed into sugar (glucose) that the body uses for energy; insulin, made by an organ behind the stomach (pancreas), is the 'key' that lets sugar into the cells", 2),
        ("In diabetes the body makes too little insulin or cannot use it well, so sugar stays in the blood - high blood sugar; extra sugar passes into urine, taking water with it - thirst, frequent urination, tiredness", 2),
        ("It is lifelong but can be controlled with diet, exercise, medicines/ insulin and regular checks, preventing damage to eyes, kidneys, nerves, heart; involve the wife, check understanding (teach-back), local language", 1)],
       """Using simple words and the local language, with the wife present: "The food we eat is broken down into sugar, called glucose, which goes into the blood. Our body uses this sugar for energy, like fuel. To get the sugar from the blood into the body's cells, we need a hormone called insulin, made by an organ behind the stomach called the pancreas. Insulin works like a key that opens the door of the cells.
In diabetes, the body does not make enough insulin or cannot use it properly, so the sugar cannot enter the cells and builds up in the blood. That is why your blood sugar is very high. The extra sugar spills into the urine and pulls water with it, so you pass urine many times and feel very thirsty; your body also feels tired and weak because the cells are not getting their fuel. When the sugar becomes very high, as now, it can cause vomiting and confusion.
Diabetes cannot be cured, but it can be controlled very well with the right food, regular exercise, medicines or insulin, and regular blood sugar checks. Keeping the sugar under control protects your eyes, kidneys, nerves, feet and heart." Then check understanding by asking them to explain it back (teach-back), answer their questions and give simple written or picture material."""),
    it("4. Explain the difference between type 1 diabetes and type 2 diabetes and who is at risk of getting each. Based on this understanding, which type of diabetes does Mr Dorji have?", 15,
       [("Type 1: autoimmune destruction of pancreatic beta cells - absolute insulin deficiency; usually children/ young adults (any age); rapid onset, thin, prone to DKA; insulin essential for life; about 5-10% of cases", 4),
        ("Type 2: insulin resistance with relative (progressive) insulin deficiency; usually adults over 40 (now younger); gradual onset, often obese, may be asymptomatic; prone to hyperosmolar state; managed with lifestyle, oral drugs, later insulin; about 90-95%", 4),
        ("Risk - type 1: family history/ genetic (HLA), autoimmune disease, possibly viral triggers; type 2: age > 45, overweight/ central obesity, physical inactivity, unhealthy diet, family history, gestational diabetes/ big baby, hypertension, dyslipidaemia, prediabetes, ethnicity (South Asian)", 3),
        ("Mr Dorji: type 2 - age 60, gradual onset over months, inactive, unhealthy diet; presenting with very high glucose (795 mg/dl) and confusion without mention of ketoacidosis suggests hyperosmolar hyperglycaemic state; note BMI ≈ 22 (normal) despite 'overweight'; confirm with ketones, C-peptide/ antibodies if doubt", 4)],
       """Type 1 diabetes: an autoimmune disease in which the body's immune system destroys the insulin-producing beta cells of the pancreas, so there is an absolute lack of insulin. It usually begins in childhood, adolescence or young adulthood (but can occur at any age), starts suddenly with marked thirst, polyuria and weight loss, and people are usually thin. Without insulin they quickly develop diabetic ketoacidosis, so insulin injections are needed for life. It is about 5-10% of all diabetes.
Who is at risk: people with a family history (parent or sibling with type 1) and genetic susceptibility (HLA types), those with other autoimmune diseases (thyroid disease, coeliac disease), and possibly after certain viral infections; it is not caused by lifestyle.
Type 2 diabetes: the body's cells resist the action of insulin (insulin resistance) and the pancreas gradually cannot produce enough extra insulin (relative deficiency). It is the commonest type (about 90-95%), usually in adults over 40 (increasingly in younger people), develops slowly over months or years and may be found only on testing; ketoacidosis is uncommon, but very high glucose can cause the hyperosmolar hyperglycaemic state. It is managed with diet, exercise and weight control, oral medicines (e.g. metformin) and later insulin if needed.
Who is at risk: age over 45; overweight, especially abdominal (central) obesity; physical inactivity; unhealthy diet high in sugar, refined rice and fat; family history of diabetes; history of gestational diabetes or a baby over 4 kg; hypertension and high cholesterol; prediabetes; smoking and alcohol; South Asian ethnicity (risk at lower body weight).
Mr Dorji most likely has type 2 diabetes: he is 60 years old; symptoms developed gradually over several months (HbA1c 10.3% shows months of high glucose); he does no regular exercise and eats an unplanned diet. His presentation - extremely high glucose (795 mg/dl), vomiting (dehydration) and confusion - fits the hyperosmolar hyperglycaemic state typical of type 2 diabetes (to be confirmed with serum osmolality, ketones and blood gas). Note that although he is described as slightly overweight, his BMI is about 22 kg/m² (70 kg / 1.78 m²), which is normal; type 2 diabetes still occurs because of age, inactivity, diet and genetic risk. If there were ketoacidosis or doubt, C-peptide and islet autoantibodies would help exclude late-onset autoimmune (type 1/ LADA) diabetes."""),
    it("5. What are the potential long-term complications of diabetes?", 5,
       [("Microvascular: retinopathy (blindness), nephropathy (chronic kidney disease), neuropathy (peripheral - numbness, foot ulcers; autonomic)", 2),
        ("Macrovascular: coronary heart disease/ myocardial infarction, stroke, peripheral arterial disease (gangrene, amputation); hypertension", 2),
        ("Others: diabetic foot, infections (skin, UTI, TB), cataract/ glaucoma, erectile dysfunction, gastroparesis, periodontal disease, depression", 1)],
       """1. Microvascular complications (damage to small blood vessels): diabetic retinopathy (and cataract, glaucoma) leading to loss of vision; diabetic nephropathy leading to protein in the urine, chronic kidney disease and kidney failure; diabetic neuropathy - peripheral (numbness, tingling, burning pain in the feet, loss of protective sensation) and autonomic (postural hypotension, gastroparesis, bladder problems, erectile dysfunction).
2. Macrovascular complications (atherosclerosis of large vessels): coronary heart disease and myocardial infarction, stroke, and peripheral arterial disease with leg pain, poor healing and gangrene; hypertension is common.
3. Others: diabetic foot ulcers and amputations (neuropathy + poor circulation + infection); increased infections (skin, urinary tract, tuberculosis, gum disease); skin changes; depression and reduced quality of life."""),
    it("6. List five nursing diagnoses appropriate to consider for Mr Dorji.", 10,
       [("Deficient fluid volume related to osmotic diuresis (polyuria) and vomiting, evidenced by thirst, confusion", 2),
        ("Risk for unstable blood glucose level related to new diagnosis, insulin therapy and lack of knowledge/ diet", 2),
        ("Acute confusion/ risk for injury related to hyperosmolar state and dehydration", 2),
        ("Deficient knowledge regarding diabetes, diet, medication and self-care related to new diagnosis", 2),
        ("Imbalanced nutrition / sedentary lifestyle; ineffective health management; risk for electrolyte imbalance (potassium with insulin); nausea; risk for infection; anxiety (any one)", 2)],
       """1. Deficient fluid volume related to osmotic diuresis from hyperglycaemia and to vomiting, as evidenced by excessive thirst, frequent urination, nausea and vomiting, and confusion.
2. Risk for unstable blood glucose level related to newly diagnosed diabetes, insulin therapy (risk of hypoglycaemia during treatment) and lack of dietary control.
3. Acute confusion (and risk for injury) related to the hyperosmolar state and cerebral dehydration, as evidenced by confusion on admission.
4. Risk for electrolyte imbalance (especially hypokalaemia) related to osmotic diuresis, vomiting and insulin therapy shifting potassium into the cells.
5. Deficient knowledge about diabetes, diet, exercise, medication, glucose monitoring and complications, related to the new diagnosis, as evidenced by no special diet and no exercise.
Other acceptable diagnoses: sedentary lifestyle; ineffective health management; nausea; risk for infection; anxiety of patient and wife related to the new diagnosis and hospital admission."""),
    it("7. Discuss the dietary recommendations and lifestyle considerations for Mr Dorji.", 5,
       [("Diet: regular meals at fixed times, no skipping (with insulin/ drugs); balanced plate - half vegetables, quarter whole grains (smaller portions of rice, prefer red rice/ whole grain), quarter protein (dal, beans, eggs, fish, lean meat); limit sugar, sweets, sweet drinks, fried/ fatty food, salt; fruit in moderation; plenty of water; involve wife (she cooks); refer to dietitian", 2.5),
        ("Lifestyle: at least 150 min/week moderate activity (30 min brisk walking 5 days), avoid long sitting; stop smoking/ doma, limit alcohol (hypoglycaemia); maintain healthy weight; take medicines as prescribed, self-monitor glucose, recognise hypo/ hyperglycaemia; foot care; regular check-ups (eyes, kidneys, BP, HbA1c), stress management", 2.5)],
       """Diet (teach Mr Dorji and especially his wife, who prepares the food; refer to a dietitian): eat three regular meals at fixed times and do not skip meals (to match insulin or tablets); use the plate method - half the plate non-starchy vegetables, a quarter whole grains or smaller portions of rice (red rice or mixed grains rather than large amounts of white rice), and a quarter protein (dal, beans, eggs, fish, lean meat); avoid sugar, sweets, sweetened tea and soft drinks; limit fried and fatty foods, butter and cheese-heavy dishes, and salt; take fruit in moderate portions; drink plenty of water; read labels where possible.
Lifestyle: be physically active - at least 150 minutes a week of moderate activity such as brisk walking for 30 minutes on most days, and avoid long periods of sitting (check glucose and carry a sweet in case of hypoglycaemia); maintain a healthy weight and waist size; stop smoking or chewing tobacco/ doma and limit alcohol (it can cause hypoglycaemia); take medicines or insulin exactly as prescribed and learn to check blood glucose; recognise and treat signs of low and high blood sugar; care for the feet daily; manage stress and sleep well; attend regular follow-up for HbA1c, blood pressure, cholesterol, eye, kidney and foot checks."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. What is tuberculosis, and what type of TB is Mr Nado suffering from?", 2,
       [("TB: infectious disease caused by Mycobacterium tuberculosis (acid-fast bacillus), spread through the air (droplet nuclei), mainly affecting the lungs but any organ", 1),
        ("Mr Nado: (active) pulmonary tuberculosis - probably a new case, mainly left lung (bronchial breath sounds, crackles); to be confirmed by sputum/ GeneXpert and X-ray", 1)],
       """Tuberculosis is a chronic infectious disease caused by Mycobacterium tuberculosis, an acid-fast bacillus. It spreads through the air when a person with infectious lung TB coughs or sneezes droplet nuclei that others inhale. It mainly affects the lungs (pulmonary TB) but can affect any organ (extrapulmonary TB - lymph nodes, pleura, spine, meninges).
Mr Nado has active pulmonary tuberculosis (probably a new case), mainly involving the left lung - productive cough, weight loss, night sweats and fatigue for three months, positive PPD, and bronchial breath sounds with crackles over the left lung. It is to be confirmed by sputum examination (GeneXpert/ smear) and chest X-ray."""),
    it("2. Sputum for AFB (acid-fast bacilli) has been ordered. When is the best time to collect the specimen? Can sputum that contains saliva be sent to the laboratory?", 3,
       [("Best time: early morning on waking, before eating/ drinking (secretions pooled overnight); spot sample at the visit plus early morning sample (2 samples)", 1.5),
        ("Saliva is not acceptable - sputum must be thick mucopurulent material coughed up from deep in the lungs (after rinsing the mouth with water, deep breaths, strong cough); salivary specimen gives false negatives - rejected/ repeat; collect in a sterile, labelled, leak-proof container, in open air/ ventilated area", 1.5)],
       """Best time: early morning, soon after waking and before eating or drinking, because secretions collect in the airways overnight and give the highest yield of bacilli. Usually two samples are collected: a spot sample when the patient is seen and an early-morning sample the next day (as the laboratory/ programme advises).
Saliva is not acceptable. A good specimen is thick, mucoid or purulent sputum (about 3-5 ml) coughed up from deep in the lungs. Saliva comes from the mouth, contains few or no bacilli and gives false-negative results, so the laboratory rejects it and a repeat sample is needed. The nurse should explain how to produce sputum: rinse the mouth with water (no toothpaste), take two or three deep breaths, cough strongly from the chest, and spit into a sterile, wide-mouthed, labelled, leak-proof container, in the open air or a well-ventilated area away from others; close the lid tightly and send it promptly."""),
    it("3. In what kind of isolation must this patient be placed, and why?", 5,
       [("Airborne isolation (airborne precautions) in addition to standard precautions", 1),
        ("Why: TB spreads by airborne droplet nuclei (1-5 µm) that stay suspended in air for long periods and reach the alveoli; he has probable infectious cavitary/ smear-positive pulmonary TB with cough", 1.5),
        ("How: single room (airborne infection isolation/ negative pressure, at least 6-12 air changes per hour, or well-ventilated room with windows open, door closed); staff wear fitted N95 respirators; patient wears surgical mask when outside room/ with visitors, cough etiquette; limit visitors and transport", 1.5),
        ("Duration: until no longer infectious - usually after about 2 weeks of effective treatment with clinical improvement and negative/ converting sputum smears, or TB excluded", 1)],
       """Mr Nado should be placed in airborne isolation (airborne precautions in addition to standard precautions).
Why: pulmonary TB spreads through the air. When he coughs, tiny droplet nuclei (1-5 µm) containing bacilli are released; they stay suspended in the air for hours, move with air currents and are inhaled deep into the alveoli of other people. With a productive cough and extensive lung signs he is likely to be infectious to other patients, staff and visitors.
How: a single room - ideally an airborne infection isolation room with negative pressure and at least 6-12 air changes per hour, or otherwise a well-ventilated single room with windows open and the door closed, away from vulnerable patients (HIV, children); staff wear fitted N95 (or FFP2) respirators when entering; the patient wears a surgical mask when outside the room or when others are present and follows cough etiquette (cover the mouth, use tissues, dispose of sputum safely); visitors and movement are limited.
Duration: until he is no longer infectious - usually after about two weeks of effective treatment with clinical improvement and smear conversion (or until TB is ruled out)."""),
    it("4. Is pulmonary tuberculosis contagious? How can you prevent the spread of tuberculosis infection in the community? Do his child and wife require prophylaxis?", 10,
       [("Yes - pulmonary TB (especially smear-positive, with cough) is contagious through the air; one untreated patient may infect 10-15 people a year; becomes non-infectious soon after effective treatment", 2),
        ("Prevention in community: early case finding and diagnosis (cough > 2 weeks), prompt complete treatment with DOT; cough etiquette, masks, sputum disposal; ventilation and sunlight in homes/ public places; BCG at birth; contact tracing and screening; health education to reduce stigma; nutrition, HIV testing, avoid smoking/ alcohol", 4),
        ("Contacts: wife and child are household contacts - screen both (symptoms, examination, X-ray/ tests) to exclude active TB; if active TB, treat fully", 1.5),
        ("Child (under 5 especially): TB preventive treatment after active TB excluded (e.g. isoniazid 6 months or 3HP/ 3HR as per national guideline); wife: preventive treatment may be given after excluding active TB (WHO recommends for household contacts; essential if HIV-positive), otherwise follow-up and report symptoms", 2.5)],
       """Yes. Pulmonary tuberculosis is contagious, especially when the sputum contains bacilli and the patient is coughing. It spreads through the air by droplet nuclei; an untreated infectious patient can infect about 10-15 people a year, mostly close contacts. Infectiousness falls quickly once effective treatment starts.
Preventing spread in the community:
1. Early detection: anyone with a cough of more than two weeks, fever, night sweats or weight loss should be tested (sputum, GeneXpert); trace and screen contacts.
2. Prompt, complete treatment of every case with directly observed treatment, so that patients become non-infectious and drug resistance is prevented.
3. Cough etiquette and infection control: cover the mouth when coughing, wear a mask in the early weeks, spit into a closed container and dispose of sputum safely (burn or bury, or disinfect).
4. Good ventilation and sunlight in homes, schools, buses and health facilities; avoid overcrowding.
5. BCG vaccination of newborns (protects young children against severe forms such as TB meningitis).
6. Health education to reduce stigma and encourage testing and adherence; good nutrition; HIV testing; avoiding smoking and alcohol abuse; control of diabetes.
Prophylaxis for the wife and child: both are household contacts and must first be screened (symptoms, examination, chest X-ray or other tests) to rule out active TB - anyone with active TB needs full treatment, not prophylaxis. The child, especially if under 5 years, should receive TB preventive treatment once active TB is excluded (for example isoniazid daily for 6 months, or a shorter rifamycin-based regimen such as 3HP or 3HR, according to the national guideline), and BCG status should be checked. WHO also recommends that preventive treatment may be given to adult household contacts such as his wife after active TB is excluded (it is essential if she is HIV-positive); in any case she should be followed up and taught to report symptoms early."""),
    it("5. What category of drugs will be used to treat this patient's tuberculosis?", 5,
       [("First-line anti-TB drugs for a new patient (formerly 'Category I' under DOTS): isoniazid (H), rifampicin (R), pyrazinamide (Z), ethambutol (E)", 2),
        ("Regimen 2HRZE/4HR: intensive phase 2 months HRZE, continuation phase 4 months HR, daily fixed-dose combinations by weight, under DOT", 2),
        ("If rifampicin resistance (GeneXpert) - drug-resistant TB regimen (second-line drugs); give pyridoxine with isoniazid; monitor side effects (hepatitis, red urine, vision with ethambutol)", 1)],
       """Mr Nado is a new patient with pulmonary TB, so he will be treated with the first-line anti-tuberculosis drugs - the new-patient regimen (called 'Category I' under the older WHO DOTS classification used in 2015):
- Intensive phase: 2 months of isoniazid (H), rifampicin (R), pyrazinamide (Z) and ethambutol (E) daily.
- Continuation phase: 4 months of isoniazid and rifampicin daily.
This is written 2HRZE/4HR, given as weight-based fixed-dose combination tablets under directly observed treatment. If testing (e.g. GeneXpert) shows rifampicin resistance, he would instead receive a drug-resistant (MDR/RR-TB) regimen with second-line drugs. Pyridoxine is often given with isoniazid to prevent neuropathy, and he is monitored for side effects (hepatitis, orange-red urine with rifampicin, visual problems with ethambutol, joint pain with pyrazinamide)."""),
    it("6. What is DOT (directly observed therapy)? Discuss a discharge plan for Mr Nado.", 10,
       [("DOT: a trained health worker or treatment supporter (or family/ community volunteer) watches the patient swallow every dose and records it, throughout treatment; ensures adherence, cure, prevents resistance and relapse; part of the DOTS strategy", 3),
        ("Discharge - medication: name, dose, timing, full 6 months even if feeling better, never stop/ skip; DOT centre near home (Trashigang), treatment card; side effects to report (jaundice, vomiting, rash, vision change, numbness), red urine is harmless", 3),
        ("Infection control at home: cough etiquette, mask in the first weeks, ventilated room, sleep separately initially, sputum disposal; contacts (wife, child) screened and preventive treatment", 2),
        ("Follow-up and health: sputum tests at end of month 2, 5, 6; clinic visits; nutritious diet, rest, gradual activity, no smoking/ alcohol; HIV test; support for stigma/ work; referral to community health worker", 2)],
       """DOT (directly observed therapy/ treatment): a trained health worker, or a trained treatment supporter such as a community volunteer or family member, watches the patient swallow every dose of anti-TB medicine and records it on the treatment card, for the whole course. It ensures adherence, cures the patient, prevents relapse and the development of drug-resistant TB, and is a key element of the WHO DOTS strategy. (Video-observed treatment is a newer option.)
Discharge plan for Mr Nado:
1. Medication: explain each drug, the dose and timing (daily, on an empty stomach or as advised), that treatment lasts at least 6 months and must not be stopped or skipped even when he feels well; arrange DOT at the health facility nearest his home in Trashigang and hand over the treatment card and referral; explain side effects to report at once (yellow eyes, persistent vomiting, rash, blurred vision or colour-vision change, numbness, hearing loss) and that orange-red urine is harmless.
2. Infection control at home: cover mouth and nose when coughing, wear a mask in the first weeks, sleep in a separate well-ventilated room if possible until no longer infectious, open windows, dispose of sputum safely; avoid crowded places early in treatment.
3. Contacts: bring his wife and child for screening and preventive treatment as advised.
4. Follow-up: attend clinic visits and sputum examinations (at the end of the intensive phase and later as scheduled) and weight checks; HIV testing and counselling if not done.
5. Healthy living: nutritious diet with enough protein and calories to regain weight, adequate rest with gradual return to activity and work, no smoking, alcohol or doma; manage stress.
6. Psychosocial support: counselling to reduce stigma, information for family and employer, and contact with the local health worker for support."""),
    it("7. List five applicable nursing diagnoses for this patient.", 5,
       [("Impaired gas exchange related to lung tissue damage/ secretions, evidenced by SpO2 83%, RR 26", 1),
        ("Ineffective airway clearance related to purulent secretions and fatigue", 1),
        ("Imbalanced nutrition: less than body requirements related to anorexia/ increased metabolism, evidenced by weight loss of 20 pounds", 1),
        ("Risk for spread of infection (to family/ others) related to airborne transmission", 1),
        ("Fatigue/ activity intolerance; deficient knowledge about disease and treatment; risk for non-adherence; anxiety/ social isolation (any one)", 1)],
       """1. Impaired gas exchange related to destruction of lung tissue and secretions, as evidenced by SpO2 83%, respiration 26/minute and the need for oxygen.
2. Ineffective airway clearance related to thick purulent secretions and weakness, as evidenced by productive cough and crackles.
3. Imbalanced nutrition: less than body requirements related to anorexia, fatigue and increased metabolic demands, as evidenced by a weight loss of 20 pounds in three months.
4. Risk for infection (spread to others) related to airborne transmission of M. tuberculosis to his family, other patients and staff.
5. Fatigue/ activity intolerance related to chronic infection, hypoxia and poor nutrition.
Others: deficient knowledge about TB, treatment and prevention; risk for ineffective health management (non-adherence to a long treatment); anxiety and social isolation related to the diagnosis, stigma and isolation."""),
    it("8. Develop a nursing care plan for Mr Nado.", 10,
       [("Format: assessment (subjective/ objective data) - nursing diagnosis - goal/ expected outcome (measurable) - interventions with rationale - evaluation", 2),
        ("Impaired gas exchange: goal SpO2 ≥ 92-94%, RR 12-20 within 24-48 h; interventions - semi-/ high Fowler's position, oxygen as prescribed and titrated, monitor vitals/ SpO2, deep breathing, conserve energy; evaluate", 2.5),
        ("Airway clearance and infection spread: fluids 2-3 L/day, effective coughing, sputum collection; airborne isolation, N95, patient mask, give anti-TB drugs under DOT, teaching cough etiquette", 2.5),
        ("Nutrition/ fatigue/ knowledge: high-calorie high-protein diet, small frequent meals, weigh weekly, rest periods; teaching about disease, drugs, side effects, adherence; evaluate weight gain, understanding, no secondary cases", 3)],
       """Assessment: subjective - productive cough with purulent sputum, fatigue, night sweats, loss of 20 pounds in three months; objective - RR 26/minute, SpO2 83% on room air, HR 89, temperature 37.3 °C, bronchial breath sounds and crackles in the left lung, diminished breath sounds on the right, positive PPD.
1. Nursing diagnosis: impaired gas exchange related to lung tissue damage and secretions, as evidenced by SpO2 83% and RR 26/minute.
Goal: SpO2 92-94% or above and RR 12-20/minute within 24-48 hours, with no signs of respiratory distress.
Interventions (rationale): position in semi- or high Fowler's (improves lung expansion); give oxygen by nasal prongs as prescribed and titrate to target SpO2 (corrects hypoxaemia); monitor RR, SpO2, HR, colour and level of consciousness every 1-4 hours (early detection of deterioration); teach deep breathing and pursed-lip breathing (improves ventilation); cluster care and allow rest (reduces oxygen demand).
Evaluation: SpO2 and RR within the goal; patient breathing comfortably.
2. Nursing diagnosis: ineffective airway clearance related to thick purulent secretions.
Goal: patient coughs up secretions effectively and the chest becomes clearer.
Interventions: encourage 2-3 litres of fluid a day unless restricted (thins secretions); teach effective coughing and give a sputum cup with lid; collect sputum specimens correctly; give anti-TB drugs on time under direct observation (treats the cause).
Evaluation: easier expectoration, fewer crackles.
3. Nursing diagnosis: risk for spread of infection related to airborne transmission.
Goal: no transmission to others; patient demonstrates cough etiquette.
Interventions: airborne isolation room with good ventilation; staff wear N95 respirators; patient wears a surgical mask outside the room; teach covering coughs and safe sputum disposal; limit visitors; arrange contact screening of wife and child.
Evaluation: precautions followed; contacts screened.
4. Nursing diagnosis: imbalanced nutrition, less than body requirements, and fatigue.
Goal: patient eats at least 75% of meals and begins to regain weight; tolerates gradual activity.
Interventions: high-calorie, high-protein diet in small frequent meals, with the dietitian; oral hygiene before meals; weigh weekly; plan rest periods and gradually increase activity.
Evaluation: improving appetite and weight, less fatigue.
5. Nursing diagnosis: deficient knowledge about TB and its treatment.
Goal: patient and wife explain the disease, the 6-month treatment, side effects and prevention before discharge.
Interventions: health teaching in simple language with leaflets; explain DOT, side effects and the importance of completing treatment; involve the family; use teach-back.
Evaluation: patient states the treatment plan correctly and agrees to DOT."""),
])
PATTERN = STANDARD
