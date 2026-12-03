"""ME Technical Paper III (Subject Specialisation Paper), Biomedical Engineering, BCSE 2013 - real paper (PDF sent by the founder; exam held 14 Oct 2013).
Standard pattern, same as the 2024 paper (the latest Biomedical Engineering paper), so it is ADDED to the pattern. The 2013 paper
already has the latest layout (30 MCQ x 1, four short answers x 5, Section B Case 1 or Case 2 x 50), but it printed no
sub-marks. Re-layout: short answers shown as parts with marks 3 + 2 (1, 4), 2.5 + 2.5 (2) and 1 + 2 + 2 (3). Each case is
loaded as its printed parts a) to e), marked so the case totals 50: Case 1 - a) 6, b) 6, c) 16, d) 10, e) 12; Case 2 - a) 12,
b) 8, c) 10, d) 10, e) 10 (its three sub-questions (i)-(iii) kept inside one part). Case 2 e) lead-in reworded into a full
sentence (the printed sentence was incomplete).
Repeats (same question already live for Biomedical Engineering; recorded as 2013 appearances, NOT loaded and not padded): MCQ 20
(equipment used in the management of cancer - radiotherapy = 2024 MCQ 1 'Which equipment is used to heal many kind of
cancers?', same answer). Part I therefore has 29 MCQs here. Case 1 c) listed eleven ventilator terms; three of them (CMV,
SIMV, PEEP) are already live in the 2015 Case 1 Question 2 (define ventilator terms), so part c) keeps the other eight terms
(2 marks each).
Kept although similar in topic to live items: Case 1 (ventilator training) shares the setting of the 2015 Case 1 (training a
technician on the ventilator) but asks different questions (types, power sources, terms not yet asked, humidifiers/
nebulisers/aspirators, ICU layout); Case 1 e) (two-bed ICU block diagram) differs from the 2020 Case II list of ICU equipment
for a COVID-19 ward; Case 2 (equipment plan for a new 40-bed hospital) differs from the 2020/2015 equipment-inventory items.
Replaced by new MCQs of the same kind (marked new): 6 (1-5 MHz ultrasound used for 'abdominal' or 'heart and lungs' - both
abdominal and cardiac scanning use this range), 24 (total lung capacity - options a (VC + RV) and b (IC + FRC) are both
correct), 29 (temperature probe falling out of an infant incubator - the intended answer is that the temperature keeps
rising, but modern incubators raise a probe alarm and cut the heater at an over-temperature limit, so 'shut down' is also
defensible).
Web checks (founder rule 1 Dec 2026): MCQ 27 - suction pressure for newborns should not exceed 100 mmHg (AHA neonatal
resuscitation guidance as summarised by AMBOSS, https://www.amboss.com/us/knowledge/neonatal-resuscitation; MSD Manual,
'Neonatal Resuscitation', https://www.msdmanuals.com/professional/pediatrics/perinatal-problems/neonatal-resuscitation).
MCQ 28 - AERB layout guidance: X-ray room walls of 23 cm (9 inch) brick or equivalent (35 cm for a wall taking the primary beam,
which is not an option) (AERB, 'Planning of diagnostic X-ray installations',
https://aerb.gov.in/images/PDF/TrainingModule/4-PLANNING-OF-DIAGNOSTIC-X-RAY-INSTALLATIONS.pdf).
Fixes: MCQ 26 option b 'Electro-oculograph ((EOG)' -> '(EOG)'; MCQ 8 stem had the block-diagram labels run into it.
Figures (cropped from the paper): MCQ 8 suction machine block diagram (public/papers/me/tech3-biomedical-2013-suction-block.png),
MCQ 16 IEC symbol - a plain standing human figure, i.e. type B applied part (public/papers/me/tech3-biomedical-2013-iec-symbol.png).
Flag for the expert: short answer 4 b) - the 'two main components of a drug infusion system' are given as the drug/fluid
reservoir with its administration set and the flow-control (pumping) mechanism; textbooks word this differently.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Biomedical Engineering): BCSE 2013, batch 1"
GROUP_TAG = "biomed2013"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "biomedical-engineering"
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2013 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Biomedical Engineering"
ADDS_TO_PAPER = True

MCQ = r"""[
{
"n": 1,
"stem": "EEG (Electroencephalogram) records the electrical activity of:",
"opts": [
"The muscle",
"The heart",
"The brain",
"The lungs"
]
},
{
"n": 2,
"stem": "Which of the following equation is true:",
"opts": [
"KVA (Apparent power) = KW (useful power) x Power factor (cos θ)",
"KW = KVA x Cos θ",
"Cos θ = KW x KVA",
"None of the above"
]
},
{
"n": 3,
"stem": "Which of the following element is used in conventional Sphygmomanometers:",
"opts": [
"Silver",
"Platinum",
"Cadmium",
"Mercury"
]
},
{
"n": 4,
"stem": "The application of telecommunication and computer technology to deliver health care from one location to another is:",
"opts": [
"Telemetry",
"Telemedicine",
"Teletherapy",
"Teleconsultation"
]
},
{
"n": 5,
"stem": "Which of the following radioactive decay produces radiation?",
"opts": [
"β + (Positron Decay)",
"Electron capture",
"Isomeric Transition",
"All of the above"
]
},
{
"n": 6,
"stem": "Range of 1 – 5 MHz frequency in Ultrasound is used for scanning:",
"opts": [
"Abdominal examinations",
"Bones",
"Superficial organs",
"Heart and lungs"
]
},
{
"n": 7,
"stem": "The development of dual-chamber and multi-programmable pacemakers necessitated a more detailed nomenclature, resulting in the revision of the three letter code to:",
"opts": [
"Four letter codes",
"Five letter codes",
"Six letter codes",
"Seven letter codes"
]
},
{
"n": 8,
"stem": "The block diagram represents which machine?",
"opts": [
"Dental machine",
"Otoscope",
"Suction machine",
"Colonoscope"
]
},
{
"n": 9,
"stem": "This device or machine helps us to examine the media and the posterior segment of the eye:",
"opts": [
"Otoscope",
"Proctoscope",
"Ophthalmoscope",
"Sigmoidoscope"
]
},
{
"n": 10,
"stem": "The test instrument that allows us to see voltage in a circuit as a function of time triggering on a particular point of the waveform so that a stationary display results is:",
"opts": [
"The Voltmeter",
"The Oscilloscope",
"The Stabilizer",
"The Function Generator"
]
},
{
"n": 11,
"stem": "Which of the following programmable logic device is nonvolatile",
"opts": [
"PROM",
"EPROM",
"ROM",
"All of the above"
]
},
{
"n": 12,
"stem": "_________ can be used to eliminate interference from nearby radio and television station (550KHz – 800MHz)",
"opts": [
"Low-pass filters",
"High-pass filters",
"Inductors",
"Power supply filtering"
]
},
{
"n": 13,
"stem": "7812 is a three terminal regulator. What does the number 12 mean?",
"opts": [
"Sequence of IC",
"-12 V",
"Property of IC",
"+12 V"
]
},
{
"n": 14,
"stem": "If you have a transformer of 10:2 turns ratio with the input voltage of 120 volts. What is the output voltage?",
"opts": [
"20V",
"5V",
"12V",
"24V"
]
},
{
"n": 15,
"stem": "A table top Ultrasound machine of 2KW needs a voltage stabilizer of (cos θ = 0.8) :",
"opts": [
"2.5 KVA",
"1.6 KVA",
"2 KVA",
"1 KVA"
]
},
{
"n": 16,
"stem": "An equipment having the IEC symbol shown denotes:",
"opts": [
"Type BF equipment",
"Type B Equipment",
"Type CF equipment",
"Type B with defibrillator protection"
]
},
{
"n": 17,
"stem": "_________ is current that flows from the mains part of an item of equipment through or across the insulation into the protective earth conductor.",
"opts": [
"Enclosure leakage current",
"Patient leakage current",
"Earth leakage current",
"Patient auxiliary current"
]
},
{
"n": 18,
"stem": "If we don’t know our equipment stock, any allocation of resources is:",
"opts": [
"For replacement",
"Calculated",
"Fine",
"Guesswork"
]
},
{
"n": 19,
"stem": "What do we want equipment for?",
"opts": [
"Diagnosis",
"Monitoring",
"Treatment",
"All of the above"
]
},
{
"n": 20,
"stem": "Equipment used in the management of cancer is:",
"opts": [
"Dialysis machine",
"Radiotherapy equipment",
"MRI and CT",
"X-ray machine"
]
},
{
"n": 21,
"stem": "In a Pulse oximeter, ____________ is used to determine the level of arterial oxygen saturation.",
"opts": [
"Infrared light",
"X-ray",
"Laser",
"None of the above"
]
},
{
"n": 22,
"stem": "In an ECG, a standard lead II, the electrodes are placed on:",
"opts": [
"Right and left arm",
"Right arm and left leg",
"Left arm and left leg",
"Right leg"
]
},
{
"n": 23,
"stem": "Interfering voltage in the ECG will have a frequency of:",
"opts": [
"30 Hz",
"40 Hz",
"50 Hz",
"60 Hz"
]
},
{
"n": 24,
"stem": "Total lung capacity equals to:",
"opts": [
"Vital capacity + Residual volume",
"Inspiratory capacity + Functional Residual capacity",
"Vital capacity + Inspiratory capacity",
"Inspiratory capacity + Residual volume"
]
},
{
"n": 25,
"stem": "__________ is an instrument which isolates monochromatic radiation in a more efficient and versatile manner than colour filters used in filter photometers.",
"opts": [
"Colorimeters",
"Spectrophotometers",
"Photometers",
"Monochromators"
]
},
{
"n": 26,
"stem": "The instrument that carries out a continuous and simultaneous recording of the instantaneous foetal heart rate and labour activity is called:",
"opts": [
"Cardiotocograph (CTG)",
"Electro-oculograph (EOG)",
"Electroretinograph (ERG)",
"Ballistocardiograph (BCG)"
]
},
{
"n": 27,
"stem": "What is the pressure used for suction in the neonates:",
"opts": [
"50 mmHg",
"100 mmHg",
"200 mmHg",
"600 mmHg"
]
},
{
"n": 28,
"stem": "The wall of the X-ray room made of bricks should have a thickness of:",
"opts": [
"13 cm",
"15 cm",
"23 cm",
"31 cm"
]
},
{
"n": 29,
"stem": "If the temperature probe attached to the baby in the incubator while in operation comes out of the incubator, the condition in the incubator will be:",
"opts": [
"Incubator will shut down automatically",
"Will function normally",
"The temperature inside the incubator will keep on falling",
"The temperature inside the incubator will keep on rising"
]
},
{
"n": 30,
"stem": "Phototherapy involves exposure of the skin of the jaundiced baby to visible blue light of wavelength ________________ nm generated by artificial light sources.",
"opts": [
"280 – 400",
"400 – 520",
"520 – 640",
"640 - 760"
]
}
]"""

KEY = {
    1: ("c", "The EEG records the electrical activity of the brain from scalp electrodes."),
    2: ("b", "Real power (kW) = apparent power (kVA) x power factor (cos θ)."),
    3: ("d", "Conventional sphygmomanometers use a mercury column (now being replaced by aneroid and digital types)."),
    4: ("b", "Telemedicine delivers health care at a distance using telecommunication and computers."),
    5: ("d", "Positron decay (annihilation gamma rays), electron capture (characteristic X-rays) and isomeric transition (gamma rays) all emit radiation."),
    7: ("b", "The three-letter pacemaker code was revised (ICHD 1981, later NBG) to a five-position code for dual-chamber and programmable pacemakers."),
    8: ("c", "Pump, filter, vacuum gauge, overflow trap, collection (reservoir) jar, tubing and nozzle make up a suction machine."),
    9: ("c", "The ophthalmoscope views the media (lens, vitreous) and the posterior segment (retina, optic disc)."),
    10: ("b", "An oscilloscope shows voltage against time, with triggering giving a stable display."),
    11: ("d", "PROM, EPROM and ROM all keep their contents without power."),
    12: ("a", "Low-pass filters remove high-frequency radio/TV interference while passing the low-frequency biosignal."),
    13: ("d", "78xx regulators give a positive output; 7812 gives +12 V (79xx are negative)."),
    14: ("d", "Vs = Vp x Ns/Np = 120 x 2/10 = 24 V."),
    15: ("a", "kVA = kW / cos θ = 2 / 0.8 = 2.5 kVA."),
    16: ("b", "A plain human figure (no square, no heart) marks a type B applied part (IEC 60601)."),
    17: ("c", "Earth leakage current flows from the mains part through or across insulation into the protective earth conductor."),
    18: ("d", "Without an inventory of equipment, resource allocation is only guesswork (WHO medical equipment management guidance)."),
    19: ("d", "Medical equipment is used for diagnosis, monitoring and treatment (and rehabilitation)."),
    21: ("a", "Pulse oximeters compare absorption of red and infrared light by oxy- and deoxyhaemoglobin; of the options only infrared light is used."),
    22: ("b", "Lead II: right arm (negative) to left leg (positive)."),
    23: ("c", "Mains interference appears at the supply frequency - 50 Hz in Bhutan and India (60 Hz only in countries with 60 Hz mains)."),
    25: ("d", "A monochromator (prism or grating) isolates narrow wavelength bands more efficiently and flexibly than colour filters."),
    26: ("a", "A cardiotocograph records foetal heart rate and uterine contractions together."),
    27: ("b", "Suction pressure for newborns should not exceed about 100 mmHg to avoid mucosal injury and vagal reactions."),
    28: ("c", "Layout guidance (AERB) asks for X-ray room walls of 23 cm (9 inch) brick or equivalent."),
    30: ("b", "Phototherapy uses blue light of about 400-520 nm (peak 460-490 nm) where bilirubin absorbs most."),
}
FIX = {8: {"image": "/papers/me/tech3-biomedical-2013-suction-block.png"}, 16: {"image": "/papers/me/tech3-biomedical-2013-iec-symbol.png"}}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "High-frequency ultrasound transducers (about 7.5-15 MHz) are chosen for superficial structures such as the thyroid because they give", ["deeper penetration but poorer resolution", "the same resolution with less power", "better resolution but less penetration", "Doppler signals only"], "c",
            "Higher frequency means shorter wavelength (better resolution) but more attenuation (less depth); deep abdominal and cardiac scans use about 2-5 MHz."),
    new_mcq(2, T, "Vital capacity of the lungs equals", ["tidal volume + residual volume", "inspiratory reserve volume + tidal volume + expiratory reserve volume", "inspiratory capacity + residual volume", "functional residual capacity + tidal volume"], "b",
            "Vital capacity is the largest volume breathed out after a full breath in: IRV + TV + ERV."),
    new_mcq(3, T, "In the skin (servo) control mode of an infant incubator, the heater output is controlled according to the", ["incubator air temperature only", "room temperature", "relative humidity", "baby's skin temperature measured by a probe"], "d",
            "In servo (skin) mode a thermistor probe on the baby's skin feeds back to the controller, which adjusts the heater to hold the set skin temperature."),
]
Q += [
    saq(1, T, """The number of medical equipment items being disposed of is rising and adds to e-waste.
