"""ME Technical Paper III (Subject Specialisation Paper), Biomedical Engineering, BCSE 2019 - real paper (PDF sent by the founder; exam held 13 Oct 2019).
Standard pattern, same as the 2024 paper (the latest Biomedical Engineering paper), so it is ADDED to the pattern. The 2019 paper
already has the latest layout (30 MCQ x 1, four short answers x 5, two 50-mark cases): no re-layout of Part II was needed.
No figures in the paper; students draw the diagrams (waveform, Einthoven triangle, nebuliser, X-ray block diagram) and upload photos.
Repeats (already in the bank; recorded as 2019 appearances, NOT loaded and not replaced): MCQ 25 (instrument to measure blood
flow in the skin), MCQ 27 (method based on absorption of radiation = spectrophotometry/ absorption spectroscopy), MCQ 29 (heat by
high-frequency energy = diathermy), Case I Q9 (why electrode paste is used in ECG = live MCQ on electrode paste/ gel). Part I
therefore has 27 MCQs here, not padded.
Re-marked to keep Case I at 50 marks without the repeat: Case I Q1 (ECG waveform and table) 12 -> 14 marks (diagram 4,
wave explanation 4, table 6); Case I Q2, 3, 5, 6, 7, 8, 10, 11 (eight 2-mark items) are grouped into one question as parts
(i)-(viii), 16 marks (as printed: 2 each); Case I Q4 (Einthoven triangle) 20 marks as printed. Case II as printed (5+10+10+20+5).
Replaced by new MCQs (marked new): 1 (position of the bacterial filter in an anaesthesia machine - depends on the machine),
2 (type of membrane in a dialyser - options overlap: hollow fibre/ layered/ semipermeable), 4 (ECG frequency range - none of
the options is the usual 0.05-100 Hz), 5 (EtCO2 change time in apnoea - no standard figure), 6 (what the sinus node controls -
beat/ rhythm/ impulse overlap), 8 (time for microhaematocrit centrifuging - 3 or 5 min both used), 9 (ventricular fibrillation
current - '0.1 mA' vs '100 mA' misprint, no clear single option), 11 (first dental chair - the paper says 1970; the chair was made
in 1790), 20 (intravascular oximetry - fibre optics and LEDs both used), 28 (glomerular capillary pressure - textbook values
differ and all options are 70-90 mmHg), 30 (screwdriver 'force and turn' ratio - not a technical standard).
Fixes: none needed beyond punctuation. MCQs 3 (polarisation voltage causes drift noise - the other options are not terms),
10 (ethylene oxide: sterilisation), 15 (dialysis clearance is driven by the concentration gradient) kept.
Flagged for an expert: short answer 1 (the 'three types of measurement of living body information' - the setter's source
classification is not known; the key accepts any valid classification); the normal ECG wave durations and amplitudes (textbook
values differ slightly); the lead colour codes (AHA and IEC both given).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Biomedical Engineering): BCSE 2019, batch 1"
GROUP_TAG = "biomed2019"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "biomedical-engineering"
ADDS_TO_PAPER = True  # 2024 is the latest Biomedical Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Biomedical Engineering"

MCQ = r"""[
{
"n": 1,
"stem": "Where is bacterial filter located in an anesthesia machine?",
"opts": [
"Inspiratory side",
"Expiratory side",
"In between inspiratory and expiratory side",
"None of the above."
]
},
{
"n": 2,
"stem": "What is the type membrane used in dialyzer of dialysis machine?",
"opts": [
"Fiber optic membrane",
"Hollow fiber and layered membrane",
"Hollow fiber or layered membrane",
"Semipermeable membrane"
]
},
{
"n": 3,
"stem": "The polarization voltage causes ________________.",
"opts": [
"drift noise",
"alternative noise",
"polarized noise",
"amplified noise"
]
},
{
"n": 4,
"stem": "ECG waveform is recorded at ________________ frequency.",
"opts": [
"0.5 – 30 Hz",
"0.05 – 200 Hz",
"5 – 1000 Hz",
"None of the above."
]
},
{
"n": 5,
"stem": "When the patient is in apnea, how much time does it take for EtCO2 reading to change?",
"opts": [
"1 min early",
"2 min early",
"3 min early",
"4 min early"
]
},
{
"n": 6,
"stem": "The sinus node basically controls the ____________ of the heart.",
"opts": [
"beat",
"rhythm",
"function",
"impulse"
]
},
{
"n": 7,
"stem": "While autoclaving the curve showing the bacterial count of survivals at each processing (heat) time is known as the _______________________.",
"opts": [
"mean sterilization curve",
"zero survival curve",
"bacterial survival curve",
"microbial sterilization curve"
]
},
{
"n": 8,
"stem": "The packed cell volume (PCV) can be determined by centrifuging heparinized blood in a capillary tube (also known as a microhematocrit tube) at 10,000 RPM for __________.",
"opts": [
"1 min",
"3 min",
"5 min",
"10 min"
]
},
{
"n": 9,
"stem": "Ventricular fibrillation occurs if ___________ current pass directly through heart of a person",
"opts": [
"0.1 mA",
"0.01 mA",
"1.0 mA",
"100Ma"
]
},
{
"n": 10,
"stem": "Ethylene oxide in hospital is used for",
"opts": [
"respiratory therapy.",
"disinfection.",
"sterilization.",
"endoscopic surgery."
]
},
{
"n": 11,
"stem": "In 1970, the first dental chair was made by __________________, modifying a Windsor writing chair in America.",
"opts": [
"Jose Philip",
"Philip lewis",
"John flagg",
"Josiah Flagg"
]
},
{
"n": 12,
"stem": "Tricuspid valve is also called _______________________.",
"opts": [
"left atrio-ventricular valve",
"pulmonary valve",
"cardiac valve",
"right atrio-ventricular valve"
]
},
{
"n": 13,
"stem": "The basic functional unit of nervous system is _______________.",
"opts": [
"nerves",
"axon",
"neuron",
"dendrite"
]
},
{
"n": 14,
"stem": "In which of the following optic fiber sensor, the fiber is simply used to carry to and from an external optical device where the sensing takes place?",
"opts": [
"Extrinsic fiber optic sensor.",
"Energized fiber optic sensor.",
"All fibers are used to simply carry light to and from external optical devices.",
"Intrinsic fiber optic sensor."
]
},
{
"n": 15,
"stem": "The removal of waste products during dialysis is",
"opts": [
"inversely proportional to the concentration gradient across the membrane.",
"proportional to the concentration gradient across the membrane.",
"proportional to the flow rate across the membrane.",
"inversely proportional to the flow rate across the membrane."
]
},
{
"n": 16,
"stem": "What is used to convert movement of transducer due to an increase of tension in uterus into an electric signal?",
"opts": [
"AC amplifier",
"Strain gauge",
"Synchronous detector",
"Piezoelectric crystal"
]
},
{
"n": 17,
"stem": "What is the PH of Arterial blood?",
"opts": [
"7.25",
"7.30",
"7.35",
"7.40"
]
},
{
"n": 18,
"stem": "Potentiometer works on which of the following principle?",
"opts": [
"variable resistance",
"variable inductance",
"variable capacitance",
"variable electromagnet"
]
},
{
"n": 19,
"stem": "Neutrophils are concerned with ___________ and lymphocytes are concerned with ___________.",
"opts": [
"ingestion of bacteria; immunological responses",
"production of bacteria; electrical responses",
"electrical responses; production of bacteria",
"immunological responses; ingestion of bacteria"
]
},
{
"n": 20,
"stem": "What is used in modern instrument for intravascular oximetry?",
"opts": [
"photodiode",
"red and infrared LED’s",
"optical fiber",
"phototransistor"
]
},
{
"n": 21,
"stem": "How much blood is present in an average adult?",
"opts": [
"10 - 12 L",
"2 - 3 L",
"5 - 6 L",
"20 - 25 L"
]
},
{
"n": 22,
"stem": "Where are potentials picked up by patient electrodes taken to?",
"opts": [
"Lead Selector switch",
"Preamp",
"Power Amplifier",
"Instrumentational Amplifier"
]
},
{
"n": 23,
"stem": "What is used as a photodetector in pulse oximetry?",
"opts": [
"Phototransistor",
"Solar cell",
"Photodiode",
"Photographic plates"
]
},
{
"n": 24,
"stem": "Speech audiometry normally allows measurements to be made within the frequency range of_______________.",
"opts": [
"300 - 3000 Hz",
"30 - 300 Hz",
"300 - 3000 KHz",
"3 - 30K Hz"
]
},
{
"n": 25,
"stem": "Which of the following instrument is used to measure blood flow in the skin?",
"opts": [
"NMR Blood Flowmeter",
"Ultrasonic Blood Flowmeter",
"Electromagnetic Blood Flowmeter",
"Laser Doppler Blood Flowmeter"
]
},
{
"n": 26,
"stem": "From the options given below, select the one that best describes: Transcutaneous.",
"opts": [
"passing to the heart.",
"passing to the bones.",
"passing to the skin.",
"passing to the lungs."
]
},
{
"n": 27,
"stem": "____________________ method is based on the absorption of electromagnetic radiation in the visible, ultraviolet and infrared ranges.",
"opts": [
"Cardiotocography",
"Ultrasonic therapy",
"Spectrophotometry",
"Diathermy"
]
},
{
"n": 28,
"stem": "The blood pressure within the glomerular capillaries is ___________ of mercury.",
"opts": [
"80 mmHg",
"70 - 80 mmHg",
"90 mmHg",
"70 - 90 mmHg"
]
},
{
"n": 29,
"stem": "Device used for producing heat stimulus by application of high frequency energy is",
"opts": [
"respirometry.",
"diathermy machine.",
"laser machine.",
"coagulation analyser."
]
},
{
"n": 30,
"stem": "What is the proper way to use screwdriver while using on screws?",
"opts": [
"40% turn, 60% force",
"20% turn, 80% force",
"80% turn, 20% force",
"50% turn, 50% force"
]
}
]"""

KEY = {
    3: ("a", "Electrode polarisation (half-cell) voltage changes slowly and appears as baseline drift."),
    7: ("c", "The bacterial survival curve plots the number of surviving organisms against heating time."),
    10: ("c", "Ethylene oxide gas is used as a low-temperature chemical sterilant for heat-sensitive items."),
    12: ("d", "The tricuspid valve lies between the right atrium and right ventricle (right atrio-ventricular valve)."),
    13: ("c", "The neuron is the basic functional unit of the nervous system."),
    14: ("a", "In an extrinsic fibre-optic sensor the fibre only carries light to and from the sensing region outside it."),
    15: ("b", "Solute removal across the dialyser membrane by diffusion is proportional to the concentration gradient."),
    16: ("b", "A strain gauge (in a tocodynamometer) converts the movement from uterine tension into an electrical signal."),
    17: ("d", "Arterial blood pH is 7.35-7.45, about 7.40."),
    18: ("a", "A potentiometer is a variable resistor: its output changes with the wiper position."),
    19: ("a", "Neutrophils ingest bacteria (phagocytosis); lymphocytes carry out immune responses."),
    21: ("c", "An average adult has about 5-6 litres of blood."),
    22: ("a", "Signals from the patient electrodes pass to the lead selector switch, then the preamplifier."),
    23: ("c", "Pulse oximeters use a photodiode as the light detector."),
    24: ("a", "Speech audiometry uses the speech frequency range of about 300-3000 Hz."),
    26: ("c", "Transcutaneous means through the skin."),
}
T = TOPIC
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "The sinoatrial (SA) node, the natural pacemaker of the heart, is located in the wall of the", ["right atrium", "left ventricle", "left atrium", "right ventricle"], "a",
            "The SA node lies in the upper wall of the right atrium."),
    new_mcq(2, T, "Which blood vessel carries deoxygenated blood from the heart to the lungs?", ["Pulmonary artery", "Pulmonary vein", "Aorta", "Vena cava"], "a",
            "The pulmonary artery takes deoxygenated blood from the right ventricle to the lungs."),
    new_mcq(3, T, "In a normal ECG the P wave represents", ["atrial depolarisation", "ventricular depolarisation", "ventricular repolarisation", "atrial repolarisation only"], "a",
            "The P wave is the depolarisation of the atria; QRS is ventricular depolarisation and the T wave is ventricular repolarisation."),
    new_mcq(4, T, "In an X-ray tube the electrons are emitted by the", ["heated filament (cathode)", "target (anode)", "glass envelope", "collimator"], "a",
            "The heated cathode filament emits electrons by thermionic emission; they strike the anode target."),
    new_mcq(5, T, "A standard steam autoclave cycle for wrapped instruments operates at about", ["121 °C and 15 psi for 15-30 minutes", "60 °C and 1 psi for 5 minutes", "80 °C and 5 psi for 2 minutes", "200 °C and 50 psi for 1 minute"], "a",
            "Gravity-displacement steam sterilisation is normally 121 °C at about 15 psi (103 kPa) for 15-30 min."),
    new_mcq(6, T, "The normal blood pressure of a healthy adult is about", ["120/80 mmHg", "200/120 mmHg", "80/40 mmHg", "60/20 mmHg"], "a",
            "120 mmHg systolic and 80 mmHg diastolic is taken as normal."),
    new_mcq(7, T, "The normal oxygen saturation (SpO2) of a healthy person breathing room air is", ["95-100%", "70-75%", "50-60%", "100-120%"], "a",
            "Healthy people have SpO2 of about 95-100%."),
    new_mcq(8, T, "A thermistor is a resistor whose resistance changes mainly with", ["temperature", "light", "pressure only", "magnetic field"], "a",
            "A thermistor is a temperature-sensitive resistor (NTC types decrease in resistance as temperature rises)."),
    new_mcq(9, T, "The normal respiratory rate of a resting adult is about", ["12-20 breaths per minute", "40-60 breaths per minute", "2-5 breaths per minute", "80-100 breaths per minute"], "a",
            "A resting adult breathes about 12-20 times a minute."),
    new_mcq(10, T, "Which of the following imaging methods does NOT use ionising radiation?", ["X-ray radiography", "Computed tomography", "Magnetic resonance imaging", "PET scanning"], "c",
            "MRI uses a strong magnetic field and radio waves; X-ray, CT and PET use ionising radiation."),
    new_mcq(11, T, "The normal resting heart rate of an adult is about", ["60-100 beats per minute", "20-30 beats per minute", "120-160 beats per minute", "200-220 beats per minute"], "a",
            "The normal adult resting heart rate is 60-100 beats per minute."),
]
Q += [
    saq(1, T, "Explain three types of measurement of living body information. Name two devices used to measure the electrical impulses of the human body. (3+2 marks)",
        [("Three types of measurement explained, 1 mark each (e.g. bioelectric signals; physical/ mechanical quantities such as pressure, flow, volume, temperature, sound; chemical/ biochemical quantities such as blood gases, pH, glucose, electrolytes - or an equivalent valid classification such as invasive, minimally invasive and non-invasive)", 3),
         ("Two devices for the electrical impulses of the body, 1 mark each (ECG - heart; EEG - brain; EMG - muscles; also ERG/ EOG)", 2)],
        """Measurements of the living body can be grouped by what is measured:
1. Bioelectric (biopotential) measurements - the electrical activity of the heart, brain, muscles and nerves, picked up by surface or needle electrodes (ECG, EEG, EMG).
2. Physical (mechanical, thermal, acoustic) measurements - blood pressure, blood flow, respiratory volumes, body temperature, heart and breath sounds, using transducers such as strain gauges, thermistors and microphones.
3. Chemical and biochemical measurements - concentration of blood gases (O2, CO2), pH, glucose, electrolytes and enzymes, using electrodes, biosensors, photometers and analysers.
(Measurements can also be described as invasive, minimally invasive or non-invasive according to how the body is entered.)
Devices that measure the electrical impulses of the body: the electrocardiograph (ECG) for the heart and the electroencephalograph (EEG) for the brain; also the electromyograph (EMG) for muscles."""),
    saq(2, T, "What are the two types of nebulizer? Explain with a diagram the working principle of an ultrasound nebulizer. (1+4 marks)",
        [("Two types: jet (pneumatic/ compressor) nebulizer and ultrasonic nebulizer (a mesh nebulizer is also acceptable)", 1),
         ("Working principle of the ultrasonic nebulizer: piezoelectric crystal driven at high frequency (about 1-3 MHz) by an oscillator, vibration transmitted through the water couplant to the medication cup, cavitation/ fountain breaks the liquid into a fine mist (1-5 micrometre droplets), a fan/ airflow carries the aerosol to the mask or mouthpiece", 3),
         ("Neat labelled diagram: power supply and oscillator, piezoelectric transducer, couplant water, medication chamber, fan/ air inlet, aerosol outlet to patient", 1)],
        """Two types of nebulizer: (1) the jet (pneumatic) nebulizer, which uses compressed air or oxygen forced through a narrow nozzle to break the liquid into a mist; (2) the ultrasonic nebulizer.
