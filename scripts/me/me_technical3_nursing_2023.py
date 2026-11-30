"""ME Technical Paper III (Subject Specialisation Paper), Nursing, BCSE 2023 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2025 Nursing paper (the latest), so it is ADDED to the pattern.
Replaced by new MCQs (marked new): 1 (1000 ml at 150 ml/h = 6 h 40 min - no option is correct), 7 (Stevens-Johnson
syndrome and folate deficiency both listed effects of phenytoin), 8 (no correct advice among the options - stopping
smoking is the answer), 15 (two responses defensible), 26 (Valsalva vs deep breath-hold - protocols differ).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Nursing): BCSE 2023, batch 1"
GROUP_TAG = "nursing2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "nursing"
ADDS_TO_PAPER = True  # 2025 is the latest Nursing paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Nursing"

MCQ = r"""[
{
"n": 1,
"stem": "Mr. Leki has been prescribed 1 litre of Normal Saline Solution. The rate has been set to 150ml/hr. How long will the infusion take?",
"opts": [
"5 hours 20 minutes",
"4 hours 40 minutes",
"6 hours 10 minutes",
"6 hours 36 minutes"
]
},
{
"n": 2,
"stem": "Mrs. Lhamo has been admitted in the hospital due to edema of her thighs. One of her medications was Furosemide 40 mg tablets to be administered once daily. What should be done prior to administering Furosemide?",
"opts": [
"Check patient’s blood pressure and withhold Furosemide if it is low.",
"Check patients ‘pupils and withhold Furosemide if it is contracted.",
"Swab patients wound and sent the sample to laboratory.",
"Assess each of the patient’s thigh by measuring it’s girth."
]
},
{
"n": 3,
"stem": "Mr. Dorji, a COPD patient is to be discharged from the hospital. As a nurse, which of the following interventions will you encourage him to prevent the progression of disease?",
"opts": [
"Cessation of smoking",
"Coughing exercise",
"Oxygen therapy",
"Breathing exercises"
]
},
{
"n": 4,
"stem": "Mr. Yonten, the son of Dema went to the station to see the nurse as she was complaining of severe pain in her pressure ulcer. What will be your initial action?",
"opts": [
"Check analgesia on the chart",
"Go immediately to see the patient",
"Inform him that you will come as soon as you can",
"Find the nurse in charge"
]
},
{
"n": 5,
"stem": "Dema has also been prescribed some medications for her gout. Which of the following health teaching will you advise her to do?",
"opts": [
"Have enough sunshine",
"Avoid Paracetamol",
"Increase fluid intake 2-3 litres per day",
"Avoid dairy products"
]
},
{
"n": 6,
"stem": "The nurse assists a patient with advance emphysema to the bathroom. The patient becomes extremely short of breath while returning to bed. The nurse should",
"opts": [
"increase his nasal oxygen to 6L/min.",
"place him in lateral Sim’s position.",
"encourage pursed-lip breathing.",
"have him breathe into a paper bag."
]
},
{
"n": 7,
"stem": "When administering Phenytoin to a child, the nurse should be aware that a toxic effect of phenytoin therapy is",
"opts": [
"Stephen Johnson Syndrome",
"Folate deficiency",
"Leukopenia aplastic anemia",
"Granulocytosis and nephrosis"
]
},
{
"n": 8,
"stem": "A 54-year-old patient is admitted in the hospital with a possible gastric ulcer. He is a heavy smoker. When discussing his smoking habits with him, the nurse should advise him to",
"opts": [
"smoke only once a day.",
"smoke only after meals.",
"chew gum instead.",
"smoke only during the day."
]
},
{
"n": 9,
"stem": "A patient who is diagnosed with COPD and was sent home with an oxygen prescription at 2 litres per minute. Upon the visit of the nurse, she has observed that patient is dyspneic, anxious and panicking. What would the nurse’s most immediate nursing action to relieve dyspnea?",
"opts": [
"Calmly instruct the patient to do deep breathing",
"Increase oxygen rate",
"Call emergency department for the ambulance",
"Tell the patient to calm down in a loud voice."
]
},
{
"n": 10,
"stem": "A wheeze is commonly heard on auscultation in which of the following conditions?",
"opts": [
"Acute Asthma",
"Pulmonary edema",
"Pnemothorax",
"Pleural effusion’"
]
},
{
"n": 11,
"stem": "A patient is prescribed Levothyroxine medication. Which of the following teaching should the nurse provide?",
"opts": [
"Take medication one hour before meal",
"Take medication with food",
"Take medication after meal",
"Can take medication either before or after meal"
]
},
{
"n": 12,
"stem": "A confused patient’s relative is requesting the nurse for fitting bed rail similar to what they have it in their house. What will the nurse do?",
"opts": [
"Ensure a bed rail is fixed",
"Let a competent person assess the risk and consider other factors before fixing a bed rail",
"Ignore the relative",
"Put patient’s bed on the floor"
]
},
{
"n": 13,
"stem": "Misoprostol can be used through",
"opts": [
"Sublingual",
"Vaginal",
"Both (a) and (b)",
"None of the above"
]
},
{
"n": 14,
"stem": "The overproduction of which hormone causes chloasma (melasma) in pregnancy?",
"opts": [
"Thyroid Stimulating Hormone",
"Melanocyte Stimulating Hormone",
"Gonadotrophin Stimulating Hormone",
"Corticotrophin Hormone"
]
},
{
"n": 15,
"stem": "An older adult patient diagnosed with sepsis becomes angry at the nurse and refuses oral care during the evening shift. The nurse reports this incident to the senior nurse. Which response by the senior nurse is appropriate?",
"opts": [
"We will talk to the patient about the issue together.",
"We do not have to provide oral care as the morning shift nurses have already provided oral care.",
"Please approach the patient for oral care later.",
"Do you want to go and approach the patient later or do you want me to approach the patient for oral care?"
]
},
{
"n": 16,
"stem": "Compression-ventilation ratio during CPR on adult victim is",
"opts": [
"15:2",
"30:2",
"30:1",
"15:1"
]
},
{
"n": 17,
"stem": "Absence of bowel sounds and abdominal distention after abdominal surgery indicates",
"opts": [
"Hemorrhage",
"Intussusception",
"Paralytic ileus",
"Flatulence"
]
},
{
"n": 18,
"stem": "Unwanted but unavoidable pharmacodynamics effects of a drug at the therapeutic dose is",
"opts": [
"Hypersensitivity",
"Toxic effects",
"Idiosyncrasy",
"Side effects"
]
},
{
"n": 19,
"stem": "Cauliflower-like warts on the external genitals are signs of",
"opts": [
"Human papilloma virus",
"Syphilis",
"Gonorrhea",
"Genital herpes"
]
},
{
"n": 20,
"stem": "Which of the following antitubercular drugs causes red-orange discoloration of urine?",
"opts": [
"Isoniazid",
"Rifampicin",
"Streptomycin",
"Ethambutol"
]
},
{
"n": 21,
"stem": "Cushings triad is a sign indicative of",
"opts": [
"Glucocorticoid over activity",
"Severe burns",
"Stress and trauma",
"Increased ICP"
]
},
{
"n": 22,
"stem": "Which finding would make the nurse suspect endometritis in a postpartum client?",
"opts": [
"Lochia rubra on postpartum day 2",
"Fever over 38°C, beginning postpartum day 3",
"Raised WBC count",
"Breast engorgement"
]
},
{
"n": 23,
"stem": "Which complication is most likely to be associated with twin pregnancy?",
"opts": [
"Maternal anemia",
"Post-term labor",
"Hemorrhoids",
"Gestational diabetes"
]
},
{
"n": 24,
"stem": "Which of the following is a hallmark sign characteristic of pemphigus?",
"opts": [
"Homan’s sign",
"Chvostek’s sign",
"Tousseau’s sign",
"Nikolsky’s sign"
]
},
{
"n": 25,
"stem": "A client’s nasogastric tube stops draining. Which appropriate action should the nurse take?",
"opts": [
"Clamp the tube",
"Pull the tube out approximately 2 inches",
"Irrigate the tube",
"Replace the tube"
]
},
{
"n": 26,
"stem": "While assisting the physician with the removal of a chest tube, the nurse instructs the client to",
"opts": [
"breathe out forcefully.",
"breathe in deeply.",
"exhale and bear down.",
"breathe normally."
]
},
{
"n": 27,
"stem": "Which of the following is isotonic solution?",
"opts": [
"0.45% normal saline",
"5% dextrose in water",
"10% dextrose in water",
"5% dextrose in 0.9% normal saline"
]
},
{
"n": 28,
"stem": "The effectiveness of tracheostomy suctioning is determined by",
"opts": [
"Respiratory rate",
"SPO2 level",
"Breath sounds",
"Capillary refill"
]
},
{
"n": 29,
"stem": "Which of the following neurological signs is the sensitive indicator of neurological status in an acute head injury?",
"opts": [
"Level of consciousness",
"Vital signs",
"Sensory function",
"Motor function"
]
},
{
"n": 30,
"stem": "A nurse is caring for a client with carbon monoxide poisoning from a suicide attempt. The nurse ensures which most-needed service is put in place for the client?",
"opts": [
"Pulmonary rehabilitation",
"Occupational therapy",
"Psychiatric consult",
"Neurological consult"
]
}
]"""
FIX = {10: {"opts": ["Acute asthma", "Pulmonary edema", "Pneumothorax", "Pleural effusion"]}}
KEY = {
    2: ("a", "Furosemide lowers BP: check it and withhold if hypotensive."), 3: ("a", "Stopping smoking is the most effective way to slow COPD."),
    4: ("b", "Severe pain needs immediate assessment of the patient."), 5: ("c", "Plenty of fluids helps excrete uric acid."),
    6: ("c", "Pursed-lip breathing reduces air trapping and dyspnoea."), 9: ("a", "Calm coaching of controlled breathing first; increasing O₂ in COPD risks CO₂ retention."),
    10: ("a", "Wheeze is typical of acute asthma (airway narrowing)."), 11: ("a", "Levothyroxine on an empty stomach, 30-60 min before breakfast."),
    12: ("b", "Bed rails need a risk assessment (entrapment, falls) by a competent person."), 13: ("c", "Misoprostol can be given sublingually or vaginally (also orally)."),
    14: ("b", "Melanocyte-stimulating hormone (with oestrogen/ progesterone) causes chloasma."), 16: ("b", "30:2 for adults."), 17: ("c", "Paralytic ileus."),
    18: ("d", "Side effects."), 19: ("a", "Genital warts (condylomata acuminata) are caused by HPV."), 20: ("b", "Rifampicin colours body fluids orange-red."),
    21: ("d", "Hypertension (wide pulse pressure), bradycardia and irregular breathing indicate raised ICP."), 22: ("b", "Fever >38 °C from day 3 suggests endometritis."),
    23: ("a", "Anaemia is common in twin pregnancy."), 24: ("d", "Nikolsky's sign."), 25: ("c", "Irrigate the tube (per order) to restore patency."),
    27: ("b", "5% dextrose in water is isotonic in the bag (it becomes hypotonic once glucose is metabolised)."), 28: ("c", "Clear breath sounds show effective suctioning."),
    29: ("a", "Level of consciousness is the most sensitive indicator."), 30: ("c", "A suicide attempt needs a psychiatric consultation."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "1,000 ml of normal saline is to run at 125 ml/hour. How long will the infusion take?", ["6 hours", "8 hours", "10 hours", "12 hours"], "b",
            "1000 ÷ 125 = 8 hours."),
    new_mcq(2, T, "A common side effect of long-term phenytoin therapy that needs good oral hygiene is", ["gingival hyperplasia", "hair loss", "weight loss", "hearing loss"], "a",
            "Phenytoin causes gum overgrowth; regular brushing and dental care reduce it."),
    new_mcq(3, T, "The best advice for a patient with a peptic ulcer who smokes is to", ["stop smoking completely", "smoke only after meals", "switch to chewing tobacco", "smoke only in the morning"], "a",
            "Smoking delays ulcer healing and increases recurrence."),
    new_mcq(4, T, "A patient refuses a nursing procedure. The nurse's first action should be to", ["explore the reason for refusal and explain the procedure", "perform it anyway", "ignore the patient", "document only and never offer again"], "a",
            "Respect autonomy: find out why, give information, then document and inform the team."),
    new_mcq(5, T, "After chest tube removal, the site is immediately covered with", ["an occlusive (airtight) dressing", "a dry gauze left open at the edges", "nothing", "a wet saline pack"], "a",
            "An occlusive dressing (e.g. petroleum gauze) prevents air entering the pleural space."),
    saq(1, T, """Write short answers for the following questions on Healthcare Associated Infections (HCAIs).
