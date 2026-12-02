"""ME Technical Paper III (Subject Specialisation Paper), MBBS / Medicine (printed "Medicine and Surgery"), BCSE 2018 -
real paper (PDF sent by the founder; exam held 7 October 2018). Same layout as the 2025 paper (the latest: 30 MCQ x 1,
4 short answers x 5, Case I or Case II x 50), so it is ADDED to the pattern. Case I is 10 + 6 + 4 + 5 + 5 + 5 + 5 + 5 +
5 and Case II 5 + 5 + 5 + 10 + 5 + 10 + 10 (each 50, as printed); no re-layout. Short answers are one-part 5-mark
questions as printed.
Repeats: none found (every item checked against the live MBBS stems, 2019-2025).
Similar topic kept (not the same question): MCQ 3 (co-treat chlamydia with gonorrhoea - live MCQs ask the smear
appearance, discharge type and best site for gonococci), MCQ 12 (a true statement about intussusception - the live MCQ
asks its commonest site), short answer 2 (tuberculous meningitis: aetiology, features, investigations, complications,
management - the live 2021 short answer on a 3-year-old asks the diagnosis, stage 2 features and the CSF test),
short answer 4 (PID causes, presentation, management - the live MCQ asks what PID includes), short answer 1 (acute
pancreatitis - the live MCQ asks the commonest cause of chronic pancreatitis).
Replaced by new MCQs (marked new):
- 18 (hoarseness after thyroidectomy: options b 'recurrent laryngeal' and c 'inferior laryngeal' name the same nerve -
  the inferior laryngeal nerve is the terminal part of the recurrent laryngeal nerve - two right options) -> N1
  (external branch of the superior laryngeal nerve: loss of high-pitched voice).
- 22 (drug that can worsen a head injury managed conservatively: prednisone is the intended key (CRASH trial), but
  morphine is also defensible - respiratory depression raises PaCO2 and intracranial pressure and masks the GCS) ->
  N2 (corticosteroids not recommended in traumatic brain injury).
- 23 ("optimal diagnostic study" for epigastric pain, nausea, jaundice and shoulder pain: ultrasound (first-line) and
  ERCP (diagnostic and therapeutic for a duct stone) both defensible) -> N3 (first-line imaging for gallstones).
Wording fixed: MCQ 4 '37 °C'; MCQ 10 'not a surgical treatment'; MCQ 11 'white cell casts'; MCQ 12 option d '3-4
times' (word missing); MCQ 15 'difficulty abducting the arm'; MCQ 20 option d 'who developed Guillain-Barré syndrome
within 6 weeks of a previous influenza vaccination' (the printed 'after vaccination in the past' is a precaution only
when GBS followed within 6 weeks - CDC/ ACIP); MCQ 30 'Reed-Sternberg'.
For a clinician to confirm: MCQ 7 key (Hirschsprung-associated enterocolitis - IV antibiotics first) and MCQ 19 key
(IV hydration before contrast is the only protective option); drug doses in short answers 2 and 4 (WHO TB meningitis
regimen, CDC 2021 PID regimen) and Case II Q7 (Wilderness Medical Society clinical practice guidelines for acute
altitude illness, 2019 update and 2024 revision: acetazolamide 125 mg twice daily for prevention, 250 mg twice daily
for treatment; dexamethasone 8 mg then 4 mg every 6 hours for HACE; nifedipine ER 30 mg every 12 hours for HAPE);
Case I ultrasound cut-offs for pyloric stenosis (muscle thickness 3 mm or more, channel length 15 mm or more).
No figures.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, MBBS / Medicine): BCSE 2018, batch 1"
GROUP_TAG = "mbbs2018"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "mbbs-medicine"
ADDS_TO_PAPER = True  # 2025 is the latest MBBS paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2018 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "MBBS / Medicine"

MCQ = r"""[
{
"n": 1,
"stem": "A 31-year-old woman comes to the physician for follow-up after an abnormal Pap test and cervical biopsy. The patient's Pap test showed a high-grade squamous intraepithelial lesion (HGSIL). This was followed by colposcopy and biopsy of the cervix. The biopsy specimen also demonstrated HGSIL. The patient was counselled to undergo a loop electrosurgical excision procedure (LEEP). Which of the following represents the potential long-term complications from this procedure?",
"opts": [
"Abscess and chronic pelvic inflammatory disease.",
"Cervical incompetence and cervical stenosis.",
"Constipation and fecal incontinence.",
"Hernia and intraperitoneal adhesions."
]
},
{
"n": 2,
"stem": "A 27-year-old woman, gravida 2, para 2, comes to the physician to have her staples removed after an elective repeat cesarean delivery. Her pregnancy course was uncomplicated. She states that she is doing well except that since the delivery she has noticed some episodes of sadness and tearfulness. She is eating and sleeping normally and has no strange thoughts or thoughts of hurting herself or others. Physical examination is within normal limits for a patient who is status post cesarean delivery. Which of the following is the most likely diagnosis?",
"opts": [
"Maternity blues",
"Postpartum depression",
"Postpartum mania",
"Poststerilization depression"
]
},
{
"n": 3,
"stem": "A 16-year-old female comes to the physician because of an increased vaginal discharge. She developed this symptom 2 days ago. She also complains of dysuria. She is sexually active with one partner and uses condoms intermittently. Examination reveals some erythema of the cervix but is otherwise unremarkable. A urine culture is sent which comes back negative. Sexually transmitted disease testing is performed and the patient is found to have gonorrhea. While treating this patient's gonorrhea infection, treatment must also be given for which of the following?",
"opts": [
"Bacterial vaginosis",
"Chlamydia",
"Herpes",
"Trichomoniasis"
]
},
{
"n": 4,
"stem": "A 16-year-old nulligravid woman comes to the emergency department because of heavy vaginal bleeding. She states that she normally has heavy periods every month but missed a period last month and this period has been unusually heavy with the passage of large clots. She has no medical problems, has no history of bleeding difficulties, and takes no medications. Her temperature is 37C (98.6 F), blood pressure is 110/70 mm Hg, pulse is 96/minute and respirations are 12/minute. Pelvic examination shows a moderate amount of blood in the vagina, a closed cervix, and a normal uterus and adnexae. Hematocrit is 30%. Urine hCG is negative. Which of the following is the most appropriate management?",
"opts": [
"Expectant management",
"Hysteroscopy",
"Oral contraceptive pills",
"Laparotomy"
]
},
{
"n": 5,
"stem": "A 29-year-old woman, gravida 2, para 1, at 38 weeks' gestation comes to the labour and delivery ward with frequent painful contractions. Her prenatal course was significant for a urine culture that showed 100,000 colony-forming units/milliliter of Group-B streptococci and asthma, for which she uses an albuterol inhaler. Examination shows that she is contracting every 2 minutes and her cervix is 5 centimeters dilated and 100% effaced. Which of the following medications should this patient be treated with during labour and delivery?",
"opts": [
"Betamethasone",
"Folic acid",
"Magnesium sulfate",
"Penicillin"
]
},
{
"n": 6,
"stem": "A 31-year-old primigravid woman comes to the physician for a prenatal visit. She is known to be HIV positive. She also has asthma, for which she uses an inhaler. She had a diagnostic laparoscopy at age 20 for pelvic pain and has had no other surgeries. She has no known drug allergies. Extensive counseling is given to the patient regarding vertical transmission of HIV to the fetus. It is recommended to her that she take antiretroviral therapy during the pregnancy to decrease the vertical transmission rate. It is also recommended to her that she have a scheduled cesarean delivery. After consideration of these options, the patient chooses not to take the antiretrovirals and opts for a vaginal delivery. Which of the following represents the approximate risk of vertical transmission (from the mother to the fetus) for this patient?",
"opts": [
"2%",
"8%",
"25%",
"50%"
]
},
{
"n": 7,
"stem": "A 10-day-old full term female is brought to the ER after 10 episodes of bilious emesis and increasing abdominal distension over the last 24 hours. She has no past medical history. She passed stool within 48 hours of life and has had a soft stool every 1 -2 days since discharge. On physical exam, she has mild tachycardia, a distended, tender, tympanic abdomen, and increased tone on digital rectal exam with no retained fecal material. Upon withdrawal of your finger, a large amount of liquid stool and foul smelling gas is released. Which of the following is the BEST initial step in management of this patient?",
"opts": [
"Barium enema",
"IV antibiotics",
"Stool sample for Clostridium difficile toxin",
"Surgical correction"
]
},
{
"n": 8,
"stem": "A 12-yr-old asthmatic boy has developed an asthma exacerbation in the past few days. Asthma symptoms have continued to progress despite frequent albuterol use at home. He comes to the emergency department with chest tightness, dyspnea, and wheezing, and in moderate respiratory distress. In this setting, management should include all of the following EXCEPT:",
"opts": [
"Supplemental oxygen",
"Inhaled albuterol",
"Theophylline",
"Systemic glucocorticoids"
]
},
{
"n": 9,
"stem": "What is the best test to follow up patients with Barrett esophagus?",
"opts": [
"Upper endoscopy",
"Barium swallow",
"CT scan",
"Guaiac stool test"
]
},
{
"n": 10,
"stem": "Which of the following is a not surgical treatment for varicose veins?",
"opts": [
"Ambulatory phlebectomy",
"Laser ablation",
"Endoscopic or catheter -assisted surgery",
"Ultrasound"
]
},
{
"n": 11,
"stem": "In an 18-year-old diabetic female with fever and left flank pain, urine reveals white cells casts in urine. Which of the following diseases is she likely suffering from?",
"opts": [
"Urinary tract infection",
"Pyelonephritis",
"Diabetic nephropathy",
"Renal infarction"
]
},
{
"n": 12,
"stem": "Approximately 10 days after a viral respiratory illness, a 16-month-old child is seen because of abdominal pain and bloody, mucus rectal discharge. A sausage-shaped mass is palpable in the right upper quadrant. Which of the following is TRUE about intussusception?",
"opts": [
"Recurrence rates are common after treatment.",
"It is frequently preceded by a gastrointestinal viral illness.",
"Total parenteral alimentation should precede surgery.",
"Hydrostatic reduction with barium should be attempted at least 3-4."
]
},
{
"n": 13,
"stem": "What finding is found with use of depot medroxyprogesterone acetate (DMPA) contraception?",
"opts": [
"Increased migraines",
"Accelerated bone loss",
"Increased risk of endometrial cancer",
"Increased risk of teratogenicity in future pregnancies"
]
},
{
"n": 14,
"stem": "Which of the following medications is most likely to cause elevated blood pressure and heart rate?",
"opts": [
"Ketorolac",
"Morphine",
"Ketamine",
"Fentanyl"
]
},
{
"n": 15,
"stem": "A patient complains of left shoulder pain and has difficulty abduction the arm. What tendon is most likely involved?",
"opts": [
"Supraspinatus",
"Teres major",
"Triceps",
"Long head of biceps"
]
},
{
"n": 16,
"stem": "When bone is exposed, what is the stage of the decubitus ulcer?",
"opts": [
"I",
"II",
"III",
"IV"
]
},
{
"n": 17,
"stem": "A football player has been having severe right knee pain after an injury. An MRI is performed which the radiologist reads as an \"absent bow tie\" sign. Which of the following is suggested by these results?",
"opts": [
"Bucket handle tear of menisci",
"Patellar tendon fracture",
"Knee dislocation",
"Lateral collateral ligament injury"
]
},
{
"n": 18,
"stem": "Which nerve is most likely to have been injured in a patient who is hoarse after a thyroidectomy?",
"opts": [
"Superior laryngeal",
"Recurrent laryngeal",
"Inferior laryngeal",
"Vagus"
]
},
{
"n": 19,
"stem": "Which practice can prevent the progression of renal impairment to end stage renal disease?",
"opts": [
"Serum creatinine /BUN monthly",
"Intravenous hydration when using radiographic contrast",
"High protein diet",
"Low sodium and high potassium diet"
]
},
{
"n": 20,
"stem": "Which of the following patients should not receive influenza virus vaccine?",
"opts": [
"HIV patients",
"Young children",
"Elderly",
"A patient who develop Guillain-Barre syndrome after vaccination in the past."
]
},
{
"n": 21,
"stem": "A patient complains of chest pain with eating, which is worse with solids. Barium swallow shows a dilated esophagus and achalasia. At which anatomic location is swallowing induced relaxation reduced?",
"opts": [
"Middle of the esophagus",
"Upper esophageal sphincter",
"Lower esophageal sphincter",
"Pharynx"
]
},
{
"n": 22,
"stem": "A patient is involved in a motorbike accident and has severe head trauma. A CT scan reveals swelling of the brain with diffuse bleeding. He has a Glasgow coma score of 10. It is decided to treat this patient conservatively with supportive care. What drug can make the patient's condition worse?",
"opts": [
"Mannitol",
"Phenytoin",
"Prednisone",
"Morphine"
]
},
{
"n": 23,
"stem": "A patient presents with epigastric pain, nausea, jaundice and shoulder pain. The optimal diagnostic study is:",
"opts": [
"Endoscopic retrograde cholangiopancreatography",
"Ultra sound",
"CAT Abdomen and pelvis",
"HIDA scan"
]
},
{
"n": 24,
"stem": "A 65-year-old in neurology clinic demonstrates extensor plantar reflex when his achilles tendon is squeezed. What could this indicate?",
"opts": [
"Achilles tendon rupture",
"Plantar fasciitis",
"Upper motor neuron lesion",
"Intact corticospinal tract"
]
},
{
"n": 25,
"stem": "When assessing a patient with obsessive compulsive disorder, which symptoms would indicate a second neurologic disorder?",
"opts": [
"Stuttering, strange or repetitive vocalizations, motor tics.",
"Anxiety and panic attacks.",
"Eating binges.",
"Use of drugs and alcohol."
]
},
{
"n": 26,
"stem": "During an anxiety attack, which nervous system is activated?",
"opts": [
"Somatic",
"Parasympathetic",
"Sympathetic",
"Voluntary"
]
},
{
"n": 27,
"stem": "An 18-year-old with an inherited disorder presents to the cardiology clinic for a routine exam. He is a tall, thin male who had a pneumothorax two months ago. Auscultation reveals that the chest is clear but he has a \"clicking\" sound in his heart. Which of the following conditions does he most likely have?",
"opts": [
"Marfan syndrome",
"Down syndrome",
"Pericardial effusion",
"Mitral stenosis"
]
},
{
"n": 28,
"stem": "A 70 year old male had been discharged from the hospital 1 day ago after a mild stroke. He calls with new onset of a mild generalized headache without associated symptoms. He had been started on some new medications in the hospital. Select the medication most likely to be causing the headache.",
"opts": [
"Simvastatin",
"Amlodipine",
"Aspirin with extended release dipyridamole",
"Chlorothiazide"
]
},
{
"n": 29,
"stem": "As per ACLS 2015 guideline, what is the correct depth of chest compressions in an adult?",
"opts": [
"As deep as possible",
"Up to 2 inches",
"Between 2 and 2.4 inches",
"At least 3 inches"
]
},
{
"n": 30,
"stem": "Reed-stenberg cells are characteristic of",
"opts": [
"Hodgkin's lymphoma",
"Non – Hodgkin's lymphoma",
"Burkitt's lymphoma",
"B-cell lymphoma"
]
}
]"""

FIX = {
    4: {"stem": "A 16-year-old nulligravid woman comes to the emergency department because of heavy vaginal bleeding. She states that she normally has heavy periods every month but missed a period last month and this period has been unusually heavy with the passage of large clots. She has no medical problems, has no history of bleeding difficulties, and takes no medications. Her temperature is 37 °C (98.6 °F), blood pressure is 110/70 mm Hg, pulse is 96/minute and respirations are 12/minute. Pelvic examination shows a moderate amount of blood in the vagina, a closed cervix, and a normal uterus and adnexae. Hematocrit is 30%. Urine hCG is negative. Which of the following is the most appropriate management?"},
    10: {"stem": "Which of the following is not a surgical treatment for varicose veins?"},
    11: {"stem": "In an 18-year-old diabetic female with fever and left flank pain, urine reveals white cell casts. Which of the following diseases is she likely suffering from?"},
    12: {"opts": ["Recurrence rates are common after treatment.", "It is frequently preceded by a gastrointestinal viral illness.", "Total parenteral alimentation should precede surgery.", "Hydrostatic reduction with barium should be attempted at least 3-4 times."]},
    15: {"stem": "A patient complains of left shoulder pain and has difficulty abducting the arm. What tendon is most likely involved?"},
    20: {"opts": ["HIV patients", "Young children", "Elderly", "A patient who developed Guillain-Barré syndrome within 6 weeks of a previous influenza vaccination"]},
    30: {"stem": "Reed-Sternberg cells are characteristic of"},
}

KEY = {
    1: ("b", "LEEP removes part of the cervix: long-term risks are cervical stenosis and cervical insufficiency (incompetence), with preterm birth in later pregnancies."),
    2: ("a", "Maternity (postpartum) blues - transient tearfulness and low mood in the first days to 2 weeks after delivery, with normal sleep, appetite and function and no harmful thoughts; it resolves without treatment."),
    3: ("b", "Chlamydia often coexists with gonorrhoea, so treatment for gonorrhoea (ceftriaxone) is combined with treatment for chlamydia (doxycycline or azithromycin) unless chlamydia has been excluded."),
    4: ("c", "Anovulatory heavy bleeding in an adolescent who is haemodynamically stable and not pregnant is treated with hormonal therapy - high-dose combined oral contraceptive pills - to stop the bleeding; hysteroscopy or laparotomy is not indicated."),
    5: ("d", "Group B streptococcal bacteriuria in pregnancy = colonisation: intrapartum antibiotic prophylaxis with intravenous penicillin G (ampicillin as alternative) prevents early-onset neonatal GBS disease."),
    6: ("c", "Without antiretroviral therapy (and without breastfeeding), mother-to-child transmission of HIV is about 15-30% (about 25%); with ART and suppressed viral load it falls below 1-2%."),
    7: ("b", "Bilious vomiting, distension, fever-like toxicity and an explosive release of foul liquid stool and gas after rectal examination suggest Hirschsprung-associated enterocolitis: resuscitate, decompress (rectal washouts) and start IV broad-spectrum antibiotics first; contrast enema and definitive surgery come later."),
    8: ("c", "Acute asthma: oxygen, repeated inhaled short-acting beta-agonist (with ipratropium) and early systemic steroids; theophylline/ aminophylline is not recommended routinely (little benefit, narrow therapeutic index, toxicity)."),
    9: ("a", "Barrett's oesophagus is followed by surveillance upper endoscopy with biopsies to detect dysplasia or adenocarcinoma."),
    10: ("d", "Ultrasound (duplex scanning) is used to diagnose venous reflux and to guide procedures; it is not itself a treatment. Phlebectomy, laser ablation and endoscopic/ catheter-assisted procedures are interventional treatments."),
    11: ("b", "White cell casts form in the renal tubules and with fever and flank pain indicate pyelonephritis (upper urinary tract infection); simple cystitis does not produce casts."),
    12: ("b", "Intussusception is often preceded by a viral illness (gastroenteritis or respiratory infection) that enlarges the lymphoid tissue (Peyer's patches) acting as a lead point. Recurrence after reduction is about 10%; enema reduction (air or contrast) is first-line and repeated attempts are limited."),
    13: ("b", "Depot medroxyprogesterone acetate suppresses oestrogen and causes reversible loss of bone mineral density; it protects against endometrial cancer and has no teratogenic effect on later pregnancies."),
    14: ("c", "Ketamine stimulates the sympathetic nervous system and raises blood pressure and heart rate; opioids tend to lower them, and ketorolac has no such effect."),
    15: ("a", "The supraspinatus initiates abduction (first 15 degrees) and is the tendon most often affected in rotator cuff tendinopathy and tears."),
    16: ("d", "Stage IV pressure ulcer: full-thickness tissue loss with exposed bone, tendon or muscle."),
    17: ("a", "On sagittal MRI the normal meniscus body looks like a bow tie on two consecutive slices; an absent bow tie sign suggests a bucket-handle tear with the fragment displaced."),
    19: ("b", "Intravenous isotonic hydration before and after iodinated contrast prevents contrast-induced acute kidney injury, which can accelerate chronic kidney disease. Monitoring does not prevent progression, a high-protein diet speeds it, and potassium is restricted, not increased, in CKD."),
    20: ("d", "A history of Guillain-Barré syndrome within 6 weeks of a previous influenza vaccine is a precaution against further doses; HIV, young children (6 months and over) and the elderly are priority groups for vaccination."),
    21: ("c", "Achalasia: loss of inhibitory neurons in the myenteric plexus - the lower oesophageal sphincter fails to relax on swallowing and peristalsis is absent."),
    24: ("c", "An extensor plantar response (Babinski response, here elicited by squeezing the Achilles tendon - Schaeffer's sign) indicates an upper motor neuron (corticospinal tract) lesion."),
    25: ("a", "Tics, stuttering-like or repetitive vocalisations suggest a tic disorder or Tourette syndrome, a neurological disorder that commonly coexists with OCD."),
    26: ("c", "Anxiety and panic activate the sympathetic nervous system (fight or flight): tachycardia, sweating, tremor, rapid breathing."),
    27: ("a", "Tall thin habitus, spontaneous pneumothorax and a mid-systolic click (mitral valve prolapse) in an inherited disorder suggest Marfan syndrome (fibrillin-1)."),
    28: ("c", "Headache is the commonest side effect of dipyridamole (vasodilator), seen in a large share of patients starting aspirin/ extended-release dipyridamole for secondary stroke prevention, usually in the first days."),
    29: ("c", "AHA 2015 guidelines: adult compressions at least 2 inches (5 cm) but not more than 2.4 inches (6 cm), at 100-120 per minute."),
    30: ("a", "Reed-Sternberg cells (large binucleate 'owl-eye' cells, CD15 and CD30 positive) are characteristic of classical Hodgkin lymphoma."),
}

T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "After a thyroidectomy, a singer's speaking voice is nearly normal but she cannot reach high notes and her voice tires quickly. Which nerve is most likely to have been injured?", ["External branch of the superior laryngeal nerve", "Recurrent laryngeal nerve", "Hypoglossal nerve", "Phrenic nerve"], "a",
            "The external branch of the superior laryngeal nerve runs with the superior thyroid artery and supplies cricothyroid, which tenses the vocal cords; injury causes loss of high pitch and voice fatigue. Recurrent laryngeal nerve injury causes hoarseness or stridor."),
    new_mcq(2, T, "In a patient with traumatic brain injury, which drug should NOT be given routinely because a large trial showed it increased mortality?", ["High-dose corticosteroids (methylprednisolone)", "Mannitol", "Levetiracetam", "Paracetamol"], "a",
            "The CRASH trial (2004) showed higher mortality with methylprednisolone after head injury, so steroids are not recommended in traumatic brain injury; mannitol (or hypertonic saline) is used for raised intracranial pressure and anticonvulsants for seizure prophylaxis."),
    new_mcq(3, T, "The first-line imaging investigation for a patient with suspected gallstones (biliary colic) is:", ["Transabdominal ultrasound", "Contrast-enhanced CT of the abdomen", "HIDA scan", "Endoscopic retrograde cholangiopancreatography"], "a",
            "Ultrasound is cheap, safe and over 95% sensitive for gallbladder stones; it also shows gallbladder wall thickening and bile duct dilatation. HIDA is for acute cholecystitis when ultrasound is equivocal; ERCP is reserved for treating duct stones."),
    saq(1, T, "Describe etiopathology, clinical features and management of acute pancreatitis. (5 marks)",
        [("Aetiology: gallstones and alcohol (about 75-80%); others - hypertriglyceridaemia, post-ERCP, drugs (azathioprine, valproate, thiazides), hypercalcaemia, trauma, infections (mumps), scorpion venom, idiopathic ('GET SMASHED')", 1),
         ("Pathology: premature activation of trypsinogen within the acinar cells - autodigestion, inflammation, release of cytokines - SIRS; interstitial oedematous or necrotising pancreatitis; fat necrosis (hypocalcaemia)", 0.5),
         ("Clinical features: sudden severe epigastric pain radiating to the back, relieved by sitting forward; nausea and vomiting; fever, tachycardia, hypotension, epigastric tenderness/ guarding, ileus; Grey Turner's and Cullen's signs; jaundice (gallstones); diagnosis 2 of 3 - typical pain, lipase/ amylase over 3 times normal, imaging", 1.5),
         ("Management: assess severity (Revised Atlanta, BISAP/ Glasgow, CRP); goal-directed IV fluids (Ringer's lactate), analgesia (opioids allowed), oxygen, monitoring of urine output; early oral/ enteral feeding; no prophylactic antibiotics; ICU for organ failure", 1.5),
         ("Treat the cause and complications: urgent ERCP for cholangitis; cholecystectomy in the same admission for mild gallstone pancreatitis; stop alcohol; infected necrosis - antibiotics and step-up drainage/ necrosectomy; pseudocyst drainage if symptomatic", 0.5)],
        """Aetiology: gallstones and alcohol cause about three-quarters of cases. Other causes: hypertriglyceridaemia (above 11 mmol/L), post-ERCP, drugs (azathioprine, valproate, thiazides, oestrogens), hypercalcaemia, trauma, infections (mumps, Coxsackie), scorpion venom, autoimmune, congenital anomalies (pancreas divisum) and idiopathic.
