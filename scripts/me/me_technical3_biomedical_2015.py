"""ME Technical Paper III (Subject Specialisation Paper), Biomedical Engineering, BCSE 2015 - real paper (PDF sent by the founder; exam held 11 Oct 2015).
Standard pattern, same as the 2024 paper (the latest Biomedical Engineering paper), so it is ADDED to the pattern. The 2015 paper
already has the latest Section A layout (30 MCQ x 1, four short answers x 5); short answers with printed sub-marks are shown as
parts a), b) ... (short answer 1 is one 5-mark question).
Repeats (same question already live for Biomedical Engineering; recorded as 2015 appearances, NOT loaded and not padded):
Case 1 d) (block diagram of the ventilator and its components, 30 marks = 2020 Case II Q3 'Draw a complete block diagram of
ventilator with compressor'); Case 2 b)(ii) (medical equipment life cycle at the hospital, explain each step = 2022 Case II Q3
'What is medical equipment life cycle? Explain in detail with a diagram'); Case 2 b)(iii) (what is medical equipment inventory,
is it important, advantages or disadvantages = 2020 Case II Q4, same wording).
Re-marked so that each case still totals 50 (latest layout) without the repeats: Case 1 - a) three basic types of equipment
5 -> 12; b) seven ventilator terms 1 -> 2 marks each (14); c) four types of maintenance 2 -> 6 marks each (24). Case 2 - a) roles
(i)-(iv) 5 -> 8 marks each (32); b)(i) job responsibilities as head of the unit 10 -> 18.
Kept although similar in topic to live items: Case 1 c) (planned preventive, corrective, ad-hoc and emergency maintenance) - the
2022 Case II asks for types of maintenance in general plus tools; Case 2 b)(i) (job responsibilities when leading the unit) - the
2022 Case II asks what biomedical engineering is and what the engineer does; MCQ 29 (normal adult pulse) is similar only to a
NEW question Claude wrote for 2019 (new MCQ 11, resting heart rate), so the real RCSC item is kept.
Replaced by new MCQs of the same kind (marked new): 9 (more secondary turns - with a fixed load both secondary and primary current
rise, so options a and d are both true; for fixed power the current falls: no single answer), 15 (name of the biomedical unit in
the 1980s - Bhutan history that cannot be confirmed), 16 (department of the Ministry of Health that the division is under - the
2015 answer, Department of Medical Supplies and Health Infrastructure, is out of date after the 2022 restructuring of the
Ministry), 18 (an ultrasound transducer called 'heart', 'spare part' or 'accessory' - several defensible), 19 (ad-hoc maintenance
'on request' vs 'emergency' - definitions differ between hospitals), 23 (blood gas analyser - pH, pCO2, pO2 is the core, but most
analysers also measure Na, K and Cl, so 'all of the above' is defensible), 28 (voltage check for fluctuations - unclear wording,
input 220-240 V and 240 V options overlap).
Fixes: MCQ 1 'Body PH' -> 'body pH'; MCQ 3 option d had the next heading run into it; MCQ 10 option b 'High output and high
output' -> 'High input and high output'.
Figure (cropped from the paper): MCQ 4 circuit, 7 V source, 5 A current, resistor R (tech3-biomedical-2015-circuit.png).
Students draw the respiratory-system diagram (short answer 3) and upload a photo.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Biomedical Engineering): BCSE 2015, batch 1"
GROUP_TAG = "biomed2015"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "biomedical-engineering"
ADDS_TO_PAPER = True  # 2024 is the latest Biomedical Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2015 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Biomedical Engineering"

MCQ = r"""[
{
"n": 1,
"stem": "Chemical ------------------ is responsible for keeping Body PH stable.",
"opts": [
"Buffer",
"Component",
"Atom",
"Compound"
]
},
{
"n": 2,
"stem": "Sensory receptors (nerve endings) in the skin are called--------",
"opts": [
"proprioceptors",
"cutaneous receptors",
"subcutaneous receptors",
"proprioceptors receptors"
]
},
{
"n": 3,
"stem": "If doubling of voltage across a resistor doubles the current through the resistor then",
"opts": [
"The resistor value is decreased",
"The resistor value did not change",
"Resistor value increase",
"None of the above Use the figure below to answer question No. 4."
]
},
{
"n": 4,
"stem": "What is the power in the given circuit?",
"opts": [
"3.6 W",
"35 W",
"1.4 W",
"3.5 W"
]
},
{
"n": 5,
"stem": "Power is defined as",
"opts": [
"Rate at which the work is done",
"Work",
"Conversion of energy",
"Joules"
]
},
{
"n": 6,
"stem": "Ionization within a P-N junction causes a layer on each side of the barrier called",
"opts": [
"Junction",
"Depletion layer",
"Barrier voltage",
"Forward voltage"
]
},
{
"n": 7,
"stem": "What is a varistor",
"opts": [
"a voltage- dependent resistor",
"a voltage-dependent diode",
"a current-dependent resistor",
"a current-dependent diode"
]
},
{
"n": 8,
"stem": "Since diodes are destroyed by excessive currents, the circuits must have",
"opts": [
"higher voltage sources",
"current limiting resistors",
"more dopants",
"higher current sources"
]
},
{
"n": 9,
"stem": "Increasing the number of turns of wire on the secondary of a transformer will",
"opts": [
"Increase the secondary current",
"Decrease the secondary current",
"Have no effect on secondary current",
"Increase the primary current"
]
},
{
"n": 10,
"stem": "A NAND gate has:",
"opts": [
"Low input and low output",
"High output and high output",
"Low input and high output",
"None of the above"
]
},
{
"n": 11,
"stem": "Which is a typical application of digital signal processing?",
"opts": [
"Noise elimination",
"Music signal processing",
"Image processing",
"All of the above"
]
},
{
"n": 12,
"stem": "How are unwanted frequencies removed prior to digital conversion?",
"opts": [
"Pre- filters",
"Digital signal processing",
"Sample and hold circuits",
"None of the above"
]
},
{
"n": 13,
"stem": "A +5 V PCB power source that has been \"pulled down\" to a +3.4 V level may be due to:",
"opts": [
"Open circuit",
"Power failure",
"Faulty resistor",
"Short circuit"
]
},
{
"n": 14,
"stem": "The use of a multi-meter with digital circuits allows the measurement of:",
"opts": [
"Pulse width",
"Voltage or resistance",
"current",
"pulse trains"
]
},
{
"n": 15,
"stem": "What was the biomedical engineering unit under ministry of health termed as during 1980s",
"opts": [
"Health equipment repair and maintenance unit",
"Hospital equipment repair and maintenance unit",
"Health equipment repair unit",
"Hospital equipment repair unit"
]
},
{
"n": 16,
"stem": "Biomedical engineering division is under which department of ministry of health",
"opts": [
"Department of medical supplies",
"Department of public health",
"Department of medical supplies and health infrastructure",
"None of the above"
]
},
{
"n": 17,
"stem": "BES office in CRRH, Gelephu serves as the regional office for ___________ region",
"opts": [
"Western",
"Eastern",
"Central",
"Southern"
]
},
{
"n": 18,
"stem": "The ultrasound transducer are ___________ of the ultrasonography machine",
"opts": [
"Heart",
"Consumable",
"Spare part",
"Accessory"
]
},
{
"n": 19,
"stem": "Ad-hock maintenance of a medical equipment is maintenance",
"opts": [
"On request",
"Emergency maintenance",
"Planned maintenance",
"All of the above"
]
},
{
"n": 20,
"stem": "Following are the components of medical equipment life cycle management except",
"opts": [
"Training",
"Decommissioning",
"Installation",
"Reinstallation"
]
},
{
"n": 21,
"stem": "Interferential machine would belong to which department in a hospital",
"opts": [
"Surgical department",
"Pediatric department",
"Physiotherapy department",
"Dental department"
]
},
{
"n": 22,
"stem": "Reverse osmosis system in hospital is used for",
"opts": [
"Purification of blood",
"Purification of water",
"Transportation of water",
"None of the above"
]
},
{
"n": 23,
"stem": "A blood gas analyzer measures_________",
"opts": [
"pH, K and Cl",
"pCo2,pO2 and Na",
"pH,Pco2,pO2",
"All of the above"
]
},
{
"n": 24,
"stem": "Active response to an altered environment that results in reduced function or size of cell or organ is",
"opts": [
"Atrophy",
"Aging",
"apoptosis",
"all of the above"
]
},
{
"n": 25,
"stem": "Specialization of biomedical engineering which deals with environmental controller is",
"opts": [
"Clinical engineering",
"Biomechanical engineering",
"Biomaterial engineering",
"Rehabilitation engineering"
]
},
{
"n": 26,
"stem": "An artificial device used to replace the missing body part which maybe lost through trauma, disease or congenital condition is",
"opts": [
"Orthosis",
"Prosthesis",
"Orthotics",
"Prosthetics"
]
},
{
"n": 27,
"stem": "The applied part are classified as:",
"opts": [
"Type I,II,III,IV",
"Type A,B,CF",
"Type B,CF,BF",
"None of the above"
]
},
{
"n": 28,
"stem": "Current fluctuation is very frequent in Bhutan which leads to frequent equipment breakdown, what will you check in such situation and what will be the voltage rating?",
"opts": [
"Voltage input of 220-240vV",
"Voltage output of 220-240V",
"Input output voltage of 240V",
"Voltage input of 240v"
]
},
{
"n": 29,
"stem": "The normal average pulse of an adult male is",
"opts": [
"60-100 bpm",
"80-100bpm",
"100-120bpm",
"60-80bpm"
]
},
{
"n": 30,
"stem": "Tocodynamometer is a part of which machine?",
"opts": [
"Interferential machine",
"Ultrasonography",
"Echocardiography",
"CTG machine"
]
}
]"""
FIX = {
    1: {"stem": "Chemical ------------------ is responsible for keeping body pH stable."},
    3: {"opts": ["The resistor value is decreased", "The resistor value did not change", "Resistor value increase", "None of the above"]},
    4: {"stem": "What is the power in the circuit shown in the figure?", "image": "/papers/me/tech3-biomedical-2015-circuit.png"},
    10: {"opts": ["Low input and low output", "High input and high output", "Low input and high output", "None of the above"]},
}
KEY = {
    1: ("a", "Buffers (bicarbonate, phosphate, proteins) resist changes in pH and keep body pH near 7.4."),
    2: ("b", "Sensory nerve endings in the skin (touch, pressure, pain, temperature) are cutaneous receptors."),
    3: ("b", "I = V/R: if doubling V doubles I, the ratio V/I - the resistance - has not changed (Ohm's law)."),
    4: ("b", "P = V x I = 7 V x 5 A = 35 W."),
    5: ("a", "Power is the rate of doing work (P = W/t), measured in watts."),
    6: ("b", "Diffusion and ionisation of carriers at a P-N junction leave a region without free carriers: the depletion layer."),
    7: ("a", "A varistor (e.g. MOV) is a voltage-dependent resistor used for surge protection."),
    8: ("b", "A series current-limiting resistor keeps the diode current within its rating."),
    10: ("c", "A NAND output is low only when all inputs are high; any low input gives a high output."),
    11: ("d", "DSP is used for noise removal, audio/music processing and image processing."),
    12: ("a", "An analogue anti-aliasing (pre-)filter removes frequencies above half the sampling rate before the ADC."),
    13: ("d", "A supply pulled down below its rated level is usually loaded by a short circuit (or a shorted component)."),
    14: ("b", "A multimeter measures steady voltage or resistance; pulse width and pulse trains need an oscilloscope or logic probe."),
    17: ("c", "The Central Regional Referral Hospital in Gelephu serves the central region."),
    20: ("d", "The life cycle includes planning, procurement, installation, training, maintenance and decommissioning - not 'reinstallation'."),
    21: ("c", "Interferential current therapy is an electrotherapy used in physiotherapy."),
    22: ("b", "Reverse osmosis plants purify water, e.g. for haemodialysis and laboratories."),
    24: ("a", "Atrophy is the adaptive shrinking of cells or organs in response to reduced demand or supply."),
    25: ("d", "Environmental control units that let disabled people operate their surroundings are part of rehabilitation engineering."),
    26: ("b", "A prosthesis is the artificial device that replaces a missing body part (prosthetics is the field)."),
    27: ("c", "IEC 60601-1 applied parts are Type B, BF and CF."),
    29: ("a", "The normal resting pulse of an adult is 60-100 beats per minute."),
    30: ("d", "The tocodynamometer (toco transducer) records uterine contractions on a cardiotocograph (CTG)."),
}
T = TOPIC
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "An ideal transformer has a turns ratio of 1:10 (primary : secondary) and is supplied with 230 V AC. The secondary voltage is", ["2,300 V", "23 V", "230 V", "2.3 V"], "a",
            "Vs/Vp = Ns/Np, so Vs = 230 x 10 = 2,300 V (a step-up transformer)."),
    new_mcq(2, T, "The national referral hospital of Bhutan, in Thimphu, is the", ["Jigme Dorji Wangchuck National Referral Hospital", "Central Regional Referral Hospital", "Eastern Regional Referral Hospital", "Phuentsholing General Hospital"], "a",
            "The JDWNRH in Thimphu is the national referral hospital; the regional referral hospitals are in Mongar (east) and Gelephu (central)."),
    new_mcq(3, T, "The Eastern Regional Referral Hospital of Bhutan is located in", ["Mongar", "Gelephu", "Paro", "Samtse"], "a",
            "The Eastern Regional Referral Hospital is in Mongar; the Central Regional Referral Hospital is in Gelephu."),
    new_mcq(4, T, "An ultrasound transducer produces and detects ultrasound waves by the", ["piezoelectric effect", "photoelectric effect", "Hall effect", "thermoelectric effect"], "a",
            "A piezoelectric crystal vibrates when a voltage is applied and produces a voltage when the returning echo strikes it."),
    new_mcq(5, T, "During maintenance, the energy delivered by a defibrillator is checked with a", ["defibrillator analyser", "spirometer", "lux meter", "pressure gauge"], "a",
            "A defibrillator analyser (with a 50-ohm test load) measures the delivered energy and checks synchronisation and charge time."),
    new_mcq(6, T, "In a blood gas analyser, the Clark electrode measures", ["pO2", "pCO2", "pH", "sodium"], "a",
            "The Clark (polarographic) electrode measures pO2; the Severinghaus electrode measures pCO2 and a glass electrode measures pH."),
    new_mcq(7, T, "To protect sensitive medical equipment from mains voltage fluctuations and short power cuts, the best device to install is", ["an online UPS with voltage regulation", "a multi-socket extension board", "a fuse of higher rating", "a longer power cable"], "a",
            "An online (double-conversion) UPS gives a regulated, uninterrupted supply; a higher fuse only removes protection."),
]
Q += [
    saq(1, T, "Explain briefly the different types of maintenance contract awarded for the repair and maintenance of medical equipment in Bhutan. (5 marks)",
        [("Warranty period service by the supplier (free repairs and PPM during the warranty, usually 1-3 years)", 1), ("Comprehensive maintenance contract (CMC): labour, PPM and spare parts included, fixed annual fee, uptime guarantee", 1.5),
         ("Non-comprehensive annual maintenance contract (AMC): PPM and labour only, spare parts paid separately", 1.5), ("Per-call/ on-call service contract or in-house maintenance by the biomedical engineering unit; how contracts are chosen (cost, equipment type, local capacity)", 1)],
        """1. Warranty maintenance - during the warranty period (usually 1-3 years after installation) the supplier repairs the equipment and carries out preventive maintenance free of charge; the contract and procurement documents set its length and terms.