a) Define Healthcare Associated Infections (HCAIs) and list down two of the HCAIs. (2 marks)
b) List down the risk factors for acquiring HCAIs. (3 marks)""",
        [("a) Infection acquired while receiving care in a health facility, not present/ incubating on admission (appearing ≥48 h after admission or after discharge); e.g. CAUTI, CLABSI, VAP, surgical site infection, C. difficile", 2),
         ("b) Patient: extremes of age, immunosuppression, chronic disease, malnutrition, long stay; invasive devices (catheters, lines, ventilators), surgery; poor hand hygiene, overcrowding, antibiotic misuse, poor environmental cleaning", 3)],
        """a) HCAIs are infections that a patient acquires while receiving health care (in hospital or other facility) that were not present or incubating at admission - usually appearing 48 hours or more after admission or soon after discharge. Examples: catheter-associated urinary tract infection, surgical site infection (also ventilator-associated pneumonia, central line bloodstream infection).
b) Patient factors: very young or old age, weakened immunity (diabetes, cancer, steroids), malnutrition, severe illness, long hospital stay. Care factors: invasive devices (urinary catheters, IV and central lines, ventilators), surgery and wounds, poor hand hygiene, inadequate sterilisation and cleaning, overcrowding and understaffing, and overuse of antibiotics (resistant organisms)."""),
    saq(2, T, """Answer questions on Visual Acuity.