a) As a biomedical engineer, how would you handle the e-waste generated from our health centres? (3 marks)
b) What recommendations would you give to the government to reduce e-waste? (2 marks)""",
        [("a) Inventory and condemnation procedure; segregation and safe storage; decontamination; recovery of reusable parts; hazardous parts (batteries, mercury, lead, CRTs, radioactive sources) separated; send to authorised recyclers/ return to suppliers; records", 3),
         ("b) Procurement policy (quality, standardisation, life-cycle cost, take-back clauses), preventive maintenance to extend life, national e-waste rules and facility, awareness and training", 2)],
        """a) Keep an up-to-date inventory and follow the condemnation (write-off) procedure so that only truly unserviceable equipment is disposed of. Collect condemned items in a secure store; decontaminate items used with patients; remove reusable spare parts for other units; separate hazardous parts - batteries, mercury (thermometers, sphygmomanometers), lead, CRT tubes, X-ray tubes, radioactive sources (to be handled under the radiation regulator's rules) - and send the rest to authorised recyclers or back to the supplier. Keep records and follow the environment authority's waste rules.
b) Recommendations: buy quality, standardised equipment with life-cycle costing and supplier take-back clauses; ban donations of old or unsupported equipment; strengthen preventive maintenance and repair so equipment lasts longer; make national e-waste rules with collection centres and recycling partners; train staff and raise awareness."""),
    saq(2, T, """Answer the following on medical equipment.