2. Comprehensive maintenance contract (CMC) - after warranty, the supplier or a service agent is paid a fixed yearly fee to do planned preventive maintenance, all repairs and to supply all spare parts (sometimes excluding consumables), often with a guaranteed uptime (e.g. 95%) and response time. Used for high-end equipment such as CT, MRI, X-ray and laboratory analysers.
3. Non-comprehensive annual maintenance contract (AMC) - the contractor does PPM and repairs (labour) for a yearly fee, but spare parts are paid separately by the hospital. Cheaper than CMC.
4. Per-call (on-call) service - the supplier's engineer is called and paid for each repair when needed, used for equipment without a contract.
Most simple and medium equipment is maintained in-house by the biomedical engineering unit; contracts are chosen by cost, complexity of the equipment, availability of parts and local skills.""",
        issues=["Bhutan-specific: the names and kinds of contracts used by the Ministry of Health may differ; the key accepts warranty, CMC, AMC/ non-comprehensive and per-call contracts. A biomedical engineer should check."]),
    saq(2, T, """Answer the following on the diagnosis of peptic ulcer.
a) Name the commonly used procedure in Bhutan for the diagnosis of peptic ulcer. (1 mark)
b) What is the name of the machine associated with the procedure? (1 mark)
c) Name the components of such a machine. (2 marks)
d) Mention its risk level. (1 mark)""",
        [("a) Upper gastrointestinal endoscopy (oesophago-gastro-duodenoscopy, OGD), often with biopsy/ rapid urease test for H. pylori", 1),
         ("b) Video endoscopy system with a gastroscope (fibre-optic/ video endoscope)", 1),
         ("c) Endoscope (insertion tube, bending section, control head with angulation knobs and valves, universal cord, light guide), light source, video processor and monitor, suction pump, air/ water supply, recorder", 2),
         ("d) Moderate risk: invasive through a natural body opening, short-term use - e.g. Class IIa (EU)/ Class II (FDA)/ Class B (GHTF)", 1)],
        """a) Upper gastrointestinal endoscopy (oesophago-gastro-duodenoscopy, OGD), in which the doctor looks directly at the oesophagus, stomach and duodenum and can take biopsies or do a rapid urease test for Helicobacter pylori.
