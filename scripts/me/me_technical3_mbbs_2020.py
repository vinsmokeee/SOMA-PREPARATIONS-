"""ME Technical Paper III (Subject Specialisation Paper), MBBS / Medicine (printed "Medicine and Surgery"), BCSE 2020 -
real paper (PDF sent by the founder). Same layout and marks as the 2025 paper (the latest: 30 MCQ x 1, 4 short answers
x 5, Case I or Case II x 50), so it is ADDED to the pattern.
Repeats (already in the bank; recorded as 2020 appearances, not loaded again, not padded): MCQ 2 (iron deficiency:
microcytic hypochromic - 2021 MCQ 11), MCQ 5 (anginal pain relieved by rest - 2024), MCQ 10 (H. pylori triple therapy
with amoxicillin 1 g - 2024/2023 MCQs on triple therapy and amoxicillin dose), MCQ 13 (pentavalent at 6, 10 and 14 weeks
in Bhutan - 2023 MCQ on vaccines at 14 weeks), MCQ 14 (hepatitis B birth dose within 24 hours - 2023), MCQ 20 (adrenaline
in anaphylaxis - 2024 new MCQ), MCQ 21 (jaundice in the first 24 hours is pathological - 2024 "physiological if");
short answer 3 b) (blood test to confirm hyperthyroidism - 2025 MCQ on the thyroid profile in the same presentation);
short answer 4 c) (stages of spontaneous abortion - 2021 Case I Q3, types of abortion); Case II Q2 (causative
organisms of pneumonia - 2025 short answer b). So this paper loads 23 MCQs.
Re-layout: short answer 3 without b) - a) two differentials (1) -> three (1.5), d) (now c) 1 -> 1.5, so it stays 5 marks; short answer 4 without c) -
a) 0.5 -> 1, b) 3 x 0.5 -> 5 x 0.5 = 2.5, d) (now c) 1 -> 1.5, so it stays 5. Case II without Q2 (5 marks) - Q4
radiological findings three (3) -> five (5), Q7 mimics 3 -> 5, Q10 prevention 2 -> 3, so the case still totals 50; renumbered 1-11.
Case I as printed (2+5+5+5+3+10+5+5+5+5 = 50).
Typos fixed: MCQ 3 "tumours and"/"thyroiditis", MCQ 8 "bronchiectasis", MCQ 17 "streptomycin", MCQ 19 "Carbamazepine",
MCQ 29 "splint", MCQ 30 "reassure"; short answer 1 "Her attendant"; short answer 2 "cephalhaematoma", "2nd stage";
short answer 4 "products of conception", "What are the".
Replaced by new MCQs (marked new): 4 (cobra death - b and c both defensible, as in 2021), 9 (pneumococcal pneumonia -
co-trimoxazole is no longer advised, and d is an alternative too), 16 (ruptured ectopic - a and b both defensible), 23
(life-threatening fracture - skull and femur both defensible), 24 (paracetamol with unknown timing - b and d both
defensible; topic overlaps the 2024 short answer), 26 (cancer curable if diagnosed early - early gastric cancer and
osteosarcoma are also curable).
"Covid-19 Red zone" in both cases is kept as printed (a high-risk area under the 2020-2021 Covid-19 rules) and answered
generally. No figures.
Drug doses follow standard WHO/ national protocols - a clinician should confirm them.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1"
GROUP_TAG = "mbbs2020"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "mbbs-medicine"
ADDS_TO_PAPER = True  # 2025 is the latest MBBS paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "MBBS / Medicine"

MCQ = r"""[
{
"n": 1,
"stem": "The best investigation for the diagnosis of carcinoma stomach is",
"opts": [
"Barium meal",
"Gastroscopy and biopsy",
"CT scan of the abdomen",
"MRI scan of the abdomen"
]
},
{
"n": 2,
"stem": "In iron deficiency anemia, which of the following feature is seen?",
"opts": [
"Microcytic, hypochromic and low serum ferritin level.",
"Microcytic, hypochromic and high serum ferritin level.",
"Macrocytic, normochromic and low serum ferritin level.",
"Macrocytic, hypochromic and high serum ferritin level."
]
},
{
"n": 3,
"stem": "Common causes of hyperthyroidism are",
"opts": [
"Graves’ disease, gestational thyrotoxicosis and toxic multinodular goiter.",
"Graves’ disease, toxic multinodular goiter and solitary toxic nodule.",
"Graves’ disease, gestational thyrotoxicosis and acute thyroditis.",
"Graves’ disease, TSH secreting pituitary tumoursand toxic multinodular goiter."
]
},
{
"n": 4,
"stem": "Cause of death due to cobra bites is due to",
"opts": [
"Hemolysis.",
"Respiratory muscle paralysis.",
"Hemolysis and respiratory muscle paralysis.",
"Respiratory muscle paralysis and acute renal failure."
]
},
{
"n": 5,
"stem": "Anginal pain",
"opts": [
"is a choking or constricting chest pain on exertion.",
"is relieved on rest.",
"is due to myocardial ischemia.",
"All of the above."
]
},
{
"n": 6,
"stem": "A 50-year-old male developed a sudden onset of chest pain radiating to the jaw, sweating and nausea. The ECG shows ST elevation in the V1-V6, I and aVL leads. Which of the following coronary artery is occluded?",
"opts": [
"Left anterior descending artery",
"Left circumflex coronary artery",
"Left main coronary artery",
"Right coronary artery"
]
},
{
"n": 7,
"stem": "During Ventricular fibrillation",
"opts": [
"there is no pulse and ECG is chaotic, bizarre and irregular complexes.",
"there is no pulse and ECG shows broad bizarre QRS with tachycardia.",
"the pulse is rapid and ECG is chaotic, bizarre and irregular complexes.",
"the pulse is irregular and ECG shows no P waves."
]
},
{
"n": 8,
"stem": "Chronic Obstructive Pulmonary Disease consists of",
"opts": [
"chronic bronchitis and bronchietasis.",
"chronic bronchitis and emphysema.",
"chronic bronchitis and bronchial asthma.",
"chronic bronchitis and interstitial lung disease."
]
},
{
"n": 9,
"stem": "Treatment of Pneumococcal Pneumonia is",
"opts": [
"Intravenous cloxacillin",
"Amoxycillin or co-trimoxazole",
"Ciprofloxacin",
"Erythromycin or tetracycline"
]
},
{
"n": 10,
"stem": "Helicobacter pylori is treated with",
"opts": [
"Amoxycillin 500mg, omeprazole 20 mg and clarithromycin.",
"Amoxycillin 500mg, omeprazole 20mg and erythromycin 500mg.",
"Amoxycillin 1gm, omeprazole 20mg and clarithromycin.",
"Amoxycillin 1gm, omeprazole 20mg and erythromycin."
]
},
{
"n": 11,
"stem": "Covid-19 is caused by",
"opts": [
"severe Acute Respiratory Syndrome corona virus 3",
"severe Acute Respiratory Syndrome corona virus 1",
"severe Acute Respiratory Syndrome corona virus 2",
"Covid virus"
]
},
{
"n": 12,
"stem": "Measles is presented with",
"opts": [
"fever, cough, conjunctivitis, coryza and maculopapular rash.",
"fever, Koplik spots and cervical lymphadenopathy.",
"fever, maculopapular rash and eczema.",
"fever, urticarial rash and Koplik spots."
]
},
{
"n": 13,
"stem": "Pentavalent vaccine in Bhutan is given at",
"opts": [
"birth and at 6 weeks of age.",
"6 weeks, 10 weeks and 9 months of age.",
"6 weeks, 10 weeks and 14 weeks of age.",
"6 weeks, 9 months and 2 years of age."
]
},
{
"n": 14,
"stem": "Hepatitis B birth dose is given within",
"opts": [
"3 days of birth.",
"7 days of birth.",
"72 hours of birth.",
"24 hours of birth."
]
},
{
"n": 15,
"stem": "A diabetic patient on metformin has no signs of nephropathy. Which test is appropriate to screen for early signs of renal damage?",
"opts": [
"Creatinine clearance",
"Early morning urine for albumin: creatinine ratio",
"Ultrasound scan of the kidneys",
"Urine routine test"
]
},
{
"n": 16,
"stem": "Ruptured ectopic pregnancy is diagnosed by",
"opts": [
"clinical examination and ultrasound.",
"clinical examination and urine pregnancy test.",
"gestational age and abdominal X ray.",
"urine pregnancy test and history of infertility treatment."
]
},
{
"n": 17,
"stem": "First line drugs for the treatment of Tuberculosis in Bhutan are",
"opts": [
"INH, Rifampicin, streptomycin and pyrazinamide.",
"INH, Rifampicin, ethambutol and pyrazinamide.",
"INH, Rifampicin, ethionamide and pyrazinamide.",
"INH, Rifampicin, ethambutol and etreptomycin."
]
},
{
"n": 18,
"stem": "Which of the following diabetic drugs causes hypoglycemia?",
"opts": [
"Metformin",
"Glibenclamide",
"Pioglitazone",
"Acarbose"
]
},
{
"n": 19,
"stem": "Which of the seizure controlling drug causes gum hypertrophy?",
"opts": [
"Phenobarbitone",
"Carbamazine",
"Phenytoin",
"Sodium valproate"
]
},
{
"n": 20,
"stem": "In anaphylaxis, the drug of choice is",
"opts": [
"Hydrocortisone",
"Dexamethasone",
"Adrenaline",
"Nor adrenaline"
]
},
{
"n": 21,
"stem": "Neonatal jaundice within 24 hours of birth is",
"opts": [
"Physiological jaundice",
"Due to maternal infections",
"Pathological jaundice",
"Due to induction of labour"
]
},
{
"n": 22,
"stem": "Signs of rickets are",
"opts": [
"widened epiphyses of wrists, beading of the costochondral junctions and groove in the rib cage.",
"widened epiphyses of wrists, beading of the costochondral junctions and shortening of limbs.",
"widened epiphyses of wrists, rickety rosary and decreased serum alkaline phosphatase.",
"widened epiphyses of wrists, Harrison’s sulcus and high serum 25-hydroxyvitamin D3."
]
},
{
"n": 23,
"stem": "The life threatening fracture is",
"opts": [
"Fracture of skull",
"Fracture of the humerus",
"Fracture of the mid femur",
"Fracture of the maxilla"
]
},
{
"n": 24,
"stem": "A 25-year-old lady is brought to emergency with several packets of paracetamol with her. She is drowsy and cannot give any proper history. Which one of the following should be done immediately?",
"opts": [
"Gastric lavage",
"N-acetyl cysteine infusion",
"Paracetamol plasma level at 4 hours",
"Urgent liver function test and clotting screen."
]
},
{
"n": 25,
"stem": "A 20-year-old man developed sudden pain over his lower sternum, is breathless and nauseated. He had no medical problems earlier. On auscultation, there is decreased air entry at the right apex. The man is suffering from",
"opts": [
"Acute pericarditis",
"Pneumonia",
"Costochondritis",
"Pneumothorax"
]
},
{
"n": 26,
"stem": "Which cancer if diagnosed early is curable?",
"opts": [
"Gastric carcinoma",
"Cervical carcinoma",
"Pancreatic carcinoma",
"Osteosarcoma"
]
},
{
"n": 27,
"stem": "A 25-year-old lady was brought to the emergency with severe abdominal pain. On examination, she was pale and had tenderness over the right side of abdomen. The blood pressure was 80/50mmHg. What is the most probable diagnosis?",
"opts": [
"Acute gastritis",
"Ruptured ectopic pregnancy",
"Ruptured acute appendicitis",
"Acute cholecystitis."
]
},
{
"n": 28,
"stem": "A 42-week-pregnant lady visited OPD with decreased fetal movements for one day. What is your management?",
"opts": [
"Examine her and reassure the fetus is normal and to review after 1 week.",
"Do an ultra sound and admit her if the fetus is alive.",
"Do ultrasound, if alive fetus, do CTG and plan for delivery.",
"Admit the patient, wait and watch."
]
},
{
"n": 29,
"stem": "A man who had fracture of the tibia in a car accident was brought to the emergency. The management of the patient is to",
"opts": [
"refer to orthosurgeon.",
"assess the patient for vitals, split the fractured leg, give analgesics and consult orthosurgeon.",
"split the fractured leg and consult orthosurgeon.",
"give analgesics, split the fractured limb and refer the patient to orthopedic OPD."
]
},
{
"n": 30,
"stem": "A snake bite patient was brought to emergency and is stable. The relatives had also brought the killed snake with the head all smashed. The management of the case is to",
"opts": [
"reassure the patient and keep assessing the vitals.",
"tie the limb just above the bite and reassure the patient.",
"tie the limb just above the bite and start antivenom.",
"reasssure the patient, keep monitoring the vitals and send for required blood tests."
]
}
]"""

FIX = {
    3: {"opts": ["Graves’ disease, gestational thyrotoxicosis and toxic multinodular goiter.", "Graves’ disease, toxic multinodular goiter and solitary toxic nodule.",
                 "Graves’ disease, gestational thyrotoxicosis and acute thyroiditis.", "Graves’ disease, TSH secreting pituitary tumours and toxic multinodular goiter."]},
    8: {"opts": ["chronic bronchitis and bronchiectasis.", "chronic bronchitis and emphysema.", "chronic bronchitis and bronchial asthma.", "chronic bronchitis and interstitial lung disease."]},
    17: {"opts": ["INH, Rifampicin, streptomycin and pyrazinamide.", "INH, Rifampicin, ethambutol and pyrazinamide.", "INH, Rifampicin, ethionamide and pyrazinamide.", "INH, Rifampicin, ethambutol and streptomycin."]},
    19: {"opts": ["Phenobarbitone", "Carbamazepine", "Phenytoin", "Sodium valproate"]},
    29: {"opts": ["refer to orthosurgeon.", "assess the patient for vitals, splint the fractured leg, give analgesics and consult orthosurgeon.",
                  "splint the fractured leg and consult orthosurgeon.", "give analgesics, splint the fractured limb and refer the patient to orthopedic OPD."]},
    30: {"opts": ["reassure the patient and keep assessing the vitals.", "tie the limb just above the bite and reassure the patient.",
                  "tie the limb just above the bite and start antivenom.", "reassure the patient, keep monitoring the vitals and send for required blood tests."]},
}
KEY = {
    1: ("b", "Upper GI endoscopy (gastroscopy) with multiple biopsies is the investigation of choice: it shows the lesion and gives a tissue diagnosis. CT is used for staging."),
    3: ("b", "The common causes of hyperthyroidism are Graves' disease, toxic multinodular goitre and a solitary toxic nodule (adenoma); gestational thyrotoxicosis and TSH-secreting tumours are uncommon."),
    6: ("a", "ST elevation in V1-V6, I and aVL is an extensive anterior (anterolateral) STEMI, usually from occlusion of the proximal left anterior descending artery."),
    7: ("a", "In ventricular fibrillation there is no cardiac output, so no pulse; the ECG shows chaotic, irregular deflections with no recognisable QRS complexes. Broad regular complexes are ventricular tachycardia."),
    8: ("b", "COPD covers chronic bronchitis and emphysema, with airflow obstruction that is not fully reversible."),
    11: ("c", "Covid-19 is caused by severe acute respiratory syndrome coronavirus 2 (SARS-CoV-2)."),
    12: ("a", "Measles presents with fever and the three Cs - cough, coryza and conjunctivitis - with Koplik spots, then a maculopapular rash spreading from behind the ears and face downwards."),
    15: ("b", "Diabetic kidney disease is screened yearly with the urine albumin-creatinine ratio (early morning spot sample) to detect microalbuminuria, together with eGFR."),
    17: ("b", "First-line drugs (2HRZE/4HR) are isoniazid, rifampicin, pyrazinamide and ethambutol; streptomycin is no longer part of first-line treatment."),
    18: ("b", "Sulfonylureas such as glibenclamide stimulate insulin release and can cause hypoglycaemia (prolonged with glibenclamide); metformin, pioglitazone and acarbose alone rarely do."),
    19: ("c", "Phenytoin causes gingival (gum) hyperplasia, as well as hirsutism, coarse facies and ataxia."),
    22: ("a", "Rickets: widened wrist epiphyses, beading of the costochondral junctions (rickety rosary) and Harrison's sulcus (groove in the lower rib cage); alkaline phosphatase is raised and 25-hydroxyvitamin D low."),
    25: ("d", "Sudden pleuritic chest pain and breathlessness in a young healthy man with reduced air entry on one side suggests a primary spontaneous pneumothorax."),
    27: ("b", "A young woman with severe abdominal pain, pallor and shock (BP 80/50) has a ruptured ectopic pregnancy until proved otherwise - haemorrhage causes the shock."),
    28: ("c", "At 42 weeks (post-term) with reduced fetal movements: confirm fetal life by ultrasound, assess well-being (CTG, liquor) and plan delivery (induction or caesarean section) - waiting is unsafe."),
    29: ("b", "Assess the whole patient first (ABCDE, vitals - other injuries may be present), immobilise (splint) the fracture, give analgesia and then consult the orthopaedic surgeon."),
    30: ("d", "A stable patient with an unidentified snake: reassure, observe and monitor vitals, and do tests such as the 20-minute whole blood clotting test; antivenom only for signs of envenoming; tourniquets are not advised."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "In a patient bitten by a snake, the 20-minute whole blood clotting test (20WBCT) is used to detect", [
        "Venom-induced coagulopathy, typical of viper bites",
        "Neurotoxic paralysis, typical of krait bites",
        "Acute kidney injury",
        "Allergy to antivenom"], "a",
            "If blood in a clean dry glass tube has not clotted after 20 minutes, there is venom-induced consumption coagulopathy (viper envenoming) and antivenom is indicated; the test is repeated to monitor treatment."),
    new_mcq(2, T, "Which of the following is NOT one of the components of the CURB-65 severity score for community-acquired pneumonia?", [
        "New confusion", "Blood urea above 7 mmol/L", "Respiratory rate of 30/min or more", "Heart rate above 100/min"], "d",
            "CURB-65: Confusion, Urea >7 mmol/L, Respiratory rate >=30/min, low Blood pressure (systolic <90 or diastolic <=60 mmHg) and age >=65 years. Heart rate is not included."),
    new_mcq(3, T, "The most common site of ectopic pregnancy is the", [
        "Ampulla of the fallopian tube", "Isthmus of the fallopian tube", "Ovary", "Cervix"], "a",
            "About 95% of ectopic pregnancies are tubal, and most of these (about 70-80%) are in the ampulla."),
    new_mcq(4, T, "The earliest and most reliable clinical sign of acute compartment syndrome after a tibial fracture is", [
        "Pain out of proportion to the injury, made worse by passive stretching of the muscles",
        "Absent distal pulses",
        "Pallor of the foot",
        "Complete paralysis of the limb"], "a",
            "Severe pain, worse on passive stretch of the compartment's muscles, is the earliest sign; loss of pulses, pallor and paralysis are late. Treatment is urgent fasciotomy."),
    new_mcq(5, T, "In paracetamol overdose, liver damage is caused by the toxic metabolite", [
        "N-acetyl-p-benzoquinone imine (NAPQI)", "Glucuronide conjugate", "Sulphate conjugate", "Acetylsalicylic acid"], "a",
            "When glucuronidation and sulphation are saturated, more paracetamol is oxidised by cytochrome P450 to NAPQI; once glutathione is used up, NAPQI damages hepatocytes. N-acetylcysteine replenishes glutathione."),
    new_mcq(6, T, "The World Health Organization (2021) recommends which test as the preferred primary screening test for cervical cancer?", [
        "HPV DNA test", "Chest X-ray", "Serum CA-125", "Colposcopy for every woman"], "a",
            "WHO (2021) recommends HPV DNA detection as the primary screening test (from age 30, every 5-10 years in the general population), with VIA or cytology where HPV testing is not yet available."),
    saq(1, T, """A 25-year-old lady was brought to your chamber with feeling of sadness or hopelessness or with no interest in activities most of the day. Her attendant says the patient has lost significant weight without dieting.
