"""ME Technical Paper III (Subject Specialisation Paper), MBBS / Medicine (printed "Medicine and Surgery"), BCSE 2022 -
real paper (PDF sent by the founder, 30 Nov 2026). Same layout and marks as the 2025 paper (the latest: 30 MCQ x 1,
4 short answers x 5, Case I or Case II x 50), so it is ADDED to the pattern.
Repeats (already in the bank; recorded as 2022 appearances, not loaded again): MCQ 11 (vaccine vial monitor: active
substance in the inner square - 2025 MCQ 30), MCQ 12 (hepatitis B birth dose within 24 hours - 2023 MCQ 6), MCQ 13
(losartan is an ARB - 2023 MCQ 2), MCQ 19 (commonest cause of PPH is uterine atony - 2023 MCQ 25), Case I Q6
(complications of diabetes - 2023 Case II Q5), Case II Q7 (principles of TB treatment - 2024 Case II vi).
So this paper loads 26 MCQs (not padded).
Re-layout: Case I without Q6 (6 marks) - Q7 retinopathy 2 -> 4, Q8 risk factors in pregnancy 3 -> 5 and Q10
emergencies 4 -> 6, so the case still totals 50; questions renumbered 1-11. Case II without Q7 (5 marks) - Q3
screening 2 -> 3, Q4 vaccine 2 -> 3 and Q6 chest X-ray 5 -> 8, so the case still totals 50; renumbered 1-8.
Short answer 3: "(5 Marks)" removed from the lead-in. Typos fixed: MCQ 8 options, 11 "vial", 23 "multigravida".
Replaced by new MCQs (marked new): 1 (chlorine pH - pH 6 gives even more hypochlorous acid than 7, two options
defensible), 3 (aim of blood sugar in pregnancy - malformation and macrosomia both defensible), 6 (rib levels linked to
abdominal injury - sources differ), 7 (mpox rash site - face/palms classically, genitals in the 2022 outbreak), 8
(commonest measles complication - otitis media vs pneumonia, sources differ), 14 (pneumothorax test of choice - chest
X-ray vs CT/ultrasound), 20 (false labour EXCEPT - no single clearly false option), 24 (cord prolapse - footling vs
transverse lie, sources differ).
No figures. Bhutan immunisation schedule (short answer 1) and the TB regimen "used in Bhutan" (Case II Q7) are
answered from the WHO-based national schedule/guideline - an expert should confirm the current versions.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1"
GROUP_TAG = "mbbs2022"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "mbbs-medicine"
ADDS_TO_PAPER = True  # 2025 is the latest MBBS paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "MBBS / Medicine"

MCQ = r"""[
{
"n": 1,
"stem": "Chlorine acts best as a disinfectant when the pH of water is:",
"opts": [
"7",
"8.5",
"6",
"Above 8.5"
]
},
{
"n": 2,
"stem": "Magnesium sulfate is used in pre-eclampsia to",
"opts": [
"control BP.",
"prevent seizures.",
"prevent preterm labour.",
"prevent foetal death."
]
},
{
"n": 3,
"stem": "What is the aim of doing blood sugar during pregnancy?",
"opts": [
"To prevent abortion",
"To prevent congenital malformations",
"To decrease the incidence of fetal macrosomia",
"To minimize diabetic ketoacidosis."
]
},
{
"n": 4,
"stem": "A female patient presents with vulvar irritation and pruritis. There was hyperemia and edema of the vagina with odorless discharge. The most likely diagnosis is:",
"opts": [
"Candidiasis",
"Trichomoniasis",
"Bacterial vaginosis",
"Gonococcal vaginitis"
]
},
{
"n": 5,
"stem": "Molar pregnancy occur mostly during_______________.",
"opts": [
"1st trimester",
"2nd trimester",
"3rd trimester",
"All 3 trimesters"
]
},
{
"n": 6,
"stem": "Intra abdominal injury may be associated with fractures of ribs:",
"opts": [
"7 through 10",
"8 through 11",
"9 through 12",
"6 through 9"
]
},
{
"n": 7,
"stem": "Monkey pox rashes are most commonly seen on the",
"opts": [
"Palms and soles",
"Face",
"genitalia",
"abdomen"
]
},
{
"n": 8,
"stem": "Most common complication of measles is:",
"opts": [
"Otitis media",
"Pneumonia",
"Sub acute sclerosing Panencephalitis",
"Encephalitis"
]
},
{
"n": 9,
"stem": "Which of the following is a sexually transmitted disease?",
"opts": [
"Pediculosis capitis",
"Pediculosis corporis",
"Pediculosis pubis",
"None of the above"
]
},
{
"n": 10,
"stem": "The most common site for osteosarcoma is:",
"opts": [
"Proximal tibia",
"Distal femur",
"Lower end of tibia",
"Shaft of fibula"
]
},
{
"n": 11,
"stem": "Vaccine vial monitor",
"opts": [
"has an active substance in the square on a white circle.",
"has an active substance in the circle on a white square.",
"is of three types.",
"indicates the exposure of vaccines to cold temperature."
]
},
{
"n": 12,
"stem": "In Bhutan, the hepatitis B vaccine (0 dose) is given within_______ hours of birth.",
"opts": [
"48",
"24",
"72",
"96"
]
},
{
"n": 13,
"stem": "Losartan is",
"opts": [
"an angiotensin converting enzyme inhibitor.",
"a diuretic.",
"a beta blocker.",
"an angiotensin ii receptor blocker."
]
},
{
"n": 14,
"stem": "The diagnostic test of choice for pneumothorax is",
"opts": [
"X - ray of chest",
"CT of chest",
"Ultrasound of chest",
"Aspiration of the chest"
]
},
{
"n": 15,
"stem": "Massive hemoptysis is usually caused by",
"opts": [
"tuberculosis and asthma.",
"bronchiectasis and asthma.",
"tuberculosis and bronchiectasis.",
"chronic obstructive lung disease and pulmonary embolism."
]
},
{
"n": 16,
"stem": "The most common site of carcinoma stomach is",
"opts": [
"Body of stomach",
"Cardia and fundus",
"Pyloric region",
"Whole of stomach"
]
},
{
"n": 17,
"stem": "In Paracetamol poisoning,",
"opts": [
"N-acetylcysteine prevents development of hepatotoxicity.",
"N-acetylcysteine prevents development of encephalopathy.",
"N-acetylcysteine is of no use after 24 hours post ingestion.",
"The hepatic injury dose is less than 8 grams."
]
},
{
"n": 18,
"stem": "Patients with snake bites should",
"opts": [
"receive antivenom as soon as they reach emergency department.",
"receive antivenom when there is evidence of envenoming.",
"receive antivenom after identifying the snake.",
"receive antivenom as per body weight."
]
},
{
"n": 19,
"stem": "The most common cause of primary postpartum hemorrhage is:",
"opts": [
"Trauma of the birth canal",
"Blood coagulopathy",
"Multiple pregnancy",
"Atonic uterus"
]
},
{
"n": 20,
"stem": "All are true regarding false labour pain EXCEPT",
"opts": [
"There is pain and discomfort in the abdomen.",
"It is found more in primigravidae.",
"There is no dilatation of cervix.",
"The pain is intermittent."
]
},
{
"n": 21,
"stem": "Which one of the following is a feature of true labour pain?",
"opts": [
"Progressive effacement and continuous pain.",
"Progressive effacement and dilatation of the cervix.",
"There is an increased fetal movements.",
"Contraction with mild intensity."
]
},
{
"n": 22,
"stem": "Corticoid therapy is given to",
"opts": [
"all preterm labour.",
"delay the delivery.",
"all high-risk pregnancies for preterm labour.",
"preterm labour of less than 34 weeks."
]
},
{
"n": 23,
"stem": "Second stage of prolonged labour is defined as",
"opts": [
"non descend of the presenting part after 8cm dilatation of the cervix.",
"lasting more than 2 hours for primi and 1 hour for multigravida.",
"lasting more than 2 hours for both primi and multi gravida.",
"variable degrees of moulding but no caput formation."
]
},
{
"n": 24,
"stem": "Cord prolapse is most common in",
"opts": [
"breech presentation.",
"footling presentation.",
"premature labour.",
"transverse lie."
]
},
{
"n": 25,
"stem": "The most common causative organism of acute otitis media is",
"opts": [
"Streptococcus pneumonia and Hemophilus influenzae.",
"Group A streptococcus and Hemophilus influenza.",
"Staphylococcus and streptococcus pneumonia.",
"Streptococcus pneumonia and Group A streptococcus."
]
},
{
"n": 26,
"stem": "The best treatment of choice for Delirium tremens is",
"opts": [
"Intravenous Phenobarbitone",
"Oral Phenobarbitone",
"Benzodiazepines",
"Propafol"
]
},
{
"n": 27,
"stem": "Cerebral malaria is caused by",
"opts": [
"Plasmodium ovale",
"plasmodium malariae",
"Plasmodium falciparum",
"Plasmodium vivax"
]
},
{
"n": 28,
"stem": "Which one of the following vaccines are given at 14 weeks of age in Bhutan?",
"opts": [
"OPV, pentavalent 1 and IPV",
"OPV, pentavalent 2 and PCV",
"OPV, pentavalent 3 and IPV",
"OPV, pentavalent 1 and PCV"
]
},
{
"n": 29,
"stem": "Adverse Events Following Immunisation due to program errors EXCEPT",
"opts": [
"Non sterile injections",
"Reconstitution errors",
"Incorrect route",
"Vaccine product related reaction"
]
},
{
"n": 30,
"stem": "Thick purulent discharge in conjunctivitis is seen in",
"opts": [
"Viral conjunctivitis",
"Bacterial conjunctivitis",
"Allergic conjunctivitis",
"All of the above"
]
}
]"""

KEY = {
    2: ("b", "Magnesium sulphate is given in pre-eclampsia to prevent (and treat) eclamptic seizures."),
    4: ("a", "Vulval itching with red, swollen vagina and an odourless (curd-like) discharge suggests candidiasis."),
    5: ("a", "Molar pregnancy usually presents and is diagnosed in the first trimester (bleeding, uterus large for dates)."),
    9: ("c", "Pediculosis pubis (pubic lice) is spread mainly by sexual contact."),
    10: ("b", "The distal femur (around the knee) is the commonest site of osteosarcoma."),
    15: ("c", "Tuberculosis and bronchiectasis are the usual causes of massive haemoptysis."),
    16: ("c", "The pyloric (antral) region is the commonest site of gastric carcinoma."),
    17: ("a", "N-acetylcysteine replenishes glutathione and prevents liver damage, best within 8-10 hours (still useful later)."),
    18: ("b", "Antivenom is given only when there are signs of systemic or severe local envenoming (WHO)."),
    21: ("b", "True labour causes progressive effacement and dilatation of the cervix."),
    22: ("d", "Antenatal corticosteroids are given when preterm birth is expected before 34 weeks to mature the foetal lungs."),
    23: ("b", "Prolonged second stage (no epidural): more than 2 hours in a primigravida and 1 hour in a multigravida."),
    25: ("a", "Streptococcus pneumoniae and Haemophilus influenzae are the commonest causes of acute otitis media."),
    26: ("c", "Benzodiazepines (e.g. diazepam, lorazepam) are the treatment of choice for delirium tremens."),
    27: ("c", "Cerebral malaria is caused by Plasmodium falciparum."),
    28: ("c", "At 14 weeks the third doses are given: OPV3 and pentavalent 3, with IPV."),
    29: ("d", "Vaccine product-related reactions are not programme (immunisation) errors."),
    30: ("b", "Thick purulent discharge is typical of bacterial conjunctivitis."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "In chlorination of drinking water, the recommended minimum free residual chlorine at the end of one hour of contact is",
            ["0.1 mg/L", "0.5 mg/L", "2 mg/L", "5 mg/L"], "b",
            "A free residual chlorine of 0.5 mg/L after one hour of contact is the standard (Park)."),
    new_mcq(2, T, "Using a 75 g oral glucose tolerance test (WHO 2013), gestational diabetes is diagnosed if the fasting plasma glucose is at least",
            ["5.1 mmol/L (92 mg/dL)", "6.1 mmol/L (110 mg/dL)", "7.8 mmol/L (140 mg/dL)", "11.1 mmol/L (200 mg/dL)"], "a",
            "WHO 2013: GDM if fasting ≥5.1 mmol/L, 1-hour ≥10.0 or 2-hour ≥8.5 mmol/L."),
    new_mcq(3, T, "A man has fractures of the left lower ribs after a fall and is hypotensive. Which organ is most likely to be injured?",
            ["Liver", "Spleen", "Pancreas", "Stomach"], "b",
            "Left lower rib fractures are associated with splenic injury (right lower ribs with liver injury)."),
    new_mcq(4, T, "Mpox (monkeypox) virus belongs to which genus?",
            ["Orthopoxvirus", "Parapoxvirus", "Varicellovirus", "Molluscipoxvirus"], "a",
            "Mpox virus is an orthopoxvirus, like the smallpox (variola) virus."),
    new_mcq(5, T, "Subacute sclerosing panencephalitis (SSPE) is a late complication of",
            ["mumps", "measles", "rubella", "chickenpox"], "b",
            "SSPE is a rare, fatal degenerative brain disease appearing years after measles infection."),
    new_mcq(6, T, "A trauma patient has severe breathlessness, hypotension, distended neck veins, absent breath sounds on one side and a deviated trachea. What is the immediate treatment?",
            ["Chest X-ray before any procedure", "Needle decompression of the affected side", "Pericardiocentesis", "Intravenous antibiotics"], "b",
            "Tension pneumothorax is a clinical diagnosis: decompress immediately with a needle, then insert a chest drain."),
    new_mcq(7, T, "The first stage of labour ends with",
            ["rupture of the membranes", "full dilatation of the cervix", "delivery of the baby", "delivery of the placenta"], "b",
            "The first stage lasts from the onset of true labour to full (10 cm) cervical dilatation."),
    new_mcq(8, T, "Umbilical cord prolapse is diagnosed with a live foetus. What is the immediate management?",
            ["Push the cord back into the uterus and wait", "Start oxytocin to speed up labour", "Lift the presenting part off the cord (knee-chest position) and arrange urgent delivery", "Rupture the membranes"], "c",
            "Relieve cord compression by elevating the presenting part (knee-chest or Trendelenburg, bladder filling) and deliver urgently."),
    saq(1, T, """A 9-month-old child was brought for immunisation. The record shows that the child has received the vaccines up to date.