b) A video endoscopy system with a flexible gastroscope (older systems use fibre-optic endoscopes).
c) Components: the flexible gastroscope (insertion tube with bending section and distal tip with CCD camera/ lens, light guide fibres, air/ water and suction/ biopsy channels; control head with angulation knobs and air/ water and suction valves; universal cord and connector); light source (xenon or LED); video processor; monitor; suction pump; water bottle/ insufflation; image recorder or printer; and an endoscope washer-disinfector for reprocessing.
d) Risk level: moderate (medium) risk - it is invasive through a natural body opening for short-term use, so it is classed as Class IIa in the EU (Class II under the FDA, Class B under the GHTF rules). Infection from poorly cleaned scopes and perforation are its main risks.""",
        issues=["Part d: the setter's risk scheme is not stated; the key accepts moderate risk with any recognised classification (EU IIa, FDA II, GHTF B)."]),
    saq(3, T, """Answer the following on the respiratory system.
a) Give a diagrammatic explanation of the respiratory system. (3 marks)
b) Name at least four devices that are used to monitor and measure the respiratory rate in humans. (2 marks)""",
        [("a) Labelled diagram (nasal cavity, pharynx, larynx, trachea, bronchi, bronchioles, alveoli, lungs, pleura, diaphragm) and explanation of airflow and gas exchange", 3),
         ("b) Any four: patient monitor (impedance pneumography through ECG electrodes), capnograph, spirometer, apnoea monitor, mechanical ventilator, respiratory belt/ inductance plethysmograph, pulse oximeter with respiration from plethysmograph, thermistor nasal sensor, 0.5 each", 2)],
        """a) Diagram: nose/ nasal cavity -> pharynx -> larynx -> trachea -> right and left main bronchi -> bronchioles -> alveoli inside the two lungs, which are covered by the pleura and sit above the diaphragm (all labelled). Explanation: in inspiration the diaphragm contracts and moves down and the intercostal muscles lift the ribs, so chest volume rises, pressure falls and air flows in; air is warmed, moistened and filtered in the nose. In the alveoli oxygen diffuses into the pulmonary capillaries and carbon dioxide diffuses out. In expiration the muscles relax and the elastic lungs recoil, pushing air out. Normal adult respiratory rate is about 12-20 breaths per minute.
