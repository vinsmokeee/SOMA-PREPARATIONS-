"""ME Technical Paper III (Subject Specialisation Paper), MBBS / Medicine (printed "Medicine and Surgery"), BCSE 2021 -
real paper (PDF sent by the founder). Same layout and marks as the 2025 paper (the latest: 30 MCQ x 1, 4 short answers
x 5, Case I or Case II x 50), so it is ADDED to the pattern.
Repeats (already in the bank; recorded as 2021 appearances, not loaded again, not padded): MCQ 5 (initial treatment of
anaphylaxis: IM adrenaline - 2024 new MCQ), MCQ 10 (atypical pneumonia - 2023), MCQ 12 (hypothyroidism TSH/T4 - 2023),
MCQ 14 (Parkinson disease, same options - 2023), MCQ 15 (hepatitis B birth dose - 2023); Case I Q5 (MMR - 2023 MCQ),
Case I Q11 (define pre-eclampsia - 2025 Case I b), Case I Q13 (define eclampsia - 2025 Case I d); Case II Q4 (types of
extrapulmonary TB - 2024 Case II ii), Q5 (classify TB by previous treatment - 2024 Case II iii), Q6 (treatment outcomes
- 2024 Case II iv), Q8 (advantages of FDCs - 2024 Case II vii), Q9 (TB treatment, drugs, doses and side effects in Bhutan
- 2022 Case II Q7). So this paper loads 25 MCQs.
Re-layout: Case I without Q5, Q11, Q13 (5 marks) - Q2 diagnosis 2 -> 3, Q6 blood tests 2 -> 3, Q7 heterotopic pregnancy
1 -> 2, Q9 define APH 1 -> 2, Q14 HELLP 2 -> 3, so the case still totals 50; renumbered 1-12. Case II without Q4, Q5,
Q6, Q8, Q9 (31 marks) - Q1 differentials 2 -> 6, Q2 presumptive TB 2 -> 6, Q3 bacteriologically confirmed TB 3 -> 8,
Q7 CSF in TB meningitis 3 -> 6, Q10 MDR-TB 2 -> 6, Q11 cardinal symptoms in children 4 -> 10, Q12 TB lymphadenitis
3 -> 8, so the case still totals 50; renumbered 1-7 (key points ask for more depth to match the marks).
Typos fixed: MCQ 6 "Endotracheal", MCQ 29 "Sulfonylurea", Case II "BP 120/72 mmHg", Case I Q15 "mechanism".
Replaced by new MCQs (marked new): 1 (rigor mortis - upper vs lower eyelids, sources differ), 7 (tamponade - right atrium
and right ventricle both defensible), 9 (asthma - FEV1/FVC <70% is not the diagnostic criterion: no right option),
16 (UGI bleed risk factors - a and b both correct), 18 (alcohol: GGT is sensitive, not specific), 19 (transfusion
complications - a and c both correct), 22 (cobra - b and c both defensible), 23 (PT - a and b both within the PT
pathway), 24 (HPV schedule - depends on Bhutan's current programme, WHO now allows one dose), 26 (postnatal EXCEPT -
haemorrhoids are also common postnatally), 27 (PIH complications - no clearly right option), 28 (enalapril - dry cough
and hypotension both side effects).
No figures. FLAGGED: short answer 3a ("causes of the above condition") is ambiguous - the key accepts causes of
cirrhosis or causes of the bleeding; Case I Q12 (magnesium sulphate dose, mechanism, side effects, antidote) overlaps
the 2025 Case I questions and MCQs on magnesium sulphate but is kept (it is one combined question, not the same one).
Drug doses follow standard WHO/ national protocols - a clinician should confirm them.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1"
GROUP_TAG = "mbbs2021"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "mbbs-medicine"
ADDS_TO_PAPER = True  # 2025 is the latest MBBS paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "MBBS / Medicine"

MCQ = r"""[
{
"n": 1,
"stem": "Rigor mortis starts from",
"opts": [
"Upper eyelids",
"Lower eyelids",
"Lower limbs",
"Fingers"
]
},
{
"n": 2,
"stem": "The treatment of post thyroidectomy patient who develops tetany is",
"opts": [
"Bicarbonate",
"IV calcium gluconate",
"Calcitonin",
"Thyroxine"
]
},
{
"n": 3,
"stem": "The cause of death in placenta previa is due to",
"opts": [
"Infection",
"Toxemia",
"Hemorrhage",
"Thrombophlebitis"
]
},
{
"n": 4,
"stem": "Covishield (Astrazeneca) Covid-19 vaccine is",
"opts": [
"mRNA vaccine.",
"simian adeno virus vector vaccine.",
"whole virus vaccine.",
"attenuated virus vaccine."
]
},
{
"n": 5,
"stem": "Initial treatment of anaphylaxis consists of administrating",
"opts": [
"injection hydrocortisone IV.",
"injection hydrocortisone IM.",
"injection adrenaline IV.",
"injection adrenaline IM."
]
},
{
"n": 6,
"stem": "Endotreacheal intubation is performed for the following, EXCEPT",
"opts": [
"Maintain the airway",
"Protect the airway",
"Administer drugs",
"Provide mechanical ventilation"
]
},
{
"n": 7,
"stem": "In pericardial tamponade there is failure of filling the",
"opts": [
"Left atrium",
"Right atrium",
"Left ventricle",
"Right ventricle"
]
},
{
"n": 8,
"stem": "The classical triad of hypertensive encephalopathy are",
"opts": [
"Severe hypertension, altered level of consciousness and retinopathy",
"Severe hypertension, altered level of consciousness and nephropathy",
"Severe hypertension, altered level of consciousness and neuropathy",
"Severe hypertension, altered level of consciousness and papilloedema."
]
},
{
"n": 9,
"stem": "The essential criteria for diagnosis of bronchial asthma is",
"opts": [
"FEV1/FVC of less than 70%",
"Tidal volume less than 2 litres",
"FVC is reduced to 80%",
"FEV1/FVC of less than 70% and FVC is reduced to 80%."
]
},
{
"n": 10,
"stem": "The causative organism of atypical pneumonia is",
"opts": [
"Pseudomonas species",
"Hemophilus influenza",
"Mycoplasma",
"Cryptococci"
]
},
{
"n": 11,
"stem": "Which of the following features are seen in iron-deficiency anemia?",
"opts": [
"There are hypochromic and macrocytic erythrocytes.",
"There is macrocytic erythrocytes and reduced serum ferritin value.",
"There are hypochromic and microcytic erythrocytes.",
"There is hyperchromic and microcytosis."
]
},
{
"n": 12,
"stem": "In hypothyroidism there is",
"opts": [
"elevated TSH and low free T4.",
"normal TSH and low free T4.",
"elevated TSH and normal free T3.",
"elevated TSH and normal free T4."
]
},
{
"n": 13,
"stem": "In hypocalcemia, which one of the following is true?",
"opts": [
"Chvostek sign is positive.",
"Trousseau sign positive and negative deep tendon reflexes.",
"There is shortening of QT interval.",
"The signs and symptoms of hypocalcemia is due to total calcium."
]
},
{
"n": 14,
"stem": "Parkinson disease presents with",
"opts": [
"Resting tremor, rigidity and macrographia.",
"Essential tremor, cogwheel rigidity and micrographia.",
"Resting tremor, cogwheel rigidity and micrographia.",
"Narrow shuffling gait, paucity of facial expression and macrographia."
]
},
{
"n": 15,
"stem": "The birth dose of hepatitis B vaccine is given within",
"opts": [
"48 hours of birth",
"24 hours of birth",
"7 days of birth",
"2 weeks of birth"
]
},
{
"n": 16,
"stem": "The risk factors for upper gastrointestinal bleeding are",
"opts": [
"use of NSAIDS,erosive gastritis and H.Pylori.",
"use of NSAIDS , H. Pylori and duodenitis.",
"H.Pylori, erosive gastritis and pyloric stenosis.",
"Zollinger-Ellison syndrome, prior history of GI bleed and pancreatitis."
]
},
{
"n": 17,
"stem": "Giardia intestinalis causes disease in the",
"opts": [
"large intestine and causes diarrhoea.",
"small intestine and causes diarrhea.",
"rectum and causes bleeding.",
"ascending colon and causes obstruction."
]
},
{
"n": 18,
"stem": "In alcohol liver disease, which liver enzyme is specific for diagnosis?",
"opts": [
"Gamma glutamyl transferase",
"Alanine Aminotransferase",
"Aspartate aminotransferase",
"Alkaline phosphatase."
]
},
{
"n": 19,
"stem": "Complications of blood transfusion are",
"opts": [
"circulatory failure and air embolus.",
"transmission of infections and pedal edema.",
"anaphylaxis reactions and angioedema.",
"parasitic transmissions and diarrhea."
]
},
{
"n": 20,
"stem": "All of the following regarding hydatidiform mole are true, EXCEPT",
"opts": [
"partial or complete mole.",
"passing grape like cysts per vagina.",
"treatment is by dilation and curettage.",
"choriocarcinoma is common complication."
]
},
{
"n": 21,
"stem": "The most common carcinoma of lungs is",
"opts": [
"Small cell carcinoma.",
"Squamous cell carcinoma.",
"Adenocarcinoma.",
"Bronchoalveolar cell carcinoma."
]
},
{
"n": 22,
"stem": "Cobra bites cause death due to",
"opts": [
"hemolysis.",
"respiratory muscle paralysis.",
"neurotoxicity.",
"acute renal failure."
]
},
{
"n": 23,
"stem": "Prothrombin time measures the deficiency of factors",
"opts": [
"VII, X and V",
"VII, X and I",
"VII, IX and II",
"VII, VIII and VI"
]
},
{
"n": 24,
"stem": "The Human Papilloma Virus (HPV) vaccine is administered to 12-years-old female children as",
"opts": [
"3 doses at 1st month, 2nd month and 6th month.",
"2 doses at 1st month and 6th month.",
"3 doses at 1st month, 2nd month and 3rd month.",
"2 doses at 1st month and 2nd month."
]
},
{
"n": 25,
"stem": "Combined Oral pills used for family planning contain",
"opts": [
"Levonorgestrel 0.15 mg and oestradiol 0.03mg",
"Levonorgestrel 1.50 mg and oestradiol 0. 30mg",
"Levonorgestrel 0.10 mg and oestradiol 0.01mg",
"Levonorgestrel 0.5 mg and oestradiol 0.30mg"
]
},
{
"n": 26,
"stem": "All of the following are the Complications of postnatal period EXCEPT",
"opts": [
"postpartum blues",
"thrombophlebitis",
"secondary hemorrhage",
"haemorrhoids"
]
},
{
"n": 27,
"stem": "Complications of pregnancy induced hypertension are",
"opts": [
"abortion and fetal death.",
"abortion and placenta praevia.",
"abortion and antepartum hemorrhage.",
"eclampsia and anemia."
]
},
{
"n": 28,
"stem": "The side effect of Enalapril is",
"opts": [
"dry cough",
"hypotension",
"Congestive cardiac failure",
"Bradycardia"
]
},
{
"n": 29,
"stem": "Glipizide is a",
"opts": [
"Sulfonyurea",
"Non-sulfonylurea",
"Insulin sensitizer",
"Alpha-glucosidase inhibitor"
]
},
{
"n": 30,
"stem": "In woman yield of gonococci is best from",
"opts": [
"Urethra",
"Cervix",
"Posterior vaginal fornix",
"Vulva"
]
}
]"""

FIX = {
    6: {"stem": "Endotracheal intubation is performed for the following, EXCEPT"},
    29: {"opts": ["Sulfonylurea", "Non-sulfonylurea", "Insulin sensitizer", "Alpha-glucosidase inhibitor"]},
}
KEY = {
    2: ("b", "Post-thyroidectomy tetany is due to hypocalcaemia (parathyroid injury); symptomatic tetany is treated with slow IV 10% calcium gluconate."),
    3: ("c", "Placenta praevia kills mainly through haemorrhage - antepartum and postpartum - and haemorrhagic shock."),
    4: ("b", "Covishield (ChAdOx1 nCoV-19, Oxford-AstraZeneca) uses a non-replicating chimpanzee (simian) adenovirus vector."),
    6: ("c", "Intubation is done to maintain and protect the airway and allow mechanical ventilation; giving drugs is not an indication (the tracheal route is only a last-resort route when IV/IO access is unavailable)."),
    8: ("d", "Hypertensive encephalopathy: severe hypertension with altered consciousness (headache, confusion, seizures) and papilloedema."),
    11: ("c", "Iron deficiency gives hypochromic, microcytic red cells with low serum ferritin."),
    13: ("a", "Hypocalcaemia causes neuromuscular irritability: Chvostek and Trousseau signs are positive, reflexes are brisk and the QT interval is prolonged; symptoms depend on ionised calcium."),
    17: ("b", "Giardia lamblia (intestinalis) infects the small intestine (duodenum and jejunum), causing diarrhoea, bloating and malabsorption."),
    20: ("d", "Choriocarcinoma is a rare complication (about 2-3% of complete moles); the other statements are true - moles are partial or complete, may pass vesicles, and are evacuated by suction curettage."),
    21: ("c", "Adenocarcinoma is now the most common type of lung cancer overall, including in non-smokers and women."),
    25: ("a", "The standard low-dose combined pill contains levonorgestrel 0.15 mg and ethinylestradiol 0.03 mg (written 'oestradiol' in the paper)."),
    29: ("a", "Glipizide is a second-generation sulfonylurea that stimulates insulin release from pancreatic beta cells."),
    30: ("b", "In women gonococci are best recovered from the endocervix (cervical swab)."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Cadaveric spasm differs from rigor mortis in that it", [
        "begins at the moment of death, without a stage of primary relaxation",
        "always starts in the small muscles of the eyelids",
        "develops 2-6 hours after death in all muscles",
        "can be produced after death by exposure to cold"], "a",
            "Cadaveric spasm (instantaneous rigor) occurs at the moment of death in muscles active at that time, with no primary flaccidity; it cannot be produced after death."),
    new_mcq(2, T, "Beck's triad of cardiac tamponade consists of", [
        "Hypotension, raised jugular venous pressure and muffled heart sounds",
        "Hypertension, bradycardia and irregular breathing",
        "Hypotension, tachycardia and absent breath sounds on one side",
        "Chest pain, ST elevation and raised troponin"], "a",
            "Fluid in the pericardium prevents the heart filling: low BP, distended neck veins (raised JVP) and quiet heart sounds."),
    new_mcq(3, T, "Which spirometry finding best supports a diagnosis of bronchial asthma?", [
        "An increase in FEV1 of more than 12% and 200 mL after an inhaled bronchodilator",
        "FEV1/FVC below 0.7 that does not change after a bronchodilator",
        "Reduced FVC with a normal or high FEV1/FVC ratio",
        "Tidal volume below 500 mL"], "a",
            "Asthma is shown by variable, reversible airflow obstruction (GINA: FEV1 rise >12% and >200 mL after bronchodilator). Fixed obstruction suggests COPD; low FVC with normal ratio suggests restriction."),
    new_mcq(4, T, "The most common cause of acute upper gastrointestinal bleeding is", [
        "Peptic ulcer disease", "Oesophageal varices", "Mallory-Weiss tear", "Gastric carcinoma"], "a",
            "Peptic (gastric and duodenal) ulcers, often linked to NSAIDs and H. pylori, cause about half of upper GI bleeds."),
    new_mcq(5, T, "In alcoholic hepatitis, the ratio of AST to ALT is typically", [
        "Less than 1", "About 1", "More than 2", "More than 10"], "c",
            "In alcoholic liver disease AST is usually raised more than ALT, with an AST:ALT ratio of 2 or more (AST rarely above 300 U/L)."),
    new_mcq(6, T, "An acute haemolytic transfusion reaction is most often caused by", [
        "ABO-incompatible blood given because of a clerical or patient identification error",
        "Bacterial contamination of platelet units",
        "Antibodies to donor IgA in an IgA-deficient patient",
        "Transfusing blood too fast in a patient with heart failure"], "a",
            "Acute intravascular haemolysis is usually due to ABO incompatibility after a sampling, labelling or bedside identification error."),
    new_mcq(7, T, "Neostigmine (given with atropine) is a useful addition to antivenom for neurotoxic envenoming by the", [
        "Cobra", "Russell's viper", "Saw-scaled viper", "Green pit viper"], "a",
            "Cobra venom has postsynaptic neurotoxins that block acetylcholine receptors, so an anticholinesterase can improve the paralysis; vipers mainly cause bleeding and local damage."),
    new_mcq(8, T, "The activated partial thromboplastin time (aPTT) is used to monitor treatment with", [
        "Warfarin", "Unfractionated heparin", "Aspirin", "Clopidogrel"], "b",
            "aPTT tests the intrinsic and common pathways and monitors unfractionated heparin; warfarin is monitored by PT/INR."),
    new_mcq(9, T, "Which human papillomavirus (HPV) types cause about 70% of cervical cancers?", [
        "Types 6 and 11", "Types 16 and 18", "Types 31 and 33", "Types 1 and 2"], "b",
            "HPV 16 and 18 are the high-risk types behind about 70% of cervical cancers; types 6 and 11 cause genital warts."),
    new_mcq(10, T, "Secondary postpartum haemorrhage is abnormal bleeding from the genital tract occurring", [
        "Within 24 hours of delivery",
        "After 24 hours of delivery and within the puerperium",
        "Before delivery of the placenta",
        "After 20 weeks of pregnancy but before delivery"], "b",
            "Secondary PPH occurs from 24 hours after birth up to the end of the puerperium (6 weeks; some guidelines say 12 weeks), commonly from retained tissue or infection."),
    new_mcq(11, T, "Which of the following is a recognised complication of pre-eclampsia?", [
        "Placenta praevia", "Placental abruption", "Polyhydramnios", "Foetal macrosomia"], "b",
            "Pre-eclampsia predisposes to abruption, eclampsia, HELLP, foetal growth restriction (not macrosomia) and oligohydramnios."),
    new_mcq(12, T, "ACE inhibitors such as enalapril are contraindicated in", [
        "Bilateral renal artery stenosis", "Heart failure", "Diabetic nephropathy", "Patients after myocardial infarction"], "a",
            "In bilateral renal artery stenosis ACE inhibitors can cause acute kidney injury; they are indicated in heart failure, diabetic nephropathy and after MI (and are also contraindicated in pregnancy)."),
    saq(1, T, """A 40-year-old man presented to the OPD with fever for 5 days, severe headache and bone pain. Patient had been to Gelephu and had stayed for 10 days. On examination, the temperature of 39.5 °C and petechiae on the upper part of body was observed.