a) Name the vaccines the child had received at his age. (2 marks)
b) What vaccine should the child receive today? (1 mark)
c) Define immunisation. (1 mark)
d) When should the child receive human papillomavirus (HPV) vaccine? (1 mark)""",
        [("a) Birth: BCG, hepatitis B birth dose, OPV-0; 6, 10 and 14 weeks: OPV 1-3 and pentavalent 1-3 (DPT-HepB-Hib), IPV (14 weeks) and PCV doses as per the national schedule", 2),
         ("b) Measles-rubella (MR) first dose at 9 months (plus any vaccine the current schedule gives at 9 months, e.g. PCV booster)", 1),
         ("c) Making a person immune/ resistant to an infectious disease, usually by giving a vaccine (active) or antibodies (passive)", 1),
         ("d) At about 12 years of age (school-based, class 6/ adolescent programme); not at 9 months", 1)],
        """a) By 9 months, following the national (WHO-EPI based) schedule: at birth - BCG, hepatitis B birth dose (within 24 hours) and OPV-0; at 6, 10 and 14 weeks - OPV 1, 2, 3 and pentavalent 1, 2, 3 (diphtheria, pertussis, tetanus, hepatitis B and Haemophilus influenzae type b); IPV at 14 weeks; and pneumococcal conjugate vaccine (PCV) doses at the ages set in the current schedule.
