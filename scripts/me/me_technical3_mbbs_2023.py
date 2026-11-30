"""ME Technical Paper III (Subject Specialisation Paper), MBBS, BCSE 2023 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2025 MBBS paper (the latest), so it is ADDED to the pattern.
Repeat (already in the bank; recorded as a 2023 appearance): MCQ 11 (scrub typhus).
Fixed: short answer 3 parts were printed 1 + 3 + 2 = 6 marks -
part b) re-marked to 2 so the question is 5 like the others. Case I's twelve small questions are grouped into five
parts (marks unchanged).
Replaced by new MCQs (marked new): 3 (VSD signs - two options defensible), 5 (metformin - 'all of the above' also defensible).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, MBBS): BCSE 2023, batch 1"
GROUP_TAG = "mbbs2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "mbbs-medicine"
ADDS_TO_PAPER = True  # 2025 is the latest MBBS paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, MBBS", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "MBBS"

MCQ = r"""[
{
"n": 1,
"stem": "Angina is characterized by heavy or crushing central chest pain, which is",
"opts": [
"Aggravated by rest.",
"Relieved by rest.",
"Relieved by betablockers.",
"No change by rest."
]
},
{
"n": 2,
"stem": "Losartan belongs to",
"opts": [
"Angiotensin Converting Enzyme Inhibitor group",
"Angiotensin II Receptor Blocker group",
"Beta blocker group",
"Calcium channel blocker group"
]
},
{
"n": 3,
"stem": "In ventricular septal defect, following are the features EXCEPT",
"opts": [
"Pansystolic murmur",
"Laterally displaced apex beat",
"Palpable thrill in the pulmonary area",
"Right ventricular heave"
]
},
{
"n": 4,
"stem": "Primary hypothyroidism is diagnosed by",
"opts": [
"Decreased TSH and low free T4",
"Increased TSH and low free T3",
"Decreased TSH and high free T3",
"Increased TSH and low free T4"
]
},
{
"n": 5,
"stem": "Metformin used in the treatment of diabetes, augments Insulin action by",
"opts": [
"Increasing glucose uptake in muscles.",
"Decreasing hepatic gluconeogenesis.",
"Increasing metabolism in the muscles.",
"All of the above."
]
},
{
"n": 6,
"stem": "In Bhutan, birth dose of hepatitis B vaccine is given",
"opts": [
"Within 48 hours",
"Within 24 hours",
"Within one week",
"After 48 hours"
]
},
{
"n": 7,
"stem": "The loading dose of Magnesium Sulphate for eclampsia management is",
"opts": [
"4gm IV and 10 gm IM",
"4gm IV and 5 gm IM",
"10gm IV and 4gm IM",
"10gm IV and 8gm IM"
]
},
{
"n": 8,
"stem": "Magnesium Sulphate toxicity is manifested by",
"opts": [
"decreased urine output, absent knee reflex and increased respiratory rate.",
"decreased urine output, absent knee reflex and decreased respiratory rate",
"decreased urine output, brisk knee reflex and increased respiratory rate",
"decreased urine output, brisk knee reflex and diminished respiratory rate"
]
},
{
"n": 9,
"stem": "Following is NOT a major criterion of modified Jones criteria for rheumatic fever diagnosis",
"opts": [
"Polyarthritis",
"Chorea",
"Fever",
"Carditis"
]
},
{
"n": 10,
"stem": "Neonatal jaundice is physiological if",
"opts": [
"it occurs on the first day of life.",
"it lasts longer than 14 days.",
"jaundice present at palms and soles.",
"none of the above are present."
]
},
{
"n": 11,
"stem": "The drug of choice for treatment of Scrub typhus is",
"opts": [
"Doxycycline 100mg bd",
"Doxycycline 200 mg bd",
"Tetracycline 500mg bd",
"Tetracycline 500mg bd"
]
},
{
"n": 12,
"stem": "Extreme scar tissue overgrowth is termed as",
"opts": [
"Hypertrophy",
"Contracture",
"Keloid",
"Stretching"
]
},
{
"n": 13,
"stem": "Dinner fork deformity is seen in",
"opts": [
"Monteggia fracture",
"Colles’ fracture",
"Fracture of radius",
"Fracture of ulna"
]
},
{
"n": 14,
"stem": "Triple therapy for eradication of H.pylori contains",
"opts": [
"two antibiotics and one proton pump inhibitor.",
"one antibiotic and two proton pump inhibitors.",
"one antibiotic, one proton pump inhibitor and one H2 blocker.",
"two antibiotics and one H2 blocker."
]
},
{
"n": 15,
"stem": "Patients with Parkinson disease present with",
"opts": [
"Resting tremor, rigidity and macrographia.",
"Essential tremor, cogwheel rigidity and micrographia.",
"Resting tremor, cogwheel rigidity and micrographia.",
"Narrow shuffling gait, paucity of facial expression and macrographia."
]
},
{
"n": 16,
"stem": "The murmur present in mitral stenosis is",
"opts": [
"Pansystolic",
"Mid diastolic",
"Ejection systolic",
"Early systolic"
]
},
{
"n": 17,
"stem": "Macrovascular complication of diabetes is",
"opts": [
"Ischemic heart disease",
"Retinopathy",
"Nephropathy",
"Coagulopathy"
]
},
{
"n": 18,
"stem": "The first stage in bone healing is",
"opts": [
"Stage of granulation tissue",
"Stage of hematoma",
"Stage of callus",
"Stage of remodelling"
]
},
{
"n": 19,
"stem": "Gonorrhoea which is caused by Neisseria gonorrhoea, appears in smear as",
"opts": [
"Intracellular gram-negative diplococcus.",
"Extracellular Gram-negative diplococcus.",
"Extracellular Gram-positive diplococcus.",
"Intracellular Gram-positive diplococcus."
]
},
{
"n": 20,
"stem": "Complication of gastric ulcer is",
"opts": [
"Gastrointestinal bleeding",
"Perforation",
"Pyloric stenosis",
"All of the above"
]
},
{
"n": 21,
"stem": "Atypical pneumonia is caused by",
"opts": [
"Pseudomonas species",
"Hemophilus influenza",
"Mycoplasma",
"Cryptococci"
]
},
{
"n": 22,
"stem": "Most important dose dependent side effect of INH is",
"opts": [
"Arthralgia",
"Colour blindness",
"Ototoxicity",
"Peripheral Neuropathy"
]
},
{
"n": 23,
"stem": "The most common site for intussusception is at",
"opts": [
"Ileoileal area",
"Ileal-caecal junction",
"Colocolic area",
"Colorectal junction"
]
},
{
"n": 24,
"stem": "In early pregnancy ultrasound scan is done for",
"opts": [
"estimation of gestational age and foetal anomaly.",
"estimation of gestational age and foetal viability.",
"estimation of expected date of delivery and liquor volume.",
"estimation of expected date of delivery and foetal presentation"
]
},
{
"n": 25,
"stem": "The commonest cause of postpartum hemorrhage is",
"opts": [
"Trauma of the genital tract",
"Retained products of conception",
"Atonic uterus",
"Coagulopathies."
]
},
{
"n": 26,
"stem": "Which one of the following vaccines is a live vaccine?",
"opts": [
"Tetanus diphtheria (Td)",
"BCG",
"IPV",
"Hepatitis B"
]
},
{
"n": 27,
"stem": "Zero dose of Oral Polio Vaccine (OPV) is given",
"opts": [
"At 6 weeks of age",
"Between birth and 6 weeks",
"Between birth and 2 weeks",
"After 9 months of age"
]
},
{
"n": 28,
"stem": "AEFI stands for",
"opts": [
"Adverse Effects Following Immunization",
"Adverse Events Following Immunization",
"Adverse Effects Following Injection",
"Adverse Events Following Injection"
]
},
{
"n": 29,
"stem": "Maternal Mortality ratio is defined as the",
"opts": [
"number of maternal deaths per 1000 delivery.",
"number of maternal deaths per 1000 live births.",
"number of maternal deaths per 100,000 live births.",
"number of maternal deaths per 100,000 pregnancies."
]
},
{
"n": 30,
"stem": "Open Vial policy or multi dose vial policy is NOT applicable to",
"opts": [
"OPV",
"BCG vaccine",
"Td vaccine",
"Hepatitis B vaccine."
]
}
]"""
FIX = {}
KEY = {
    1: ("b", "Stable angina is brought on by exertion and relieved by rest (or nitrates)."), 2: ("b", "Losartan is an angiotensin II receptor blocker."),
    4: ("d", "Primary hypothyroidism: high TSH, low free T4."), 6: ("b", "Hepatitis B birth dose within 24 hours."),
    7: ("a", "Pritchard regimen: 4 g IV plus 10 g IM (5 g in each buttock)."), 8: ("b", "Toxicity: oliguria, loss of knee jerk, respiratory depression."),
    9: ("c", "Fever is a minor criterion."), 10: ("d", "Physiological jaundice appears after 24 h, resolves within 2 weeks and does not reach palms and soles."),
    12: ("c", "Keloid."), 13: ("b", "Colles' fracture of the distal radius."),
    14: ("a", "PPI plus two antibiotics (e.g. amoxicillin and clarithromycin)."), 15: ("c", "Resting tremor, cogwheel rigidity and micrographia."),
    16: ("b", "Mitral stenosis: low-pitched mid-diastolic rumble."), 17: ("a", "Ischaemic heart disease is macrovascular; retinopathy and nephropathy are microvascular."),
    18: ("b", "Haematoma formation comes first."), 19: ("a", "Intracellular Gram-negative diplococci in pus cells."), 20: ("d", "Bleeding, perforation and pyloric stenosis."),
    21: ("c", "Mycoplasma pneumoniae."), 22: ("d", "Peripheral neuropathy (prevent with pyridoxine)."), 23: ("b", "Ileocaecal (ileocolic) junction."),
    24: ("b", "Early scan: dating and viability (also number of fetuses, location)."), 25: ("c", "Uterine atony."), 26: ("b", "BCG is live attenuated."),
    27: ("c", "Zero-dose OPV: at birth, up to 2 weeks."), 28: ("b", "Adverse Events Following Immunization."), 29: ("c", "Per 100,000 live births."),
    30: ("b", "BCG is reconstituted: discard within 6 hours or at session end."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "A loud pansystolic murmur best heard at the left lower sternal border in a child suggests", ["ventricular septal defect", "aortic stenosis", "mitral stenosis", "patent ductus arteriosus"], "a",
            "VSD: harsh pansystolic murmur at the left lower sternal border, often with a thrill."),
    new_mcq(2, T, "The main mechanism by which metformin lowers blood glucose is", ["stimulating insulin secretion from beta cells", "reducing hepatic glucose production", "blocking intestinal glucose absorption completely", "increasing renal glucose excretion"], "b",
            "Metformin mainly suppresses hepatic gluconeogenesis (and improves insulin sensitivity); it does not cause hypoglycaemia alone."),
    new_mcq(3, T, "The characteristic skin lesion at the site of the mite bite in scrub typhus is", ["eschar", "target lesion", "vesicle in crops", "petechial rash on palms only"], "a",
            "A painless black eschar at the chigger bite site is typical of scrub typhus (Orientia tsutsugamushi)."),
    saq(1, T, """A 4-year-old child was brought to OPD with fever and maculopapular rash for a duration of 3 days. The rash started from the neck and has reached the abdomen. The mother also said that the child has cough and loss of appetite. On examination there was runny nose and red eyes.