a) Define visual acuity and name the tool used for assessing Visual Acuity. (3 marks)
b) What does a Visual Acuity of 6/60 mean? (2 marks)""",
        [("a) Sharpness/ clarity of vision - ability to see fine detail at a distance; Snellen chart (also LogMAR, E chart, Landolt C)", 3), ("b) Person sees at 6 m what a normal eye sees at 60 m - severe visual impairment (only the top letter); (blindness threshold <3/60)", 2)],
        """a) Visual acuity is the sharpness or clarity of vision - the ability of the eye to distinguish fine detail at a given distance. It is assessed with a Snellen chart at 6 metres (also LogMAR, tumbling E or Landolt C charts for those who cannot read).
b) The person can read at 6 metres what a person with normal vision can read at 60 metres - usually only the top letter of the chart; this is severe visual impairment."""),
    saq(3, T, """Answer the following questions on Nursing Process.
a) List the five phases of nursing process. (1 mark)
b) Differentiate between objective and subjective data with examples. (2 marks)
c) Describe the methods of data collection in nursing assessment. (2 marks)""",
        [("a) Assessment, diagnosis, planning, implementation, evaluation", 1), ("b) Subjective: what the patient says/ feels (pain, nausea - 'I feel dizzy'); objective: observed/ measured by nurse (BP, temperature, wound size, lab results)", 2),
         ("c) Interview/ health history, observation, physical examination (inspection, palpation, percussion, auscultation), review of records/ diagnostic results, family/ other health team", 2)],
        """a) Assessment, nursing diagnosis, planning, implementation and evaluation.
