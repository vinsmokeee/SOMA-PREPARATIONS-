"""ME Technical Paper III (Subject Specialisation Paper), Biomedical Engineering, BCSE 2010 - real paper (PDF from the RCSC
site, sent by the founder; exam held 24 November 2010). The PDF has a text layer; the cover says 6 pages and all 6 are present.
Printed layout: 30 MCQ x 1, 4 short answers x 5, Case 1 or Case 2 x 50 = STANDARD, the same as the 2024 paper (the latest
Biomedical Engineering paper), so it is ADDED to the pattern (ADDS_TO_PAPER = True, PATTERN = STANDARD).
Repeats (same question already live for Biomedical Engineering; recorded as 2010 appearances, NOT loaded and not padded):
- MCQ 1 (EEG records brain activity) = 2013 MCQ 1.
- MCQ 10 (wavelength of the blue light used in phototherapy) = 2013 MCQ 30.
- MCQ 14 (interferential machine - which department) = live MCQ with the same stem.
- MCQ 16 (which amplifier is used in an ECG machine) = 2024 MCQ 'Which kind of amplifier is used in the ECG recording system?'.
- MCQ 17 (cardiotocograph) = 2013 MCQ 26 (same wording).
- MCQ 19 (what does 7812 denote) = 2013 MCQ 13 ('7812 ... what does the number 12 mean?').
- MCQ 22 (monochromator) = 2013 MCQ 25 (same wording).
- Short answer 4 (what is a ventilator, types of ventilator, PEEP, CMV, SIMV, CPAP): the terms are live in the 2015 Case 1
  Question 2 (PEEP, CMV, SIMV, CPAP) and the types of ventilator in the 2013 Case 1 Question 1 - whole question dropped.
- Case 1 a) (block diagram of an X-ray machine with its components) = 2024 Case II Question 4.
- Case 2 a) (stages of the medical equipment life cycle, illustrated and explained) = live Case II question 3 'What is
  medical equipment life cycle? Explain in detail with a diagram'.
Part I therefore has 23 MCQs and Part II three short answers here.
Kept although similar in topic: MCQ 29 (Nd:YAG fundamental wavelength 1064 nm) - the live 2024 MCQ asks only which band
(near infrared); new MCQ 5 (Severinghaus electrode, pCO2) is close in form to the live Clark-electrode MCQ but asks the other
electrode; MCQ 25 (types
of leakage current) differs from the 2013 earth-leakage MCQ; Case 1 c) X-ray room layout differs from the 2013 MCQ on wall
thickness and the 2024 installation question.
Re-layout: short answers printed no sub-marks: 1 and 2 shown as parts a) 3 + b) 2 marks; 3 is one 5-mark question. Case 1
keeps printed parts b), c), d) as Questions 1-3 marked 14, 16 and 20 (d's three machines kept as (i)-(iii)) so the case still
totals 50; Case 2 keeps b), c), d), e) as Questions 1-4 marked 10, 12, 12 and 16 (total 50). Case 2 b) now names the life-cycle
stages in its own text, because part a) (where they were asked) is a repeat.
Replaced by new MCQs of the same kind (marked new):
- 3 (anaesthetic machine pipeline pressure '60 PSI / 4 bar / 400 kPa / all of the above'): the usual pipeline pressure is
  about 50-55 psi (US) or 4 bar = 400 kPa (UK/ HTM 02-01); 60 psi is not a standard value and the options are only roughly
  equal - flawed.
- 8 (a feature of 3G - SMS, VOIP, MMS, TDD): SMS and MMS are 2G/2.5G services, while VoIP and TDD (TD-SCDMA) can both be
  argued - no single key.
- 9 (wavelength 'denoted by'): λ = c/f; no option gives speed of light / frequency - no right option.
- 20 (American equipment used in Bhutan - key 'step-up transformer'): US equipment runs on 110-120 V, 60 Hz and Bhutan's
  mains is 230 V, 50 Hz, so a step-DOWN transformer is needed - no right option.
- 23 (blood gas analyser measures 'pH, pCO2, pO2' or 'all of the above'): many modern blood gas analysers also measure
  Na, K and Cl, so c and d can both be defended.
- 28 (surgical diathermy frequency '1-3 MHz' or '1-300 kHz'): electrosurgical units work at about 0.3-3 MHz (often
  300-500 kHz), which overlaps both options - ambiguous.
- 30 (main difference between TQM and Six Sigma - approach/ rating/ procedure/ result): no single defensible key.
Kept after checking: MCQ 4 (type CF = F-type (floating) applied part with the lowest allowed leakage currents, for direct
cardiac contact - option c, the only option naming an F-type applied part; 'chock' -> shock); MCQ 6 (inputs 0 and 1 to a
NAND give 1; NOR of 1 and 0 gives 0 - letters 'O' and 'I' typed as 0 and 1); MCQ 13 (an oxygen (FiO2) cell is part of a
ventilator); MCQ 2 'Plethymosgraph' -> Plethysmograph; MCQ 29 'Nd-YAD' -> Nd:YAG.
Web checks (founder rule 1 Dec 2026): Bhutan mains supply 230 V, 50 Hz (World Standards, 'Bhutan - plugs, voltage and
frequency', https://www.worldstandards.eu/electricity/plug-voltage-by-country/bhutan/); pipeline pressure 4 bar/ 400 kPa (UK
HTM 02-01 Medical gas pipeline systems Part B: medical air for respiratory use 400 kPa, surgical air 700 kPa,
https://www.england.nhs.uk/wp-content/uploads/2021/05/HTM_02-01_Part_B.pdf);
Six Sigma = 3.4 defects per million opportunities (ASQ, 'What is Six Sigma?', https://asq.org/quality-resources/six-sigma).
Figures: none in the paper (Case 1 Question 2 and Case 2 Question 2 ask the student to draw).
Flag for the expert: short answer 2 b) - 'types of incubators' answered as closed (conventional) incubators, open care
systems/ radiant warmers, transport incubators and hybrid incubators; textbooks group them differently. Case 1 Question 1
- the level of X-ray equipment per health-centre level is written from general WHO-style guidance, not from a Bhutan standard
list; the expert should align it with the Ministry of Health's current equipment standards.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Biomedical Engineering): BCSE 2010, batch 1"
GROUP_TAG = "biomed2010"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "biomedical-engineering"
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2010 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Biomedical Engineering"
ADDS_TO_PAPER = True  # 2024 is the latest Biomedical Engineering paper: its layout stays

MCQ = r"""[
{"n": 2, "stem": "Instruments used to detect the arterial pulse and pulse pressure waveforms in the extremities are called:", "opts": ["Sphygmomanometers", "Plethysmographs", "Flow meters", "Electrocardiographs"]},
{"n": 3, "stem": "The pressure in the pipeline system of an anesthetic machine is:", "opts": ["60 PSI", "4 BAR", "400 kPa", "All of the above"]},
{"n": 4, "stem": "Type CF equipment is the degree of protection for the patient against electric shock for:", "opts": ["Applied parts", "Allowable leakage current with earthing insulation", "Allowable leakage current and having an F-type applied part", "None of the above"]},
{"n": 5, "stem": "The phases of CT image formation are:", "opts": ["Data acquisition", "Image reconstruction", "Image display", "All of the above"]},
{"n": 6, "stem": "In a digital circuit, two inputs are 0 and 1. First the two inputs are fed into a NAND gate. Then the output is fed into a NOR gate with another input of 0. The final output is:", "opts": ["0", "1", "NA", "None of the above"]},
{"n": 7, "stem": "Given a time period of 100 seconds, what would be the equivalent frequency?", "opts": ["0.05 Hz", "0.001 Hz", "0.01 Hz", "0.005 Hz"]},
{"n": 8, "stem": "One of the following is a feature of 3G technology:", "opts": ["SMS", "VOIP", "MMS", "TDD"]},
{"n": 9, "stem": "The wavelength (lambda) in an electromagnetic radiation is denoted by:", "opts": ["Velocity / speed of light", "Energy of a wave / Velocity", "Speed of light / Velocity", "Speed of light / Energy of a wave"]},
{"n": 11, "stem": "Identify one of the golden rules of operational amplifiers.", "opts": ["The inputs draw no current", "The inputs draw maximum current", "The output attempts to stabilize the output voltage", "The output sits idle irrespective of the difference in input voltage"]},
{"n": 12, "stem": "Which memory can be selectively erased and reprogrammed electrically, while in circuit?", "opts": ["EPROM", "ROM", "EEPROM", "RAM"]},
{"n": 13, "stem": "An oxygen sensor is a component of which of the following machines?", "opts": ["Capnograph", "Pulse oximeter", "Ventilator", "Cautery machine"]},
{"n": 15, "stem": "Doppler ultrasound provides information about:", "opts": ["Two-dimensional image of the body area being examined", "Frequency generated by the transmitter and receiver transducers", "Shape, size and location of the organ being examined", "Blood flow - its direction and speed"]},
{"n": 18, "stem": "Which of the following telemedicine applications is used to obtain an expert opinion on biopsy reports from specialists?", "opts": ["Teleradiology", "Telecardiology", "Telepathology", "Tele-education"]},
{"n": 20, "stem": "A medical equipment used in America is brought to Bhutan. What device is necessary to make it functional?", "opts": ["UPS", "Stabilizer", "Step up transformer", "An American operator"]},
{"n": 21, "stem": "Total Lung Capacity (TLC) is given by:", "opts": ["Expiratory Reserve Volume + Residual Volume", "Vital Capacity + Residual Volume", "Functional Residual Capacity - Residual Volume", "None of the above"]},
{"n": 23, "stem": "A blood gas analyzer measures:", "opts": ["pH, K and Cl", "pCO2, pO2 and Na", "pH, pCO2 and pO2", "All of the above"]},
{"n": 24, "stem": "The human ear responds to vibrations ranging from:", "opts": ["200 to 2000 Hz", "2000 to 20,000 Hz", "20 to 20,000 Hz", "20,000 to 200,000 Hz"]},
{"n": 25, "stem": "Which of these is a type of leakage current?", "opts": ["Enclosure leakage current", "Earth leakage current", "Patient leakage current", "All of the above"]},
{"n": 26, "stem": "The target or the anode of an X-ray tube is made of:", "opts": ["Copper", "Nickel", "Steel", "Tungsten"]},
{"n": 27, "stem": "Which of the following batteries is preferred for use in current pacemakers?", "opts": ["Mercury battery", "Lithium iodine battery", "Nickel cadmium rechargeable battery", "Nuclear battery"]},
{"n": 28, "stem": "The frequency of currents used in surgical diathermy units is in the range of:", "opts": ["1 - 3 MHz", "1 - 300 kHz", "1 - 30 GHz", "None of the above"]},
{"n": 29, "stem": "The fundamental wavelength of the Nd:YAG laser is:", "opts": ["564 nm", "1064 nm", "2342 nm", "3456 nm"]},
{"n": 30, "stem": "The main difference between TQM (Total Quality Management) and Six Sigma is:", "opts": ["The approach", "The rating", "The procedure", "The result"]}
]"""

KEY = {
    2: ("b", "A plethysmograph records volume (and so pulse) changes in a limb or finger, showing the arterial pulse waveform."),
    4: ("c", "Type CF (cardiac floating) equipment has an isolated (F-type) applied part with the lowest allowed leakage currents, so it can be used in direct contact with the heart (IEC 60601-1)."),
    5: ("d", "CT imaging has three phases: data acquisition (scanning), image reconstruction (computer) and image display."),
    6: ("a", "NAND(0, 1) = 1; NOR(1, 0) = 0."),
    7: ("c", "f = 1/T = 1/100 s = 0.01 Hz."),
    11: ("a", "Golden rules of an ideal op-amp with negative feedback: the inputs draw no current, and the output acts to make the input voltage difference zero."),
    12: ("c", "EEPROM can be erased and rewritten electrically, byte by byte, while in the circuit; EPROM needs UV light."),
    13: ("c", "Ventilators use an oxygen (FiO2) sensor/ cell to measure and alarm on the delivered oxygen concentration."),
    15: ("d", "Doppler ultrasound uses the frequency shift of echoes from moving blood to show the direction and speed of flow."),
    18: ("c", "Telepathology sends pathology (biopsy/ slide) images to a specialist pathologist for an opinion."),
    21: ("b", "TLC = vital capacity + residual volume (about 6 L in an adult)."),
    24: ("c", "The audible range of human hearing is about 20 Hz to 20 kHz."),
    25: ("d", "IEC 60601 limits earth leakage, enclosure (touch) leakage and patient leakage currents."),
    26: ("d", "Tungsten is used for the target: high atomic number and very high melting point (about 3400 °C)."),
    27: ("b", "Lithium-iodine cells are used in modern pacemakers: high energy density, long life (5-10 years) and predictable end of life."),
    29: ("b", "The Nd:YAG laser emits at 1064 nm (near infrared)."),
}
FIX = {}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "Under UK practice (HTM 02-01), the nominal pressure of the oxygen and medical air pipeline supply at the terminal outlets that feed an anaesthetic machine is about", ["1 bar (100 kPa)", "4 bar (400 kPa)", "7 bar (700 kPa)", "137 bar (13,700 kPa)"], "b",
            "Oxygen, nitrous oxide and medical air pipelines run at a nominal 4 bar (400 kPa); 7 bar is surgical air for tools; about 137 bar is a full cylinder."),
    new_mcq(2, T, "Which of the following is a third-generation (3G) mobile communication standard?", ["GSM", "GPRS", "UMTS (W-CDMA)", "Bluetooth"], "c",
            "UMTS with W-CDMA (and CDMA2000) are IMT-2000 (3G) standards; GSM is 2G and GPRS is 2.5G; Bluetooth is a short-range link."),
    new_mcq(3, T, "The wavelength (λ) of an electromagnetic wave of frequency f travelling at the speed of light c is", ["λ = c x f", "λ = c / f", "λ = f / c", "λ = 1 / (c x f)"], "b",
            "c = f λ, so λ = c / f (e.g. 3 x 10^8 m/s / 100 MHz = 3 m)."),
    new_mcq(4, T, "A medical device built only for a 110-120 V, 60 Hz mains supply is to be used on a 230 V, 50 Hz supply. Besides checking that it works on 50 Hz, the device needs", ["a UPS only", "a step-up transformer", "a step-down transformer (230 V to 115 V)", "no extra device"], "c",
            "The supply voltage must be reduced to the rated 110-120 V with a step-down transformer of adequate rating, unless the device is dual-voltage."),
    new_mcq(5, T, "The Severinghaus electrode of a blood gas analyser, a pH electrode behind a CO2-permeable membrane, measures", ["pO2", "pCO2", "pH only", "sodium"], "b",
            "The Severinghaus electrode is a pH electrode behind a CO2-permeable membrane that measures pCO2; the Clark electrode measures pO2."),
    new_mcq(6, T, "Electrosurgical (diathermy) units use currents of several hundred kilohertz or more mainly because at these frequencies", ["the current does not stimulate nerves and muscles", "the current cannot heat tissue", "no return electrode is needed", "the tissue resistance becomes zero"], "a",
            "Above about 100 kHz the current no longer causes nerve and muscle stimulation (faradic effect), so it only heats tissue to cut or coagulate."),
    new_mcq(7, T, "In Six Sigma quality management, a process working at the six sigma level produces about", ["3.4 defects per million opportunities", "34 defects per thousand", "6 defects per hundred", "zero defects"], "a",
            "Six Sigma's target is 3.4 defects per million opportunities (DPMO), allowing for a 1.5 sigma long-term shift."),
]
Q += [
    saq(1, T, """Answer the following on replacing medical equipment.