b) The first dose of measles-rubella (MR) vaccine at 9 months (subcutaneous, right upper arm), together with any other vaccine the current schedule gives at 9 months (such as a PCV booster dose).
c) Immunisation is the process by which a person is made immune or resistant to an infectious disease, usually by giving a vaccine that stimulates the body's own immune system (active immunisation); giving ready-made antibodies is passive immunisation.
d) HPV vaccine is not given in infancy; it is given at about 12 years of age through the school-based adolescent programme (originally girls; boys were later included), before exposure to the virus."""),
    saq(2, T, """A 35-year-old man presented with a history of fever and rash, generalised headache and myalgia. There was an eschar at the site of an unknown bite.
a) What is the most probable diagnosis? (1 mark)
b) What is the causative organism? (1 mark)
c) What is the treatment? (1 mark)
d) Name the complications of this disease if untreated. (2 marks)""",
        [("a) Scrub typhus", 1), ("b) Orientia tsutsugamushi (transmitted by the bite of trombiculid mite larvae - chiggers)", 1),
         ("c) Doxycycline 100 mg twice daily for 7 days (azithromycin in pregnancy/ young children; chloramphenicol or rifampicin alternatives)", 1),
         ("d) Any four: pneumonitis/ ARDS, myocarditis, meningoencephalitis, acute kidney injury, hepatitis/ jaundice, septic shock/ multi-organ failure, DIC/ bleeding, death", 2)],
        """a) Scrub typhus (the eschar with fever, rash, headache and myalgia is typical).
