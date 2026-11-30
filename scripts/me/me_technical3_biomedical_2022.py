"""ME Technical Paper III (Subject Specialisation Paper), Biomedical Engineering, BCSE 2022 - real paper (PDF sent by the founder,
30 Nov 2026). Standard pattern, same as the 2024 paper (the latest Biomedical Engineering paper), so it is ADDED to the pattern.
Diagrams (wheelchair, equipment life cycle, dialysis unit) are drawn by students and uploaded as photos.
Layout: 30 MCQs, four short answers x 5, two 50-mark cases - same as the latest; no re-marking needed. Sub-parts inside case
questions are written as (i), (ii). Short answer 4 gets a lead-in line before a).
Repeats (already in the bank; recorded as 2022 appearances, not loaded and not replaced): MCQ 10 (function of electrode paste),
MCQ 11 (respiratory system is pneumatic from an equipment point of view), Case I Q2 (explain with a diagram how the dialysis
machine works = 2023 short answer 4); Case I is renumbered 1-5 without it (40 marks loaded).
Replaced by new MCQs (marked new): 1 (bacterial filter position - filters are used on the inspiratory limb, expiratory limb
and at the Y-piece; no single answer), 3 (dialyser membrane - 'semipermeable' and 'hollow fibre or layered' both defensible),
5 (light or dark EEG trace - cause could not be confirmed), 14 (number of ways to measure blood pressure - two (direct/
indirect) or more methods), 15 (pulse oximeter 'cuff' on an infant - foot, palm and finger are all used), 27 ('device that
operates by swinging' - unclear), 29 (screwdriver turn/ force ratio - no standard source).
Short answer 2: the paper's intended answer 'True' (wheelchair = assistive device) is kept, but note that many regulators also
classify wheelchairs as medical devices - please check.
Case I Q2 (dialysis machine diagram) repeats 2023 short answer 4 and is recorded as an appearance; to keep the case at 50 marks (latest layout), Case I Q1 and Q5 are re-marked from 5 to 10 each.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Biomedical Engineering): BCSE 2022, batch 1"
GROUP_TAG = "biomedical2022"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "biomedical-engineering"
ADDS_TO_PAPER = True  # 2024 is the latest Biomedical Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2022 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Biomedical Engineering"

MCQ = r"""[
{
"n": 1,
"stem": "Where is the bacterial filter located in an anesthesia machine?",
"opts": [
"Inspiratory side",
"Expiratory side",
"In between inspiratory and expiratory side",
"None of the above"
]
},
{
"n": 2,
"stem": "What does X stand for in the word ‘X-ray’?",
"opts": [
"X-radiation used to signify extra powerful type of radiation.",
"X-radiation used to signify unknown type of radiation.",
"X-radiation used to signify extreme type of radiation.",
"X-radiation used to signify extra wavelength of radiation."
]
},
{
"n": 3,
"stem": "What is the types membrane used in dialyzer of dialysis machine?",
"opts": [
"Fiber optic membrane.",
"Hollow fiber and layered membrane.",
"Hollow fiber or layered membrane.",
"Semipermeable membrane."
]
},
{
"n": 4,
"stem": "EMG is an instrument used to measure electrical activity of _____________.",
"opts": [
"muscles",
"brain",
"skin",
"None of the above"
]
},
{
"n": 5,
"stem": "What is the cause of light or dark recording of EEG?",
"opts": [
"Pen is not touching properly.",
"Ink tubes are clogged.",
"Incorrectly loaded paper.",
"Lead connection problem."
]
},
{
"n": 6,
"stem": "Which one of the following is an active element?",
"opts": [
"10mH inductor",
"10V power supply",
"25 pF capacitor",
"None of the above"
]
},
{
"n": 7,
"stem": "Palsied muscle mean ______________.",
"opts": [
"paralyzed muscle",
"active muscle",
"voluntary muscle",
"involuntary muscle"
]
},
{
"n": 8,
"stem": "Electrooculography (EOG/E.O.G) is a technique used for measuring_________________.",
"opts": [
"abnormal functioning of retina.",
"pupil dilation rate.",
"cornea pressure.",
"cornea-retinal standing potential."
]
},
{
"n": 9,
"stem": "Which one of the following metals is preferred for manufacturing of micro electrodes?",
"opts": [
"Silver",
"Copper",
"Tungsten",
"None of the above"
]
},
{
"n": 10,
"stem": "What is the function of electrode paste?",
"opts": [
"Increase contact impedance.",
"Reduce contact impedance.",
"Absorb contact impedance.",
"Balance contact impedance."
]
},
{
"n": 11,
"stem": "The respiratory system in human body is what kind of system from a point of view of an equipment?",
"opts": [
"Hydraulic",
"Mechanical",
"Biological",
"Pneumatic"
]
},
{
"n": 12,
"stem": "Which one of the following instruments is used to record the sound of pumping of the heart?",
"opts": [
"ECG",
"PCG",
"VCG",
"CTG"
]
},
{
"n": 13,
"stem": "Which instrument is used for clinical detection of heart sound?",
"opts": [
"Stethoscope",
"Anoscope",
"Proctoscope",
"Endoscope"
]
},
{
"n": 14,
"stem": "Blood pressure can be measured in how many ways?",
"opts": [
"One",
"Two",
"Three",
"Six"
]
},
{
"n": 15,
"stem": "In an infant, the pulse oximeter cuff is attached to their ______________.",
"opts": [
"arm",
"finger",
"foot",
"palm"
]
},
{
"n": 16,
"stem": "The method based on the absorption of radiation of a substance is known as ____________.",
"opts": [
"absorption photometry.",
"absorption tonometry.",
"absorption spectrophotoscopy.",
"absorption cytometry."
]
},
{
"n": 17,
"stem": "In photometers, the reading of a specimen is obtained initially in the form of which one of the following parameters?",
"opts": [
"Transmittance",
"Adsorption",
"Absorption",
"Transcription"
]
},
{
"n": 18,
"stem": "The main five types of occupational hazards in hospitals are",
"opts": [
"Physical, Chemical, Biological, Ergonomic, Psychological",
"Physical, Chemical, Electrical, social, Electronic",
"Physical, Psychological, Ergonomic, Biological, Dust",
"Physical, Chemical, Fungal, Radiation, Dust"
]
},
{
"n": 19,
"stem": "The most common crystals used in recent times in ultrasound machine is",
"opts": [
"quartz.",
"PZT (Lead Zirconate Titanate).",
"titanium.",
"diamond."
]
},
{
"n": 20,
"stem": "The device that reverses the fibrillation of the heart is _____________.",
"opts": [
"ECG",
"Holter machine",
"Defibrillator",
"ventilator"
]
},
{
"n": 21,
"stem": "The types of pacemaker includes",
"opts": [
"external and internal.",
"manual and automatic.",
"inferior and superior.",
"basic and advance."
]
},
{
"n": 22,
"stem": "The average pressure exerted by the blood on the artery during the complete cycle of ventricles contracting and relaxing is called",
"opts": [
"average airway pressure.",
"arterial ventricle pressure.",
"mean airway pressure.",
"None of the above"
]
},
{
"n": 23,
"stem": "The ability of the body to balance the heat produced in the body with the heat lost by the body thereby maintaining the body temperature in the normal range is called",
"opts": [
"Hypothermia",
"Hyperthermia",
"Hypo regulation",
"None of the above"
]
},
{
"n": 24,
"stem": "Method by which the anesthetic gases wastes and vapors are eliminated from the operating theatre room is called",
"opts": [
"medical gas waste scavenging system.",
"anesthetic gas scavenging system.",
"anesthetic gas waste scavenging system.",
"medical gas scavenging system."
]
},
{
"n": 25,
"stem": "Which one of the following instruments is used to measure blood flow in the skin?",
"opts": [
"NMR Blood Flowmeter",
"Ultrasonic Blood Flowmeter",
"Electromagnetic Blood Flowmeter",
"Laser Doppler Blood Flowmeter"
]
},
{
"n": 26,
"stem": "The full form of ABG in ABG analyzer machine is",
"opts": [
"Arterial Blood Gas.",
"Artificial Blood Gas.",
"Artery Blood Gas.",
"None of the above"
]
},
{
"n": 27,
"stem": "The device that operates by swinging is called",
"opts": [
"Pendulum",
"Centrifuge",
"Rotating anode",
"Rotating tube"
]
},
{
"n": 28,
"stem": "What will happen if the patient electrode is not placed properly while using electrosurgical unit?",
"opts": [
"Machine will not work",
"Patient will suffer burn injury",
"Machine will get spoilt",
"Patient will die"
]
},
{
"n": 29,
"stem": "What is the proper way to use screwdriver while using on screws?",
"opts": [
"70 % turn, 80% force",
"50% turn, 50% force",
"80% turn, 20% force",
"20% turn, 80% force"
]
},
{
"n": 30,
"stem": "What device is used to test the electrical safety of a medical equipment?",
"opts": [
"Electrical safety analyzer",
"Electrical safety simulator",
"Electrical safety device",
"Electrical safety multi-meter"
]
}
]"""
FIX = {7: {"stem": "Palsied muscle means ______."}, 22: {"stem": "The average pressure exerted by the blood on the arteries during one complete cardiac cycle (ventricles contracting and relaxing) is called"}}
KEY = {
    2: ("b", "Röntgen called the new rays 'X' because their nature was unknown."), 4: ("a", "Electromyography records the electrical activity of muscles."),
    6: ("b", "A voltage source supplies energy (active); inductors and capacitors only store it (passive)."), 7: ("a", "Palsy = paralysis."),
    8: ("d", "EOG measures the corneo-retinal standing potential (eye movement)."), 9: ("c", "Metal microelectrodes are commonly made of tungsten (or stainless steel)."),
    12: ("b", "Phonocardiography (PCG) records heart sounds."), 13: ("a", "The stethoscope detects heart sounds clinically."),
    16: ("a", "Methods based on absorption of radiation are called absorption photometry (colorimetry, spectrophotometry)."),
    17: ("a", "A photometer first reads transmittance; absorbance is calculated from it (A = -log T)."),
    18: ("a", "Physical, chemical, biological, ergonomic and psychosocial hazards."), 19: ("b", "PZT (lead zirconate titanate) ceramic is the usual transducer crystal."),
    20: ("c", "A defibrillator shock stops fibrillation."), 21: ("a", "Pacemakers are external (temporary) or internal (implanted)."),
    22: ("d", "This is the mean arterial pressure, which is not among the options (mean airway pressure is a ventilator term)."),
    23: ("d", "This is thermoregulation; hypothermia and hyperthermia are abnormal body temperatures."), 24: ("b", "Anaesthetic gas scavenging system (AGSS)."),
    25: ("d", "Laser Doppler flowmetry measures skin (microvascular) blood flow."), 26: ("a", "ABG = arterial blood gas."),
    28: ("b", "A poorly applied return (patient) electrode concentrates current and causes burns at the pad site."),
    30: ("a", "An electrical safety analyser tests leakage current, earth resistance and insulation."),
}
T = TOPIC


def _new(x):
    return dict(x, real=False, new=True)


Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "In an anaesthesia machine, the vaporiser is used to", ["add a controlled concentration of volatile anaesthetic agent to the fresh gas flow", "remove carbon dioxide from exhaled gas", "measure the patient's blood pressure", "filter bacteria from the breathing circuit"], "a",
            "Calibrated vaporisers (e.g. for sevoflurane, isoflurane) deliver a set percentage of agent."),
    new_mcq(2, T, "In a haemodialysis machine, the blood leak detector senses", ["blood leaking into the dialysate through a ruptured dialyser membrane", "air bubbles in the venous line", "the conductivity of the dialysate", "the arterial line pressure"], "a",
            "An optical sensor in the dialysate outlet detects red cells; the machine alarms and stops."),
    new_mcq(3, T, "Strong 50 Hz mains interference on EEG channels is most often caused by", ["high or unequal electrode-skin impedance or a poor ground connection", "the patient blinking", "a high paper (sweep) speed", "a correctly applied electrode paste"], "a",
            "Poor electrode contact or grounding unbalances the differential amplifier inputs, so mains pick-up appears."),
    new_mcq(4, T, "Measuring blood pressure through a catheter placed in an artery and connected to a pressure transducer is called", ["direct (invasive) measurement", "the auscultatory method", "the oscillometric method", "the palpatory method"], "a",
            "Invasive arterial lines give continuous beat-to-beat pressure; the others are indirect methods."),
    new_mcq(5, T, "Which of these is a common cause of a false or unreliable pulse oximeter (SpO2) reading?", ["Poor peripheral perfusion or patient movement", "A normal haemoglobin level", "A room temperature of 22 °C", "Placing the probe on a finger"], "a",
            "Cold, poorly perfused extremities and motion artefact weaken the pulsatile signal; nail polish and bright light also interfere."),
    new_mcq(6, T, "The relative centrifugal force (RCF) produced by a laboratory centrifuge increases with", ["the rotor radius and the square of the rotor speed", "the sample volume", "lower rotor speed", "the colour of the tubes"], "a",
            "RCF = 1.118 × 10⁻⁵ × r (cm) × rpm²."),
    new_mcq(7, T, "Before measuring the resistance of a component with a digital multimeter, the equipment should be", ["switched off and the component isolated from the circuit", "switched on at full load", "connected to the mains supply", "connected to a patient"], "a",
            "Ohmmeters use their own small current; a live circuit gives wrong readings and can damage the meter."),
    saq(1, T, "Define assets management in biomedical engineering? What are the inclusions that are to be included while taking an inventory of medical equipment? (2+3 marks)",
        [("Definition: systematic management of medical equipment through its life cycle - planning, procurement, installation, use, maintenance, tracking and disposal - for safe, cost-effective use", 2),
         ("Inventory inclusions (any 6, 0.5 each): asset/ ID number, equipment name and type, manufacturer, model, serial number, location/ department, date of purchase/ installation, cost/ funding source, supplier and service contact, warranty/ contract details, condition/ working status, maintenance and calibration history, accessories, expected life/ disposal date", 3)],
        "Medical equipment (asset) management in biomedical engineering is the systematic, documented management of medical equipment throughout its life cycle - needs assessment and planning, procurement, installation and commissioning, training, use, preventive and corrective maintenance, tracking, and finally decommissioning and disposal - so that equipment is safe, available and cost-effective. An inventory should include: a unique asset/ ID number; equipment name and type; manufacturer, model and serial number; location (hospital, department, room); date of purchase, installation and commissioning; purchase cost and funding source; supplier and local service agent contacts; warranty and service contract details; current condition/ working status; maintenance, repair and calibration history; accessories and consumables; and expected life or planned replacement/ disposal date."),
    saq(2, T, "Wheel chair is an assistive device and not a medical equipment. True/False? Draw and label the components of a wheel chair. (1+4 marks)",
        [("True (as intended): a wheelchair is an assistive (mobility) product; credit also an answer noting that some regulators class it as a medical device", 1),
         ("Labelled drawing (any 8, 0.5 each): frame (folding cross-brace), seat, backrest, armrests, push handles, rear (drive) wheels, hand rims, tyres, front castor wheels, footrests/ footplates, legrests, brakes (wheel locks), anti-tip lever/ tipping bar", 4)],
        "True (the paper's intended answer): a wheelchair is an assistive (mobility) product that helps a person with a disability move independently, and WHO lists it among priority assistive products rather than diagnostic or therapeutic medical equipment. (Note: some regulators, e.g. the US FDA, also classify wheelchairs as low-risk medical devices.) Drawing (labelled): frame with folding cross-brace; seat (sling or cushion); backrest; armrests; push handles; large rear (drive) wheels with hand rims and tyres; small front castor wheels; footrests/ footplates and legrests; brakes (wheel locks); tipping lever/ anti-tip bar.", issues=["True/False: wheelchairs are assistive products (WHO) but are also classified as medical devices by some regulators - check the intended answer."]),
    saq(3, T, "What is the use of anesthesia machine? Name and explain three basic types of anesthesia categories? (2+3 marks)",
        [("Use: delivers an accurate, continuous supply of medical gases (O2, air, N2O) mixed with a set concentration of volatile anaesthetic agent to the patient, supports ventilation, monitors and removes CO2/ scavenges waste gas", 2),
         ("Three types (1 each): general anaesthesia - reversible unconsciousness of the whole body (inhaled/ IV agents); regional anaesthesia - nerve/ spinal/ epidural block numbs a large region, patient awake; local anaesthesia - small area numbed by infiltration/ topical (sedation may be added)", 3)],
        "An anaesthesia machine delivers an accurate and continuous supply of medical gases (oxygen, air, nitrous oxide) through flowmeters, mixed with a precise concentration of volatile anaesthetic agent from a vaporiser, to the patient through a breathing circuit; it lets the anaesthetist ventilate the patient manually or with its ventilator, removes CO2 with an absorber, monitors pressures and gases, and sends waste gases to the scavenging system. Types of anaesthesia: (1) general anaesthesia - a reversible state of unconsciousness, with no pain or memory, produced by inhaled and/or intravenous drugs, usually with airway support; (2) regional anaesthesia - local anaesthetic injected near a nerve or nerve plexus, or into the spinal or epidural space, to numb a large part of the body (e.g. spinal anaesthesia for caesarean section) while the patient is awake; (3) local anaesthesia - a small area is numbed by infiltration or topical application (e.g. suturing a wound); sedation (monitored anaesthesia care) may be added."),
    saq(4, T, """Answer both parts on medical imaging.
