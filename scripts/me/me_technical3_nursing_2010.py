"""ME Technical Paper III (Subject Specialisation Paper), Nursing, BCSE 2010 - real paper (PDF sent by the founder as the
2010 Nursing paper; BCSE 2010 exam held 24 November 2010).
The PDF has NO COVER PAGE: it starts at 'SECTION A - Part I' (8 pages, numbered 1-8). The content is complete: Section A
Part I MCQs 1-30, Part II short answers 1-4 (4 x 5 = 20) and Section B Case Study 1 and Case Study II (answer one, 50
marks). The text was taken with pdftotext and compared with the page images (no figures or tables).
Standard pattern, same as the 2025 Nursing paper (the latest): 30 MCQs, 4 short answers x 5, Case I or Case II x 50.
Re-layout: Part I (30 x 1) and the four short answers already match (each short answer's printed part marks add to 5).
Case Study 1 printed nine questions; question 7 printed (a) 'How will you assess these complications?' (5 + 5) and (b)
'How will you manage these complications?' (5 + 3): it is split into question 7 (assessment of shock and haemorrhage, 10)
and question 8 (management, 8). Question 8 'Wound care is important after surgery. List down the purposes of wound care'
(6) is a REPEAT (below) and is left out; to keep the case at 50, question 6 (immediate post-operative care) is re-marked
10 -> 13 and question 9 (nurse's responsibilities in wound dressing, printed 8; its lead-in 'Wound care is important after
surgery' kept) 8 -> 11: 1 + 3 + 1 + 2 + 1 + 13 + 10 + 8 + 11 = 50.
Case Study II keeps its printed marks (3 + 2 + 10 + 5 + 6 + 3 + 1 + 5 + 5 + 6 + 4 = 50); its scenario stages I-VI are
written into the case text and its questions are numbered 1-11 in order.
Repeat (already live for Nursing; recorded as a 2010 appearance, NOT loaded): Case Study 1 question 8 ('List down the
purposes of wound care', 6 marks) = live 2012 short answer 3 part 'b) List down three purposes of wound care. (3 marks)'.
Similar topics kept (different questions): MCQs 14 (furosemide + digoxin - electrolyte loss from diuretic therapy) beside the
live 'what should be done prior to administering Furosemide'; MCQ 15 (preventing pulmonary embolus on bed rest) beside the
live 'symptom most indicative of pulmonary embolism'; short answer 1 (catheterisation definition, purposes, indications)
beside the live 2016 part 'b) Foley's catheterisation' (nurse's responsibility) and the live Foley-complications case part;
Case Study 2 (labour, newborn resuscitation, PPH) beside the live 2025 labour short answers (e.g. 'effacement').
Small fixes to the printed wording: MCQ 6 'incharge' -> 'in charge'; MCQ 13 'the
IV infusion infiltrates' kept; short answer 4 c 'c.)' -> 'c)'; Case Study 1 'right quadrant pain' -> 'right lower
quadrant pain' (appendicitis; the printed text lacks 'lower'), 'the patients who has' -> 'a patient who has'; Case Study II
'Mrs. B.' -> 'Mrs Wangmo' (a slip in the paper: the case is about Mrs Wangmo), 'carry out with the routine examinations' ->
'carry out the routine examinations'.
Keys noted: MCQ 8 keyed c (clamping the T-tube before the follow-up visit tests whether bile drains normally into the
duodenum - tolerance of clamping shows the common bile duct is patent); MCQ 6 keyed c (a staff nurse leading a small team of a junior nurse and an assistant
for a group of patients is team nursing).
Replaced by a new MCQ (marked new), so Part I has 29 real + 1 new = 30: MCQ 19 ('Antibodies are produced by' eosinophils/
plasma cells/ erythrocytes/ lymphocytes - plasma cells and lymphocytes are both defensible: plasma cells are differentiated
B lymphocytes) -> N1 (passive immunity from tetanus immunoglobulin).
Case II question 11 (routine immunisation in Bhutan): the model answer follows the Ministry of Health EPI as described in
its National Immunization Strategy and 'Bhutan's Immunization Journey' (https://moh.gov.bt/wp-content/uploads/2025/09/B5_National-Immunization-Strategy-1.pdf,
https://moh.gov.bt/wp-content/uploads/2025/12/BHUTANS-IMMUNIZATION-JOURNEY.pdf) and the WHO cMYP 2014-2018 (MR from 2006,
HPV for girls from 2010-2011, https://extranet.who.int/countryplanningcycles/sites/default/files/country_docs/Bhutan/cmyp2014-2018.pdf);
the exact current schedule is flagged for a nursing expert to confirm.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Nursing): BCSE 2010, batch 1"
GROUP_TAG = "nurse2010"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "nursing"
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Nursing"
ADDS_TO_PAPER = True

MCQ = r"""[
{"n": 1, "stem": "What quality improvement strategy is most likely to succeed when changing existing system practices which interfere with effective pain management?", "opts": ["Educating the medical staff", "Lobbying for administrative support", "Selecting several pain rating scales", "Using an interdisciplinary approach"]},
{"n": 2, "stem": "The most accurate judge of the intensity of the patient's pain is", "opts": ["The treating physician", "The patient's nurse", "The patient", "The patient's spouse or family"]},
{"n": 3, "stem": "The most likely explanation for why a patient with pain would request increased doses of pain medication is", "opts": ["The patient is experiencing increased pain", "The patient is experiencing increased anxiety or depression", "The patient is requesting more staff attention", "The patient's requests are related to addiction"]},
{"n": 4, "stem": "A nurse is instructing a patient on how to obtain a 24-hour urine sample for creatinine clearance. Which measure is appropriate for the nurse to include in the teaching plan?", "opts": ["Keep the urine in a glass container only", "Drink extra fluid to increase the amount", "Save all the urine for a full 24 hours", "Save only enough urine to fill the container"]},
{"n": 5, "stem": "A nurse manager is asked to prepare a budget for the new fiscal year. Identify an example of direct costs.", "opts": ["Nursing salaries", "Utility costs", "Maintenance costs", "Physical plant expenses"]},
{"n": 6, "stem": "The nurse in charge of the medical ward is considering a change in the nursing care delivery system. Currently each staff nurse is responsible for 8-12 patients with one junior nurse and one nurse assistant. This is an example of which type of delivery system?", "opts": ["Functional nursing", "Task nursing", "Team nursing", "Primary nursing"]},
{"n": 7, "stem": "The Nursing Superintendent is told during an evaluation that there is a need for improvement in the area of assertiveness. Choose an appropriate example of assertiveness.", "opts": ["“We will do it my way.”", "“I am sorry, but that was a useless suggestion.”", "“It does not matter to me, do what you want.”", "“I agree, to a point, but I have another suggestion.”"]},
{"n": 8, "stem": "A patient who had surgery for cholelithiasis was sent home with a T-tube. The patient is instructed by the nurse to start clamping the tube for several hours each day starting 3 days before the return visit to the hospital. What is the reason for this procedure?", "opts": ["Prevents excessive bile loss", "Detects complications", "Assesses bile flow adequacy", "Prevents bile flow obstruction"]},
{"n": 9, "stem": "A nursing diagnosis represents the:", "opts": ["Proposed plan of care", "Patient's health problems", "Assessment of patient's data", "Actual nursing intervention"]},
{"n": 10, "stem": "Elderly people have a high incidence of hip fracture because of:", "opts": ["Carelessness", "Fragility of bone", "Sedentary existence", "Rheumatoid diseases"]},
{"n": 11, "stem": "The primary purpose for the regulation of nursing practice is to protect:", "opts": ["The public", "Practising nurses", "The employing agency", "Professional standards"]},
{"n": 12, "stem": "The major role in maintaining fluid balance in the body is performed by the:", "opts": ["Liver", "Heart", "Lungs", "Kidneys"]},
{"n": 13, "stem": "A patient has an IV infusion. If the IV infusion infiltrates, the nurse should first:", "opts": ["Elevate the IV site", "Discontinue the infusion", "Attempt to flush the tube", "Apply warm, moist soaks"]},
{"n": 14, "stem": "A patient who is receiving furosemide (Lasix) and digoxin (Lanoxin) should be observed for symptoms of electrolyte depletion caused by:", "opts": ["Diuretic therapy", "Sodium restriction", "Continuous dyspnoea", "Inadequate oral intake"]},
{"n": 15, "stem": "To prevent a pulmonary embolus in a patient on bed rest, the nurse should:", "opts": ["Limit the patient's fluid intake", "Encourage deep breathing and coughing", "Use the bedpan while in the bed", "Teach the patient to move the legs when in bed"]},
{"n": 16, "stem": "When instituting oxygen therapy, the nurse recognises that the method of oxygen administration least likely to increase apprehension in the patient is:", "opts": ["Tent", "Mask", "Cannula", "Catheter"]},
{"n": 17, "stem": "The nurse is aware that the term bradycardia means:", "opts": ["A grossly irregular heartbeat", "A heart rate of over 90 per minute", "A heart rate of under 60 per minute", "A heartbeat that has regular “skipped” beats"]},
{"n": 18, "stem": "A patient is admitted to the hospital and has oedematous ankles. To limit oedema of the feet the nurse should prepare to:", "opts": ["Restrict fluids", "Elevate the legs", "Apply elastic bandages", "Do range-of-motion exercises"]},
{"n": 20, "stem": "A patient is concerned about contracting malaria while visiting relatives in the southern region. The nurse explains that the best way to prevent malaria is to avoid:", "opts": ["Mosquito bites", "Untreated water", "Undercooked food", "Over-populated areas"]},
{"n": 21, "stem": "Vitamin K is essential for normal blood clotting because it promotes:", "opts": ["Platelet aggregation", "Ionisation of blood calcium", "Fibrinogen formation by the liver", "Prothrombin formation by the liver"]},
{"n": 22, "stem": "A patient begins to expectorate blood. The nurse describes this episode as:", "opts": ["Haematuria", "Haematoma", "Haemoptysis", "Haematemesis"]},
{"n": 23, "stem": "The position in which the patient with dyspnoea should be placed is:", "opts": ["Sims'", "Supine", "Orthopnoeic", "Trendelenburg"]},
{"n": 24, "stem": "As a result of fractured ribs the patient may develop:", "opts": ["Scoliosis", "Pneumothorax", "Obstructive lung disease", "Herniation of the diaphragm"]},
{"n": 25, "stem": "The nurse should position a patient recovering from general anaesthesia in a:", "opts": ["Supine position", "Side-lying position", "High Fowler's position", "Trendelenburg position"]},
{"n": 26, "stem": "During the immediate post-operative period the nurse should give the highest priority to:", "opts": ["Observing for haemorrhage", "Maintaining a patent airway", "Recording the intake and output", "Checking the vital signs every 15 minutes"]},
{"n": 27, "stem": "Two nurses are eating lunch in the cafeteria when one of them states, incorrectly, that one of the patients in the ward is a commercial sex worker and has genital herpes. A close, personal friend of the patient in question was also eating lunch at the next table and overheard the conversation. The nurses are guilty of which type of tort?", "opts": ["Invasion of privacy", "Defamation of character", "Libel", "Slander"]},
{"n": 28, "stem": "A patient suffers from “acid indigestion” and reports taking large amounts of antacids for relief. During the teaching phase of the nursing process, the nurse explains that this practice may cause which outcome?", "opts": ["Respiratory alkalosis with numbness and dizziness", "Respiratory acidosis with weakness and tachycardia", "Metabolic acidosis with muscle twitching and tremors", "Metabolic alkalosis with nausea, vomiting and convulsions"]},
{"n": 29, "stem": "A 25-year-old is admitted for possible overdose of a controlled substance with signs and symptoms of nausea, vomiting and decreasing level of consciousness. Which nursing diagnosis is of the highest priority?", "opts": ["Fluid volume deficit related to nausea and vomiting secondary to withdrawal", "High risk for aspiration related to vomiting and decreased level of consciousness", "Ineffective individual coping related to inappropriate use of medication", "Perceptual alteration related to decreased level of consciousness"]},
{"n": 30, "stem": "In developing objectives for the unit, the nurse manager is attempting to decrease staff turnover. Identify the most appropriate objective:", "opts": ["Patient satisfaction questionnaires will show improved staff ratings", "Normal attrition rates will be exceeded in the next 6 months", "Turnover rates will decrease by 10% in the next 3 months", "Staff satisfaction will improve in the next 3 months"]}
]"""

KEY = {
    1: ("d", "Barriers to pain management lie across disciplines and systems, so an interdisciplinary approach (doctors, nurses, pharmacists, managers) is most likely to change practice."),
    2: ("c", "Pain is whatever the person says it is; the patient's self-report is the most reliable measure of pain intensity."),
    3: ("a", "A patient asking for more analgesic most likely has more pain (disease progression, tolerance or undertreatment); addiction is rare and should not be assumed."),
    4: ("c", "The first morning urine is discarded and then every void for the full 24 hours is saved (usually kept cool); missing any sample invalidates the test."),
    5: ("a", "Direct costs are linked directly to patient care, such as nursing salaries and supplies; utilities, maintenance and plant expenses are indirect (overhead) costs."),
    6: ("c", "In team nursing a registered nurse leads a small team (junior nurse, nurse assistant) that cares for a group of patients."),
    7: ("d", "Assertive communication respects others while stating one's own view honestly; a is aggressive, b is hostile and c is passive."),
    8: ("c", "Clamping the T-tube before removal checks whether bile flows adequately into the duodenum; if the patient tolerates clamping without pain, nausea or jaundice, the duct is patent."),
    9: ("b", "A nursing diagnosis is a clinical judgement about the patient's actual or potential health problems (responses) that nurses can treat."),
    10: ("b", "Osteoporosis makes bones fragile in older people, so a simple fall can fracture the hip."),
    11: ("a", "Nursing laws and licensing (e.g. by a nursing council) exist mainly to protect the public by ensuring safe, competent practice."),
    12: ("d", "The kidneys regulate fluid balance by adjusting the volume and concentration of urine under ADH and aldosterone."),
    13: ("b", "With infiltration the infusion is stopped and the cannula removed first; then the limb is elevated and compresses applied as per protocol, and a new site used."),
    14: ("a", "Furosemide is a loop diuretic that causes loss of potassium (and sodium, magnesium); hypokalaemia increases the risk of digoxin toxicity."),
    15: ("d", "Leg exercises in bed keep venous blood moving and prevent deep vein thrombosis, the source of most pulmonary emboli."),
    16: ("c", "A nasal cannula leaves the face free for eating and talking and does not cause the smothering feeling that masks and tents can cause."),
    17: ("c", "Bradycardia is a heart rate below 60 beats per minute in an adult."),
    18: ("b", "Elevating the legs uses gravity to improve venous return and reduce dependent oedema."),
    20: ("a", "Malaria is spread by the bite of infected female Anopheles mosquitoes; nets, repellents and protective clothing prevent it."),
    21: ("d", "Vitamin K is needed by the liver to make prothrombin (factor II) and factors VII, IX and X."),
    22: ("c", "Haemoptysis is coughing up blood from the respiratory tract; haematemesis is vomiting blood."),
    23: ("c", "Sitting upright and leaning forward (orthopnoeic position) lets the lungs expand fully and eases breathing."),
    24: ("b", "Sharp ends of broken ribs can tear the pleura and lung, letting air into the pleural space (pneumothorax)."),
    25: ("b", "Side-lying (recovery) position keeps the airway open and lets secretions or vomit drain, preventing aspiration while the patient is drowsy."),
    26: ("b", "Airway comes first (ABC); anaesthesia and drowsiness can cause airway obstruction by the tongue or secretions."),
    27: ("d", "Slander is spoken false statement that harms a person's reputation; libel is written. Both are forms of defamation, but slander is the specific tort."),
    28: ("d", "Large amounts of absorbable antacids (e.g. sodium bicarbonate, calcium carbonate) can cause metabolic alkalosis, with nausea, vomiting and, if severe, tetany and seizures."),
    29: ("b", "Vomiting with a falling level of consciousness threatens the airway; risk of aspiration is the priority (airway first)."),
    30: ("c", "A good objective is specific, measurable and time-bound: a 10% decrease in turnover in 3 months."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T)
Q += [
    new_mcq(1, T, "Which type of immunity results when a person receives tetanus immunoglobulin after a deep, dirty wound?",
            ["Artificially acquired passive immunity", "Artificially acquired active immunity", "Naturally acquired active immunity", "Naturally acquired passive immunity"], "a",
            "Ready-made antibodies given by injection give immediate but short-lived artificially acquired passive immunity; a tetanus toxoid vaccine gives active immunity."),
]
Q[-1]["issues"] = ["New question written by Claude to replace 2010 MCQ 19 (see module notes); please check."]

Q += [
    saq(1, T, """Answer the following questions on urinary catheterisation.