a) What are the possible reasons to replace medical equipment? (3 marks)
b) What would happen if there were no condemning and disposal policies in place? (2 marks)""",
        [("a) Reasons: end of useful life/ age; frequent breakdown and high repair cost (repair cost more than about half the replacement cost); spare parts and service no longer available (obsolete, not supported); unsafe or fails safety/ calibration tests; outdated technology/ new clinical needs; damage (accident, flood, fire); higher running costs than new equipment; regulations/ standards changed", 3),
         ("b) Without policies: unusable equipment piles up and occupies space; still counted in inventory so planning and budgets are wrong; unsafe equipment may be used on patients; hazardous waste (mercury, lead, batteries, radioactive sources) dumped unsafely - environmental and health harm; theft or misuse; no transparency/ accountability; delays in replacement", 2)],
        """a) Medical equipment is replaced when: it has reached the end of its useful (economic) life; it breaks down often and the cost of repairs is high compared with a new unit (a common rule is repair cost above about 50% of the replacement cost); spare parts, consumables and service support are no longer available because the model is obsolete; it fails electrical safety, performance or calibration tests and cannot be made safe; the technology is outdated and no longer meets clinical needs or new standards; it has been damaged beyond repair (accident, fire, flood); or it costs much more to run (energy, consumables) than a modern equivalent.