a) What is the most probable diagnosis? (1 mark)
b) List two more symptoms to confirm the diagnosis. (2 marks)
c) Name two drugs used to treat the disease. (1 mark)
d) Write two steps you would discuss with the patient before starting the treatment. (1 mark)""",
        [("a) Major depressive disorder (depressive episode)", 1),
         ("b) Any two (most of the day, nearly every day, for at least 2 weeks): insomnia or hypersomnia, fatigue/ loss of energy, feelings of worthlessness or excessive guilt, poor concentration/ indecisiveness, psychomotor agitation or retardation, recurrent thoughts of death/ suicidal ideas", 2),
         ("c) Any two antidepressants: fluoxetine, sertraline, escitalopram (SSRIs); amitriptyline, imipramine (TCAs); (mirtazapine)", 1),
         ("d) Any two: explain the illness and that it is treatable; the drug takes 2-4 weeks to work and must be continued (6-12 months after recovery), not stopped suddenly; common side effects; ask about suicidal thoughts and agree a safety plan/ involve family; combine with counselling/ psychotherapy; avoid alcohol; follow-up dates", 1)],
        """a) Major depressive disorder (a moderate to severe depressive episode): persistent low mood and loss of interest or pleasure (anhedonia) most of the day, with significant weight loss.
b) For the diagnosis (DSM-5/ ICD), five or more symptoms are needed for at least two weeks, including low mood or loss of interest. Two more symptoms to ask about: sleep disturbance (insomnia, early morning waking or hypersomnia) and fatigue or loss of energy. Others: feelings of worthlessness or guilt, poor concentration, psychomotor agitation or slowing, and recurrent thoughts of death or suicide (always ask about suicide).
c) Fluoxetine (or sertraline, escitalopram - SSRIs, first choice) and amitriptyline (a tricyclic antidepressant).
d) 1. Explain the diagnosis and the plan: depression is a common, treatable illness; the medicine takes 2-4 weeks to start working, must be taken daily and continued for at least 6-12 months after recovery, and must not be stopped suddenly; explain the common side effects (nausea, headache, sleep change, sexual side effects with SSRIs). 2. Assess suicide risk and make a safety plan with the patient and family (who to contact, removing means), and combine drugs with counselling/ psychotherapy, avoiding alcohol, with regular follow-up."""),
    saq(2, T, """A primi at 39 weeks of gestation was in the 2nd stage of labour. You were called to assess the newborn.