a) What is the most probable diagnosis? (1 mark)
b) Which vitamin is given as treatment and what dose? (2 marks)
c) Write two complications of the disease. (2 marks)""",
        [("a) Measles", 1), ("b) Vitamin A: 200,000 IU orally once daily for 2 days at age ≥12 months (100,000 IU 6-11 months; 50,000 IU <6 months)", 2),
         ("c) Any two: pneumonia, diarrhoea, otitis media, encephalitis, malnutrition, corneal ulceration/ blindness, SSPE, laryngotracheobronchitis", 2)],
        """a) Measles (fever, cough, coryza, conjunctivitis and a maculopapular rash spreading downwards from the head and neck).
b) Vitamin A - for a 4-year-old, 200,000 IU orally on two consecutive days (100,000 IU at 6-11 months; 50,000 IU under 6 months), with a third dose after 2-4 weeks if there are eye signs.
c) Pneumonia (most common cause of death) and diarrhoea; also otitis media, encephalitis, corneal ulceration and blindness, malnutrition and, years later, subacute sclerosing panencephalitis."""),
    saq(2, T, """The main objective of Open vial policy is to reduce the vaccine wastage. It applies only to liquid vaccines and not to vaccines that need to be reconstituted. There are criteria for this practice.
a) What is open vial policy? (1 mark)
b) What are the criteria to fulfil to practice open vial policy? (2 marks)
c) What does VVM mean and its use? (2 marks)""",
        [("a) Opened multi-dose vials of certain liquid vaccines may be used in later sessions (up to 28 days) if conditions are met, instead of discarding at session end", 1),
         ("b) Criteria: not past expiry; stored at 2-8 °C; VVM not at discard point; aseptic technique used; septum not submerged in water/ contaminated; date of opening written on vial; WHO-prequalified vaccine with preservative", 2),
         ("c) Vaccine Vial Monitor - heat-sensitive label that changes colour with cumulative heat exposure; inner square darker than/ same as outer circle = discard; shows whether vaccine is still usable", 2)],
        """a) The open vial (multi-dose vial) policy allows opened multi-dose vials of certain liquid vaccines (e.g. OPV, Td, Hepatitis B, pentavalent, PCV) to be used in subsequent sessions for up to 28 days, instead of discarding them at the end of the session, to reduce wastage.
