"""ME Technical Paper III (Subject Specialisation Paper), MBBS / Medicine, BCSE 2016 - real paper (PDF sent by the founder;
exam held 2 October 2016). Same layout as the 2025 paper (the latest: 30 MCQ x 1, 4 short answers x 5, Case I or Case II
x 50), so it is ADDED to the pattern.
Repeats (already in the bank; recorded as 2016 appearances, not loaded again, not padded): MCQ 9 (beriberi - 2025 MCQ
"Beriberi is caused by deficiency of"), MCQ 18 (McBurney's point - 2019 Case I Q3 "Where is McBurney's point?"), MCQ 30
(most harmful procedure/ investigation - 2019 MCQ, same four options); Case I d) (routine blood tests at booking in
Bhutan - 2019 MCQ "Which of the following routine blood test are done during Antenatal care in Bhutan?"); Case II j)
(acute complications of diabetes - 2022 Case I Q9 "Name the emergency conditions that can occur with this disease").
So this paper loads 27 MCQs (24 real + 3 new), 4 short answers and both cases.
Similar topic kept (not the same question): Case II l) (oral glucose-lowering drugs with mechanism, dose and side
effects; the 2022 case asks to classify all diabetes drugs with examples), Case II f) (procedure of the OGTT; the 2025
MCQ only names the test), Case I k) (active and passive immunisation of the baby of an HBsAg/HBeAg-positive mother;
the live MCQ asks when the birth dose is given), Short answer 1 a) (TB control programme; the 2022 case asks only the
four NTCP targets).
Re-layout: Case I without d) (2 marks) - management of hyperemesis gravidarum 3 -> 5; Case I g), h), i) (1 mark each,
all on the patient's hepatitis B) grouped into one 3-mark question with parts (i)-(iii); questions renumbered 1-14
(each total as printed otherwise: 50). Case II without j) (2 marks) - oral glucose-lowering drugs 3 -> 5; renumbered
1-15 (50). Short answer 1 has no printed split: a) and b) 2.5 marks each.
Re-worded: Case II e) printed Regular, Lente and Ultra-Lente insulin - Lente and Ultralente insulins were withdrawn
worldwide (mid-2000s) and are not used in Bhutan, so the table asks for Regular, NPH (isophane) and insulin glargine
(the model answer notes the old values). MCQ 10 "Anton von" -> Antonie van Leeuwenhoek; MCQ 13 "start ofoperation";
MCQ 29 "Ringer'sl actate".
Replaced by new MCQs (marked new): 5 (initial classification of bacteria - "shape" is the quiz answer but the Gram
stain colour is equally defensible), 11 (spinal vs epidural EXCEPT - options c (sympathetic block is MORE with spinal)
and d (post-dural puncture headache is MORE likely with spinal) are both false), 14 (DMPA EXCEPT - d (every 8 weeks;
DMPA is given every 12-13 weeks) is the intended answer, but b (typical-use failure is about 4 per 100) and c (no
side effects) are also wrong).
Kept with a note: MCQ 22 scabies = contagious (Park: a contagious disease is one spread by contact, e.g. scabies;
scabies is strictly an infestation, not an infection); MCQ 2 - 6 cm is the active phase both by the old (4 cm) and the
WHO 2018 (5 cm) definitions.
Web checks (founder rule): Bhutan NTCP - DOTS introduced 1994 with 100% coverage in 1997 (National Strategic Plan II,
MoH 2017, https://moh.gov.bt/wp-content/uploads/2025/01/National-Strategic-Plan-II-Second-Edition-2017.pdf; Integrated
National Guidelines for Management of TB in Bhutan 2024 update, https://moh.gov.bt/wp-content/uploads/2025/03/Integrated-National-Guidelines-for-Management-of-TB-in-Bhutan_2024-update.pdf);
school health - joint MoH (Adolescent and School Health Programme, Department of Public Health) and Ministry of
Education programme with trained school health coordinators (MoH health-promoting schools guideline 2025,
https://moh.gov.bt/wp-content/uploads/2026/01/Final-HPSMI-Guideline-18.08.25.pdf). Founding years of the programmes
differ between sources (TB 1976/1986, school health 1984/1986), so the model answers give none.
No figures. Drug doses follow standard WHO/ national protocols - a clinician should confirm them. To check by an expert:
short answers 1 and 4 (Bhutan programme details), Case I e) (Bhutan ultrasound schedule), Case II e) (insulin times).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, MBBS / Medicine): BCSE 2016, batch 1"
GROUP_TAG = "mbbs2016"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "mbbs-medicine"
ADDS_TO_PAPER = True  # 2025 is the latest MBBS paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2016 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "MBBS / Medicine"

MCQ = r"""[
{
"n": 1,
"stem": "Which of the following is the main reason that an influenza vaccine is generally only effective for one season?",
"opts": [
"The virus responsible for influenza constantly mutates.",
"The antibodies present in the vaccine degrade after a short time.",
"The influenza virus responds to the vaccine and transforms.",
"The antigen in the vaccine is weakened by the immune system."
]
},
{
"n": 2,
"stem": "On vaginal examination, when the cervix is 6 cm dilated and 80% effaced, it indicates that the woman is in",
"opts": [
"1st stage, latent phase of labour",
"1st stage, active phase of labour",
"2nd stage, non-expulsive phase of labour",
"2nd stage, expulsive phase of labour"
]
},
{
"n": 3,
"stem": "The probabilities for all possible outcomes of an event must add up to",
"opts": [
"0.1",
"1.0",
"10.",
"100"
]
},
{
"n": 4,
"stem": "In science, which of the following is most nearly synonymous with the word “theory’’?",
"opts": [
"a proven fact",
"a hypothesis that has withstood repeated testing",
"an untested supposition",
"a body of published data"
]
},
{
"n": 5,
"stem": "Initial classification of a bacterium is based on its",
"opts": [
"size",
"shape",
"color",
"ability to cause disease"
]
},
{
"n": 6,
"stem": "Which of the following substances has a pH closest to 7?",
"opts": [
"ammonia",
"blood",
"lemon juice",
"vinegar"
]
},
{
"n": 7,
"stem": "The principal function of blood platelets is to",
"opts": [
"help clot blood.",
"carry oxygen.",
"produce antibodies.",
"phagocytize bacteria."
]
},
{
"n": 8,
"stem": "Which class of antibodies is capable of crossing the placental barrier?",
"opts": [
"IgG",
"IgM",
"IgD",
"IgA"
]
},
{
"n": 9,
"stem": "Beriberi is caused by a deficit of which vitamin?",
"opts": [
"vitamin B1",
"vitamin C",
"vitamin E",
"vitamin D"
]
},
{
"n": 10,
"stem": "This Dutchman charmed Europe with his letters that contained drawings depicting the extraordinary details visible under the highpower microscopes he built himself. Who is he?",
"opts": [
"Isaac Newton",
"Baron von Humboldt",
"Anton von Leeuwenhoek",
"Benedict Spinoza."
]
},
{
"n": 11,
"stem": "All of the following are true regarding Spinal anaesthesia and epidural anaesthesia EXCEPT",
"opts": [
"In spinal anesthesia, convulsions are less likely to result.",
"The duration of neural blockade is shorter in spinal anesthesia.",
"The degree of sympathetic blockade is less in spinal.",
"The likelihood of postdural puncture headache is similar."
]
},
{
"n": 12,
"stem": "Epidural anaesthesia is contraindicated in which of the following neurological diseases?",
"opts": [
"spina bifida occulta",
"multiple sclerosis",
"cerebral tumor with raised intracranial pressure",
"myasthenia gravis"
]
},
{
"n": 13,
"stem": "The risk of surgical infection can be reduced by the following EXCEPT:",
"opts": [
"Keeping the theatre door closed during the operation.",
"Careful hand and nail scrubbing before the start ofoperation.",
"Scheduling the potentially infected cases at the end of the list",
"Routine drainage for all operation."
]
},
{
"n": 14,
"stem": "All of the following are correct concerning depot medroxy progesterone acetate (DMPA) injection EXCEPT:",
"opts": [
"Are more reliable than combined oral contraceptive pills and do not affect the blood pressure.",
"Have a failure rate of 2 per hundred women a year.",
"Can be given within 3 days of child birth without any side effects.",
"Are given every 8 weeks as a routine."
]
},
{
"n": 15,
"stem": "The amount of blood pumped out by each ventricle per beat is",
"opts": [
"Cardiac Output",
"Stroke Volume",
"Residual Volume",
"Ejection Fraction"
]
},
{
"n": 16,
"stem": "Which one amongst the following is a fluoroquinolone?",
"opts": [
"Ceftriaxone",
"Penicillin",
"Cefazolin",
"Ciprofloxacin"
]
},
{
"n": 17,
"stem": "Which of the following drugs must be avoided in renal failure?",
"opts": [
"Prednisolone",
"Amoxycillin",
"Gentamicin",
"Frusemide"
]
},
{
"n": 18,
"stem": "The Mc Burney’s point",
"opts": [
"lies in the midpoint between the umbilicus and the xiphoid process.",
"is situated at the lateral 1/3rd and medial 2/3 rd of the right spinoumblical line.",
"is situated at the lateral 2/3rd and the medial 1/3rd of the right spinoumblical line.",
"lies in the midpoint of the right spinoumblical line."
]
},
{
"n": 19,
"stem": "Green Stick Fracture is",
"opts": [
"fracture with multiple bone fragments.",
"fracture resulting from diseased bone.",
"fracture in the elderly lady.",
"most commonly seen in the children."
]
},
{
"n": 20,
"stem": "All of the following are true in severe infection of umbilicus in the newborn EXCEPT: `",
"opts": [
"The umbilicus is red and swollen.",
"It may be treated with oral antibiotics.",
"There may be a history of unclean birth.",
"The umbilicus may be draining pus."
]
},
{
"n": 21,
"stem": "Which of the following is NOT a pyrimidine base of nucleic acids?",
"opts": [
"thymine",
"cytosine",
"uracil",
"guanine"
]
},
{
"n": 22,
"stem": "Scabies is",
"opts": [
"infectious",
"contagious",
"hereditary",
"a secondary infection"
]
},
{
"n": 23,
"stem": "The disease which is associated with increased age of the mother is",
"opts": [
"Down’s Syndrome",
"Marfan’s Syndrome",
"Phenyl Ketonuria",
"Albinism"
]
},
{
"n": 24,
"stem": "The safe antibiotic in pregnancy is",
"opts": [
"Chloramphenicol",
"Tetracycline",
"Streptomycin",
"Erythromycin"
]
},
{
"n": 25,
"stem": "The most common bacterial infection in pregnancy is",
"opts": [
"LRI",
"URTI",
"UTI",
"Skin infection"
]
},
{
"n": 26,
"stem": "Signs of placental separation after delivery include",
"opts": [
"Bleeding.",
"changes of uterine shape from discoid to globular.",
"lengthening of the umbilical cord.",
"All of the above."
]
},
{
"n": 27,
"stem": "APGAR's score includes all the following EXCEPT:",
"opts": [
"skin color.",
"muscle tone.",
"blood PH.",
"respirations"
]
},
{
"n": 28,
"stem": "The average blood volume in an adult person is",
"opts": [
"90 ml/kg body weight.",
"70 ml/kg body weight",
"60 ml/kg body weight",
"40 ml/kg body weight"
]
},
{
"n": 29,
"stem": "Immediate treatment of hypovolemic shock is by",
"opts": [
"dopamine infusion",
"blood transfusion",
"5% dextrose",
"normal saline/Ringer'sl actate"
]
},
{
"n": 30,
"stem": "Amongst the following, which is the most harmful procedure to the patient?",
"opts": [
"MRI",
"X-Ray",
"CT scan",
"Ultrasound scan"
]
}
]"""

FIX = {
    10: {"stem": "This Dutchman charmed Europe with his letters that contained drawings depicting the extraordinary details visible under the high-power microscopes he built himself. Who is he?",
         "opts": ["Isaac Newton", "Baron von Humboldt", "Antonie van Leeuwenhoek", "Benedict Spinoza"]},
    13: {"opts": ["Keeping the theatre door closed during the operation.", "Careful hand and nail scrubbing before the start of the operation.",
                  "Scheduling the potentially infected cases at the end of the list.", "Routine drainage for all operations."]},
    29: {"opts": ["Dopamine infusion", "Blood transfusion", "5% dextrose", "Normal saline/ Ringer's lactate"]},
}
KEY = {
    1: ("a", "Influenza viruses change their surface antigens (haemagglutinin and neuraminidase) all the time by antigenic drift (and sometimes shift), so the strains in the vaccine are reviewed by WHO every year and a new seasonal vaccine is needed."),
    2: ("b", "The first stage of labour lasts until full dilatation (10 cm). A cervix 6 cm dilated and 80% effaced is in the active phase of the first stage (active phase starts at 4 cm in older definitions, 5 cm in WHO 2018)."),
    3: ("b", "The probabilities of all mutually exclusive, exhaustive outcomes of an event add up to 1 (certainty)."),
    4: ("b", "A scientific theory is a well-tested explanation - a hypothesis that has withstood repeated testing and is supported by much evidence; it is not an untested guess."),
    6: ("b", "Blood pH is 7.35-7.45, closest to neutral 7. Ammonia is alkaline (about 11); lemon juice (about 2) and vinegar (about 3) are acidic."),
    7: ("a", "Platelets form the primary haemostatic plug and provide the surface for coagulation - they help blood to clot. Red cells carry oxygen, plasma cells make antibodies, neutrophils phagocytose bacteria."),
    8: ("a", "IgG is the only immunoglobulin actively transported across the placenta (via FcRn), giving the newborn passive immunity. IgM is too large to cross."),
    10: ("c", "Antonie van Leeuwenhoek (1632-1723), a Dutch draper from Delft, built single-lens microscopes and described 'animalcules' (bacteria, protozoa) and red cells in letters to the Royal Society of London."),
    12: ("c", "Raised intracranial pressure is an absolute contraindication to central neuraxial block: an accidental dural puncture can cause brain herniation (coning). Spina bifida occulta and multiple sclerosis are at most relative concerns."),
    13: ("d", "Routine drainage does not reduce infection - a drain is a foreign body and a route for bacteria; drains are used only when indicated. Closed doors, good scrubbing and placing infected cases last all reduce surgical site infection."),
    15: ("b", "Stroke volume is the volume ejected by each ventricle per beat (about 70 mL). Cardiac output = stroke volume x heart rate; ejection fraction = stroke volume / end-diastolic volume."),
    16: ("d", "Ciprofloxacin is a fluoroquinolone (DNA gyrase inhibitor). Ceftriaxone and cefazolin are cephalosporins; penicillin is a beta-lactam penicillin."),
    17: ("c", "Gentamicin (an aminoglycoside) is nephrotoxic and cleared by the kidneys, so it should be avoided (or the dose/ interval adjusted with levels) in renal failure. Furosemide is used in renal failure; prednisolone and amoxicillin are safe (amoxicillin dose reduced in severe failure)."),
    19: ("d", "A greenstick fracture is an incomplete fracture in which one cortex breaks and the other bends - typical of children, whose bones are soft and have a thick periosteum. A fracture with many fragments is comminuted; through diseased bone is pathological."),
    20: ("b", "Severe umbilical infection (redness spreading to the skin, swelling, pus) is a sign of possible serious bacterial infection: the young infant needs the first dose of injectable (IM) antibiotics and urgent referral, not oral antibiotics alone (IMNCI)."),
    21: ("d", "Guanine is a purine (with adenine). The pyrimidines are cytosine, thymine (DNA) and uracil (RNA)."),
    22: ("b", "Scabies (an infestation by the mite Sarcoptes scabiei) spreads by close skin-to-skin contact and shared clothing or bedding - it is the textbook example of a contagious disease (Park's definition: transmitted by contact). It is not hereditary; secondary bacterial infection is a complication."),
    23: ("a", "The risk of Down syndrome (trisomy 21, mostly from non-disjunction in the ovum) rises with maternal age, sharply after 35 years. Marfan syndrome, phenylketonuria and albinism are single-gene disorders not linked with maternal age."),
    24: ("d", "Erythromycin (base or stearate; avoid the estolate) is considered safe in pregnancy. Tetracycline stains teeth and bones, streptomycin causes fetal deafness (eighth-nerve damage), chloramphenicol causes grey baby syndrome."),
    25: ("c", "Urinary tract infection (including asymptomatic bacteriuria) is the most common bacterial infection in pregnancy; progesterone-induced ureteric dilatation and stasis favour it."),
    26: ("d", "Signs of placental separation: a gush of blood, the uterus rising and becoming firm and globular (from discoid), and permanent lengthening of the umbilical cord outside the vulva."),
    27: ("c", "APGAR = Appearance (skin colour), Pulse (heart rate), Grimace (reflex irritability), Activity (muscle tone) and Respiration. Blood pH (cord gas) is not part of it."),
    28: ("b", "Blood volume in adults is about 70 mL/kg (about 75 mL/kg in men, 65 mL/kg in women) - about 5 litres in a 70 kg man. Neonates have about 80-90 mL/kg."),
    29: ("d", "The immediate treatment of hypovolaemic shock is rapid IV replacement with an isotonic crystalloid (normal saline or Ringer's lactate) through large-bore cannulae while blood is cross-matched; blood is given for haemorrhage once available. 5% dextrose does not stay in the circulation and vasopressors are not first line."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "In the Gram stain, Gram-positive bacteria keep the crystal violet-iodine complex after decolourisation because they have", [
        "a thick peptidoglycan cell wall",
        "an outer membrane rich in lipopolysaccharide",
        "a capsule",
        "mycolic acid in the cell wall"], "a",
            "Gram-positive bacteria have a thick, multilayered peptidoglycan wall that traps the crystal violet-iodine complex, so they stay purple. Gram-negative bacteria have a thin peptidoglycan layer and an outer lipid membrane; alcohol/ acetone removes the dye and they take the red counterstain. Mycolic acid is the basis of acid-fastness."),
    new_mcq(2, T, "Compared with epidural anaesthesia, spinal (subarachnoid) anaesthesia", [
        "has a faster onset and needs a much smaller dose of local anaesthetic",
        "has a slower onset and needs a larger dose of local anaesthetic",
        "is usually given through a catheter for prolonged labour analgesia",
        "carries no risk of hypotension"], "a",
            "Spinal anaesthesia injects a small dose (e.g. 2-3 mL of 0.5% heavy bupivacaine) directly into the CSF, giving a fast, dense block within minutes. Epidural anaesthesia needs 10-20 mL, acts more slowly and is often given by catheter (labour analgesia). Both cause hypotension from sympathetic block - more abruptly with spinal."),
    new_mcq(3, T, "The contraceptive injection depot medroxyprogesterone acetate (DMPA) 150 mg intramuscularly is repeated every", [
        "4 weeks", "8 weeks", "12 weeks (3 months)", "6 months"], "c",
            "DMPA 150 mg IM is given every 3 months (12-13 weeks; WHO allows up to 4 weeks late). It suppresses ovulation and thickens cervical mucus. Common effects are irregular bleeding or amenorrhoea, weight gain and delayed return of fertility; it does not raise blood pressure."),
    saq(1, T, """Briefly describe the following public health programmes under the Ministry of Health.
