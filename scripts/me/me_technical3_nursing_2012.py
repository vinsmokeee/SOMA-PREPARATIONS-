"""ME Technical Paper III (Subject Specialisation Paper), Nursing, BCSE 2012 - real paper (RCSC PDF; exam held 14 Oct 2012).
This PDF has a text layer: the text was taken with pdftotext and compared with the page images (no figures or tables). All
9 pages are present (MCQs 1-30, Part II 1-4, Case Study 1 and 2).
Standard pattern, same as the 2025 Nursing paper (the latest): 30 MCQs, 4 short answers x 5, Case I or Case II x 50.
Re-layout: Part I (30 x 1), Part II (4 x 5) and both cases (50 each; Case 1 2/3/2/3/2/1/5/9/8/1/2/2/10, Case 2
2/3/2/1/10/10/5/8/4/5) already match and keep their printed marks. Short answer 2 printed five definitions x 1 mark (i-v);
the second (therapeutic communication) repeats a live item (below), so it is left out and the other four definitions are
re-marked 1.25 each (a)-d)).
Repeats (already live; recorded as 2012 appearances, not loaded again and not padded):
- Short answer 2 ii) 'Therapeutic communication' (define, 1 mark) = live Nursing part 'a) What is therapeutic
  communication? (1 mark)'.
- MCQ 23 (65-year-old admitted for spinal stenosis surgery - when do discharge training and planning begin) = live
  Nursing 2013 MCQ 'A 5-year-old boy has been admitted to the paediatric ward for abdominal surgery. When do discharge
  teaching and planning begin for him?' - same question, same four options (answer: upon admission).
Similar topics kept (different questions): MCQ 12 (packed red cells - most accurate statement) beside the live MCQ on a
febrile patient before transfusion; MCQ 15 (MRI contraindication - pacemaker) beside the live 'actions before MRI'; MCQ 24
(seizure orders - restraining limbs NOT included) beside the live seizure EXCEPT MCQ (forcing the mouth open); Case 2
(UTI in a young woman) beside the live 2023 Case II (urosepsis in Mr Leki - different questions); short answer 4 (oxygen
indications and methods) beside live COPD oxygen items.
Replaced by new MCQs (marked new), so Part I has 26 real + 3 new = 29 (MCQ 23 is a repeat, not padded):
- 6 (hip replacement: options b and c are printed identically - 'Scant bloody discharge on the surgical dressing' - so the
  question is flawed as printed) -> N1;
- 11 (after cholecystectomy, ability to 'breathe deeply' vs 'swallow' (gag reflex) - question banks differ; no single key
  could be confirmed on the web) -> N2;
- 29 (most common site of disc herniation: L4-5 and L5-S1 are both given as the most common level by different sources)
  -> N3.
Small fixes to the printed wording: MCQ 2 'experienced a (MI)' -> 'a myocardial infarction (MI)', 'would most like be'
-> 'would most likely be'; MCQ 12 '20g.' -> '20-gauge'; MCQ 22 'lined with_____________ cells' -> 'lined with ______
cells'; Case 1 'blood pressure 116/90 mm2 Hg' -> '116/90 mmHg', 'aspirate aminotransferase' -> 'aspartate
aminotransferase', 'Laboratory test reveal' -> 'Laboratory tests reveal', 'Physical examination reveal' -> 'reveals';
Case 2 'Name 2 of the commonest UTI-causing organism' -> 'organisms'.
Notes: MCQ 26 is keyed b (12-lead ECG within 10 minutes of arrival, as in acute coronary syndrome guidelines). Case 1 Q4
asks for one complication for 3 marks: the model answer names one and explains it. Case 1 Q6: serum lipase is the
preferred test (amylase also accepted).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Nursing): BCSE 2012, batch 1"
GROUP_TAG = "nurse2012"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "nursing"
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Nursing"
ADDS_TO_PAPER = True

_M = [
    (1, "The following clients present to the emergency department at the same time. Which should the nurse schedule to be seen first?", ["25 year old with headache and fever.", "38 year old with sore throat, fever, and swollen lymph glands.", "40 year old with severe headache, vomiting and stiff neck.", "44 year old limping on a very swollen bruised ankle."]),
    (2, "A patient has recently experienced a myocardial infarction (MI) within the last 4 hours. Which of the following medications would most likely be administered?", ["Streptokinase.", "Atropine.", "Acetaminophen.", "Warfarin."]),
    (3, "After receiving report on four clients at 7am, what should the nurse complete first?", ["Call physician to report antiemetic for client who has been vomiting.", "Notify family of a client who needs to be transferred to ICU for chest pain.", "Call a potassium level of 5.9 to the attention of the physician.", "Begin routine assessment rounds, starting with the sickest client."]),
    (4, "A patient has been hospitalized with pneumonia and is about to be discharged. A nurse provides discharge instructions to the patient and his family. Which misunderstanding by the family indicates the need for more detailed information?", ["The patient may resume normal home activities as tolerated but should avoid physical exertion and get adequate rest.", "The patient should resume a normal diet with emphasis on nutritious, healthy foods.", "The patient may discontinue the prescribed course of oral antibiotics once the symptoms have completely resolved.", "The patient should continue use of the incentive spirometer to keep airways open and free of secretions."]),
    (5, "The charge nurse on the cardiac unit is planning assignments for the day. Which of the following is the most appropriate assignment for the staff nurse that has been reassigned from labor and delivery?", ["A one-week postoperative coronary bypass patient, who is being evaluated for placement of a pacemaker prior to discharge.", "A suspected myocardial infarction patient on telemetry, just admitted from the Emergency Department and scheduled for an angiogram.", "A patient with unstable angina being closely monitored for pain and medication titration.", "A post-operative valve replacement patient who was recently admitted to the unit because all surgical beds were filled."]),
    (6, "A nurse is caring for a patient who has had hip replacement. The nurse should be most concerned about which of the following findings?", ["Complaints of pain during repositioning.", "Scant bloody discharge on the surgical dressing.", "Scant bloody discharge on the surgical dressing.", "Temperature of 101.8 F (38.7 C)."]),
    (7, "A nurse cares for a patient who has a nasogastric tube attached to low suction because of a suspected bowel obstruction. Which of the following arterial blood gas results might be expected in this patient?", ["pH 7.52, PCO2 54 mm Hg.", "pH 7.42, PCO2 40 mm Hg.", "pH 7.25, PCO2 25 mm Hg.", "pH 7.38, PCO2 36 mm Hg."]),
    (8, "As the nurse in-charge, you are reviewing client messages for a return call. Which client should the nurse call back first?", ["A client 36 weeks gestation complaining of facial edema.", "A client 24 weeks gestation complaining of urinary frequency.", "A client 12 weeks gestation who had five episodes of vomiting in 36 hours.", "A client 20 weeks gestation complaining of white, thick vaginal discharge."]),
    (9, "A patient is admitted to the hospital for routine elective surgery. Included in the list of current medications is Coumadin (warfarin) at a high dose. Concerned about the possible effects of the drug, particularly in a patient scheduled for surgery, the nurse anticipates which of the following actions?", ["Draw a blood sample for prothrombin (PT) and international normalized ratio (INR) level.", "Administer vitamin K.", "Draw a blood sample for type and crossmatch and request blood from the blood bank.", "Cancel the surgery after the patient reports stopping the Coumadin one week previously."]),
    (10, "A nurse is counseling the mother of a newborn infant with hyperbilirubinemia. Which of the following instructions by the nurse is NOT correct?", ["Continue to breastfeed frequently, at least every 2-4 hours.", "Follow up with the infant's physician within 72 hours of discharge for a recheck of the serum bilirubin and exam.", "Watch for signs of dehydration, including decreased urinary output and changes in skin turgor.", "Keep the baby quiet and swaddled, and place the bassinet in a dimly lit area."]),
    (11, "A patient after undergoing cholecystectomy returns from the operating room. When assessing her respiratory status as she recovers from general anaesthesia, it is of primary importance for the nurse to evaluate the patient's ability to:", ["Inhale voluntarily", "Breathe deeply", "Swallow", "Speak"]),
    (12, "A hospitalized patient is receiving packed red blood cells (PRBCs) for treatment of severe anemia. Which of the following is the most accurate statement?", ["Transfusion reaction is most likely immediately after the infusion is completed.", "PRBCs are best infused slowly through a 20-gauge IV catheter.", "PRBCs should be flushed with a 5% dextrose solution.", "A nurse should remain in the room during the first 15 minutes of infusion."]),
    (13, "A nurse is caring for a patient with acute lymphoblastic leukemia (ALL). Which of the following is the most likely age range of the patient?", ["3-10 years.", "25-35 years.", "45-55 years.", "over 60 years."]),
    (14, "A patient tells you that her urine is starting to look discolored. If you believe this change is due to medication, which of the following patient's medication does not cause urine discoloration?", ["Sulfasalazine", "Levodopa", "Phenolphthalein", "Aspirin"]),
    (15, "A patient is scheduled for a magnetic resonance imaging (MRI) scan for suspected lung cancer. Which of the following is a contraindication to the study for this patient?", ["The patient is allergic to shellfish.", "The patient has a pacemaker.", "The patient suffers from claustrophobia.", "The patient takes anti-psychotic medication."]),
    (16, "A patient who has been diagnosed with vasospastic disorder (Raynaud's disease) complains of cold and stiffness in the fingers. Which of the following descriptions is most likely to fit the patient?", ["An adolescent male.", "An elderly woman.", "A young woman.", "An elderly man."]),
    (17, "Which of the following conditions most commonly causes acute glomerulonephritis?", ["A congenital condition leading to renal dysfunction.", "Prior infection with group A Streptococcus within the past 10-14 days.", "Viral infection of the glomeruli.", "Nephrotic syndrome."]),
    (18, "A 34 year old female has recently been diagnosed with an autoimmune disease. She has also recently discovered that she is pregnant. Which of the following is the only immunoglobulin that will provide protection to the fetus in the womb?", ["IgA", "IgD", "IgE", "IgG"]),
    (19, "A child weighing 30 kg arrives at the clinic with diffuse itching as the result of an allergic reaction to an insect bite. Diphenhydramine (Benadryl) 25 mg 3 times a day is prescribed. The correct pediatric dose is 5 mg/kg/day. Which of the following best describes the prescribed drug dose?", ["It is the correct dose.", "The dose is too low.", "The dose is too high.", "The dose should be increased or decreased, depending on the symptoms."]),
    (20, "A child is admitted to the hospital with a diagnosis of Wilm's tumor, stage II. Which of the following statements most accurately describes this stage?", ["The tumor is less than 3 cm. in size and requires no chemotherapy.", "The tumor did not extend beyond the kidney and was completely resected.", "The tumor extended beyond the kidney but was completely resected.", "The tumor has spread into the abdominal cavity and cannot be resected."]),
    (21, "A patient is admitted to the oncology unit for diagnosis of suspected Hodgkin's disease. Which of the following symptoms is typical of Hodgkin's disease?", ["Painful cervical lymph nodes.", "Night sweats and fatigue.", "Nausea and vomiting.", "Weight gain."]),
    (22, "The innermost layer of a blood vessel is lined with ______ cells", ["Simple squamous.", "Stratified squamous.", "Simple cuboidal epithelium.", "Stratified cuboidal epithelium."]),
    (23, "A 65 year old man has been admitted to the hospital for spinal stenosis surgery. When does the discharge training and planning begin for this patient?", ["Following surgery.", "Upon admit.", "Preoperative discussion.", "Within 48 hours of discharge."]),
    (24, "A child is admitted to the hospital with an uncontrolled seizure disorder. The admitting physician writes orders for actions to be taken in the event of a seizure. Which of the following actions would NOT be included?", ["Notify the physician.", "Restrain the patient's limbs.", "Position the patient on his/her side with the head flexed forward.", "Administer rectal diazepam."]),
    (25, "A newly diagnosed 8-year-old child with type I diabetes mellitus and his mother are receiving diabetes education prior to discharge. The physician has prescribed Glucagon for emergency use. The mother asks the purpose of this medication. Which of the following statements by the nurse is correct?", ["Glucagon enhances the effect of insulin in case the blood sugar remains high one hour after injection.", "Glucagon treats hypoglycemia resulting from insulin overdose.", "Glucagon treats lipoatrophy from insulin injections.", "Glucagon prolongs the effect of insulin, allowing fewer injections."]),
    (26, "A patient arrives at the emergency department complaining of mid-sternal chest pain. Which of the following nursing action should take priority?", ["A complete history with emphasis on preceding events.", "An electrocardiogram.", "Careful assessment of vital signs.", "Chest exam with auscultation."]),
    (27, "A nurse is performing routine assessment of an IV site in a patient receiving both IV fluids and medications through the line. Which of the following would indicate the need for discontinuation of the IV line as the next nursing action?", ["The patient complains of pain on movement.", "The area proximal to the insertion site is reddened, warm, and painful.", "The IV solution is infusing too slowly, particularly when the limb is elevated", "A hematoma is visible in the area of the IV insertion site."]),
    (28, "Which of the following documents specifically addresses the nurse's use of the nursing process?", ["Code for Nurses.", "Hospital Philosophy of Nursing.", "Patient's Bill of Rights.", "Standards of Nursing Practice."]),
    (29, "Which of the following is the most common site of disc herniation?", ["C6-7", "T12-L1", "L4-5", "L5-S1"]),
    (30, "Which of the following supplies the muscles of the perineum?", ["Pudendal nerve.", "Sciatic nerve.", "Femoral nerve.", "Tibial nerve."]),
]
import json as _json
MCQ = _json.dumps([{"n": n, "stem": s, "opts": o} for n, s, o in _M])
KEY = {
    1: ("c", "Severe headache, vomiting and neck stiffness suggest meningitis (or subarachnoid haemorrhage) - a life-threatening emergency seen first."),
    2: ("a", "Within the first hours of an MI a thrombolytic such as streptokinase dissolves the coronary clot (where PCI is not available)."),
    3: ("c", "A potassium of 5.9 mmol/L (hyperkalaemia) can cause dangerous arrhythmias and must be reported to the physician at once."),
    4: ("c", "Antibiotics must be taken for the full prescribed course even when symptoms resolve, to prevent relapse and resistance."),
    5: ("a", "A nurse from another specialty should get the stable patient; the new MI, unstable angina and fresh valve patients need experienced cardiac nurses."),
    7: ("a", "Nasogastric suction removes gastric acid, causing metabolic alkalosis (high pH) with compensatory CO2 retention."),
    8: ("a", "Facial oedema at 36 weeks may signal pre-eclampsia, which needs urgent assessment; the others are common in pregnancy."),
    9: ("a", "PT/INR shows how anticoagulated the patient is before surgery; vitamin K or other action follows the result and the doctor's order."),
    10: ("d", "A jaundiced baby should not be kept in a dim place: exposure to light (and phototherapy if ordered) helps break down bilirubin."),
    12: ("d", "Most severe (acute haemolytic) reactions start within the first 15 minutes, so the nurse stays with the patient then."),
    13: ("a", "ALL is the commonest childhood cancer, with a peak at about 2-5 years; most patients are young children."),
    14: ("d", "Sulfasalazine (orange-yellow), levodopa (dark) and phenolphthalein (pink-red in alkaline urine) colour the urine; aspirin does not."),
    15: ("b", "A pacemaker is a contraindication to MRI because the strong magnetic field can disturb or damage it (unless MRI-conditional)."),
    16: ("c", "Raynaud's disease (primary) is most common in young women."),
    17: ("b", "Acute (post-streptococcal) glomerulonephritis follows a group A beta-haemolytic streptococcal throat or skin infection by 1-3 weeks."),
    18: ("d", "IgG is the only immunoglobulin that crosses the placenta, giving the foetus passive immunity."),
    19: ("b", "Correct dose = 5 mg x 30 kg = 150 mg/day; 25 mg x 3 = 75 mg/day, so the prescribed dose is too low."),
    20: ("c", "Stage II Wilms' tumour has spread beyond the kidney (e.g. into the renal sinus or perirenal tissue) but was completely removed."),
    21: ("b", "Hodgkin's disease typically has painless lymphadenopathy with 'B' symptoms - night sweats, fever, weight loss - and fatigue."),
    22: ("a", "The tunica intima is lined by endothelium, a simple squamous epithelium."),
    24: ("b", "Limbs must never be restrained during a seizure (risk of injury); notify the doctor, turn on the side and give rectal diazepam as ordered."),
    25: ("b", "Glucagon raises blood glucose; it is given for severe hypoglycaemia when the child cannot take sugar by mouth."),
    26: ("b", "In chest pain a 12-lead ECG should be done within 10 minutes of arrival to detect ST-elevation MI and start treatment quickly."),
    27: ("b", "Redness, warmth and pain along the vein above the site mean phlebitis: stop the infusion and remove the cannula."),
    28: ("d", "Standards of Nursing Practice (e.g. ANA standards) are organised around the steps of the nursing process."),
    30: ("a", "The pudendal nerve (S2-S4) supplies the perineal muscles and external sphincters."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T)
Q += [
    new_mcq(1, T, "On the first day after a total hip replacement, which finding should the nurse report to the surgeon immediately?", ["Sudden severe hip pain with the operated leg shortened and internally rotated", "Pain of 4/10 on moving in bed", "A small amount of serous drainage in the wound drain", "Mild swelling around the incision"], "a",
            "Sudden pain with shortening and rotation of the operated leg suggests dislocation of the prosthesis, an emergency; the others are expected after surgery."),
    new_mcq(2, T, "When a patient is received in the post-anaesthesia care unit after general anaesthesia, the nurse's first priority is to assess", ["Airway patency and breathing", "The surgical dressing", "Urine output", "Pain score"], "a",
            "Airway and breathing come first (the ABC): anaesthetic drugs and the tongue can obstruct the airway and depress breathing."),
    new_mcq(3, T, "In most adults the spinal cord ends (conus medullaris) at the level of the", ["L1-L2 vertebrae", "T10 vertebra", "L4-L5 vertebrae", "S2 vertebra"], "a",
            "The adult spinal cord usually ends at about L1-L2, so lumbar puncture is done below it, at L3-L4 or L4-L5."),
]
Q += [
    saq(1, T, """Answer the following questions on nasogastric tubes.