a) What is the most probable diagnosis? (1 mark)
b) Name the vectors that transmit the disease? (2 marks)
c) Mention the warning signs from progression to severe stage of the disease. (2 marks)""",
        [("a) Dengue fever (with warning signs to be looked for)", 1), ("b) Aedes aegypti (main) and Aedes albopictus mosquitoes (day-biting)", 2),
         ("c) Any four: abdominal pain/ tenderness, persistent vomiting, clinical fluid accumulation (ascites, pleural effusion), mucosal bleeding, lethargy/ restlessness, liver enlargement >2 cm, rising haematocrit with rapid fall in platelets", 2)],
        """a) Dengue fever - acute fever with severe headache, retro-orbital and bone ('break-bone') pain and petechiae after a stay in Gelephu, where dengue occurs in the southern foothills.
b) Female Aedes mosquitoes: Aedes aegypti (main vector) and Aedes albopictus, which bite during the day and breed in clean stored water.
c) WHO (2009) warning signs, usually around defervescence (days 3-7): abdominal pain or tenderness; persistent vomiting; clinical fluid accumulation (ascites, pleural effusion); mucosal bleeding (gums, nose, gastrointestinal); lethargy or restlessness; liver enlargement more than 2 cm; and a rising haematocrit together with a rapid fall in platelet count. A patient with any warning sign needs admission and close monitoring for severe dengue (plasma leakage with shock, severe bleeding, organ impairment)."""),
    saq(2, T, """A 48-year-old female presented to the OPD with headache and giddiness for a duration of 2 weeks. She is a diabetic on treatment. Her BP was 160/100 mmHg. Systemic examination was normal.