b) Devices: multi-parameter patient monitor (impedance pneumography through the ECG electrodes); capnograph (EtCO2 waveform); spirometer; apnoea monitor (neonates); mechanical ventilator (measures and displays rate); respiratory inductance plethysmography belt; nasal thermistor/ airflow sensor; pulse oximeter that derives the rate from the plethysmograph.""", issues=DRAW),
    saq(4, T, """Answer the following on occupational health and safety.
a) Define occupational health and safety. (2 marks)
b) What are the types of hazards found in a hospital? Explain with at least six examples. (3 marks)""",
        [("a) OHS: the field that protects the safety, health and welfare of people at work by preventing work-related injuries and illness (identifying, assessing and controlling hazards)", 2),
         ("b) Types: biological, chemical, physical, ergonomic, psychosocial (and electrical/ fire/ radiation as physical), with at least six correct hospital examples", 3)],
        """a) Occupational health and safety is the discipline concerned with protecting the safety, health and welfare of people at work - preventing work-related injuries, diseases and deaths by identifying, assessing and controlling hazards, and promoting a healthy working environment for staff, patients and visitors.
b) Hospital hazards:
1. Biological - infections from blood and body fluids (needle-stick injuries: hepatitis B/C, HIV), airborne TB, infectious waste.
2. Chemical - disinfectants and sterilants (glutaraldehyde, ethylene oxide, formalin), anaesthetic gases, cytotoxic drugs, mercury, laboratory reagents.
3. Physical - ionising radiation from X-ray and CT, lasers, noise, heat from autoclaves, electric shock from faulty equipment, fire, slips and falls.
4. Ergonomic - lifting and moving patients, long standing, awkward posture causing back injuries.
5. Psychosocial - stress, shift work, violence or aggression from patients and visitors.
6. Mechanical - sharp instruments, moving parts of equipment, compressed gas cylinders."""),
]
C1 = """CASE 1
The Ministry of Health has recruited a biomedical technician for regional referral hospitals in Bhutan. You as a biomedical engineer are assigned to train the technician on repair and maintenance of the ventilator machine at the hospital."""
C2 = """CASE 2
You are a biomedical engineer in Bhutan."""
Q += case(GROUP_TAG, 1, T, C1, issues=["Paper's part d) (ventilator block diagram, 30 marks) repeats a live question and is not loaded; parts a) to c) re-marked so the case still totals 50."], items=[
    ("Question 1: Explain/ define the three basic types of medical equipment available in the country.", 12,
     [("Three types named and defined - e.g. diagnostic equipment, therapeutic (treatment) equipment, and monitoring/ life-support equipment (laboratory equipment may be given as a type)", 6), ("Examples of each type from Bhutanese hospitals", 4), ("Brief note on why the grouping matters for maintenance/ planning (risk, priority)", 2)],
     """1. Diagnostic equipment - finds out the disease or condition by measuring or imaging the body: X-ray, CT, ultrasound, ECG, endoscopes, laboratory analysers (haematology, biochemistry).