a) TB control programme (2.5 marks)
b) Reproductive health programme (2.5 marks)""",
        [("a) National TB Control Programme (Department of Public Health) integrated in the three-tier health system; DOTS strategy (100% coverage since 1997), now End TB strategy; free diagnosis and treatment", 1),
         ("a) Case finding: sputum smear microscopy, GeneXpert (Xpert MTB/RIF), culture/ DST at the national reference laboratory (RCDC); chest X-ray; contact tracing", 0.75),
         ("a) Standard regimen 2HRZE/4HR with FDCs under direct observation; MDR-TB management; TB-HIV collaboration, TB preventive therapy, BCG at birth; recording/ reporting and treatment outcomes", 0.75),
         ("b) Aim: reduce maternal and newborn deaths and improve sexual/ reproductive health; services through hospitals, BHUs and outreach clinics", 0.75),
         ("b) Safe motherhood: antenatal care (screening for HIV, syphilis, hepatitis B, anaemia), skilled/ institutional delivery, EmONC, postnatal care, newborn care; MCH handbook", 1),
         ("b) Family planning (condoms, pills, DMPA, IUCD, implants, sterilisation); cervical cancer screening; STI/ RTI care; adolescent reproductive health; infertility, gender-based violence; male involvement", 0.75)],
        """a) TB control programme: Bhutan's National TB Control Programme (NTCP) works under the Department of Public Health, Ministry of Health, and is fully integrated into the three-tier health system (national/ regional referral hospitals, district hospitals, primary health centres/ BHUs). It adopted the WHO DOTS strategy in the 1990s (100% DOTS coverage since 1997) and now follows the WHO End TB strategy. Diagnosis and treatment are free. Case finding: people with presumptive TB (cough of 2 weeks or more, fever, weight loss, night sweats) are tested by sputum smear microscopy and the rapid molecular test GeneXpert (Xpert MTB/RIF, which also detects rifampicin resistance); culture and drug-susceptibility testing are done at the national reference laboratory (Royal Centre for Disease Control); chest X-ray supports diagnosis. Treatment: standard 6-month regimen (2 months of isoniazid, rifampicin, pyrazinamide and ethambutol, then 4 months of isoniazid and rifampicin) as fixed-dose combinations under direct observation; programmatic management of drug-resistant (MDR) TB. Other activities: contact tracing and TB preventive therapy, TB-HIV collaboration (HIV testing of TB patients), BCG vaccination at birth, recording and reporting with standard treatment outcomes, health education and community/ DOT supporters.