a) Write two differential diagnosis of the patient? (2 marks)
b) Mention the relevant blood tests for the patient. (1 mark)
c) Name one antihypertensive drug each from angiotensin receptor blocker (ARB) and diuretic. (2 marks)""",
        [("a) Any two: primary (essential) hypertension stage 2 with diabetes; secondary hypertension from diabetic kidney disease/ renal cause; hypoglycaemia or poorly controlled diabetes (hyperglycaemia) causing headache and giddiness; (other causes: thyroid, Cushing's)", 2),
         ("b) Blood glucose (fasting/ HbA1c), renal function (creatinine, urea, electrolytes/ potassium), lipid profile (± urine albumin)", 1),
         ("c) ARB: losartan (telmisartan, olmesartan, valsartan); diuretic: hydrochlorothiazide (chlorthalidone, indapamide)", 2)],
        """a) 1. Stage 2 (grade 2) essential hypertension in a diabetic patient, causing headache and giddiness. 2. Secondary hypertension due to diabetic kidney disease (diabetic nephropathy) or another renal cause. Other possibilities: hypoglycaemia from her diabetes drugs or poorly controlled diabetes causing giddiness; thyroid disease or Cushing's syndrome.
b) Fasting blood glucose and HbA1c; serum creatinine (eGFR), urea and electrolytes (especially potassium); lipid profile; plus urine for albumin/ protein (urine albumin-creatinine ratio) and an ECG.
c) Angiotensin receptor blocker: losartan (or telmisartan, olmesartan, valsartan) - preferred in diabetes because it protects the kidneys. Diuretic: hydrochlorothiazide (or chlorthalidone, indapamide)."""),
    saq(3, T, """A 45-year-old male had been consuming alcohol for the last 20 years. He was presented to the Emergency department with complaints of distension of abdomen and blood in stool. He was disoriented.