a) Mention ten reasons why medical equipment may be out of order. (2.5 marks)
b) What are the major issues that arise when importing technology? (2.5 marks)""",
        [("a) Ten reasons, 0.25 mark each: poor power supply/ voltage fluctuation, lack of preventive maintenance, user error/ untrained users, lack of spare parts, lack of consumables/ accessories, no service manuals, poor environment (dust, humidity, heat), age/ end of life, rough handling and transport, incompatible or unsuitable equipment, lack of skilled technicians, no budget for repair", 2.5),
         ("b) Issues: suitability to local needs and infrastructure (power, climate), after-sales service and spare parts, training of users and technicians, cost of consumables and running costs, compatibility and standardisation, manuals/ language, regulations and quality, long delivery and customs delays, dependence on foreign suppliers", 2.5)],
        """a) Ten reasons: 1. unstable power supply and voltage fluctuations; 2. no planned preventive maintenance; 3. wrong use by untrained users; 4. spare parts not available; 5. consumables or accessories (probes, electrodes, cables) missing; 6. no service manuals or diagnostic software; 7. harsh environment - dust, humidity, heat, poor storage; 8. equipment old or beyond its useful life; 9. damage in handling and transport; 10. equipment unsuitable or incompatible with local conditions (and too few trained technicians, no repair budget).