b) Reproductive health programme: it aims to reduce maternal, newborn and child deaths and to improve the sexual and reproductive health of men, women and adolescents; services are given free through hospitals, BHUs and outreach clinics. Main components: (1) Safe motherhood - antenatal care with screening (haemoglobin, blood group, HIV, syphilis, hepatitis B), tetanus vaccination, iron-folic acid, birth preparedness; skilled and institutional delivery; emergency obstetric and newborn care; postnatal care; newborn care and breastfeeding; the Mother and Child Health handbook. (2) Family planning - condoms, oral pills, DMPA injection, IUCD, implants, vasectomy and tubectomy, with counselling. (3) Prevention and early detection of reproductive cancers - cervical cancer screening (Pap smear/ VIA, now HPV testing) and HPV vaccination; breast examination. (4) Prevention and management of STIs/ RTIs. (5) Adolescent sexual and reproductive health (youth-friendly services, education). (6) Others - infertility care, post-abortion care, response to gender-based violence, male involvement, maternal and perinatal death review, training of health workers."""),
    saq(2, T, "What do you understand by \"universal precautions\", and describe how you would implement them in your hospital. (5 marks)",
        [("Definition: treat blood and certain body fluids of ALL patients as potentially infectious (HIV, HBV, HCV), whatever the diagnosis - now part of standard precautions", 1),
         ("Hand hygiene (before/ after patient contact, after gloves); gloves, gowns/ aprons, masks, eye protection when splash expected", 1),
         ("Sharps safety: no recapping, puncture-proof sharps boxes at point of use, safe injection practice, post-exposure prophylaxis and reporting", 1),
         ("Safe handling of linen, spills (hypochlorite), equipment cleaning/ sterilisation, colour-coded waste segregation; HBV vaccination of staff", 1),
         ("Implementation: infection control committee/ focal person, written policy/ SOPs, training of all staff, supplies (PPE, soap, alcohol rub, sharps boxes), posters, monitoring/ audits, needle-stick register", 1)],
        """Universal precautions (CDC, 1987) means treating the blood and certain body fluids (semen, vaginal secretions, CSF, pleural, peritoneal, pericardial, synovial and amniotic fluid, and any fluid visibly bloody) of every patient as potentially infected with blood-borne pathogens such as HIV, hepatitis B and hepatitis C, whatever the patient's known diagnosis. They have since been widened into "standard precautions", which apply to all body fluids, secretions and excretions, non-intact skin and mucous membranes.
Main measures: (1) Hand hygiene with soap and water or alcohol rub before and after every patient contact and after removing gloves. (2) Personal protective equipment - gloves for contact with blood/ body fluids; gowns or aprons, masks and eye protection when splashing is likely (delivery, surgery, suction). (3) Safe handling of sharps - no recapping of needles, dispose of needles and blades at once into puncture-resistant sharps containers at the point of use, use one needle and syringe per injection, careful passing of instruments in theatre. (4) Management of exposures - first aid, reporting, risk assessment and post-exposure prophylaxis (ARVs, HBV vaccine/ immunoglobulin). (5) Safe cleaning of blood spills with 0.5-1% hypochlorite, decontamination, cleaning and sterilisation of instruments, safe handling of soiled linen. (6) Segregation and safe disposal of health-care waste in colour-coded bins. (7) Hepatitis B vaccination of all health workers. (8) Respiratory hygiene and safe injection practices.
Implementation in my hospital: set up or strengthen the infection prevention and control committee with a focal person in each ward; write simple SOPs and display them; train all staff (doctors, nurses, cleaners, laboratory staff) at induction and with refresher courses; make sure supplies are always available (soap, alcohol rub, gloves, aprons, goggles, sharps boxes, hypochlorite, colour-coded bins); vaccinate staff against hepatitis B; keep a needle-stick injury register with a PEP protocol available 24 hours; monitor through regular audits (hand hygiene compliance, sharps disposal, waste segregation) and give feedback; lead by example and include patients and attendants in hand hygiene education."""),
    saq(3, T, "Write briefly on Zika virus infection: its symptoms, complications, treatment and preventive measures. (5 marks)",
        [("Flavivirus spread mainly by day-biting Aedes mosquitoes; also sexual, mother-to-fetus, blood transfusion", 1),
         ("Symptoms: most (about 80%) asymptomatic; mild fever, maculopapular (itchy) rash, conjunctivitis, joint/ muscle pain, headache for 2-7 days", 1),
         ("Complications: congenital Zika syndrome (microcephaly, brain/ eye defects, fetal loss) when infected in pregnancy; Guillain-Barre syndrome in adults", 1),
         ("Treatment: no specific antiviral or vaccine - rest, fluids, paracetamol; avoid aspirin/ NSAIDs until dengue excluded; pregnant women followed with ultrasound", 1),
         ("Prevention: vector control (remove breeding sites, larvicides, spraying), personal protection (clothing, repellents, nets, screens); safer sex/ condoms; pregnant women avoid travel to affected areas; surveillance", 1)],
        """Zika virus is a flavivirus (like dengue) transmitted mainly by the bite of infected Aedes mosquitoes (Aedes aegypti, Aedes albopictus), which bite in the daytime. It can also spread sexually, from mother to fetus during pregnancy, and by blood transfusion. Large outbreaks occurred in the Pacific (2013-14) and the Americas (2015-16); WHO declared a public health emergency of international concern in 2016 because of microcephaly.
Symptoms: about 80% of infections are asymptomatic. After an incubation of 3-14 days there is a mild illness lasting 2-7 days - low-grade fever, an itchy maculopapular rash, non-purulent conjunctivitis, joint and muscle pain, headache and malaise.
Complications: infection in pregnancy can cause congenital Zika syndrome - microcephaly and other brain malformations, eye abnormalities, hearing loss, limb contractures - and miscarriage or stillbirth. In adults and children it can trigger Guillain-Barre syndrome, and rarely encephalitis/ myelitis.
Diagnosis: RT-PCR on blood or urine in the first week; IgM serology later (cross-reacts with dengue).
Treatment: there is no specific antiviral drug or licensed vaccine. Treatment is supportive - rest, plenty of fluids, paracetamol for fever and pain, antihistamines for itching; avoid aspirin and NSAIDs until dengue is ruled out. Pregnant women with infection are followed with serial ultrasound and specialist care.
Prevention: control of Aedes mosquitoes (remove standing water and breeding sites, larvicides, space spraying in outbreaks); personal protection (long sleeves, repellents, bed nets for daytime sleeping, window screens); prevent sexual transmission (condoms or abstinence for the recommended period after travel/ infection); pregnant women should avoid travel to affected areas; screening of blood donations in outbreaks; surveillance and health education."""),
    saq(4, T, "What do you know about the School Health Programme in Bhutan? (5 marks)",
        [("A joint programme of the Ministry of Health (Department of Public Health, adolescent and school health) and the Ministry of Education; aim: healthy students who learn better and carry health messages to families; health-promoting schools", 1),
         ("Trained school health coordinators (teachers) in each school; health workers from the nearest hospital/ BHU visit schools", 1),
         ("Health screening and services: growth/ BMI, vision, dental and ear checks, deworming, iron-folic acid supplementation, first aid, referral", 1),
         ("Immunisation in schools (e.g. HPV for girls/ boys, Td boosters); WASH - safe water, toilets, hand washing, menstrual hygiene; school feeding/ nutrition", 1),
         ("Health education and life skills: hygiene, nutrition, adolescent reproductive health, mental health, substance abuse, injury prevention; school health clubs; monitoring and records", 1)],
        """The School Health Programme in Bhutan is run jointly by the Ministry of Health (the adolescent and school health programme of the Department of Public Health) and the Ministry of Education, and now follows the "health-promoting schools" approach. Its aim is to promote the physical, mental and social health of students so that they learn better, and to use students to take health messages to their families and communities.