Pathogenesis: duct obstruction or acinar injury leads to premature activation of trypsinogen to trypsin inside the acinar cells, which activates other enzymes (phospholipase, elastase, lipase) - autodigestion of the pancreas, oedema, haemorrhage and fat necrosis. Released cytokines cause a systemic inflammatory response that may progress to shock, ARDS and acute kidney injury. Morphologically it is interstitial oedematous or necrotising pancreatitis.
Clinical features: sudden severe constant epigastric pain radiating to the back, eased by sitting forward; nausea and vomiting; fever, tachycardia, hypotension and tachypnoea in severe cases; epigastric tenderness and guarding, reduced bowel sounds (ileus); jaundice with gallstones; Grey Turner's (flank) and Cullen's (periumbilical) bruising in haemorrhagic pancreatitis. Diagnosis needs two of three: typical pain, serum lipase or amylase more than three times the upper limit, characteristic imaging (ultrasound for gallstones; contrast CT after 72 hours if diagnosis unclear or not improving).
Management: (1) Severity - Revised Atlanta classification (mild, moderately severe, severe = persistent organ failure over 48 hours), scores such as BISAP or Glasgow-Imrie, CRP above 150 mg/L at 48 hours. (2) Supportive care - goal-directed IV fluids with Ringer's lactate, avoiding over-hydration; analgesia (opioids may be used); oxygen; urine output monitoring; correct electrolytes and glucose; early oral feeding when tolerated, or nasogastric/ nasojejunal enteral feeding rather than parenteral nutrition; no prophylactic antibiotics. (3) ICU care for organ failure. (4) Treat the cause - urgent ERCP for cholangitis or persisting duct obstruction; cholecystectomy during the same admission for mild gallstone pancreatitis; stop alcohol; lower triglycerides. (5) Complications - infected necrosis needs antibiotics (e.g. carbapenem) and a step-up approach (percutaneous or endoscopic drainage, then necrosectomy); symptomatic pseudocysts are drained after 4-6 weeks."""),
    saq(2, T, "Describe etiology, clinical features, investigations, complications and management of Tuberculous Meningitis. (5 marks)",
        [("Aetiology: Mycobacterium tuberculosis; haematogenous spread to the meninges, rupture of a subependymal/ subpial (Rich) focus into the subarachnoid space - thick basal exudate; risk - young children, HIV, malnutrition, miliary TB, contact with an adult case", 1),
         ("Clinical features: subacute over 1-3 weeks - fever, headache, vomiting, irritability, anorexia, weight loss; neck stiffness, cranial nerve palsies (VI), seizures, altered consciousness; MRC stages I-III", 1),
         ("Investigations: LP - CSF clear/ cobweb, raised pressure, lymphocytes, high protein, glucose less than half of blood; AFB smear, Xpert MTB/RIF Ultra, culture; CT/ MRI - basal enhancement, hydrocephalus, infarcts, tuberculomas; chest X-ray, HIV test, sodium", 1),
         ("Complications: hydrocephalus, raised ICP, vasculitic infarcts (hemiplegia), cranial nerve palsies, blindness, deafness, SIADH/ hyponatraemia, seizures, tuberculoma, cognitive deficit, death; drug hepatotoxicity", 1),
         ("Management: anti-TB drugs - 2 months HRZE then 10 months HR (12 months), per national guidelines; adjunctive corticosteroids (dexamethasone/ prednisolone tapered over 6-8 weeks); supportive - ICP, seizures, fluids/ sodium, nutrition, nursing; VP shunt for hydrocephalus; ART for HIV (delayed), notification and contact tracing", 1)],
        """Aetiology: Mycobacterium tuberculosis. Bacilli reach the brain by haematogenous spread (often with primary or miliary TB) and form small subependymal or subpial foci (Rich foci); rupture into the subarachnoid space produces a thick gelatinous exudate around the base of the brain, which causes obstructive hydrocephalus, vasculitis with infarcts, and entrapment of cranial nerves. Young children (under 5 years), people with HIV, malnourished persons and contacts of infectious adults are most at risk.
Clinical features: subacute onset over 1-3 weeks. Stage I: non-specific fever, malaise, headache, irritability, vomiting, anorexia and weight loss, normal consciousness. Stage II: meningeal signs (neck stiffness, Kernig's sign), drowsiness or confusion, cranial nerve palsies (especially VI), focal deficits, seizures. Stage III: coma, decerebrate or decorticate posturing, dense deficits.
Investigations: lumbar puncture (after excluding mass effect) - raised opening pressure, clear fluid that may form a cobweb clot, cells 50-500/mm3 mainly lymphocytes, protein 1-5 g/L, glucose less than half of blood glucose; Ziehl-Neelsen stain (low yield), Xpert MTB/RIF Ultra and culture (with drug sensitivity), ADA. CT/ MRI with contrast - basal meningeal enhancement, hydrocephalus, infarcts, tuberculomas. Chest X-ray (miliary or primary TB), tuberculin test/ IGRA, HIV test, serum sodium, gastric aspirate or sputum in children.
Complications: hydrocephalus and raised intracranial pressure, infarcts (hemiplegia), cranial nerve palsies, visual loss and deafness, seizures, SIADH or cerebral salt wasting, tuberculomas, paradoxical reactions, cognitive and developmental disability, and high mortality; drug-induced hepatitis.
Management: start treatment on clinical suspicion. Anti-TB therapy - intensive phase of isoniazid, rifampicin, pyrazinamide and ethambutol for 2 months, then isoniazid and rifampicin for 10 months (12 months in total), following the national TB guidelines; adjunctive corticosteroids (dexamethasone, or prednisolone in children, tapered over 6-8 weeks) reduce death and disability. Supportive care - airway, positioning, control of raised ICP, anticonvulsants, careful fluid and sodium management, nasogastric feeding and nursing care; ventriculoperitoneal shunt or external drainage for hydrocephalus. In HIV, start ART after a delay (about 4-8 weeks). Notify the case and screen contacts (preventive therapy for child contacts)."""),
    saq(3, T, "Discuss differential diagnosis of hematuria in a 6 year old child. Outline investigations and management in such a child. (5 marks)",
        [("Confirm true haematuria (red cells on microscopy) - exclude red urine from food (beetroot), drugs (rifampicin), haemoglobinuria, myoglobinuria, urate", 0.5),
         ("Glomerular causes: post-streptococcal glomerulonephritis (commonest at this age), IgA nephropathy, Henoch-Schönlein purpura nephritis, haemolytic uraemic syndrome, Alport syndrome/ thin basement membrane, lupus", 1),
         ("Non-glomerular: urinary tract infection, urolithiasis/ hypercalciuria, trauma, Wilms tumour, PUJ obstruction/ hydronephrosis, coagulopathy, exercise, viral cystitis", 1),
         ("Investigations: urine dipstick and microscopy (dysmorphic RBC, red cell casts), culture, protein:creatinine and calcium:creatinine ratios; BP; FBC, urea, creatinine, electrolytes, C3/ C4, ASO/ anti-DNase B, coagulation, ANA; renal ultrasound; family testing; biopsy if indicated", 1.5),
         ("Management: treat the cause - PSGN: salt and fluid restriction, diuretics, antihypertensives, penicillin; UTI antibiotics; stones; Wilms - oncology; refer to a paediatric nephrologist for proteinuria, hypertension, renal impairment or persistent haematuria; follow-up", 1)],
        """First confirm true haematuria: red or brown urine may come from food (beetroot), drugs (rifampicin), haemoglobin, myoglobin or urates; the dipstick is positive for blood but microscopy shows red cells only in true haematuria.
Differential diagnosis in a 6-year-old:
Glomerular (brown/ cola urine, red cell casts, dysmorphic red cells, proteinuria, oedema, hypertension): post-streptococcal glomerulonephritis (commonest - 1-3 weeks after throat or skin infection), IgA nephropathy (haematuria with an upper respiratory infection), Henoch-Schönlein purpura (IgA vasculitis) nephritis, haemolytic uraemic syndrome, hereditary nephritis (Alport syndrome, thin basement membrane disease), lupus nephritis.
Non-glomerular (red urine, clots, normal red cells): urinary tract infection and haemorrhagic (adenoviral) cystitis, urolithiasis or hypercalciuria, trauma, Wilms tumour (abdominal mass), pelvi-ureteric junction obstruction or polycystic kidneys, coagulopathy or sickle cell disease, strenuous exercise.
Investigations: history (sore throat/ skin sores, rash, joint pain, trauma, family history of renal disease or deafness) and examination (BP, oedema, abdominal mass, purpura); urine dipstick and microscopy, urine culture, urine protein:creatinine and calcium:creatinine ratios; blood - full blood count and film, urea, creatinine and electrolytes, complement C3 and C4, ASO titre/ anti-DNase B, coagulation profile, ANA if indicated; renal and bladder ultrasound; urine of parents (familial haematuria); renal biopsy for persistent proteinuria, renal impairment, low C3 beyond 8 weeks or suspected hereditary nephritis; abdominal CT if a tumour is found.
Management depends on the cause: PSGN - bed rest in the acute phase, salt and fluid restriction, loop diuretic and antihypertensives, penicillin to eradicate streptococci, monitor renal function; UTI - appropriate antibiotics and imaging for recurrence; stones - fluids, analgesia, urology; Wilms tumour - referral for surgery and chemotherapy; coagulopathy - haematology. Refer to a paediatric nephrologist if there is proteinuria, hypertension, renal impairment, gross recurrent or persistent haematuria; isolated microscopic haematuria is followed up with urine and BP checks."""),
    saq(4, T, "Enumerate the causes of pelvic inflammatory disease, discuss the clinical presentation and management of acute pelvic inflammatory disease. (5 marks)",
        [("Causes: ascending infection - sexually transmitted Chlamydia trachomatis, Neisseria gonorrhoeae, Mycoplasma genitalium; polymicrobial/ endogenous (anaerobes, bacterial vaginosis organisms, Gardnerella, streptococci, E. coli, H. influenzae); genital tuberculosis; after IUD insertion, abortion, delivery or uterine instrumentation", 1.5),
         ("Presentation: bilateral lower abdominal pain, deep dyspareunia, abnormal vaginal discharge, intermenstrual/ post-coital bleeding, fever, dysuria; signs - cervical motion, uterine and adnexal tenderness, mucopurulent cervicitis; severe - tubo-ovarian abscess, peritonitis, Fitz-Hugh-Curtis perihepatitis", 1.5),
         ("Work-up: pregnancy test (exclude ectopic), NAAT for chlamydia/ gonorrhoea, HIV and syphilis tests, FBC/ CRP, ultrasound for abscess", 0.5),
         ("Treatment: start empirical antibiotics early - outpatient ceftriaxone 500 mg IM once + doxycycline 100 mg twice daily 14 days + metronidazole 500 mg twice daily 14 days; admit (pregnancy, abscess, severe illness, no response, cannot exclude surgical emergency) for IV regimen; analgesia; review in 72 h; IUD may stay unless no response", 1),
         ("Partner notification and treatment, abstinence until treated, condoms, STI screening; drain abscess/ surgery if needed; counsel on infertility, ectopic pregnancy and chronic pelvic pain", 0.5)],
        """Causes: PID is infection of the upper genital tract (endometritis, salpingitis, tubo-ovarian abscess, pelvic peritonitis), usually by ascending infection from the cervix and vagina.
1. Sexually transmitted organisms: Chlamydia trachomatis, Neisseria gonorrhoeae, Mycoplasma genitalium.
2. Endogenous/ polymicrobial flora: anaerobes (Bacteroides, Peptostreptococcus), organisms of bacterial vaginosis (Gardnerella), streptococci, E. coli, Haemophilus influenzae.
3. Genital tuberculosis (important in South Asia) and rarely actinomyces with an IUD.
4. Predisposing events: IUD insertion (first weeks), termination of pregnancy or miscarriage, childbirth, hysterosalpingography and other uterine instrumentation; risk factors - young age, multiple partners, previous STI or PID.
Clinical presentation of acute PID: bilateral lower abdominal pain, deep dyspareunia, abnormal vaginal or cervical discharge, abnormal bleeding (intermenstrual, post-coital, menorrhagia), fever and malaise, dysuria. Examination: lower abdominal tenderness, cervical motion tenderness, uterine and adnexal tenderness, mucopurulent discharge; an adnexal mass suggests a tubo-ovarian abscess; right upper quadrant pain suggests perihepatitis (Fitz-Hugh-Curtis syndrome). Many cases are mild; the diagnosis is clinical, and a low threshold for treatment is advised.
Management:
1. Investigations: urine pregnancy test (exclude ectopic pregnancy), endocervical swabs/ NAAT for chlamydia and gonorrhoea, HIV and syphilis serology, full blood count and CRP, pelvic ultrasound if an abscess is suspected. Differential diagnoses: ectopic pregnancy, appendicitis, ovarian cyst accident, endometriosis, UTI.
2. Antibiotics started promptly on clinical diagnosis, covering gonorrhoea, chlamydia and anaerobes - outpatient: ceftriaxone 500 mg IM single dose plus doxycycline 100 mg twice daily for 14 days plus metronidazole 500 mg twice daily for 14 days (or the national STI guideline regimen).
3. Admit and give IV antibiotics (e.g. ceftriaxone or cefoxitin with doxycycline and metronidazole) for pregnancy, tubo-ovarian abscess, severe illness (high fever, vomiting, peritonitis), failure of oral therapy in 72 hours, or when a surgical emergency cannot be excluded.
4. Supportive care: analgesia, rest, fluids. An IUD can usually stay; remove it if there is no improvement in 48-72 hours.
5. Surgery: laparoscopy or image-guided drainage for an abscess not responding, or for rupture.
6. Partner notification and treatment, abstinence until both have completed treatment, condoms, screening for other STIs, follow-up in 72 hours and after treatment; counsel about long-term risks - infertility, ectopic pregnancy and chronic pelvic pain."""),
]