a) Define catheterisation. (1 mark)
b) List four purposes of catheterisation. (2 marks)
c) Write down four indications for catheterisation. (2 marks)""",
        [("a) Insertion of a sterile tube (catheter) through the urethra into the urinary bladder, under aseptic technique, to drain urine (or instil fluid)", 1),
         ("b) Four purposes (0.5 each): empty the bladder/ relieve retention; collect a sterile urine specimen; measure residual urine/ accurate urine output; keep the bladder empty before/ during surgery or delivery; instil medicines or irrigate the bladder; keep the perineum dry/ protect wounds in incontinence", 2),
         ("c) Four indications (0.5 each): acute or chronic urinary retention (e.g. enlarged prostate, after surgery/ delivery); before major surgery or pelvic/ abdominal operations and caesarean section; monitoring hourly output in critically ill/ shock patients; neurogenic bladder/ unconscious patients; urological surgery or bladder irrigation; incontinence with pressure sores; diagnostic tests (cystogram)", 2)],
        """a) Catheterisation is the introduction of a sterile catheter through the urethra into the urinary bladder, using aseptic technique, to drain urine (or to instil fluid or medicine).
b) Purposes:
1. To relieve urinary retention and empty the bladder.
2. To obtain a sterile urine specimen for culture.
3. To measure residual urine or monitor urine output accurately.
4. To keep the bladder empty before, during and after surgery or delivery.
5. To irrigate the bladder or instil medicines.
6. To keep the skin dry and protect wounds in incontinent patients.
c) Indications:
1. Acute or chronic urinary retention (e.g. enlarged prostate, after anaesthesia or delivery).
2. Before major abdominal, pelvic or urological surgery and caesarean section.
3. Hourly urine output monitoring in critically ill patients (shock, burns).
4. Unconscious patients or neurogenic bladder (spinal injury).
5. Bladder irrigation, e.g. after prostate surgery or with blood clots.
6. Incontinence with pressure sores or perineal wounds, and some diagnostic tests."""),
    saq(2, T, """Answer the following questions on administration of medications.