b) Without condemning and disposal policies, broken and obsolete equipment collects in wards and stores, taking space; it stays in the inventory so planning, budgets and replacement decisions are wrong; unsafe items may be put back into use and harm patients; hazardous parts (mercury, lead, batteries, radioactive sources, CRTs) may be dumped or burnt, polluting the environment and harming people; items may be stolen or misused; and there is no transparent, accountable process for writing off government property."""),
    saq(2, T, """Answer the following on infant incubators.
a) What are the indications for the use of incubators? (3 marks)
b) How many types of incubators are available in the market? Name them. (2 marks)""",
        [("a) Indications: preterm and low-birth-weight babies (e.g. below about 2 kg) who cannot keep their temperature; hypothermia; sick newborns needing a controlled warm, humid environment and observation (respiratory distress, sepsis, after surgery); protection from infection and noise; controlled oxygen and humidity; isolation", 3),
         ("b) Main types: closed (conventional/ intensive care) incubators; open care systems/ radiant warmers; transport incubators; hybrid incubators (convertible between closed and open)", 2)],
        """a) Incubators provide a warm, controlled (thermoneutral) environment for newborns who cannot keep their own body temperature: premature and low-birth-weight babies (about less than 2 kg or born before about 34-36 weeks); babies with hypothermia; sick newborns that need close observation and a controlled environment - respiratory distress, sepsis, after surgery or with congenital problems; babies needing controlled humidity (very preterm infants lose much water through the skin) or added oxygen; and babies who must be protected from infection, draughts and noise or kept in isolation.
