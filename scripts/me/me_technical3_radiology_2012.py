"""ME Technical Paper III (Subject Specialisation Paper), Radiology, BCSE 2012 - real paper (RCSC PDF; exam held 14 October 2012;
RCSC title "Subject Specialization Paper for Radiology & Imaging Sc. Technology"). The PDF is a scanned image with no text layer:
every question and option was typed from the page images (all 8 pages present). Standard pattern, same as the 2024 Radiology paper
(the latest): 30 MCQs, 4 short answers x 5, two 50-mark cases (answer one), so it is ADDED to the pattern.
Repeats (already live as real RCSC questions; recorded as 2012 appearances, NOT loaded and not padded): MCQ 1 (nucleus of an atom
- 2020), MCQ 5 (reduce exposure to the patient: high kV/low mAs, collimation, filtration - 2024), MCQ 16 (suture between the
parietal bones - 2021), MCQ 28 (ultrasound frequency range in medical imaging - 2020); short answer 1 (hazards of radiation - 2020
Case II Q5); short answer 4 (labelled diagram of a rotating-anode X-ray tube - 2024 short answer 3; functions of the X-ray tube
shield - 2016 Case 1 Q4 (ii)); Case 1 view (i) chest PA (exposure, centring and image quality - 2024 Case I Q1 and 2022 Case I
Q2). Part I therefore has 24 real + 2 new MCQs (26) and Part II has 2 short answers.
Kept (similar topic only): MCQ 11 (film badge with a lead apron in fluoroscopy) - the only similar live item is a NEW question
Claude wrote for 2016, so the real RCSC item is kept; MCQ 3 vs live photoelectric items; MCQ 13 vs the live 'size and shape of
the electron stream'; MCQ 14 vs the live line-focus items; MCQ 29 vs the live 'A cystogram is used to visualise the'; short
answer 2 (electron-target interactions in the tube) vs the live 'two interactions most frequent in diagnostic radiology' (photon-
matter, a different question); short answer 3 (compare US, CT and MRI) vs live CT-vs-MRI brain items; Case 2 (design and layout of
the X-ray unit in the Central Regional Referral Hospital) vs the live 2021 Case I e) on the CT unit.
Replaced by new MCQs (marked new): 10 (MPD of 5 rem/year for a male worker is out of date - ICRP 103 limit is 20 mSv a year
averaged over 5 years, and 'male' limits no longer exist) -> N1; 22 (patient asks for results: 'told to ask the radiologist' and
'assured that the referring physician will be informed' are both defensible) -> N2.
Re-layout: short answer 2 is split into a) name the interactions (2) and b) describe two (3); short answer 3 is one 5-mark question.
Case 1 was printed as one 50-mark question listing ten X-ray views (5 marks each); with view (i) dropped as a repeat, the nine
remaining views are re-marked to keep 50: abdomen AP, cervical spine lateral, skull AP, PNS and shoulder Y-view 6 marks each,
ankle mortise, wrist AP, elbow lateral and KUB AP 5 marks each. Case 2 was printed as one 50-mark essay ('describe in detail how
you would go about it'); it is split into its natural parts: 1. planning process and needs assessment (10), 2. location and
layout/ patient flow (10), 3. radiation shielding and safety design (15), 4. equipment, services, staffing and commissioning (15).
Typing fixes: MCQ 6 'par-to high-speed' -> 'par- to high-speed'; MCQ 11 options 'Outside the apron level of the waist' ->
'Outside the apron at the level of the waist' (and similar); MCQ 16 'Saggital' -> 'Sagittal'; MCQ 24 'an MRI contrast' -> 'an MRI
contrast agent'.
FLAGGED for a radiology expert: exposure factors in the Case 1 model answers are typical values (they depend on the equipment,
film-screen/ CR/ DR and patient size); Case 1 'PNS AP view' - the paranasal sinuses are normally taken PA (occipitomental/ Waters
and occipitofrontal/ Caldwell); the model answer gives these. Case 2: Bhutan regulatory body/ licensing for X-ray facilities
written in general terms (national radiation protection regulator).
Figures: none.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Radiology): BCSE 2012, batch 1"
GROUP_TAG = "radio2012"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "radiology"
ADDS_TO_PAPER = True  # 2024 is the latest Radiology paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2012 Main Examination, Technical Paper III, Radiology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Radiology"

_M = [
    (1, "The nucleus of the atom consists of", ["electrons and protons", "electrons and positrons", "protons and neutrons", "positrons and neutrinos"]),
    (2, "Which of the following statements regarding electrons is correct?", ["They have a positive charge", "They are equal to the number of protons in a non-ionized atom", "They are equal to the number of neutrons in a non-ionized atom", "They have no charge"]),
    (3, "In the diagnostic energy range, absorption of radiation using diagnostic machines is known as", ["Compton absorption", "photoelectric absorption", "annihilation effect", "pair production"]),
    (4, "Gonadal exposure should be minimized in order to prevent", ["somatic effects", "erythema", "genetic damage", "cataracts"]),
    (5, "Which of the following will help reduce exposure to the patient? 1. High kV, low mAs 2. Collimation 3. Filtration", ["1 and 2 only", "1 and 3 only", "2 and 3 only", "1, 2 and 3"]),
    (6, "Which of the following will provide radiation protection for the patient and also preserve radiographic contrast? 1. Close collimation 2. Change from par- to high-speed screen and decrease mAs 3. High kV, low mAs techniques", ["1 and 2 only", "1 and 3 only", "2 and 3 only", "1, 2 and 3"]),
    (7, "Which of the following is NOT considered part of inherent filtration?", ["The glass envelope of the tube", "Housing material", "The oil insulation", "Aluminium"]),
    (8, "The unit of dose equivalent that is used to express radiation exposure to living tissue is", ["roentgen", "rad", "rem", "erg"]),
    (9, "Which one of the following determines the radiation quality of any given x-ray beam?", ["Heat of the filament", "kVp", "mAs", "Size of the focal spot"]),
    (10, "The MPD for a male occupationally exposed worker is", ["0.05 rem/year", "0.5 rem/year", "5.0 rem/year", "50.0 rem/year"]),
    (11, "When lead aprons are employed during fluoroscopy, film badges should be worn", ["Outside the apron at the level of the waist", "Inside the apron at the level of the waist", "Inside the apron at the level of the neck", "Outside the apron at the level of the neck"]),
    (12, "If it is necessary for a patient to be held by another person during radiography, the best choice would be", ["An older adult relative", "A young adult relative", "A radiologic technologist", "A radiologist"]),
    (13, "The stream of electrons in an x-ray tube is focused by", ["Line focus principle", "Potential difference", "Molybdenum collar around the filament", "Tilted target"]),
    (14, "The size of the effective focal spot depends on the", ["Cathode connection", "Angle of the anode", "Rotor motor", "Target material"]),
    (15, "Which of the following is NOT a property of x-rays?", ["Highly penetrating invisible rays", "Electrically neutral", "Monoenergetic wavelengths", "Travel in straight lines"]),
    (16, "The suture that separates the parietal bones is called", ["Lambdoid suture", "Coronal suture", "Metopic suture", "Sagittal suture"]),
    (17, "The common bile duct opens into the", ["Medial wall of the first part of the duodenum", "Medial wall of the second part of the duodenum", "Lateral wall of the second part of the duodenum", "Medial wall of the third part of the duodenum"]),
    (18, "The stomach is located primarily within the", ["Right lower quadrant (RLQ)", "Right upper quadrant (RUQ)", "Left upper quadrant (LUQ)", "Left lower quadrant (LLQ)"]),
    (19, "Normally a patient is asked to inhale deeply when having the lungs x-rayed. Which of the following is the BEST reason for that?", ["More uniform density", "Increased contrast", "Greater magnification", "Greater area of lung structures shown"]),
    (20, "To demonstrate a pleural effusion in the chest of a patient who is unable to be put in an erect position, which of the following might you use?", ["Transthoracic", "Supine", "Lateral decubitus", "Trendelenburg"]),
    (21, "The abdominal aorta bifurcates into the left and right", ["Common iliac arteries", "Popliteal arteries", "Femoral arteries", "Tibial arteries"]),
    (22, "If the patient asks the radiographer about the results of his examination, he should be", ["Told to ask the radiologist", "Informed of the findings", "Assured that the referring physician will be informed", "Referred to the chief technologist"]),
    (23, "What form of energy is used in MRI?", ["Radiowaves", "Sound waves", "X rays", "Ultraviolet"]),
    (24, "What effect does an MRI contrast agent have on the tissue?", ["The cells within the tissue produce extra hydrogen molecules", "All tissues within the slice become darker", "The rate of relaxation of the protons within the tissue is altered", "The rate of precession of each proton is sped up"]),
    (25, "Thorough patient preparation and education prior to a CT scan will do which of the following?", ["Reduce repeat radiation dose", "Reduce patient anxiety", "Ensure best possible images", "All of the above"]),
    (26, "Which of the following is FALSE in CT imaging?", ["Reducing slice thickness reduces patient dose", "Noise reduction often leads to an increased patient dose", "An obese patient requires increased dose to produce an image with an acceptable noise level", "A high resolution CT chest will deliver greater dose per slice than a routine chest CT"]),
    (27, "All of the following are true about ultrasound EXCEPT", ["The frequencies of ultrasound used in medical imaging are in the range of 1-20 MHz", "Ultrasound examinations are non-invasive", "The amount of attenuation of an ultrasound beam is directly proportional to its frequency", "Lateral resolution cannot be improved by using focused transducers"]),
    (28, "The frequencies of ultrasound used in medical imaging are in the range of", ["1-20 Hz", "1-20 MHz", "10-20 MHz", "10-20 kHz"]),
    (29, "Which of the following is a radiographic study of the urinary bladder that involves the direct injection of a contrast medium through a catheter?", ["Intravenous pyelogram", "Intravenous urogram", "Retrograde pyelogram", "Cystogram"]),
    (30, "Compression is used during excretory urography in order to accomplish which of the following?", ["Aiding in the excretion process", "Immobilizing the patient", "Preventing the patient from breathing during the exposure", "Retaining the contrast medium in the collecting system"]),
]