b) Orientia tsutsugamushi, an intracellular bacterium transmitted by the bite of larval trombiculid mites (chiggers) found in scrub vegetation.
c) Doxycycline 100 mg orally twice daily for 7 days (fever usually settles within 48 hours); azithromycin is used in pregnancy and young children; chloramphenicol or rifampicin are alternatives. Supportive care with fluids and antipyretics.
d) Untreated, it can cause interstitial pneumonitis and acute respiratory distress syndrome, myocarditis, meningoencephalitis, acute kidney injury, hepatitis with jaundice, thrombocytopenia and DIC with bleeding, septic shock and multi-organ failure, and death."""),
    saq(3, T, """A 25-year-old primigravida was brought to the emergency room with a retained placenta. On examination the vital signs were stable, with minimal vaginal bleeding.
a) Define retained placenta. (1 mark)
b) Name the types of retained placenta. (2 marks)
c) How will you manage this patient? (2 marks)""",
        [("a) Placenta not delivered within 30 minutes of the birth of the baby with active management of the third stage (60 minutes with physiological management)", 1),
         ("b) Placenta adherens (atonic/ failure of contraction), trapped/ incarcerated placenta (separated but held by a closed cervix), morbidly adherent placenta (accreta, increta, percreta); partially separated", 2),
         ("c) IV line, group and cross-match, Hb; empty the bladder; oxytocin 10 IU (if not given) and controlled cord traction; if this fails - manual removal under anaesthesia with antibiotics and uterotonics after; laparotomy/ hysterectomy if accreta; watch for PPH", 2)],
        """a) Retained placenta is failure of the placenta to be delivered within 30 minutes of the birth of the baby when the third stage is actively managed (within 60 minutes with physiological/expectant management).
b) Types: (1) placenta adherens - the placenta remains attached because the uterus fails to contract behind it; (2) trapped (incarcerated) placenta - the placenta has separated but is held behind a closed cervix or constriction ring; (3) morbidly adherent placenta - placenta accreta, increta or percreta, with abnormal invasion into the myometrium; a partially separated placenta (which bleeds) is also described.
c) Because she is stable with little bleeding: call for help, insert an IV line, send blood for haemoglobin and grouping/cross-match; empty the bladder (catheter); give oxytocin 10 IU IM/IV if not already given and attempt controlled cord traction with the uterus contracted. If the placenta is still not delivered, perform manual removal of the placenta in theatre under anaesthesia (spinal or general) with a single dose of prophylactic antibiotic, then give uterotonics (oxytocin infusion) and check the placenta for completeness. If there is no plane of cleavage (accreta), avoid forceful removal and prepare for laparotomy/hysterectomy. Monitor closely for postpartum haemorrhage and shock."""),
    saq(4, T, """A 41-year-old woman presented to the OPD with tiredness, cold intolerance and weight gain for 2 months. On examination there was swelling (oedema) of the legs and cold clammy skin. The pulse rate was 60/minute.