b) Subjective data are what the patient (or family) tells you - feelings and symptoms that cannot be measured, e.g. 'I have a headache', nausea, anxiety. Objective data are observed or measured by the nurse - e.g. BP 150/90, temperature 38.5 °C, a 3 cm wound, laboratory results.
c) Interview/ nursing history (talking with the patient and family), observation, physical examination (inspection, palpation, percussion, auscultation, vital signs), and review of medical records, laboratory and diagnostic reports and information from other health team members."""),
    saq(4, T, """Write short answers for the questions on medications.
a) Define the following terms: (i) Pharmacodynamics (ii) Drug half-life (iii) Biotransformation. (3 marks)
b) Identify the sites of intradermal and intramuscular injections. (2 marks)""",
        [("a) Pharmacodynamics - what the drug does to the body (mechanism, effects); half-life - time for plasma concentration to fall by half; biotransformation - chemical alteration (metabolism) of a drug, mainly in liver, into metabolites", 3),
         ("b) Intradermal: inner forearm, upper back below scapula, upper arm (BCG - deltoid insertion); IM: deltoid, vastus lateralis, ventrogluteal, dorsogluteal (rectus femoris)", 2)],
        """a) (i) Pharmacodynamics is the study of what a drug does to the body - its mechanism of action and effects at receptors and tissues. (ii) Drug half-life is the time taken for the plasma concentration (or amount in the body) of a drug to fall by half. (iii) Biotransformation is the chemical alteration of a drug in the body (mainly by liver enzymes) into metabolites, usually more water-soluble for excretion.