b) Issues when importing technology: whether it suits local needs, power and climate; availability of after-sales service, spare parts and consumables and their cost; training of users and maintenance staff; compatibility with existing equipment and standardisation; manuals and software in a usable language; quality, safety and regulatory approval; long lead times and customs delays; high running costs and dependence on foreign suppliers or donors."""),
    saq(3, T, """Answer the following on emotional intelligence.
a) What is Emotional Intelligence (EI or EQ)? (1 mark)
b) How do EI and its attributes help shape your own and others' attitudes in the workplace? (2 marks)
c) Why is emotional intelligence so important? (2 marks)""",
        [("a) The ability to recognise, understand and manage one's own emotions and to recognise and influence the emotions of others", 1),
         ("b) Attributes (self-awareness, self-regulation, motivation, empathy, social skills) linked to workplace attitudes - calm under pressure, respect, teamwork, handling complaints from clinical staff", 2),
         ("c) Importance: teamwork and communication, conflict resolution, leadership, patient-centred service, stress management, better decisions and productivity", 2)],
        """a) Emotional intelligence is the ability to recognise, understand and manage our own emotions and to recognise, understand and influence the emotions of others.
b) Its attributes (Goleman) are self-awareness, self-regulation, motivation, empathy and social skills. In the workplace, self-awareness and self-regulation help me stay calm and polite when equipment fails during an operation and doctors are under stress; motivation keeps me working well without supervision; empathy helps me understand the needs of nurses and patients; social skills help me communicate, train users and work in a team. By example, a calm and respectful attitude also improves the attitude of colleagues.
c) It is important because most work is done with people: it improves teamwork and communication, resolves conflicts, supports good leadership and decisions, reduces stress and burnout, and leads to better service to patients and higher productivity - technical skill alone is not enough."""),
    saq(4, T, """Infusion pumps, rather than depending on gravity to generate flow, develop pressure by one of several electro-mechanical means.
