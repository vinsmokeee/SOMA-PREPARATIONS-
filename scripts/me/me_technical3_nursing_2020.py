"""ME Technical Paper III (Subject Specialisation Paper), Nursing, BCSE 2020 (exam held 27 Feb 2021) - real paper (PDF sent by
the founder, 1 Dec 2026). Standard pattern, same as the 2025 Nursing paper (the latest), so it is ADDED to the pattern.
The 2020 layout already matches it (30 MCQ x 1, 4 SAQ x 5 with parts, two 50-mark cases): no marks changed. Case I has
five 10-mark questions; Case II has eight questions of 5/8/2/5/10/10/5/5 marks (= 50, kept as printed).
Figures: MCQ 22 ECG rhythm strip (public/papers/me/tech3-nursing-2020-ecg.png, the paper's own picture); short answer 4
oxygen devices A, B, C (public/papers/me/tech3-nursing-2020-oxygen.png, with the paper's small printed labels: B
'metal piece conforms to shape of nose, exhalation ports, strap, from oxygen source'; C 'one-way expiratory valve,
one-way inspiratory valve, oxygen tubing, reservoir bag' - read from a low-resolution picture).
Small fixes to the printed wording: MCQ 6 'assessment ... are' -> 'checks ... are'; MCQ 10 'interventions was' ->
'interventions were'; MCQ 12 'evaluate' -> 'evaluates'; MCQ 15 'action' -> 'actions'; MCQ 23 'All of the statement ...
is correct' -> 'All of the following statements ... are correct', 'KCL' -> 'KCl'; MCQ 25 'statement' -> 'statements';
MCQ 26 'recommended the patient about the diet' -> 'recommended a diet'; MCQ 30 'the indicative' -> 'indicative'.
Short answer 1 intro 'mutual consent of all patients involved' -> 'all parties involved'; Case I 'There are hardly any',
'an increase number of nurses ... with proportion to increase number of patient admission' tidied; Case II vital signs retyped.
Replaced by new MCQs (marked new): 2 (flawed stem - PTH falls in hypoPARAthyroidism, not hypothyroidism), 11 (all four
options are used to assess tube-feeding tolerance - no single EXCEPT answer), 18 (tonic-clonic seizure 'first' action -
'check breathing' and 'remove objects' both defended in sources), 20 (fundal height 30 cm at 28 weeks lies at the edge
of the usual +/-2 cm range - 'large' and 'normal' both defensible).
Repeats (not loaded, recorded as appearances): MCQ 9 (Apgar timing) = Nursing 2021 MCQ 6, same question. MCQ 9 is not
padded with a new question, so Part I has 29 MCQs here.
Similar topics only (kept): seizure care (2025), informed consent (other years' SAQs), leadership styles (2021 new MCQ),
phototherapy (2025 SAQ), hypovolaemic shock signs (2021 new MCQ - a different question).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Nursing): BCSE 2020, batch 1"
GROUP_TAG = "nursing2020"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "nursing"
ADDS_TO_PAPER = True  # 2025 is the latest Nursing paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Nursing"

MCQ = r"""[
{"n": 1, "stem": "The primary treatment for Type I diabetes is", "opts": ["Dietary modification", "Exercise and active life style", "Oral Diabetes Medication therapy", "Insulin replacement therapy"]},
{"n": 2, "stem": "In hypothyroidism, there is a decrease in Parathyroid hormone (PTH) and this leads to", "opts": ["Hypocalcemia", "Hyponatremia", "Hypercalcemia", "Hypernatremia"]},
{"n": 3, "stem": "All are examples of primary prevention of diseases EXCEPT", "opts": ["Nutritional counselling", "Hypertension screening", "Maintaining weight", "Regular exercise program"]},
{"n": 4, "stem": "The most common symptoms of Covid-19 are", "opts": ["fever, productive cough and chest pain.", "fever, dry cough and diarrhea.", "fever, shortness of breath and headache.", "fever, dry cough and tiredness."]},
{"n": 5, "stem": "A nurse who is taking care of infants undergoing phototherapy treatment needs to observe all EXCEPT", "opts": ["Eye patches are in place", "Hyperthermia", "Dehydration", "Monitor serum bilirubin every half an hour"]},
{"n": 6, "stem": "The neurovascular assessment a nurse must perform for the patient with a fracture injury to identify “compartment Syndrome” are", "opts": ["colour, pain, temperature, pulses and sensation.", "pain, pulses, drowsiness, lethargy and disorientation.", "drowsiness, disorientation, pulses and headache.", "colour, temperature, pulses and disorientation"]},
{"n": 7, "stem": "BCG vaccine which is primarily used against tuberculosis is", "opts": ["killed vaccine", "live attenuated vaccine", "toxoid", "immunoglobulin"]},
{"n": 8, "stem": "The nursing diagnosis which is the second step of nursing process is very important during patient care because it", "opts": ["helps in documentation of nursing process.", "is required by Law.", "draws conclusion regarding patient’s specific needs.", "is a tool to communicate with the patient and the family."]},
{"n": 9, "stem": "A male baby was delivered spontaneously following a term pregnancy. Apgar scores are 8 and 9 respectively. When is the APGAR score taken?", "opts": ["Immediately after birth and at 30 minutes after birth.", "At 1 minute after birth and at 5 minutes after birth.", "At 5 minutes after birth and at 30 minutes after birth.", "Immediately after birth and at 5 minutes after birth."]},
{"n": 10, "stem": "In nursing process, the purpose of planning is to", "opts": ["formulate nursing diagnoses.", "carry out selected nursing interventions.", "formulate goals/objectives.", "determine if interventions was effective and efficient."]},
{"n": 11, "stem": "All are nursing interventions for assessing intolerance to tube feeding EXCEPT", "opts": ["Assess the abdomen for distention", "Auscultate bowel sounds", "Palpate the abdomen to assess for tenderness", "Aspirate with syringe and check the contents"]},
{"n": 12, "stem": "The “Glasgow Coma Scale” which is used to assess the level of consciousness of the patient evaluate which of the following three areas?", "opts": ["Eye opening, orientation to time and place, and best motor response.", "Verbal response, best motor response, and orientation to time and place.", "Eye opening, verbal response, and best motor response.", "None of the above."]},
{"n": 13, "stem": "The only IV fluid that can be administered with blood is", "opts": ["Normal Saline", "Dextrose Solutions", "Lactated Ringer’s Solutions", "None of the above"]},
{"n": 14, "stem": "The most important nursing rationale for measuring and recording of accurate intake and output is to", "opts": ["estimate fluid balance.", "monitor cardiac load.", "monitor nutritional balance.", "restrict fluid intake."]},
{"n": 15, "stem": "Which of the following action should a nurse implement for a patient scheduled for magnetic resonance imaging (MRI)?", "opts": ["Shave the groin for insertion of a femoral catheter.", "Remove all metal-containing objects from the patient.", "Keep the patient NPO (nothing by mouth) for 6 hours before the test.", "Instruct the patient in inhalation techniques for the administration of the radioisotope."]},
{"n": 16, "stem": "The laboratory test that will be ordered for a patient with hypoxia is", "opts": ["Hematocrit", "Sputum analysis", "Arterial blood gas analysis (ABG)", "Hormone analysis"]},
{"n": 17, "stem": "The most common contributing factor for pressure ulcer formation is", "opts": ["Intracranial pressure", "Chronic wound", "High loading pressure", "Malnutrition"]},
{"n": 18, "stem": "A patient is having a generalized tonic clonic seizure. Which of the following should a nurse do FIRST?", "opts": ["Check patient’s breathing.", "Remove objects from patient’s surrounding.", "Place a tongue blade in patient’s mouth.", "Restrain the patient."]},
{"n": 19, "stem": "The nurse is caring for a patient who just returned from the recovery room after undergoing abdominal surgery. The nurse should monitor for which early sign of hypovolemic shock?", "opts": ["Sleepiness", "Increased pulse rate", "Increased depth of respiration", "Increased orientation to surroundings"]},
{"n": 20, "stem": "The nurse is performing an assessment of a pregnant mother who is at 28 weeks of gestation. The nurse measures the fundal height in centimeters and notes that the fundal height is 30 cm. How should the nurse interpret this finding?", "opts": ["The patient is measuring large for gestational age.", "The patient is measuring small for gestational age.", "The patient is measuring normal for gestational age.", "More evidence is needed to determine size for gestational age."]},
{"n": 21, "stem": "The nurse working in emergency department is assigned to triage patients. The nurse should assign priority to which patient?", "opts": ["A patient complaining of muscle aches, a headache, and history of seizures.", "A patient who twisted his ankle when playing football and requesting medication for pain.", "A patient with a minor laceration on the index finger sustained while cutting vegetables.", "A patient with chest pain."]},
{"n": 22, "stem": "A patient who experienced a myocardial infarction is being monitored via cardiac monitor. The nurse noted a sudden onset of this cardiac rhythm on the monitor (refer to figure). Which is the immediate nursing implementation that must be undertaken?", "opts": ["Takes the patient’s blood pressure.", "Initiates cardiopulmonary resuscitation (CPR).", "Places a nitroglycerin tablet under the patient’s tongue.", "Continues to monitor the patient and then contact the doctor."]},
{"n": 23, "stem": "A patient with hypokalemia is prescribed intravenous Potassium chloride (KCL) administration. All of the statement regarding administration of IV KCL is correct EXCEPT", "opts": ["Prepare for a bolus administration.", "Ensure the preparation is labeled.", "Monitor IV site for infiltration or phlebitis.", "Monitor urine output."]},
{"n": 24, "stem": "What is the immediate action a nurse must perform when there is a presence of umbilical cord protruding from the vagina during delivery process?", "opts": ["Gently push the cord into the vagina.", "Place the patient in Trendelenburg position.", "Inform the doctor on call.", "Call the delivery room to notify the staff that the patient will be transported immediately."]},
{"n": 25, "stem": "Which of the following statement is INCORRECT about heart rate?", "opts": ["Pain increases heart rate", "Hemorrhages increase heart rate", "Heart rate increases with old age", "When blood pressure is low, heart rate is usually increased"]},
{"n": 26, "stem": "The nurse is caring for a patient with liver cirrhosis. To minimize the effects of the disorder, the nurse recommended the patient about the diet that is high in Thiamine. Which food from the list should the nurse encourage the patient to take?", "opts": ["Milk", "Chicken", "Broccoli", "Legumes"]},
{"n": 27, "stem": "The process of tapping the patient’s skin to assess underlying structures and to determine the presence of vibration is", "opts": ["Auscultation", "Inspection", "Percussion", "Palpation"]},
{"n": 28, "stem": "A doctor orders 1000 mL of normal saline (NS) to be infused over 12 hours. The drop factor is 15 drops/mL. At what drop per minute should the nurse set the flow rate? Record your answer to the nearest whole number", "opts": ["21", "26", "29", "15"]},
{"n": 29, "stem": "The nurse admits a child with pyloric stenosis in the ward. On assessment, which symptom would the nurse expect to ask the parent about the child’s condition?", "opts": ["Watery diarrhea", "Projectile vomiting", "Increased urine output", "Vomiting large amounts of bile"]},
{"n": 30, "stem": "Which sign is the indicative of infection when the nurse is assessing the casted extremity of a patient?", "opts": ["Dependent edema", "Diminished distal pulse", "Presence of a “hot spot” on the cast", "Coolness and pallor of the extremity"]}

]
"""
FIX = {
    6: {"stem": "The neurovascular checks a nurse must perform for the patient with a fracture injury to identify “compartment syndrome” are"},
    10: {"opts": ["formulate nursing diagnoses.", "carry out selected nursing interventions.", "formulate goals/objectives.", "determine if interventions were effective and efficient."]},
    12: {"stem": "The “Glasgow Coma Scale”, which is used to assess the level of consciousness of the patient, evaluates which of the following three areas?"},
    15: {"stem": "Which of the following actions should a nurse implement for a patient scheduled for magnetic resonance imaging (MRI)?"},
    22: {"stem": "A patient who experienced a myocardial infarction is being monitored via cardiac monitor. The nurse noted a sudden onset of this cardiac rhythm on the monitor (refer to figure). Which is the immediate nursing implementation that must be undertaken?",
         "image": "/papers/me/tech3-nursing-2020-ecg.png"},
    23: {"stem": "A patient with hypokalemia is prescribed intravenous potassium chloride (KCl). All of the following statements regarding administration of IV KCl are correct EXCEPT"},
    25: {"stem": "Which of the following statements is INCORRECT about heart rate?"},
    26: {"stem": "The nurse is caring for a patient with liver cirrhosis. To minimize the effects of the disorder, the nurse recommended a diet that is high in thiamine. Which food from the list should the nurse encourage the patient to take?"},
    30: {"stem": "Which sign is indicative of infection when the nurse is assessing the casted extremity of a patient?"},
}
KEY = {
    1: ("d", "Type 1 diabetes is absolute insulin deficiency (beta-cell destruction), so insulin replacement is the primary treatment; diet and exercise support it."),
    3: ("b", "Screening (e.g. for hypertension) finds disease early - secondary prevention. Counselling, weight control and exercise prevent disease - primary prevention."),
    4: ("d", "WHO lists fever, dry cough and tiredness as the most common COVID-19 symptoms."),
    5: ("d", "Eye patches, temperature (hyperthermia) and hydration are watched all the time; serum bilirubin is checked every 12-24 hours as ordered, not every half hour."),
    6: ("a", "Neurovascular checks (the Ps): colour, pain (out of proportion, on passive stretch), temperature, pulses, sensation (and movement)."),
    7: ("b", "BCG is a live attenuated strain of Mycobacterium bovis."),
    8: ("c", "A nursing diagnosis is a clinical judgement drawing conclusions about the patient's specific needs/ problems, which guide the plan."),
    10: ("c", "Planning sets priorities, goals/ expected outcomes and chooses interventions; diagnosis, implementation and evaluation are other steps."),
    12: ("c", "The GCS scores eye opening (4), verbal response (5) and best motor response (6)."),
    13: ("a", "Only 0.9% normal saline is given with blood; dextrose causes haemolysis and Ringer's lactate (calcium) can cause clotting."),
    14: ("a", "Accurate intake and output records are kept mainly to estimate fluid balance."),
    15: ("b", "MRI uses a strong magnet: all metal objects (jewellery, pins, some implants) must be removed and implants checked."),
    16: ("c", "Arterial blood gas analysis measures PaO2, PaCO2 and pH - the test for hypoxia (with pulse oximetry)."),
    17: ("c", "Pressure ulcers are caused mainly by sustained high pressure (loading) on tissue over a bony prominence; malnutrition only adds to the risk."),
    19: ("b", "A rising pulse (tachycardia) is an early compensatory sign of hypovolaemia; blood pressure falls later."),
    21: ("d", "Chest pain may be an acute coronary syndrome - life-threatening, so it is seen first."),
    22: ("b", "The strip shows a chaotic ventricular rhythm (ventricular fibrillation/ pulseless polymorphic VT) after an MI: confirm no response/ no pulse, call for help and start CPR at once, with defibrillation as soon as possible."),
    23: ("a", "IV potassium chloride is never given as a bolus or IV push (can cause cardiac arrest); it is diluted and infused slowly with a pump."),
    24: ("b", "With a prolapsed cord the nurse relieves pressure on the cord at once - Trendelenburg (or knee-chest) position and lifting the presenting part - and calls for help; never push the cord back."),
    25: ("c", "Resting heart rate does not rise with old age (maximum heart rate falls); pain, haemorrhage and low blood pressure raise the heart rate."),
    26: ("d", "Legumes (beans, lentils, peas) are a good source of thiamine (vitamin B1), with pork and whole grains; milk, chicken and broccoli have little."),
    27: ("c", "Percussion is tapping the skin to make vibrations and sounds that show the size, density and position of underlying structures."),
    28: ("a", "1000 mL x 15 drops/mL / (12 x 60) min = 15000 / 720 = 20.8, about 21 drops/min."),
    29: ("b", "Pyloric stenosis causes non-bilious projectile vomiting after feeds (with dehydration and less urine)."),
    30: ("c", "A warm 'hot spot' on the cast suggests infection underneath; oedema, weak pulse, coolness and pallor point to impaired circulation."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "After a total thyroidectomy, a patient's parathyroid hormone falls. Which electrolyte imbalance should the nurse watch for?", ["Hypocalcaemia", "Hyponatraemia", "Hypercalcaemia", "Hypernatraemia"], "a",
            "Parathyroid hormone raises blood calcium; when it falls (damage to the parathyroid glands) hypocalcaemia follows - tingling, cramps, positive Chvostek's and Trousseau's signs."),
    new_mcq(2, T, "Before giving an intermittent nasogastric tube feeding to an adult, the nurse's first action is to", ["Give the feed quickly to prevent clogging", "Confirm the tube position, e.g. by aspirating and testing the pH of the contents", "Lay the patient flat", "Flush the tube with 200 ml of water"], "b",
            "Tube position must be confirmed before every feed (aspirate pH 5.5 or less, or X-ray) to avoid feeding into the lungs; the head is raised 30-45 degrees and the feed given slowly."),
    new_mcq(3, T, "During a generalised tonic-clonic seizure, which action by the nurse is CORRECT?", ["Hold the patient's arms and legs down", "Put a padded tongue blade between the teeth", "Protect the head and move hard objects away, then turn the patient on the side when the jerking stops", "Give oral fluids to prevent dehydration"], "c",
            "Protect from injury (cushion the head, move objects away, loosen tight clothing) and turn to the side (recovery position) to keep the airway clear; never restrain or put anything in the mouth."),
    new_mcq(4, T, "Between about 20 and 36 weeks of pregnancy, the fundal height in centimetres is expected to be about equal to", ["The number of weeks of gestation", "Half the number of weeks of gestation", "The mother's weight in kilograms", "Twice the number of weeks of gestation"], "a",
            "McDonald's rule: between about 20 and 36 weeks the fundal height in cm roughly equals the weeks of gestation (within about 2 cm)."),
    saq(1, T, """Consent is the voluntary authorization by a patient or the patient’s family who is a legally recognized representative to do something to the patient. It is based on the mutual consent of all parties involved, and the key to true and valid consent is patient comprehension. Consent may be given orally or in writing.