Working principle of the ultrasonic nebulizer: an electronic oscillator drives a piezoelectric crystal (transducer) at a high frequency, typically 1-3 MHz. The crystal vibrates and sends ultrasonic waves through a water couplant in the chamber to the medication cup above it. The vibrations form standing waves and a small fountain of liquid at the surface; at the peak the liquid breaks into droplets of about 1-5 micrometres (cavitation and capillary waves). A small fan or the patient's inhalation carries the fine mist along tubing to the mask or mouthpiece, so that the medicine reaches the lower airways. No compressed gas is needed and the unit is quiet.
Diagram: a box with the power supply and oscillator at the bottom, the piezoelectric crystal in the water chamber, the medication cup floating on or above it, the fan and air inlet, and the outlet tube to the patient - all labelled.""", issues=DRAW),
    saq(3, T, """Name the kind of energy that each of the following devices produces. Answer all parts.
a) Defibrillator (1 mark)
b) Infant incubator (1 mark)
c) Ultrasound machine (1 mark)
d) X-ray apparatus (1 mark)
e) Lung ventilator (1 mark)""",
        [("a) Defibrillator: electrical energy (a controlled electric shock, in joules, from a charged capacitor)", 1),
         ("b) Infant incubator: heat (thermal) energy", 1),
         ("c) Ultrasound machine: ultrasonic (mechanical sound wave) energy", 1),
         ("d) X-ray apparatus: electromagnetic radiation (ionising X-rays)", 1),
         ("e) Lung ventilator: mechanical (pneumatic) energy - pressure and flow of gas", 1)],
        """a) Defibrillator - electrical energy: the energy stored in a capacitor is delivered through paddles as a brief electric shock (up to about 360 J).