a) Define nasogastric tube insertion. (1 mark)
b) List down four indications for nasogastric gavage. (4 marks)""",
        [("a) Passing a flexible tube through the nostril, down the nasopharynx and oesophagus into the stomach (for feeding, drug giving, drainage or lavage)", 1),
         ("b) Four indications, 1 each: unable to swallow/ dysphagia (stroke, unconscious patient), head and neck/ oral surgery or injury, premature or very sick infants with poor suck, severe malnutrition/ anorexia needing supplementary feeds, oesophageal obstruction/ coma, giving medicines to patients who cannot swallow, burns/ high calorie needs", 4)],
        """a) Nasogastric tube insertion is the passing of a flexible tube through a nostril, the nasopharynx and the oesophagus into the stomach, for feeding (gavage), giving medicines, aspirating (draining) stomach contents or lavage.
b) Nasogastric gavage (tube feeding) is indicated when a patient has a working gut but cannot take enough food by mouth, for example: 1. patients who cannot swallow safely - unconscious or comatose patients, stroke with dysphagia; 2. after surgery or injury to the mouth, jaw, head or neck; 3. premature or sick newborns with poor sucking or swallowing; 4. patients who cannot eat enough - severe malnutrition, anorexia, burns or other high calorie needs; also to give medicines to those who cannot swallow."""),
    saq(2, T, """Define the following terms.