a) How would you carry out the assessment of the newborn? (2 marks)
b) What are the differences between caput succedaneum and cephalhaematoma? (2 marks)
c) What is “witch’s milk”? What is the cause? (1 mark)""",
        [("a) Immediately: dry and keep warm, check breathing/ crying, tone, heart rate and colour - resuscitate if not breathing (Helping Babies Breathe); APGAR score at 1 and 5 minutes (appearance, pulse, grimace, activity, respiration, 0-2 each); then head-to-toe examination for injuries and anomalies, weight, temperature, cord, passage of urine and meconium; early breastfeeding", 2),
         ("b) Caput: diffuse oedema of the scalp, present at birth, crosses suture lines, pits on pressure, disappears in 2-3 days. Cephalhaematoma: subperiosteal collection of blood, appears hours after birth, limited by suture lines (does not cross), fluctuant, resolves over weeks, may cause jaundice/ calcify", 2),
         ("c) Milky secretion from the breasts of newborns (boys or girls); caused by maternal hormones (oestrogen, prolactin) crossing the placenta; harmless, settles in weeks - do not squeeze", 1)],
        """a) Assessment at birth: receive the baby in a warm towel, dry thoroughly and keep warm (skin-to-skin with the mother). At once assess whether the baby is breathing or crying, the muscle tone, heart rate and colour; if not breathing, start resuscitation (clear the airway if needed, bag-and-mask ventilation within the 'golden minute'). Record the APGAR score at 1 and 5 minutes - Appearance (colour), Pulse (heart rate), Grimace (reflex irritability), Activity (tone) and Respiration, each scored 0-2 (7-10 normal, 4-6 moderately depressed, 0-3 severely depressed). Then do a head-to-toe examination for birth injuries (caput, cephalhaematoma, fractured clavicle, nerve palsies) and congenital anomalies (cleft lip/ palate, imperforate anus, spinal defects), check weight, temperature, respiratory rate, cord, and later the passage of urine and meconium. Give vitamin K, start breastfeeding within the first hour and give the birth-dose vaccines.