b) The vaccine is within its expiry date; it has been kept at 2-8 °C; the VVM has not reached the discard point; aseptic technique was used for every dose; the septum has not been submerged in water or contaminated; and the date of opening is written on the vial. It does not apply to reconstituted vaccines (BCG, measles-rubella) - these are discarded within 6 hours or at the end of the session.
c) VVM - Vaccine Vial Monitor: a heat-sensitive label on the vial whose inner square darkens with cumulative heat exposure. If the square is lighter than the outer circle the vaccine can be used; if it matches or is darker than the circle the vaccine has been damaged by heat and must be discarded."""),
    saq(3, T, """A 20-year-old male was brought to the emergency early morning with history of acute abdominal pain for a duration of three hours. His pain started from the umbilical area and was colicky. On examination there was rebound tenderness at the right iliac fossa. The patient vomited twice at the emergency ward. He had mild fever, BP was 120/88 mmHg and pulse rate of 100/minute.
a) What is the most probable diagnosis? (1 mark)
b) Write 3 differential diagnosis for this disease. (2 marks)
c) How will you manage this patient? (2 marks)""",
        [("a) Acute appendicitis", 1), ("b) Any three: mesenteric adenitis, right ureteric colic/ pyelonephritis, acute gastroenteritis, Meckel's diverticulitis, terminal ileitis (Crohn's), perforated peptic ulcer, cholecystitis, intussusception", 2),
         ("c) Nil by mouth, IV fluids, analgesia, antiemetic, IV antibiotics; investigations (CBC, urine, ultrasound, Alvarado score); appendicectomy (open/ laparoscopic)", 2)],
        """a) Acute appendicitis (periumbilical colicky pain shifting to the right iliac fossa, rebound tenderness, vomiting, mild fever, tachycardia).