a) Auditory hallucination (1.25 marks)
b) Hypercapnia (1.25 marks)
c) Haemoptysis (1.25 marks)
d) Arthritis (1.25 marks)""",
        [("a) Hearing voices or sounds when there is no external stimulus (false sensory perception), e.g. in schizophrenia", 1.25),
         ("b) Abnormally raised carbon dioxide in the blood - PaCO2 above 45 mmHg", 1.25),
         ("c) Coughing up blood or blood-stained sputum from the lungs/ lower respiratory tract", 1.25),
         ("d) Inflammation of one or more joints, with pain, swelling, stiffness and reduced movement", 1.25)],
        """a) An auditory hallucination is hearing sounds or voices when no one is speaking and there is no external stimulus - a false perception that the person believes is real, common in schizophrenia and other psychoses.
b) Hypercapnia (hypercarbia) is an abnormally high level of carbon dioxide in the blood, an arterial PaCO2 above 45 mmHg, usually from hypoventilation (e.g. COPD, respiratory depression); it causes respiratory acidosis.
c) Haemoptysis is coughing up blood or blood-stained sputum that comes from the lungs or lower respiratory tract (e.g. tuberculosis, lung cancer, bronchiectasis).
d) Arthritis is inflammation of one or more joints, causing pain, swelling, stiffness and reduced movement (e.g. osteoarthritis, rheumatoid arthritis, gout)."""),
    saq(3, T, """Answer the following questions on wounds.