a) What is medical imaging? (2 marks)
b) What are the commonly used technologies in medical imaging? (3 marks)""",
        [("a) Techniques and processes that create visual images of the inside of the body (organs, tissues, function) for diagnosis, treatment planning and monitoring, non-invasively or minimally invasively", 2),
         ("b) Any six (0.5 each): X-ray radiography (incl. digital, mammography), fluoroscopy, CT, MRI, ultrasound/ Doppler, nuclear medicine (gamma camera, SPECT, PET), endoscopy, OCT, thermography", 3)],
        """a) Medical imaging is the set of techniques and processes used to create visual representations of the inside of the body - its structure and function - for diagnosis, treatment planning, guiding procedures and monitoring disease, mostly without opening the body.
b) X-ray radiography (conventional, CR/ DR, dental and mammography); fluoroscopy (real-time X-ray, e.g. C-arm, cath lab); computed tomography (CT); magnetic resonance imaging (MRI); ultrasound and Doppler; nuclear medicine imaging (gamma camera, SPECT, PET); also endoscopy, optical coherence tomography and thermography."""),
]
C1 = """CASE I
You are newly appointed Biomedical Engineer at the Regional Referral Hospital in Bhutan. The hospital has plans to upgrade a dialysis unit at the hospital. As a technical expertise you are assigned to lead the project for Dialysis unit upgradation at the hospital. You are asked to work with the team comprising of Doctors, Nurses, Electrical Engineer, Civil Engineer, Administrative officer, Procurement officer, and Finance officer to come up with a complete structural and functional plan for dialysis unit."""
C2 = """CASE II
You are newly appointed at one of the hospitals in Bhutan as a Biomedical Engineer. You are the first engineer to be appointed at that hospital so the management and the staffs are not familiar with biomedical engineering services. You are asked to prepare a short presentation to introduce yourself and to familiarize the hospital with your roles and responsibilities. At the end of the presentation the hospital has arranged for a question-and-answer session to get to know your role in detail. Here are some of the questions asked;"""
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("1. Explain your role as a biomedical engineer in the hospital in detail?", 10,
     [("Planning: needs assessment with clinicians, equipment and utility planning (water treatment, power, earthing, drainage, space), technical specifications, procurement support", 5),
      ("Implementation and after: installation and commissioning, acceptance testing, user training, maintenance and electrical safety, liaison with suppliers and other engineers", 5)],
     "In the dialysis upgrade project the biomedical engineer is the technical lead and adviser. Roles: assess needs with doctors and nurses (number of stations, patient load, existing equipment condition); plan the equipment and its utility needs (water treatment plant, electrical supply and earthing, drainage, space) with the electrical and civil engineers; prepare technical specifications and help the procurement and finance officers with tender evaluation; supervise pre-installation, installation, commissioning and acceptance testing; train users and technicians; set up preventive maintenance, calibration, water quality testing and electrical safety checks; keep the inventory and documentation; and liaise with suppliers and the ministry's biomedical engineering division."),
    ("2. What is pre-installation requirement? Is pre-installation required for dialysis machine? If yes, what are the pre-installation requirements for dialysis machine?", 10,
     [("Definition: site conditions and services the supplier/ manufacturer specifies must be ready before equipment is delivered and installed (space, power, water, environment)", 2),
      ("Yes - dialysis machines depend on treated water, drainage and stable power", 1),
      ("Requirements: RO water treatment plant and distribution loop meeting AAMI/ ISO 23500 water quality; water inlet and drain points at each station; stable single-phase supply with earthing, UPS/ stabiliser, dedicated sockets; adequate space per station, room temperature/ ventilation, flooring; dialysate concentrate storage, reprocessing area, isolation area for HBV/ HCV; oxygen/ suction, nurse station, hand-washing; network/ furniture (dialysis chairs/ beds)", 7)],
     "A pre-installation requirement is the set of site conditions and services that the manufacturer or supplier specifies must be ready before equipment is delivered and installed, such as space, power, water, drainage, environment and access. Yes, a dialysis machine needs careful pre-installation because it depends on large volumes of ultrapure water, drainage and stable power. Requirements: a reverse-osmosis water treatment plant (pre-filters, softener, carbon filter, RO, storage and a distribution loop) producing water that meets dialysis water standards (e.g. ISO 23500/ AAMI) with regular testing; a water inlet and a drain point at each dialysis station; a stable electrical supply with proper earthing, dedicated sockets, stabiliser/ UPS and backup generator; enough floor space per station (bed or chair, machine, access for staff), washable flooring, good lighting, temperature control and ventilation; separate isolation stations/ machines for hepatitis B and C patients; space for concentrate storage and dialyser reprocessing; hand-washing sinks, oxygen and suction, nurse station and emergency equipment."),
    ("3. The procurement officer wants you to submit the requirements for the unit. (i) What will you do before submitting the list of dialysis machine? (ii) List down all the requirements in detail for submitting to the procurement officer? (5+5)", 10,
     [("(i) Before submitting: needs assessment with clinicians (patient numbers, sessions, stations), check existing equipment and inventory, survey site/ utilities, check national standards/ approved lists and budget, market survey of models, consult users, prepare technical specifications", 5),
      ("(ii) Requirements list: number of dialysis machines (incl. isolation and backup), technical specifications (HD/ HDF, volumetric UF control, bicarbonate dialysis, safety alarms, disinfection), RO water plant, dialysis chairs/ beds, patient monitors, dialysers/ lines/ concentrates and consumables, accessories and spares, installation, training, warranty (e.g. 3-5 years), service/ maintenance contract and spare-part availability, manuals, compliance with IEC 60601/ CE/ FDA", 5)],
     "(i) Before submitting the list I would: carry out a needs assessment with nephrologists and dialysis nurses (patient load, sessions per day, number of stations needed including isolation and backup machines); review the existing equipment inventory and condition; survey the site and utilities with the electrical and civil engineers; check the budget, national standards and approved equipment lists; do a market survey of available models and local service support; and then prepare clear, vendor-neutral technical specifications. (ii) Requirements to submit: number of haemodialysis machines (including isolation and spare); technical specifications (bicarbonate dialysis, volumetric ultrafiltration control, blood pump and heparin pump, air, pressure, conductivity, temperature and blood-leak alarms, heat/ chemical disinfection, HDF option if needed, battery backup); RO water treatment plant and distribution loop; dialysis chairs/ beds, patient monitors, weighing scale, emergency trolley; consumables (dialysers, blood lines, fistula needles, concentrates, disinfectants); spare parts and accessories; installation, commissioning and user/ technician training; warranty and comprehensive maintenance contract; service manuals; and compliance with international safety standards (IEC 60601, CE/ FDA)."),
    ("4. Develop standard operating guideline for dialysis machine?", 10,
     [("Purpose/ scope and responsibilities (trained nurses/ technicians, biomedical engineer)", 1),
      ("Before use: check water treatment/ RO and water quality, power, disinfection completed and residual test negative, concentrates correct, self-test/ alarms passed, install and prime dialyser and lines", 3),
      ("During treatment: patient assessment, set prescription (UF goal, blood flow, time, dialysate flow/ temperature/ conductivity, heparin), connect, monitor vitals and pressures, respond to alarms", 3),
      ("After use: return blood, disconnect, dispose of sharps/ waste, clean and disinfect machine (heat/ chemical), record; preventive maintenance, calibration, electrical safety, troubleshooting and reporting faults; infection control", 3)],
     "Standard operating guideline - haemodialysis machine. Purpose: safe and effective use. Responsibility: trained dialysis nurses/ technicians; biomedical engineer for maintenance. Before treatment: check that the RO plant is running and water quality records are up to date; switch on the machine and confirm disinfection was done and residual disinfectant test is negative; connect the correct acid and bicarbonate concentrates; let the machine complete its self-test and check alarms; mount the dialyser and blood lines and prime with saline, removing air. Treatment: assess the patient (weight, BP, pulse, access); enter the prescription - treatment time, ultrafiltration goal, blood flow, dialysate flow, temperature and conductivity, heparin dose; connect the patient aseptically; monitor arterial and venous pressures, TMP, vital signs and the patient regularly; respond promptly to alarms (air, pressure, blood leak, conductivity, temperature) and never bypass them. After treatment: return the blood, disconnect, dispose of sharps and waste safely, clean surfaces and run the heat or chemical disinfection programme; record the session and any faults. Maintenance and safety: follow the preventive maintenance and calibration schedule, test electrical safety, keep logbooks, report faults to the biomedical engineering unit, and keep separate machines for hepatitis-positive patients."),
    ("5. What is your role as biomedical engineer after completion of the assigned work?", 10,
     [("Handover: acceptance testing and documentation, update inventory, user and technician training", 4),
      ("Ongoing: preventive maintenance and calibration schedule, RO water quality monitoring, electrical safety tests, monitor breakdowns", 4),
      ("Management: service contracts/ warranty and spares, report to management, plan replacement", 2)],
     "After the unit is completed I would: complete acceptance testing and the handover with documentation (manuals, warranty, test reports); add all equipment to the inventory with asset numbers; train users and technicians; set up and follow the preventive maintenance and calibration schedule, including regular RO water quality testing (chemical, bacterial, endotoxin) and electrical safety tests; handle breakdowns and repairs quickly, keep spare parts and manage the warranty and service contract with the supplier; monitor equipment performance and downtime; report to management; and plan for future replacement and expansion."),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("1. What is biomedical engineering? What does the biomedical engineer do in a hospital? (2+5)", 7,
     [("Definition: application of engineering principles and design to medicine and biology for health care - diagnostic, therapeutic and rehabilitation equipment", 2),
      ("Hospital work (any 5): equipment planning and specifications, procurement support, installation/ commissioning, preventive and corrective maintenance, calibration and electrical safety testing, user training, inventory/ asset management, technology assessment, decommissioning, safety and risk management", 5)],
     "Biomedical engineering is the application of engineering principles and design concepts to medicine and biology for health care - developing, managing and maintaining diagnostic, therapeutic, monitoring and rehabilitation equipment and systems. In a hospital the biomedical engineer: plans equipment needs and writes technical specifications; helps with procurement and tender evaluation; supervises installation, commissioning and acceptance testing; carries out preventive and corrective maintenance; calibrates equipment and tests electrical safety; trains users; keeps the equipment inventory and service records; manages service contracts and spare parts; investigates equipment-related incidents; and advises on replacement and safe disposal."),
    ("2. (i) What are the types of maintenance work that a biomedical engineer carryout? Explain in detail? (ii) List down the tools required for carrying out all types of maintenance? (6+4)", 10,
     [("(i) Types: preventive (planned/ scheduled inspection, cleaning, lubrication, part replacement, calibration, performance and safety tests), corrective (breakdown repair, fault diagnosis, part replacement), predictive/ condition-based; also inspection and calibration, user maintenance", 6),
      ("(ii) Tools: screwdriver set, spanners, pliers, cutters, Allen keys, soldering station, digital multimeter, oscilloscope, electrical safety analyser, patient simulators (ECG/ SpO2/ NIBP), defibrillator and ESU analysers, infusion pump analyser, gas flow analyser, pressure meter, thermometer, tachometer, cleaning materials, laptop with service software", 4)],
     "(i) Preventive maintenance is planned, scheduled maintenance done before failure according to the manufacturer's recommendations: inspection, cleaning, lubrication, replacing worn parts (filters, batteries, seals), calibration and performance and electrical safety testing; it reduces breakdowns and extends equipment life. Corrective maintenance is repair after a fault or breakdown: receiving the complaint, diagnosing the fault, replacing or repairing the part, testing and returning the equipment to service with records. Predictive (condition-based) maintenance monitors the condition of equipment (e.g. X-ray tube use, battery health, error logs) to act before failure. User (first-line) maintenance such as daily cleaning and checks is done by staff after training. (ii) Tools: screwdriver set, spanners, pliers, wire cutters and Allen keys; soldering station; digital multimeter and oscilloscope; electrical safety analyser; patient simulators (ECG, SpO2, NIBP); defibrillator and electrosurgical unit analysers; infusion pump analyser; gas flow and pressure analyser for ventilators and anaesthesia machines; thermometer and tachometer; anti-static mat; cleaning materials; laptop with service software."),
    ("3. What is medical equipment life cycle? Explain in detail with a diagram?", 15,
     [("Definition: all stages of a medical device from planning to disposal, managed to give safe, cost-effective service", 3),
      ("Diagram: cycle of stages (drawn)", 3),
      ("Stages explained: needs assessment and planning, budgeting, technology assessment/ specification, procurement, delivery and installation/ commissioning/ acceptance, training, operation/ use, maintenance and repair, monitoring/ evaluation, decommissioning and disposal, then replacement (back to planning)", 9)],
     "The medical equipment life cycle is the series of stages that a medical device passes through from the time a need is identified until it is removed from service and replaced; managing every stage gives safe, available and cost-effective equipment. Diagram (drawn as a circle): planning and needs assessment → technology assessment and specification → budgeting and procurement → delivery, installation and commissioning (acceptance testing) → training of users → operation and use → maintenance (preventive and corrective) and monitoring → decommissioning and disposal → replacement (back to planning). Stages: (1) planning and needs assessment - identify the clinical need, workload and existing equipment; (2) technology assessment and specification - choose suitable technology and write vendor-neutral specifications; (3) budgeting and procurement - include running costs, consumables, spares and service contracts, tender and evaluation; (4) delivery, installation and commissioning - pre-installation, inventory entry and acceptance tests; (5) training - users and technicians; (6) operation - safe daily use following SOPs; (7) maintenance - preventive and corrective maintenance, calibration and safety testing, with records; (8) monitoring and evaluation of performance, downtime and cost; (9) decommissioning and disposal - when the equipment is obsolete, unsafe or too costly to repair, it is removed safely and environmentally soundly, and the replacement is planned."),
    ("4. What is an inventory? Why is it important to keep an inventory of medical equipment? What should be included in an inventory of medical equipment? (1+2+5)", 8,
     [("Inventory: complete, up-to-date record (list) of all medical equipment owned/ used by the facility", 1),
      ("Importance: know what equipment exists, where and its condition; plan maintenance, budget, replacement and procurement; track warranty/ contracts; recalls and safety alerts; accountability and audits", 2),
      ("Contents (any 10, 0.5 each): asset ID, name/ type, manufacturer, model, serial number, location/ department, supplier/ service agent, purchase date and cost, installation date, warranty/ contract, condition/ status, maintenance and calibration history, accessories, expected life/ replacement date", 5)],
     "An inventory is a complete, up-to-date record of all the medical equipment owned or used by a health facility. It is important because it shows what equipment the hospital has, where it is and its working condition; it is the basis for planning preventive maintenance, budgeting, spare parts and replacement; it helps track warranties and service contracts; it allows quick action on manufacturer recalls and safety alerts; and it supports accountability and audits. It should include: a unique asset/ ID number; equipment name and type; manufacturer; model; serial number; location and department; supplier and local service agent; date of purchase and cost; installation/ commissioning date; warranty and service contract details; current status (working, under repair, condemned); maintenance and calibration history; accessories; and expected life and planned replacement date."),
    ("5. What type of energy is produced by each of the medical equipment listed below? (i) Defibrillator (ii) Ventilator (iii) X-ray apparatus (iv) Ultrasound machine (v) Infant Incubator (5×2)", 10,
     [("(i) Defibrillator: electrical energy (stored in a capacitor, delivered as a shock, measured in joules)", 2), ("(ii) Ventilator: mechanical (pneumatic) energy - pressurised gas flow", 2),
      ("(iii) X-ray apparatus: electromagnetic (ionising) radiation energy; most of the electron energy becomes heat at the anode", 2), ("(iv) Ultrasound machine: mechanical (acoustic) energy - high-frequency sound waves", 2),
      ("(v) Infant incubator: thermal (heat) energy", 2)],
     "(i) Defibrillator - electrical energy: a capacitor stores energy (e.g. 150-360 J) and delivers it as a high-energy electric shock to the heart. (ii) Ventilator - mechanical (pneumatic) energy: pressurised gas flow that inflates the lungs. (iii) X-ray apparatus - electromagnetic energy as ionising X-ray radiation; about 99% of the electron beam's energy becomes heat at the anode. (iv) Ultrasound machine - mechanical (acoustic) energy: high-frequency sound waves produced by a piezoelectric transducer. (v) Infant incubator - thermal (heat) energy that keeps the baby warm (with humidity control)."),
])
PATTERN = STANDARD