b) Caput succedaneum: a diffuse swelling (oedema) of the scalp over the presenting part, caused by pressure during labour; present at birth; soft and pitting; crosses the suture lines; disappears within 2-3 days without treatment.
Cephalhaematoma: a collection of blood between the periosteum and the skull bone (usually parietal) from rupture of small vessels; appears a few hours after birth and may enlarge; fluctuant, well defined and limited by the suture lines (does not cross them); takes weeks (2-6) to resolve and may cause jaundice, anaemia or calcify; occasionally associated with a skull fracture.
c) Witch's milk is a small amount of milky fluid secreted from the enlarged breasts of newborn babies (boys or girls) in the first weeks of life. It is caused by maternal hormones (oestrogen and prolactin) that crossed the placenta and stimulate the baby's breast tissue. It is harmless and settles on its own; the breasts should not be squeezed (risk of mastitis/ abscess)."""),
    saq(3, T, """A patient visited the medical OPD with history of tremor of hands and weight loss for a duration of one month. On examination he had tachycardia and looked very anxious.
a) Give three differential diagnoses. (1.5 marks)
b) Write two causes of the above diagnosis. (2 marks)
c) Name one drug used for this disease and how it acts. (1.5 marks)""",
        [("a) Any three (0.5 each): hyperthyroidism/ thyrotoxicosis (most likely); anxiety disorder/ panic disorder; pheochromocytoma; alcohol withdrawal; drugs (excess thyroxine, salbutamol, caffeine, amphetamines); diabetes mellitus (weight loss)", 1.5),
         ("b) Any two: Graves' disease, toxic multinodular goitre, toxic adenoma (solitary toxic nodule), thyroiditis (subacute/ postpartum), excess thyroxine intake, amiodarone/ iodine", 2),
         ("c) Carbimazole (or methimazole, propylthiouracil) - blocks thyroid peroxidase and so thyroid hormone synthesis; or propranolol - beta-blocker for symptom control (tremor, tachycardia, anxiety)", 1.5)],
        """a) 1. Hyperthyroidism (thyrotoxicosis) - the most likely diagnosis: tremor, weight loss despite good appetite, tachycardia and anxiety. 2. Generalised anxiety or panic disorder. 3. Pheochromocytoma (episodic palpitations, sweating, hypertension). Others: alcohol withdrawal, drugs (excess thyroxine, salbutamol, caffeine, amphetamines) and uncontrolled diabetes. (The diagnosis is confirmed with thyroid function tests: low TSH with raised free T4/ T3.)
b) Causes of hyperthyroidism: Graves' disease (autoimmune - TSH-receptor stimulating antibodies; the commonest), toxic multinodular goitre, toxic adenoma (solitary toxic nodule); also thyroiditis (subacute, postpartum), excess thyroxine intake and iodine/ amiodarone-induced thyrotoxicosis.
c) Carbimazole (5-15 mg two or three times daily at first, then reduced) - a thionamide that inhibits thyroid peroxidase and so blocks the synthesis of thyroid hormones (methimazole and propylthiouracil act in the same way; PTU is preferred in the first trimester of pregnancy). Propranolol is given at the start to control tremor, tachycardia and anxiety until the patient is euthyroid."""),
    saq(4, T, """A primi at 10 weeks is brought to emergency with bleeding per vagina. On examination, there were products of conception coming out of the cervical os and the BP was 80/60 mmHg.
a) What is the diagnosis? (1 mark)
b) What are the complications of early pregnancy? List five. (2.5 marks)
c) What is the most common cause of spontaneous abortion? (1.5 marks)""",
        [("a) Incomplete (inevitable) abortion with haemorrhagic shock (hypovolaemia)", 1),
         ("b) Any five (0.5 each): miscarriage/ spontaneous abortion, ectopic pregnancy, hydatidiform (molar) pregnancy, hyperemesis gravidarum, septic abortion/ infection, anaemia, urinary tract infection, bleeding/ subchorionic haematoma", 2.5),
         ("c) Chromosomal (genetic) abnormalities of the embryo - about half of first-trimester miscarriages, mostly autosomal trisomies, then monosomy X and polyploidy (1); usually random, not recurring (0.5)", 1.5)],
        """a) Incomplete abortion (an inevitable abortion in progress, with products of conception in the cervical os) complicated by haemorrhagic shock (BP 80/60 mmHg). Management: resuscitate (two large-bore cannulae, fluids, blood), remove the products from the os with sponge forceps (this also relieves cervical shock), oxytocics and evacuation of the uterus (manual vacuum aspiration or misoprostol), anti-D if Rh negative.