a) Define open and closed wounds. (2 marks)
b) List down three purposes of wound care. (3 marks)""",
        [("a) Open wound: break in the skin or mucous membrane exposing underlying tissue (incision, laceration, abrasion, puncture) - 1; closed wound: tissue injury without a break in the skin (contusion/ bruise, haematoma, crush injury) - 1", 2),
         ("b) Three purposes, 1 each: prevent infection/ contamination, promote healing (moist environment, remove debris/ slough), absorb exudate, protect from trauma, control bleeding, reduce pain/ comfort, allow assessment of the wound, support/ immobilise, psychological comfort", 3)],
        """a) An open wound is an injury in which the skin or mucous membrane is broken, exposing the underlying tissues - for example a surgical incision, laceration, abrasion or puncture wound. A closed wound is an injury to the underlying tissues without a break in the skin - for example a contusion (bruise), haematoma or crush injury.
b) Purposes of wound care: 1. to prevent infection by cleaning the wound and protecting it from contamination; 2. to promote healing by removing debris and slough, keeping a moist healing environment and absorbing exudate; 3. to protect the wound from injury, control bleeding, reduce pain and allow the nurse to assess progress of healing."""),
    saq(4, T, """Answer the following questions on oxygen therapy.
a) Mention three indications for oxygen therapy. (3 marks)
b) Name two methods of oxygen administration. (2 marks)""",
        [("a) Three indications, 1 each: hypoxaemia (SpO2 below about 90-94%, PaO2 below 60 mmHg), acute respiratory distress/ failure (pneumonia, asthma, COPD exacerbation), shock/ low cardiac output/ myocardial infarction with hypoxaemia, cardiac or respiratory arrest/ resuscitation, carbon monoxide poisoning, severe anaemia/ trauma, during and after anaesthesia", 3),
         ("b) Two methods, 1 each: nasal cannula/ prongs, simple face mask, Venturi mask, non-rebreather (reservoir) mask, head box/ hood (infants), oxygen tent, via endotracheal tube/ ventilator, high-flow nasal oxygen", 2)],
        """a) Oxygen is given when tissues are not getting enough oxygen, for example: 1. hypoxaemia - SpO2 below about 90-94% or PaO2 below 60 mmHg (pneumonia, COPD, asthma); 2. acute respiratory distress or failure and cardiorespiratory arrest (resuscitation); 3. shock, heart failure or myocardial infarction with low saturation, carbon monoxide poisoning, severe trauma or blood loss, and after general anaesthesia.