a) Why is obtaining consent from patient or family important before starting any medical procedures? (2 marks)
b) To ensure that a patient or family has given an informed consent, what are some of the points that the nurse should be very clear of before the party signs the consent form? (3 marks)""",
        [("a) Any two (1 each): respects the patient's autonomy/ right to decide; legal protection - a procedure without consent can be assault/ battery; ethical requirement - patient understands risks, benefits, alternatives; builds trust and cooperation", 2),
         ("b) Any six (0.5 each): the doctor has explained the procedure, its purpose, risks, benefits and alternatives (and the risk of refusing); patient/ family understood (in their own language, interpreter if needed); consent is voluntary - no pressure; patient is competent/ an adult (or the legal guardian signs for a minor/ incapable patient); not sedated/ under drugs; patient knows he can withdraw at any time; questions answered; correct procedure, site and patient on the form; nurse witnesses the signature and documents", 3)],
        """a) Consent is important because it respects the patient's right to make decisions about his or her own body (autonomy); because doing a procedure without valid consent is legally assault or battery and exposes the nurse, doctor and hospital to legal action; because it ensures the patient knows the risks, benefits and alternatives before agreeing (an ethical duty); and because an informed patient trusts the team and cooperates better.
b) Before the form is signed the nurse should be clear that: the doctor (the person doing the procedure) has explained the nature and purpose of the procedure, its risks, expected benefits, alternatives and the risk of refusing; the patient or family has understood the explanation, in a language they understand (an interpreter is used if needed) and their questions have been answered; the consent is given voluntarily, without force or pressure; the patient is competent to consent - an adult of sound mind and not under the effect of sedatives, opioids or alcohol - or, for a minor or an incapable patient, the legally recognised representative signs; the patient knows that consent can be withdrawn at any time; the form names the correct patient, procedure and site; and the nurse witnesses the signature (confirming identity and voluntariness) and documents it. If the patient seems not to understand, the nurse tells the doctor before the procedure."""),
    saq(2, T, "What are the common causes of nursing negligence? What are the nursing interventions that will prevent nurses from legal implications?",
        [("Causes (any five, 0.5 each): medication errors (wrong drug, dose, patient, route, time); failure to monitor/ assess and report changes; failure to follow standards/ protocols and doctor's orders; poor or missing documentation; patient falls/ injury; burns, wrong-site procedures, retained swabs; infection control lapses; equipment misuse; failure to communicate/ hand over; acting beyond scope of practice", 2.5),
         ("Prevention (any five, 0.5 each): know and follow the scope of practice, policies and standards; the rights of medication administration and double checks; accurate, timely documentation; informed consent; good communication with patients and team, clear handover; report changes and incidents promptly; safety measures (side rails, fall-risk checks, identification bands); continuing education and competence; question unclear orders; respect confidentiality and patients' rights; professional indemnity/ registration", 2.5)],
        """Negligence is failure to give the care that a reasonably careful nurse would give in the same situation, causing harm to the patient. Common causes are: medication errors (wrong drug, dose, route, time or patient); failure to assess, monitor and report changes in the patient's condition; not following standards, protocols or orders; poor, late or false documentation; patient falls and injuries (side rails left down, no fall-risk assessment); burns from hot packs, retained swabs, wrong-site procedures; breaks in infection control; using faulty equipment or equipment without training; poor communication and handover; and working beyond one's scope of practice.