b) Infant incubator - heat (thermal) energy from a heater, with fan circulation, to keep the baby warm.
c) Ultrasound machine - ultrasonic energy: high-frequency (MHz) mechanical sound waves from a piezoelectric transducer.
d) X-ray apparatus - electromagnetic (ionising radiation) energy, X-rays produced when fast electrons hit the anode target.
e) Lung ventilator - mechanical (pneumatic) energy: it moves gas into the lungs by pressure and flow."""),
    saq(4, T, "Name the types of ECG recordings. How do you correct drift noise in an ECG machine? (2+3 marks)",
        [("Types of ECG recording (any valid, e.g. resting 12-lead ECG, ambulatory (Holter) ECG, exercise (stress) ECG, event recorder/ telemetry, rhythm strip, signal-averaged ECG)", 2),
         ("Causes of drift: electrode polarisation/ half-cell potential, poor skin contact, breathing and body movement, temperature", 1),
         ("Correction: skin preparation and good Ag/AgCl electrodes with gel, secure leads and a still patient, AC coupling/ high-pass filter (about 0.05-0.5 Hz) or digital baseline restoration, adequate warm-up", 2)],
        """Types of ECG recording: the resting 12-lead ECG; ambulatory (Holter) monitoring over 24-48 hours; exercise (stress) ECG on a treadmill or bicycle; event recorders and telemetry; a long rhythm strip; also signal-averaged ECG.