b) Methods: nasal cannula (prongs), 1-6 L/min; face masks - simple face mask (5-10 L/min), Venturi mask (fixed 24-60%), non-rebreather mask with reservoir (10-15 L/min); also head box for infants, oxygen tent, and oxygen through an endotracheal tube or ventilator."""),
]
C1 = """Case Study 1: Acute pancreatitis
Mr X, a 60-year-old male, is admitted to the surgical ward with complaints of nausea, vomiting and abdominal pain. His vital signs on admission are temperature 99.6 °F, blood pressure 116/90 mmHg, pulse 82/min and respiratory rate 22/min. Laboratory tests reveal white blood cell count (WBC) 13,000/mm3, potassium (K+) 3.2 mEq/L, lipase 450 units/L, amylase 306 units/L, total bilirubin 3.5 mg/dL, direct bilirubin 2.5 mg/dL, aspartate aminotransferase (AST) 140 U/L and alanine aminotransferase (ALT) 390 U/L. Physical examination reveals a distended abdomen that is very tender on palpation. Bowel sounds are present in all four quadrants, but are hypoactive. Mr X is diagnosed with acute pancreatitis. He is kept NPO with intravenous (IV) fluids. A nasogastric (NG) tube is inserted to low wall suction. The NG tube is draining yellow-brown drainage."""
C2 = """Case Study 2: Urinary tract infection
Ms Y, a 30-year-old female, is admitted with complaints of fever on and off with low back pain and dysuria. The treating physician has advised a routine urine analysis. Her provisional diagnosis is urinary tract infection. It is her first admission to hospital."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. Define acute pancreatitis.", 2,
       [("Acute inflammation of the pancreas caused by premature activation of its digestive enzymes (autodigestion), with abdominal pain and raised serum amylase/ lipase; may be mild (oedematous) or severe (necrotising)", 2)],
       "Acute pancreatitis is a sudden inflammation of the pancreas in which digestive enzymes (trypsin, lipase) are activated inside the gland and digest it (autodigestion), causing upper abdominal pain, raised serum amylase and lipase and, in severe cases, necrosis, haemorrhage and multi-organ failure."),
    it("2. Mention three common symptoms of acute pancreatitis.", 3,
       [("Three symptoms, 1 each: severe epigastric/ upper abdominal pain radiating to the back (relieved by leaning forward), nausea and vomiting, abdominal distension/ tenderness, fever, tachycardia, jaundice, shock in severe cases", 3)],
       "1. Sudden, severe, constant epigastric or upper abdominal pain radiating to the back, worse after food or alcohol and eased by sitting up and leaning forward. 2. Nausea and vomiting. 3. Abdominal distension and tenderness with fever; in severe cases tachycardia, hypotension, jaundice and bruising of the flanks (Grey Turner's sign) or around the umbilicus (Cullen's sign)."),
    it("3. Mention two types of acute pancreatitis.", 2,
       [("Interstitial oedematous (mild) pancreatitis", 1), ("Necrotising (haemorrhagic, severe) pancreatitis", 1)],
       "1. Interstitial oedematous (mild) acute pancreatitis - the gland is swollen and inflamed without necrosis; most patients recover within a week. 2. Necrotising (haemorrhagic) acute pancreatitis - severe, with necrosis of pancreatic and surrounding tissue, bleeding and risk of infection and organ failure. (By cause, types may also be named as gallstone (biliary) and alcoholic pancreatitis.)"),
    it("4. Name one complication of acute pancreatitis.", 3,
       [("One complication named (1) and explained (2): pancreatic pseudocyst, pancreatic necrosis/ abscess (infected), hypovolaemic shock, ARDS/ pleural effusion, acute kidney injury, hypocalcaemia, hyperglycaemia, DIC, multi-organ failure", 3)],
       "Pancreatic pseudocyst: a collection of pancreatic fluid enclosed by a wall of fibrous or granulation tissue, forming about 4 weeks after an attack; it may cause pain, a mass, infection, bleeding or rupture and is drained if large or symptomatic. (Others: infected pancreatic necrosis or abscess, hypovolaemic shock, acute respiratory distress syndrome, acute kidney injury, hypocalcaemia, hyperglycaemia, multi-organ failure.)"),
    it("5. List two functions of the pancreas.", 2,
       [("Exocrine: secretes pancreatic juice with digestive enzymes (amylase, lipase, trypsinogen) and bicarbonate into the duodenum", 1), ("Endocrine: islets of Langerhans secrete insulin, glucagon (and somatostatin) to control blood glucose", 1)],
       "1. Exocrine function - the acinar cells secrete pancreatic juice containing digestive enzymes (amylase for starch, lipase for fat, trypsinogen and chymotrypsinogen for protein) and bicarbonate, which neutralises stomach acid in the duodenum. 2. Endocrine function - the islets of Langerhans secrete insulin (beta cells) and glucagon (alpha cells), with somatostatin, to regulate blood glucose."),
    it("6. Name the single most widely used test to diagnose acute pancreatitis.", 1,
       [("Serum lipase (or serum amylase) - raised to more than three times the upper limit of normal", 1)],
       "Serum lipase (more specific; serum amylase is also widely used) - a level more than three times the upper limit of normal with typical pain supports the diagnosis."),
    it("7. Identify the assessment findings in Mr X that are consistent with acute pancreatitis.", 5,
       [("Symptoms: nausea, vomiting, abdominal pain", 1), ("Distended, very tender abdomen with hypoactive bowel sounds (paralytic ileus)", 1), ("Raised lipase 450 and amylase 306 units/L", 1), ("WBC 13,000 (inflammation) and low-grade fever 99.6 °F, RR 22", 1), ("Raised bilirubin 3.5/ direct 2.5, AST 140, ALT 390 (biliary obstruction - gallstone pancreatitis); low K+ 3.2 from vomiting", 1)],
       "1. Nausea, vomiting and abdominal pain. 2. Distended abdomen that is very tender, with hypoactive bowel sounds (early paralytic ileus). 3. Raised pancreatic enzymes - lipase 450 units/L and amylase 306 units/L. 4. Leucocytosis (WBC 13,000/mm3), slight fever (99.6 °F) and raised respiratory rate (22/min) showing inflammation. 5. Raised total and direct bilirubin and liver enzymes (ALT 390 more than AST 140), pointing to biliary obstruction - gallstone pancreatitis; hypokalaemia (3.2 mEq/L) from vomiting."),
    it("8. Explain three possible causes of acute pancreatitis.", 9,
       [("Gallstones: stone blocks the common bile duct/ ampulla, reflux of bile and obstruction of pancreatic duct activate enzymes", 3), ("Alcohol: excess intake causes duct spasm, protein plugs, direct toxic effect on acinar cells", 3), ("Third cause explained: hypertriglyceridaemia, ERCP/ surgery/ trauma, drugs (azathioprine, thiazides, valproate), hypercalcaemia, infections (mumps), scorpion venom, idiopathic", 3)],
       "1. Gallstones (the commonest cause): a stone lodges in the common bile duct or at the ampulla of Vater, blocking the pancreatic duct and allowing reflux of bile; enzymes are activated inside the pancreas and digest it. Mr X's raised bilirubin and ALT suggest this cause. 2. Alcohol: heavy drinking causes spasm of the sphincter of Oddi, protein plugs in the ducts and a direct toxic effect on acinar cells, leading to premature enzyme activation. 3. Other causes: very high blood triglycerides, after ERCP, abdominal surgery or trauma, drugs (e.g. azathioprine, thiazide diuretics, valproate), hypercalcaemia, infections such as mumps, and idiopathic cases."),
    it("9. Briefly discuss management options for acute pancreatitis.", 8,
       [("Supportive: NPO/ rest the pancreas, early aggressive IV fluids, electrolyte (K+, Ca) correction, NG suction for vomiting/ ileus", 2), ("Pain relief (opioids/ analgesics), antiemetics, oxygen, monitoring vitals, urine output, glucose", 2), ("Nutrition: early oral/ enteral feeding when tolerated (NG/ NJ), parenteral if needed", 2), ("Treat cause/ complications: ERCP for obstructing stones, cholecystectomy later, antibiotics for infected necrosis, drainage/ necrosectomy, ICU for severe; stop alcohol", 2)],
       "Supportive care is the main treatment. 1. Rest the pancreas: keep NPO initially, NG suction if there is vomiting or ileus. 2. Early IV fluids (crystalloids such as Ringer's lactate) to correct hypovolaemia, with correction of potassium, calcium and glucose; monitor vital signs, urine output and fluid balance. 3. Pain control with analgesics (opioids as needed), antiemetics and oxygen if saturation is low. 4. Nutrition: start oral feeding early when pain and vomiting settle; if not tolerated, enteral feeding by nasogastric or nasojejunal tube, and parenteral nutrition only if enteral is impossible. 5. Treat the cause and complications: ERCP to remove an obstructing common bile duct stone (cholangitis), cholecystectomy before discharge or later for gallstones, stop alcohol, antibiotics only for infected necrosis, drainage of pseudocysts or necrosectomy, ICU care for organ failure."),
    it("10. Name the yellow-brown drainage in Mr X's NG tube.", 1,
       [("Bile-stained (bilious) gastric drainage", 1)],
       "It is bile-stained (bilious) gastric drainage - gastric secretions mixed with bile."),
    it("11. Why is Mr X on NG tube suction?", 2,
       [("Decompresses the stomach, relieves vomiting, distension and paralytic ileus", 1), ("Reduces gastric acid reaching the duodenum, so less secretin/ CCK stimulation - rests the pancreas; prevents aspiration", 1)],
       "NG suction empties and decompresses the stomach, relieving nausea, vomiting, distension and paralytic ileus and preventing aspiration. It also stops gastric acid and food entering the duodenum, reducing secretin and cholecystokinin release and so 'resting' the pancreas by reducing its secretion."),
    it("12. Which types of diet will Mr X advance to when his NPO status is discontinued?", 2,
       [("Start with clear liquids/ soft diet, then low-fat soft or regular low-fat diet", 1), ("High carbohydrate, moderate protein, low fat, small frequent meals; no alcohol (enteral feeding if not tolerated)", 1)],
       "He starts with clear fluids or a soft diet as pain and nausea settle, then advances to a low-fat, high-carbohydrate diet with moderate protein, given as small frequent meals, avoiding fatty and spicy foods and alcohol (current guidelines allow a low-fat soft diet as the first meal when tolerated)."),
    it("13. Write two nursing diagnoses and their interventions for Mr X.", 10,
       [("Diagnosis 1: acute pain related to pancreatic inflammation/ autodigestion and distension (5): analgesics as ordered and pain scoring, position (knee-chest/ sitting leaning forward), NPO and NG suction, quiet environment, relaxation", 5), ("Diagnosis 2: deficient fluid volume/ risk for electrolyte imbalance related to vomiting, NG suction, fluid shift (K+ 3.2) (5): IV fluids and potassium replacement as ordered, intake-output, vitals, urine output, daily weight, monitor electrolytes, calcium/ glucose; or imbalanced nutrition: less than body requirements with appropriate interventions", 5)],
       "1. Acute pain related to inflammation and autodigestion of the pancreas and abdominal distension, as evidenced by abdominal pain and tenderness. Interventions: assess pain regularly with a pain scale; give prescribed analgesics and evaluate their effect; keep NPO with NG suction to reduce pancreatic stimulation; help him into a comfortable position (sitting up, leaning forward or knee-chest); provide a calm environment and relaxation measures. 2. Deficient fluid volume and electrolyte imbalance related to vomiting, NG suction and fluid shift into the abdomen, as evidenced by hypokalaemia (K+ 3.2 mEq/L). Interventions: give IV fluids and potassium as ordered; keep an accurate intake and output chart including NG drainage; monitor vital signs, urine output (at least 0.5 mL/kg/h) and daily weight; monitor serum electrolytes, calcium and glucose and report abnormal results; watch for signs of hypokalaemia (weakness, arrhythmia) and hypocalcaemia (tetany). (Imbalanced nutrition: less than body requirements, with appropriate feeding interventions, is also accepted.)"),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. What do you understand by urinary tract infection?", 2,
       [("Infection (usually bacterial) of any part of the urinary tract - kidneys, ureters, bladder or urethra", 1), ("Lower UTI (cystitis/ urethritis) and upper UTI (pyelonephritis); significant bacteriuria, e.g. 10^5 organisms/ mL", 1)],
       "A urinary tract infection is an infection, usually bacterial, of any part of the urinary tract - the kidneys, ureters, bladder or urethra - shown by significant bacteriuria (usually 10^5 or more organisms per mL of urine). It may be a lower UTI (cystitis, urethritis) or an upper UTI (pyelonephritis); Ms Y's fever and low back pain suggest upper tract involvement."),
    it("2. Name the organs of the urinary tract system.", 3,
       [("Two kidneys", 0.75), ("Two ureters", 0.75), ("Urinary bladder", 0.75), ("Urethra", 0.75)],
       "Two kidneys, two ureters, the urinary bladder and the urethra."),
    it("3. Name two of the commonest UTI-causing organisms.", 2,
       [("Escherichia coli (most common)", 1), ("Second: Klebsiella, Proteus mirabilis, Staphylococcus saprophyticus, Enterococcus, Pseudomonas", 1)],
       "1. Escherichia coli (about 70-90% of uncomplicated UTIs). 2. Klebsiella species (also Proteus mirabilis, Staphylococcus saprophyticus in young women, Enterococcus)."),
    it("4. What is dysuria?", 1,
       [("Painful or burning urination (difficulty or discomfort when passing urine)", 1)],
       "Dysuria is pain, burning or discomfort when passing urine."),
    it("5. Discuss the risk factors for urinary tract infection.", 10,
       [("Female sex - short urethra near the anus/ vagina", 2), ("Sexual activity, spermicides/ diaphragm; poor perineal hygiene, wiping back to front", 2), ("Urinary catheter and instrumentation", 2), ("Obstruction/ stasis: stones, enlarged prostate, pregnancy, neurogenic bladder, incomplete emptying, holding urine/ low fluid intake", 2), ("Host factors: diabetes, immunosuppression, menopause (low oestrogen), congenital abnormalities/ reflux, previous UTI", 2)],
       "1. Female sex: the short female urethra lies close to the anus and vagina, so bowel bacteria reach the bladder easily. 2. Sexual activity, use of a diaphragm or spermicides, and poor perineal hygiene (wiping from back to front). 3. Urinary catheters and instrumentation (cystoscopy), which carry bacteria into the bladder - catheter-associated UTI. 4. Urinary stasis and obstruction: kidney or bladder stones, an enlarged prostate in men, pregnancy (dilated ureters, pressure of the uterus), neurogenic bladder, holding urine for long periods and low fluid intake. 5. Reduced host defences: diabetes mellitus (glucose in urine), immunosuppression, low oestrogen after menopause, congenital abnormalities and vesico-ureteric reflux, and previous UTIs."),
    it("6. What health education would you provide to Ms Y regarding the prevention of urinary tract infection?", 10,
       [("Drink plenty of fluids (2-3 L/day unless restricted) and pass urine frequently; do not hold urine", 2), ("Perineal hygiene: wipe front to back, wash daily, change pads/ underwear, cotton loose underwear", 2), ("Void before and after sexual intercourse; avoid spermicides/ irritant products, douches, perfumed soaps", 2), ("Complete the full course of antibiotics and attend follow-up/ repeat urine test", 2), ("Seek care early for symptoms (fever, dysuria, frequency, loin pain); manage diabetes/ constipation; menstrual hygiene", 2)],
       "1. Drink plenty of fluids (about 2-3 litres a day unless restricted) and empty the bladder regularly, every 3-4 hours; do not hold urine. 2. Keep the perineal area clean: wipe from front to back after using the toilet, wash daily, wear clean, loose cotton underwear and change sanitary pads often during menstruation. 3. Pass urine before and after sexual intercourse and avoid spermicides, vaginal douches and perfumed soaps or sprays that irritate the urethra. 4. Take the full course of prescribed antibiotics even when she feels better, and return for follow-up and a repeat urine test. 5. Report early symptoms such as burning, frequency, fever or loin pain; avoid constipation and, if she has diabetes, keep blood sugar controlled."),
    it("7. How would you prepare Ms Y for the routine urine analysis?", 5,
       [("Explain purpose and procedure in her language, get cooperation/ consent, privacy", 1), ("Give a clean, sterile, labelled container; do not touch the inside", 1), ("Wash hands and clean the perineum/ vulva front to back with water/ soap (no antiseptic)", 1), ("Midstream clean-catch: pass first part into toilet, collect middle portion (about 10-30 mL), finish in toilet; preferably early morning sample, before antibiotics", 1.5), ("Close lid, label, avoid menstrual contamination (note if menstruating), send promptly", 0.5)],
       "Explain the purpose and steps of the test in a language she understands and give privacy. Give her a clean (sterile for culture) labelled container and ask her not to touch its inside. Ask her to wash her hands and clean the vulva from front to back with water (or soap and water, then rinse), keeping the labia apart. Collect a midstream clean-catch specimen: pass the first part of the urine into the toilet, collect the middle part (about 10-30 mL) in the container, then finish in the toilet; an early morning specimen is preferred, and it should be collected before antibiotics are started. Close the lid tightly, note if she is menstruating, and send it to the laboratory at once."),
    it("8. What are the nurse's responsibilities in urine sample collection and transportation?", 8,
       [("Correct identification and labelling (name, ID, ward, date, time, type of specimen) and complete request form", 2), ("Right technique/ container: sterile for culture, midstream or catheter port aseptically, adequate volume, no contamination", 2), ("Transport promptly - within 1-2 hours or refrigerate at 2-8 °C (up to 24 h); upright, sealed, biohazard bag", 2), ("Infection control: gloves, hand hygiene, safe handling of spills; document collection, follow up results and report abnormal results", 2)],
       "1. Identify the patient correctly and label the container with her name, identification number, ward, date, time and type of specimen; complete the laboratory request form with clinical details and any antibiotics given. 2. Use the right container and technique - a sterile container for culture; teach clean-catch midstream collection, or collect from the sampling port of a catheter with aseptic technique (never from the drainage bag); collect enough urine and avoid contamination. 3. Send the specimen promptly - within 1-2 hours - or refrigerate it at 2-8 °C if delay is unavoidable, so bacteria do not multiply; transport it upright with the lid tightly closed in a sealed biohazard bag with the form in a separate pocket. 4. Follow infection prevention: wear gloves, perform hand hygiene and handle spills safely. 5. Document the collection, follow up the result and report abnormal results to the doctor."),
    it("9. Identify one nursing diagnosis and its interventions.", 4,
       [("Diagnosis with related factor and evidence: acute pain/ impaired urinary elimination related to infection and bladder irritation as evidenced by dysuria, low back pain (or hyperthermia related to infection)", 1), ("Interventions with rationale (at least three): give antibiotics/ analgesics/ antipyretics as ordered, increase fluids, warm compress to lower back/ suprapubic area, monitor temperature/ pain/ urine, encourage frequent voiding, hygiene", 3)],
       "Nursing diagnosis: acute pain related to inflammation and infection of the urinary tract, as evidenced by dysuria and low back pain. Interventions: assess pain (site, severity) regularly; give prescribed antibiotics and analgesics/antipyretics on time and monitor their effect; encourage at least 2-3 litres of fluid a day to flush bacteria and dilute urine; apply warmth to the lower back or suprapubic area for comfort; encourage frequent voiding and good perineal hygiene; monitor temperature, urine output and appearance. (Hyperthermia related to infection, with appropriate interventions, is also accepted.)"),
    it("10. Develop a post-hospital care plan for Ms Y.", 5,
       [("Medication: complete full course of antibiotics, analgesics as advised, no self-medication", 1), ("Fluids and hygiene/ prevention practices (as taught), voiding habits", 1), ("Follow-up visit and repeat urine test/ culture after treatment", 1), ("Warning signs to report: fever, loin pain, vomiting, blood in urine, recurrence", 1), ("Lifestyle: rest, nutrition, sexual/ menstrual hygiene; evaluation of goals (symptom free, no recurrence)", 1)],
       "Goal: Ms Y will complete treatment, remain free of symptoms and avoid another infection. Plan: 1. Medicines - take the full course of antibiotics at the right times, even when symptoms go; take only prescribed medicines. 2. Prevention - drink 2-3 litres of fluid a day, empty the bladder regularly and after intercourse, practise front-to-back hygiene and good menstrual hygiene. 3. Follow-up - attend the clinic and give a repeat urine test or culture after treatment, as advised. 4. Warning signs - return at once for fever, chills, loin pain, vomiting, blood in the urine or return of burning. 5. General - adequate rest and a nutritious diet; evaluation at follow-up: symptom-free with a clear urine test."),
])
PATTERN = STANDARD