a) Mention four routes of administration of medications. (2 marks)
b) What are the five rights to be followed when administering medications? (2.5 marks)
c) Define oral medication. (0.5 marks)""",
        [("a) Four routes (0.5 each): oral; sublingual/ buccal; parenteral - intravenous, intramuscular, subcutaneous, intradermal; topical (skin); inhalation; rectal; vaginal; instillation into eye/ ear/ nose", 2),
         ("b) Five rights (0.5 each): right patient, right drug, right dose, right route, right time", 2.5),
         ("c) Oral medication: a drug given by mouth and swallowed, absorbed through the gastrointestinal tract (tablets, capsules, syrups)", 0.5)],
        """a) Routes of administration: oral (by mouth); sublingual or buccal; parenteral - intravenous, intramuscular, subcutaneous and intradermal injections; topical (applied to the skin); inhalation (inhalers, nebuliser); rectal (suppositories, enema); vaginal; and instillation into the eye, ear or nose.
b) The five rights of medication administration:
1. Right patient - check identity (name, hospital number, wristband).
2. Right drug - check the drug name against the prescription and label.
3. Right dose - check the prescribed dose and calculate correctly.
4. Right route - give by the prescribed route.
5. Right time - give at the correct time and frequency.
(Other rights often added: right documentation, right reason, right response and the patient's right to refuse.)
c) Oral medication is a drug given by mouth and swallowed, to be absorbed through the gastrointestinal tract - for example tablets, capsules, syrups and suspensions."""),
    saq(3, T, """Answer the following questions on parenteral medication.