a) What is the most probable diagnosis? (1 mark)
b) Mention three other symptoms you would ask the patient about. (3 marks)
c) What specific test would you order? (1 mark)""",
        [("a) Hypothyroidism (primary, e.g. Hashimoto's thyroiditis)", 1),
         ("b) Any three: constipation, dry skin/ hair loss, hoarseness of voice, menstrual irregularity (menorrhagia), slowed thinking/ poor memory/ depression, muscle cramps/ aches, neck swelling (goitre), puffy face, hearing loss", 3),
         ("c) Thyroid function test: serum TSH (with free T4)", 1)],
        """a) Hypothyroidism (most likely primary hypothyroidism, e.g. Hashimoto's thyroiditis): tiredness, cold intolerance, weight gain, oedema, cold skin and bradycardia.
b) Constipation; dry, coarse skin and hair loss; hoarseness of voice; menstrual irregularities (often heavy periods); slowed thinking, poor memory and depression; muscle aches and cramps; swelling in the neck (goitre); puffiness of the face and eyelids; decreased hearing.
c) Serum TSH, the most useful single test (raised in primary hypothyroidism), with free T4 (low). Anti-TPO antibodies help confirm autoimmune thyroiditis."""),
]
C1 = """Case I: Weight loss, thirst and polyuria in a man with hypertension
A 35-year-old man came to the OPD with loss of weight over the past 3 months. He had increased thirst and frequency of urine. He eats more than 3 meals a day but still feels hungry. He is a known hypertensive on treatment. On examination his blood pressure was 150/100 mmHg. There were no leg ulcers."""
C2 = """Case II: Persistent cough and poor weight gain in a child
A 4-year-old boy presented to the paediatric OPD with persistent cough and poor weight gain for 1 month. The child had mild fever, no appetite and was not as active as his classmates. Two courses of antibiotics have not cured his symptoms. On examination there were a few matted, non-tender cervical lymph nodes. His body weight was 12 kg."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("mbbs2022", 1, T, C1, items=[
    it("1. What other symptoms of the disease would you ask about?", 2,
       [("Any four: tiredness/ weakness, blurred vision, recurrent infections (skin boils, UTI, genital thrush), slow wound healing, numbness/ tingling of feet, nocturia, erectile dysfunction, itching", 2)],
       "Tiredness and weakness; blurred vision; recurrent infections (skin boils, urinary tract infection, genital itching or thrush); slow healing of cuts and wounds; numbness, tingling or burning of the feet; nocturia; erectile dysfunction; abdominal pain or vomiting (ketosis)."),
    it("2. What could be the diagnosis?", 2,
       [("Diabetes mellitus (most likely type 2) with hypertension - symptomatic hyperglycaemia (polyuria, polydipsia, polyphagia, weight loss)", 2)],
       "Diabetes mellitus, most likely type 2, in a known hypertensive - the classic osmotic symptoms of polyuria, polydipsia and polyphagia with weight loss indicate symptomatic hyperglycaemia (type 1 or latent autoimmune diabetes should be considered if he is lean or ketotic)."),
    it("3. How will you confirm the diagnosis, and what investigations would you order?", 5,
       [("Diagnosis (WHO/ ADA): fasting plasma glucose ≥126 mg/dL (7.0 mmol/L), 2-h OGTT ≥200 mg/dL (11.1), HbA1c ≥6.5%, or random glucose ≥200 mg/dL with symptoms; repeat if no symptoms", 3),
        ("Other tests: urine glucose/ ketones, urine albumin-creatinine ratio, serum creatinine/ eGFR and electrolytes, lipid profile, ECG, fundoscopy, LFT, CBC", 2)],
       "Confirm by plasma glucose: fasting plasma glucose of 126 mg/dL (7.0 mmol/L) or more, 2-hour plasma glucose of 200 mg/dL (11.1 mmol/L) or more in a 75 g OGTT, HbA1c of 6.5% or more, or a random plasma glucose of 200 mg/dL or more with classic symptoms (in a person without symptoms, an abnormal result is repeated). Further investigations: urine for glucose and ketones; urine albumin-creatinine ratio (nephropathy); serum creatinine, eGFR and electrolytes; fasting lipid profile; ECG; fundoscopy (retinopathy); liver function tests and complete blood count; baseline foot examination."),
    it("4. Mention two causes of this disease.", 2,
       [("Any two: insulin resistance with relative insulin deficiency (type 2); autoimmune destruction of beta cells (type 1); pancreatic disease (pancreatitis, pancreatectomy); drugs (steroids, thiazides); endocrine (Cushing's, acromegaly)", 2)],
       "1. Insulin resistance with progressive beta-cell failure (relative insulin deficiency) - type 2 diabetes. 2. Autoimmune destruction of pancreatic beta cells (absolute insulin deficiency) - type 1 diabetes. Others: diseases of the pancreas (chronic pancreatitis, pancreatectomy, cystic fibrosis), drugs (corticosteroids, high-dose thiazides) and endocrine disorders (Cushing's syndrome, acromegaly)."),
    it("5. State two risk factors for the disease.", 2,
       [("Any two: obesity/ central obesity, family history, physical inactivity, unhealthy diet, age > 35-40, hypertension/ dyslipidaemia, previous GDM, smoking/ alcohol", 2)],
       "Overweight/obesity (especially central obesity) and physical inactivity; also a family history of diabetes, an unhealthy diet high in refined carbohydrates and sugar, increasing age, hypertension and dyslipidaemia, previous gestational diabetes, and smoking or harmful alcohol use."),
    it("6. What are the clinical features of diabetic retinopathy?", 4,
       [("Often no symptoms early; later blurred vision, floaters, sudden loss of vision", 1), ("Non-proliferative: microaneurysms, dot-blot haemorrhages, hard exudates, cotton-wool spots, venous beading, IRMA", 1.5),
        ("Proliferative: new vessels (disc/ elsewhere), vitreous haemorrhage, tractional retinal detachment; maculopathy - macular oedema", 1.5)],
       "Symptoms: usually none in the early stages (hence annual screening); later blurred or fluctuating vision, floaters and sudden painless loss of vision. Signs on fundoscopy: non-proliferative retinopathy - microaneurysms, dot and blot haemorrhages, hard exudates, cotton-wool spots, venous beading and intraretinal microvascular abnormalities; proliferative retinopathy - new vessels on the disc or elsewhere, pre-retinal or vitreous haemorrhage, fibrosis and tractional retinal detachment; maculopathy - macular oedema and exudates near the fovea (the commonest cause of visual loss)."),
    it("7. Mention the risk factors for this disease during pregnancy (gestational diabetes).", 5,
       [("BMI > 30 kg/m²/ obesity; previous gestational diabetes", 1), ("Previous macrosomic baby (≥4-4.5 kg)", 1), ("Family history of diabetes (first-degree relative)", 1),
        ("High-risk ethnicity (South Asian), maternal age > 25-35 years", 1), ("PCOS, previous unexplained stillbirth/ congenital anomaly, polyhydramnios, glycosuria", 1)],
       "Risk factors for diabetes in pregnancy (gestational diabetes): obesity (BMI above 30 kg/m²); gestational diabetes in a previous pregnancy; a previous baby weighing 4-4.5 kg or more; diabetes in a first-degree relative; high-prevalence ethnic origin (South Asian); older maternal age (over 25-35 years); polycystic ovary syndrome; previous unexplained stillbirth or baby with a congenital anomaly; polyhydramnios or glycosuria in the current pregnancy."),
    it("8. Classify the drugs used to treat this disease, with examples.", 10,
       [("Insulins: rapid-acting (lispro, aspart), short-acting (regular/ soluble), intermediate (NPH/ isophane), long-acting (glargine, detemir), premixed (30/70)", 3),
        ("Insulin secretagogues: sulfonylureas (glibenclamide, gliclazide, glimepiride); meglitinides (repaglinide)", 2),
        ("Insulin sensitisers: biguanides (metformin); thiazolidinediones (pioglitazone)", 2),
        ("Incretin-based: DPP-4 inhibitors (sitagliptin, vildagliptin), GLP-1 receptor agonists (liraglutide, semaglutide)", 2),
        ("SGLT2 inhibitors (empagliflozin, dapagliflozin); alpha-glucosidase inhibitors (acarbose)", 1)],
       """1. Insulins - rapid-acting (lispro, aspart), short-acting (regular/soluble insulin), intermediate-acting (NPH/isophane), long-acting (glargine, detemir, degludec) and premixed (30/70).
2. Oral and other non-insulin drugs:
(i) Biguanides - metformin (reduces hepatic glucose output; first line).
(ii) Sulfonylureas - glibenclamide, gliclazide, glimepiride (increase insulin secretion).
(iii) Meglitinides - repaglinide, nateglinide (short-acting secretagogues).
(iv) Thiazolidinediones - pioglitazone (insulin sensitisers).
(v) DPP-4 inhibitors - sitagliptin, vildagliptin, linagliptin.
(vi) GLP-1 receptor agonists (injectable) - liraglutide, dulaglutide, semaglutide.
(vii) SGLT2 inhibitors - empagliflozin, dapagliflozin (increase urinary glucose loss).
(viii) Alpha-glucosidase inhibitors - acarbose (slow carbohydrate absorption)."""),
    it("9. Name the emergency conditions that can occur with this disease.", 6,
       [("Diabetic ketoacidosis (DKA)", 2), ("Hyperosmolar hyperglycaemic state (HHS)", 2), ("Hypoglycaemia (from insulin/ sulfonylureas)", 1),
        ("Others: lactic acidosis (metformin), acute MI (silent)/ stroke, severe infections/ sepsis, diabetic foot sepsis", 1)],
       "Diabetic ketoacidosis (hyperglycaemia, ketosis and metabolic acidosis); hyperosmolar hyperglycaemic state (very high glucose and dehydration without significant ketosis, mainly in type 2); hypoglycaemia caused by insulin or sulfonylureas; lactic acidosis (rare, with metformin in renal failure); and acute vascular events (often silent myocardial infarction, stroke) and severe infections such as sepsis or diabetic foot infection."),
    it("10. Which antihypertensive drug should not be used for this patient?", 2,
       [("Beta-blockers (especially non-selective, e.g. propranolol, atenolol) - mask hypoglycaemia and worsen glucose control; high-dose thiazide diuretics also worsen glycaemia (prefer ACE inhibitor/ ARB)", 2)],
       "Avoid beta-blockers (e.g. propranolol, atenolol) as a first choice - they mask the warning symptoms of hypoglycaemia, delay recovery from it and worsen glucose tolerance; high-dose thiazide diuretics also raise blood glucose and lipids. An ACE inhibitor (e.g. enalapril) or ARB (e.g. losartan), which also protect the kidneys, is preferred, with a calcium channel blocker (amlodipine) if needed."),
    it("11. How would you manage this patient?", 10,
       [("Education and lifestyle: diabetic diet (low sugar/ refined carbs, high fibre, portion control), exercise 150 min/week, weight control, stop smoking/ alcohol, self-monitoring", 3),
        ("Glucose lowering: metformin first line (titrate), add other agents; insulin if very high glucose/ ketosis/ marked weight loss; targets HbA1c < 7%", 3),
        ("BP control to < 130/80 with ACE inhibitor/ ARB (± CCB); statin; aspirin if established CVD", 2),
        ("Complication screening (eyes, kidneys, feet, ECG) and regular follow-up; treat infections, vaccinations, sick-day rules, hypoglycaemia education", 2)],
       "Educate the patient about diabetes, its complications and self-care. Lifestyle: a diabetic diet (regular meals, less sugar and refined carbohydrate, more fibre, vegetables and pulses, smaller rice portions, less salt and fat), at least 150 minutes of moderate exercise a week, weight control, stopping smoking and limiting alcohol. Glucose control: metformin as first line (500 mg once or twice daily, increased gradually), adding a sulfonylurea or other agent if targets are not met; because he is symptomatic with weight loss, start insulin if glucose is very high (e.g. HbA1c above 10%) or ketones are present. Targets: HbA1c below 7%, fasting glucose 80-130 mg/dL. Blood pressure: aim for below 130/80 mmHg using an ACE inhibitor or ARB (add amlodipine if needed) and review his current drug. Cardiovascular protection: statin; aspirin only if he has established cardiovascular disease. Screening for complications at diagnosis and yearly: fundoscopy, urine albumin and creatinine, foot examination, ECG and lipids. Teach self-monitoring of glucose, recognition and treatment of hypoglycaemia and sick-day rules; give influenza and pneumococcal vaccines; review every 3 months with HbA1c."),
])
Q += case("mbbs2022", 2, T, C2, items=[
    it("1. What is the most probable diagnosis?", 2,
       [("Tuberculosis in a child: pulmonary TB with cervical TB lymphadenitis (presumptive TB)", 2)],
       "Presumptive childhood tuberculosis - pulmonary TB with tuberculous cervical lymphadenitis (persistent cough over 2 weeks not responding to antibiotics, fever, poor appetite, failure to gain weight, reduced activity and matted non-tender cervical lymph nodes)."),
    it("2. How would you proceed to confirm the diagnosis, and what investigations would you order?", 10,
       [("History: contact with an adult with TB (household), symptoms, BCG status, HIV risk; examination and growth/ weight chart (weight for age)", 2),
        ("Bacteriological confirmation: induced sputum or gastric aspirate (2 samples)/ stool for Xpert MTB/RIF (Ultra), smear microscopy and culture/ drug susceptibility", 3),
        ("Lymph node fine-needle aspiration/ biopsy: Xpert, AFB smear, cytology/ histology (caseating granuloma)", 2),
        ("Tuberculin skin test (Mantoux; ≥10 mm, ≥5 mm if malnourished/ HIV) or IGRA; chest X-ray", 2),
        ("HIV test, CBC/ ESR; if bacteriologically negative - clinical diagnosis using the national algorithm", 1)],
       "History: ask about contact with an adult with TB or chronic cough (household source case), duration of symptoms, night sweats, BCG vaccination and HIV risk; examine fully and plot the weight on a growth chart (failure to thrive). Bacteriological confirmation: collect specimens - induced sputum or gastric aspirate on two consecutive mornings (or nasopharyngeal aspirate, stool in young children) - for a rapid molecular test (Xpert MTB/RIF or Ultra, which also detects rifampicin resistance), smear microscopy for acid-fast bacilli and culture with drug susceptibility testing. Fine-needle aspiration (or excision biopsy) of a cervical lymph node for Xpert, AFB smear and cytology/histology (caseating granulomas). Tuberculin skin test (Mantoux: induration of 10 mm or more, or 5 mm or more if malnourished or HIV-positive) or an interferon-gamma release assay as evidence of infection. Chest X-ray (postero-anterior, with lateral if possible). Also HIV testing, complete blood count and ESR. If tests are negative but clinical, contact and X-ray features fit, diagnose clinically using the national paediatric TB algorithm and start treatment."),
    it("3. Who else should be screened for the disease?", 3,
       [("Household and close contacts: parents, siblings, grandparents, caregivers - especially look for the adult source case (reverse contact tracing)", 2),
        ("Other close contacts: day-care/ school classmates and teachers; contacts under 5 years and with HIV get TB preventive treatment if TB excluded", 1)],
       "All household and close contacts - parents, grandparents, siblings and other caregivers - with active search for the infectious adult source case (reverse contact tracing), since young children are usually infected by an adult at home. Close contacts in day-care or school (classmates and teachers) may also be screened. Contacts with symptoms are investigated; children under 5 and people with HIV in whom active TB is excluded should receive TB preventive treatment."),
    it("4. What vaccine is used to prevent this disease, and what is its route of administration?", 3,
       [("BCG (Bacillus Calmette-Guérin), live attenuated, given at birth", 1.5), ("Intradermal, left upper arm (deltoid insertion), 0.05 mL in infants (0.1 mL older)", 1.5)],
       "BCG (Bacillus Calmette-Guérin) vaccine, a live attenuated strain of Mycobacterium bovis, given at birth or as early as possible. Route: intradermal injection over the insertion of the left deltoid (upper arm), 0.05 mL for infants under 1 year (0.1 mL for older children); it leaves a small scar."),
    it("5. Which forms of the disease does the vaccine protect against?", 4,
       [("Severe forms in young children: tuberculous meningitis", 2), ("Miliary (disseminated) TB; limited/ variable protection against adult pulmonary TB and infection", 2)],
       "BCG mainly protects infants and young children against the severe, life-threatening forms of TB - tuberculous meningitis and miliary (disseminated) tuberculosis. Its protection against pulmonary TB in adolescents and adults, and against infection itself, is limited and variable, so it does not stop transmission."),
    it("6. What would be the chest X-ray findings in this disease?", 8,
       [("Hilar and/ or mediastinal (paratracheal) lymphadenopathy - commonest in children", 2), ("Primary (Ghon) complex: parenchymal focus with enlarged hilar nodes", 1),
        ("Airway compression by nodes: segmental/ lobar collapse or hyperinflation; consolidation", 2), ("Miliary pattern (fine nodules), pleural effusion", 2),
        ("Cavities/ upper-lobe infiltrates in older children/ adolescents; calcification; X-ray may be normal", 1)],
       "In children the typical finding is enlargement of hilar and/or mediastinal (paratracheal) lymph nodes, often with a primary (Ghon) complex - a small parenchymal focus with enlarged hilar nodes. Enlarged nodes may compress the airways causing segmental or lobar collapse or obstructive hyperinflation; there may be persistent consolidation or bronchopneumonic patches not clearing with antibiotics. Other findings: miliary pattern (diffuse fine nodules of similar size), pleural effusion, and in older children and adolescents adult-type disease with upper-lobe infiltrates and cavities. Healed lesions may calcify. A normal X-ray does not exclude TB."),
    it("7. Describe the treatment regimen of the disease, including the doses and side effects of the drugs used in Bhutan.", 10,
       [("Regimen (national guideline, WHO-based): intensive phase 2 months HRZ (+E in extensive disease), continuation 4 months HR (2HRZ(E)/4HR); non-severe disease may be shortened to 4 months (2HRZ(E)/2HR) per WHO 2022", 3),
        ("Doses/kg: isoniazid 10 (7-15) mg/kg, rifampicin 15 (10-20) mg/kg, pyrazinamide 35 (30-40) mg/kg, ethambutol 20 (15-25) mg/kg; child dispersible FDC by weight band (12 kg: 3 tablets RHZ 75/50/150, then RH 75/50); daily, pyridoxine", 3),
        ("Side effects: isoniazid - peripheral neuropathy, hepatitis; rifampicin - orange urine/ tears, hepatitis, flu-like, drug interactions; pyrazinamide - hepatitis, joint pains (hyperuricaemia); ethambutol - optic neuritis (visual acuity/ colour vision)", 4)],
       """Treatment follows the national TB guideline (based on WHO) with daily child-friendly dispersible fixed-dose combinations (FDCs) given by weight band.
Regimen: intensive phase of 2 months with isoniazid (H), rifampicin (R) and pyrazinamide (Z), adding ethambutol (E) in extensive disease or where HIV or isoniazid resistance is common; continuation phase of 4 months with H and R - 2HRZ(E)/4HR. (WHO 2022 allows a 4-month regimen, 2HRZ(E)/2HR, for non-severe TB in children aged 3 months to 16 years; peripheral lymph node TB counts as non-severe.)
Doses: isoniazid 10 mg/kg (7-15), rifampicin 15 mg/kg (10-20), pyrazinamide 35 mg/kg (30-40), ethambutol 20 mg/kg (15-25). For this 12 kg child (12-15.9 kg band): 3 tablets of RHZ 75/50/150 mg daily (plus ethambutol 100 mg x 3 if used) for 2 months, then 3 tablets of RH 75/50 mg daily; pyridoxine if malnourished. Doses are adjusted as the child gains weight.
Side effects: isoniazid - peripheral neuropathy (prevented by pyridoxine), hepatitis, rash; rifampicin - orange-red urine, tears and sweat, hepatitis, flu-like illness, thrombocytopenia, many drug interactions; pyrazinamide - hepatitis, joint pains (raised uric acid), rash; ethambutol - optic neuritis (reduced visual acuity and red-green colour vision). Jaundice, persistent vomiting or visual problems need urgent review."""),
    it("8. How would you manage adherence to treatment in this child?", 10,
       [("Counsel and educate parents/ caregivers on TB, duration, importance of every dose, side effects; involve family; treatment supporter", 3),
        ("Directly observed treatment (DOT) by health worker or trained caregiver/ community supporter; treatment card; video-observed where available", 2),
        ("Child-friendly dispersible FDCs, correct weight-band dosing, give with food/ routine; manage side effects promptly", 2),
        ("Monthly follow-up (weight, dose adjustment, symptoms), missed-dose tracing within 1-2 days, reminders; nutritional support, free drugs/ transport support, address stigma, school support; record and report outcome", 3)],
       "Counsel the parents and caregivers at the start and at every visit: what TB is, that it is curable, the duration of treatment, the importance of giving every dose even when the child feels better, how to give the drugs and which side effects to report; identify a responsible treatment supporter. Use directly observed treatment - by a health worker, or by a trained family member/community volunteer with regular supervision (video-observed therapy where available) - and keep a treatment card. Use child-friendly dispersible FDC tablets dissolved in a little water, at the correct weight-band dose, given at the same time each day with routine activities. Follow up at least monthly: weigh the child, adjust the dose, check symptoms, side effects and pill counts; treat side effects promptly so they do not cause stopping. Trace missed doses quickly (contact the family within 1-2 days) and use phone reminders. Give nutritional support and counselling, ensure free drugs and help with travel costs, reduce stigma and involve the school so the child can continue attending once non-infectious. Screen and treat the family's source case. Record treatment and report the outcome (cured/treatment completed)."),
])
PATTERN = STANDARD