a) Describe the two methods used. (3 marks)
b) What are the two main components of a drug infusion system? (2 marks)""",
        [("a) Peristaltic pumping (linear or rotary rollers/ fingers squeezing the tubing) and piston/ syringe (or cassette) pumping (a motor-driven lead screw pushes a syringe plunger or piston), with how each creates flow", 3),
         ("b) The drug/ fluid reservoir with its administration (delivery) set, and the flow-control/ pumping mechanism (pump with drive and control electronics)", 2)],
        """a) 1. Peristaltic pumps - a series of fingers (linear peristaltic) or rollers on a rotor (rotary peristaltic) squeeze the infusion tubing in sequence, pushing fluid forward; the flow rate depends on the speed of the motor and the tubing size. Used in volumetric infusion pumps.
2. Piston or syringe pumps - a stepper motor turns a lead screw that pushes the plunger of a syringe (or a piston in a cassette) at a controlled speed, giving very accurate low flow rates (e.g. for neonates and potent drugs).
b) The two main components are: (1) the drug or fluid reservoir with its administration (delivery) set - bag or syringe, tubing and cannula to the patient; and (2) the flow-control (pumping) mechanism - the pump or controller with its drive, sensors (air-in-line, occlusion) and control electronics that set and maintain the flow rate."""),
]
C1 = """CASE 1
The Department of Medical Services, Ministry of Health, is organising a workshop training programme on ventilators for intensive care unit health workers, operation theatre health workers, and biomedical engineers and technicians. As a biomedical engineer you have been asked to prepare and present the training material on ventilators. Explain and detail out the following."""
C2 = """CASE 2
The Ministry of Health is about to complete a 40-bed district hospital in Samtse Dzongkhag. As a biomedical engineer you have been asked to submit a detailed medical equipment infrastructure plan for the hospital. The proposal needs to be detailed as follows."""
Q += case(GROUP_TAG, 1, T, C1, issues=["Paper's part c) also listed CMV, SIMV and PEEP, already live (2015 Case 1); part c) keeps the other eight terms. Marks a)-e) set by Claude (none printed). Part e) is a drawing: uploaded as a photo."], items=[
    ("Question 1: Types of ventilator.", 6,
     [("By cycling: volume-cycled, pressure-cycled, time-cycled (and flow-cycled)", 3), ("By use/ interface: invasive and non-invasive; ICU, transport, neonatal, anaesthesia and home ventilators; positive vs negative pressure", 3)],
     """By the way inspiration ends (cycling): volume-cycled (delivers a set tidal volume), pressure-cycled (inspiration ends at a set pressure), time-cycled (set inspiratory time - common in neonatal ventilators) and flow-cycled (pressure support ends when flow falls). By method: positive-pressure ventilators (almost all modern ones) and negative-pressure ventilators (iron lung, cuirass). By interface: invasive (through an endotracheal or tracheostomy tube) and non-invasive (mask - CPAP/BiPAP). By application: ICU, transport, neonatal/paediatric, anaesthesia and home-care ventilators."""),
    ("Question 2: Classification of ventilators based on the source of power.", 6,
     [("Pneumatically powered (compressed gas drives and controls)", 2), ("Electrically powered (electric motor/ compressor or turbine, electronic control)", 2), ("Combined electro-pneumatic (gas powers, microprocessor controls); manual (bag) mentioned", 2)],
     """1. Pneumatically powered - compressed oxygen/air from the pipeline or cylinders both drives the gas flow and operates the controls (fluidic/pneumatic logic); useful in transport and MRI, no electricity needed.