Nurses can protect themselves and their patients by: knowing and following their scope of practice, hospital policies and nursing standards; following the rights of medication administration and double-checking high-alert drugs; documenting care accurately, promptly and honestly; making sure informed consent is obtained; communicating clearly with patients, families and the team, with a proper handover; reporting changes in condition and incidents promptly and following them up; using safety measures (identification bands, side rails, fall and pressure-area risk assessment); questioning unclear or wrong orders; keeping skills up to date through continuing education; respecting patients' rights and confidentiality; and keeping their registration valid."""),
    saq(3, T, """Mr Dorji, a diabetic patient on treatment, complains of dizziness, profuse sweating, tremors and palpitation. His random blood glucose is 58 mg/dL.
a) What is this acute complication of diabetes mellitus called? (1 mark)
b) What are the simple, non-pharmacological management of this patient? (4 marks)""",
        [("a) Hypoglycaemia (blood glucose below 70 mg/dL)", 1),
         ("b) If conscious and able to swallow: give 15-20 g fast-acting sugar (3-4 glucose tablets, half a glass/ 150-200 ml fruit juice or sweet drink, 1 tablespoon sugar or honey) (1.5); recheck blood glucose after 15 minutes and repeat if still below 70 mg/dL - the 15-15 rule (1); once normal, give a snack or meal with complex carbohydrate and protein (bread, biscuits, rice) (1); rest, stay with him and monitor; if unconscious nothing by mouth, recovery position and call for help (IV dextrose/ glucagon); find the cause and teach prevention (0.5)", 4)],
        """a) Hypoglycaemia - a blood glucose below about 70 mg/dL with adrenergic symptoms (sweating, tremor, palpitation, dizziness).
b) If Mr Dorji is conscious and can swallow, give 15-20 g of fast-acting carbohydrate at once - for example 3-4 glucose tablets, half a glass (150-200 ml) of fruit juice or a sweet drink, or one tablespoon of sugar or honey in water. Let him rest and stay with him. Recheck the blood glucose after 15 minutes; if it is still below 70 mg/dL, give another 15 g and recheck (the '15-15 rule'). Once the glucose is normal, give a snack or his next meal containing complex carbohydrate and protein (bread, biscuits, rice with dal) to prevent a recurrence. Monitor his level of consciousness and vital signs. If he becomes drowsy or unconscious, give nothing by mouth, place him in the recovery position and call for help (IV dextrose or glucagon is then given as ordered). Afterwards find the cause (missed meal, too much insulin or tablets, exercise, alcohol) and teach him and his family to recognise and treat hypoglycaemia and to carry sugar."""),
    saq(4, T, """Given below are pictures of various supplemental oxygen delivery devices.
a) What is the name of Device A? (1 mark)
b) What is the name of Device B? (1 mark)
c) What is the name of Device C? (1 mark)
d) How many litres of oxygen can be delivered with Device A? (1 mark)
e) What is the maximum litre of oxygen that can be delivered with Device C? (1 mark)""",
        [("a) Nasal cannula (nasal prongs)", 1),
         ("b) Simple face mask", 1),
         ("c) Non-rebreather mask (face mask with reservoir bag and one-way valves)", 1),
         ("d) 1-6 L/min (FiO2 about 24-44%)", 1),
         ("e) 15 L/min (usually 10-15 L/min, FiO2 about 60-90%)", 1)],
        """a) Device A is a nasal cannula (nasal prongs).
b) Device B is a simple face mask (with exhalation ports and a metal nose piece).
c) Device C is a non-rebreather mask - a face mask with a reservoir bag and one-way valves.
d) A nasal cannula delivers 1-6 litres of oxygen per minute (FiO2 about 24-44%; each litre adds about 4%). Higher flows dry the nasal mucosa without adding much oxygen.
e) A non-rebreather mask is run at 10-15 L/min, a maximum of 15 L/min, enough to keep the reservoir bag inflated; it gives about 60-90% oxygen.""", image="/papers/me/tech3-nursing-2020-oxygen.png"),
]
C1 = """CASE I
After passing civil service examination you are placed in inpatient department of a hospital. You observe things are very different from what you have expected. The nurses in the ward are only doing what the doctors instructed or ordered them to do. There is hardly any interaction between the nurses and patients.
In the last two years, there was an increase in the number of nurses in the wards in proportion to the increase in the number of patient admissions. The ward is managed by a senior staff nurse who is approachable and liked by all the nurses working with her.
Once you are settled in the new environment, you understood you just need to do the routine nursing functions like your colleagues at work. You knew that there are no opportunities for the nurses in the ward for professional development such as participating in workshops or attending continuous medical education. Life went on quietly for the nurses and changes in the nursing intervention for improvement of patient care were never thought of."""
C2 = """CASE II
Miss Yangchen, a 32-year-old who tested positive for Covid-19, is admitted in Covid Ward during your duty shift. You notice that she often wakes up in the middle of the night, crying and repeatedly stating that she is going to die. She complains of choking sensation, pounding heart, dizziness, chest pain and insomnia. Her vital signs are as follows:
BP 136/92 mmHg, R 20/min, HR 116/min, SpO2 94% on room air, T 98 °F
The doctor on call thinks she is having an anxiety attack and orders Tablet Diazepam 5 mg HS. You use therapeutic communication to approach her."""
Q += case("nursing2020", 1, T, C1, items=[
    ("1. Why is it important for nurses to be effective leaders? What are the qualities of an effective leader?", 10,
     [("Importance (any four): nurses lead patient care at the bedside and coordinate the team; improve quality and safety of care and outcomes; motivate staff, raise morale and reduce turnover; bring change and evidence-based practice; advocate for patients; good communication and teamwork; use resources well; develop juniors", 4),
      ("Qualities (any six, 1 each): vision and clear goals; good communication and listening; integrity, honesty, role model; emotional intelligence/ empathy; decision-making and problem-solving; motivating and empowering others/ delegation; knowledge and clinical competence; accountability; flexibility/ open to change and innovation; fairness, approachability; conflict management", 6)],
     """Why nurses must be effective leaders: nurses are with patients 24 hours a day and coordinate the care given by the whole team, so their leadership directly decides the quality and safety of care. Effective nurse leaders set standards and make sure they are followed, which improves patient outcomes and satisfaction; they motivate staff, build teamwork and morale and reduce burnout and turnover; they bring in change and evidence-based practice instead of routine 'doctor's-order-only' work (as in this ward); they advocate for patients and for the nursing profession; they use staff and resources efficiently; and they mentor and develop junior nurses.
Qualities of an effective leader: a clear vision and goals for the unit; good communication and active listening; integrity and honesty - a role model; emotional intelligence, empathy and approachability; sound clinical knowledge and competence; good decision-making and problem-solving; ability to motivate, empower and delegate; accountability for own and team's actions; openness to change, innovation and learning; fairness and respect for every staff member; and skill in managing conflict and stress."""),
    ("2. If you are appointed as the chief nurse of this hospital, what transformation will you make for the ward and patient care?", 10,
     [("Assess first: meet staff, study the ward's problems (routine, task-oriented care, no nurse-patient interaction, no CPD), set a shared vision", 2),
      ("Patient care: introduce the nursing process/ individual care plans and primary or team nursing; nurse-patient interaction, health education, discharge teaching; nursing standards, protocols, SOPs; patient-centred and evidence-based care", 3),
      ("Staff development: continuing nursing education, in-service training, workshops, CNE plan; mentoring/ preceptors; appraisal and recognition", 2.5),
      ("Quality: quality-improvement projects, audits, incident reporting, patient satisfaction surveys; regular staff meetings, shared decision-making; good collaboration with doctors; evaluate and sustain change (change theory, e.g. Lewin's unfreeze-change-refreeze)", 2.5)],
     """As chief nurse I would lead a planned change (Lewin: unfreeze - change - refreeze).
1. Understand the situation: meet the ward in-charge and nurses, observe practice, listen to their views and patients' complaints, and agree a shared vision of patient-centred, high-quality nursing care.
2. Change the way care is given: move from task-oriented, doctor's-order-only work to the nursing process - each patient assessed, with nursing diagnoses, an individual care plan, implementation and evaluation; introduce primary or team nursing so each nurse is responsible for named patients; encourage daily nurse-patient interaction, health education and discharge teaching; develop nursing standards, protocols and SOPs and make care evidence-based.
3. Develop the staff: start continuing nursing education and in-service teaching sessions (weekly topics, case presentations), send nurses to workshops and training in turn, set up mentoring/ preceptorship for new nurses, use performance appraisal and recognise good work.
4. Improve quality and teamwork: start quality-improvement projects and nursing audits (documentation, falls, pressure ulcers, infection), an incident-reporting system, patient-satisfaction surveys; hold regular staff meetings with shared decision-making; strengthen collaboration with doctors (ward rounds with nurses).
5. Sustain the change: monitor indicators, give feedback, support the ward in-charge (who is already liked) as a change champion, and make the new practices part of policy."""),
    ("3. According to “Behavioural Theories” what are the three styles of leadership? Explain each leadership style with examples related to nursing.", 10,
     [("Names the three styles (Lewin): autocratic (authoritarian), democratic (participative), laissez-faire (permissive)", 1),
      ("Autocratic: leader makes decisions alone, gives orders, close control, one-way communication; fast in emergencies; example - in-charge directing the team during a cardiac arrest/ disaster", 3),
      ("Democratic: leader involves staff in decisions, two-way communication, shared responsibility; good morale; example - in-charge plans the duty roster or a new procedure with the nurses in a staff meeting", 3),
      ("Laissez-faire: leader gives little direction, staff decide themselves; suits experienced, motivated experts; example - senior research or specialist nurses left to run their own project; can cause confusion with new staff", 3)],
     """Behavioural theories (Kurt Lewin) describe leadership by what the leader does. The three styles are autocratic, democratic and laissez-faire.
1. Autocratic (authoritarian): the leader makes decisions alone, gives orders and expects obedience, controls closely and communicates one way (top-down). It is quick and useful in emergencies or with inexperienced staff, but lowers morale and creativity if used all the time. Nursing example: during a cardiac arrest or a mass-casualty event the in-charge nurse assigns tasks - 'you start compressions, you bring the crash cart, you record' - with no discussion.
2. Democratic (participative): the leader shares decision-making with the team, encourages ideas, uses two-way communication and shares responsibility. It raises motivation, commitment and quality, but takes more time. Nursing example: the ward sister holds a staff meeting to plan the duty roster or to agree a new protocol for preventing pressure ulcers with the nurses' suggestions.
3. Laissez-faire (permissive, 'hands-off'): the leader gives little or no direction and leaves decisions to the group. It works with highly skilled, self-motivated staff but causes confusion and poor productivity with new or inexperienced staff. Nursing example: a nursing superintendent lets a group of experienced specialist nurses design and run their own research or quality project with little supervision. (In the case, the ward's lack of direction and change resembles laissez-faire leadership.)"""),
    ("4. Why is communicating with patient important? What are the barriers to effective communication with patient and family?", 10,
     [("Importance (any five, 1 each): builds a trusting therapeutic relationship; accurate assessment/ history; patient understands illness and care - informed consent and cooperation; health education and self-care; reduces anxiety and fear; patient safety - fewer errors; patient satisfaction; involves family in care and decisions; continuity of care", 5),
      ("Barriers (any five, 1 each): language and literacy differences, medical jargon; physical - noise, lack of privacy, pain, hearing/ speech/ vision problems; emotional - fear, anxiety, anger, grief; cultural and religious differences, beliefs; heavy workload/ lack of time, nurse attitude (task-oriented, as in the case); status/ power gap; information overload, unclear messages; poor listening, judging, false reassurance", 5)],
     """Communication with patients is important because it builds a trusting, therapeutic nurse-patient relationship; gives accurate information for assessment and nursing diagnosis; helps the patient understand the illness, treatment and procedures so that he or she can give informed consent and cooperate; is the means of health education, self-care and discharge teaching; reduces fear and anxiety; improves patient safety (identification, reporting of symptoms, fewer errors); increases patient and family satisfaction; and involves the family in care and decisions.
Barriers to effective communication with the patient and family: language differences and low literacy, and use of medical jargon; physical barriers - noise, lack of privacy, pain, fatigue, and hearing, speech or vision impairment; emotional barriers - fear, anxiety, anger, denial, grief; cultural, religious and gender differences and beliefs about illness; the nurse's heavy workload and lack of time, and a task-oriented attitude (as in this ward where nurses hardly talk with patients); the status gap between staff and patients; unclear or too much information at once; and poor listening skills, interrupting, judging or giving false reassurance."""),
    ("5. What is patient satisfaction? How can patient satisfaction be measured?", 10,
     [("Definition: the degree to which the patient's expectations of care are met - the patient's own evaluation of the care and services received (technical care, communication, environment, access); an indicator of quality", 3),
      ("Measurement (any seven, 1 each): structured questionnaires/ surveys (e.g. Likert scales, standard tools such as HCAHPS/ PSQ) at discharge or after; exit interviews; telephone/ online follow-up surveys; suggestion/ complaint boxes and complaint records; focus-group discussions; comment cards/ feedback registers; observation and rounding by nurse managers; indicators - complaints, compliments, re-admissions, leaving against medical advice; net promoter score", 7)],
     """Patient satisfaction is the degree to which a patient's expectations about health care are met - the patient's own judgement of the care and services received, including the nurses' and doctors' care and communication, respect and privacy, information given, waiting time, cleanliness, food and the hospital environment. It is an important indicator of the quality of care.
It can be measured by: structured questionnaires or surveys with rating (Likert) scales, using standard tools (e.g. HCAHPS, the Patient Satisfaction Questionnaire), given at discharge or sent later; exit interviews with patients leaving the ward; telephone or online follow-up surveys; suggestion and complaint boxes and analysis of written complaints and compliments; focus-group discussions with patients and families; comment cards and feedback registers in the ward; regular rounds by nurse managers who ask patients about their care; and indirect indicators such as the number of complaints, patients leaving against medical advice, re-admissions and recommendations to others (net promoter score). The results are analysed regularly and used for improvement."""),
])
Q += case("nursing2020", 2, T, C2, items=[
    ("1. State different levels of anxiety and relate which level of anxiety is this patient experiencing.", 5,
     [("Four levels (Peplau): mild, moderate, severe, panic (0.5 each)", 2),
      ("Miss Yangchen: severe anxiety approaching panic - fear of dying, choking sensation, pounding heart (HR 116), chest pain, dizziness, insomnia, crying; still able to communicate, so severe rather than full panic (accept panic level with reasons)", 3)],
     """The four levels of anxiety (Peplau) are mild, moderate, severe and panic.
Miss Yangchen is at the severe level of anxiety (approaching panic): she has strong physical symptoms - choking sensation, pounding heart with a heart rate of 116/min, raised blood pressure, dizziness, chest pain and insomnia - and intense fear ('I am going to die'), waking at night and crying. Her attention is focused on her fear and she needs help to function, but she can still talk and respond to the nurse, so she is not in full panic (loss of control, unable to communicate). (An answer of panic level, with these reasons, is also accepted - her episodes resemble panic attacks.)"""),
    ("2. List down two signs and symptoms of each level of anxiety.", 8,
     [("Mild (any two): restless, alert, wider perceptual field, learning and problem-solving improved, mild tension, fidgeting", 2),
      ("Moderate (any two): narrowed perception (selective attention), raised pulse and respiration, muscle tension, rapid speech, mild sweating, butterflies in stomach, can still learn with direction", 2),
      ("Severe (any two): greatly narrowed perception, cannot problem-solve, headache, palpitations/ tachycardia, hyperventilation, dizziness, nausea, trembling, insomnia, feeling of dread", 2),
      ("Panic (any two): loss of control, disorganised/ irrational behaviour, cannot communicate or function, terror/ fear of dying, choking, chest pain, may hallucinate, dilated pupils", 2)],
     """Mild anxiety: increased alertness with a wider perceptual field; restlessness or fidgeting; learning and problem-solving actually improve.
Moderate anxiety: the perceptual field narrows (selective attention); pulse and breathing rise, muscle tension, rapid speech, mild sweating, 'butterflies'; the person can still learn and solve problems with direction.
Severe anxiety: perception is greatly narrowed and the person cannot solve problems or learn; headache, palpitations and tachycardia, hyperventilation, dizziness, nausea, trembling, insomnia and a feeling of dread.
Panic: loss of control, disorganised or irrational behaviour, unable to communicate or function; terror and fear of dying, choking sensation, chest pain, dilated pupils; there may be hallucinations or a risk of harm."""),
    ("3. What are the nursing considerations while administering Diazepam?", 2,
     [("Any four (0.5 each): check order, patient, dose 5 mg at bedtime (rights); assess level of consciousness, respiration and SpO2 before and after - risk of respiratory depression (she has COVID-19, SpO2 94%), BP; fall precautions - drowsiness, dizziness, side rails, help to walk; avoid alcohol and other CNS depressants (opioids); short-term use only - dependence, do not stop suddenly; teach about drowsiness", 2)],
     """Check the order and the rights of administration (Diazepam 5 mg orally at bedtime). Assess her level of consciousness, respiratory rate, SpO2 and blood pressure before and after the dose - diazepam can depress breathing and she has COVID-19 with SpO2 94%; withhold and report if breathing is slow or SpO2 falls. Take fall precautions because it causes drowsiness and dizziness (bed low, side rails, help to the toilet). Avoid giving it with alcohol, opioids or other CNS depressants, and teach her about drowsiness. Use it short-term only (dependence) and do not stop it suddenly after long use."""),
    ("4. Write down two non-pharmacological management of anxiety.", 5,
     [("Any two, explained (2.5 each): relaxation/ deep (diaphragmatic) breathing exercises; therapeutic communication - stay with her, listen, give accurate information about COVID-19 and her condition, reassure; calm, quiet environment, reduce stimuli, sleep hygiene; guided imagery/ meditation/ music; progressive muscle relaxation; contact with family by phone/ video; distraction/ diversional activities; cognitive-behavioural techniques; prayer/ spiritual support", 5)],
     """1. Breathing and relaxation exercises: teach her slow, deep diaphragmatic breathing (breathe in through the nose for 4 counts, hold, breathe out slowly) and progressive muscle relaxation; practise with her when she wakes up frightened - this slows the heart rate and reduces the choking feeling and dizziness.
2. Therapeutic communication and a calm environment: stay with her during an attack, speak calmly in short, simple sentences, listen to her fears, give accurate information about her COVID-19 illness and her stable vital signs, and reassure her that she is being watched closely; keep the room quiet and dim at night, cluster care to allow sleep, and help her keep in touch with her family by phone or video.
(Other accepted methods: guided imagery, meditation or music, prayer and spiritual support, distraction/ diversional activities, cognitive-behavioural techniques.)"""),
    ("5. List five nursing diagnosis relevant for this patient.", 10,
     [("Any five correctly stated (2 each, with related factor and evidence): anxiety (severe) related to fear of death/ COVID-19 diagnosis and isolation, as evidenced by crying, 'I am going to die', palpitations; fear related to threat to life; disturbed sleep pattern/ insomnia related to anxiety and hospital environment; risk for impaired gas exchange/ ineffective breathing pattern related to COVID-19 pneumonia (SpO2 94%) and hyperventilation; acute pain (chest pain) related to anxiety/ infection; social isolation related to Covid isolation; ineffective coping related to situational crisis; risk for infection transmission; risk for injury/ falls related to dizziness and sedative", 10)],
     """1. Anxiety (severe) related to the COVID-19 diagnosis, fear of death and isolation, as evidenced by crying, repeated statements that she is going to die, palpitations (HR 116/min) and choking sensation.
2. Disturbed sleep pattern (insomnia) related to anxiety and the unfamiliar ward environment, as evidenced by waking in the middle of the night.
3. Risk for impaired gas exchange/ ineffective breathing pattern related to COVID-19 infection of the lungs and hyperventilation (SpO2 94% on room air).
4. Acute pain (chest pain) related to anxiety and the infection, as evidenced by her complaint of chest pain.
5. Ineffective coping related to a situational crisis (sudden serious illness and isolation), as evidenced by crying and inability to calm herself.
(Also accepted: fear; social isolation related to Covid isolation; risk for injury/ falls related to dizziness and sedation; risk for spread of infection.)"""),
    ("6. Prepare a care plan for this patient with a nursing diagnosis.", 10,
     [("Assessment data and nursing diagnosis correctly stated (e.g. anxiety related to fear of death/ COVID-19 as evidenced by ...)", 2),
      ("Goal/ expected outcome: specific, measurable, time-bound (e.g. within 24-48 h she verbalises reduced anxiety, HR below 100/min, sleeps 6 h, uses one coping technique)", 2),
      ("Interventions with rationale (at least five): build trust, stay with her during attacks; therapeutic communication, let her express fears; accurate information about COVID-19 and her condition; deep breathing/ relaxation; calm quiet environment, sleep hygiene; diazepam as ordered with monitoring; monitor vital signs and SpO2; family contact by phone; spiritual support; refer to counsellor/ psychiatry if needed", 4),
      ("Evaluation: compare with goal - met/ partly met/ not met, revise", 2)],
     """Assessment: Miss Yangchen, 32, COVID-19 positive, wakes at night crying and saying she will die; choking sensation, pounding heart, dizziness, chest pain, insomnia; BP 136/92 mmHg, HR 116/min, R 20/min, SpO2 94%.
Nursing diagnosis: Anxiety (severe) related to the COVID-19 diagnosis, fear of death and isolation, as evidenced by crying, statements of impending death, tachycardia and insomnia.
Goal: within 24-48 hours she will say she feels calmer, have a heart rate below 100/min, sleep at least 6 hours at night and use at least one relaxation technique when anxious.
Interventions and rationale:
1. Approach her calmly, introduce yourself and stay with her during attacks - presence gives security and builds trust.
2. Use therapeutic communication (active listening, reflection, open questions) and encourage her to express her fears - expressing feelings reduces their intensity.
3. Give simple, accurate information about COVID-19, her stable condition and the care plan; correct misconceptions - knowledge reduces fear of the unknown.
4. Teach and practise deep breathing and progressive muscle relaxation - reduces physiological arousal.
5. Keep the environment quiet, dim the lights at night, cluster care, offer a warm drink - promotes sleep.
6. Give Diazepam 5 mg at bedtime as ordered and monitor sedation, respiration and SpO2 - reduces anxiety safely.
7. Monitor vital signs and SpO2 regularly and report deterioration - distinguishes anxiety from worsening illness or cardiac chest pain.
8. Arrange phone or video contact with her family and offer spiritual support - reduces isolation.
9. Refer to the counsellor/ psychiatrist if anxiety continues.
Evaluation: she reports feeling calmer, HR below 100/min, sleeps through the night and uses deep breathing - goal met; if not, reassess and revise the plan."""),
    ("7. List five types of therapeutic communication technique.", 5,
     [("Any five (1 each): active listening; silence; open-ended questions/ broad openings; restating/ paraphrasing; reflecting feelings; clarifying; focusing; summarising; giving information; offering self/ presence; acknowledging/ giving recognition; touch (appropriate); validation/ sharing perceptions; exploring", 5)],
     """1. Active listening - giving full attention with eye contact and nodding.
2. Open-ended questions/ broad openings - 'What is worrying you most tonight?'
3. Reflecting feelings - 'You are feeling frightened that you may die?'
4. Restating/ paraphrasing and clarifying - repeating or checking the patient's meaning.
5. Using silence and offering self - staying with the patient quietly.
(Others: focusing, summarising, giving information, acknowledging, appropriate touch, validating perceptions.)"""),
    ("8. What protective measure will you take while taking care of this patient?", 5,
     [("Any five (1 each): hand hygiene (5 moments, alcohol rub/ soap); full PPE - medical mask (N95/ FFP2 for aerosol-generating procedures), eye protection/ face shield, gown, gloves - correct donning and doffing; patient in isolation/ Covid ward, mask on the patient if tolerated; minimise contact - cluster care, keep distance when possible; clean and disinfect surfaces and equipment, dedicated equipment; safe disposal of waste and linen (infectious waste); respiratory hygiene; staff vaccination, self-monitoring for symptoms; follow national/ hospital IPC protocol", 5)],
     """While caring for Miss Yangchen I would follow the hospital's COVID-19 infection prevention and control protocol: perform hand hygiene before and after every contact (alcohol rub or soap and water); wear the right PPE - a medical mask (an N95/ FFP2 respirator for aerosol-generating procedures), eye protection or face shield, gown and gloves - and put it on and take it off in the correct order in the designated area; keep her in the isolation (Covid) ward and ask her to wear a mask when staff are near if she can; cluster care to reduce the number of entries and contact time while still giving her emotional support; use dedicated equipment (thermometer, BP set, pulse oximeter) and clean and disinfect surfaces and equipment regularly; dispose of waste, linen and sharps as infectious waste; and protect myself by being vaccinated, monitoring my own temperature and symptoms and reporting any exposure."""),
])
PATTERN = STANDARD