a) Define parenteral administration of medicine. (1 mark)
b) List four complications of injections. (2 marks)
c) Mention four instructions to be given for an intravenous (IV) infusion. (2 marks)""",
        [("a) Giving a drug by a route other than the alimentary tract, usually by injection - intravenous, intramuscular, subcutaneous, intradermal", 1),
         ("b) Four complications (0.5 each): infection/ abscess at site; nerve injury (e.g. sciatic nerve); pain, bruising, haematoma; tissue necrosis/ sloughing; allergic/ anaphylactic reaction; needle breakage; injection into a blood vessel; phlebitis, air embolism, transmission of blood-borne infection (HIV, hepatitis B) with unsafe needles", 2),
         ("c) Four instructions (0.5 each): check prescription, fluid, expiry date, clarity; aseptic technique, no air in tubing; correct flow rate (drops/ min) and regular checks; keep bottle above the level of the heart, do not touch/ change rate; keep limb still, report pain, swelling, redness or leakage at the site; report fever, chills, breathlessness; record intake and output", 2)],
        """a) Parenteral administration means giving a medicine by a route other than the digestive tract - usually by injection into the vein (intravenous), muscle (intramuscular), under the skin (subcutaneous) or into the skin (intradermal).
b) Complications of injections:
1. Infection - abscess at the injection site, or blood-borne infections (HIV, hepatitis B and C) from unsafe needles.
2. Nerve injury, e.g. damage to the sciatic nerve from a wrongly placed gluteal injection.
3. Pain, bruising, haematoma, tissue necrosis or sloughing (especially with irritant drugs).
4. Allergic or anaphylactic reaction.
5. Accidental injection into a blood vessel, broken needle, phlebitis or air embolism with IV injections.
c) Instructions for an intravenous infusion (to the patient and for its care):
1. Check the prescription, the type of fluid, expiry date and clarity, and use strict aseptic technique; expel air from the tubing.
2. Run the infusion at the prescribed rate (drops per minute) and check the rate and the fluid level regularly; the patient must not change the rate.
3. Keep the bottle hanging above the level of the heart and the tubing free of kinks; keep the limb still (splint if needed).
4. Tell the patient to report pain, swelling, redness or wetness at the site, and fever, chills or breathlessness; record intake and output."""),
    saq(4, T, """Answer the following questions on eye irrigation and ear instillation.
a) List four purposes of eye irrigation. (2 marks)
b) Name two solutions used for eye irrigation. (1 mark)
c) Define ear instillation. (1 mark)
d) State two purposes of ear instillation. (1 mark)""",
        [("a) Four purposes (0.5 each): remove foreign bodies/ dust; wash out chemicals (acid/ alkali burns - emergency); remove discharge and secretions (conjunctivitis); cleanse the eye before eye surgery or examination; relieve irritation/ inflammation; apply antiseptic solution", 2),
         ("b) Two solutions (0.5 each): normal saline 0.9%; sterile water/ clean water (in chemical burns); Ringer's lactate; boric acid lotion (older practice); prescribed antiseptic lotion", 1),
         ("c) Ear instillation: putting prescribed liquid drops (medication) into the external auditory canal", 1),
         ("d) Two purposes (0.5 each): treat infection/ inflammation (otitis externa) with antibiotic drops; soften wax (cerumen) before removal; relieve pain; kill or immobilise an insect in the ear; local anaesthesia", 1)],
        """a) Purposes of eye irrigation:
1. To remove foreign bodies such as dust or grit from the eye.
2. To wash out chemicals (acids, alkalis) in chemical injuries - an emergency, with copious irrigation.
3. To remove discharge and secretions, e.g. in conjunctivitis.
4. To cleanse the eye before eye surgery or examination, and to relieve irritation.
b) Solutions: normal saline (0.9% sodium chloride) and sterile water (in an emergency, clean tap water for chemical burns); Ringer's lactate is also used.
c) Ear instillation is the introduction of prescribed liquid medicine (drops) into the external auditory canal.
d) Purposes of ear instillation: to treat infection or inflammation of the ear canal (antibiotic or steroid drops); to soften ear wax before its removal; to relieve pain; to kill or immobilise an insect in the ear."""),
]

C1 = """Case Study 1: Appendicitis
Sangay Wangdi, 28 years old, is admitted to the surgical ward with an acute onset of right lower quadrant pain. Appendicitis is suspected and surgery is performed."""
C2 = """Case Study 2: Labour and delivery
I. You are on duty in the maternity ward and Mrs Wangmo, a 39-weeks pregnant woman complaining of labour pain, comes to you seeking admission. You want to make sure that she is actually in labour before proceeding with the admission process.
II. Realising that Mrs Wangmo is in the active first stage of labour, you decide to admit her and carry out the routine examinations.
III. Mrs Wangmo had a normal spontaneous vaginal birth. She gave birth to a baby boy weighing 2.8 kg. The baby was blue and limp and did not breathe.
IV. At the completion of the second stage she was given ergometrine 0.2 mg. The placenta was delivered 5 minutes later, without complication. Thirty minutes later, she reports that she has heavy vaginal bleeding.
V. You have completed your assessment of Mrs Wangmo, and your main findings include the following: her temperature is 37 °C, her pulse rate is 88, her blood pressure is 110/80 mmHg and her respiration rate is 18 per minute. Her uterus is firm and well contracted. The placenta is complete. She has no perineal trauma. Examination of the vagina and cervix is difficult because she continues to have heavy vaginal bleeding; therefore, tears of the cervix and vagina have not yet been ruled out.
VI. Mrs Wangmo and her baby remained in the hospital for about 2 weeks and finally they were discharged."""

Q += case(GROUP_TAG, 1, T, C1, items=[
    ("1. What is appendicitis?", 1,
     [("Acute inflammation of the vermiform appendix, usually due to obstruction of its lumen (faecolith, lymphoid hyperplasia) with infection", 1)],
     "Appendicitis is inflammation of the vermiform appendix, usually caused by obstruction of its lumen (by a faecolith, lymphoid swelling or rarely a worm or tumour) followed by bacterial infection, swelling and, if untreated, gangrene and perforation."),
    ("2. What are the signs and symptoms of appendicitis?", 3,
     [("Pain starting around the umbilicus, shifting to the right iliac fossa (McBurney's point); worse on movement and coughing", 1),
      ("Anorexia, nausea and vomiting; low-grade fever; constipation or sometimes diarrhoea", 1),
      ("Signs: tenderness and rebound tenderness at McBurney's point, guarding/ rigidity, Rovsing's sign, psoas sign; raised pulse; patient lies still with hip flexed", 1)],
     """Symptoms: abdominal pain that begins around the umbilicus and after some hours moves to the right lower quadrant (right iliac fossa), becoming constant and worse with movement, coughing or walking; loss of appetite; nausea and vomiting; constipation (occasionally diarrhoea).