b) Intradermal: inner surface of the forearm (e.g. Mantoux test), upper back below the scapula, and the upper arm over the deltoid insertion (BCG). Intramuscular: deltoid, vastus lateralis (preferred in infants), ventrogluteal and dorsogluteal sites (also rectus femoris)."""),
]
C1 = """CASE I
Mr. Pempa is a 71-year-old male with a history of type 2 diabetes for the past 15 years. He has a sedentary lifestyle and a BMI of 32. Mr. Pempa has a history of poor glycemic control with frequent episodes of hyperglycemia and occasional non-adherence to his diabetic medications due to forgetfulness. He presents to the clinic with a complaint of a non-healing ulcer on his left foot for the past 2 weeks. Upon assessment, Mr. Pempa's vital signs are: BP 136/84 mmHg, HR 74 beats per minute, RR 22 breaths per minute, and temperature 98.2 °F.
He appears anxious and in mild distress due to the pain from the foot ulcer. His left foot is swollen, erythematous, and warm to the touch, with a deep, irregularly-shaped ulcer measuring approximately 2.5 cm x 4 cm on the plantar surface. There is purulent drainage with a foul odor, and the surrounding skin is macerated. Mr. Pempa has diminished sensation in his left foot and a weak dorsalis pedis pulse. His laboratory results show an elevated fasting blood glucose level of 220 mg/dL and a hemoglobin A1C level of 8.5%."""
C2 = """CASE II
Mr. Leki, a 62-year-old male, presents to the Emergency Department (ED) on the evening of 8th August 2023 with urinary hesitancy, burning sensation and a fever at home of 101.6 °F. His wife states "he just doesn't seem like himself". Upon further assessment, Mr. Leki is weak, his face is flushed, his skin is warm and dry. He is oriented to person and place, but stated that the year is 1990. His vitals were: BP 99/60 mmHg, HR 92 bpm and regular, RR 28/min, SpO2 93% (room air), Temp 38.9 °C. The treating doctor orders blood tests, urine tests and prescribes 1 litre of Normal Saline bolus (stat) and injection Vancomycin 1500 mg (stat).
All blood and urine tests are completed and the nurse initiates the fluid bolus. She is still waiting for the Vancomycin to arrive from the pharmacy. She notices that the patient is drowsier. He is now only oriented to self and feels warmer. Repeat vital signs: BP 86/50 mmHg, MAP 62 mmHg, HR 108 bpm, RR 36/min, SpO2 88% (room air), Temp 39.3 °C. The urine sample is cloudy with sediment and is sent to the laboratory. Lab results: WBC 22,000/mcL, lactic acid 3.6 mmol/L, pH 7.22, pCO2 30 mmHg, HCO3 16 mEq/L, pO2 64 mmHg.
Mr. Leki responds well to the first litre of fluids, and antibiotics are initiated within an hour of arrival. The treating physician places an arterial line and central line to initiate vasopressors and orders a norepinephrine infusion titrated to keep MAP > 65 mmHg. The patient is transferred to ICU. After 2 days in the ICU, following norepinephrine and a total of two litres of Normal Saline, his blood pressure is stable, MAP 67 mmHg; he is alert and oriented to person, place and time. His blood and urine cultures were positive for bacterial growth. He has received multiple doses of Vancomycin and antibiotics targeted to the specific infection, is being weaned off vasopressors and is transferred out of the ICU."""
Q += case("nursing2023", 1, T, C1, items=[
    ("1. What are the risk factors for the development of diabetic foot ulcer in Mr. Pempa? What are the signs and symptoms of the diabetic foot ulcer in Mr. Pempa?", 10,
     [("Risk factors: long-standing diabetes (15 years), poor glycaemic control (HbA1c 8.5%, FBG 220), peripheral neuropathy (diminished sensation), peripheral arterial disease (weak dorsalis pedis), obesity (BMI 32), sedentary life, age 71, non-adherence", 5),
      ("Signs and symptoms: deep plantar ulcer 2.5 × 4 cm, swelling, erythema, warmth, purulent foul-smelling drainage, macerated skin, pain, reduced sensation, weak pulse, anxiety", 5)],
     "Risk factors: diabetes for 15 years with poor glycaemic control (fasting glucose 220 mg/dL, HbA1c 8.5%) and missed medicines; peripheral neuropathy (diminished sensation, so injuries go unnoticed); peripheral arterial disease (weak dorsalis pedis pulse, poor healing); obesity (BMI 32) and sedentary lifestyle increasing pressure and poor circulation; older age (71). Signs and symptoms: a deep, irregular 2.5 × 4 cm ulcer on the plantar surface for 2 weeks; swelling, redness and warmth (cellulitis/ infection); purulent, foul-smelling discharge; macerated surrounding skin; pain and distress; reduced sensation and weak pulse."),
    ("2. What other assessments should the nurse prioritize for Mr. Pempa's diabetic foot ulcer management? Describe how they will be assessed.", 10,
     [("Wound assessment: size, depth, base, exudate, odour, edges, probe to bone, photos, grading (Wagner)", 3), ("Neurovascular: monofilament/ vibration sensation; pulses, capillary refill, ABI/ Doppler", 3),
      ("Infection/ systemic: temperature, WBC, CRP, wound culture, X-ray for osteomyelitis; glycaemic monitoring (blood glucose chart)", 2), ("Pain score, nutrition, mobility/ footwear, knowledge and adherence, psychosocial (anxiety), other foot", 2)],
     "Wound assessment: measure length, width and depth, look at the wound bed (granulation, slough, necrosis), amount and type of exudate, odour, edges and surrounding skin, probe to bone, photograph and grade (e.g. Wagner). Neurological: 10 g monofilament and tuning fork sensation testing. Vascular: palpate dorsalis pedis and posterior tibial pulses, capillary refill, skin colour and temperature, ankle-brachial index or Doppler. Infection: temperature and vital signs, white cell count, CRP, wound swab or tissue culture, foot X-ray for osteomyelitis. Blood glucose monitoring (before meals and at bedtime) and HbA1c. Also pain score, nutritional status, footwear and mobility, the other foot, knowledge and adherence (forgetfulness), and anxiety."),
    ("3. List five nursing diagnoses for Mr. Pempa's diabetic foot ulcer management.", 5,
     [("Five (1 each), e.g.: impaired skin/ tissue integrity; risk for spread of infection/ infection; acute pain; ineffective peripheral tissue perfusion; unstable blood glucose level; impaired physical mobility; deficient knowledge/ ineffective health management; anxiety", 5)],
     "(1) Impaired tissue integrity related to diabetic neuropathy and infection, as evidenced by a deep plantar ulcer. (2) Infection (risk of spreading infection/ sepsis) related to hyperglycaemia and open wound. (3) Acute pain related to infected foot ulcer. (4) Ineffective peripheral tissue perfusion related to peripheral arterial disease (weak pulse). (5) Risk for unstable blood glucose / ineffective health management related to forgetfulness and non-adherence (also anxiety and impaired mobility)."),
    ("4. What nursing interventions would be appropriate for Mr. Pempa's diabetic foot ulcer management?", 5,
     [("Wound care: aseptic dressing, moist wound healing, assist debridement, manage exudate/ maceration; off-loading (rest, no weight-bearing, special footwear)", 2), ("Give antibiotics/ insulin as ordered, monitor blood glucose, vital signs and signs of sepsis; pain relief", 2), ("Elevate/ positioning, nutrition, reminders for medicines, psychological support, referrals", 1)],
     "Perform aseptic wound care with appropriate moist dressings as ordered, keeping surrounding skin dry; assist with debridement; off-load the foot (bed rest, no weight bearing, cast or special shoe); give antibiotics and insulin/ oral agents as prescribed and monitor blood glucose; monitor vital signs and signs of spreading infection or sepsis; manage pain; position and protect the foot, check the other foot; ensure good nutrition (protein, controlled carbohydrate); set up medicine reminders (pill box, family help); reassure and support the patient; coordinate referrals."),
    ("5. What patient education should the nurse provide to Mr. Pempa regarding diabetic foot ulcer management?", 10,
     [("Glycaemic control: medicine adherence (reminders), diet, glucose monitoring, follow-up", 3), ("Daily foot care: inspect feet (mirror/ family), wash and dry between toes, moisturise (not between toes), nail care, never walk barefoot, proper footwear/ socks, avoid heat pads", 4),
      ("Wound care and off-loading at home, recognise signs of infection and seek help early, stop smoking, weight loss/ activity, regular podiatry/ eye/ kidney checks", 3)],
     "Control blood sugar: take medicines regularly using a pill box, phone alarm or family help; follow a diabetic diet; check glucose at home; attend follow-up. Daily foot care: inspect both feet every day (use a mirror or ask family) for cuts, blisters and redness; wash in lukewarm water and dry carefully, especially between the toes; moisturise dry skin but not between toes; cut nails straight across; never walk barefoot; wear well-fitting shoes and clean socks and check inside shoes; avoid hot water bottles. Ulcer care: keep the dressing clean and dry, follow off-loading advice, report increasing redness, swelling, pain, discharge, fever or smell immediately. Lifestyle: weight reduction, safe physical activity as advised, no smoking; regular foot, eye and kidney check-ups."),
    ("6. What interdisciplinary team members may be involved in Mr. Pempa's diabetic foot ulcer management? Describe their role in management of Mr. Pempa's diabetic foot ulcer.", 10,
     [("Physician/ endocrinologist - diabetes and medical management, antibiotics", 2), ("Surgeon (general/ vascular/ orthopaedic) - debridement, revascularisation, amputation if needed", 2), ("Nurse/ wound care nurse - dressings, monitoring, education", 2),
      ("Podiatrist/ orthotist - off-loading, footwear; dietitian - diet plan; physiotherapist - mobility/ exercise; pharmacist - medicines/ adherence; diabetes educator, social worker/ counsellor, family", 4)],
     "Physician/ endocrinologist: optimises diabetes control (insulin adjustment), treats infection and other conditions. Surgeon (general, vascular, orthopaedic): wound debridement, drainage, revascularisation for poor circulation, and amputation if needed. Nurse and wound care specialist: dressings, monitoring, coordinating care and education. Podiatrist/ orthotist: off-loading devices, footwear and foot care. Dietitian: meal plan for glucose control and weight loss with enough protein for healing. Physiotherapist: safe mobility and exercise, gait aids. Pharmacist: medicine review, simplifying regimens and adherence aids. Diabetes educator, counsellor/ social worker and the family: self-management, anxiety and support at home."),
])
Q += case("nursing2023", 2, T, C2, items=[
    ("1. What is, physiologically, going on with Mr Leki?", 10,
     [("Urinary tract infection (urosepsis) progressing to sepsis and septic shock: dysregulated host response to infection", 3), ("Inflammatory mediators → vasodilation, capillary leak, relative hypovolaemia → hypotension (MAP 62), tachycardia; tissue hypoperfusion → anaerobic metabolism, lactate 3.6", 4),
      ("Metabolic acidosis (pH 7.22, HCO3 16) with respiratory compensation (pCO2 30, RR 36); hypoxaemia; altered mental status (septic encephalopathy), fever, leucocytosis", 3)],
     "Mr Leki has a urinary tract infection (cloudy urine, hesitancy, burning) that has spread to the blood - urosepsis - progressing to septic shock. The infection triggers a dysregulated inflammatory response: cytokines cause widespread vasodilation and capillary leak, so effective circulating volume falls, giving hypotension (BP 86/50, MAP 62) and compensatory tachycardia. Poor tissue perfusion forces anaerobic metabolism, raising lactate (3.6 mmol/L) and causing metabolic acidosis (pH 7.22, HCO3 16); he breathes fast (RR 36) to blow off CO2 (pCO2 30 - respiratory compensation). Lung involvement and shunting lower oxygen (SpO2 88%, pO2 64). Reduced brain perfusion and toxins cause confusion and drowsiness; fever and WBC 22,000 show the immune response. Hypotension needing vasopressors despite fluids with lactate over 2 defines septic shock."),
    ("2. What does it mean to titrate an infusion to keep MAP > 65?", 3,
     [("Adjust (increase/ decrease) the norepinephrine infusion rate stepwise according to frequent/ continuous MAP readings (arterial line) to maintain MAP above 65 mmHg - the minimum for organ perfusion - while avoiding excess", 3)],
     "Titrating means adjusting the infusion rate of norepinephrine up or down in small steps, according to continuous arterial-line readings, so that the mean arterial pressure stays above 65 mmHg - the minimum pressure needed to perfuse vital organs (brain, kidneys, heart) - using the lowest effective dose and following the prescribed range."),
    ("3. How is MAP calculated?", 2,
     [("MAP = DBP + 1/3 (SBP - DBP) or (SBP + 2 × DBP)/3; e.g. (86 + 100)/3 = 62 mmHg", 2)],
     "MAP = diastolic pressure + one-third of the pulse pressure, i.e. MAP = (SBP + 2 × DBP)/3. For Mr Leki: (86 + 2 × 50)/3 = 186/3 = 62 mmHg."),
    ("4. What is a central line/central venous catheter and where is it placed?", 5,
     [("Catheter inserted into a large central vein with tip in the superior vena cava/ cavo-atrial junction (or IVC)", 2), ("Insertion sites: internal jugular, subclavian, femoral veins; PICC via basilic/ cephalic vein; confirm position with X-ray", 3)],
     "A central venous catheter is a long, thin, flexible tube inserted into a large central vein so that its tip lies in the superior vena cava near the right atrium (or the inferior vena cava for femoral lines). It is inserted, under sterile conditions and often ultrasound guidance, through the internal jugular, subclavian or femoral vein, or peripherally through the basilic/ cephalic vein of the arm (PICC); tip position is confirmed by chest X-ray."),
    ("5. List down the uses of central venous catheter.", 5,
     [("Any five: vasopressors/ irritant drugs (norepinephrine, chemotherapy), rapid large-volume fluids/ blood, CVP monitoring, long-term IV therapy/ antibiotics, TPN, frequent blood sampling, poor peripheral access, haemodialysis/ pacing", 5)],
     "Administration of vasopressors and irritant drugs (norepinephrine, chemotherapy, concentrated potassium); rapid infusion of fluids and blood; central venous pressure monitoring; long-term IV antibiotics; total parenteral nutrition; frequent blood sampling; when peripheral veins are poor; and special uses such as haemodialysis or transvenous pacing."),
    ("6. What are the indications of arterial cannulation?", 5,
     [("Continuous beat-to-beat BP monitoring in unstable patients/ vasopressor titration", 2), ("Frequent arterial blood gas/ blood sampling", 1.5), ("Major surgery, inability to use cuff (burns, obesity), cardiac output monitoring", 1.5)],
     "Continuous, accurate beat-to-beat blood pressure monitoring in unstable patients - shock, vasopressor or inotrope titration, hypertensive emergencies; frequent arterial blood gas and other blood sampling (e.g. ventilated patients); major surgery or when a cuff cannot be used (burns, severe obesity, arrhythmias); and advanced haemodynamic (cardiac output) monitoring."),
    ("7. What explanation or education topics would you want to provide to the patient and his attendants/caregiver prior to discharge?", 5,
     [("Complete the antibiotic course, medicines and follow-up", 1.5), ("UTI prevention: fluids, hygiene, timely voiding, prostate review for hesitancy", 1.5), ("Warning signs of infection/ sepsis to return early (fever, confusion, low urine, breathlessness); recovery after sepsis - fatigue, nutrition, gradual activity", 2)],
     "Explain what happened (urinary infection leading to sepsis). Take all antibiotics and medicines exactly as prescribed and attend follow-up, including evaluation of his urinary hesitancy (possible prostate enlargement). Prevent UTIs: drink enough fluids, do not hold urine, maintain hygiene. Recognise early signs of infection or sepsis - fever or chills, confusion, fast breathing, reduced urine, dizziness - and seek care immediately. Recovery after sepsis: tiredness, weakness and poor sleep are common; eat well, increase activity gradually and get vaccinated as advised."),
    ("8. List down four nursing diagnoses for this patient. List down the goals and nursing interventions for one of the mentioned nursing diagnoses. Provide rationale against each nursing intervention.", 15,
     [("Four diagnoses (1 each): ineffective tissue perfusion/ decreased cardiac output; impaired gas exchange; hyperthermia; infection; acute confusion; deficient fluid volume; risk of injury", 4), ("Goals for one diagnosis (SMART, e.g. MAP ≥65, urine ≥0.5 ml/kg/h, lactate falls within 24 h)", 3),
      ("Interventions (at least 4) with rationale each - e.g. monitor vitals/ MAP continuously, give fluids and vasopressor as ordered, monitor urine output hourly, give antibiotics on time, oxygen, monitor lactate/ ABG, mental status", 8)],
     "Nursing diagnoses: (1) Ineffective peripheral/ cerebral tissue perfusion related to septic vasodilation, evidenced by hypotension, confusion and raised lactate; (2) Impaired gas exchange related to sepsis, evidenced by SpO2 88% and RR 36; (3) Hyperthermia related to infection (39.3 °C); (4) Acute confusion related to hypoperfusion and infection (also deficient fluid volume, risk for injury). Goal for diagnosis 1: within 6-24 hours MAP stays at or above 65 mmHg, urine output at least 0.5 ml/kg/hour, lactate falls, and he becomes oriented. Interventions with rationale: monitor BP/ MAP continuously via arterial line, heart rate and capillary refill - detects deterioration and guides therapy; give fluid boluses as ordered and assess response (BP, lungs) - restores circulating volume while avoiding overload; titrate norepinephrine to MAP > 65 through the central line and check the site - maintains organ perfusion and prevents extravasation; give antibiotics on time - early antibiotics reduce sepsis mortality; insert/ maintain urinary catheter and record hourly output - urine output reflects kidney perfusion; give oxygen to keep SpO2 at or above 94% - improves tissue oxygen delivery; monitor lactate, ABG and mental status - shows whether perfusion is improving; keep patient safe in bed (rails, frequent observation) - confusion increases fall risk."),
])
PATTERN = STANDARD