a) Write three causes of the above condition. (2 marks)
b) Name one complication of the above condition. (1 mark)
c) Name the three stages of the alcohol liver disease. (2 marks)""",
        [("a) Decompensated chronic liver disease/ cirrhosis with portal hypertension - any three causes: alcohol, chronic hepatitis B, hepatitis C, non-alcoholic fatty liver disease, autoimmune hepatitis, Wilson's disease, haemochromatosis; (also accept causes of the bleeding: oesophageal/ gastric varices, portal hypertensive gastropathy, peptic ulcer)", 2),
         ("b) Any one: hepatic encephalopathy, variceal bleeding, spontaneous bacterial peritonitis, hepatorenal syndrome, hepatocellular carcinoma, coagulopathy", 1),
         ("c) Alcoholic fatty liver (steatosis), alcoholic hepatitis, alcoholic cirrhosis", 2)],
        """The picture is decompensated alcoholic liver cirrhosis with portal hypertension: ascites (abdominal distension), gastrointestinal bleeding (blood in stool, e.g. from varices) and hepatic encephalopathy (disorientation).
a) Causes of cirrhosis (chronic liver disease): chronic alcohol use; chronic hepatitis B; chronic hepatitis C; also non-alcoholic fatty liver disease, autoimmune hepatitis, Wilson's disease and haemochromatosis. (If the question is read as the causes of his bleeding: oesophageal or gastric varices, portal hypertensive gastropathy and peptic ulcer/ gastritis.)
b) Hepatic encephalopathy (others: variceal haemorrhage, spontaneous bacterial peritonitis, hepatorenal syndrome, hepatocellular carcinoma, coagulopathy).
c) 1. Alcoholic fatty liver (steatosis) - reversible on stopping alcohol. 2. Alcoholic hepatitis - inflammation and liver cell necrosis. 3. Alcoholic cirrhosis - fibrosis and regenerating nodules, irreversible.""",
        issues=["Part a) 'three causes of the above condition' is ambiguous: the key accepts causes of cirrhosis or causes of the bleeding."]),
    saq(4, T, """A 3-year-old child was brought by his mother to the pediatric OPD with fever, headache, irritability and drowsiness for the duration of 5 days. The mother of a child said that the child had loss of appetite and weight for the period of 2 weeks. On examination, the child was irritable.
a) What is the most probable diagnosis? (1 mark)
b) Name the common features of the 2nd stage of this disease. (2 marks)
c) What is the most important diagnostic test and describe the findings. (2 marks)""",
        [("a) Tuberculous meningitis", 1),
         ("b) Stage II (meningitic): signs of meningeal irritation (neck stiffness, Kernig's), drowsiness/ confusion, cranial nerve palsies (VI, III, VII), vomiting, focal deficits, convulsions, raised ICP", 2),
         ("c) Lumbar puncture - CSF: raised pressure, clear/ cobweb clot, lymphocytes (about 50-500/mm3), high protein, low glucose (<50% of blood), AFB/ Xpert MTB/RIF positive", 2)],
        """a) Tuberculous meningitis (subacute fever, headache, irritability and drowsiness in a young child after two weeks of anorexia and weight loss).