C1 = """Case I
A 6 week old baby boy (born at 36 weeks gestation) has seen a multiple doctors over the past 2 weeks because of vomiting. He has been started on omeprazole and thickened feeds to treat a presumptive diagnosis of reflux.
His parents are concerned as he remains unwell. They have brought him to your emergency department for further review. His vomiting is worse and occurs after every feed. His mother describes the vomitus as resembling 'curdled milk'. His nappies are much less wet than usual, he is listless and he has had ~500g of weight loss over the last week."""
C2 = """Case II
A tourist comes to OPD to seek your advice as he is planning to go for 'Snowman Trek' which is known to be the toughest treks in Himalaya with altitude above 4000m above sea level next month.
He has never been to altitude before and asks you how he can prevent altitude sickness while on his trek..."""
ISS_DOSE = ["Drug doses follow the Wilderness Medical Society clinical practice guidelines on acute altitude illness (2019, revised 2024); a clinician should confirm them against current national guidance."]


def it(q, m, kp, mod): return (q, m, kp, mod)


Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. What are the important differentials to consider in infants with vomiting?", 10,
       [("Surgical/ obstructive: pyloric stenosis, malrotation with volvulus (bilious - emergency), intussusception, duodenal or intestinal atresia/ stenosis, Hirschsprung disease, incarcerated inguinal hernia (3)", 3),
        ("Gastrointestinal non-obstructive: gastro-oesophageal reflux (posseting)/ GORD, overfeeding or poor feeding technique, cow's milk protein allergy, gastroenteritis (2)", 2),
        ("Infection: urinary tract infection, sepsis, meningitis, otitis media, pneumonia/ pertussis (2)", 2),
        ("Neurological: raised intracranial pressure - hydrocephalus, subdural haematoma (non-accidental injury), intracranial bleed (1.5)", 1.5),
        ("Metabolic/ endocrine/ renal/ toxic: congenital adrenal hyperplasia (salt-wasting), inborn errors (galactosaemia, urea cycle, organic acidaemias), renal failure/ obstructive uropathy, drugs or toxins (1.5)", 1.5)],
       """Vomiting in infancy has many causes; the colour of the vomit (bilious or not), the age, the pattern and the general state of the baby guide the diagnosis. Bilious (green) vomiting is a surgical emergency (malrotation with volvulus) until proven otherwise.
1. Surgical/ obstructive: infantile hypertrophic pyloric stenosis; malrotation with midgut volvulus; intussusception; duodenal atresia or stenosis, jejunal/ ileal atresia, annular pancreas; Hirschsprung disease (and its enterocolitis); incarcerated inguinal hernia; meconium ileus.
2. Gastrointestinal, non-obstructive: physiological gastro-oesophageal reflux (posseting) and GORD; overfeeding or poor feeding technique; cow's milk protein allergy; gastroenteritis; necrotising enterocolitis (preterm).
3. Infections: urinary tract infection, septicaemia, meningitis, otitis media, pneumonia and pertussis (post-tussive vomiting).
4. Neurological: raised intracranial pressure - hydrocephalus, subdural haematoma from non-accidental injury, intracranial haemorrhage, space-occupying lesion.
5. Metabolic and endocrine: salt-wasting congenital adrenal hyperplasia, inborn errors of metabolism (galactosaemia, urea cycle disorders, organic acidaemias), hypoglycaemia.
6. Renal: obstructive uropathy, renal failure, renal tubular acidosis.
7. Others: drugs and toxins, maternal drug withdrawal, cardiac failure."""),
    it("2. What are the common causes of non-bilious vomiting in infants?", 6,
       [("Any six (1 each): gastro-oesophageal reflux/ GORD; overfeeding/ poor feeding technique; infantile hypertrophic pyloric stenosis; gastroenteritis; infections - UTI, otitis media, sepsis, meningitis; cow's milk protein allergy; raised intracranial pressure; metabolic causes (CAH, inborn errors)", 6)],
       """Non-bilious vomiting means the obstruction, if any, is above the ampulla of Vater, or the cause lies outside the gut. Common causes:
1. Gastro-oesophageal reflux (posseting) and GORD - the commonest; effortless, small volumes in a thriving baby.
2. Overfeeding or poor feeding technique (air swallowing).
3. Infantile hypertrophic pyloric stenosis - projectile vomiting at 2-8 weeks.
4. Gastroenteritis - with diarrhoea and often fever.
5. Infections outside the gut - urinary tract infection, otitis media, pneumonia, septicaemia, meningitis.
6. Cow's milk protein allergy.
7. Raised intracranial pressure (hydrocephalus, subdural bleed) and metabolic causes (salt-wasting CAH, inborn errors) - less common but important not to miss."""),
    it("3. While you assess the baby, he vomits. Splat! You are now wearing it. The word 'projectile' springs to mind. What is the likely diagnosis?", 4,
       [("Infantile hypertrophic pyloric stenosis (2)", 2),
        ("Reasons: projectile non-bilious ('curdled milk') vomiting after every feed at 6 weeks of age, boy, worsening despite reflux treatment, dehydration (fewer wet nappies, listless) and weight loss (2)", 2)],
       """Infantile hypertrophic pyloric stenosis. Supporting features: a male infant aged 6 weeks (typical onset 2-8 weeks); progressive, forceful projectile non-bilious vomiting after every feed (curdled milk - gastric contents without bile); failure to respond to omeprazole and thickened feeds given for presumed reflux; and signs of dehydration (fewer wet nappies, listlessness) with weight loss of about 500 g in a week. Hypertrophy of the pyloric muscle obstructs the gastric outlet."""),
    it("4. What are the risk factors for this condition?", 5,
       [("Any five (1 each): male sex (about 4-5 : 1); first-born; family history, especially affected mother; preterm birth (this baby 36 weeks); macrolide exposure in early infancy (erythromycin, azithromycin) or through breast milk; bottle (formula) feeding; maternal smoking in pregnancy; white ethnicity; young maternal age", 5)],
       """Risk factors for infantile hypertrophic pyloric stenosis:
1. Male sex - boys are affected about four to five times as often as girls.
2. First-born child.
3. Family history - a strong genetic component; the risk is highest for sons of affected mothers.
4. Preterm birth - this baby was born at 36 weeks.
5. Exposure to macrolide antibiotics (erythromycin, azithromycin) in the first weeks of life, or through breast milk.
6. Bottle (formula) feeding rather than breastfeeding.
7. Maternal smoking during pregnancy; white ethnicity; young maternal age."""),
    it("5. On taking a history, what features would be consistent with this diagnosis?", 5,
       [("Age of onset 2-8 weeks (peak 3-6 weeks); vomiting starts gradually and becomes more frequent and forceful/ projectile (1)", 1),
        ("Non-bilious vomiting of milk/ curdled milk soon after (within 30-60 minutes of) every feed; may contain altered blood ('coffee grounds') from gastritis (1)", 1),
        ("Baby remains hungry and eager to feed again after vomiting ('hungry vomiter') (1)", 1),
        ("Poor weight gain or weight loss, fewer wet nappies, constipation ('starvation stools'), lethargy; no diarrhoea or fever (1)", 1),
        ("No response to anti-reflux treatment; family history; prolonged (unconjugated) jaundice in some; risk factors such as male, first-born, macrolide exposure (1)", 1)],
       """History consistent with pyloric stenosis:
1. Onset between 2 and 8 weeks of age (most at 3-6 weeks) in a previously well baby.
2. Vomiting that starts gradually and becomes more frequent, forceful and projectile, after every feed.
3. Non-bilious vomit of milk or curdled milk, soon after feeds; sometimes flecked with altered blood ('coffee grounds') from gastritis or oesophagitis.
4. The baby is hungry and keen to feed again immediately after vomiting.
5. Poor weight gain or weight loss, fewer wet nappies (dehydration), constipation or small 'starvation' stools, increasing lethargy; usually no diarrhoea or fever.
6. Failure of anti-reflux treatment (as here), prolonged unconjugated jaundice in a few, and risk factors such as male sex, first-born, family history or macrolide exposure."""),
    it("6. What features on examination must be assessed when considering this diagnosis?", 5,
       [("General state and dehydration: weight (compare with previous), level of alertness, sunken fontanelle and eyes, dry mucous membranes, skin turgor, capillary refill time, heart rate, BP, urine output; signs of shock (2)", 2),
        ("Test feed: palpable firm, mobile, olive-shaped pyloric mass in the epigastrium/ right upper quadrant (lateral edge of the right rectus), best felt in a relaxed baby after vomiting (1.5)", 1.5),
        ("Visible gastric peristalsis moving from left to right across the upper abdomen during the feed (0.5)", 0.5),
        ("Exclude other causes: abdominal distension, hernias, signs of sepsis, bulging fontanelle/ head circumference, jaundice, genitalia/ pigmentation (CAH) (1)", 1)],
       """1. General condition and hydration: weigh the baby and compare with previous weights; assess alertness (listless here), sunken anterior fontanelle and eyes, dry mucous membranes, reduced skin turgor, prolonged capillary refill time, tachycardia, blood pressure and urine output; look for signs of shock, which need immediate resuscitation.
2. Test feed: with the baby relaxed and feeding (or just after vomiting, when the stomach is empty), palpate the epigastrium and right upper quadrant, lateral to the edge of the right rectus muscle, for a firm, mobile, olive-sized mass (the hypertrophied pylorus) - diagnostic when clearly felt.
3. Inspection during the feed: visible gastric peristalsis passing from the left upper quadrant towards the right.
4. Features that suggest other diagnoses: abdominal distension or tenderness (lower obstruction, volvulus), inguinal hernias, signs of sepsis (fever, mottling), bulging fontanelle or enlarging head (raised ICP), jaundice, ambiguous genitalia or hyperpigmentation (salt-wasting CAH)."""),
    it("7. What would be the key findings on the venous blood gas?", 5,
       [("Hypochloraemic, hypokalaemic metabolic alkalosis (2)", 2),
        ("Raised pH and bicarbonate, positive base excess; low chloride and low potassium; PCO2 normal or raised (respiratory compensation); sodium normal or low (2)", 2),
        ("Mechanism: loss of gastric HCl; the kidney conserves sodium and water (aldosterone) by excreting K+ and H+ - paradoxical aciduria; raised urea with dehydration, possible hypoglycaemia (1)", 1)],
       """The classic finding is a hypochloraemic, hypokalaemic metabolic alkalosis:
- pH raised (alkalaemia), bicarbonate raised (often above 30 mmol/L) and base excess positive;
- chloride low (often below 95 mmol/L) and potassium low;
- PCO2 normal or raised from compensatory hypoventilation;
- sodium normal or low; glucose may be low; urea raised from dehydration.
Mechanism: repeated vomiting of gastric acid (HCl) loses hydrogen and chloride ions. With dehydration, aldosterone makes the kidney retain sodium in exchange for potassium and hydrogen ions, which worsens the hypokalaemia and alkalosis and gives a 'paradoxical aciduria'. These findings may be absent when the diagnosis is made early."""),
    it("8. What is the key investigation for clinching the diagnosis, and what other investigations would you perform?", 5,
       [("Key: abdominal ultrasound of the pylorus - pyloric muscle thickness 3 mm or more, pyloric channel length 15 mm or more (with failure of the channel to open) (2)", 2),
        ("Upper GI contrast study only if ultrasound is not available/ equivocal - string sign, shoulder sign, delayed gastric emptying (0.5)", 0.5),
        ("Other tests: venous blood gas; urea, creatinine and electrolytes (Na, K, Cl); blood glucose; full blood count; blood group and save for surgery; bilirubin (jaundice); urine (output, urinalysis/ culture to exclude UTI); sepsis screen if febrile (2.5)", 2.5)],
       """Key investigation: ultrasound of the pylorus, which is highly sensitive and specific. Pyloric stenosis is confirmed by a thickened pyloric muscle (wall thickness 3 mm or more) and an elongated pyloric channel (15 mm or more), with the channel failing to open and gastric contents not passing during the scan. If ultrasound is not available or is equivocal, an upper gastrointestinal contrast study shows the narrow elongated channel (string sign), the shoulder sign and delayed gastric emptying.
Other investigations: venous blood gas (alkalosis); serum sodium, potassium, chloride, bicarbonate, urea and creatinine (dehydration, guide fluid therapy); blood glucose; full blood count; blood group and save before surgery; serum bilirubin if jaundiced; urine output monitoring and urinalysis/ culture to exclude urinary infection; a sepsis screen if the baby is febrile or unwell beyond what dehydration explains."""),
    it("9. Describe your approach to the management of this condition.", 5,
       [("It is a medical, not surgical, emergency first: assess ABC; nil by mouth; nasogastric tube to decompress the stomach; stop omeprazole and thickened feeds (1)", 1),
        ("IV resuscitation: bolus of 0.9% saline 10-20 mL/kg if shocked; then 0.9% saline with 5-10% dextrose at maintenance plus deficit; add potassium chloride once passing urine; replace nasogastric losses with 0.9% saline with KCl (1.5)", 1.5),
        ("Correct alkalosis and electrolytes before surgery (e.g. chloride above 100 mmol/L, bicarbonate below about 28 mmol/L, normal potassium) - alkalosis causes post-operative apnoea (1)", 1),
        ("Definitive treatment: Ramstedt pyloromyotomy (open or laparoscopic) by a paediatric surgeon - refer to the referral hospital (1)", 1),
        ("After surgery: early graded feeding, analgesia (paracetamol), apnoea monitoring, wound care; explain to parents - excellent prognosis (0.5)", 0.5)],
       """1. Immediate care: pyloric stenosis is a medical emergency before it is a surgical one. Assess airway, breathing, circulation and the degree of dehydration. Keep the baby nil by mouth and pass a nasogastric tube on free drainage with regular aspiration. Stop the omeprazole and thickened feeds.
2. Fluid and electrolyte correction: if shocked, give 10-20 mL/kg 0.9% sodium chloride and reassess. Then give 0.9% sodium chloride with 5% (or 10%) dextrose at maintenance plus correction of the deficit, adding potassium chloride (e.g. 10-20 mmol/L) once the baby is passing urine. Replace nasogastric losses millilitre for millilitre with 0.9% sodium chloride with potassium. Monitor weight, urine output, glucose and electrolytes every 6-12 hours.
3. Do not operate until the alkalosis and electrolytes are corrected (for example chloride above 100 mmol/L, bicarbonate below about 28 mmol/L and normal potassium); a persisting alkalosis increases the risk of post-operative apnoea and anaesthetic complications. This usually takes 24-48 hours.
4. Definitive treatment: Ramstedt pyloromyotomy (open or laparoscopic) - the hypertrophied muscle is split down to the mucosa - by a paediatric surgeon; arrange referral to the referral hospital with surgical and paediatric anaesthesia services.
5. After surgery: feeds are restarted within a few hours and increased step by step (some vomiting is common at first); give analgesia (paracetamol), monitor for apnoea, check the wound. Explain the condition to the parents: the outcome after pyloromyotomy is excellent and recurrence is rare."""),
])

Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. Who is at risk for acute mountain sickness?", 5,
       [("Rapid ascent: increase in sleeping altitude of more than 500 m per day above 3000 m, no rest days, flying/ driving directly to high altitude (1.5)", 1.5),
        ("Previous history of AMS, HAPE or HACE (individual susceptibility) (1)", 1),
        ("Higher sleeping altitude and the maximum altitude reached; living at low altitude (below about 900 m) and no recent acclimatisation (1)", 1),
        ("Others: heavy exertion on arrival, younger age, obesity, some medical conditions (e.g. sickle cell, pulmonary hypertension); physical fitness does NOT protect; this tourist - unknown susceptibility, never at altitude (1.5)", 1.5)],
       """Anyone who goes above about 2500 m can develop acute mountain sickness (AMS); the risk depends mainly on how fast and how high the person goes and on individual susceptibility. Those at higher risk:
1. People who ascend rapidly - an increase in sleeping altitude of more than 500 m a day above 3000 m, without rest days, or who fly or drive directly to high altitude.
2. People with a previous episode of AMS, high altitude pulmonary oedema (HAPE) or high altitude cerebral oedema (HACE) - the strongest predictor.
3. Those sleeping at higher altitudes and reaching greater maximum altitudes (the Snowman Trek goes well above 4000 m).
4. Residents of low altitude (below about 900 m) without recent altitude exposure.
5. Heavy exertion on arrival, younger age, obesity, and some conditions such as sickle cell disease or pulmonary hypertension (higher risk of HAPE).
Physical fitness does not protect. This tourist has never been to altitude, so his susceptibility is unknown and he should be treated as at moderate to high risk given the altitude and length of the trek."""),
    it("2. What life-threatening conditions are associated with high altitude?", 5,
       [("High altitude cerebral oedema (HACE) - progression of severe AMS: ataxia, altered consciousness, coma (2)", 2),
        ("High altitude pulmonary oedema (HAPE) - non-cardiogenic pulmonary oedema: breathlessness at rest, cough, frothy sputum, cyanosis; commonest cause of altitude death (2)", 2),
        ("Others: hypothermia and frostbite, venous thromboembolism, exacerbation of heart or lung disease, falls/ trauma from impaired judgement (1)", 1)],
       """1. High altitude cerebral oedema (HACE): the severe end of acute mountain sickness, with ataxia (the earliest sign - test heel-to-toe walking), confusion, drowsiness, behaviour change and coma; it can kill within hours.
2. High altitude pulmonary oedema (HAPE): non-cardiogenic pulmonary oedema usually on the 2nd-4th night at a new altitude - reduced exercise tolerance, breathlessness at rest, dry then productive (frothy, pink) cough, crackles, cyanosis, tachycardia, low oxygen saturation; it is the commonest cause of death from altitude illness.
3. Other dangers: hypothermia and frostbite, dehydration, venous thromboembolism (stroke, pulmonary embolism), worsening of existing heart or lung disease, and falls or accidents from impaired judgement. Severe AMS itself is not fatal but signals the risk of HACE."""),
    it("3. What is the pathophysiology of high altitude illness?", 5,
       [("Hypobaric hypoxia: barometric pressure and inspired PO2 fall with altitude - hypoxaemia; normal acclimatisation (hypoxic ventilatory response, renal bicarbonate excretion, more 2,3-DPG and red cells) is overwhelmed by rapid ascent (1.5)", 1.5),
        ("AMS/ HACE: hypoxic cerebral vasodilatation and raised cerebral blood flow, increased capillary permeability (VEGF, free radicals) - vasogenic cerebral oedema; raised intracranial pressure in a 'tight-fitting' brain (1.5)", 1.5),
        ("HAPE: exaggerated, uneven hypoxic pulmonary vasoconstriction - high pulmonary artery and capillary pressure - stress failure of capillaries - leak of protein-rich fluid; reduced alveolar fluid clearance; low hypoxic ventilatory response; worsened by exercise and cold (2)", 2)],
       """1. The basic cause is hypobaric hypoxia: as altitude rises, barometric pressure falls, so the inspired partial pressure of oxygen falls (at about 5000 m it is roughly half the sea-level value) and arterial oxygen falls.
2. Acclimatisation: the body adapts by increasing ventilation (hypoxic ventilatory response), renal excretion of bicarbonate to correct the respiratory alkalosis, a rise in 2,3-DPG and later in erythropoietin and red cells. Illness occurs when ascent is faster than this adaptation.
3. AMS and HACE: hypoxia dilates cerebral vessels and increases cerebral blood flow; hypoxia-induced mediators (VEGF, free radicals, inflammatory cytokines) increase blood-brain barrier permeability, producing vasogenic cerebral oedema. People with less room in the cranium for the brain to swell ('tight fit') develop raised intracranial pressure and symptoms; HACE is the extreme form.
4. HAPE: hypoxia causes pulmonary vasoconstriction which, in susceptible people, is exaggerated and uneven; the regions that are not constricted receive high flow and pressure, causing stress failure of the pulmonary capillaries and leakage of protein- and red-cell-rich fluid into the alveoli. Reduced sodium-dependent clearance of alveolar fluid, a blunted ventilatory response, exertion and cold worsen it. It is non-cardiogenic - left heart pressures are normal."""),
    it("4. Can these conditions be prevented?", 10,
       [("Yes - mainly by gradual ascent: above 3000 m do not increase sleeping altitude by more than 500 m per day; a rest day every 3-4 days (every 1000 m); 'climb high, sleep low'; plan the itinerary with acclimatisation days; pre-acclimatisation if possible (3)", 3),
        ("Recognise and act: know the symptoms of AMS, HAPE and HACE; never ascend with symptoms; descend if symptoms worsen; travel with a companion, guide and evacuation plan; pulse oximeter, oxygen/ portable hyperbaric bag on remote treks (2)", 2),
        ("General: avoid alcohol and sedatives/ sleeping pills; adequate fluids and carbohydrate; avoid over-exertion early; keep warm; medical check for heart/ lung disease (1.5)", 1.5),
        ("Drug prophylaxis for moderate/ high risk (as on this trek): acetazolamide 125 mg twice daily starting the day before ascent, continued for 2-4 days at the highest altitude or until descent; dexamethasone as alternative (sulfa allergy/ intolerance); for those with previous HAPE, nifedipine (or tadalafil) (2.5)", 2.5),
        ("Advice specific to this tourist: pre-trip check-up, counselling, written plan; ginkgo, coca and diuretics like furosemide not recommended (1)", 1)],
       """Yes - altitude illness is largely preventable.
1. Gradual ascent (the most effective measure): above 3000 m, do not increase the sleeping altitude by more than 500 m per day, and take a rest (acclimatisation) day every 3-4 days or for every 1000 m gained. Day trips to higher altitudes followed by sleeping lower ('climb high, sleep low') help. The trek itinerary should include acclimatisation days before the high passes; spending a few days at moderate altitude beforehand (pre-acclimatisation) helps.
2. Education and early action: the tourist and his guide should know the symptoms of AMS (headache with nausea, fatigue, dizziness, poor sleep), HACE (ataxia, confusion) and HAPE (breathlessness at rest, cough). Rules: never ascend further with symptoms; rest at the same altitude until they resolve; descend at once if symptoms worsen or HACE/ HAPE appear. He should not trek alone; there must be an evacuation plan, and on a remote trek the group should carry a pulse oximeter, oxygen or a portable hyperbaric bag and the necessary drugs.
3. General measures: avoid alcohol, sleeping tablets and other respiratory depressants; drink enough fluid and eat carbohydrate-rich food; avoid heavy exertion for the first days at a new altitude; keep warm.
4. Medicines for moderate or high risk (a long trek above 4000 m in a person of unknown susceptibility qualifies): acetazolamide 125 mg twice daily, starting the day before ascent and continued for 2-4 days after reaching the highest altitude or until descent (side effects: tingling, altered taste of carbonated drinks, diuresis; avoid in sulfonamide allergy with anaphylaxis); dexamethasone 2 mg every 6 hours or 4 mg every 12 hours as an alternative if acetazolamide cannot be taken (not for prolonged use); for people with a previous HAPE, nifedipine ER 30 mg every 12 hours (or tadalafil 10 mg twice daily). Ibuprofen may help prevent headache. Ginkgo, coca and furosemide are not recommended.
5. A pre-trip medical check (heart and lung disease, medicines) and written advice should be given."""),
    it("5. What is the treatment?", 5,
       [("AMS mild: stop ascent, rest, analgesics (paracetamol/ ibuprofen) and antiemetic; resume ascent only when symptoms resolve; moderate-severe AMS: descend, oxygen, acetazolamide 250 mg twice daily and/ or dexamethasone 4 mg every 6 hours (1.5)", 1.5),
        ("HACE: immediate descent (or evacuation), oxygen to keep SpO2 above 90%, dexamethasone 8 mg then 4 mg every 6 hours, portable hyperbaric chamber if descent impossible (1.5)", 1.5),
        ("HAPE: descent, oxygen, minimal exertion, keep warm; nifedipine ER 30 mg every 12 hours if oxygen/ descent not available; hyperbaric bag; hospital care (2)", 2)],
       """1. Acute mountain sickness: mild - stop ascending, rest at the same altitude, simple analgesics (paracetamol or ibuprofen) and antiemetics; ascent can resume after symptoms have gone. Moderate to severe - descend (300-1000 m usually brings relief), oxygen if available, acetazolamide 250 mg twice daily, and dexamethasone 4 mg every 6 hours if severe.
2. High altitude cerebral oedema: immediate descent or evacuation is the priority; oxygen to keep saturation above 90%; dexamethasone 8 mg (IV, IM or oral) then 4 mg every 6 hours; a portable hyperbaric (Gamow) bag if descent is impossible; hospital care.
3. High altitude pulmonary oedema: descend with minimal exertion (carry the patient), oxygen (often enough on its own where available), keep warm; nifedipine ER 30 mg every 12 hours when descent or oxygen is not possible; portable hyperbaric bag; hospital admission. Do not re-ascend until fully recovered (at least after HACE/ HAPE, under advice)."""),
    it("6. What are the important management issues to consider in a patient who has both HAPE and HACE?", 10,
       [("Descent/ evacuation is the priority (at least 300-1000 m, until symptoms improve) - patient must be carried (exertion worsens HAPE) - and helicopter evacuation if available; do not leave alone (2)", 2),
        ("Oxygen to keep SpO2 above 90% - treats both; portable hyperbaric chamber if descent delayed (but airway/ vomiting risk with reduced consciousness) (2)", 2),
        ("Drugs: dexamethasone 8 mg then 4 mg every 6 hours for HACE; nifedipine for HAPE only if needed - may lower blood pressure and cerebral perfusion pressure in HACE, so use with care, avoid hypotension (2)", 2),
        ("Airway and supportive care: reduced consciousness - recovery position, airway protection/ intubation, avoid sedatives and opioids; keep warm, careful fluids (avoid overload of HAPE but avoid dehydration), bladder care, blood glucose (2)", 2),
        ("Exclude/ treat other causes (hypothermia, hypoglycaemia, stroke, pneumonia, PE, drugs); monitoring; hospital/ ICU care; no re-ascent until full recovery; counsel on future prevention (2)", 2)],
       """When HAPE and HACE occur together the patient is critically ill, and the two conditions pull treatment in different directions.
1. Descent and evacuation: this is the definitive treatment for both. Descend at least 300-1000 m, or until symptoms clearly improve, as soon as possible, day or night. The patient must not walk - exertion raises pulmonary artery pressure and worsens HAPE - so carry him or use a helicopter where available. Never leave him alone.
2. Oxygen: give oxygen to keep the saturation above 90%; it treats both conditions. If descent is delayed, use a portable hyperbaric bag, but in a drowsy or vomiting patient lying flat in a closed bag the airway must be watched closely.
3. Drugs: dexamethasone 8 mg then 4 mg every 6 hours for HACE (it does not treat HAPE). Nifedipine lowers pulmonary artery pressure in HAPE but also systemic blood pressure, which can reduce cerebral perfusion pressure in a patient with cerebral oedema - give it only if needed and avoid hypotension. Acetazolamide may be added but is not a substitute.
4. Airway and supportive care: with reduced consciousness, place in the recovery position or sit up if breathlessness predominates, protect the airway, and intubate if needed. Avoid sedatives and opioids, which depress breathing. Keep him warm. Give fluids carefully - avoid overload (pulmonary oedema) but also dehydration; check blood glucose; bladder care.
5. Other issues: exclude or treat hypothermia, hypoglycaemia, stroke, pneumonia, pulmonary embolism, intoxication and head injury; monitor consciousness (GCS), saturation, respiratory rate, pulse and BP; arrange hospital or ICU care; there is no role for diuretics. After recovery there should be no re-ascent until fully recovered, with counselling on prevention in future (slow ascent and prophylactic drugs, as he is now known to be susceptible)."""),
    it("7. What drug dosages should be used in the prevention and treatment of HAI?", 10,
       [("Acetazolamide: prevention 125 mg twice daily (child 1.25 mg/kg twice daily, max 125 mg), starting the day before ascent; treatment of AMS 250 mg twice daily (child 2.5 mg/kg twice daily, max 250 mg) (3)", 3),
        ("Dexamethasone: prevention 2 mg every 6 hours or 4 mg every 12 hours (adults); treatment of AMS 4 mg every 6 hours; HACE 8 mg once then 4 mg every 6 hours; child 0.15 mg/kg every 6 hours (3)", 3),
        ("Nifedipine ER: prevention of HAPE 30 mg every 12 hours; treatment of HAPE 30 mg every 12 hours (2)", 2),
        ("Alternatives for HAPE prevention: tadalafil 10 mg twice daily or sildenafil 50 mg every 8 hours; symptom relief - ibuprofen 600 mg every 8 hours or paracetamol (2)", 2)],
       """Doses (adults unless stated, following the Wilderness Medical Society guidelines):
Acetazolamide
- Prevention of AMS/ HACE: 125 mg twice daily, starting the day before ascent and continuing for 2-4 days at the highest altitude or until descent (children 1.25 mg/kg twice daily, maximum 125 mg per dose).
- Treatment of AMS: 250 mg twice daily (children 2.5 mg/kg twice daily, maximum 250 mg per dose).
Dexamethasone
- Prevention (when acetazolamide cannot be used): 2 mg every 6 hours or 4 mg every 12 hours (not recommended for children for prevention).
- Treatment of AMS: 4 mg every 6 hours.
- Treatment of HACE: 8 mg once (IV, IM or oral), then 4 mg every 6 hours; children 0.15 mg/kg every 6 hours.
Nifedipine (extended release)
- Prevention of HAPE in people with a previous HAPE: 30 mg every 12 hours.
- Treatment of HAPE: 30 mg every 12 hours (watch for hypotension).
Phosphodiesterase-5 inhibitors (alternatives for HAPE prevention): tadalafil 10 mg twice daily or sildenafil 50 mg every 8 hours.
Symptom relief: ibuprofen 600 mg every 8 hours or paracetamol 500-1000 mg every 6-8 hours for headache; antiemetics as needed.
Oxygen: by mask or cannula to keep SpO2 above 90% - for HAPE and HACE in particular."""),
], issues=ISS_DOSE)

PATTERN = STANDARD