Signs: low-grade fever and raised pulse; tenderness at McBurney's point (one-third of the way from the right anterior superior iliac spine to the umbilicus); rebound tenderness; muscle guarding and rigidity; Rovsing's sign (pressure on the left iliac fossa causes pain in the right); psoas and obturator signs; the patient lies still with the right hip flexed. Sudden relief of pain followed by generalised pain and rigidity suggests perforation."""),
    ("3. Why is a laxative not given in this condition?", 1,
     [("Laxatives increase peristalsis, which can cause the inflamed appendix to rupture/ perforate, leading to peritonitis", 1)],
     "Laxatives (and enemas) stimulate peristalsis and raise pressure in the bowel; this can make the inflamed, swollen appendix rupture, spreading infection and causing peritonitis or an abscess."),
    ("4. What are the diagnostic tests done to confirm appendicitis?", 2,
     [("History and physical examination (McBurney's tenderness, rebound, Rovsing's sign); Alvarado score", 0.5),
      ("Complete blood count - raised white cell count with neutrophilia; CRP", 0.5),
      ("Ultrasound of the abdomen (non-compressible, enlarged appendix); CT scan if unclear", 0.5),
      ("Urine routine to exclude urinary tract infection/ stones; pregnancy test in women to exclude ectopic pregnancy", 0.5)],
     """1. Clinical history and examination - tenderness at McBurney's point, rebound tenderness, Rovsing's, psoas and obturator signs (scored, for example, with the Alvarado score).
2. Complete blood count - leucocytosis (raised white cells, mainly neutrophils); C-reactive protein raised.
3. Ultrasound of the abdomen - an enlarged, non-compressible appendix, fluid or abscess; CT scan when the diagnosis is still unclear.
4. Urine examination to rule out urinary infection or stones, and a pregnancy test in women of child-bearing age to rule out ectopic pregnancy."""),
    ("5. What are the major complications of appendicitis?", 1,
     [("Perforation/ rupture with generalised peritonitis; appendicular abscess or mass; septicaemia; (later) adhesions and intestinal obstruction", 1)],
     "The major complications are perforation (rupture) of the appendix with generalised peritonitis, an appendicular abscess or mass, septicaemia and shock, and later adhesions causing intestinal obstruction."),
    ("6. Write down the immediate post-operative nursing care of a patient who has undergone surgery.", 13,
     [("Receive from theatre with handover; position (side-lying until conscious, then semi-Fowler's); maintain a patent airway, oxygen as ordered, suction",  3),
      ("Vital signs every 15 minutes until stable, then half-hourly/ hourly; level of consciousness; oxygen saturation; watch for shock and bleeding",  3),
      ("Wound and drains: check dressing for bleeding/ soakage, drain output; IV fluids at the prescribed rate, nil by mouth until bowel sounds return, then sips and diet progression",  3),
      ("Pain relief (analgesics as ordered, pain assessment); antibiotics as prescribed; urine output monitoring/ first voiding within 6-8 hours; intake-output chart", 2),
      ("Prevent complications: deep breathing and coughing, early ambulation, leg exercises, safety (side rails), comfort, hygiene, reassurance; accurate documentation and reporting abnormal findings", 2)],
     """Immediate post-operative care (first 24 hours after the appendicectomy):
1. Reception and airway: receive the patient from theatre with a handover from the anaesthetist/ theatre nurse. Keep the patient in the side-lying (recovery) position until fully conscious, maintain a clear airway (airway in place, suction secretions), give oxygen as ordered; then nurse in semi-Fowler's position to ease breathing and localise any pus to the pelvis.
2. Observation: check pulse, blood pressure, respiration, oxygen saturation and level of consciousness every 15 minutes until stable, then half-hourly and hourly; record temperature; look for signs of shock or bleeding (fast weak pulse, falling BP, pallor, cold clammy skin).
3. Wound and drains: inspect the dressing for bleeding or soakage; note and record drain output; reinforce dressing and report heavy bleeding.
4. Fluids and nutrition: maintain IV fluids at the prescribed rate; keep nil by mouth until nausea settles and bowel sounds return, then give sips of water and progress to a light diet; give antiemetics as ordered.
5. Pain and medicines: assess pain regularly and give prescribed analgesics; give antibiotics on time.
6. Elimination: monitor urine output and ensure the patient passes urine within 6-8 hours; maintain an intake-output chart.
7. Prevention of complications: encourage deep breathing and coughing (supporting the wound), leg exercises and early ambulation (within 24 hours) to prevent chest infection, DVT and paralytic ileus; keep side rails up for safety.
8. Comfort and psychological care: mouth care, positioning, explanation and reassurance to the patient and family.
9. Documentation: record all observations, drugs, fluids and care, and report abnormal findings to the surgeon at once."""),
    ("7. Some of the post-operative complications are shock and haemorrhage. How will you assess (i) shock and (ii) haemorrhage?", 10,
     [("(i) Shock: tachycardia with weak/ thready pulse, falling blood pressure (narrow pulse pressure), rapid shallow breathing", 2),
      ("(i) Shock: pale, cold, clammy skin, delayed capillary refill, cyanosis; restlessness, anxiety, confusion, decreasing consciousness; thirst; urine output below 30 mL/hour (0.5 mL/kg/h); low SpO2", 3),
      ("(ii) Haemorrhage: external - blood soaking the dressing, blood in drains, bed linen under the patient; internal - abdominal distension, increasing pain, rigidity", 2.5),
      ("(ii) Haemorrhage: signs of hypovolaemia (rising pulse, falling BP, pallor, air hunger, restlessness, thirst), falling haemoglobin/ haematocrit; regular monitoring every 15 minutes", 2.5)],
     """(i) Assessment of shock:
- Pulse rapid (over 100/min), weak and thready; blood pressure falling (systolic below 90 mmHg or a fall of 20 mmHg or more), narrow pulse pressure.
- Respiration rapid and shallow; low oxygen saturation.
- Skin pale, cold and clammy, cyanosis of lips and nails, delayed capillary refill (over 2 seconds).
- Restlessness, anxiety, confusion and decreasing level of consciousness; thirst.
- Urine output below 30 mL per hour (0.5 mL/kg/hour); low central venous pressure if measured.
(ii) Assessment of haemorrhage:
- Inspect the wound dressing, drains and the bed linen under the patient for fresh blood; measure and record the amount; note blood in vomit, urine or stools.
- Internal bleeding: increasing abdominal pain, swelling or distension, rigidity, bruising around the wound.
- General signs of blood loss: rising pulse, falling BP, pallor, sweating, air hunger, restlessness, thirst, fainting.
- Investigations: falling haemoglobin and haematocrit; blood grouping and cross-matching.
Vital signs are checked every 15 minutes and compared with baseline values to detect these changes early."""),
    ("8. How will you manage (i) shock and (ii) haemorrhage?", 8,
     [("(i) Shock: call for help/ inform surgeon; lie flat with legs raised (unless contraindicated); airway, high-flow oxygen; keep warm (not over-heated)", 2),
      ("(i) Shock: wide-bore IV access, rapid fluid replacement (crystalloids, blood) as ordered; drugs (vasopressors) as prescribed; monitor vitals, urine output (catheter), consciousness; treat the cause; reassure", 3),
      ("(ii) Haemorrhage: apply direct pressure/ pressure dressing, reinforce, elevate if a limb; inform surgeon immediately; blood grouping and cross-match, transfusion; prepare for return to theatre to ligate the bleeding vessel; record blood loss", 3)],
     """(i) Management of shock:
1. Call for help and inform the surgeon at once; stay with the patient.
2. Lay the patient flat with the legs raised (unless there is a head injury or breathlessness); maintain the airway and give high-flow oxygen.
3. Insert one or two wide-bore IV cannulas, take blood for tests and cross-match, and give rapid fluid replacement (normal saline/ Ringer's lactate, then blood or plasma expanders) as ordered.
4. Give prescribed drugs (e.g. vasopressors, antibiotics for septic shock); treat the cause.
5. Keep the patient warm but not overheated; insert a urinary catheter and record hourly urine output; monitor pulse, BP, SpO2 and consciousness every 15 minutes; reassure the patient and family; record everything.
(ii) Management of haemorrhage:
1. External bleeding: apply firm direct pressure or a pressure dressing over the wound; reinforce rather than remove soaked dressings; elevate a bleeding limb.
2. Inform the surgeon immediately; keep the patient at rest and calm; treat shock as above.
3. Send blood for grouping and cross-matching and haemoglobin; transfuse blood as ordered.
4. Keep the patient nil by mouth and prepare for return to theatre to tie off the bleeding vessel if bleeding continues; give haemostatic drugs as prescribed.
5. Measure and record blood loss and vital signs."""),
    ("9. Wound care is important after surgery. What are the nurse's responsibilities in wound dressing?", 11,
     [("Preparation: check doctor's order, explain the procedure and get consent, ensure privacy, give analgesic if needed before dressing, position comfortably", 2.5),
      ("Asepsis: hand hygiene, sterile dressing set/ gloves, no-touch technique, clean from the cleanest area outward (top to bottom, centre to outside), one swab one stroke", 3),
      ("Assess the wound: size, colour, discharge (amount, colour, odour), edges, sutures, signs of infection/ dehiscence; swab for culture if infected; apply prescribed dressing and secure it; check drains", 3),
      ("After care: dispose of waste safely (infectious waste, sharps), clean equipment, hand hygiene; document findings and report abnormal signs; teach patient and family about wound care and nutrition", 2.5)],
     """Nurse's responsibilities in wound dressing:
1. Before the dressing: check the doctor's order and the patient's identity; explain the procedure and obtain consent; give an analgesic beforehand if the dressing is painful; ensure privacy and a good light; position the patient comfortably; avoid dressing during meals or bed-making.
2. Asepsis: perform hand hygiene; use a sterile dressing set, sterile gloves and a no-touch technique; open packs without contaminating them; clean from the cleanest area to the dirtiest (incision first, then surrounding skin), using one swab for one stroke.
3. Assessment: observe the wound - size, edges, colour, sutures or clips, the amount, colour and odour of discharge, swelling, redness, warmth, pain and any gaping; take a swab for culture if infected.
4. Dressing: apply the prescribed solution and dressing, cover adequately and secure firmly but comfortably; check the drain.
5. After care: dispose of soiled dressings in the correct (infectious waste) bin and sharps in a sharps container; clean or send instruments for sterilisation; perform hand hygiene; leave the patient comfortable.
6. Documentation and reporting: record the wound condition and care given; report signs of infection, bleeding or wound breakdown.
7. Health education: teach the patient and family to keep the wound clean and dry, recognise signs of infection, eat a protein- and vitamin-rich diet and come for suture removal and follow-up."""),
])

Q += case(GROUP_TAG, 2, T, C2, items=[
    ("1. (Stage I) What signs and symptoms will tell you that she is in labour?", 3,
     [("Regular, painful uterine contractions increasing in frequency, duration and strength (e.g. 2 or more in 10 minutes), felt in the back and abdomen", 1),
      ("Progressive effacement and dilatation of the cervix on vaginal examination", 1),
      ("Show (blood-stained mucus discharge); rupture of membranes/ leaking liquor may occur", 1)],
     """True labour is shown by:
1. Regular, painful uterine contractions that increase in frequency, duration and strength (for example two or more in 10 minutes lasting 20 seconds or more), starting in the back and radiating to the front, not relieved by rest.
2. Progressive effacement (thinning) and dilatation of the cervix on vaginal examination.
3. A 'show' - a blood-stained mucus discharge as the cervical plug comes away; the membranes may rupture with leaking of liquor.
(False labour has irregular contractions that do not increase and no change in the cervix.)"""),
    ("2. (Stage I) How will you know that the fetus is all right?", 2,
     [("Fetal heart rate auscultated (Pinard/ Doppler) - normal 110-160 beats per minute, regular, checked after a contraction", 1),
      ("Fetal movements felt by the mother; clear liquor if membranes ruptured (no meconium); normal fetal growth/ fundal height and lie", 1)],
     """1. Listen to the fetal heart with a fetoscope (Pinard) or Doppler for a full minute, especially after a contraction: a regular rate of 110-160 beats per minute is normal; slowing or very fast rates suggest fetal distress.
2. Ask about fetal movements (active movements are reassuring); if the membranes have ruptured, check that the liquor is clear (meconium-stained liquor suggests distress); fundal height and lie consistent with a term fetus."""),
    ("3. (Stage II) What assessment and examinations will you carry out on her?", 10,
     [("History: name, age, gravida/ para, LMP and EDD, onset and frequency of contractions, show, leaking, fetal movements; past obstetric, medical and surgical history; ANC record (blood group, Hb, HIV/ syphilis/ hepatitis B results, tetanus vaccination)", 2),
      ("General examination: general condition, height, weight, pallor, oedema, vital signs (temperature, pulse, BP, respiration), breast and lower limbs; bladder", 2),
      ("Abdominal examination: inspection, fundal height, lie, presentation, position, engagement (fifths palpable), contractions (frequency, duration, strength), fetal heart rate", 2.5),
      ("Vaginal examination (aseptic): cervical dilatation and effacement, membranes and liquor, presenting part, station, position, moulding/ caput, pelvic adequacy", 2.5),
      ("Investigations: urine for protein and sugar, Hb, blood group if not known; start partograph to record findings", 1)],
     """Admission assessment of a woman in active labour:
1. History: name, age, gravida and para; last menstrual period and expected date of delivery; onset, frequency and strength of contractions; show; leaking of liquor; fetal movements; past pregnancies and deliveries, medical and surgical history, allergies; antenatal card - blood group, haemoglobin, results of HIV, syphilis and hepatitis B tests, tetanus immunisation, any problems in this pregnancy.
2. General examination: general condition, height and weight; pallor, jaundice, oedema; vital signs - temperature, pulse, blood pressure and respiration; breasts; varicose veins; state of the bladder (encourage her to empty it).
3. Abdominal examination: inspection (size, shape, scars); fundal height; lie, presentation and position of the fetus; engagement of the head (fifths palpable above the brim); uterine contractions - frequency, duration and strength over 10 minutes; fetal heart rate.
4. Vaginal examination (with aseptic technique, after explaining): state of the vulva and vagina; cervical effacement and dilatation; whether membranes are intact or ruptured and the colour of the liquor; presenting part, its station and position; moulding and caput; adequacy of the pelvis.
5. Investigations: urine for protein and sugar (and ketones); haemoglobin and blood group if not known.
6. Record all findings and start the partograph once she is in active labour, to monitor progress, maternal and fetal condition."""),
    ("4. (Stage III) The baby was blue and limp and did not breathe. What will you do?", 5,
     [("Call for help; dry the baby quickly with a warm cloth, keep warm (remove wet cloth, cover, under radiant warmer); stimulate by rubbing the back", 1),
      ("Position the head slightly extended (neutral 'sniffing' position); clear the airway - suction mouth then nose only if secretions block it", 1),
      ("If still not breathing within 1 minute (the Golden Minute): start bag-and-mask ventilation with room air, 40 breaths per minute, watch chest rise", 1.5),
      ("Reassess after 1 minute: heart rate/ breathing; if heart rate below 60 after effective ventilation, chest compressions with ventilation (3:1); oxygen; refer/ call doctor; record Apgar", 1),
      ("Keep the baby warm, inform and reassure mother, document; post-resuscitation care (monitor, early breastfeeding when stable)", 0.5)],
     """Newborn resuscitation (Helping Babies Breathe / neonatal resuscitation approach):
1. Call for help. Note the time of birth. Dry the baby quickly and thoroughly with a warm cloth, remove the wet cloth and keep the baby warm (skin-to-skin or under a radiant warmer); drying and rubbing the back also stimulate breathing.
2. Position the head in a neutral, slightly extended position to open the airway; clear secretions with a suction bulb or catheter (mouth then nose) only if they block the airway.
3. If the baby is still not breathing within one minute of birth (the 'Golden Minute'), clamp and cut the cord and start bag-and-mask ventilation with room air at about 40 breaths per minute, checking that the chest rises.
4. After one minute of ventilation, reassess breathing and heart rate. If the heart rate is below 100, continue ventilation and correct the technique; if it stays below 60 per minute despite effective ventilation, start chest compressions with ventilation (3 compressions : 1 breath) and give oxygen; call the doctor/ paediatrician and prepare to refer.
5. When the baby breathes well, keep warm, monitor breathing, colour and heart rate, give to the mother for skin-to-skin contact and early breastfeeding; inform and support the mother; record the Apgar scores and the actions taken."""),
    ("5. (Stage IV) What will you include in your initial assessment of Mrs Wangmo, and why?", 6,
     [("Rapid general assessment: general condition, level of consciousness, pallor, anxiety - to detect shock", 1.5),
      ("Vital signs - pulse, blood pressure, respiration, temperature - to detect hypovolaemic shock (rapid pulse, low BP) and infection", 1.5),
      ("Amount of blood loss (pads, linen, clots) and whether bleeding continues - to judge severity (PPH = 500 mL or more after vaginal birth)", 1.5),
      ("Palpate the uterus - tone (soft/ firm), height; bladder full or not - atony is the commonest cause; full bladder prevents contraction", 1.5)],
     """Initial (rapid) assessment and the reasons:
1. General condition - level of consciousness, colour (pallor), sweating, restlessness, anxiety: to see quickly whether she is in shock and needs emergency resuscitation.
2. Vital signs - pulse, blood pressure, respiration and temperature: a fast weak pulse, low BP and rapid breathing indicate hypovolaemic shock; fever suggests infection.
3. Amount and nature of the bleeding - inspect pads, linen and clots and estimate the blood loss; check whether bleeding is continuing: to judge the severity (postpartum haemorrhage is a loss of 500 mL or more after vaginal birth, or any loss that affects her condition) and urgency.
4. Uterus - palpate its tone and height: a soft, boggy uterus means atony, the commonest cause of PPH, and needs massage and uterotonics; also check the bladder, because a full bladder stops the uterus contracting."""),
    ("6. (Stage IV) What particular aspects of Mrs Wangmo's examination will help you make a diagnosis or identify her problems/ needs, and why?", 3,
     [("Uterine tone: soft and relaxed = atonic PPH; firm and contracted points to other causes", 1),
      ("Placenta and membranes: incomplete = retained products/ fragments", 1),
      ("Perineum, vagina and cervix: tears/ lacerations cause bleeding with a firm uterus; (also clotting - blood that does not clot suggests coagulopathy)", 1)],
     """The causes of postpartum haemorrhage are the '4 Ts' - tone, tissue, trauma and thrombin - and the examination looks at each:
1. Uterine tone - a soft, poorly contracted uterus means atonic PPH; a firm, well-contracted uterus means the cause is elsewhere.
2. The placenta and membranes - if they are incomplete, retained placental tissue is preventing contraction.
3. The perineum, vagina and cervix - tears or lacerations bleed even when the uterus is firm.
(Also check whether the blood clots - failure to clot suggests a coagulation disorder.)"""),
    ("7. (Stage V) Based on these findings, what is Mrs Wangmo's diagnosis (problem/ need)?", 1,
     [("Primary postpartum haemorrhage most probably due to genital tract trauma (cervical/ vaginal tears), since the uterus is firm and the placenta complete", 1)],
     "Primary postpartum haemorrhage (bleeding within 24 hours of birth) most probably due to trauma - tears of the cervix or upper vagina - because the uterus is firm and well contracted, the placenta is complete and the perineum is intact."),
    ("8. (Stage V) Based on your diagnosis, what is your plan of care for Mrs Wangmo, and why?", 5,
     [("Call for help/ doctor; keep her warm, lying flat; monitor vitals and bleeding closely - she is still bleeding and may go into shock", 1),
      ("IV access with wide-bore cannula, blood for Hb, grouping and cross-match; IV fluids; blood transfusion if needed - replace losses and prevent shock", 1),
      ("Good light, speculum examination of cervix and vagina (with analgesia/ anaesthesia) to locate tears; repair tears; apply pressure/ pack if needed until repair - stop the source of bleeding", 1.5),
      ("Empty the bladder/ catheter, keep the uterus contracted (oxytocin as ordered), record intake-output; refer if repair not possible", 1),
      ("Reassure, explain; post-repair monitoring, iron supplements, observe for infection; document", 0.5)],
     """Plan of care:
1. Call for help and inform the doctor; stay with her, keep her lying flat and warm, and reassure her - she is still bleeding and at risk of shock.
2. Insert a wide-bore IV cannula, take blood for haemoglobin, grouping and cross-matching; start IV fluids (normal saline/ Ringer's lactate) and arrange blood transfusion if needed - to replace the volume lost.
3. Monitor pulse, blood pressure, respiration, consciousness, uterine tone and blood loss every 15 minutes; catheterise to empty the bladder and measure urine output - to detect deterioration early and keep the uterus contracted.
4. Under a good light and with adequate pain relief or anaesthesia, examine the cervix and vagina with a speculum to find the tears, and repair them (or apply firm pressure/ a vaginal pack and refer if repair is beyond the facility) - because trauma is the probable cause and the bleeding stops only when the tears are sutured.
5. Continue oxytocin as ordered to keep the uterus contracted; after repair, monitor bleeding and vital signs, give iron and folic acid, watch for infection, encourage breastfeeding, and record everything."""),
    ("9. (Stage VI) What advice/ instructions will you give her on discharge?", 5,
     [("Nutrition: balanced diet with extra protein, iron-rich foods, fluids; continue iron and folic acid (anaemia after PPH)", 1),
      ("Exclusive breastfeeding for 6 months, on demand; breast care; cord care and keeping baby warm; baby's immunisation", 1),
      ("Personal hygiene, perineal care, rest and sleep, gradual activity, postnatal exercises", 1),
      ("Family planning/ birth spacing advice and methods; resume intercourse when comfortable", 1),
      ("Danger signs in mother (heavy bleeding, fever, foul discharge, severe headache, breast pain) and baby (poor feeding, fever, jaundice, difficult breathing) - come at once; postnatal follow-up visits", 1)],
     """Discharge advice:
1. Diet and medicines: eat a balanced diet with extra protein, green leafy vegetables, meat, eggs and pulses and plenty of fluids; continue iron and folic acid tablets for at least 3 months because of the blood loss.
2. Breastfeeding and baby care: breastfeed exclusively for 6 months, on demand, day and night; keep the baby warm and clean; keep the cord stump clean and dry; complete the baby's immunisations on schedule.
3. Hygiene and rest: daily bath, perineal hygiene and changing pads regularly; adequate rest and sleep; gradual return to activity; postnatal exercises.
4. Family planning: discuss birth spacing and choose a method (e.g. lactational amenorrhoea, progestogen-only pill, injectable, IUCD, condoms).
5. Danger signs: return at once for heavy bleeding, fever, foul-smelling discharge, severe headache or fits, painful swollen breasts, calf pain, or depression; for the baby - poor feeding, fever, fast breathing, jaundice, convulsions or a red cord.
6. Attend postnatal check-ups as advised."""),
    ("10. (Stage VI) What are the things to be included in the postnatal examination of the mother?", 6,
     [("General condition, vital signs (temperature, pulse, BP), pallor/ Hb (anaemia after PPH), sleep, mood (postnatal depression)", 1.5),
      ("Breasts: engorgement, cracked nipples, mastitis; breastfeeding problems", 1),
      ("Abdomen: involution of the uterus (fundal height, tenderness); bladder and bowel function", 1),
      ("Lochia (amount, colour, odour); perineum/ tears and suture line healing; signs of infection", 1.5),
      ("Legs (calf tenderness, DVT), oedema; counselling on family planning, nutrition, immunisation of the baby; supplements given", 1)],
     """Postnatal examination of the mother:
1. General condition and history - how she feels, sleep, appetite, mood (screen for postnatal depression), any complaints.
2. Vital signs - temperature, pulse, blood pressure and respiration; pallor and haemoglobin (anaemia after the haemorrhage).
3. Breasts - engorgement, cracked or sore nipples, lumps or signs of mastitis; how breastfeeding is going.
4. Abdomen - involution of the uterus (fundal height decreasing, no tenderness); bladder (passing urine normally, no retention or incontinence) and bowels.
5. Lochia - amount, colour (rubra, serosa, alba) and smell; perineum and vagina - healing of tears and sutures, signs of infection.
6. Legs - calf pain, swelling or tenderness (deep vein thrombosis), oedema, varicose veins.
7. Counselling - family planning, nutrition and supplements, rest, hygiene, danger signs and the baby's immunisation; record findings and plan the next visit."""),
    ("11. List the types of routine immunisation/ vaccination given to children in Bhutan.", 4,
     [("BCG (tuberculosis) at birth; hepatitis B birth dose", 0.5),
      ("Polio vaccines - oral polio vaccine (OPV) and inactivated polio vaccine (IPV)", 0.5),
      ("Pentavalent vaccine (DPT + hepatitis B + Haemophilus influenzae type b); DPT booster; Td/ tetanus-diphtheria for older children", 1),
      ("Measles-rubella (MR) vaccine (two doses); pneumococcal conjugate vaccine (PCV)", 1),
      ("Rotavirus vaccine (where included); HPV vaccine for 12-year-old girls (and later boys) against cervical cancer", 1)],
     """Routine childhood vaccines in Bhutan's Expanded Programme on Immunisation (EPI):
1. BCG - against tuberculosis, given at birth (with a birth dose of hepatitis B vaccine).
2. Polio vaccines - oral polio vaccine (OPV) in several doses and inactivated polio vaccine (IPV).
3. Pentavalent vaccine - diphtheria, pertussis, tetanus, hepatitis B and Haemophilus influenzae type b (DPT-HepB-Hib), three doses in infancy, followed by a DPT booster.
4. Measles-rubella (MR) vaccine - two doses (introduced in 2006, replacing measles vaccine).
5. Pneumococcal conjugate vaccine (PCV) and rotavirus vaccine - in the newer schedule.
6. HPV vaccine for girls of about 12 years (from 2010-2011; boys added later) against cervical cancer, and tetanus-diphtheria (Td) boosters for school children.
(In 2010 the schedule was BCG, OPV, pentavalent/ DPT-HepB, measles/ MR, DT/ TT and HPV; newer vaccines were added later.)"""),
], issues=())
for q in Q:
    if q.get("key") == "C2Q11":
        q["issues"] = ["Bhutan's current routine schedule (hepatitis B birth dose, PCV, rotavirus, HPV for boys, exact doses) should be confirmed by a nursing/ EPI expert against the latest Ministry of Health EPI manual."]
PATTERN = STANDARD