Main components:
1. School health coordinators: at least one teacher in every school is trained as a school health coordinator; health workers from the nearest hospital or BHU visit schools regularly and support them.
2. School health services: health screening and check-ups - height, weight/ BMI (malnutrition, obesity), vision, dental and ear/ hearing checks, skin infections; first aid; referral of students who need care; records of student health.
3. Disease prevention: deworming of students, weekly iron-folic acid supplementation for adolescents, school-based immunisation (for example HPV vaccine and tetanus-diphtheria boosters), control of outbreaks (e.g. scabies, conjunctivitis, diarrhoea, influenza).
4. Healthy school environment: safe drinking water, adequate and clean toilets (separate for girls, with menstrual hygiene facilities), hand-washing stations, waste disposal, safe buildings; school feeding and nutrition programmes in boarding and day schools, school agriculture.
5. Health education and life skills: personal hygiene, nutrition, adolescent sexual and reproductive health, prevention of substance and alcohol abuse, mental health and suicide prevention, road safety and injury prevention; school health clubs and peer educators.
6. Monitoring and coordination between the two ministries, dzongkhag health and education officers, teachers and parents."""),
]

C1 = """Case I: Vomiting in a teenage pregnancy with hepatitis B
Tshering Choden is 17 years old and 130 cm tall and works in a Drayang in Thimphu. She presents with amenorrhoea for 2 months. Her previous cycles were regular with normal flow. She had done a pregnancy test using a kit from the market which showed two prominent lines, indicating a positive test for pregnancy. She complains of severe vomiting for the past one week and has not been able to eat her meals as before.
General examination: BP 110/80 mmHg, pallor absent, tongue dry, oedema nil. Abdomen: normal, non-tender.
Laboratory findings: blood group B positive, Hb 12 g/dl, HBsAg positive, RPR and TPHA non-reactive, HIV negative. Her blood was sent to a higher centre and the reports came as follows: hepatitis B surface antigen positive; hepatitis B e antigen positive; hepatitis B surface antibody negative; hepatitis B core antibody positive."""
C2 = """Case II: Unconscious man with type 2 diabetes
Dorji is 47 years old and has been diagnosed with type 2 diabetes mellitus for the past 3 years. He is on irregular oral antidiabetic drugs. Two days back he developed fever, a burning sensation while urinating and thirst, and he became unconscious today at around evening. Dorji's son brought him to the casualty. His breathing is acidotic and his vitals were BP 100/70 mmHg and pulse 110/min."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. Mention two important risk factors that are of significance in her history.", 2,
       [("Teenage pregnancy (17 years) - higher risk of anaemia, pre-eclampsia, preterm birth, obstructed labour; and short stature (130 cm, below 145-150 cm) - cephalopelvic disproportion/ obstructed labour, shoulder dystocia", 1),
        ("Occupation in a drayang (entertainment work) - possible multiple partners/ unprotected sex: STIs, HIV, hepatitis B (already HBsAg positive), unplanned pregnancy, social/ economic vulnerability", 1)],
       """1. Her age - a teenage (adolescent) pregnancy at 17 years carries higher risks of anaemia, pre-eclampsia, preterm labour, low birth weight, obstructed labour and unsafe abortion; together with her very short stature (130 cm, well below 145-150 cm) there is a high risk of cephalopelvic disproportion, obstructed labour and shoulder dystocia/ operative delivery.
2. Her occupation in a drayang (night entertainment venue) - a possible risk of multiple partners and unprotected sex, exposing her to sexually transmitted infections (she is already HBsAg positive), HIV, unplanned pregnancy, alcohol and social/ economic vulnerability."""),
    it("2. Give two differential diagnoses relating to her vomiting in pregnancy.", 2,
       [("Hyperemesis gravidarum (vs severe morning sickness)", 1),
        ("Any one: molar pregnancy (hydatidiform mole); multiple pregnancy; urinary tract infection/ pyelonephritis; acute viral hepatitis (she is HBeAg positive); gastroenteritis; thyrotoxicosis", 1)],
       "Hyperemesis gravidarum (severe, persistent vomiting of early pregnancy with dehydration - dry tongue, inability to eat). Other differentials: molar pregnancy (hydatidiform mole) or multiple pregnancy (high hCG); acute hepatitis B flare/ viral hepatitis (she is HBsAg and HBeAg positive); urinary tract infection/ pyelonephritis; gastroenteritis; thyrotoxicosis; rarely surgical causes (appendicitis) or raised intracranial pressure."),
    it("3. How would you differentiate between early morning sickness and hyperemesis gravidarum clinically and using laboratory investigations?", 2,
       [("Clinically: morning sickness - mild nausea/ vomiting, eating and drinking, no dehydration or weight loss; hyperemesis - persistent vomiting, unable to keep food/ fluids, weight loss > 5%, dehydration (dry tongue, tachycardia, hypotension, oliguria)", 1),
        ("Laboratory: hyperemesis shows ketonuria, electrolyte imbalance (hyponatraemia, hypokalaemia, hypochloraemic alkalosis), raised urea/ haematocrit, sometimes abnormal LFT/ TFT; morning sickness - normal tests", 1)],
       """Clinically: morning sickness is mild nausea and vomiting, often in the morning, in the first trimester; the woman can still eat and drink, keeps her weight and is not dehydrated. Hyperemesis gravidarum is persistent, severe vomiting so that she cannot keep down food or fluids, with weight loss of more than 5% of pre-pregnancy weight and signs of dehydration - dry tongue (as in this patient), sunken eyes, tachycardia, postural hypotension, reduced urine output - and sometimes ketotic breath.
Laboratory: in hyperemesis the urine shows ketones (2+ or more) and high specific gravity; blood shows electrolyte disturbance (hyponatraemia, hypokalaemia, hypochloraemic metabolic alkalosis), raised urea and haematocrit from haemoconcentration, sometimes mildly raised liver enzymes and a transient biochemical hyperthyroidism (low TSH, high free T4). In simple morning sickness these tests are normal."""),
    it("4. Mention the timing in weeks when you would order three important ultrasound scans in a normal singleton pregnancy.", 2,
       [("First (dating/ viability) scan at about 11-14 weeks (dating, viability, number of fetuses, nuchal translucency)", 0.5),
        ("Second (anomaly) scan at about 18-22 weeks (fetal anatomy, placental site)", 0.75),
        ("Third (growth/ well-being) scan at about 32-36 weeks (growth, presentation, liquor, placenta)", 0.75)],
       """1. Early (dating) scan in the first trimester, ideally at 11-14 weeks (WHO recommends one scan before 24 weeks, best before 14 weeks): confirms an intrauterine, viable pregnancy, gives the most accurate gestational age, number of fetuses and chorionicity, and the nuchal translucency.
2. Anomaly (morphology) scan at 18-22 weeks: detailed fetal anatomy for congenital anomalies, placental position, liquor and growth.
3. Third-trimester scan at about 32-36 weeks: fetal growth (growth restriction or macrosomia), presentation, amniotic fluid volume, placental position (low-lying placenta), well-being."""),
    it("5. How will you manage a case of hyperemesis gravidarum?", 5,
       [("Admit if unable to keep fluids/ ketonuria/ dehydration; assess - weight, vitals, urine ketones, electrolytes, urea, creatinine, LFT, TFT, urine culture; ultrasound (exclude molar/ multiple pregnancy)", 1),
        ("IV fluids: normal saline or Hartmann's with potassium chloride per electrolytes; avoid dextrose-only fluids before thiamine; correct electrolytes; strict input/ output", 1.5),
        ("Antiemetics: first line - promethazine/ cyclizine/ doxylamine-pyridoxine; second - metoclopramide or ondansetron; steroids for refractory cases", 1),
        ("Thiamine (vitamin B1) to prevent Wernicke's encephalopathy; folic acid; thromboprophylaxis (LMWH) when immobile/ dehydrated; PPI/ H2 blocker for reflux", 1),
        ("Supportive: small frequent dry meals as tolerated, reassurance and psychosocial support, then oral; monitor weight; refer if refractory (enteral/ parenteral nutrition, consider termination only rarely)", 0.5)],
       """1. Assessment and admission: admit when she cannot keep down oral fluids or antiemetics, has ketonuria or dehydration (as here) or weight loss. Record weight, pulse, blood pressure and urine output; test urine for ketones and infection; blood for full blood count, electrolytes, urea, creatinine, glucose, liver and thyroid function; do an ultrasound to confirm gestation and exclude molar or multiple pregnancy.
2. Rehydration and electrolytes: IV normal saline or Hartmann's solution (e.g. 1 litre over 2-4 hours, then according to response), with potassium chloride added as guided by serum potassium; avoid dextrose-only fluids (they can precipitate Wernicke's encephalopathy and hyponatraemia); keep an input-output chart and check electrolytes daily.
3. Antiemetics: first line - an antihistamine such as promethazine or cyclizine, or doxylamine-pyridoxine; second line - metoclopramide (watch for extrapyramidal effects) or ondansetron; prochlorperazine; for refractory cases, corticosteroids (hydrocortisone IV then oral prednisolone) under specialist care.
4. Vitamins and other drugs: thiamine (oral, or IV before glucose) to prevent Wernicke's encephalopathy; folic acid; a PPI or H2 blocker for heartburn; thromboprophylaxis with low-molecular-weight heparin while immobile and dehydrated.
5. Nutrition and support: nil by mouth initially, then small frequent dry, bland meals and fluids as tolerated; reassurance, rest, psychological and social support (she is a 17-year-old working girl - counselling, involve family/ partner); monitor weight. Discharge when tolerating oral intake with antiemetics; refer refractory cases for enteral/ parenteral nutrition; termination of pregnancy is very rarely needed."""),
    it("""6. Answer the following about the patient's hepatitis B status.
(i) Discuss briefly the infectivity status of the patient. (1 mark)
(ii) Discuss the management of the partner. (1 mark)
(iii) Discuss the modes of transmission in short. (1 mark)""", 3,
       [("(i) HBsAg and HBeAg positive, anti-HBc positive, anti-HBs negative: chronic (or acute) hepatitis B with active viral replication - highly infectious (high viral load); HBV DNA/ IgM anti-HBc and LFT to define", 1),
        ("(ii) Partner: test HBsAg, anti-HBs, anti-HBc; if negative and non-immune - hepatitis B vaccination (3 doses) and check anti-HBs; condoms until immune; if positive - refer for evaluation/ treatment; also STI/ HIV testing and counselling", 1),
        ("(iii) Transmission: perinatal (mother to child), sexual, parenteral (blood transfusion, shared needles, unsafe injections, tattoos/ piercing), household contact with blood/ body fluids (shared razors, toothbrushes)", 1)],
       """(i) She is HBsAg positive with HBeAg positive, anti-HBc positive and anti-HBs negative: she has hepatitis B infection (most likely chronic; acute infection is confirmed or excluded with IgM anti-HBc) with active viral replication. HBeAg positivity means a high viral load, so she is highly infectious to sexual partners, household contacts, health workers (needle-stick) and especially to her baby (risk of transmission up to 70-90% without prophylaxis). HBV DNA and liver function tests should be done; antiviral (tenofovir) from about 28 weeks is advised for a high viral load.
(ii) The partner(s) should be counselled and tested for HBsAg, anti-HBs and anti-HBc (also HIV and syphilis). If not infected and not immune - give hepatitis B vaccine (0, 1 and 6 months) and check anti-HBs afterwards; use condoms until immunity is confirmed (hepatitis B immunoglobulin if a recent exposure). If the partner is HBsAg positive - refer for assessment and treatment. Household contacts should also be screened and vaccinated.
(iii) Hepatitis B spreads through blood and body fluids: from mother to baby at birth (perinatal - the commonest route in Asia); sexual contact; parenteral routes - unscreened blood transfusion, shared needles and syringes, unsafe injections, needle-stick injuries, tattooing, ear-piercing, dental and surgical instruments; and close household contact with blood or body fluids (shared razors, toothbrushes, open sores). It is not spread by food, water, hugging or breastfeeding."""),
    it("7. Discuss the mode of transmission to the baby and the baby's risk of becoming a chronic carrier.", 2,
       [("Mainly at birth (intrapartum) by exposure to maternal blood/ secretions; a small proportion in utero (transplacental), and after birth by close contact", 1),
        ("Risk of chronic infection: about 90% of infected newborns become chronic carriers (vs about 30% at 1-5 years and under 5% in adults); risk of transmission 70-90% from HBeAg-positive mother without prophylaxis, reduced to under 10% with vaccine + HBIG", 1)],
       """Transmission to the baby occurs mainly at the time of birth (intrapartum) through contact with the mother's blood and genital secretions; a small proportion is transmitted in utero (transplacentally, more with high viral loads), and some after birth through close household contact. Breastfeeding is not an important route.
Risk of chronicity: the younger the age at infection, the higher the chance of chronic infection - about 90% of infants infected at birth become chronic carriers (compared with 25-50% of children infected at 1-5 years and under 5% of adults), with a lifelong risk of cirrhosis and hepatocellular carcinoma. Without prophylaxis, babies of HBeAg-positive mothers have a 70-90% risk of infection; birth-dose vaccine plus hepatitis B immunoglobulin within 12-24 hours (with maternal antiviral treatment for high viral load) reduces this to under 5-10%."""),
    it("8. Discuss active and passive immunisation of the baby.", 2,
       [("Passive: hepatitis B immunoglobulin (HBIG) 0.5 mL IM (100-200 IU) within 12 hours of birth (up to 72 h), in the other thigh", 1),
        ("Active: hepatitis B vaccine birth dose within 24 hours (ideally 12 h), then complete the schedule (pentavalent at 6, 10, 14 weeks in Bhutan); test HBsAg and anti-HBs at 9-12 months", 1)],
       """Passive immunisation: hepatitis B immunoglobulin (HBIG), 0.5 mL (100-200 IU) intramuscularly, as soon as possible after birth - within 12 hours (it can still be given up to 72 hours) - into the anterolateral thigh, giving ready-made antibodies to neutralise virus acquired at delivery.
Active immunisation: hepatitis B vaccine birth dose (0.5 mL IM) within 24 hours of birth, ideally within 12 hours, given at the same time as HBIG but in the other thigh; then complete the primary series with the hepatitis B-containing pentavalent vaccine at 6, 10 and 14 weeks under the national immunisation schedule. Test the baby for HBsAg and anti-HBs at 9-12 months (after completing the series) to confirm protection or detect infection."""),
    it("9. Discuss the feeding of the baby.", 1,
       [("Exclusive breastfeeding for 6 months is recommended - hepatitis B is not a reason to stop breastfeeding once the baby has had vaccine (and HBIG); care of cracked/ bleeding nipples", 1)],
       "Breastfeeding is safe and recommended: start within the first hour and breastfeed exclusively for 6 months, then with complementary foods. HBsAg is found in breast milk but breastfeeding does not add to the risk of transmission once the baby has received the birth-dose vaccine and HBIG; it should not be delayed until immunisation is complete. The mother should take care of cracked or bleeding nipples (express and discard from the affected side until healed). Mothers on tenofovir may also breastfeed."),
    it("10. Discuss what the staff need to do during antenatal examination and during delivery.", 2,
       [("Antenatal: standard precautions - gloves for vaginal examination/ blood taking, safe sharps; counsel and refer for HBV DNA/ LFT and antiviral (tenofovir from 28 weeks if high viral load); avoid invasive tests (amniocentesis); plan HBIG and vaccine for delivery; staff vaccinated", 1),
        ("Delivery: full PPE (gloves, gown/ apron, eye protection), avoid unnecessary episiotomy, fetal scalp electrodes/ blood sampling and instrumental delivery; wipe/ bathe baby of maternal blood before injections; safe sharps/ placenta disposal; PEP for exposures", 1)],
       """During antenatal care: apply standard (universal) precautions with every patient - hand hygiene, gloves when taking blood or doing vaginal examinations, safe disposal of needles; staff should be vaccinated against hepatitis B. Counsel the mother confidentially, refer for HBV DNA and liver tests and antiviral treatment (tenofovir from about 28 weeks for high viral load), avoid invasive procedures such as amniocentesis, record the status clearly and plan for HBIG and birth-dose vaccine to be ready in the labour room.
During delivery: wear full protective equipment (gloves, impermeable apron or gown, mask and eye protection) because of splashing; avoid unnecessary artificial rupture of membranes, fetal scalp electrodes or blood sampling, episiotomy and instrumental delivery where possible; handle sharps carefully (no recapping, sharps box nearby); wipe and bathe the baby to remove maternal blood and secretions before giving injections; give HBIG and vaccine within 12 hours; handle the placenta, linen and spills as infectious; report any needle-stick injury at once for post-exposure prophylaxis."""),
    it("11. Discuss how you will manage the waste.", 2,
       [("Segregate at source into colour-coded bins/ bags: sharps in puncture-proof containers; infectious waste (blood-soaked items) separately; general waste separately", 1),
        ("Placenta/ anatomical waste - deep burial/ placenta pit or incineration; liquid blood decontaminated (hypochlorite 0.5-1%) before drainage; sharps/ infectious waste autoclaved or incinerated; staff with PPE; spills cleaned with hypochlorite", 1)],
       """Waste is managed as per health-care waste management guidelines with standard precautions:
1. Segregation at the point of generation into colour-coded, labelled containers - sharps (needles, blades) in puncture-proof sharps boxes; infectious waste (blood-soaked gauze, pads, gloves) in the designated infectious-waste bag; anatomical waste (placenta) separately; general non-infectious waste separately.
2. Treatment and disposal - placenta and anatomical waste by deep burial in a placenta pit or incineration (respecting cultural practices if the family takes it home, after counselling and safe packing); infectious waste and sharps by autoclaving or incineration, with sharps finally placed in a sharps pit; liquid blood and body fluids decontaminated with 0.5-1% sodium hypochlorite before disposal into the drain.
3. Spills cleaned promptly with hypochlorite; reusable instruments decontaminated, cleaned and sterilised; soiled linen bagged and washed separately.
4. Waste handlers wear gloves, apron and boots, are vaccinated against hepatitis B and know how to report injuries."""),
    it("During the labour, the sister on duty calls you in an emergency because she suspects shoulder dystocia.\n12. How will you manage a case of shoulder dystocia?", 10,
       [("Recognise (turtle sign, failure of shoulders to deliver with routine traction); call for help - senior obstetrician, midwives, anaesthetist, paediatrician; note the time; stop pushing; no fundal pressure, avoid excessive/ downward traction", 2),
        ("McRoberts manoeuvre (hyperflexion of thighs on abdomen) + suprapubic pressure (continuous then rocking, from the side of the fetal back) - resolve most cases", 2),
        ("Consider episiotomy for access; internal manoeuvres: delivery of the posterior arm, Rubin II, Woods' screw (rotational) manoeuvres", 2.5),
        ("All-fours (Gaskin) position; repeat steps; last resort: cleidotomy, Zavanelli (cephalic replacement and caesarean), symphysiotomy", 1.5),
        ("After delivery: neonatal resuscitation ready, examine baby (brachial plexus, fractures); mother - active third stage, check for PPH and tears; documentation (times, manoeuvres, which shoulder anterior), debrief/ counsel", 2)],
       """Shoulder dystocia is an obstetric emergency (head-to-body interval should be within about 5 minutes) - follow a drill (e.g. HELPERR):
1. Recognise: the head delivers and retracts against the perineum ("turtle sign") and the shoulders do not deliver with gentle routine axial traction.
2. Call for help: senior obstetrician, extra midwives, anaesthetist and paediatrician/ neonatal resuscitation team; note the time of delivery of the head; tell the mother to stop pushing; bring the buttocks to the edge of the bed. Avoid fundal pressure, excessive or downward traction, and twisting/ bending of the neck (they cause brachial plexus injury and uterine rupture).
3. McRoberts manoeuvre: lie the mother flat and hyperflex her thighs onto her abdomen (two assistants) - this straightens the lumbosacral angle and rotates the symphysis up; apply routine axial traction.
4. Suprapubic pressure: an assistant presses just above the pubic bone from the side of the fetal back, pushing the anterior shoulder downward and towards the fetal chest (continuous, then rocking) for 30-60 seconds. McRoberts with suprapubic pressure frees most impactions.
5. Evaluate for episiotomy to allow the hand into the vagina (it does not relieve the bony obstruction itself).
6. Internal manoeuvres: deliver the posterior arm (flex the elbow and sweep the arm across the chest and face); rotational manoeuvres - Rubin II (pressure behind the anterior shoulder to adduct and rotate it), Woods' screw (pressure on the front of the posterior shoulder), reverse Woods'.
7. Roll the mother onto all-fours (Gaskin manoeuvre) and retry, especially if no epidural.
8. If all fail (rare): deliberate clavicle fracture (cleidotomy), Zavanelli manoeuvre (replace the head and caesarean section) or symphysiotomy - by an experienced obstetrician.
9. After delivery: hand the baby to the resuscitation team, take cord blood gases, examine for Erb's palsy, fractured clavicle/ humerus and hypoxic injury. For the mother: active management of the third stage (oxytocin) and watch for PPH (atony), examine for perineal/ cervical tears and third/ fourth-degree tears; bladder care.
10. Document clearly (time of head and body delivery, manoeuvres used and by whom, which shoulder was anterior, staff present), debrief the team and explain events to the mother and family; plan for future pregnancies."""),
    it("After successful delivery, the baby is pale, motionless and apnoeic. The mother is fine and not bleeding. The paediatrician has been called but has not arrived yet.\n13. How will you manage the neonate at this juncture? Describe in detail the full resuscitation protocol you would follow.", 10,
       [("Preparation and call for help; receive the baby on a warm, dry surface under a radiant warmer; note time; dry and stimulate, remove wet cloth, keep warm (cover head); clamp/ cut cord (not breathing - cut early to resuscitate)", 2),
        ("Airway: position head neutral/ slightly extended; clear secretions (mouth then nose) only if needed", 1),
        ("Breathing: if not breathing/ gasping within the Golden Minute - bag and mask ventilation at 40-60 breaths/min with room air (term), check chest rise, correct mask seal/ position (MR SOPA); reassess heart rate after 30-60 s", 3),
        ("Circulation: if heart rate < 60/min after 30 s of effective ventilation - chest compressions (two-thumb, lower third sternum, 3:1 ratio, 90 compressions + 30 breaths/min), 100% oxygen, consider intubation", 2),
        ("Drugs: adrenaline 0.01-0.03 mg/kg IV (umbilical vein) if HR < 60 despite compressions; normal saline 10 mL/kg for hypovolaemia; stop/ continue rules, post-resuscitation care (warmth, glucose, monitoring, NICU), communicate with mother, document", 2)],
       """Neonatal resuscitation follows the Helping Babies Breathe/ national newborn resuscitation algorithm (ABC), starting at once without waiting for the paediatrician:
1. Preparation and call for help: ask a second person to help and keep calling the paediatrician; equipment checked (radiant warmer, towels, suction, self-inflating bag with size 0 and 1 masks, oxygen, laryngoscope, ET tubes, umbilical catheter, adrenaline, saline); note the time of birth.
2. Initial steps (first 30 seconds - "the Golden Minute"): receive the baby onto a warm dry towel under the radiant warmer, dry thoroughly and remove the wet cloth, cover the head; stimulate by rubbing the back; position the head in the neutral ("sniffing") position; clear the mouth then the nose only if secretions block the airway; clamp and cut the cord promptly as the baby needs resuscitation.
3. Assess breathing and heart rate. This baby is apnoeic, so start ventilation within 1 minute of birth.
4. Ventilation: bag and mask with a well-fitting mask over mouth and nose, at 40-60 breaths per minute, starting with room air (21%) in a term baby; watch for chest rise; if the chest does not rise, take corrective steps (MR SOPA - mask adjustment, reposition, suction, open mouth, increase pressure, alternative airway). Attach pulse oximetry to the right hand if available. After 30 seconds of effective ventilation, check the heart rate (stethoscope or cord pulse).
5. If heart rate is 100/min or more and breathing starts - stop ventilation gradually, give routine/ observational care. If 60-100/min - continue effective ventilation, consider intubation or a laryngeal mask.
6. If heart rate is below 60/min despite 30 seconds of effective ventilation - start chest compressions: two-thumb technique on the lower third of the sternum, depth one third of the chest, ratio 3 compressions to 1 breath (90 compressions and 30 breaths per minute), increase oxygen to 100%, intubate if possible; reassess every 60 seconds.
7. Drugs if heart rate stays below 60/min: adrenaline 1:10,000, 0.01-0.03 mg/kg (0.1-0.3 mL/kg) IV through an umbilical venous catheter (or 0.05-0.1 mg/kg via the ET tube while access is obtained), repeated every 3-5 minutes; normal saline 10 mL/kg over 5-10 minutes if there is blood loss or shock; check blood glucose.
8. When to stop: if there is no detectable heart rate after 10-20 minutes of full resuscitation, discuss stopping with the senior team.
9. Post-resuscitation care: keep warm (skin-to-skin when stable), monitor breathing, heart rate, temperature, oxygen saturation and blood glucose; transfer to the neonatal unit for observation for hypoxic-ischaemic encephalopathy, seizures and birth injuries (brachial plexus/ clavicle after shoulder dystocia); vitamin K, and hepatitis B vaccine plus HBIG within 12 hours for this baby. Inform and support the mother, and document all times, steps and drugs."""),
    it("14. What are the potential complications associated with shoulder dystocia?", 5,
       [("Fetal: brachial plexus injury (Erb's palsy C5-6, Klumpke's), fracture of clavicle/ humerus", 1.5),
        ("Fetal: hypoxia/ asphyxia - hypoxic ischaemic encephalopathy, cerebral palsy, death; neck injury", 1),
        ("Maternal: postpartum haemorrhage (atony, trauma), third/ fourth-degree perineal tears, cervical/ vaginal lacerations", 1.5),
        ("Maternal: uterine rupture, bladder injury, symphyseal separation, psychological trauma; medico-legal issues", 1)],
       """Fetal/ neonatal complications: brachial plexus injury - Erb's palsy (C5-C6, "waiter's tip" arm) or Klumpke's palsy (C8-T1), mostly temporary but sometimes permanent; fractures of the clavicle or humerus; hypoxia and birth asphyxia from delayed delivery - hypoxic-ischaemic encephalopathy, seizures, cerebral palsy or neonatal death; cervical spine injury; meconium aspiration.
Maternal complications: postpartum haemorrhage (from uterine atony and genital tract trauma); third- and fourth-degree perineal tears, vaginal and cervical lacerations, extended episiotomy; uterine rupture (especially with fundal pressure); bladder injury; separation of the symphysis pubis and lateral femoral cutaneous neuropathy (from McRoberts); infection; psychological trauma; and, for staff and hospital, medico-legal claims."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. Explain the pathophysiology that leads to hyperglycaemia, polyuria and polydipsia in diabetes.", 1.5,
       [("Insulin deficiency/ resistance: less glucose uptake by muscle and fat, more hepatic glucose output (gluconeogenesis, glycogenolysis) - hyperglycaemia", 0.5),
        ("Glucose above the renal threshold (about 180 mg/dl) - glycosuria and osmotic diuresis - polyuria", 0.5),
        ("Water loss and raised plasma osmolality stimulate the thirst centre - polydipsia", 0.5)],
       """Hyperglycaemia: in type 2 diabetes there is insulin resistance with relative insulin deficiency (failing beta cells). Muscle and fat take up less glucose, and the liver produces more glucose (gluconeogenesis and glycogenolysis are not suppressed; glucagon is relatively high), so blood glucose rises.
Polyuria: when blood glucose exceeds the renal threshold (about 180 mg/dl, 10 mmol/L), the filtered glucose cannot all be reabsorbed; glucose in the tubules holds water osmotically (osmotic diuresis), so large volumes of urine are passed.
Polydipsia: the loss of water raises plasma osmolality and reduces blood volume, stimulating the hypothalamic thirst centre, so the patient drinks more."""),
    it("""2. What is the function of each of these pancreatic islet cells?
(i) Alpha
(ii) Beta
(iii) Delta""", 1.5,
       [("(i) Alpha cells secrete glucagon - raises blood glucose (glycogenolysis, gluconeogenesis, ketogenesis)", 0.5),
        ("(ii) Beta cells secrete insulin (and amylin) - lowers blood glucose (uptake, glycogen, fat and protein synthesis)", 0.5),
        ("(iii) Delta cells secrete somatostatin - inhibits insulin and glucagon secretion (paracrine), slows digestion", 0.5)],
       """(i) Alpha cells secrete glucagon, which raises blood glucose by stimulating hepatic glycogenolysis and gluconeogenesis (and ketogenesis in fasting).
(ii) Beta cells (the most numerous) secrete insulin (with C-peptide and amylin), which lowers blood glucose by increasing glucose uptake into muscle and fat and by promoting glycogen, fat and protein synthesis while inhibiting glucose output.
(iii) Delta cells secrete somatostatin, which inhibits the secretion of insulin and glucagon locally (paracrine) and slows gut motility and absorption."""),
    it("3. List five symptoms of hypoglycaemia and five symptoms of hyperglycaemia.", 2.5,
       [("Hypoglycaemia (any five, 0.25 each): sweating, tremor, palpitations, hunger, anxiety, pallor, headache, confusion/ abnormal behaviour, blurred vision, drowsiness, seizures, coma", 1.25),
        ("Hyperglycaemia (any five, 0.25 each): polyuria, polydipsia, polyphagia, weight loss, tiredness, blurred vision, recurrent infections (UTI, thrush), slow wound healing, nausea/ abdominal pain/ drowsiness in severe cases", 1.25)],
       """Hypoglycaemia: (autonomic) sweating, tremor/ shakiness, palpitations, hunger, anxiety, pallor; (neuroglycopenic) headache, confusion and abnormal behaviour, blurred or double vision, slurred speech, drowsiness, seizures and coma.
Hyperglycaemia: polyuria (including nocturia), polydipsia (thirst), polyphagia, weight loss, tiredness/ weakness, blurred vision, recurrent infections (urinary tract infection, genital thrush, boils), slow healing of wounds; in severe hyperglycaemia - nausea, vomiting, abdominal pain, dehydration, drowsiness and coma."""),
    it("4. What do you understand by impaired glucose tolerance and impaired fasting glucose?", 1.5,
       [("Both are intermediate hyperglycaemia/ prediabetes - higher risk of type 2 diabetes and cardiovascular disease", 0.5),
        ("IFG: fasting plasma glucose 110-125 mg/dl (6.1-6.9 mmol/L) (WHO; ADA 100-125)", 0.5),
        ("IGT: 2-hour plasma glucose after 75 g OGTT 140-199 mg/dl (7.8-11.0 mmol/L) with fasting < 126 mg/dl", 0.5)],
       """Both are states of intermediate hyperglycaemia ("prediabetes"): glucose is higher than normal but below the diabetic range, with a high risk of progressing to type 2 diabetes and of cardiovascular disease; lifestyle change (weight loss, exercise) can prevent progression.
Impaired fasting glucose (IFG): fasting plasma glucose 110-125 mg/dl (6.1-6.9 mmol/L) by WHO criteria (ADA uses 100-125 mg/dl), with a 2-hour value below 140 mg/dl if measured.
Impaired glucose tolerance (IGT): 2-hour plasma glucose 140-199 mg/dl (7.8-11.0 mmol/L) after a 75 g oral glucose load, with fasting glucose below 126 mg/dl (7.0 mmol/L)."""),
    it("""5. Fill in the onset, peak and duration of action of the following insulins (given subcutaneously).
(i) Regular (soluble) insulin
(ii) NPH (isophane) insulin
(iii) Insulin glargine""", 3,
       [("(i) Regular: onset 30-60 min, peak 2-4 h, duration 6-8 h", 1),
        ("(ii) NPH: onset 1-2 h, peak 4-10 h, duration 12-18 h", 1),
        ("(iii) Glargine: onset 1-2 h, no pronounced peak (flat), duration about 24 h", 1)],
       """(i) Regular (soluble, short-acting) insulin: onset about 30-60 minutes, peak 2-4 hours, duration 6-8 hours (given 30 minutes before meals; also the insulin used intravenously).
(ii) NPH (isophane, intermediate-acting) insulin: onset 1-2 hours, peak 4-10 hours, duration 12-18 hours.
(iii) Insulin glargine (long-acting analogue): onset 1-2 hours, no pronounced peak (flat profile), duration about 24 hours (once daily basal insulin).
(The 2016 paper asked for Lente and Ultralente insulins, which have been withdrawn: Lente - onset 1-3 h, peak 6-12 h, duration 18-24 h; Ultralente - onset 4-6 h, peak 10-16 h, duration 20-36 h.)"""),
    it("6. Describe the oral glucose tolerance test.", 1.5,
       [("Preparation: normal carbohydrate diet (at least 150 g/day) for 3 days, overnight fast 8-14 h, no smoking/ exercise during test, seated", 0.5),
        ("Fasting plasma glucose sample; then 75 g anhydrous glucose (82.5 g monohydrate) in 250-300 mL water drunk over 5 minutes (children 1.75 g/kg, max 75 g)", 0.5),
        ("Plasma glucose 2 hours later (fluoride tube); interpretation: 2-h < 140 normal, 140-199 IGT, >= 200 mg/dl diabetes", 0.5)],
       """Preparation: the person eats a normal diet containing at least 150 g of carbohydrate a day for 3 days, then fasts overnight for 8-14 hours (water allowed); the test is done in the morning, at rest, without smoking; drugs that affect glucose are noted.
Procedure: take a fasting venous blood sample (fluoride tube); the person then drinks 75 g of anhydrous glucose (82.5 g glucose monohydrate) dissolved in 250-300 mL of water within 5 minutes (children 1.75 g/kg, maximum 75 g); a second sample is taken exactly 2 hours after the drink (in pregnancy also at 1 hour).
Interpretation (WHO, plasma glucose): 2-hour value below 140 mg/dl normal; 140-199 mg/dl impaired glucose tolerance; 200 mg/dl (11.1 mmol/L) or more diabetes; fasting 126 mg/dl or more diabetes."""),
    it("7. What are the criteria for the diagnosis of diabetes mellitus?", 2.5,
       [("Fasting plasma glucose >= 126 mg/dl (7.0 mmol/L) (fast of at least 8 h)", 0.5),
        ("2-hour plasma glucose >= 200 mg/dl (11.1 mmol/L) during 75 g OGTT", 0.5),
        ("HbA1c >= 6.5% (48 mmol/mol) in a standardised laboratory", 0.5),
        ("Random plasma glucose >= 200 mg/dl with classic symptoms (polyuria, polydipsia, weight loss) or hyperglycaemic crisis", 0.5),
        ("Without symptoms, an abnormal result must be confirmed by a repeat test (same or another test) on another day", 0.5)],
       """WHO/ ADA criteria - diabetes is diagnosed by any one of:
1. Fasting plasma glucose of 126 mg/dl (7.0 mmol/L) or more (no calories for at least 8 hours).
2. Plasma glucose of 200 mg/dl (11.1 mmol/L) or more 2 hours after a 75 g oral glucose load (OGTT).
3. HbA1c of 6.5% (48 mmol/mol) or more, measured by a standardised method.
4. Random plasma glucose of 200 mg/dl (11.1 mmol/L) or more in a person with classic symptoms of hyperglycaemia (polyuria, polydipsia, unexplained weight loss) or a hyperglycaemic crisis.
In a person without symptoms, the diagnosis should be confirmed by repeating the test (or a different test) on another day."""),
    it("8. What is the WHO definition of metabolic syndrome?", 2.5,
       [("Essential: insulin resistance - type 2 diabetes, impaired fasting glucose, impaired glucose tolerance (or insulin resistance on clamp)", 1),
        ("Plus any two: BP >= 140/90 or on treatment; raised triglycerides >= 150 mg/dl and/ or low HDL (< 35 mg/dl men, < 39 mg/dl women)", 0.75),
        ("Central obesity: waist:hip ratio > 0.90 (men), > 0.85 (women) and/ or BMI > 30; microalbuminuria (urinary albumin excretion >= 20 µg/min or albumin:creatinine >= 30 mg/g)", 0.75)],
       """The WHO (1998/1999) definition of the metabolic syndrome requires evidence of insulin resistance - type 2 diabetes, impaired fasting glucose, impaired glucose tolerance, or (with normal glucose) glucose uptake below the lowest quartile on a hyperinsulinaemic euglycaemic clamp - PLUS any two of the following:
1. Raised blood pressure: 140/90 mmHg or more, or on antihypertensive treatment.
2. Dyslipidaemia: triglycerides 150 mg/dl (1.7 mmol/L) or more and/ or HDL cholesterol below 35 mg/dl (0.9 mmol/L) in men or below 39 mg/dl (1.0 mmol/L) in women.
3. Central obesity: waist-to-hip ratio above 0.90 in men or above 0.85 in women, and/ or BMI above 30 kg/m².
4. Microalbuminuria: urinary albumin excretion rate of 20 µg/min or more, or albumin-to-creatinine ratio of 30 mg/g or more."""),
    it("9. What are the flaws of the WHO criteria for the diagnosis of metabolic syndrome?", 1.5,
       [("Insulin resistance/ glucose abnormality is obligatory and needs OGTT or clamp - complex, costly, not practical in clinics; excludes people without glucose abnormality", 0.5),
        ("Microalbuminuria and waist-hip ratio/ BMI are not routine; cut-offs not adjusted for ethnicity (Asians develop risk at lower waist/ BMI)", 0.5),
        ("Different from other definitions (NCEP ATP III, IDF) - poor agreement; adds little to cardiovascular risk prediction beyond its components; treats the components separately anyway", 0.5)],
       """1. Insulin resistance (a glucose abnormality) is obligatory, and proving it needs an OGTT or a euglycaemic clamp - impractical, costly and not available in routine practice; people with all other features but normal glucose are excluded.
2. It uses measures that are not routine (microalbuminuria, waist-to-hip ratio) and fixed cut-offs for obesity and lipids that are not adjusted for ethnicity - South Asians, including Bhutanese, develop risk at a lower BMI and waist size.
3. It differs from other definitions (NCEP ATP III, IDF), so prevalence estimates vary; and the syndrome predicts cardiovascular risk no better than its individual components (blood pressure, lipids, glucose), which are treated individually in any case."""),
    it("10. Name the long-term benefits of exercise in diabetes.", 2,
       [("Improves insulin sensitivity and glucose uptake - better glycaemic control (lower HbA1c), less medication", 0.5),
        ("Weight loss/ maintenance, reduces visceral fat", 0.5),
        ("Cardiovascular benefits: lowers BP, improves lipids (raises HDL, lowers TG/ LDL), reduces heart attack/ stroke risk", 0.5),
        ("Other: prevents/ delays type 2 diabetes in prediabetes, better fitness, muscle and bone strength, mood/ well-being, sleep", 0.5)],
       """Regular exercise (at least 150 minutes a week of moderate aerobic activity plus resistance exercise twice a week): improves insulin sensitivity and glucose uptake by muscle, so HbA1c falls and fewer drugs are needed; helps weight loss and maintenance and reduces visceral fat; lowers blood pressure, raises HDL and lowers triglycerides and LDL, reducing heart attack, stroke and peripheral vascular disease; delays or prevents type 2 diabetes in people with prediabetes; improves cardiorespiratory fitness, muscle strength, bone density and balance; improves mood, sleep, stress and quality of life."""),
    it("11. Classify and describe the oral glucose-lowering (oral hypoglycaemic) drugs used in the treatment of diabetes in Bhutan with regard to mechanism of action, dose and side effects.", 5,
       [("Biguanide - metformin: reduces hepatic glucose output, increases insulin sensitivity; 500 mg once/ twice daily with food up to 2-2.5 g/day; GI upset, metallic taste, B12 deficiency, lactic acidosis (avoid if eGFR < 30); no hypoglycaemia, weight neutral", 2),
        ("Sulfonylureas - glibenclamide 2.5-15 mg/day, gliclazide 40-320 mg/day, glipizide/ glimepiride 1-4 mg: close K-ATP channels on beta cells - stimulate insulin release; hypoglycaemia, weight gain", 2),
        ("Others (any one with mechanism/ side effect): DPP-4 inhibitors (sitagliptin 100 mg), SGLT2 inhibitors (empagliflozin 10-25 mg - genital infection, volume loss), pioglitazone 15-45 mg (oedema, heart failure), acarbose (flatulence)", 1)],
       """Oral glucose-lowering drugs (those on the Bhutan essential medicines list are mainly metformin and the sulfonylureas):
1. Biguanides - metformin: first-line drug. Mechanism: reduces hepatic glucose production (gluconeogenesis) and improves peripheral insulin sensitivity. Dose: 500 mg once or twice daily with meals, increased gradually to a maximum of about 2-2.5 g a day in divided doses. Side effects: gastrointestinal upset (nausea, diarrhoea, abdominal discomfort), metallic taste, vitamin B12 deficiency with long use, and rarely lactic acidosis (avoid when eGFR is below 30 mL/min, in severe liver disease, hypoxia, shock and with iodinated contrast). It does not cause hypoglycaemia on its own and does not cause weight gain.
2. Sulfonylureas - glibenclamide (2.5-15 mg a day), gliclazide (40-320 mg a day; modified release 30-120 mg once daily), glipizide (2.5-20 mg), glimepiride (1-4 mg once daily). Mechanism: bind to and close ATP-sensitive potassium channels on pancreatic beta cells, stimulating insulin release (need working beta cells). Side effects: hypoglycaemia (especially glibenclamide, in the elderly and in renal failure), weight gain, rarely rashes and cholestatic jaundice.
3. Other classes (less used/ newer): DPP-4 inhibitors (sitagliptin 100 mg once daily, vildagliptin) - prolong incretin action; well tolerated. SGLT2 inhibitors (empagliflozin 10-25 mg, dapagliflozin 10 mg) - increase urinary glucose loss; genital fungal infections, UTI, dehydration, euglycaemic ketoacidosis; protect heart and kidneys. Thiazolidinediones (pioglitazone 15-45 mg) - PPAR-gamma agonists improving insulin sensitivity; fluid retention, heart failure, weight gain, fractures. Alpha-glucosidase inhibitors (acarbose 25-100 mg with meals) - slow carbohydrate absorption; flatulence, diarrhoea. Meglitinides (repaglinide) - short-acting secretagogues; hypoglycaemia."""),
    it("12. What do you understand by gestational diabetes? What are the risks to the mother and the risks of diabetes to the foetus?", 5,
       [("Definition: glucose intolerance/ hyperglycaemia first detected in pregnancy (usually 24-28 weeks) not meeting overt diabetes criteria; WHO 2013: fasting 92-125 mg/dl, 1 h >= 180, 2 h 153-199 mg/dl after 75 g OGTT", 1),
        ("Maternal risks: pre-eclampsia/ hypertension, polyhydramnios, infections (UTI), operative/ caesarean delivery, birth trauma, PPH; recurrence in later pregnancies and type 2 diabetes later (up to 50% in 5-10 years)", 2),
        ("Fetal/ neonatal risks: macrosomia - shoulder dystocia, birth injury; neonatal hypoglycaemia, respiratory distress, jaundice, hypocalcaemia, polycythaemia; stillbirth; congenital anomalies with pre-existing diabetes; later childhood obesity/ diabetes", 2)],
       """Gestational diabetes mellitus (GDM) is hyperglycaemia (carbohydrate intolerance) that is first recognised during pregnancy, usually at 24-28 weeks, and does not reach the level of overt diabetes. By WHO 2013 criteria (75 g OGTT) it is diagnosed by any one of: fasting plasma glucose 92-125 mg/dl, 1-hour 180 mg/dl or more, or 2-hour 153-199 mg/dl. It results from placental hormones (human placental lactogen, progesterone, cortisol) causing insulin resistance that the mother's beta cells cannot overcome.
Risks to the mother: pre-eclampsia and gestational hypertension; polyhydramnios; urinary and vaginal infections; preterm labour; increased induction of labour, caesarean section and instrumental delivery; perineal trauma and postpartum haemorrhage from a big baby; recurrence of GDM in later pregnancies; and a high risk of type 2 diabetes later in life (up to half within 5-10 years) and of cardiovascular disease.
Risks to the foetus and newborn: macrosomia (maternal glucose crosses the placenta and fetal hyperinsulinaemia stimulates growth) leading to shoulder dystocia, brachial plexus injury and fractures; unexplained stillbirth; neonatal hypoglycaemia; respiratory distress syndrome (delayed lung maturity); neonatal jaundice, hypocalcaemia and polycythaemia; and, with pre-existing diabetes poorly controlled in early pregnancy, congenital anomalies (heart, neural tube, caudal regression) and miscarriage. In later life the child has a higher risk of obesity and type 2 diabetes."""),
    it("13. Mention in brief the clinical features (symptoms and signs) of autonomic neuropathy in diabetes mellitus.", 5,
       [("Cardiovascular: resting tachycardia/ fixed heart rate, postural (orthostatic) hypotension - dizziness, fainting; silent myocardial ischaemia; exercise intolerance", 1.5),
        ("Gastrointestinal: gastroparesis (early satiety, nausea, vomiting, bloating, erratic glucose), diarrhoea (often nocturnal), constipation, faecal incontinence, dysphagia", 1),
        ("Genitourinary: neurogenic bladder - poor stream, retention, overflow incontinence, recurrent UTI; erectile dysfunction, retrograde ejaculation; vaginal dryness", 1),
        ("Sudomotor/ other: anhidrosis of feet (dry cracked skin), gustatory sweating; hypoglycaemia unawareness; pupillary abnormalities (small, poor light reaction)", 1.5)],
       """Diabetic autonomic neuropathy affects many systems:
1. Cardiovascular: resting tachycardia and a fixed heart rate that does not vary with breathing; postural (orthostatic) hypotension - dizziness, blurred vision or fainting on standing (fall in systolic BP of 20 mmHg or more); exercise intolerance; painless (silent) myocardial ischaemia/ infarction; risk of sudden death and of instability under anaesthesia.
2. Gastrointestinal: gastroparesis - early satiety, fullness, nausea, vomiting of undigested food, bloating and erratic blood glucose; oesophageal dysmotility (dysphagia, heartburn); diabetic diarrhoea (often nocturnal) alternating with constipation; faecal incontinence.
3. Genitourinary: neurogenic (atonic) bladder - reduced sensation of filling, weak stream, incomplete emptying, retention with overflow incontinence and recurrent urinary infections; erectile dysfunction and retrograde ejaculation in men; reduced vaginal lubrication and sexual dysfunction in women.
4. Sudomotor: loss of sweating in the feet and legs (dry, cracked skin, risk of foot ulcers), with compensatory sweating of the upper body and gustatory sweating (sweating of the face after eating).
5. Metabolic and others: hypoglycaemia unawareness (loss of warning symptoms); pupillary abnormalities (small pupils, slow reaction to light, poor dark adaptation); warm feet with distended veins (arteriovenous shunting) contributing to Charcot foot."""),
    it("14. Describe the role of diet in the management of diabetes mellitus.", 5,
       [("Aims: good glucose control, ideal body weight, normal lipids and BP, prevent hypoglycaemia and complications; individualised, culturally appropriate (rice-based Bhutanese diet), dietitian", 1),
        ("Energy: calories to reach/ keep ideal weight (weight loss 5-10% in overweight); regular meals matched to drugs/ insulin; no skipping meals", 1),
        ("Carbohydrate 45-60% mainly complex, high-fibre, low glycaemic index (red rice, whole grains, pulses, vegetables); smaller rice portions; avoid sugar, sweets, sweet drinks, sweetened suja/ tea", 1.5),
        ("Fat < 30% (limit saturated fat, butter, cheese, fried food, fatty meat); protein 15-20%; salt < 5 g/day; limit alcohol (ara, beer); fruit in moderation; plate method", 1.5)],
       """Medical nutrition therapy is the foundation of diabetes care, together with exercise and drugs. Its aims are to keep blood glucose near normal, reach and keep a healthy weight, control lipids and blood pressure, prevent hypoglycaemia (especially with insulin and sulfonylureas) and delay complications. Advice should be individualised and fit local foods and habits.
1. Energy: enough calories for ideal body weight - in overweight patients a modest reduction (500 kcal/day) to lose 5-10% of weight, which improves glycaemic control markedly.
2. Regular meals: three meals a day (with small snacks if on insulin/ sulfonylureas) at regular times, matched to the drugs; do not skip meals.
3. Carbohydrates: about 45-60% of energy, mainly complex, high-fibre, low glycaemic index foods - red rice, whole grains, buckwheat, pulses (dal), vegetables; reduce portion size of white rice; avoid sugar, sweets, honey, sweetened drinks and sweet tea; fruit in moderation (whole fruit, not juice).
4. Fibre: 25-40 g a day from vegetables, pulses and whole grains - slows glucose absorption and lowers cholesterol.
5. Fats: under 30% of energy; reduce saturated and trans fats (butter, ghee, cheese - datshi, fatty pork/ beef, fried snacks), use small amounts of vegetable oil; fish and lean meat.
6. Protein: 15-20% of energy (pulses, eggs, fish, lean meat, low-fat milk); less if there is nephropathy.
7. Salt: less than 5 g a day (hypertension); limit alcohol (ara, beer, wine) - it causes hypoglycaemia and weight gain - and stop smoking.
8. Practical tools: the plate method (half vegetables, a quarter protein, a quarter starch), food exchange lists, label reading, and regular review by a dietitian with self-monitoring of glucose."""),
    it("15. How will you manage diabetic ketoacidosis? Outline the principles of management of DKA.", 10,
       [("Diagnosis/ assessment: glucose > 250 mg/dl (or known diabetes), ketones (blood > 3 mmol/L or urine 2+), acidosis pH < 7.3/ bicarbonate < 15-18; ABC, GCS (unconscious - airway, NG tube), two IV lines; investigations - ABG/ VBG, electrolytes, urea, creatinine, CBC, urine, cultures, ECG, CXR; find precipitant (here UTI, irregular drugs)", 2),
        ("Fluids: 0.9% saline 1 L in the first hour (faster if shocked), then 1 L over 2 h, 2 h, 4 h, 4 h, 6 h (about 6-8 L in 24 h); add 5-10% dextrose when glucose < 250 mg/dl while continuing insulin", 2),
        ("Insulin: fixed-rate IV infusion of soluble insulin 0.1 unit/kg/h (after K+ checked; hold if K+ < 3.3); aim glucose fall 50-70 mg/dl/h and ketones fall 0.5 mmol/L/h; continue basal/ long-acting insulin", 2),
        ("Potassium: none if > 5.5; 20-40 mmol/L of fluid if 3.3-5.5; delay insulin and replace if < 3.3; bicarbonate only if pH < 6.9; correct phosphate/ magnesium if low", 2),
        ("Treat cause - antibiotics for UTI/ sepsis; monitoring - hourly glucose, vitals, GCS, urine output (catheter), 2-4 hourly electrolytes/ VBG; thromboprophylaxis; watch cerebral oedema, hypoglycaemia, hypokalaemia; resolution (pH > 7.3, bicarbonate > 15, ketones < 0.6) - switch to SC insulin (overlap 30-60 min) when eating; education", 2)],
       """Diabetic ketoacidosis (here precipitated by a urinary tract infection and irregular treatment; DKA can occur in type 2 diabetes under stress - hyperosmolar hyperglycaemic state must also be considered) is diagnosed by hyperglycaemia (above 250 mg/dl or known diabetes), ketonaemia (blood ketones 3 mmol/L or more, or ketonuria 2+ or more) and metabolic acidosis (pH below 7.3 and/ or bicarbonate below 15-18 mmol/L). Principles: correct fluid loss, give insulin, replace potassium, treat the cause, monitor closely and prevent complications.
1. Immediate assessment and resuscitation: ABC - he is unconscious, so protect the airway (recovery position, oxygen, nasogastric tube to prevent aspiration, consider intubation if GCS is 8 or less); two large-bore IV cannulae; check capillary glucose and ketones; send blood for venous/ arterial blood gas, sodium, potassium, chloride, urea, creatinine, glucose, full blood count, CRP, blood culture; urine for ketones, microscopy and culture; ECG (potassium effects, silent MI) and chest X-ray. Calculate anion gap and osmolality. Admit to HDU/ ICU; insert a urinary catheter and keep an hourly chart.
2. Fluids: fluid deficit is about 100 mL/kg. Give 0.9% sodium chloride - 1 litre in the first hour (500 mL boluses over 10-15 minutes if systolic BP is below 90 mmHg), then 1 litre over 2 hours, 1 litre over 2 hours, 1 litre over 4 hours, 1 litre over 4 hours and 1 litre over 6 hours, adjusted for age, heart and kidney function. When blood glucose falls below 250 mg/dl (14 mmol/L), add 10% (or 5%) dextrose at about 125 mL/hour alongside the saline so that insulin can continue until ketosis clears.
3. Insulin: start a fixed-rate intravenous infusion of soluble (regular) insulin at 0.1 unit/kg/hour (e.g. 50 units in 50 mL saline by syringe pump) once the potassium is known to be 3.3 mmol/L or more. Aim for a fall in blood ketones of 0.5 mmol/L/hour (or bicarbonate rise of 3 mmol/L/hour) and of glucose of 50-70 mg/dl/hour; increase the rate by 1 unit/hour if targets are not met. Continue any long-acting basal insulin. Where infusion pumps are not available, IM/ SC regular insulin protocols (e.g. 0.1 unit/kg hourly) can be used.
4. Potassium: total body potassium is low even if serum potassium is normal or high, and insulin drives it into cells. Serum potassium above 5.5 mmol/L - give none; 3.3-5.5 mmol/L - add 20-40 mmol KCl to each litre of fluid; below 3.3 mmol/L - give potassium first and delay insulin. Check potassium at 1-2 hours and then every 2-4 hours.
5. Bicarbonate is not routinely given (only if pH is below 6.9 or there is life-threatening hyperkalaemia); replace phosphate or magnesium only if very low.
6. Treat the precipitating cause: here urinary tract infection/ urosepsis - start IV antibiotics after cultures (e.g. ceftriaxone); look for other causes (MI, pneumonia, omitted drugs).
7. Monitoring: hourly capillary glucose and ketones, pulse, BP, respiration, GCS and urine output; venous gas and electrolytes at 1, 2 and then every 2-4 hours; strict fluid balance; ECG monitoring if potassium is abnormal; thromboprophylaxis with low-molecular-weight heparin; pressure-area care.
8. Watch for complications: hypoglycaemia and hypokalaemia (from treatment), cerebral oedema (headache, falling GCS - mainly in children/ young adults; avoid over-rapid fluid and osmolality change), fluid overload/ pulmonary oedema, aspiration pneumonia, thrombosis, acute kidney injury.
9. Resolution and follow-up: DKA has resolved when pH is above 7.3, bicarbonate above 15 mmol/L and blood ketones below 0.6 mmol/L. When the patient is awake and eating, start subcutaneous insulin (basal-bolus or premixed) and stop the IV infusion 30-60 minutes after the first SC dose. Review long-term treatment (he may need insulin; poor adherence), educate on adherence, sick-day rules, glucose monitoring, diet and early treatment of infections, and arrange follow-up."""),
])
PATTERN = STANDARD
