"""ME Technical Paper III (Subject Specialisation Paper), Biomedical Engineering, BCSE 2023 - real paper (PDF sent by the founder,
29 Nov 2026). Standard pattern, same as the 2024 paper (the latest Biomedical Engineering paper), so it is ADDED to the pattern.
Block diagrams (Part II 2 and 4, cases) are drawn by students and uploaded as photos.
Replaced by new MCQs (marked new): 1 (respiratory thermal camera: the intended option could not be confirmed), 5 (garbled
stem), 8 (blood flow signal type: more than one defensible), 12 (the instrument - cardiotocograph - is not an option),
14 (blood gas analysers measure pH and often electrolytes too), 18 (diathermy frequency ranges overlap), 23 (CO2 absorbent
soda lime is not correctly named in the options), 26 (infusion and syringe pumps both deliver liquid drugs), 28 (CPAP and
BiPAP both treat sleep apnoea), 30 (Bhutan hospital medical gas system could not be confirmed).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Biomedical Engineering): BCSE 2023, batch 1"
GROUP_TAG = "biomed2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "biomedical-engineering"
ADDS_TO_PAPER = True  # 2024 is the latest Biomedical Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Biomedical Engineering"

MCQ = r"""[
{
"n": 1,
"stem": "____________ camera helps in finding out the physiological change within the respiratory organs",
"opts": [
"invasive infrared",
"Respiratory",
"Digital infrared",
"Vascular infrared"
]
},
{
"n": 2,
"stem": "Korotkoff and oscillometry principle is used in",
"opts": [
"Electroencephalogram",
"Blood pressure monitoring",
"Electromyogram",
"Electrocardiogram"
]
},
{
"n": 3,
"stem": "MRIs employ powerful magnets which produce a strong magnetic field that forces __________ in the body to align with that field.",
"opts": [
"Electron",
"Proton",
"Neutron",
"All of the above"
]
},
{
"n": 4,
"stem": "SCD equipment is used in",
"opts": [
"ICUs",
"Emergency",
"PICU",
"All of the above"
]
},
{
"n": 5,
"stem": "Insynchronous sequential Logic Clock Signal can be",
"opts": [
"Periodic",
"Digital and analog",
"Aperiodic",
"Periodic and Aperiodic"
]
},
{
"n": 6,
"stem": "Tympanomneter is used to diagnose which part of ear",
"opts": [
"Middle ear",
"Inner ear",
"Outer ear",
"Cochlea"
]
},
{
"n": 7,
"stem": "ABR machine is used to diagnose",
"opts": [
"Ear",
"Blood",
"Skin",
"Nose"
]
},
{
"n": 8,
"stem": "Blood flow is the source of ______________ signal?",
"opts": [
"Bio impedance",
"Bio mechanical",
"Bio Electrical",
"Bio magnetic"
]
},
{
"n": 9,
"stem": "Which standard focus on safety of medical Electrical equipment under IEC",
"opts": [
"60601",
"60601-1-1",
"60601-1",
"60601-2"
]
},
{
"n": 10,
"stem": "Based on the method of protection which class has double insulation or reinforced insulation? This medical equipment are without protective earth.",
"opts": [
"II BF",
"IICF",
"I AF",
"II"
]
},
{
"n": 11,
"stem": "In ECG the typical amplitude for QRS in normal Heart rate when recorded in the lead 1 position is",
"opts": [
"1mVs",
"1mV",
"0.1 mVs",
"0.1Mv"
]
},
{
"n": 12,
"stem": "Instrument used to monitor instantaneous foetal heart rate and labor activity is called",
"opts": [
"Cardiotocography",
"Cardiotocogram",
"Cardiogram",
"Fetal monitor"
]
},
{
"n": 13,
"stem": "Spirometer is used to measure",
"opts": [
"Bile concentration",
"Liver capacity",
"Lung capacity",
"Blood content"
]
},
{
"n": 14,
"stem": "Blood gas analyzer is used to measure",
"opts": [
"WBC",
"RBC",
"Electrolyte",
"pH"
]
},
{
"n": 15,
"stem": "which Radiological equipment is particularly used for the diagnostic of breast cancer",
"opts": [
"Digital X-ray",
"Mammography",
"Magnetic resonance Imaging",
"Computer tomography"
]
},
{
"n": 16,
"stem": "____________ is important imaging radio nuclide used to examine the brain, liver, thyroid, kidney and heart in nuclear medicine.",
"opts": [
"Iodine-123",
"Tecnetium- 99m",
"Millicurie",
"Gamma rays"
]
},
{
"n": 17,
"stem": "In ultrasound ________________ imaging mode gives one dimension information.",
"opts": [
"B mode",
"A mode",
"CW mode",
"PW mode"
]
},
{
"n": 18,
"stem": "The frequency of current used in surgical diathermy is in the range of:",
"opts": [
"1-5 MHz",
"1-4 MHz",
"1-3 MHz",
"1-2 MHz"
]
},
{
"n": 19,
"stem": "In surgical diathermy the electrode used for coagulation is of",
"opts": [
"Loop type",
"Needle type",
"Band type",
"Ball type"
]
},
{
"n": 20,
"stem": "What gas is used in Gas Chromatography Mass spectrometer (GCMS) machine for forensic trace evidence analysis?",
"opts": [
"Helium",
"Argon",
"Oxygen",
"Carbon dioxide"
]
},
{
"n": 21,
"stem": "__________________machine is used to administer mild electrical current to the skin to relieve pain.",
"opts": [
"Short wave diathermy",
"Microwave diathermy",
"TENS",
"Electrotherapy"
]
},
{
"n": 22,
"stem": "What is the principle of dialysis?",
"opts": [
"Osmosis",
"Diffusion",
"Ultrafiltration",
"All of the above"
]
},
{
"n": 23,
"stem": "What is used in an anesthesia machine to absorb carbon dioxide?",
"opts": [
"Sodium chloride",
"Sodium calcium Hydrate",
"Potassium chloride",
"Sodium Iodate Hydrate"
]
},
{
"n": 24,
"stem": "What does the capnography machine measure or diagnose?",
"opts": [
"Oxygen saturation",
"Carbon dioxide saturation",
"Pulse rate",
"Heart rate"
]
},
{
"n": 25,
"stem": "Which equipment is used for patient suffering from muscular dystrophy syndrome?",
"opts": [
"Ventilator",
"Apheresis",
"Diathermy machine",
"Hypothermia machine"
]
},
{
"n": 26,
"stem": "Liquid medical drugs is administered to patient using which device?",
"opts": [
"Infusion pump",
"Pneumatic pump",
"Syringe pump",
"Peristaltic pump"
]
},
{
"n": 27,
"stem": "Choose one of the following test that biochemistry analyzer gives?",
"opts": [
"Liver function test",
"COVID-19 test",
"Complete blood count test",
"Viral test"
]
},
{
"n": 28,
"stem": "Which equipment is used for sleep apnea patient?",
"opts": [
"Continuous Negative Airway Pressure Machine",
"Continuous Positive Airway pressure Machine",
"Bilevel Positive Airway Pressure Machine",
"All of the Above"
]
},
{
"n": 29,
"stem": "Which equipment is used for the minimal invasive surgery in Operation Theater?",
"opts": [
"Endoscope",
"Colonoscope",
"Gastroscope",
"Laparoscope"
]
},
{
"n": 30,
"stem": "In Bhutan what is the commonly used medical gas system in 60 bedded and above hospitals?",
"opts": [
"Liquid oxygen system",
"Manifold system",
"Individual cylinder system",
"PSA system"
]
}
]"""
KEY = {
    2: ("b", "The Korotkoff (auscultatory) and oscillometric methods measure blood pressure."), 3: ("b", "MRI aligns hydrogen nuclei (protons)."),
    4: ("d", "Sequential compression devices prevent DVT in ICUs, emergency and paediatric ICUs alike."), 6: ("a", "Tympanometry tests middle-ear function."),
    7: ("a", "Auditory brainstem response (ABR) tests hearing (the ear and auditory pathway)."), 9: ("c", "IEC 60601-1 is the general standard for basic safety of medical electrical equipment."),
    10: ("d", "Class II equipment has double/ reinforced insulation and no protective earth."), 11: ("b", "A normal QRS amplitude is about 1 mV."),
    13: ("c", "A spirometer measures lung volumes and capacities."), 15: ("b", "Mammography is used to screen for breast cancer."),
    16: ("b", "Technetium-99m is the most widely used diagnostic radionuclide."), 17: ("b", "A-mode (amplitude mode) gives one-dimensional information."),
    19: ("d", "A ball electrode is used for coagulation."), 20: ("a", "Helium is the usual carrier gas in GC-MS."),
    21: ("c", "TENS (transcutaneous electrical nerve stimulation) relieves pain."), 22: ("d", "Dialysis uses diffusion, osmosis and ultrafiltration."),
    24: ("b", "Capnography measures exhaled carbon dioxide."), 25: ("a", "Muscular dystrophy can cause respiratory failure needing ventilatory support."),
    27: ("a", "Biochemistry analysers run liver function tests; a CBC needs a haematology analyser."), 29: ("d", "Laparoscopes are used for minimally invasive (keyhole) surgery."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "Pulse oximetry estimates oxygen saturation by measuring the absorption of", ["red and infrared light", "ultraviolet light only", "X-rays", "ultrasound"], "a",
            "Oxygenated and deoxygenated haemoglobin absorb red and infrared light differently."),
    new_mcq(2, T, "An electrocardiogram (ECG) records the", ["electrical activity of the heart", "electrical activity of the brain", "muscle electrical activity", "blood flow velocity"], "a",
            "ECG = heart; EEG = brain; EMG = muscle."),
    new_mcq(3, T, "Which of these is a bioelectric signal?", ["EEG", "Blood pressure", "Body temperature", "Respiratory flow"], "a", "EEG is produced by the electrical activity of neurons."),
    new_mcq(4, T, "A defibrillator delivers", ["a high-energy electric shock to restore normal heart rhythm", "continuous oxygen", "ultrasound waves", "a magnetic field"], "a",
            "Defibrillators deliver a controlled shock (typically 120-360 J)."),
    new_mcq(5, T, "In an autoclave, instruments are sterilised mainly by", ["saturated steam under pressure", "ultraviolet light", "dry cold air", "ultrasound"], "a",
            "A typical cycle is 121 °C at about 15 psi for 15-20 minutes."),
    new_mcq(6, T, "The unit used to express the absorbed dose of ionising radiation is the", ["gray (Gy)", "hertz (Hz)", "tesla (T)", "decibel (dB)"], "a", "1 Gy = 1 joule per kilogram."),
    new_mcq(7, T, "Electrical safety analysers are used in hospitals mainly to test", ["leakage current and earth resistance of medical equipment", "blood glucose", "lung capacity", "image resolution only"], "a",
            "They check earth continuity, insulation and leakage currents against IEC 60601/62353."),
    new_mcq(8, T, "In CT scanning, images are produced using", ["X-rays and computer reconstruction", "magnetic fields and radio waves", "ultrasound echoes", "gamma rays from injected tracers only"], "a",
            "CT reconstructs cross-sections from many X-ray projections."),
    new_mcq(9, T, "Which device is used to give a precise, slow, continuous dose of a small volume of drug from a syringe?", ["Syringe pump", "Suction machine", "Nebuliser", "Autoclave"], "a",
            "Syringe pumps deliver small volumes very accurately."),
    new_mcq(10, T, "Oxygen concentrators produce oxygen from room air mainly by", ["pressure swing adsorption using zeolite", "electrolysis of water", "burning fuel", "liquefying air"], "a",
            "Zeolite sieves adsorb nitrogen under pressure, leaving concentrated oxygen."),
    saq(1, T, "Define PACS and DICOM systems. Explain their use in the medical field with examples. (2+3 marks)",
        [("PACS: Picture Archiving and Communication System - stores, retrieves, distributes medical images", 1), ("DICOM: Digital Imaging and Communications in Medicine - standard format/ protocol for images and data", 1),
         ("Uses with examples: filmless radiology, viewing X-ray/CT/MRI from wards/ other hospitals, teleradiology, comparison with old images, integration with HIS/RIS", 3)],
        "PACS (Picture Archiving and Communication System) is a computer system that stores, retrieves, distributes and displays medical images. DICOM (Digital Imaging and Communications in Medicine) is the international standard file format and network protocol that lets imaging machines, PACS and workstations from different manufacturers exchange images and patient data. Uses: filmless radiology - CT, MRI, X-ray and ultrasound images go straight to PACS; doctors view them on ward or clinic computers; radiologists report remotely (teleradiology, e.g. images from district hospitals read at JDWNRH); previous images are compared quickly; integration with hospital and radiology information systems; saves film costs and storage space."),
    saq(2, T, "Draw the block diagram of the digital thermometer. Explain its technical mechanism. (2+3 marks)",
        [("Block diagram: sensor (thermistor/ thermocouple/ IC sensor) → signal conditioning (bridge/ amplifier) → ADC → microcontroller → display (and power supply/ beeper)", 2),
         ("Mechanism: sensor resistance/ voltage changes with temperature; amplified, converted to digital; microcontroller applies calibration/ linearisation and shows reading; beep when stable", 3)],
        "Block diagram (drawn): temperature sensor (thermistor) → signal conditioning (Wheatstone bridge/ amplifier, filter) → analogue-to-digital converter → microcontroller (calibration table, peak detection) → LCD display; battery power supply and buzzer. Mechanism: the thermistor's resistance changes with temperature (NTC: resistance falls as temperature rises). The conditioning circuit converts this to a voltage and amplifies it; the ADC digitises it; the microcontroller converts it to temperature using a calibration/linearisation formula, waits until the reading stabilises (or predicts it), displays °C/°F and beeps."),
    saq(3, T, "What is a high-frequency ventilator? Explain its mechanism. (2+3 marks)",
        [("Definition: ventilator delivering very small tidal volumes (below dead space) at very high rates (e.g. 3-15 Hz, 180-900 breaths/min) - HFOV/ HFJV", 2),
         ("Mechanism: constant mean airway pressure keeps alveoli open; oscillating piston/ diaphragm or jet creates pressure swings; gas exchange by bulk flow, diffusion, pendelluft, Taylor dispersion; settings MAP, frequency, amplitude, FiO2; use in neonates/ ARDS", 3)],
        "A high-frequency ventilator delivers very small tidal volumes - often smaller than the anatomical dead space - at very high rates (about 3-15 Hz, i.e. 180-900 breaths per minute). Types include high-frequency oscillatory ventilation (HFOV) and jet ventilation. Mechanism: a constant mean airway pressure keeps the lungs open, while an oscillating piston or diaphragm (or a jet) superimposes rapid pressure swings; active inspiration and expiration move small gas volumes. Gas exchange occurs by mechanisms such as bulk convection, Taylor dispersion, pendelluft and molecular diffusion. Clinicians set mean airway pressure (oxygenation), amplitude and frequency (CO2 removal) and FiO2. It protects lungs in premature babies and severe ARDS by avoiding over-stretching."),
    saq(4, T, "Draw the block diagram of a dialysis machine and explain its mechanism briefly. (2+3 marks)",
        [("Block diagram: blood circuit (arterial line → blood pump → heparin pump → dialyser → venous air trap/ air detector → venous line) and dialysate circuit (water/ RO, concentrate mixing, heater, conductivity, UF control, blood leak detector → drain)", 2),
         ("Mechanism: blood and dialysate flow in opposite directions across semi-permeable membrane; diffusion removes urea/ creatinine/ potassium, ultrafiltration removes water by pressure; monitoring and alarms", 3)],
        "Block diagram (drawn): Blood side - patient's arterial access → arterial pressure monitor → roller blood pump → heparin pump → dialyser (hollow-fibre semi-permeable membrane) → venous drip chamber with air detector and clamp → venous pressure monitor → back to patient. Dialysate side - treated (RO) water + acid/bicarbonate concentrate proportioning → heater → conductivity and temperature sensors → dialyser (counter-current) → blood-leak detector → ultrafiltration control → drain. Mechanism: blood and dialysate flow in opposite directions on either side of the membrane; waste products (urea, creatinine, potassium) diffuse into the dialysate down their concentration gradients, and excess water is removed by ultrafiltration created by a pressure difference. Sensors and alarms protect the patient (air, pressure, conductivity, temperature, blood leak)."),
]
C1 = """CASE I
You are newly appointed Biomedical Engineer at the Referral Hospital in Bhutan and as a biomedical engineer you are expected to explain the mechanism of two medical equipment to technicians in order to make them understand the working principle and its importance in various departments in the hospital."""
C2 = """CASE II
You are newly appointed at National Referral Hospital in Bhutan as a Biomedical Engineer. Your first appointment as an engineer is to develop specifications and install two sets of equipment in the hospital. To do so you are first expected to know the detail description and the mechanism of the machine."""
Q += case("biomed2023", 1, T, C1, items=[
    ("1. Describe the working principle and mechanism of the CO2 laser with the help of a block diagram. Explain the application of CO2 laser in medical practice. (20 + 10 marks)", 30,
     [("Principle: stimulated emission in CO2-N2-He gas mixture; N2 excited by electrical discharge transfers energy to CO2; population inversion; 10.6 µm infrared", 8),
      ("Block diagram/ mechanism: power supply → discharge tube with gas mixture → resonator mirrors (full and partial) → beam delivery (articulated arm/ mirrors) → handpiece; cooling, aiming beam, controls", 12),
      ("Applications: absorbed by water - cutting and vaporising soft tissue with haemostasis: ENT, gynaecology (cervical lesions), dermatology/ cosmetic resurfacing, warts, oral surgery", 10)],
     "Principle: the CO2 laser is a gas laser. An electrical discharge excites nitrogen molecules, which transfer energy to CO2 molecules, creating a population inversion between vibrational energy levels; helium helps empty the lower level and cools the gas. Stimulated emission produces infrared light at 10.6 µm, which is strongly absorbed by water in tissue. Block diagram (drawn): high-voltage power supply and controls → discharge tube with CO2/N2/He mixture → optical resonator (100% reflecting rear mirror, partially transmitting output mirror) → beam delivery through an articulated arm with mirrors (fibres cannot carry 10.6 µm well) → focusing handpiece; plus a visible aiming beam, cooling system, shutter and foot switch. Applications: precise cutting and vaporisation of soft tissue with sealing of small vessels (bloodless field): ENT and vocal cord surgery, gynaecology (cervical lesions), dermatology (warts, skin resurfacing, scar revision), oral and plastic surgery."),
    ("2. Draw the schematic diagram of the defibrillator and explain its principle and its mechanism. Explain its importance in the medical field with an example. (16 + 4 marks)", 20,
     [("Schematic: power supply → charging circuit (step-up transformer/ inverter, rectifier) → energy storage capacitor → discharge switch/ relay → inductor/ waveform circuit → paddles/ pads; ECG monitoring, sync, energy selector", 8),
      ("Principle and mechanism: capacitor stores energy (E = ½CV²), discharged through chest to depolarise myocardium so SA node resumes; monophasic vs biphasic; synchronised cardioversion; AED", 8),
      ("Importance with example: VF/ pulseless VT in cardiac arrest - early defibrillation saves lives; AEDs in public places", 4)],
     "Schematic (drawn): mains/battery → charging circuit (inverter, step-up transformer, rectifier) → large energy-storage capacitor → high-voltage relay/discharge switch → waveform-shaping circuit (inductor or biphasic H-bridge) → paddles or adhesive pads on the chest; ECG monitor, energy selector, charge and shock buttons and synchronisation circuit. Principle: a controlled high-energy electric current depolarises a critical mass of the heart muscle at once, stopping chaotic electrical activity so that the sinus node can restore a normal rhythm. The capacitor is charged to a selected energy (E = ½CV², e.g. 150-360 J) and discharged through the patient; modern devices use biphasic waveforms at lower energy; synchronised mode times the shock to the R wave for cardioversion. Importance: in ventricular fibrillation or pulseless ventricular tachycardia (cardiac arrest), survival falls about 10% every minute without defibrillation - e.g. an AED used in an emergency department or public place can save a life."),
])
Q += case("biomed2023", 2, T, C2, items=[
    ("1. Describe and lay down the principle of OCT (optical coherence tomography). Explain in detail with a block diagram and note down its use in the medical field. (10 + 15 marks)", 25,
     [("Principle: low-coherence interferometry - near-infrared light, echo time delay of back-scattered light measured by interference with reference arm; micrometre resolution cross-sections", 8),
      ("Block diagram: broadband/ swept light source → fibre coupler (beam splitter) → reference arm (mirror) and sample arm (scanning optics) → recombination → detector/ spectrometer → processing (FFT) → display; time-domain vs Fourier-domain", 10),
      ("Uses: ophthalmology (retina, macular degeneration, glaucoma, diabetic retinopathy), cardiology (intravascular OCT), dermatology, dentistry", 7)],
     "Principle: OCT is like ultrasound but uses light. It is based on low-coherence interferometry: near-infrared light from a broadband source is split into a reference beam and a beam sent to the tissue; light reflected back from different depths interferes with the reference only when the path lengths match within the short coherence length, so the depth of each reflection is found with micrometre resolution. Scanning the beam builds cross-sectional and 3-D images. Block diagram (drawn): broadband (superluminescent diode) or swept-source laser → fibre coupler/beam splitter → reference arm with mirror and sample arm with scanning mirrors and lens → recombined light → photodetector or spectrometer → ADC → computer (Fourier transform in Fourier-domain OCT) → display. Uses: ophthalmology - imaging retinal layers for macular degeneration, diabetic macular oedema, glaucoma; intravascular OCT of coronary arteries and stents; dermatology, dentistry and endoscopic imaging."),
    ("2. Describe the mechanism of an intensive care multi-parameter patient monitor with the help of a block diagram and explain all the parameters. Describe and explain the mechanism of a central monitoring system with a block diagram. (10 + 5 + 10 marks)", 25,
     [("Monitor block diagram: sensors/ electrodes (ECG leads, SpO2 probe, NIBP cuff, temperature probe, IBP transducer, EtCO2) → amplifiers/ signal conditioning → ADC → processor → display, alarms, storage, network", 10),
      ("Parameters: ECG/ heart rate, SpO2/ pulse, NIBP/ IBP, respiration rate, temperature, EtCO2 - meaning and normal ranges", 5),
      ("Central monitoring: bedside monitors networked (wired/ wireless) to central station server → displays many patients, alarms, trends, recording, HIS integration; block diagram", 10)],
     "Bedside monitor (drawn): patient sensors - ECG electrodes, SpO2 finger probe, NIBP cuff with pump and pressure transducer, invasive pressure transducer, temperature probe, capnography sensor → isolated front-end amplifiers and filters → ADC → microprocessor (calculations, arrhythmia detection) → colour display, alarm speaker, memory/trends and network interface. Parameters: ECG and heart rate (60-100/min), SpO2 (95-100%) and pulse rate, non-invasive and invasive blood pressure, respiration rate (by impedance, 12-20/min), temperature (36.5-37.5 °C), and end-tidal CO2 (35-45 mmHg). Central monitoring system (drawn): several bedside monitors → hospital network (LAN/ wireless) → central station server and screens at the nurses' station → shows waveforms and numbers of all patients, central alarms, full disclosure and trends, printing, and links to the hospital information system, allowing a few staff to watch many ICU patients."),
])
PATTERN = STANDARD