2. Therapeutic (treatment) equipment - treats the patient or restores function: surgical diathermy, infusion pumps, dialysis machines, physiotherapy equipment (interferential, shortwave diathermy), dental units, radiotherapy, operating theatre equipment.
3. Monitoring and life-support equipment - watches vital signs or keeps the patient alive: patient monitors, pulse oximeters, ventilators, anaesthesia machines, defibrillators, infant incubators.
The grouping helps plan maintenance priorities (life-support and high-risk items get the most frequent PPM and fastest repair), spare parts, training and budgets.""",
    ),
    ("Question 2: Define the following ventilator terms: (i) volume-controlled mode; (ii) pressure-controlled mode; (iii) spontaneous/ assisted mode; (iv) PEEP; (v) CMV; (vi) SIMV; (vii) CPAP. (2 marks each)", 14,
     [("(i) Volume control: set tidal volume delivered each breath, pressure varies", 2), ("(ii) Pressure control: set inspiratory pressure for a set time, volume varies with lung compliance", 2),
      ("(iii) Spontaneous/ assisted: patient triggers breaths, the ventilator supports or delivers them", 2), ("(iv) PEEP: positive pressure kept in the airway at end of expiration (e.g. 5 cmH2O) to keep alveoli open", 2),
      ("(v) CMV: continuous mandatory ventilation - all breaths delivered by the machine at a set rate", 2), ("(vi) SIMV: set mandatory breaths synchronised with the patient's effort, spontaneous breaths in between", 2),
      ("(vii) CPAP: continuous positive airway pressure during spontaneous breathing, no mandatory breaths", 2)],
     """(i) Volume-controlled mode - the ventilator delivers a set tidal volume (e.g. 6-8 mL/kg) with each breath; the airway pressure varies with the patient's lung compliance and resistance.