b) Stage II (meningitic stage): the child is drowsy or confused but not in coma, with signs of meningeal irritation (neck stiffness, positive Kernig's and Brudzinski's signs), vomiting and headache, cranial nerve palsies (especially the sixth, also third and seventh), focal neurological signs such as hemiparesis, convulsions and signs of raised intracranial pressure. (Stage I is the non-specific prodrome with a normal level of consciousness; stage III is coma, decerebrate or decorticate posture and dense deficits.)
c) Lumbar puncture with cerebrospinal fluid (CSF) analysis (after excluding raised ICP clinically or by CT): raised opening pressure; clear or slightly turbid fluid that forms a cobweb clot on standing; moderately raised cells (about 50-500/mm3), mainly lymphocytes; markedly raised protein (1-5 g/L); low glucose (less than half the blood glucose); acid-fast bacilli on smear (rarely) and positive Xpert MTB/RIF or culture for Mycobacterium tuberculosis."""),
]
C1 = """CASE I
A 25-year-old married lady presented to emergency with per vaginal bleeding for a duration of 2 days and pain in the lower abdomen for 1 day. On examination, Her BP was 160/110mmHg, abdomen was soft and mildly tender. On vaginal examination, os was 2cm dilated with active bleeding with clots."""
C2 = """CASE II
A 40-year-old male visited the OPD of a hospital with productive cough for a duration of 20 days. He had loss of weight and mild fever. There was no improvement of his symptoms with antibiotics. On examination, he was pale, BP 120/72 mmHg, crepitations present on the left side chest. He was a smoker for more than 10 years."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("mbbs2021", 1, T, C1, items=[
    it("1. Mention three relevant questions you would ask regarding the diagnosis.", 3,
       [("Any three: date of last menstrual period/ duration of amenorrhoea (gestational age), urine pregnancy test/ previous scan, passage of products of conception or grape-like tissue, history of hypertension/ headache/ visual symptoms, previous abortions/ obstetric history, trauma or interference, fever", 3)],
       """1. When was your last menstrual period (how many months pregnant are you) and has pregnancy been confirmed (pregnancy test or ultrasound)? 2. Have you passed any fleshy tissue, products of conception or grape-like vesicles? 3. Do you have headache, blurring of vision, swelling or epigastric pain, or known high blood pressure? Other useful questions: previous abortions and obstetric history, any trauma or attempt to end the pregnancy, fever or foul-smelling discharge, and the amount of bleeding (pads soaked)."""),
    it("2. What are the most probable diagnosis?", 3,
       [("Inevitable abortion (os dilated with active bleeding and pain) - if before 20 weeks; incomplete abortion if tissue passed", 1.5),
        ("With hypertension 160/110: early-onset hypertension suggests hydatidiform mole; if beyond 20 weeks - antepartum haemorrhage (abruptio placentae) with severe pre-eclampsia / preterm labour", 1.5)],
       """With a dilated os (2 cm), active bleeding with clots and lower abdominal pain, the most probable diagnosis in early pregnancy is an inevitable abortion (incomplete abortion if products have been partly passed). Her BP of 160/110 mmHg is unusual in early pregnancy and should raise the possibility of a hydatidiform (molar) pregnancy, in which pre-eclampsia can appear before 20 weeks. If the pregnancy is beyond 20 weeks, the bleeding is antepartum haemorrhage - most likely abruptio placentae associated with severe pre-eclampsia - with the woman in (preterm) labour."""),
    it("3. Mention five types of abortions and define them.", 5,
       [("Threatened: bleeding with/ without mild pain, os closed, pregnancy continues", 1), ("Inevitable: bleeding and pain, os open, pregnancy cannot continue", 1),
        ("Incomplete: some products expelled, some retained, os open", 1), ("Complete: all products expelled, os closed, bleeding settles", 1),
        ("Missed (silent): foetus dead but retained, os closed; also septic abortion (infected), recurrent abortion (3 or more consecutive)", 1)],
       """Abortion is the end of pregnancy before the foetus is viable (before 20 weeks in the WHO definition or 28 weeks in some national definitions, or foetal weight under 500 g).
1. Threatened abortion: vaginal bleeding, with or without mild pain, with the cervical os closed; the pregnancy may continue.
2. Inevitable abortion: bleeding with pain and a dilated cervical os; the pregnancy cannot be saved.
3. Incomplete abortion: part of the products of conception has been expelled and part is retained; os open, bleeding continues.
4. Complete abortion: all products of conception have been expelled; the os closes and bleeding and pain settle.
5. Missed abortion: the embryo or foetus has died but is retained in the uterus, with the os closed and often no bleeding.
Others: septic abortion (abortion complicated by infection of the uterus), recurrent (habitual) abortion (three or more consecutive spontaneous abortions), and induced abortion (therapeutic or unsafe/ criminal)."""),
    it("4. Name three signs of ectopic pregnancy.", 3,
       [("Any three: abdominal/ adnexal tenderness and guarding, cervical motion (excitation) tenderness, adnexal mass, uterus smaller than dates, signs of shock (pallor, tachycardia, hypotension), shoulder-tip pain/ peritonism, bulging pouch of Douglas", 3)],
       "Lower abdominal tenderness with guarding and rebound (peritonism); cervical motion (excitation) tenderness on vaginal examination; a tender adnexal mass with a uterus smaller than expected for dates; with rupture - pallor, tachycardia, hypotension and shock, shoulder-tip pain and a full, tender pouch of Douglas."),
    it("5. Mention two relevant blood test to be done for this patient.", 3,
       [("Complete blood count/ haemoglobin and platelets", 1), ("Blood group, Rh type and cross-match", 1),
        ("Others for hypertension/ mole: serum beta-hCG, renal and liver function tests, coagulation profile (with urine protein)", 1)],
       """1. Complete blood count - haemoglobin (blood loss) and platelets (low in severe pre-eclampsia/ HELLP). 2. Blood grouping, Rh typing and cross-matching (for transfusion and anti-D). Because of her high blood pressure and possible molar pregnancy also: serum beta-hCG, liver and renal function tests, coagulation profile, with urine for protein and an ultrasound scan."""),
    it("6. Define heterotopic pregnancy.", 2,
       [("Simultaneous intrauterine and ectopic (usually tubal) pregnancy", 1.5), ("Rare naturally (about 1 in 30,000), more common after assisted reproduction (IVF/ ovulation induction)", 0.5)],
       "Heterotopic pregnancy is the coexistence of an intrauterine pregnancy and an ectopic pregnancy (usually tubal) at the same time. It is rare in natural conception (about 1 in 30,000) but much commoner after assisted reproduction such as IVF or ovulation induction."),
    it("7. What drug and dose is used for the treatment of Rh negative mothers and when?", 3,
       [("Drug: anti-D immunoglobulin, IM, to Rh-negative non-sensitised (indirect Coombs negative) mother", 1),
        ("Dose: 300 µg (1500 IU) after delivery of an Rh-positive baby; 50 µg after abortion/ ectopic before 12 weeks (300 µg after 12 weeks); 300 µg antenatal prophylaxis at 28 weeks where used", 1),
        ("When: within 72 hours of delivery or a sensitising event (abortion, ectopic, APH, amniocentesis, external cephalic version, trauma)", 1)],
       """Anti-D immunoglobulin (Rh immune globulin) is given intramuscularly to an Rh-negative woman who is not already sensitised (indirect Coombs test negative). Dose: 300 µg (1500 IU) after the birth of an Rh-positive baby (more if the Kleihauer test shows a large feto-maternal haemorrhage); after abortion or ectopic pregnancy - 50 µg before 12 weeks and 300 µg after 12 weeks; routine antenatal prophylaxis of 300 µg at 28 weeks where the programme uses it. Timing: within 72 hours of delivery or of any sensitising event (abortion, ectopic pregnancy, antepartum haemorrhage, amniocentesis, external cephalic version, abdominal trauma)."""),
    it("8. Define antepartum haemorrhage.", 2,
       [("Bleeding from or into the genital tract after the period of viability (after 20 weeks, or 24/28 weeks by some definitions) and before the birth of the baby", 2)],
       "Antepartum haemorrhage is bleeding from or into the genital tract occurring after the period of viability (from 20 weeks in WHO usage; 24 or 28 weeks in some guidelines) and before the birth of the baby."),
    it("9. Mention three causes of antepartum hemorrhage.", 3,
       [("Placenta praevia", 1), ("Abruptio placentae (accidental haemorrhage)", 1), ("Local/ other: vasa praevia, cervical/ vaginal lesions (polyp, cervicitis, carcinoma), uterine rupture, show of labour, unexplained", 1)],
       "1. Placenta praevia. 2. Abruptio placentae (accidental haemorrhage). 3. Other causes: vasa praevia, local lesions of the cervix and vagina (cervical polyp, ectropion, cervicitis, carcinoma, trauma), uterine rupture, a heavy 'show' of labour, and unexplained (indeterminate) bleeding."),
    it("10. How will you manage this patient including investigations?", 10,
       [("Resuscitation: call for help, ABC, two large-bore IV cannulae, fluids, blood cross-match and transfusion, vital signs and urine output monitoring", 2.5),
        ("Investigations: CBC, platelets, blood group/ Rh, cross-match, coagulation profile, RFT, LFT, urine protein, beta-hCG, ultrasound (gestational age, viability, retained products, mole, placental site)", 2.5),
        ("Control severe BP: labetalol IV/ hydralazine IV/ oral nifedipine to about 140-150/90-100; MgSO4 if severe pre-eclampsia features", 2),
        ("Definitive: early pregnancy - evacuate the uterus (MVA/ suction evacuation, misoprostol), oxytocin; mole - suction evacuation and hCG follow-up; >20 weeks - stabilise and deliver; anti-D if Rh negative; antibiotics if septic; counselling, contraception/ follow-up", 3)],
       """Immediate care: call for senior help; assess airway, breathing and circulation; insert two large-bore IV cannulae, start crystalloids and send blood for group, Rh and cross-match; transfuse if heavily bleeding or in shock; monitor pulse, BP, respiration, SpO2, bleeding and urine output (catheter).
Investigations: CBC (haemoglobin, platelets), blood group and Rh, cross-match, coagulation profile (PT, aPTT, fibrinogen), renal function, liver enzymes, uric acid, urine for protein; serum beta-hCG; pelvic/ obstetric ultrasound to determine gestational age, viability, retained products, molar ('snowstorm') pattern and placental site.
Blood pressure: 160/110 mmHg is severe-range and must be lowered promptly - labetalol IV (20 mg, then 40-80 mg every 10 minutes, maximum 300 mg), hydralazine 5 mg IV, or oral nifedipine 10 mg - to about 140-150/90-100 mmHg; give magnesium sulphate for seizure prophylaxis if there are features of severe pre-eclampsia.
Definitive treatment depends on gestation:
- Early pregnancy (inevitable/ incomplete abortion): evacuate the uterus - manual vacuum aspiration or suction evacuation (or misoprostol if appropriate), with oxytocin to contract the uterus; send tissue for histology. If a molar pregnancy is confirmed: suction evacuation, chest X-ray and serial beta-hCG follow-up, with contraception during follow-up.
- Beyond 20 weeks (abruption with pre-eclampsia): stabilise, then deliver - usually vaginally after amniotomy and oxytocin, caesarean section for maternal or foetal indications; be ready for PPH and DIC.
Also: anti-D immunoglobulin if Rh negative; antibiotics if there are signs of infection; analgesia; postpartum/ post-abortion monitoring of BP; counselling, family planning and follow-up for hypertension."""),
    it("11. What is HELLP syndrome?", 3,
       [("Haemolysis, Elevated Liver enzymes, Low Platelets", 1.5), ("Severe form/ complication of pre-eclampsia (may occur without marked hypertension), presents with epigastric/ RUQ pain, nausea, malaise", 0.5),
        ("Criteria/ significance: LDH ≥600 IU/L or schistocytes, AST/ALT about twice normal, platelets <100,000/µL; risks DIC, liver rupture, abruption, renal failure - treat by stabilising and delivery", 1)],
       """HELLP syndrome is a severe variant of pre-eclampsia characterised by Haemolysis, Elevated Liver enzymes and Low Platelets. It usually occurs in the third trimester or soon after delivery and presents with epigastric or right upper quadrant pain, nausea, vomiting and malaise; hypertension and proteinuria may be mild. Laboratory criteria (Tennessee): haemolysis (schistocytes on smear, LDH 600 IU/L or more, raised bilirubin), AST or ALT about twice the upper limit of normal, and platelets below 100,000/µL. It can lead to DIC, placental abruption, liver haematoma or rupture, renal failure and maternal and foetal death. Management is to stabilise the mother (BP control, magnesium sulphate, blood products) and deliver."""),
    it("12. What is the drug used for the treatment of eclampsia, dosage and route, mechanism of action, side effects, and treatment of the side effect.", 10,
       [("Drug: magnesium sulphate (MgSO4)", 1),
        ("Dosage and route: Pritchard - loading 4 g IV (20% solution over 5-15 min) plus 10 g IM (5 g each buttock), maintenance 5 g IM 4-hourly alternate buttocks; or Zuspan - 4-6 g IV loading then 1-2 g/h IV infusion; continue 24 h after delivery or last fit; extra 2 g IV if fits recur", 3),
        ("Mechanism: calcium antagonist/ NMDA receptor blocker - reduces neuronal excitability and raises seizure threshold, cerebral vasodilatation reducing cerebral vasospasm/ ischaemia, reduces acetylcholine release at neuromuscular junction", 2),
        ("Side effects: flushing, warmth, nausea, injection pain; toxicity - loss of patellar reflex, respiratory depression, oliguria-related accumulation, hypotension, cardiac arrest; monitor reflexes, RR ≥16, urine ≥30 mL/h", 2),
        ("Treatment of toxicity: stop MgSO4, calcium gluconate 10% 10 mL (1 g) IV slowly over 10 minutes, oxygen/ ventilatory support", 2)],
       """Drug: magnesium sulphate (MgSO4), the drug of choice for preventing and treating eclamptic seizures.
Dosage and route: Pritchard (IM) regimen - loading dose 4 g IV as a 20% solution over 5-15 minutes, followed immediately by 10 g of 50% solution deep IM (5 g in each buttock, with 1 mL 2% lignocaine); maintenance 5 g IM every 4 hours in alternate buttocks. Zuspan (IV) regimen - 4-6 g IV loading over 15-20 minutes, then 1-2 g per hour by IV infusion. Continue for 24 hours after delivery or after the last seizure, whichever is later. If seizures recur, give a further 2 g IV (2-4 g depending on weight) over 5 minutes.
Mechanism of action: magnesium is a physiological calcium antagonist and blocks NMDA (glutamate) receptors, reducing neuronal excitability and raising the seizure threshold; it causes cerebral vasodilatation, relieving cerebral vasospasm and ischaemia, and protects the blood-brain barrier; at the neuromuscular junction it reduces acetylcholine release.
Side effects: flushing, feeling of warmth, sweating, nausea, vomiting, headache, pain at the injection site, mild hypotension. Toxicity (therapeutic level about 4-7 mEq/L): loss of patellar reflex (above about 10 mEq/L), respiratory depression and arrest (about 15 mEq/L), cardiac conduction defects and cardiac arrest (above about 25 mEq/L); toxicity is more likely with oliguria because magnesium is excreted by the kidneys. Before each dose check that the patellar reflex is present, respiratory rate is at least 16/min and urine output at least 30 mL/hour (100 mL in 4 hours).
Treatment of the side effect (toxicity): stop magnesium sulphate; give the antidote calcium gluconate 1 g (10 mL of 10% solution) IV slowly over 10 minutes; give oxygen and support breathing (bag-mask ventilation or intubation if respiratory arrest); monitor until reflexes and breathing recover.""",
       ),
])
Q += case("mbbs2021", 2, T, C2, items=[
    it("1. Write two differential diagnoses for the above patient?", 6,
       [("Pulmonary tuberculosis - cough >2 weeks, weight loss, fever, no response to antibiotics, pallor", 3),
        ("Carcinoma of the lung (bronchogenic carcinoma) - smoker >10 years, 40 years, weight loss, unresolved left-sided signs (others accepted: unresolved pneumonia/ lung abscess, bronchiectasis, COPD exacerbation)", 3)],
       """1. Pulmonary tuberculosis: productive cough for 20 days (more than two weeks), weight loss, low-grade fever, pallor and no improvement with ordinary antibiotics are typical of TB, the commonest cause of this picture in Bhutan.
2. Carcinoma of the lung (bronchogenic carcinoma): a 40-year-old man who has smoked for more than 10 years, with weight loss and persistent localised crepitations on the left side (possibly post-obstructive pneumonia) that do not resolve with antibiotics.
Other differentials: unresolved pneumonia or lung abscess, bronchiectasis, and chronic obstructive pulmonary disease with infection. Investigations (sputum for AFB and Xpert MTB/RIF, chest X-ray, and CT/ bronchoscopy if needed) separate them."""),
    it("2. What is presumptive TB?", 6,
       [("Definition (WHO): a patient who presents with symptoms or signs suggestive of TB (formerly 'TB suspect')", 2),
        ("Symptoms/ signs: cough of 2 weeks or more (any duration in PLHIV), fever, night sweats, weight loss, haemoptysis, chest pain, loss of appetite; in children - persistent cough, fever, failure to thrive", 2),
        ("Action: must be evaluated - sputum for rapid molecular test (Xpert MTB/RIF) or smear, chest X-ray; contacts and high-risk groups (PLHIV, diabetics, prisoners) screened", 2)],
       """Presumptive TB (the WHO 2013 term replacing 'TB suspect') refers to a patient who presents with symptoms or signs suggestive of TB. For pulmonary TB the main symptom is a cough of two weeks or more (cough of any duration in people living with HIV), often with fever, night sweats, weight loss, loss of appetite, haemoptysis, chest pain or breathlessness; in children - persistent cough, fever and failure to thrive. Presumptive extrapulmonary TB depends on the site (e.g. chronic lymph node swelling, signs of meningitis). Every person with presumptive TB must be evaluated: sputum examined by a WHO-recommended rapid molecular test (Xpert MTB/RIF) or smear microscopy, and chest X-ray, with further tests as needed. Contacts of TB patients and high-risk groups (people with HIV, diabetes, malnutrition, prisoners) should be actively screened."""),
    it("3. Define bacteriologically confirmed TB case.", 8,
       [("Definition: a patient from whom a biological specimen is positive by smear microscopy, culture or a WHO-approved rapid diagnostic test (e.g. Xpert MTB/RIF)", 3),
        ("All such cases are notified whether or not treatment has started; applies to pulmonary and extrapulmonary specimens (e.g. sputum, CSF, pus, lymph node aspirate)", 2),
        ("Contrast with clinically diagnosed TB: not bacteriologically confirmed but diagnosed by a clinician (X-ray, histology, clinical features) and given a full course of treatment; reclassified if later confirmed", 2),
        ("Importance: infectiousness, monitoring (follow-up smears), drug resistance testing (rifampicin resistance), outcome definitions (cured)", 1)],
       """A bacteriologically confirmed TB case is one from whom a biological specimen is positive by smear microscopy, culture or a WHO-approved rapid diagnostic test such as Xpert MTB/RIF (WHO definitions, 2013). All such cases should be notified, whether or not treatment has begun. The specimen may be sputum (pulmonary TB) or a specimen from another site (CSF, pleural fluid, pus, lymph node aspirate, urine - extrapulmonary TB).
It is contrasted with a clinically diagnosed TB case: a patient who does not fulfil the criteria for bacteriological confirmation but has been diagnosed with active TB by a clinician who has decided to give a full course of treatment - for example on the basis of chest X-ray abnormalities, suggestive histology or extrapulmonary disease without laboratory confirmation. If a clinically diagnosed case is later found bacteriologically positive, it is reclassified as bacteriologically confirmed.
The distinction matters because bacteriologically confirmed pulmonary cases are the most infectious, need follow-up sputum examinations, should have rifampicin resistance tested (Xpert), and only they can have the treatment outcome 'cured'."""),
    it("4. Write three characteristics of CSF TB meningitis.", 6,
       [("Appearance and pressure: raised opening pressure; clear or slightly turbid, cobweb clot on standing", 1.5),
        ("Cells: moderately raised, about 50-500/mm3, mainly lymphocytes (neutrophils early)", 1.5),
        ("Biochemistry: high protein (1-5 g/L), low glucose (<50% of blood glucose), low chloride", 1.5),
        ("Microbiology: AFB on Ziehl-Neelsen smear (low yield), Xpert MTB/RIF (Ultra), culture positive; raised ADA", 1.5)],
       """1. Appearance and pressure: raised opening pressure; the fluid is clear or slightly turbid and forms a fine 'cobweb' clot (pellicle) on standing.
2. Cells: a moderate rise in white cells, usually 50-500 per mm3, mainly lymphocytes (neutrophils may predominate very early).
3. Biochemistry: markedly raised protein (usually 1-5 g/L, higher with spinal block) and low glucose (less than 50% of the simultaneous blood glucose); chloride is often low.
Microbiology: acid-fast bacilli on Ziehl-Neelsen stain (low yield), positive Xpert MTB/RIF (Ultra) and culture for Mycobacterium tuberculosis; adenosine deaminase (ADA) is raised."""),
    it("5. Define Multi drug resistant TB?", 6,
       [("MDR-TB: TB caused by M. tuberculosis resistant to at least isoniazid and rifampicin (the two most powerful first-line drugs)", 3),
        ("Related terms: RR-TB (rifampicin resistant, treated as MDR), pre-XDR (MDR/RR plus a fluoroquinolone), XDR-TB (plus bedaquiline and/or linezolid - WHO 2021)", 1.5),
        ("Causes and diagnosis/ treatment: inadequate/ irregular treatment, primary transmission; diagnosed by Xpert MTB/RIF, line probe assay, culture DST; treated with second-line regimens (e.g. BPaLM/ longer regimens)", 1.5)],
       """Multidrug-resistant TB (MDR-TB) is TB caused by Mycobacterium tuberculosis that is resistant to at least isoniazid and rifampicin, the two most powerful first-line anti-TB drugs.
Related definitions: rifampicin-resistant TB (RR-TB) - resistance to rifampicin detected, with or without other resistance; it is treated as MDR-TB. Pre-extensively drug-resistant TB (pre-XDR-TB) - MDR/RR-TB also resistant to any fluoroquinolone. Extensively drug-resistant TB (XDR-TB, WHO 2021) - MDR/RR-TB resistant to a fluoroquinolone and to at least one of bedaquiline or linezolid.
MDR-TB arises from incomplete or irregular treatment, wrong regimens or poor-quality drugs (acquired resistance), or by transmission from a person with MDR-TB (primary resistance). It is detected by Xpert MTB/RIF (rifampicin resistance), line probe assay and culture-based drug susceptibility testing, and treated with second-line regimens (e.g. the six-month BPaLM regimen or longer regimens) under the national programme with close monitoring."""),
    it("6. In children, what are the four cardinal symptoms of TB? Describe them.", 10,
       [("Persistent cough: cough for more than 2 weeks that is not improving (not responding to antibiotics/ bronchodilators)", 2.5),
        ("Persistent fever: fever (>38 °C) for more than 2 weeks after common causes (malaria, pneumonia) excluded", 2.5),
        ("Weight loss/ failure to thrive: documented weight loss or failure to gain weight, falling across growth chart centiles, not responding to nutritional rehabilitation", 2.5),
        ("Fatigue/ reduced playfulness: less active, lethargic, tired, not playing as before", 2.5)],
       """The four cardinal symptoms of TB in children (WHO and national guidance) are:
1. Persistent cough: a cough lasting more than two weeks that is not improving and has not responded to antibiotics or other treatment (e.g. for asthma).
2. Persistent fever: fever of more than 38 °C for more than two weeks, after common causes such as malaria, pneumonia or urinary infection have been excluded.
3. Weight loss or failure to thrive: documented weight loss, or failure to gain weight, with the child falling across centiles on the growth chart, especially if not responding to nutritional rehabilitation (or deworming and feeding).
4. Fatigue or reduced playfulness: the child becomes tired, lethargic and less active, and does not play as before.
A child with these symptoms, especially with a history of contact with an adult with TB, should be evaluated for TB (clinical examination, chest X-ray, sputum or gastric aspirate/ stool Xpert, tuberculin skin test, and HIV testing)."""),
    it("7. What are the features of TB lymphadenitis in children?", 8,
       [("Site/ onset: most often cervical (anterior/ posterior triangle) nodes, unilateral or bilateral; slow, painless enlargement over weeks (>4 weeks), nodes >2 cm", 2),
        ("Stages/ examination: firm, discrete then matted (periadenitis), non-tender; caseation and softening - fluctuant cold abscess; skin involvement - discharging sinus (scrofuloderma)", 3),
        ("Systemic: may have fever, weight loss, night sweats; contact history; may coexist with pulmonary TB", 1.5),
        ("Diagnosis: fine-needle aspiration - caseous material, AFB/ Xpert, granulomas on cytology/ biopsy; tuberculin test positive; chest X-ray", 1.5)],
       """Tuberculous lymphadenitis (scrofula) is the commonest extrapulmonary TB in children.
Site and onset: usually the cervical nodes (anterior or posterior triangle), less often axillary or other groups; unilateral or bilateral; slow, painless enlargement over more than four weeks, typically to more than 2 cm, not responding to antibiotics.
Clinical stages: (1) enlarged, firm, discrete mobile nodes; (2) periadenitis - nodes matted together and fixed; (3) central caseation and softening - a fluctuant 'cold abscess' (not hot or very tender); (4) collar-stud abscess when pus breaks through the deep fascia; (5) skin breakdown with chronic discharging sinuses and scarring (scrofuloderma).
Systemic features: may have low-grade fever, weight loss, poor appetite and night sweats, a history of contact with an adult with TB, and coexisting pulmonary TB.
Diagnosis: fine-needle aspiration (caseous material, acid-fast bacilli, Xpert MTB/RIF, granulomas with Langhans giant cells on cytology) or excision biopsy; positive tuberculin skin test; chest X-ray for lung disease. Treatment is with the standard anti-TB regimen."""),
])
PATTERN = STANDARD