Drift noise (baseline wander) is a slow change in the ECG baseline. It is caused by electrode polarisation (the half-cell potential changing with time), poor skin-electrode contact, sweating, breathing and body movement, and temperature changes.
Correction: prepare the skin (clean, dry, light abrasion) and use good Ag/AgCl electrodes with fresh gel, all of the same type; fix the electrodes and cables firmly and keep the patient relaxed and still; use the machine's high-pass filter or AC coupling (cut-off about 0.05-0.5 Hz) to remove the slow component without distorting the ST segment; use digital baseline-restoration filters, and let the amplifier settle after the electrodes are connected."""),
]
C1 = """Case I
The ECG machine in Damphu hospital keeps breaking down. You as a biomedical engineer are assigned to investigate the cause of the problem and help the clinical staff in properly using the machine. Upon inspecting, you found that the main cause of frequent breakdown is due to mishandling by clinical staff. Train the biomedical technicians to reduce breakdown of the ECG machine and train both clinicians and BMED staff on proper handling of the machine."""
C2 = """Case II
You have been assigned to one of the district hospitals for setting up an x-ray unit at the hospital. The management has requested you to support the various activities pertaining to setting up the x-ray machine and your technical advice is critical in successfully completing the work. The hospital has asked you to work with doctors, technicians and the management and provide your inputs wherever necessary."""
Q += case("biomed2019", 1, T, C1, issues=DRAW + ["Paper's Q9 (why electrode paste is used) repeats a live question and is not loaded; Q1 re-marked to 14 and Q2, 3, 5, 6, 7, 8, 10, 11 grouped."], items=[
    ("Question 1. Explain the normal ECG waveform with a diagram. Tabulate the frequency range, duration and amplitude of a normal ECG bioelectric signal.", 14,
     [("Labelled diagram of one cardiac cycle: P, Q, R, S, T (and U) waves, PR, QRS, ST, QT intervals, baseline", 4),
      ("Explanation of each wave: P atrial depolarisation, QRS ventricular depolarisation (atrial repolarisation hidden), T ventricular repolarisation", 4),
      ("Table with typical values: frequency range about 0.05-100 Hz (heart rate 60-100 per min); P 0.08-0.11 s, about 0.25 mV; PR interval 0.12-0.20 s; QRS 0.06-0.10 s, about 1 mV (up to 1.5 mV); T about 0.16 s, 0.1-0.5 mV; QT 0.35-0.44 s", 6)],
     """Diagram: one cardiac cycle drawn on a time axis (1 mm = 0.04 s, 1 mV = 10 mm) with the isoelectric baseline and the waves P, Q, R, S, T and (sometimes) U labelled, and the PR interval, QRS complex, ST segment and QT interval marked.
Explanation: the P wave is the depolarisation (activation) of the atria; the QRS complex is the depolarisation of the ventricles (atrial repolarisation is hidden in it); the ST segment is the plateau when the ventricles are fully depolarised; the T wave is ventricular repolarisation; the U wave (not always seen) follows repolarisation of the Purkinje fibres.
Typical values of a normal ECG:
- Frequency content of the signal: about 0.05-100 Hz (diagnostic quality); heart rate 60-100 beats per minute.
- P wave: duration 0.08-0.11 s, amplitude up to about 0.25 mV.
- PR interval: 0.12-0.20 s.
- QRS complex: duration 0.06-0.10 s, amplitude about 1 mV (R wave about 1-1.5 mV).
- ST segment: about 0.08-0.12 s, on the baseline.
- T wave: duration about 0.16 s, amplitude about 0.1-0.5 mV.
- QT interval: about 0.35-0.44 s.
(Textbook values differ slightly.)"""),
    ("Question 4. How is the Einthoven triangle used in ECG measurement? Explain with a diagram.", 20,
     [("Definition: imaginary equilateral triangle with the heart at its centre; vertices at the right arm (RA), left arm (LA) and left leg (LL); the body acts as a volume conductor", 5),
      ("Bipolar limb leads: Lead I (RA to LA), Lead II (RA to LL), Lead III (LA to LL), with polarity (positive at LA, LL, LL); right leg is the reference/ ground", 6),
      ("Einthoven's law: Lead II = Lead I + Lead III (algebraic sum); use: electrodes placed on the limbs at the vertices, the heart's electrical vector is projected on the three sides, so the cardiac axis can be found and the three views give a check", 5),
      ("Neat labelled diagram of the triangle with the electrodes, leads, polarities and the heart vector", 4)],
     """The Einthoven triangle is an imaginary equilateral triangle formed by the lines joining the three standard limb electrode positions: the right arm (RA), the left arm (LA) and the left leg (LL). The heart is assumed to be at the centre, and the body is a volume conductor, so the electrical activity of the heart appears as a potential difference between these points.
Use in ECG measurement: the three sides of the triangle are the three standard bipolar limb leads. Lead I measures the potential difference between the left arm (positive) and the right arm (negative); Lead II between the left leg (positive) and the right arm (negative); Lead III between the left leg (positive) and the left arm (negative). The right leg electrode is the reference (ground) electrode and is used with the right-leg driven circuit to reduce noise. The electrical activity of the heart is a vector; each lead records the projection of this vector on one side of the triangle, so the three leads give three views of the same activity and allow the electrical axis of the heart to be calculated.
Einthoven's law: at any instant Lead II = Lead I + Lead III (the potentials follow Kirchhoff's law, if the polarities are as above). It is used as a check that the leads are connected correctly and to derive one lead from the other two. Augmented limb leads (aVR, aVL, aVF) use the same electrodes with a resistor network.
Diagram: draw an equilateral triangle with RA at the upper left, LA at the upper right and LL at the bottom; label the sides Lead I, II, III with + and - signs, put the heart (and its vector) in the middle and mark the RL reference electrode."""),
    ("Question 2, 3, 5, 6, 7, 8, 10 and 11 (answer all parts). (i) List the important parts of an ECG recorder (2 marks). (ii) What are the different types of ECG lead configurations? (2 marks) (iii) What are the various sounds produced by the heart? (2 marks) (iv) Name the parts of the heart conduction system. (2 marks) (v) What is the colour coding of ECG leads? (2 marks) (vi) Mention four types of leakage current of an ECG machine. (2 marks) (vii) What are the different types of surface electrodes? (2 marks) (viii) What are the requirements of a physiological signal amplifier or biomedical pre-amplifier used in an ECG machine? (2 marks)", 16,
     [("(i) Electrodes/ lead wires (patient cable), lead selector, calibration signal, pre-amplifier, main/ driver amplifier with filters, recorder/ writing system (thermal printer or display), paper drive, power supply (isolation), controls", 2),
      ("(ii) Bipolar limb leads I, II, III; unipolar augmented limb leads aVR, aVL, aVF; unipolar chest (precordial) leads V1-V6 (12-lead ECG)", 2),
      ("(iii) First heart sound S1 ('lub', closure of mitral and tricuspid valves); second S2 ('dub', closure of aortic and pulmonary valves); third S3 (rapid ventricular filling) and fourth S4 (atrial contraction); murmurs", 2),
      ("(iv) SA node, internodal pathways, AV node, bundle of His, right and left bundle branches, Purkinje fibres", 2),
      ("(v) AHA: RA white, LA black, RL green, LL red, chest brown; IEC: RA red, LA yellow, LL green, RL black, chest white (C1-C6 coloured)", 2),
      ("(vi) Earth leakage, enclosure (touch) leakage, patient leakage, patient auxiliary leakage current", 2),
      ("(vii) Metal plate (limb) electrodes, suction (chest) electrodes, disposable adhesive pre-gelled Ag/AgCl electrodes, floating electrodes, flexible/ carbon electrodes", 2),
      ("(viii) High input impedance, high CMRR (above 80-100 dB), high gain (about 1000), low noise and drift, suitable bandwidth (0.05-100 Hz), patient protection (isolation, low leakage, defibrillator protection)", 2)],
     """(i) Parts of an ECG recorder: patient electrodes and lead wires (patient cable); lead selector switch; calibration signal (1 mV); pre-amplifier (differential input stage with protection); main (driver) amplifier with filters; the recording system - thermal writer/ printer or display; paper drive; power supply with isolation; control keys.
(ii) Lead configurations: bipolar standard limb leads (I, II, III); unipolar augmented limb leads (aVR, aVL, aVF); unipolar chest (precordial) leads V1-V6; together the 12-lead ECG.
(iii) Heart sounds: S1 ('lub') from closure of the mitral and tricuspid valves; S2 ('dub') from closure of the aortic and pulmonary valves; S3 from rapid ventricular filling (normal in the young) and S4 from atrial contraction (usually abnormal); murmurs from turbulent flow.
(iv) Conduction system: sinoatrial (SA) node, internodal pathways, atrioventricular (AV) node, bundle of His, right and left bundle branches, and Purkinje fibres.
(v) Colour coding (AHA): right arm white, left arm black, right leg green, left leg red, chest leads brown. (IEC: right arm red, left arm yellow, left leg green, right leg black, chest leads white or coloured.)
(vi) Leakage currents (IEC 60601): earth leakage current, enclosure (touch) leakage current, patient leakage current and patient auxiliary leakage current.
(vii) Surface electrodes: metal plate (limb) electrodes, suction-cup chest electrodes, disposable adhesive Ag/AgCl pre-gelled electrodes, floating electrodes, and flexible (carbon-rubber) electrodes.
(viii) Pre-amplifier requirements: very high input impedance (megohms) to avoid loading the source; high common-mode rejection ratio (above about 80-100 dB) to reject mains interference; high gain (about 1000) and low noise and drift; a bandwidth of about 0.05-100 Hz; electrical safety (isolation, low leakage current) and protection from defibrillation pulses."""),
])
Q += case("biomed2019", 2, T, C2, issues=DRAW, items=[
    ("Question 1. (i) What is radiology? (3 marks) (ii) What is the medical term used for X-ray imaging after injection of contrast into the bile ducts? (2 marks)", 5,
     [("(i) Radiology: the branch of medicine that uses imaging (X-ray, CT, MRI, ultrasound, nuclear medicine) to diagnose and treat disease; radiologists/ radiographers", 3),
      ("(ii) Cholangiography (e.g. operative, T-tube, percutaneous transhepatic or ERCP cholangiography)", 2)],
     """(i) Radiology is the branch of medicine that uses medical imaging - X-rays (radiography, fluoroscopy, CT), ultrasound, MRI and nuclear medicine - to diagnose disease and guide treatment (interventional radiology). It is carried out by radiologists, radiographers and technologists with the support of biomedical engineers who maintain the equipment.
(ii) X-ray imaging after the injection of contrast medium into the bile ducts is called cholangiography (for example operative or T-tube cholangiography, percutaneous transhepatic cholangiography, or ERCP)."""),
    ("Question 2. Explain in detail the step-by-step procedure for installing the X-ray machine at the hospital and your role in doing so.", 10,
     [("Site planning: room size, shielding (lead-lined walls/ door/ window or barium plaster), layout of the X-ray room, control area and dark room/ processing, warning signs; regulator approval", 2),
      ("Services: dedicated power supply with stabiliser/ proper cable size, earthing (low resistance), lighting, air conditioning/ ventilation", 2),
      ("Receiving and installation: check against the packing list, unpack and inspect, assemble the tube stand, table, tube, generator and console, cabling and connections, safety interlocks", 2),
      ("Testing and calibration: kVp, mA, timer accuracy, beam alignment and collimation, half-value layer, radiation leakage; radiation survey; acceptance tests with the supplier; trial exposures", 2),
      ("My role: prepare specifications and site requirements, coordinate with architect/ electrician/ supplier, supervise, document, train users and give radiation safety advice, handover and maintenance plan", 2)],
     """Steps: 1. Site planning - agree the room with the radiologist, management and engineers: room large enough for the unit (usually at least about 4 m x 5 m), shielding of walls, door and observation window with lead or barium plaster (thickness decided by workload), a protected control area, entrance warning light and signs, and approval of the plan by the national radiation protection authority.
2. Services - a dedicated power supply of adequate rating with a voltage stabiliser and proper cables, a good earthing system (low resistance, as required by the manufacturer), lighting, ventilation or air conditioning.
3. Receiving - check the delivered items against the packing list and for transport damage, keep the manuals and warranty documents.
4. Installation - fix the tube stand/ ceiling suspension, table and bucky, mount the tube and collimator, install the generator and control console, connect the high-voltage and control cables, and connect the interlocks and earth.
5. Testing and calibration - power-up checks; test kVp, mA and exposure time accuracy; check beam alignment and collimator, half-value layer and tube leakage; do a radiation survey around the room and check the shielding; trial exposures with phantoms; acceptance testing together with the supplier.
6. Licensing, training and handover - register or licence the machine with the regulator, train the radiographers in operation and radiation protection, issue personal dosimeters, and hand over with a maintenance schedule.
My role: write the technical specification and site requirements, coordinate between the doctors, architect, electrician and supplier, supervise the installation and the tests, record everything, train users and give safety advice, and set up the inventory and maintenance plan."""),
    ("Question 3. Define the following terms used in the radiology department: (i) CT; (ii) digital subtraction angiography; (iii) contrast studies; (iv) brachytherapy; (v) fluoroscopy.", 10,
     [("(i) CT: computed tomography - cross-sectional images made from X-ray transmission measured from many angles and reconstructed by computer", 2),
      ("(ii) DSA: fluoroscopic angiography in which a pre-contrast (mask) image is subtracted from images taken with contrast, leaving only the blood vessels", 2),
      ("(iii) Contrast studies: X-ray examinations using a contrast medium (barium, iodine compounds, air) to outline organs, vessels or cavities", 2),
      ("(iv) Brachytherapy: radiotherapy with a sealed radioactive source placed inside or next to the tumour", 2),
      ("(v) Fluoroscopy: real-time (moving) X-ray imaging on a monitor using an image intensifier or flat panel detector", 2)],
     """(i) CT (computed tomography) - a technique in which a rotating X-ray tube and detectors measure the transmission of X-rays through the body from many angles, and a computer reconstructs cross-sectional (slice) images.
(ii) Digital subtraction angiography - an imaging technique for blood vessels in which a "mask" image taken before the contrast is subtracted digitally from the images taken after injecting contrast, so that bones and soft tissue disappear and only the vessels remain.
(iii) Contrast studies - radiographic examinations in which a contrast medium (barium for the gut, iodine compounds for vessels, kidneys and bile ducts, or air) is given to make organs, vessels or cavities visible.
(iv) Brachytherapy - radiation treatment in which a sealed radioactive source (e.g. iridium-192, caesium-137) is placed inside or close to the tumour, giving a high dose locally and sparing surrounding tissue.
(v) Fluoroscopy - X-ray imaging that shows moving structures in real time on a monitor (using an image intensifier or flat-panel detector), used in barium studies, angiography and surgery."""),
    ("Question 4. Draw a block diagram of an X-ray unit. Explain the essential components of an X-ray unit.", 20,
     [("Block diagram: mains supply, autotransformer/ kVp selector, high-voltage step-up transformer, rectifier, X-ray tube, filament transformer/ mA control, timer/ exposure switch, control console", 6),
      ("Explanation of the tube: cathode filament, focusing cup, rotating or stationary anode (tungsten target), glass/ metal envelope in vacuum, oil-filled housing with cooling, window, filter and collimator", 5),
      ("Explanation of the electrical parts: autotransformer, step-up transformer (40-150 kV), filament transformer, rectifier (full-wave, converts to DC), timer, mA and kV controls, exposure switch and safety interlocks", 5),
      ("Other components: collimator, anti-scatter grid, bucky/ cassette or digital detector, table and tube stand, control panel, protective apron/ screens", 4)],
     """Block diagram (mains to image): mains supply -> autotransformer with kV selector -> high-voltage step-up transformer -> rectifier -> X-ray tube (anode and cathode); a separate filament circuit (filament transformer with mA control) heats the cathode; the timer and exposure switch (hand switch on the control console) switch the high voltage on for the set time; the beam passes through the filter and collimator to the patient, then the grid and the film cassette (bucky) or digital detector.
Components:
1. X-ray tube: a vacuum glass (or metal) tube with a cathode - a tungsten filament in a focusing cup - and an anode with a tungsten target (stationary in small units, rotating in modern ones to spread heat). Electrons boiled off the heated filament are accelerated across the tube by the high voltage and strike the target; less than 1% of the energy becomes X-rays, the rest heat, so the tube is in an oil-filled lead-lined housing with cooling.
2. Autotransformer and kVp control: varies the primary voltage to select the tube voltage (kVp), which sets the penetration (quality) of the X-rays.
3. High-voltage transformer: steps the voltage up to about 40-150 kV; rectifiers (diodes) convert it to DC (full-wave) for the tube.
4. Filament transformer and mA control: sets the filament heating and so the tube current (mA), which sets the quantity of X-rays.
5. Timer and exposure switch: control the exposure time with safety interlocks.
6. Filter and collimator: the filter removes soft X-rays, the collimator (with light localiser) limits the beam size.
7. Grid and bucky: the anti-scatter grid improves contrast; the bucky holds the cassette or detector.
8. Table, tube stand and control console: for positioning and operating; the console is behind a lead screen to protect the operator."""),
    ("Question 5. What is your role as a biomedical engineer after completion of the assigned work?", 5,
     [("Acceptance tests and handover documents (manuals, warranty, test reports)", 1),
      ("Quality assurance and calibration, radiation safety checks", 1),
      ("Preventive and corrective maintenance plan, spare parts, service contract", 1),
      ("Training of users and records (inventory, logbook)", 1),
      ("Monitoring performance/ downtime, dosimetry follow-up and reporting, planning for replacement", 1)],
     """After completion I should: (1) complete the acceptance tests and keep the manuals, test reports and warranty papers; (2) set up quality assurance - regular calibration, performance and radiation-safety checks; (3) make a planned preventive maintenance schedule and arrange spare parts and a service contract; (4) train the radiographers and doctors in correct use and radiation protection and keep records in the inventory and logbook; (5) monitor performance and downtime, attend to breakdowns quickly, and plan for the life-cycle replacement of the machine."""),
])
PATTERN = STANDARD