b) Mesenteric lymphadenitis, right ureteric colic or pyelonephritis, acute gastroenteritis; also Meckel's diverticulitis, Crohn's ileitis, perforated duodenal ulcer.
c) Admit, keep nil by mouth, start IV fluids, analgesia and antiemetics; send full blood count, urine routine and abdominal ultrasound (Alvarado score); give IV antibiotics (e.g. ceftriaxone and metronidazole) and arrange appendicectomy (open or laparoscopic)."""),
    saq(4, T, """A 52-year-old man has pain in the epigastric area for a duration of one month. The pain occurs after eating food. He has loss of appetite and weight. He gives a history of 2 episodes of passing black colour stool within the last 2 weeks. He smokes cigarette and consumes alcohol daily.
a) What is your clinical diagnosis? (1 mark)
b) Name the organism that causes this disease. (1 mark)
c) Name one adaptive feature that allows the organism to colonise the gastric mucosa. (1 mark)
d) How will you manage this patient? (2 marks)""",
        [("a) Gastric ulcer (peptic ulcer disease) with upper GI bleed (melaena); rule out gastric carcinoma", 1), ("b) Helicobacter pylori", 1),
         ("c) Urease (ammonia neutralises acid) or flagella/ spiral shape to move through mucus, adhesins", 1), ("d) Resuscitate/ assess bleed (Hb, transfusion if needed), urgent upper GI endoscopy with biopsy (malignancy, H. pylori), PPI, H. pylori triple therapy, stop smoking/ alcohol/ NSAIDs, follow-up endoscopy", 2)],
        """a) Gastric ulcer (peptic ulcer disease) complicated by upper gastrointestinal bleeding (melaena); with weight loss at 52, gastric carcinoma must be excluded.