b) Complications of early pregnancy: 1. spontaneous abortion (miscarriage) in its various forms; 2. ectopic pregnancy; 3. hydatidiform (molar) pregnancy; 4. hyperemesis gravidarum; 5. septic abortion and pelvic infection. Others: anaemia, urinary tract infection, subchorionic haematoma/ bleeding.
c) Chromosomal (genetic) abnormalities of the conceptus cause about half of first-trimester spontaneous abortions - mostly autosomal trisomies (e.g. trisomy 16), then monosomy X (45,X) and triploidy. They usually occur by chance and do not recur. (Other causes: uterine anomalies, cervical incompetence, uncontrolled diabetes or thyroid disease, infections, antiphospholipid syndrome.)"""),
]
C1 = """CASE I
A 35 year old lady a mother of 2 children was brought to the emergency department with acute onset of abdominal pain for one day. She had fever and vomiting."""
C2 = """CASE II
A 60-year-old man presented with productive cough, fever and breathlessness for a duration of three days. He is a diabetic and hypertensive on treatment. The temperature was 38.8°C. His diabetes and hypertension is under control. There is no travel history within or outside the country. On examination of the chest, there was a decreased breath sounds on the left side of the chest with dullness on percussion."""
COVID_KP = [("Triage at the entrance and screening (symptoms, exposure); treat as suspected Covid-19 - mask the patient, isolate in a designated isolation/ flu area or room", 1.5),
            ("Health workers use full PPE (N95, gown, gloves, eye protection); test (rapid antigen and RT-PCR/ RT-PCR as per protocol); inform the Covid-19 focal person/ rapid response team", 1.5),
            ("Do not delay emergency care: resuscitate and manage in isolation; surgery/ procedures in the designated Covid-19 theatre or ward with infection-control measures; disinfection, contact tracing and quarantine of contacts, follow the national protocol", 2)]
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("mbbs2020", 1, T, C1, items=[
    it("1. What other relevant questions would you ask the patient?", 2,
       [("Any four (0.5 each): site, onset, character, radiation and progression of pain; last menstrual period/ chance of pregnancy, vaginal discharge or bleeding; bowel habit/ last stool and flatus, urinary symptoms; previous episodes, surgery, alcohol, gallstones/ peptic ulcer, drugs (NSAIDs)", 2)],
       """Ask about: the pain - site, onset, character (colicky or constant), radiation (to back, shoulder, groin), aggravating and relieving factors; the last menstrual period (possibility of pregnancy), vaginal discharge or bleeding and contraception; bowel habit (last stool, flatus, diarrhoea, blood) and urinary symptoms (dysuria, frequency, haematuria); vomiting (content - bile, blood); previous similar episodes, past surgery, known gallstones or peptic ulcer, alcohol intake and drugs such as NSAIDs."""),
    it("2. Write five differential diagnosis of non traumatic cause for the case.", 5,
       [("Any five (1 each): acute appendicitis; acute cholecystitis/ cholangitis; acute pancreatitis; pelvic inflammatory disease/ tubo-ovarian abscess; acute pyelonephritis or ureteric colic with infection; perforated peptic ulcer/ peritonitis; acute intestinal obstruction; acute gastroenteritis; ruptured ectopic pregnancy (if pregnant); twisted ovarian cyst", 5)],
       """1. Acute appendicitis. 2. Acute cholecystitis (or ascending cholangitis). 3. Acute pancreatitis. 4. Pelvic inflammatory disease or tubo-ovarian abscess. 5. Acute pyelonephritis (or infected ureteric colic). Others: perforated peptic ulcer with peritonitis, acute intestinal obstruction, acute gastroenteritis, ruptured ectopic pregnancy and torsion of an ovarian cyst."""),
    it("3. How will you proceed with the examination of the patient?", 5,
       [("General: appearance, consciousness, pallor, jaundice, dehydration; vitals - pulse, BP, temperature, respiratory rate, SpO2 (signs of shock/ sepsis)", 1.5),
        ("Abdomen: inspection (distension, movement with respiration, scars, hernial orifices), palpation (tenderness, guarding, rigidity, rebound, Murphy's sign, McBurney's point, masses, organomegaly, renal angle), percussion (shifting dullness, loss of liver dullness), auscultation (bowel sounds)", 2.5),
        ("Per rectal and per vaginal (speculum/ bimanual - cervical motion tenderness, adnexal mass) examination; chest and cardiovascular examination", 1)],
       """General examination: general appearance and position (lying still - peritonitis; restless - colic), level of consciousness, pallor, jaundice, dehydration; vital signs - pulse, blood pressure, temperature, respiratory rate and oxygen saturation, looking for shock or sepsis.
Abdominal examination (with the patient supine and the abdomen exposed): inspection - distension, movement with respiration, scars, visible peristalsis, hernial orifices; palpation - start away from the pain; tenderness and its site, guarding, rigidity, rebound tenderness, Murphy's sign (gallbladder), tenderness at McBurney's point and Rovsing's sign (appendix), masses, liver, spleen and renal angle tenderness; percussion - tympany, shifting dullness, loss of liver dullness (free gas); auscultation - bowel sounds (absent in peritonitis, high-pitched in obstruction).
Pelvic and other examination: per rectal examination; per vaginal examination (speculum and bimanual - discharge, cervical motion tenderness, adnexal mass or tenderness); examination of the chest and heart for thoracic causes of abdominal pain."""),
    it("4. List the investigations you would do to guide to diagnosis.", 5,
       [("Blood: complete blood count (leucocytosis, Hb), CRP, serum amylase/ lipase, liver function tests, renal function and electrolytes, blood glucose, blood culture, blood group and cross-match", 2),
        ("Urine: urine pregnancy test (essential in a woman of reproductive age), urine routine/ microscopy and culture", 1),
        ("Imaging: ultrasound of the abdomen and pelvis (gallbladder, appendix, free fluid, adnexa); erect chest X-ray (free gas under the diaphragm) and abdominal X-ray (obstruction); CT abdomen if unclear; ECG; Covid-19 test as per protocol", 2)],
       """Blood tests: complete blood count (raised white cells in infection, haemoglobin), C-reactive protein, serum amylase or lipase (pancreatitis), liver function tests (cholecystitis, cholangitis), urea, creatinine and electrolytes (dehydration from vomiting), random blood sugar, blood culture if septic, and blood grouping and cross-matching if surgery is likely.