(ii) Pressure-controlled mode - the ventilator delivers a set inspiratory pressure for a set time; the tidal volume varies with compliance and resistance, which limits barotrauma.
(iii) Spontaneous/ assisted mode - the patient starts (triggers) the breath; the ventilator senses the effort (pressure or flow trigger) and assists or supports it (e.g. assist-control, pressure support).
(iv) PEEP (positive end-expiratory pressure) - a positive pressure (typically 5-10 cmH2O) kept in the airway at the end of expiration, which stops alveoli collapsing and improves oxygenation.
(v) CMV (continuous mandatory ventilation) - every breath is a mandatory machine breath at a set rate and volume or pressure, used for patients with no breathing effort.
(vi) SIMV (synchronised intermittent mandatory ventilation) - a set number of mandatory breaths synchronised with the patient's own efforts; between them the patient breathes spontaneously (often with pressure support). Used for weaning.
(vii) CPAP (continuous positive airway pressure) - a constant positive pressure throughout the breathing cycle while the patient breathes entirely spontaneously, with no mandatory breaths."""),
    ("Question 3: Explain the following types of maintenance, with an example of each for a ventilator: (i) planned preventive maintenance; (ii) corrective maintenance; (iii) ad-hoc maintenance; (iv) emergency maintenance. (6 marks each)", 24,
     [("(i) PPM: scheduled (manufacturer's interval) inspection, cleaning, part replacement (filters, O2 cell, seals, battery), calibration, performance and safety tests, documentation", 6),
      ("(ii) Corrective: repair after a fault is reported - diagnose, replace/ repair the faulty part, test and return to service", 6),
      ("(iii) Ad-hoc: unscheduled work done on request or as need arises outside the PPM plan (e.g. user request to check, after relocation, before use in a special case)", 6),
      ("(iv) Emergency: immediate response to a breakdown of critical/ life-support equipment in use - replace with backup, rapid repair, priority", 6)],
     """(i) Planned preventive maintenance (PPM) - maintenance carried out at fixed intervals (from the manufacturer's manual, e.g. every 6 or 12 months or by running hours) to keep equipment safe and prevent failures: inspection, cleaning, replacing wear parts (bacterial and dust filters, O-rings and seals, oxygen sensor, batteries), calibration of flow, pressure and oxygen sensors, performance tests with a ventilator tester and test lung, electrical safety test, and recording the work and next due date. Example: the 5,000-hour service kit of a ventilator.
(ii) Corrective maintenance - repair done after a fault or failure has been found or reported: identify the fault (error codes, tests), repair or replace the faulty part (e.g. a leaking expiratory valve or failed flow sensor), recalibrate, test and return to service with documentation.
(iii) Ad-hoc maintenance - unplanned maintenance done on request or when a need arises outside the PPM schedule and not because of a breakdown - for example a user asks for a check because readings seem wrong, equipment is moved to another ward, or a recall/ safety notice requires an inspection.
(iv) Emergency maintenance - urgent repair of critical or life-support equipment that fails while in use or is needed at once: the patient is first put on manual ventilation or a backup ventilator, then the engineer responds immediately (any time of day) to restore the equipment; it has top priority."""),
])
Q += case(GROUP_TAG, 2, T, C2, issues=["Paper's parts b)(ii) (equipment life cycle) and b)(iii) (equipment inventory) repeat live questions and are not loaded; parts a) and b)(i) re-marked so the case still totals 50."], items=[
    ("Question 1: Explain your role as a biomedical engineer in Bhutan if you are: (i) assigned as a member of an evaluation team (for the procurement of medical equipment); (ii) assigned as a member of a quality inspection team; (iii) involved during the installation of medical equipment; (iv) involved in the condemnation of medical equipment. (8 marks each)", 32,
     [("(i) Evaluation team: prepare/ check technical specifications, evaluate bids for technical compliance (specs, standards, CE/ FDA, after-sales service, spare parts, training, warranty), compare and recommend, document", 8),
      ("(ii) Quality inspection team: inspect delivered goods against contract and specifications (model, quantity, accessories, manuals, damage), functional and safety tests, accept or reject, report", 8),
      ("(iii) Installation: pre-installation site preparation (power, earthing, water, space, gases, radiation shielding), supervise supplier's installation and commissioning, acceptance tests, user and technician training, inventory entry and documentation", 8),
      ("(iv) Condemnation: technical assessment (beyond economical repair, obsolete, unsafe, no spares), recommend to the condemnation committee, remove from inventory, safe disposal (data, hazardous parts, radiation, recycling)", 8)],
     """(i) Evaluation team - I give the technical opinion: help prepare or check the technical specifications; check each bid for compliance with the specifications and standards (IEC, CE/ FDA approval), power supply suitability (230 V, 50 Hz), accessories and consumables, warranty, availability of spare parts and local after-sales service, training and manuals; compare offers, ask clarifications, score them and write the technical evaluation report and recommendation.
(ii) Quality inspection team - when the equipment arrives I check it against the contract and specifications: model, quantity, serial numbers, accessories, manuals and certificates; look for transport damage; run functional and performance tests and electrical safety tests; then recommend acceptance or rejection (or replacement of defective items) and sign the inspection report.
(iii) Installation - before installation I make sure the site is ready (space, power supply with proper earthing and stabiliser/ UPS, water, drainage, medical gases, air-conditioning, radiation shielding for X-ray); I supervise and work with the supplier's engineer during installation and commissioning, do acceptance and safety tests, arrange training for users and technicians, record the equipment in the inventory with its warranty details, and keep the manuals and documents.
(iv) Condemnation - I assess the equipment technically: beyond economical repair (repair cost above about half of replacement), obsolete with no spare parts, unsafe or unreliable; I prepare a condemnation report with the age, history and cost data for the condemnation/ board-of-survey committee; after approval the item is removed from the inventory and disposed of safely (removing patient data, handling batteries, mercury, radioactive sources and electronic waste as per rules) and useful parts may be kept as spares; I also advise on replacement."""),
    ("Question 2: You are assigned to lead the biomedical engineering unit at the regional referral hospital. Explain in detail what your job responsibilities as a biomedical engineer will be.", 18,
     [("Management of the unit: plan work, supervise and train technicians, budget, spare parts and tools, reports to management", 4),
      ("Maintenance: PPM schedule, corrective/ emergency repairs, calibration and safety testing, service contracts with suppliers", 4),
      ("Equipment management: inventory, needs assessment and specifications for procurement, evaluation/ inspection, installation and commissioning, condemnation", 4),
      ("Users and safety: user training, incident investigation, safety and infection control, medical gases/ power/ utilities in critical areas", 3),
      ("Regional role: support district hospitals and BHUs in the region, supervision visits, data and reports to the Ministry", 3)],
     """1. Lead and manage the unit - plan and assign work, supervise and train biomedical technicians, manage the budget, tools, test equipment and spare-parts store, and report to the hospital management and the Ministry.
2. Maintenance - prepare and carry out the planned preventive maintenance schedule; attend corrective and emergency repairs quickly, especially for life-support equipment; calibrate and safety-test equipment; manage warranties and maintenance contracts (CMC/ AMC) and monitor the suppliers' work.
3. Equipment management - keep an up-to-date inventory and service history; assess needs and help prepare specifications and annual procurement plans; take part in bid evaluation and quality inspection; supervise installation, commissioning and acceptance; recommend condemnation and replacement.
4. Users and safety - train doctors, nurses and technicians on correct use and daily care; investigate equipment-related incidents; ensure electrical safety, infection-control cleaning of equipment, and safe radiation and gas use; support utilities such as medical gas, oxygen plants, UPS and generators for critical areas.
5. Regional role - support the district hospitals and primary health centres in the region with repairs, PPM visits and training; collect data on equipment status and downtime and send reports to the Ministry of Health."""),
])
PATTERN = STANDARD