b) Helicobacter pylori.
c) Production of urease, which converts urea to ammonia and neutralises gastric acid around the bacterium (also flagella and spiral shape to move through mucus, and adhesins).
d) Assess for bleeding and resuscitate if needed (vitals, haemoglobin, IV fluids/ transfusion); urgent upper GI endoscopy with biopsy for malignancy and H. pylori; high-dose proton pump inhibitor; H. pylori eradication triple therapy (PPI + amoxicillin + clarithromycin for 14 days); stop smoking, alcohol and NSAIDs; repeat endoscopy to confirm healing."""),
]
C1 = """CASE I
A 45-year-old man visited a hospital with headache for a duration of 2 weeks with blurring of vision. On examination his blood pressure was 160/100 mmHg and second reading was 160/90 mmHg. He works in an office issuing driving licenses. He smokes 30 cigarettes and a bottle of beer daily. He drives to his office and back home. His height is 150 cm and weighs 75 kg."""
C2 = """CASE II
Mr. X, 42-year-old male complained of lethargy over the past month despite eating 5 times a day. He smokes and also takes alcohol regularly. He had been feeling thirstier than usual and had to wake up more frequently to urinate. He also complained of blurred vision. On examination his pulse rate was 75/min and BP 126/82 mmHg. There was a non-healing ulcer on his right toe which had been there for 3 months. He weighs 80 kg and is 160 cm tall."""
Q += case("mbbs2023", 1, T, C1, items=[
    ("(i) What is the best method to confirm the diagnosis? (1)\n(ii) What are risk factors the patient has for the disease? (3)\n(iii) What is his BMI? Write the BMI calculation formula. Categorize BMI. (5)\n(iv) What are the other names for essential hypertension? (2)\n(v) Define essential hypertension. (1)", 12,
     [("(i) Repeated BP measurements on separate occasions/ ambulatory (or home) BP monitoring", 1), ("(ii) Smoking, alcohol, obesity, sedentary job/ lifestyle (driving, desk work), male, age, stress (also salt diet, family history)", 3),
      ("(iii) BMI = weight (kg)/ height (m)² = 75/1.5² = 33.3 kg/m² - obese; categories: <18.5 underweight, 18.5-24.9 normal, 25-29.9 overweight, ≥30 obese (Asian cut-offs 23/ 27.5)", 5), ("(iv) Primary hypertension, idiopathic hypertension", 2), ("(v) Raised BP (≥140/90) with no identifiable secondary cause (90-95% of cases)", 1)],
     "(i) Confirm with repeated, properly taken BP readings on at least two separate visits, ideally ambulatory (24-hour) or home BP monitoring. (ii) Risk factors: heavy smoking, daily alcohol, obesity, sedentary lifestyle (desk job, drives everywhere), male sex and middle age, possibly stress and a salty diet. (iii) BMI = weight (kg)/height (m)² = 75/(1.5)² = 33.3 kg/m² - obese. WHO categories: below 18.5 underweight; 18.5-24.9 normal; 25-29.9 overweight; 30 or more obese (class I 30-34.9, II 35-39.9, III 40+); Asian cut-offs: overweight 23, obese 27.5. (iv) Primary or idiopathic hypertension. (v) Essential hypertension is persistently raised blood pressure (140/90 mmHg or more) for which no specific secondary cause can be found; it accounts for about 90-95% of cases."),
    ("(vi) Write down the stages of hypertension. (5)\n(vii) When will you suspect secondary hypertension? (3)", 8,
     [("(vi) Stages (e.g. JNC 7/ national guideline): normal <120/80, pre-hypertension 120-139/80-89, stage 1 140-159/90-99, stage 2 ≥160/≥100 (or ESH grades 1-3, ACC/AHA 2017)", 5),
      ("(vii) Young onset (<30) or sudden onset, severe/ resistant hypertension, hypokalaemia, abdominal bruit, episodic symptoms (pheochromocytoma), features of Cushing's, kidney disease, sleep apnoea, poor response to treatment", 3)],
     "(vi) Using JNC 7 (followed in many national guidelines): normal below 120/80 mmHg; pre-hypertension 120-139/80-89; stage 1 hypertension 140-159/90-99; stage 2 hypertension 160 or more/100 or more. (ESH: grade 1 140-159/90-99, grade 2 160-179/100-109, grade 3 180+/110+; ACC/AHA 2017 uses 130/80 for stage 1.) This patient's 160/100 is stage 2. (vii) Suspect secondary hypertension when onset is before 30 or after 55 years or sudden, BP is severe or resistant to three drugs, there is unprovoked hypokalaemia (hyperaldosteronism), a renal bruit or kidney disease, episodic headache, sweating and palpitations (phaeochromocytoma), Cushingoid features, snoring/sleep apnoea, or radio-femoral delay (coarctation)."),
    ("(viii) What are the basic tests done for cardiovascular risk assessment? How is the risk assessment done? (5)\n(ix) Name the investigations done for target organ damage assessment. (5)", 10,
     [("(viii) Tests: blood sugar (FBS/ HbA1c), lipid profile, serum creatinine/ eGFR, urine for protein, BMI/ waist; risk assessed with WHO/ ISH (HEARTS) risk charts using age, sex, smoking, SBP, diabetes, cholesterol - 10-year risk category", 5),
      ("(ix) TOD: ECG and echocardiography (LVH), fundoscopy (retinopathy), urine albumin/ ACR and creatinine/ eGFR (kidney), chest X-ray, carotid ultrasound/ ABI, CT/ MRI brain if neurological signs", 5)],
     "(viii) Basic tests: fasting blood glucose or HbA1c, lipid profile (total and HDL cholesterol), serum creatinine and electrolytes, urine for protein/sugar, plus weight, BMI and waist. Risk assessment uses the WHO/ISH (HEARTS) cardiovascular risk charts for the region: age, sex, smoking status, systolic BP, diabetes and total cholesterol (or BMI if cholesterol is unavailable) give the 10-year risk of a heart attack or stroke (below 10%, 10-20%, 20-30% and so on), which guides treatment intensity. (ix) Target organ damage: ECG (left ventricular hypertrophy, ischaemia) and echocardiography; fundoscopy for hypertensive retinopathy (his blurred vision); urine albumin-creatinine ratio, serum creatinine and eGFR for kidney damage; chest X-ray; carotid ultrasound or ankle-brachial index; CT/MRI brain if neurological symptoms."),
    ("(x) Classify the drugs used in the treatment of hypertension with examples. (10)", 10,
     [("ACE inhibitors (enalapril, lisinopril)", 1.5), ("ARBs (losartan, telmisartan)", 1.5), ("Calcium channel blockers (amlodipine, nifedipine; verapamil, diltiazem)", 1.5), ("Diuretics - thiazide (hydrochlorothiazide, chlorthalidone), loop (furosemide), potassium-sparing (spironolactone)", 1.5),
      ("Beta blockers (atenolol, metoprolol)", 1.5), ("Alpha blockers (prazosin), centrally acting (methyldopa, clonidine), vasodilators (hydralazine, sodium nitroprusside), renin inhibitor (aliskiren)", 2.5)],
     "1. ACE inhibitors - enalapril, lisinopril, ramipril. 2. Angiotensin II receptor blockers - losartan, telmisartan. 3. Calcium channel blockers - dihydropyridines (amlodipine, nifedipine) and non-dihydropyridines (verapamil, diltiazem). 4. Diuretics - thiazide and thiazide-like (hydrochlorothiazide, chlorthalidone, indapamide), loop (furosemide), potassium-sparing/aldosterone antagonists (spironolactone, amiloride). 5. Beta blockers - atenolol, metoprolol, bisoprolol; alpha-beta blockers (labetalol, carvedilol). 6. Alpha-1 blockers - prazosin. 7. Centrally acting - methyldopa (pregnancy), clonidine. 8. Direct vasodilators - hydralazine, minoxidil, sodium nitroprusside (emergencies). 9. Renin inhibitor - aliskiren."),
    ("(xi) Mention the complications of hypertension. (5)\n(xii) What advise will you give to this patient for blood pressure reduction? (5)", 10,
     [("(xi) Stroke, coronary heart disease/ MI, heart failure/ LVH, chronic kidney disease, retinopathy, aortic dissection/ aneurysm, peripheral arterial disease, hypertensive emergency, dementia", 5),
      ("(xii) Stop smoking, reduce/ stop alcohol, lose weight (target BMI), salt <5 g/day, DASH diet (fruit, vegetables), regular exercise 30 min most days, stress management, drug adherence and follow-up; driving safety with blurred vision", 5)],
     "(xi) Complications: stroke (ischaemic and haemorrhagic); coronary heart disease and myocardial infarction; left ventricular hypertrophy and heart failure; chronic kidney disease; hypertensive retinopathy and vision loss; aortic aneurysm and dissection; peripheral arterial disease; hypertensive emergencies (encephalopathy); vascular dementia. (xii) Advice: stop smoking completely; cut down or stop alcohol; lose weight gradually through diet and exercise; reduce salt to under 5 g per day (less salty suja, pickles, processed foods); eat more fruit and vegetables and less fat (DASH diet); exercise at least 30 minutes on most days (walk part of the way to work instead of driving); manage stress and sleep; take medicines regularly and check BP at follow-up; do not drive until vision problems are assessed."),
])
Q += case("mbbs2023", 2, T, C2, items=[
    ("1. What is your clinical diagnosis and give reasons?", 5,
     [("Diabetes mellitus, probably type 2 (with complications - diabetic foot ulcer, possible retinopathy)", 2), ("Reasons: polyuria/ nocturia, polydipsia, polyphagia with lethargy, blurred vision, non-healing foot ulcer, obesity (BMI 31.3), age 42, smoking/ alcohol", 3)],
     "Type 2 diabetes mellitus with complications (diabetic foot ulcer, possible retinopathy). Reasons: classic osmotic symptoms - excessive thirst (polydipsia), frequent urination including at night (polyuria, nocturia) and eating often (polyphagia) yet lethargic; blurred vision (hyperglycaemia or retinopathy); a non-healing toe ulcer for 3 months (neuropathy, vascular disease, poor healing); adult onset with obesity (BMI = 80/1.6² = 31.3) and smoking and alcohol use."),
    ("2. What other relevant history will you ask and how will you confirm your diagnosis?", 5,
     [("History: weight change, family history, duration of symptoms, numbness/ tingling, claudication, chest pain, visual history, infections, medications (steroids), diet/ exercise, smoking/ alcohol amount, erectile dysfunction, previous BP/ lipids", 2.5), ("Confirm: FPG ≥126 mg/dL (7.0 mmol/L), 2-h OGTT ≥200 mg/dL, HbA1c ≥6.5%, or random ≥200 with symptoms; repeat if asymptomatic; urine ketones", 2.5)],
     "History: duration of symptoms and weight change; family history of diabetes; numbness, tingling or burning in feet; leg pain on walking (claudication); chest pain or breathlessness; vision history; recurrent infections (skin, urinary, fungal); medicines such as steroids; diet and physical activity; amount of smoking and alcohol; erectile dysfunction; previous BP and cholesterol results; how the ulcer started. Confirmation (WHO/ADA): fasting plasma glucose 126 mg/dL (7.0 mmol/L) or more, 2-hour glucose 200 mg/dL (11.1 mmol/L) or more in an OGTT, HbA1c 6.5% or more, or random glucose 200 mg/dL or more with classic symptoms (as here); check urine for ketones."),
    ("3. Classify the disease.", 7,
     [("Type 1 (autoimmune beta-cell destruction, absolute insulin deficiency)", 1.5), ("Type 2 (insulin resistance with relative deficiency)", 1.5), ("Gestational diabetes", 1.5), ("Other specific types: monogenic (MODY, neonatal), diseases of exocrine pancreas (pancreatitis, cystic fibrosis), endocrinopathies (Cushing's, acromegaly), drug-induced (steroids), infections, genetic syndromes", 2.5)],
     "WHO/ADA classification: (1) Type 1 diabetes - autoimmune destruction of pancreatic beta cells causing absolute insulin deficiency, usually in the young, prone to ketoacidosis. (2) Type 2 diabetes - insulin resistance with relative insulin deficiency, linked to obesity and inactivity, about 90% of cases. (3) Gestational diabetes - first recognised in pregnancy. (4) Other specific types - monogenic diabetes (MODY, neonatal diabetes); diseases of the exocrine pancreas (chronic pancreatitis - including alcohol-related, pancreatectomy, cystic fibrosis); endocrinopathies (Cushing's syndrome, acromegaly, phaeochromocytoma); drug- or chemical-induced (glucocorticoids, thiazides); infections; and genetic syndromes."),
    ("4. How will you manage the patient?", 15,
     [("Education and lifestyle: diet (calorie control, low sugar, fibre), weight loss, exercise, stop smoking/ alcohol, self-monitoring", 4), ("Drugs: metformin first line; add sulfonylurea (gliclazide)/ DPP-4/ SGLT2/ insulin if HbA1c high or symptomatic/ infection (insulin for foot infection/ very high glucose); targets HbA1c <7%", 5),
      ("Cardiovascular risk: BP control, statin, aspirin if indicated", 2), ("Screening and complications: eyes (fundoscopy), kidneys (ACR, creatinine), feet; foot ulcer care, vaccination; regular follow-up/ multidisciplinary team", 4)],
     "Education about the disease, self-care and warning signs. Lifestyle: balanced, calorie-controlled diet with less sugar and refined rice and more vegetables and fibre; weight loss of 5-10%; at least 150 minutes of exercise per week (once the ulcer allows - non-weight-bearing); stop smoking and alcohol; self-monitoring of blood glucose. Medicines: start metformin (titrated to 1-2 g/day) unless contraindicated; because he is symptomatic with an infected/non-healing ulcer and probably very high glucose, start insulin (basal or basal-bolus) to control glucose rapidly, then review; other options are sulfonylureas (gliclazide), DPP-4 inhibitors, SGLT2 inhibitors or GLP-1 agonists. Targets: HbA1c below 7%, fasting glucose 80-130 mg/dL. Cardiovascular protection: BP below 130/80, statin therapy, aspirin if indicated. Screen for complications: fundoscopy, urine ACR and creatinine, lipid profile, ECG, foot examination; manage the foot ulcer; vaccinate (influenza, pneumococcal); regular follow-up with a diabetes team (doctor, nurse, dietitian, podiatrist)."),
    ("5. Mention the complications of the disease.", 6,
     [("Acute: hypoglycaemia (on treatment), DKA, hyperosmolar hyperglycaemic state, infections", 2), ("Microvascular: retinopathy, nephropathy, neuropathy", 2), ("Macrovascular: coronary heart disease, stroke, peripheral vascular disease; diabetic foot/ amputation; others (cataract, erectile dysfunction, gastroparesis)", 2)],
     "Acute: hypoglycaemia (from treatment), diabetic ketoacidosis, hyperosmolar hyperglycaemic state, and infections. Chronic microvascular: retinopathy (blindness), nephropathy (chronic kidney disease) and neuropathy (peripheral, autonomic). Macrovascular: coronary heart disease and myocardial infarction, stroke, peripheral arterial disease. Others: diabetic foot ulcers, gangrene and amputation, cataract, erectile dysfunction, gastroparesis and periodontal disease."),
    ("6. What are the features that you would look for, in relation to his foot ulcer?", 5,
     [("Ulcer: site, size, depth (probe to bone), base/ slough, discharge, smell, edges, surrounding cellulitis, gangrene, crepitus", 2), ("Neuropathy: sensation (10 g monofilament, vibration), callus, deformity (Charcot, claw toes)", 1.5), ("Vascular: pulses (dorsalis pedis, posterior tibial), capillary refill, skin changes, ABI; signs of osteomyelitis/ systemic infection", 1.5)],
     "The ulcer: site (pressure point), size and depth, whether bone can be probed (osteomyelitis), the base (granulation, slough, necrosis), discharge and smell, edges, surrounding redness, swelling and warmth (cellulitis), abscess, crepitus or gangrene, and fever (systemic infection). Neuropathy: loss of protective sensation with a 10 g monofilament and tuning fork, dry skin, callus and deformities (claw toes, Charcot foot). Vascular status: dorsalis pedis and posterior tibial pulses, capillary refill, skin colour and temperature, hair loss, and ankle-brachial index. Classify the ulcer (e.g. Wagner grade)."),
    ("7. How will you manage his foot ulcer?", 7,
     [("Investigations: X-ray foot (osteomyelitis), wound swab/ tissue culture, blood glucose, CBC/ ESR, Doppler if ischaemic", 1.5), ("Glycaemic control (insulin), antibiotics per culture for infection", 1.5),
      ("Wound care: debridement of dead tissue, regular dressings (moist), off-loading (no weight-bearing, total contact cast/ footwear)", 2.5), ("Revascularisation referral if ischaemia; surgery/ amputation if gangrene/ osteomyelitis; stop smoking; foot care education and footwear", 1.5)],
     "Investigate: X-ray of the foot for osteomyelitis or gas, deep tissue or pus culture, full blood count and ESR/CRP, glucose and HbA1c, and Doppler or ABI if pulses are weak. Treat: tight glucose control (insulin); antibiotics guided by culture (start empirically, e.g. amoxicillin-clavulanate or clindamycin for mild-moderate infection; IV for severe); surgical debridement of dead and infected tissue and drainage of any abscess; regular moist dressings; off-loading - rest, no weight-bearing on the toe, total contact cast or special footwear; refer for revascularisation if ischaemic; amputation only if gangrene or uncontrolled osteomyelitis. Stop smoking, and teach daily foot inspection, hygiene and proper footwear to prevent recurrence."),
])
PATTERN = STANDARD