b) Four main types are available: (1) closed (conventional or intensive-care) incubators with air or skin (servo) temperature control and humidity; (2) open care systems/ radiant warmers, with an overhead radiant heater, for easy access during resuscitation and procedures; (3) transport incubators, battery powered, with their own oxygen supply, for moving babies between hospitals; (4) hybrid (convertible) incubators that work as a closed incubator or an open radiant warmer."""),
    saq(3, T, "Medical equipment should be safe and reliable so that patients can be properly diagnosed and treated. What measures need to be taken so that users of medical equipment are not subject to legal, moral and ethical issues in their practice? (5 marks)",
        [("Procurement and acceptance: buy approved, standard-compliant equipment (IEC 60601, registration); acceptance testing and commissioning before use", 1),
         ("User training and competence: only trained/ authorised users; follow manufacturer's instructions and SOPs; daily checks", 1),
         ("Planned preventive maintenance, calibration and electrical safety testing by biomedical staff; labels showing status and next due date; remove faulty equipment from use", 1),
         ("Records and documentation: inventory, maintenance logs, incident/ adverse event reporting and recalls", 1),
         ("Patient rights and ethics: informed consent, privacy and confidentiality of data, infection control, accountability and policies/ guidelines", 1)],
        """Users stay clear of legal, moral and ethical problems when the equipment and the way it is used can be shown to be safe. Measures: (1) Buy only approved, good-quality equipment that meets international standards (e.g. IEC 60601) through a proper procurement process, and do acceptance testing and commissioning before first use. (2) Train every user, allow only trained and authorised staff to operate the equipment, and follow the manufacturer's instructions and written SOPs, including daily pre-use checks. (3) Biomedical engineering carries out planned preventive maintenance, calibration and electrical safety tests; equipment is labelled with its test status and next due date, and faulty or doubtful equipment is tagged and taken out of use at once. (4) Keep good records - inventory, maintenance and repair logs, user training records - and report adverse incidents and act on manufacturer recalls and safety notices. (5) Respect patients' rights: explain procedures and get informed consent, protect privacy and confidentiality of patient data and images, follow infection control (cleaning, disinfection, sterilisation, single-use items), and work under clear hospital policies so that responsibility and accountability are known."""),
]
C1 = """CASE 1
The Royal Institute of Health Sciences is developing the academic curriculum for its radiography technicians' course. You, as a biomedical engineer, have been asked to submit the following to be introduced into their curriculum."""
C2 = """CASE 2
A training has been organised by the Biomedical Engineering Services under the Department of Medical Services to create awareness on the sustainability and management of healthcare technology and medical equipment in the country. You have been asked to present the following in detail."""
Q += case(GROUP_TAG, 1, T, C1, issues=["Printed part a) (block diagram of an X-ray machine) is a repeat of a live 2024 question and is left out; marks of b)-d) set by Claude (none printed) so the case totals 50. Question 2 is a drawing: uploaded as a photo."], items=[
    ("Question 1: The type of X-ray machines required at various levels of health centres.", 14,
     [("Basic Health Units/ primary level: generally no X-ray or only basic needs referred; portable/ mobile unit where justified; dental X-ray where a dental unit exists", 3),
      ("District hospitals: fixed general radiography unit (about 300-500 mA) with bucky table and wall stand, mobile X-ray unit for wards/ OT, dental X-ray, film processing or CR/ DR", 4),
      ("Regional and national referral hospitals: high-power general radiography (DR), fluoroscopy/ C-arm, mammography, mobile units, OPG/ dental, CT and angiography at national level", 5),
      ("Justification: matched to workload, staff, power supply, radiation protection and maintenance capacity", 2)],
     """X-ray equipment should match the level of care, workload, trained staff, power supply and maintenance capacity:
Primary level (Basic Health Units, sub-posts): usually no fixed X-ray; patients are referred. Where a dental unit exists, an intra-oral dental X-ray unit; a portable unit only where justified by workload and distance.
District hospitals: one fixed general-purpose radiography unit (about 300-500 mA, 125-150 kV) with a bucky table and chest (wall) stand; a mobile X-ray unit for wards, emergency and operating theatre; an intra-oral dental X-ray unit; image processing (darkroom/ automatic processor, or CR/ DR); lead aprons and radiation monitoring.
Regional referral hospitals: high-power general radiography (preferably DR), mobile units, a C-arm image intensifier for orthopaedic and surgical work, fluoroscopy for contrast studies, mammography, OPG (panoramic dental) unit, and CT where approved.
National referral hospital: all of the above plus CT, angiography/ cath lab (digital subtraction angiography), interventional fluoroscopy, advanced mammography and dental imaging, with PACS linking the images.
The choice should follow the national standard equipment list for each level, and each installation needs a shielded room, a stable power supply and maintenance support."""),
    ("Question 2: Draw a layout diagram of a typical X-ray room with its equipment.", 16,
     [("Room size about 4 m x 5 m or more (adequate for table and stand); shielded walls (e.g. 23 cm brick or lead equivalent), lead-lined door with warning light/ sign", 4),
      ("Equipment placed: X-ray tube on ceiling/ floor stand, patient table with bucky, chest (wall) bucky stand, generator/ HT tank; primary beam directed away from the control area and doors", 5),
      ("Control console behind a protective (lead) screen with lead-glass viewing window; changing cubicle; darkroom/ processing or CR reader; storage for aprons", 4),
      ("Clear labelling and radiation protection points (controlled area, ventilation, power supply/ isolator)", 3)],
     """The drawing shows a rectangular room (at least about 4 m x 5 m with a ceiling height of about 3 m) with walls of 23 cm brick or equivalent lead shielding (thicker where the primary beam strikes) and a lead-lined door with a red 'X-ray on' warning light and radiation sign outside. Inside: the patient table with a bucky (grid and cassette tray) along the long wall; the X-ray tube on a ceiling-mounted or floor-to-ceiling column above the table; the chest (wall) bucky stand on a wall that faces away from the control area; the high-tension generator/ transformer in a corner or adjoining equipment room; a mains isolator switch. The control console stands behind a protective lead screen (or in an adjoining control room) with a lead-glass window, so the operator sees the patient but is never in the primary beam. Also shown: a patient changing cubicle, a hook/ rack for lead aprons and gonad shields, the darkroom or CR/ DR reader next to the room with a cassette pass-box, and ventilation. Labels show the controlled area and the direction of the primary beam."""),
    ("Question 3: Give a detailed explanation of the following X-ray machines: (i) dental X-ray machine (7 marks); (ii) portable X-ray machine (6 marks); (iii) mammographic X-ray machine (7 marks).", 20,
     [("(i) Dental: intra-oral (about 60-70 kV, 7-8 mA, short exposures, wall/ mobile arm, long cone) for periapical/ bitewing films or sensors; extra-oral OPG (panoramic, rotating tube and detector) and cephalostat; uses and radiation protection", 7),
      ("(ii) Portable/ mobile: battery or mains-powered, high-frequency generator, compact tube head on a movable arm, used at bedside, ICU, OT, emergency; lower power; radiation safety (2 m distance, apron)", 6),
      ("(iii) Mammography: low kV (about 25-35 kV), molybdenum/ rhodium (or tungsten) target and filter, small focal spot, compression paddle, high-resolution detector (film-screen, CR, DR, tomosynthesis); used for breast cancer screening and diagnosis", 7)],
     """(i) Dental X-ray machine: an intra-oral unit has a small tube head (about 60-70 kV, 7-8 mA) on a wall-mounted or mobile articulated arm with a long cone/ collimator; exposure times are fractions of a second, set by a timer for the tooth type. It takes periapical, bitewing and occlusal films or digital sensors/ phosphor plates. Extra-oral units include the orthopantomograph (OPG), where the tube and detector rotate around the head to give one panoramic image of both jaws, and the cephalostat for orthodontic skull views. Protection: lead apron and thyroid collar, the operator stands at least 2 m away or behind a barrier.
(ii) Portable (mobile) X-ray machine: a compact unit on wheels, usually with a high-frequency generator (mains or battery powered, some capacitor-discharge types), a tube head on a counter-balanced arm and a collimator; output is lower than fixed units (about 2-30 kW). It is taken to the bedside - ICU, wards, emergency, operating theatre - for chest, abdomen and limb films when the patient cannot be moved. Images on cassettes, CR plates or wireless DR detectors. Staff wear aprons, stand at least 2 m away and warn others nearby.
(iii) Mammographic X-ray machine: designed to image soft breast tissue with high contrast and detail: low tube voltage (about 25-35 kV), a molybdenum or rhodium target and filter (or tungsten with rhodium/ silver filters) for a soft X-ray spectrum, very small focal spots (0.3 and 0.1 mm for magnification), a C-arm that rotates for craniocaudal and mediolateral oblique views, a compression paddle that spreads and holds the breast (less dose, less blur and scatter), automatic exposure control and a high-resolution detector (film-screen, CR or digital flat panel; some do tomosynthesis). Used for screening and diagnosis of breast cancer (micro-calcifications, masses)."""),
])
Q += case(GROUP_TAG, 2, T, C2, issues=["Printed part a) (stages of the medical equipment life cycle) is a repeat of a live question and is left out; marks of b)-e) set by Claude (none printed) so the case totals 50. Question 2 asks for a drawing: uploaded as a photo."], items=[
    ("Question 1: The medical equipment life cycle runs through planning and needs assessment, procurement, installation and commissioning, user training, operation, maintenance and repair, and decommissioning and disposal. Which of these stages, in your opinion, are being implemented in Bhutan, and which stage(s) need to be strengthened? Give reasons.", 10,
     [("Stages being implemented: procurement through central/ tender processes, installation and commissioning by suppliers with biomedical staff, corrective maintenance/ repair by the biomedical engineering services, some preventive maintenance and inventory", 4),
      ("Stages to strengthen: needs assessment and planning (health technology assessment, standard lists), user training, planned preventive maintenance and calibration, spare parts/ budget, decommissioning and safe disposal (e-waste)", 4),
      ("Reasons given: downtime, cost, safety, sustainability", 2)],
     """Stages being implemented: procurement is done through the ministry's tender and procurement processes; suppliers install and commission equipment, with biomedical engineers checking it; the Biomedical Engineering services (central and regional workshops) carry out corrective maintenance and repair and keep an equipment inventory; some planned preventive maintenance is done for critical equipment.
Stages that need strengthening: (1) planning and needs assessment - equipment is sometimes bought or donated without a proper needs assessment, standard lists or life-cycle costing, which leads to many makes and models and unused equipment; (2) user training - users often get only a short demonstration at installation, which causes misuse and breakdowns; (3) planned preventive maintenance and calibration - limited by too few staff, test equipment and travel to remote facilities; (4) spare parts and maintenance budgets and service contracts; (5) decommissioning and disposal - unclear condemnation and e-waste procedures, so old equipment piles up. Strengthening these would reduce downtime and cost and make care safer and more sustainable."""),
    ("Question 2: Draw and describe the medical equipment iceberg syndrome.", 12,
     [("Drawing: iceberg with a small visible tip above the waterline and a large hidden part below", 3),
      ("Tip = visible/ initial cost: purchase price of the equipment", 3),
      ("Hidden part = recurring/ hidden costs over the life of the equipment: installation, site preparation, training, consumables and accessories, spare parts, maintenance and service contracts, energy, staff, downtime, decommissioning and disposal - often several times the purchase price", 4),
      ("Lesson: budget and plan for life-cycle (total cost of ownership) costs, not only the purchase price", 2)],
     """The drawing shows an iceberg floating in water: only a small tip is above the waterline, while most of its mass is hidden below. The iceberg syndrome (WHO medical equipment management) compares the cost of medical equipment with an iceberg. The tip above the water is the visible cost - the purchase price that decision makers see and budget for. The much larger hidden part below the water is the cost of owning and running the equipment over its life: transport and installation, site preparation (rooms, power, gases, shielding), user and technician training, consumables, reagents and accessories, spare parts, maintenance and service contracts, test equipment, energy, staff time, downtime when it fails, and finally decommissioning and safe disposal. Over the life of the equipment these hidden costs are often several times the purchase price. If they are not planned and budgeted, equipment soon stands idle. The lesson is to use life-cycle (total cost of ownership) costing when planning, buying or accepting donations."""),
    ("Question 3: Mention the ways and reasons for condemning medical equipment.", 12,
     [("Reasons: beyond economical repair, end of life, obsolete/ no spare parts or support, unsafe/ fails safety tests, outdated technology, damaged, high running cost", 5),
      ("Ways/ procedure: technical assessment and report by biomedical engineer; condemnation (board of survey) committee approval as per government financial rules; removal from inventory/ asset register", 4),
      ("Disposal: remove reusable parts; decontaminate; disposal by auction, return to supplier, recycling through authorised agencies; hazardous parts handled safely; records kept", 3)],
     """Reasons for condemning: the equipment is beyond economical repair (repair cost too high compared with replacement); it has reached the end of its useful life; it is obsolete and spare parts or manufacturer support are no longer available; it is unsafe or repeatedly fails safety and performance tests; its technology is outdated and no longer meets clinical needs; it is damaged beyond repair (accident, fire, flood); or its running cost is very high.
Ways (procedure): the user reports the problem; the biomedical engineer inspects it and writes a technical report recommending condemnation; a condemnation (board of survey) committee reviews and approves it according to the government's financial and property rules; the item is removed from the inventory and asset register. Before disposal useful parts are removed for other units; the item is cleaned and decontaminated; data are erased; hazardous parts (mercury, lead, batteries, radioactive sources, CRTs) are separated; then it is disposed of by auction, return to the supplier or recycling through an authorised agency, and the records are kept."""),
    ("Question 4: In your opinion, what can be done to enhance the effective management of our medical equipment, so that health care services can become affordable and sustainable?", 16,
     [("Policy and planning: national health technology policy, standard equipment lists per level, needs-based procurement, health technology assessment, donation guidelines", 4),
      ("Procurement: standardisation of makes/ models, life-cycle costing, warranty, training, spare parts and service built into contracts", 3),
      ("Maintenance: planned preventive maintenance, computerised inventory/ maintenance management system, calibration and safety testing, regional workshops, spare-parts stock and budget", 4),
      ("Human resources: train and retain biomedical engineers and technicians, user training and SOPs", 3),
      ("Monitoring: indicators (uptime, downtime, cost), condemnation and e-waste policy, replacement planning", 2)],
     """1. Policy and planning: a national health technology (medical equipment) policy; standard equipment lists for each level of health facility; procurement based on real needs and health technology assessment; guidelines that accept only suitable, supported donations.
2. Procurement: standardise makes and models to reduce spares and training; use life-cycle (total cost of ownership) costing; include installation, user and technician training, warranty, spare parts, manuals and after-sales service in contracts.
3. Maintenance: planned preventive maintenance with calibration and safety testing; a computerised inventory and maintenance management system; regional workshops with test equipment; a fixed yearly budget (often about 5-10% of the equipment value) for spares and service; local repair to cut the cost of sending equipment abroad.
4. People: train, recruit and keep enough biomedical engineers and technicians, with career paths; train users regularly and give them SOPs and quick guides, since many faults are user errors.
5. Monitoring and replacement: track uptime, downtime and repair costs; plan replacement in advance; follow clear condemnation and e-waste disposal rules.
These steps reduce downtime and waste, make equipment last longer and lower costs, so health services remain affordable and sustainable."""),
])
PATTERN = STANDARD