2. Electrically powered - an electric motor drives a piston, bellows, compressor or turbine to deliver gas; electronic controls; can work without a compressed air supply (e.g. home and many turbine ICU ventilators), needs mains or battery.
3. Combined (electro-pneumatic) - compressed gas provides the driving power while electricity powers the microprocessor control and solenoid/proportional valves; most modern ICU ventilators are of this type. (Manual ventilation with a self-inflating bag is powered by the operator.)"""),
    ("Question 3: Explain the following: (i) lung compliance; (ii) airway resistance; (iii) tidal volume; (iv) minute volume; (v) respiration rate; (vi) Intermittent Mandatory Ventilation (IMV); (vii) patient circuit; (viii) Mandatory Minute Volume Ventilation (MMV). (2 marks each)", 16,
     [("(i) Compliance = change in volume / change in pressure (ml/cmH2O), lung stretchability", 2), ("(ii) Resistance = pressure difference / flow (cmH2O/L/s), opposition of airways to flow", 2),
      ("(iii) Tidal volume: air moved in one normal breath, about 500 ml adult (6-8 ml/kg)", 2), ("(iv) Minute volume = tidal volume x rate, about 6-8 L/min", 2),
      ("(v) Respiration rate: breaths per minute, 12-20 adult", 2), ("(vi) IMV: set mandatory breaths at a set rate, patient breathes spontaneously between them (not synchronised)", 2),
      ("(vii) Patient circuit: tubing connecting ventilator to patient - inspiratory and expiratory limbs, Y-piece, humidifier, filters, water traps, exhalation valve", 2),
      ("(viii) MMV: ventilator guarantees a preset minimum minute volume, adding mandatory breaths when spontaneous breathing falls short", 2)],
     """(i) Lung compliance - the ease with which the lungs and chest wall expand: change in volume per unit change in pressure (ml/cmH2O); low in stiff lungs (e.g. ARDS, fibrosis).