Urine: urine pregnancy test (to exclude ectopic pregnancy) and urine routine examination and culture (pyelonephritis, stones).
Imaging: ultrasound of the abdomen and pelvis (appendicitis, gallstones and gallbladder wall thickening, free fluid, tubo-ovarian mass, hydronephrosis); erect chest X-ray (free air under the diaphragm in perforation, lower-lobe pneumonia) and plain abdominal X-ray (dilated loops and fluid levels in obstruction); CT scan of the abdomen if the diagnosis remains unclear. Also an ECG (inferior myocardial infarction) and a Covid-19 test according to the protocol."""),
    it("5. What would be your immediate management?", 3,
       [("Resuscitation: ABC, IV access and IV fluids (Ringer's lactate/ normal saline), oxygen if needed, monitor vitals and urine output", 1),
        ("Nil by mouth, analgesia (e.g. IV paracetamol/ opioid), antiemetic, nasogastric tube if persistent vomiting or obstruction; IV antibiotics if sepsis/ peritonitis", 1),
        ("Send investigations, early surgical (and gynaecological) review, consent and prepare for surgery if needed", 1)],
       """1. Resuscitate: assess airway, breathing and circulation; insert an IV cannula, take blood samples and start IV fluids (Ringer's lactate or normal saline); oxygen if hypoxic; monitor pulse, BP, temperature and urine output.
2. Keep nil by mouth; give analgesia (IV paracetamol or an opioid - pain relief does not mask the diagnosis), an antiemetic (e.g. ondansetron or metoclopramide) and a nasogastric tube if vomiting persists or obstruction is suspected; start IV antibiotics if there are signs of sepsis or peritonitis; reduce fever.
3. Send the investigations, call the surgeon (and gynaecologist if needed) early, and prepare the patient for theatre (consent, cross-match) if a surgical cause is found."""),
    it("6. Write the management of one of the differential diagnosis", 10,
       [("Choice stated with diagnosis confirmed (e.g. acute appendicitis - clinical findings, Alvarado score, CBC, ultrasound/ CT, pregnancy test negative)", 2),
        ("Pre-operative: admit, nil by mouth, IV fluids, analgesia, antiemetic, IV antibiotics (e.g. ceftriaxone + metronidazole), consent, investigations for anaesthesia", 2.5),
        ("Definitive: appendicectomy (open or laparoscopic) as early as possible; for perforation/ peritonitis - laparotomy/ peritoneal lavage, drain; appendicular mass - conservative (Ochsner-Sherren), interval appendicectomy; abscess - drainage", 3),
        ("Post-operative: monitoring, analgesia, early mobilisation and oral feeding, antibiotics as indicated, wound care, watch for complications (wound infection, pelvic/ residual abscess, ileus, adhesions), discharge advice and follow-up", 2.5)],
       """Management of acute appendicitis (any one differential, fully managed, is acceptable):
Confirm the diagnosis: typical history (periumbilical pain shifting to the right iliac fossa, anorexia, vomiting, low-grade fever), tenderness and rebound at McBurney's point, Rovsing's sign; Alvarado score; raised white cell count and CRP; ultrasound (non-compressible appendix more than 6 mm, periappendiceal fluid) or CT if unclear; negative pregnancy test and normal urine to exclude other causes.
Pre-operative care: admit; nil by mouth; IV fluids to correct dehydration; analgesia (IV paracetamol, opioid) and an antiemetic; IV antibiotics covering gut organisms (e.g. ceftriaxone plus metronidazole, or as per hospital protocol); informed consent; blood grouping, and anaesthetic assessment.
Definitive treatment: early appendicectomy - open (gridiron or Lanz incision) or laparoscopic. If perforated with generalised peritonitis: laparotomy (or laparoscopy) with appendicectomy, thorough peritoneal lavage and drain if needed, and continued IV antibiotics. If an appendicular mass is found (late presentation): conservative management (Ochsner-Sherren regimen - rest, fluids, antibiotics, monitoring of the mass and vitals) and interval appendicectomy after 6-8 weeks. If an appendicular abscess: ultrasound-guided or surgical drainage.
Post-operative care: monitor vitals, analgesia, early mobilisation, start oral fluids and diet when bowel sounds return, antibiotics for 24 hours (simple) or 5-7 days (complicated), wound care; watch for complications - wound infection, pelvic or subphrenic abscess, paralytic ileus, faecal fistula, adhesive obstruction; discharge with advice and follow-up, send the specimen for histopathology."""),
    it("7. If the patient had come from a Covid-19 Red zone area, how would you manage the patient?", 5, COVID_KP,
       """A Red zone was a high-risk area with community transmission under the Covid-19 rules of 2020-2021. Such a patient is treated as a suspected Covid-19 case while her emergency is managed:
1. Screen and triage at the entry (flu clinic/ screening desk): history of exposure and symptoms (fever, cough); give her a medical mask and move her to a designated isolation area or emergency isolation room.
2. Infection prevention: all staff wear full PPE (N95 respirator, gown, gloves, face shield/ goggles); limit the number of staff; hand hygiene.
3. Testing: rapid antigen test and RT-PCR (nasopharyngeal swab) according to the national protocol; inform the hospital Covid-19 focal person/ rapid response team.
4. Do not delay emergency care: resuscitate, investigate and treat the abdominal emergency in isolation. If surgery is needed before the result, operate in the designated Covid-19 theatre with full precautions; admit to an isolation ward; manage her as a Covid-19 case if positive.
5. Afterwards: disinfection of the areas and equipment, contact tracing and quarantine of contacts (including attendants), and record and report as per the guideline."""),
    it("8. If the patient is a HIV patient, name the possible opportunistic infections patient can have?", 5,
       [("Abdominal/ gastrointestinal (any): abdominal tuberculosis (TB peritonitis, ileocaecal TB, TB lymphadenitis), CMV colitis/ enteritis, Mycobacterium avium complex, cryptosporidiosis/ isosporiasis/ microsporidiosis (chronic diarrhoea), Candida oesophagitis, Salmonella (non-typhoidal) bacteraemia, HIV-related cholangiopathy", 3),
        ("Other common opportunistic infections: pulmonary/ disseminated TB, Pneumocystis jirovecii pneumonia, cerebral toxoplasmosis, cryptococcal meningitis, herpes zoster/ HSV, oral candidiasis (also Kaposi sarcoma, lymphoma)", 2)],
       """Abdominal causes in an HIV patient: abdominal tuberculosis (tuberculous peritonitis, ileocaecal TB, abdominal lymphadenitis) - the most important in our setting; cytomegalovirus (CMV) colitis or enteritis (can perforate); Mycobacterium avium complex (MAC) infection; parasitic infections causing chronic diarrhoea - Cryptosporidium, Isospora (Cystoisospora), microsporidia; Candida oesophagitis; non-typhoidal Salmonella infection; HIV/ AIDS cholangiopathy (CMV, Cryptosporidium).
Other opportunistic infections (especially with CD4 below 200): pulmonary and disseminated tuberculosis, Pneumocystis jirovecii pneumonia, cerebral toxoplasmosis, cryptococcal meningitis, oral candidiasis, herpes zoster and herpes simplex; associated malignancies - Kaposi sarcoma and lymphoma."""),
    it("9. Mention five thoracic causes of abdominal pain.", 5,
       [("Any five (1 each): inferior wall myocardial infarction/ angina; lower lobe pneumonia; pleurisy/ pleural effusion or empyema; pulmonary embolism; pericarditis; aortic dissection; oesophagitis/ oesophageal rupture (Boerhaave); spontaneous pneumothorax", 5)],
       """1. Inferior wall myocardial infarction (epigastric pain). 2. Lower lobe pneumonia (especially in children). 3. Pleurisy (diaphragmatic pleurisy) or empyema. 4. Pulmonary embolism. 5. Acute pericarditis. Others: aortic dissection, oesophagitis or oesophageal rupture (Boerhaave syndrome), pneumothorax and congestive heart failure (hepatic congestion)."""),
    it("10. Mention five traumatic causes of abdominal pain.", 5,
       [("Any five (1 each): splenic rupture/ laceration; liver laceration; hollow viscus perforation (bowel, stomach); mesenteric tear with haemoperitoneum; renal injury; pancreatic or duodenal injury; bladder rupture; rectus sheath haematoma; retroperitoneal haematoma; diaphragmatic rupture; lower rib fractures", 5)],
       """1. Splenic rupture or laceration (commonest after blunt trauma). 2. Liver laceration. 3. Perforation of a hollow viscus (small bowel, stomach, colon). 4. Mesenteric tear with haemoperitoneum. 5. Renal injury. Others: pancreatic or duodenal injury, bladder rupture, rectus sheath haematoma, retroperitoneal haematoma, diaphragmatic rupture and fractures of the lower ribs."""),
])
Q += case("mbbs2020", 2, T, C2, items=[
    it("1. What is the most probable diagnosis?", 1,
       [("Left lower lobe community-acquired pneumonia with (parapneumonic) pleural effusion", 1)],
       """Community-acquired pneumonia of the left lower lobe with a parapneumonic pleural effusion (decreased breath sounds and dullness on percussion), in a diabetic patient."""),
    it("2. List down five lung conditions as predisposing factors.", 5,
       [("Any five (1 each): COPD (chronic bronchitis, emphysema); bronchiectasis; bronchial asthma; lung cancer/ bronchial obstruction (tumour, foreign body); old/ post-tuberculosis lung damage; cystic fibrosis; interstitial lung disease; preceding viral infection (influenza)", 5)],
       """1. Chronic obstructive pulmonary disease (chronic bronchitis, emphysema). 2. Bronchiectasis. 3. Bronchial asthma. 4. Bronchial obstruction - lung cancer or an inhaled foreign body. 5. Post-tuberculosis lung damage (fibrosis, cavities). Others: cystic fibrosis, interstitial lung disease and a recent viral infection such as influenza. (Non-lung factors in this patient: diabetes, age, smoking, alcohol.)"""),
    it("3. Mention five radiological findings in the disease.", 5,
       [("Chest X-ray: homogeneous opacity/ consolidation of the left lower lobe with air bronchogram; silhouette sign (loss of the left hemidiaphragm outline, preserved heart border)", 2),
        ("Pleural effusion: blunting of the costophrenic angle, meniscus sign; large effusion - mediastinal shift away", 1.5),
        ("Others: cavitation/ abscess (Staph, Klebsiella), pneumatocoeles, multilobar or bronchopneumonic patchy shadows; ultrasound - effusion, loculations/ septations (empyema); CT if complicated", 1.5)],
       """Chest X-ray (PA view): a homogeneous opacity (consolidation) in the left lower zone with air bronchograms; silhouette sign - loss of the outline of the left hemidiaphragm with the left heart border preserved (lower lobe). Pleural effusion: blunting of the left costophrenic angle with a concave upper border (meniscus sign); a large effusion pushes the mediastinum to the opposite side. Other findings: cavitation or lung abscess (Staphylococcus aureus, Klebsiella), pneumatocoeles (Staphylococcus), patchy bilateral shadows in bronchopneumonia. Chest ultrasound shows the effusion and loculations or septations suggesting empyema and guides the tap; CT chest is used for complicated cases."""),
    it("4. Name the causative organism that is resistant to methicillin.", 1,
       [("Staphylococcus aureus - MRSA (methicillin-resistant Staphylococcus aureus)", 1)],
       """Staphylococcus aureus - methicillin-resistant Staphylococcus aureus (MRSA), treated with vancomycin or linezolid."""),
    it("5. How would you confirm your diagnosis?", 5,
       [("Chest X-ray PA (consolidation and effusion) ± chest ultrasound", 1.5),
        ("Microbiology: sputum Gram stain and culture/ sensitivity, sputum for AFB/ GeneXpert (exclude TB), blood culture; (urinary antigen where available); Covid-19 test", 1.5),
        ("Diagnostic pleural tap: appearance, protein, LDH (Light's criteria - exudate), glucose, pH, cell count, Gram stain and culture, ADA/ AFB", 1),
        ("Supporting: CBC (leucocytosis), CRP, blood glucose, renal function and electrolytes, SpO2/ arterial blood gas; CURB-65 for severity", 1)],
       """1. Chest X-ray PA view: consolidation of the left lower lobe and pleural effusion (chest ultrasound to confirm and assess the effusion).
2. Microbiology: sputum Gram stain and culture with sensitivity; sputum for acid-fast bacilli/ GeneXpert MTB/RIF to exclude tuberculosis; two sets of blood cultures before antibiotics; urinary antigen tests (pneumococcal, Legionella) where available; Covid-19 test as per protocol.
3. Diagnostic pleural aspiration (thoracocentesis) under ultrasound guidance: appearance (straw-coloured or pus), protein and LDH (Light's criteria - exudate), glucose (low), pH (below 7.2 means complicated effusion/ empyema needing drainage), cell count, Gram stain and culture, adenosine deaminase and AFB.
4. Supporting tests: complete blood count (neutrophil leucocytosis), CRP, blood glucose and HbA1c, urea, creatinine and electrolytes, liver function, oxygen saturation or arterial blood gas; severity assessed by CURB-65."""),
    it("6. What other respiratory diseases could mimic the diagnosis?", 5,
       [("Any five (1 each): pulmonary tuberculosis (with tuberculous pleural effusion); lung cancer with post-obstructive pneumonia/ malignant effusion; pulmonary embolism with infarction; viral pneumonia including Covid-19; lung abscess/ empyema; (cardiac failure with pulmonary oedema and effusion; collapse of a lobe)", 5)],
       """1. Pulmonary tuberculosis with tuberculous pleural effusion (common in Bhutan; consider if cough lasts more than 2 weeks). 2. Bronchogenic carcinoma with post-obstructive pneumonia or malignant pleural effusion (older smoker). 3. Pulmonary embolism with infarction (pleuritic pain, haemoptysis, effusion). 4. Viral pneumonia, including Covid-19. 5. Lung abscess or empyema. Also: collapse of the left lower lobe, and heart failure with pulmonary oedema and pleural effusion (not primarily respiratory but a common mimic)."""),
    it("7. How would you manage the patient including counselling?", 10,
       [("Assess severity (CURB-65; age 60, diabetic, effusion) - admit; oxygen to SpO2 94-98%, IV fluids, antipyretic/ analgesic, monitor vitals, SpO2, glucose", 2),
        ("Antibiotics after cultures: e.g. IV amoxicillin-clavulanate or ceftriaxone plus a macrolide (azithromycin/ clarithromycin) or doxycycline; adjust to culture; switch to oral when improving; 5-7 days (longer if complicated/ empyema); MRSA - vancomycin", 3),
        ("Pleural effusion: diagnostic tap; complicated effusion/ empyema (pus, pH <7.2, organisms) - intercostal chest drain; comorbidities: insulin/ adjust diabetes drugs, continue antihypertensives, DVT prophylaxis, chest physiotherapy, nutrition; follow-up chest X-ray after 6 weeks", 2.5),
        ("Counselling: explain the illness and plan, complete the antibiotic course, control of diabetes and BP (diet, drugs, glucose monitoring), stop smoking/ alcohol, influenza and pneumococcal vaccination, hygiene/ cough etiquette, warning signs to return, follow-up", 2.5)],
       """1. Assess severity: CURB-65 (confusion, urea, respiratory rate, BP, age 65 or more) and oxygen saturation. With diabetes, effusion and age 60 he should be admitted.
2. General care: oxygen to keep SpO2 94-98%; IV fluids if dehydrated; paracetamol for fever and pain; monitor temperature, pulse, BP, respiratory rate, SpO2, fluid balance and blood glucose.
3. Antibiotics (start early, after blood and sputum cultures): for moderate-severe community-acquired pneumonia, IV amoxicillin-clavulanate or ceftriaxone plus a macrolide (azithromycin or clarithromycin) or doxycycline, according to the national/ hospital guideline; change according to culture results (vancomycin or linezolid for MRSA); switch to oral when afebrile and improving; total 5-7 days for simple pneumonia, longer (2-6 weeks) for empyema.
4. Pleural effusion: diagnostic tap; if the fluid is purulent, has organisms or pH below 7.2 (complicated parapneumonic effusion or empyema), insert an intercostal chest drain; refer for surgery if it fails.
5. Comorbidities: control blood glucose (switch to or add insulin while acutely ill; stop metformin if severely unwell or renal impairment), continue antihypertensives unless hypotensive, thromboprophylaxis, chest physiotherapy, adequate nutrition and early mobilisation.
6. Follow-up: clinical review and a repeat chest X-ray after about 6 weeks to make sure the shadow has cleared (exclude underlying cancer or TB).
Counselling: explain the illness, the treatment and why admission is needed; take the full antibiotic course; good control of diabetes and blood pressure (medication, diet, glucose monitoring); stop smoking and alcohol if he uses them; get influenza (yearly) and pneumococcal vaccines; cough etiquette and hand hygiene; adequate fluids and nutrition; return at once if breathlessness, chest pain, confusion or high fever recur; keep follow-up appointments."""),
    it("8. If the patient had come from a Covid-19 Red zone area how would you manage the patient?", 5, COVID_KP,
       """A Red zone was a high-risk area with community transmission under the Covid-19 rules of 2020-2021. With fever, cough and breathlessness this patient must be treated as a suspected Covid-19 case:
1. Screen and triage at entry; give him a medical mask and move him to the flu clinic/ isolation area or isolation room.
2. Staff wear full PPE (N95 respirator, gown, gloves, eye protection), with hand hygiene and minimal staff contact; avoid aerosol-generating procedures where possible (nebulisers), or do them with precautions.
3. Test: rapid antigen test and RT-PCR (nasopharyngeal swab) as per national protocol; chest X-ray and oxygen saturation; inform the Covid-19 focal person/ rapid response team.
4. Treat in isolation without delay: oxygen, antibiotics for the bacterial pneumonia, glucose and BP control; if Covid-19 positive, manage according to the national Covid-19 clinical guideline (oxygen, steroids such as dexamethasone if hypoxic, thromboprophylaxis) and refer to the designated Covid-19 hospital/ ICU if severe. He is at high risk (age, diabetes, hypertension).
5. Disinfect the area and equipment, trace and quarantine contacts (attendants, staff), and report as required."""),
    it("9. What are the preventive measures to prevent the disease?", 3,
       [("Vaccination: pneumococcal (PCV/ PPSV23) and yearly influenza vaccine (and Covid-19) for elderly, diabetics, chronic disease; childhood PCV and Hib", 1),
        ("Stop smoking, limit alcohol, good control of diabetes and other chronic diseases, good nutrition", 1),
        ("Hand hygiene, cough etiquette/ masks, avoid indoor smoke and overcrowding, good ventilation; early treatment of respiratory infections", 1)],
       """1. Vaccination: pneumococcal vaccine and yearly influenza vaccine (and Covid-19 vaccine) for older people, diabetics and others with chronic illness; PCV and Hib vaccines for children in the national immunisation programme.
2. Healthy lifestyle and control of risk factors: stop smoking, avoid excess alcohol, keep diabetes and other chronic diseases well controlled, good nutrition.
3. Infection control: hand washing, cough etiquette and masks, avoid indoor air pollution (smoke from wood stoves) and overcrowding, good ventilation, and early treatment of respiratory infections."""),
    it("10. List the five complications of the disease.", 5,
       [("Any five (1 each): parapneumonic effusion/ empyema; lung abscess; sepsis/ septic shock; respiratory failure/ ARDS; pneumothorax/ pyopneumothorax; pericarditis/ endocarditis, meningitis (spread); acute kidney injury; diabetic ketoacidosis/ hyperglycaemia in a diabetic; organising pneumonia/ bronchiectasis", 5)],
       """1. Parapneumonic effusion and empyema. 2. Lung abscess. 3. Sepsis and septic shock (with bacteraemia). 4. Respiratory failure and acute respiratory distress syndrome (ARDS). 5. Pneumothorax or pyopneumothorax (bronchopleural fistula). Others: metastatic infection (pericarditis, endocarditis, meningitis, septic arthritis), acute kidney injury, uncontrolled hyperglycaemia or diabetic ketoacidosis in this diabetic, and delayed resolution."""),
    it("11. Which of the above complications need surgical intervention and how is it done?", 5,
       [("Empyema/ complicated parapneumonic effusion (and pyopneumothorax): needs drainage", 1),
        ("Intercostal tube drainage: consent, ultrasound-guided, in the 'safe triangle' (4th/ 5th intercostal space, mid-axillary line, just above the upper border of the rib), under local anaesthesia, connected to an underwater seal; chest X-ray to confirm position; intrapleural fibrinolytics (tPA + DNase) for loculations", 2.5),
        ("If drainage fails: video-assisted thoracoscopic surgery (VATS) or open thoracotomy with decortication; lung abscess not resolving - percutaneous drainage or lobectomy (rare)", 1.5)],
       """Empyema (and complicated parapneumonic effusion or pyopneumothorax) needs surgical drainage; a lung abscess usually settles with antibiotics and postural drainage and needs surgery only rarely.
Intercostal chest drain (tube thoracostomy): explain and take consent; position the patient sitting or semi-reclined with the arm raised; mark the site with ultrasound - in the 'safe triangle' (bounded by the lateral border of pectoralis major, the anterior border of latissimus dorsi and a line at the level of the nipple - usually the 4th/5th intercostal space in the mid-axillary line); clean and drape, infiltrate local anaesthetic; make an incision and bluntly dissect over the upper border of the rib (to avoid the neurovascular bundle) into the pleura; insert the tube (large or small bore), connect it to an underwater seal drain, secure it with sutures and confirm the position with a chest X-ray. Monitor drainage and swinging; intrapleural fibrinolytics (tissue plasminogen activator with DNase) may be used for loculated collections.
If the empyema does not drain or the lung does not expand (organised, thick peel): video-assisted thoracoscopic surgery (VATS) or open thoracotomy with debridement and decortication of the pleural peel. A lung abscess that fails to resolve may need percutaneous drainage or, rarely, lobectomy."""),
])
PATTERN = STANDARD