(ii) Airway resistance - the opposition of the airways to gas flow: pressure difference divided by flow (cmH2O/L/s); high in asthma, secretions or a narrow tube.
(iii) Tidal volume - the volume of air breathed in or out in one normal breath, about 500 ml in an adult (set at about 6-8 ml/kg on a ventilator).
(iv) Minute volume - the volume of air breathed per minute = tidal volume x respiratory rate (about 6-8 L/min in an adult).
(v) Respiration rate - the number of breaths per minute (about 12-20 in adults, higher in children and neonates).
(vi) IMV - the ventilator gives mandatory breaths of set volume or pressure at a set rate, and the patient can breathe spontaneously from a gas supply between them; the machine breaths are not synchronised with the patient's own efforts (SIMV adds synchronisation). Used for weaning.
(vii) Patient circuit - the breathing tubing between the ventilator and the patient: inspiratory limb, expiratory limb, Y-piece, connector to the tube or mask, with humidifier, bacterial filters, water traps and the exhalation valve.
(viii) MMV - the clinician sets a minimum minute volume; if the patient's spontaneous breathing gives less, the ventilator adds mandatory breaths (or support) to make up the difference, protecting the patient during weaning."""),
    ("Question 4: Apart from ventilation, humidification of the breathing gas plays a leading role in the intensive care of patients. Explain why humidifiers, nebulisers and aspirators are important.", 10,
     [("Humidifiers: medical gases are dry; the tube bypasses the nose; humidification and warming prevent drying of mucosa, thick secretions, tube blockage, heat loss; heated humidifiers/ HME", 4),
      ("Nebulisers: deliver drugs (bronchodilators, mucolytics, saline) as fine aerosol into the airways, also add moisture", 3), ("Aspirators (suction): remove secretions, blood and vomit from airway and tube, keep airway open, prevent infection and aspiration", 3)],
     """Humidifiers - piped and cylinder gases are completely dry and cold, and an endotracheal tube bypasses the nose and upper airway that normally warm and moisten air. Breathing dry gas dries the mucosa, damages the cilia, makes secretions thick so that they block the tube and cause collapse of lung areas and infection, and causes heat and water loss. Heated humidifiers (or heat and moisture exchangers) warm the gas to about 37 °C and saturate it with water vapour.
Nebulisers - turn liquid medicines (bronchodilators, steroids, mucolytics, saline) into a fine aerosol (jet or ultrasonic nebulisers) that is carried deep into the airways with the inspired gas, treating bronchospasm and loosening secretions; they also add moisture.
Aspirators (suction machines) - remove secretions, blood and vomit from the mouth, trachea and endotracheal tube, keeping the airway open, improving oxygenation, preventing aspiration and infection; pressure must be controlled (lower for children and neonates)."""),
    ("Question 5: Draw a block diagram of a standard two-bed adult ICU unit with all the relevant medical equipment, as it may be placed (equipment and other items may be shown as text boxes).", 12,
     [("Two bed spaces with ICU beds and adequate space around each bed, nurse station with view of both beds, central monitor", 3),
      ("Equipment at each bed: ventilator, multiparameter monitor, infusion and syringe pumps, suction, oxygen/ air/ vacuum outlets (bedhead panel/ pendant), humidifier/ nebuliser", 5),
      ("Shared equipment: defibrillator/ crash cart, ECG machine, portable X-ray access, ABG analyser, warmer, UPS/ power, hand-wash basin, storage, isolation", 3), ("Clear, labelled layout", 1)],
     """The diagram should show two bed spaces side by side (each about 3.5-4 m wide with access all round), each with: an ICU bed, a bedhead panel or pendant with medical gas outlets (oxygen, air, vacuum) and many electrical sockets (on UPS/ emergency supply), a ventilator with humidifier, a multiparameter patient monitor (ECG, SpO2, NIBP, IBP, temperature, EtCO2), infusion pumps and syringe pumps on a stand, a suction unit and nebuliser, and an overbed table. Shared: a nurse station facing both beds with a central monitoring station, a crash cart with defibrillator, a 12-lead ECG machine, a blood gas analyser, a portable X-ray/ultrasound access route, a hand-wash basin between the beds, clean and dirty utility and storage. Each block labelled.""" ),
])
Q += case(GROUP_TAG, 2, T, C2, issues=["Marks a)-e) set by Claude (none printed). Part e) lead-in rewritten as a full sentence."], items=[
    ("Question 1: Identify and list the medical equipment needed for the respective clinical, therapeutic and maintenance departments.", 12,
     [("OPD/ emergency and wards: examination sets, BP sets, ECG, defibrillator, suction, oxygen concentrators, monitors, nebulisers, beds", 3),
      ("OT and maternity/ neonatal: operating table and light, anaesthesia machine, electrosurgical unit, autoclave, delivery bed, CTG, baby warmer, incubator, phototherapy", 3),
      ("Diagnostic: X-ray, ultrasound, laboratory (analysers, centrifuge, microscope, incubator), dental unit", 3), ("Therapeutic/ rehabilitation and maintenance workshop: physiotherapy equipment; test equipment (ESA, multimeter, oscilloscope, defibrillator analyser), tools", 3)],
     """Clinical: OPD and emergency - examination couches, diagnostic sets, BP apparatus, ECG machine, defibrillator, suction, oxygen concentrators/ cylinders, nebulisers, patient monitors, pulse oximeters, stretchers and wheelchairs; wards - hospital beds, monitors, infusion pumps, suction. Operating theatre - operating table, OT lights, anaesthesia machine with monitor, electrosurgical (diathermy) unit, suction, autoclave and sterilisation equipment. Maternity and neonatal - delivery beds, CTG, foetal Doppler, baby warmer, incubator, phototherapy unit, neonatal resuscitation set. Diagnostic - X-ray unit and processor/ CR, ultrasound, laboratory equipment (haematology and biochemistry analysers, centrifuge, microscopes, refrigerators, incubator, blood bank refrigerator). Dental unit with compressor and dental X-ray.
Therapeutic: physiotherapy equipment (TENS, ultrasound therapy, short-wave diathermy, exercise equipment), nebulisers, oxygen therapy.
Maintenance (biomedical workshop): electrical safety analyser, defibrillator analyser, multimeters, oscilloscope, patient simulator, pressure meters, tool kits, soldering station, spare parts store."""),
    ("Question 2: Recommend to the project manager various protective and safety measures to protect this medical equipment from natural and man-made hazards.", 8,
     [("Power protection: stabilisers/ UPS, proper earthing, surge and lightning protection, generator", 3), ("Environment: humidity and heat control (Samtse is hot and humid), dust, flooding, pests; air-conditioning for sensitive rooms", 2),
      ("Earthquake fixing, fire safety, radiation shielding, security against theft, insurance", 3)],
     """Power: a dedicated, properly earthed supply with voltage stabilisers or online UPS for sensitive equipment, surge and lightning protection, and a standby generator with automatic changeover. Environment: Samtse is hot and humid, so air-conditioning and dehumidifiers for X-ray, laboratory and OT equipment rooms, dust control, protection from flooding and termites/rodents. Earthquake: fix heavy equipment, cylinders and shelves to walls and floors. Fire: detectors, extinguishers, safe wiring, no overloading. Radiation: shielded X-ray room as per the regulator's rules. Security: lockable stores, inventory tags, CCTV; insurance and proper storage of spares."""),
    ("Question 3: Detail out a comprehensive monitoring and maintenance plan for this equipment for the next five years.", 10,
     [("Inventory with asset codes, installation and acceptance testing, warranty and service contracts", 3), ("Planned preventive maintenance schedules by equipment risk, calibration and safety testing, corrective maintenance and records", 4),
      ("Year-by-year plan: spares and consumables budget, performance indicators (uptime, downtime), user care, replacement planning, review", 3)],
     """Year 1: complete inventory with asset codes, location and supplier details; acceptance testing and commissioning; keep manuals; warranty period with the supplier; train users; set up a computerised maintenance management system. Years 1-5: planned preventive maintenance by risk (life-support equipment such as ventilators, defibrillators and anaesthesia machines every 3-6 months; others yearly), calibration and electrical safety tests, daily user checks, corrective maintenance with job cards and records; annual maintenance or comprehensive contracts after warranty for complex equipment (X-ray, analysers); spare parts and consumables budget each year. Monitoring: indicators such as uptime, downtime, response time and cost; quarterly reports to management; yearly review of condition and planning for replacement of items reaching the end of life."""),
    ("Question 4: Structure and detail out a comprehensive training programme for the users of the medical equipment and for biomedical engineering staff on operation and maintenance of the equipment.", 10,
     [("Training needs analysis; target groups (doctors, nurses, technicians, biomedical staff)", 2), ("User training: safe operation, daily checks, cleaning, troubleshooting, reporting; at installation by suppliers and refresher courses", 3),
      ("Biomedical training: technical/ service training by manufacturers, preventive maintenance, calibration, safety testing; in-country and abroad", 3), ("Schedule, materials (SOPs, manuals), assessment and records, train-the-trainer", 2)],
     """1. Training needs assessment for each group and equipment type. 2. User training (doctors, nurses, technicians): at installation by the supplier's application specialist, then refresher sessions every 6-12 months - correct and safe operation, daily checks, cleaning and disinfection, simple troubleshooting, alarm handling, reporting of faults; SOPs and quick guides kept with the equipment. 3. Biomedical engineers and technicians: technical (service) training by the manufacturer for complex equipment, hands-on training in preventive maintenance, calibration, electrical safety testing and repair; attachments at referral hospitals and short courses abroad. 4. Train-the-trainer so trained staff teach others. 5. A yearly calendar, attendance records, tests of competence, and evaluation of the effect (fewer user errors and breakdowns)."""),
    ("Question 5: With the knowledge you have gained in biomedical engineering, and your wish to join the civil service and serve the people of Bhutan, answer the following: (i) How do you intend to contribute to and build on the services currently provided by the Biomedical Engineering Division? (ii) What, in your opinion, needs to be addressed or changed, and why? (iii) In view of Bhutan's current level of technology in this field, what steps should the government take to make the medical equipment infrastructure of free health care sustainable?", 10,
     [("(i) Contribution: preventive maintenance, quick repairs, training users, inventory, support to district hospitals, reducing downtime and cost", 3),
      ("(ii) Issues to address with reasons: shortage of staff and spares, standardisation, procurement quality, maintenance budget, data systems, workshop facilities", 3),
      ("(iii) Sustainability: needs-based and standardised procurement with life-cycle costing, maintenance contracts, local capacity, budget for maintenance and replacement, technology assessment, donation guidelines, regional workshops", 4)],
     """(i) I would support preventive maintenance and fast repair of equipment so it is available for patients, keep an accurate inventory, train users, visit and support district hospitals and BHUs, keep good records and help reduce costs by repairing locally rather than sending equipment abroad.
(ii) Issues to address: too few trained engineers and technicians for the number of facilities; long delays for spare parts; many different makes and models; equipment bought without considering maintenance; small maintenance budgets; limited test equipment and workshops in the districts; lack of a computerised equipment management system. These cause long downtime and higher costs.
(iii) Steps for sustainability: plan procurement on real needs and standardise makes and models; use life-cycle costing and include training, spares and service in contracts; a fixed budget for maintenance and replacement each year; health technology assessment before buying new technology; guidelines for donated equipment; build local capacity (training, regional workshops, career paths for biomedical staff); share services and spare-part stocks nationally; use data to plan replacement."""),
])
PATTERN = STANDARD
