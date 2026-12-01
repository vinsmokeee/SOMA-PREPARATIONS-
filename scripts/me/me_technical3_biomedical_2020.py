"""ME Technical Paper III (Subject Specialisation Paper), Biomedical Engineering, BCSE 2020 - real paper (PDF sent by the founder,
1 Dec 2026; exam held 27 Feb 2021). Standard pattern, same as the 2024 paper (the latest Biomedical Engineering paper), so it
is ADDED to the pattern. No figures in the paper; Case II Q3 (ventilator block diagram) is drawn by students and uploaded as a
photo.
Layout: 30 MCQs, four short answers x 5, two 50-mark cases - same as the latest. Sub-parts inside case questions are written
as (i), (ii), (iii). Fixed: MCQ 19 'propositioning pump' -> 'proportioning pump'; MCQ 11 grammar.
Repeats (already in the bank; to be recorded as 2020 appearances, not loaded and not replaced): MCQ 1 (what X stands for in
X-ray), MCQ 23 (method based on the absorption of radiation = absorption spectroscopy), Case I Q5 (roles and
responsibilities of a biomedical engineer in the hospital = 2022 Case I Q1 'Explain your role as a biomedical engineer in the
hospital'). Part I therefore has 28 MCQs, not padded.
Re-marked to keep Case I at 50 marks without the repeat: Case I Q3 (three technical specifications) 15 -> 20 marks
(7 + 7 + 6) and Case I Q4 (types of operating rooms; OT planning) 10 (6 + 4) -> 15 (9 + 6). Case II is as printed
(10 + 10 + 20 + 10).
Similar but kept (asks something different): Case II Q4 (inventory - importance in a pandemic, advantages and
disadvantages) overlaps 2022 Case II Q4 (inventory - importance and contents); MCQ 30 (homeostasis) vs 2022 MCQ on
thermoregulation.
Replaced by new MCQs (marked new): 3 ('human motions are complex/ convoluted' - two synonymous options, no defensible single
answer), 9 ('what does a biosensor do' - impulses/ temperature; no correct option as worded), 14 (time for an optical blood
cell count - textbook figure could not be confirmed), 15 (Coulter counter does give MCH; 'mean cell haemoglobin count' is a
misnamed parameter - ambiguous), 18 (all four options are electrolytes - no correct answer), 20 (QRS detection filter - c and d
both partly right), 25 (amplifier frequency response - wording too vague for one answer), 29 (strain gauges measure pressure
and displacement - two right options).
Flagged for an expert: short answer 1 asks for 'the most well-known aspect of bioinstrumentation' - the source the setter
used is not known; the key accepts a justified example (biopotential recording such as ECG, or medical imaging).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Biomedical Engineering): BCSE 2020, batch 1"
GROUP_TAG = "biomed2020"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "biomedical-engineering"
ADDS_TO_PAPER = True  # 2024 is the latest Biomedical Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2020 Main Examination, Technical Paper III, Biomedical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Biomedical Engineering"

MCQ = r"""[
 {
  "n": 1,
  "stem": "What does X stand for in the word x-ray?",
  "opts": [
   "X-Radiation was used to signify an extra powerful type of radiation.",
   "X-Radiation was used to signify an unknown type of radiation.",
   "X-Radiation was used to signify an extreme type of radiation.",
   "X-Radiation was used to signify an exact wavelength type of radiation."
  ]
 },
 {
  "n": 2,
  "stem": "Why does modern type of x-ray use Rotating Anode?",
  "opts": [
   "It allows electron to be focused so that heat energy is spread over a thin area.",
   "It allows electron to be focused so that heat energy is focused over a narrow area.",
   "It allows electron to be focused so that heat energy is spread over a smaller area.",
   "It allows electron to be focused so that heat energy is spread over a wider area."
  ]
 },
 {
  "n": 3,
  "stem": "Human motions are",
  "opts": [
   "Complex",
   "Convoluted",
   "Conical",
   "Cylindrical"
  ]
 },
 {
  "n": 4,
  "stem": "Cytosol is a gel-like substance that is",
  "opts": [
   "Mostly water",
   "Mostly ammonia",
   "Mostly calcium",
   "Mostly sodium"
  ]
 },
 {
  "n": 5,
  "stem": "The endoplasmic reticulum (ER) is a network of",
  "opts": [
   "Membrane –enclosed muscle",
   "Membrane –enclosed sacs",
   "Membrane –enclosed bones",
   "Membrane –enclosed cells"
  ]
 },
 {
  "n": 6,
  "stem": "Mitochondria are the",
  "opts": [
   "Storehouse of a cell",
   "Powerhouse of a cell",
   "Warehouse of a cell",
   "Watersheds of a cell"
  ]
 },
 {
  "n": 7,
  "stem": "Letter F in the EEG electrode placement system denotes",
  "opts": [
   "Front",
   "Face",
   "Frontal lobe",
   "Fast"
  ]
 },
 {
  "n": 8,
  "stem": "Normal EEG frequency range is",
  "opts": [
   "50 - 500 Hz",
   "0.5 - 50 Hz",
   "0.05 - 5 Hz",
   "1 - 200 Hz"
  ]
 },
 {
  "n": 9,
  "stem": "What does biosensors do?",
  "opts": [
   "It detects the user’s impulses.",
   "It detects the user’s memories.",
   "It detects the user’s reflexes.",
   "It detects the user’s temperature."
  ]
 },
 {
  "n": 10,
  "stem": "Mono-polar needle electrode has a coating of which material over the stainless steel wires which is bare only at the tips?",
  "opts": [
   "Carbon",
   "Calcium",
   "Sodium",
   "Teflon"
  ]
 },
 {
  "n": 11,
  "stem": "Blood glucose level measurement devices use a biosensor that works on the principle of",
  "opts": [
   "Biosensor",
   "Chemical",
   "Electrochemical",
   "Electronics"
  ]
 },
 {
  "n": 12,
  "stem": "DC amplifiers are employed with ________________ feedback type.",
  "opts": [
   "positive",
   "negative",
   "depends on application type",
   "None of the above"
  ]
 },
 {
  "n": 13,
  "stem": "Which of the following is the Red Blood Cells?",
  "opts": [
   "Erythrocytes",
   "Leukocytes",
   "Basophils",
   "Monocytes"
  ]
 },
 {
  "n": 14,
  "stem": "Instruments based on the automatic optical technique takes about __________ for completing the count of blood cell.",
  "opts": [
   "30 sec",
   "60 sec",
   "120 sec",
   "50 sec"
  ]
 },
 {
  "n": 15,
  "stem": "Which of the following is NOT provided by multi-parameter coulter counter?",
  "opts": [
   "Mean cell volume",
   "Red cell count",
   "Mean cell haemoglobin count",
   "White cell count"
  ]
 },
 {
  "n": 16,
  "stem": "What occurs when two or more particles are present in the sensing zone of an analyser machine at the same time?",
  "opts": [
   "Calibration",
   "Troubleshooting",
   "Delay in result",
   "Coincidence error"
  ]
 },
 {
  "n": 17,
  "stem": "What is the total operating range of the transducer called?",
  "opts": [
   "Offset",
   "Threshold",
   "Span",
   "Drift"
  ]
 },
 {
  "n": 18,
  "stem": "Which of the following is NOT the electrolyte?",
  "opts": [
   "Bicarbonate",
   "Potassium",
   "Magnesium",
   "Sodium"
  ]
 },
 {
  "n": 19,
  "stem": "The function of the ______________ is to continuously and simultaneously push fluids, air and gases through the analytical chain.",
  "opts": [
   "sampling unit",
   "proportioning pump",
   "manifold",
   "dialyzer"
  ]
 },
 {
  "n": 20,
  "stem": "Which of the following two elements are removed by the detection filter in the process of the ECG waveform?",
  "opts": [
   "Low frequency noise, motion noise",
   "Muscle artifact, motion artifact",
   "Baseline wander, motion noise",
   "Baseline wander, muscle artifact"
  ]
 },
 {
  "n": 21,
  "stem": "Which threshold of hearing is measured by a pure-tone audiometer?",
  "opts": [
   "Air-conduction thresholds of hearing.",
   "Bone-conduction thresholds of hearing.",
   "Speech reception thresholds for diagnostic purposes.",
   "Air-conduction and bone-conduction thresholds of hearing."
  ]
 },
 {
  "n": 22,
  "stem": "CT stands for?",
  "opts": [
   "Controlled tomography",
   "Computed tomography",
   "Converted tomography",
   "Compression tomography"
  ]
 },
 {
  "n": 23,
  "stem": "Which method is based on the absorption of radiation of a substance?",
  "opts": [
   "Absorption Endoscopy",
   "Absorption Spectroscopy",
   "Absorption Arthroscopy",
   "Absorption Colonoscopy"
  ]
 },
 {
  "n": 24,
  "stem": "A model of the normal QRS complex is called",
  "opts": [
   "ECG model",
   "QRS model",
   "Template",
   "Detection model"
  ]
 },
 {
  "n": 25,
  "stem": "In medical devices, the amplifiers that are used for the amplification purpose of the input signal must have",
  "opts": [
   "low frequency response.",
   "high frequency response.",
   "average frequency response.",
   "frequency response has no role to play in it."
  ]
 },
 {
  "n": 26,
  "stem": "Merrick and Hayes (1976) describe details of a __________ oximeter which enables the measurement of oxygen saturation of the blood.",
  "opts": [
   "pulse",
   "ear",
   "skin reflectance",
   "All of the above"
  ]
 },
 {
  "n": 27,
  "stem": "A quartz crystal oscillator consists of",
  "opts": [
   "only series resonant frequency.",
   "only parallel resonant frequency.",
   "both series and parallel frequencies.",
   "neither series nor parallel frequency."
  ]
 },
 {
  "n": 28,
  "stem": "Which of the following are the necessary requirements of an oscillator?",
  "opts": [
   "Amplitude stability",
   "Frequency stability",
   "Power stability",
   "Both (a) and (b)"
  ]
 },
 {
  "n": 29,
  "stem": "Strain gauge is used to measure",
  "opts": [
   "Temperature",
   "Pressure",
   "Height",
   "Displacement"
  ]
 },
 {
  "n": 30,
  "stem": "Which of the following terms describes the body's ability to maintain its normal state?",
  "opts": [
   "Anabolism",
   "Catabolism",
   "Tolerance",
   "Homeostasis"
  ]
 }
]"""

KEY = {
    2: ("d", "A rotating anode spreads the heat of the electron beam over a much wider area (the focal track), so higher tube loads are possible."),
    4: ("a", "Cytosol is mostly water (about 70-80%) with dissolved ions, small molecules and proteins."),
    5: ("b", "The ER is a network of membrane-enclosed sacs and tubules (cisternae)."),
    6: ("b", "Mitochondria produce most of the cell's ATP: the powerhouse of the cell."),
    7: ("c", "In the 10-20 system the letters denote the brain region under the electrode: F = frontal lobe."),
    8: ("b", "Clinically useful EEG activity lies roughly in 0.5-50 Hz (delta to gamma)."),
    10: ("d", "Monopolar needle electrodes are Teflon-coated stainless steel, bare only at the tip."),
    11: ("c", "Glucose meters use an enzyme (glucose oxidase/ dehydrogenase) electrochemical biosensor."),
    12: ("b", "DC amplifiers are generally of the negative feedback type for stable gain."),
    13: ("a", "Red blood cells are erythrocytes; leukocytes, basophils and monocytes are white cells."),
    16: ("d", "Two or more cells in the sensing zone at once are counted as one: coincidence error."),
    17: ("c", "The span is the total operating range (maximum minus minimum input) of a transducer."),
    19: ("b", "In continuous-flow autoanalysers the proportioning pump pushes samples, reagents and air through the system."),
    21: ("d", "A pure-tone audiometer measures both air-conduction and bone-conduction thresholds."),
    22: ("b", "CT = computed tomography."),
    24: ("c", "QRS detectors compare the signal with a template (a model of the normal QRS complex)."),
    26: ("b", "Merrick and Hayes (1976) described the Hewlett-Packard ear oximeter."),
    27: ("c", "A quartz crystal has both a series and a parallel resonant frequency."),
    28: ("d", "An oscillator needs both amplitude stability and frequency stability."),
    30: ("d", "Homeostasis is the body's ability to keep a stable internal state."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "In biomechanics, the study of the forces that cause or change human motion is called", ["kinetics", "kinematics", "anthropometry", "ergonomics"], "a",
            "Kinetics studies forces and moments causing motion; kinematics describes motion without regard to forces."),
    new_mcq(2, T, "A biosensor combines a biological recognition element (such as an enzyme or antibody) with a", ["heating element that warms the sample", "mechanical pump that moves the sample", "transducer that converts the biological reaction into a measurable signal", "radioactive source"], "c",
            "A biosensor = biological recognition element + transducer (electrochemical, optical, piezoelectric, thermal) + signal processing."),
    new_mcq(3, T, "An impedance (Coulter) blood cell counter counts and sizes cells by detecting", ["the colour of stained cells", "the change in electrical resistance as each cell passes through a small aperture", "the magnetic properties of haemoglobin", "the time taken for the cells to settle"], "b",
            "Each non-conducting cell passing the aperture raises the resistance, giving a pulse whose number gives the count and height gives the cell volume."),
    new_mcq(4, T, "The mean corpuscular haemoglobin concentration (MCHC) reported by a haematology analyser is calculated from", ["red cell count and white cell count", "platelet count and MCV", "white cell count and haemoglobin", "haemoglobin and haematocrit"], "d",
            "MCHC = haemoglobin / haematocrit (x 100), in g/dL."),
    new_mcq(5, T, "An ion-selective electrode (ISE) electrolyte analyser commonly measures all of the following EXCEPT", ["sodium", "potassium", "glucose", "chloride"], "c",
            "Electrolyte analysers measure ions (Na+, K+, Cl-, sometimes Ca2+, Li+); glucose is measured by biochemistry analysers or glucose biosensors."),
    new_mcq(6, T, "Baseline wander in an ECG recording (caused by breathing and body movement) is mainly removed by a", ["low-pass filter with a cut-off of about 150 Hz", "high-pass filter with a low cut-off frequency (about 0.05-0.5 Hz)", "50 Hz notch filter", "band-pass filter centred on 1 kHz"], "b",
            "Baseline wander is very low frequency, so a high-pass filter with a low cut-off removes it."),
    new_mcq(7, T, "Biopotential amplifiers must have a very high input impedance mainly to", ["increase the power drawn from the patient", "reduce the amplifier gain", "filter out 50 Hz interference", "avoid loading the high skin-electrode impedance and distorting the signal"], "d",
            "A high input impedance draws negligible current, so the signal is not attenuated or distorted by the electrode-skin impedance."),
    new_mcq(8, T, "The gauge factor of a strain gauge is the ratio of", ["the fractional change in resistance to the strain", "the strain to the applied force", "the resistance to the length of the wire", "the change in voltage to the change in temperature"], "a",
            "Gauge factor GF = (dR/R) / strain; about 2 for metal foil gauges."),
    saq(1, T, "Define bioinstrumentation? Name the most well-known aspect of bioinstrumentation? (3 + 2 marks)",
        [("Definition: application of engineering (electronics, sensors, measurement) to develop devices that measure, record, monitor, evaluate and treat biological/ physiological systems; components - sensor/ transducer, signal conditioning, display/ recording", 3),
         ("Most well-known aspect named and briefly explained, e.g. biopotential measurement (ECG, EEG, EMG) or medical imaging (X-ray, CT, MRI, ultrasound) / patient monitoring - accept a justified example", 2)],
        "Bioinstrumentation (biomedical instrumentation) is the branch of biomedical engineering that applies electronics, measurement science and sensor technology to develop devices and systems that measure, record, monitor, evaluate and treat biological and physiological systems for diagnosis, therapy and research. A typical system has a sensor or transducer that picks up the physiological quantity (biopotential, pressure, flow, temperature, light absorption), signal conditioning (amplification, filtering, isolation, digitisation), and output (display, recording, alarms, storage). The best-known aspect is the measurement of bioelectric signals, especially the electrocardiogram (ECG) - with EEG and EMG - used in patient monitors throughout hospitals; medical imaging equipment (X-ray, CT, MRI, ultrasound) is the other widely known area."),
    saq(2, T, "Explain in detail the MRI technology and how it is used? Can MRI be used for scanning animal's body? (4 + 1 marks)",
        [("Principle: strong static magnetic field (e.g. 1.5-3 T, superconducting magnet cooled by liquid helium) aligns hydrogen nuclei (protons); RF pulse at Larmor frequency tips them; on relaxation (T1, T2) they emit RF signals picked up by receiver coils", 2),
         ("Gradient coils for spatial encoding; computer reconstructs images by Fourier transform; no ionising radiation; good soft-tissue contrast; uses - brain, spine, joints, abdomen, cardiac, contrast (gadolinium); safety - metal/ implants screening, noise", 2),
         ("Yes - veterinary MRI is used for animals (pets, horses, research animals), usually under anaesthesia so the animal stays still", 1)],
        "MRI (magnetic resonance imaging) uses a strong static magnetic field (usually 1.5-3 tesla from a superconducting magnet cooled by liquid helium) to align the hydrogen nuclei (protons) of water and fat in the body. A radio-frequency (RF) coil sends pulses at the Larmor (resonance) frequency that tip the protons out of alignment; when the pulse stops they relax back (T1 and T2 relaxation) and give off RF signals that receiver coils pick up. Gradient coils vary the field across the body so that each signal can be located in space; the computer reconstructs cross-sectional images by Fourier transform. Different pulse sequences (T1-, T2-weighted, FLAIR, diffusion) give different tissue contrast, and gadolinium contrast can be injected. Use: the patient is screened for metal (pacemakers, implants, metal fragments), lies on the table inside the bore with the appropriate coil, keeps still while sequences run (noisy - ear protection), and the radiologist reads the images. MRI uses no ionising radiation and gives excellent soft-tissue detail, so it is used for the brain, spinal cord, joints and ligaments, abdomen, pelvis and heart. Yes, MRI can scan animals: veterinary MRI is used for dogs, cats, horses and research animals, normally under general anaesthesia so the animal stays still."),
    saq(3, T, "What is the mechanism of ELISA? Name four diseases that can be detected by use of ELISA? (1 + 4 marks)",
        [("Mechanism: antigen or antibody fixed to a microplate well; sample added; specific antigen-antibody binding; enzyme-linked antibody added; washing; substrate gives colour; intensity read by ELISA reader (photometer) at a set wavelength is proportional to amount", 1),
         ("Four diseases, 1 mark each: e.g. HIV infection, hepatitis B/ C, COVID-19 (antibodies), dengue, typhoid, malaria, Lyme disease, rotavirus, toxoplasmosis", 4)],
        "ELISA (enzyme-linked immunosorbent assay) detects an antigen or antibody using specific antigen-antibody binding and an enzyme label. An antigen (or a capture antibody) is fixed to the wells of a microplate; the patient's sample is added and the target antibody (or antigen) binds; unbound material is washed off; a second antibody linked to an enzyme (e.g. horseradish peroxidase) is added and binds; after washing, a chromogenic substrate is added and the enzyme changes its colour. The colour intensity, measured by an ELISA plate reader (photometer) at a set wavelength, is proportional to the amount of target present. Diseases detected by ELISA include HIV infection, hepatitis B and C, COVID-19 (SARS-CoV-2 antibodies or antigens), dengue, typhoid, rotavirus, toxoplasmosis and Lyme disease."),
    saq(4, T, "Name the machine used for detection of coronavirus? List the essential medical equipments and devices used to treat patients with Covid-19. (1 + 4 marks)",
        [("Real-time RT-PCR machine (thermal cycler/ real-time PCR system); also accept rapid antigen tests/ GeneXpert as supporting", 1),
         ("Equipment list: pulse oximeters, oxygen supply (concentrators, cylinders, central oxygen/ PSA plant), flowmeters/ humidifiers, high-flow nasal cannula, CPAP/ BiPAP, mechanical ventilators, multiparameter monitors, infusion/ syringe pumps, suction, ABG analyser, defibrillator, portable X-ray/ ultrasound, ICU beds, PPE/ sterilisers", 4)],
        "Coronavirus (SARS-CoV-2) is detected with a real-time reverse transcription PCR (RT-PCR) machine - a real-time thermal cycler that amplifies the viral RNA (after RNA extraction) and detects it with fluorescent probes; cartridge-based systems (e.g. GeneXpert) and rapid antigen tests are also used. Essential equipment for treating COVID-19 patients: pulse oximeters and thermometers; oxygen sources (oxygen concentrators, cylinders, central oxygen supply or PSA oxygen plant) with flowmeters, humidifiers, nasal cannulas, masks and non-rebreather masks; high-flow nasal oxygen (HFNC) devices; non-invasive ventilators (CPAP/BiPAP); mechanical (ICU and transport) ventilators; multiparameter patient monitors; infusion and syringe pumps; suction machines; arterial blood gas analysers; defibrillators and crash carts; portable X-ray and ultrasound; ICU beds; and PPE, autoclaves and disinfection equipment for infection control."),
]
C1 = """Case I: Planning new operating theatres
You are newly appointed as biomedical engineer at the Jigme Dorji Wangchuck National Referral Hospital. The hospital is planning to extend the existing operating theatre. In the first OT, the hospital plans to set up for ob-gyn only and the second one for general surgeries. You are assigned to do the following tasks."""
C2 = """Case II: COVID-19 isolation ward with ICU
You are the biomedical engineer in Mongar Regional Referral Hospital (MRRH). You are assigned to take the lead role in establishing an isolation ward with ICU facility for Covid-19 patients. You have to complete the task within a month's time. Answer the following questions based on the scenario."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. List the medical equipments required for both the OTs.", 10,
       [("Common to both OTs: operating table, OT lights (ceiling, with satellite), anaesthesia machine with vaporisers, ventilator, multiparameter monitor (ECG, SpO2, NIBP, EtCO2, temperature), electrosurgical (diathermy) unit, suction machines, defibrillator, infusion/ syringe pumps, patient warmer, instrument trolleys, autoclave/ sterilisation, pendants/ medical gas outlets, laryngoscope/ difficult-airway kit, X-ray viewer/ PACS display", 6),
        ("Ob-gyn OT specific: obstetric/ gynaecology table with leg holders (lithotomy), neonatal resuscitation unit/ infant warmer, neonatal suction and bag-mask, CTG/ fetal monitor, vacuum extractor, gynaecological laparoscopy tower/ hysteroscope, colposcope; General OT specific: general operating table with accessories, laparoscopy tower (camera, light source, insufflator), C-arm (as needed), harmonic/ vessel-sealing device", 4)],
       "Equipment for both OTs: operating table; ceiling-mounted OT lights (main and satellite); anaesthesia workstation with vaporisers, ventilator and gas monitoring; multiparameter patient monitors (ECG, SpO2, NIBP, invasive pressure, EtCO2, temperature); electrosurgical (diathermy) unit; wall and portable suction; defibrillator; infusion and syringe pumps; patient and fluid warmers; laryngoscopes and difficult-airway trolley; medical gas pendants (O2, N2O, air, vacuum, AGSS); instrument trolleys and sterile instrument sets; X-ray film viewer or PACS monitor; UPS and isolated power. Ob-gyn OT in addition: obstetric/gynaecology table with lithotomy leg supports; neonatal resuscitation unit (radiant infant warmer, neonatal bag-mask, suction, oxygen); fetal monitor (CTG); vacuum extractor; gynaecological laparoscopy tower and hysteroscope; colposcope. General surgery OT in addition: general operating table with orthopaedic/ neuro accessories as needed; laparoscopy tower (camera, light source, CO2 insufflator, monitor); vessel-sealing or harmonic scalpel; mobile C-arm image intensifier."),
    it("2. What will you ask the users while preparing the technical specification list?", 5,
       [("Clinical needs: procedures and case load, patient types (adult/ obstetric/ neonatal, obese), features and accessories needed, compatibility with existing equipment/ consumables", 3),
        ("Practical issues: space and utilities (power, gases), users' skills/ training needs, budget and priorities, preferences/ problems with current models, maintenance and service support", 2)],
       "I would ask the surgeons, anaesthetists and OT nurses: which procedures will be done and how many per day; which patients (adult, obstetric, obese, paediatric/neonatal); which functions and accessories are essential and which are optional (e.g. table positions, motorised or manual, radiolucent top for C-arm, light intensity and camera); which existing equipment and consumables the new items must be compatible with; what problems they had with current equipment; what space, power and gas outlets are available; what training they need; and the budget and priority of each item. This lets me write specifications that are needs-based, not brand-based."),
    it("3. Consider you have asked the necessary questions for preparing the technical specification. Prepare a detailed technical specification for: (i) ob-gyn operating bed (7 marks) (ii) general operating bed (7 marks) (iii) OT light (6 marks)", 20,
       [("(i) Ob-gyn table: electro-hydraulic/ manual, height range ~ 650-1000 mm, Trendelenburg/ reverse (±25°), lateral tilt, back and leg section movement, lithotomy leg holders/ stirrups, removable leg section with drainage tray, safe working load (e.g. ≥ 200 kg), antistatic radiolucent mattress, stainless steel/ corrosion-resistant, battery backup, castors with brakes, remote control; standards, warranty, training, spare parts", 7),
        ("(ii) General table: multi-section top (head, back, seat, leg), motorised electro-hydraulic with handset and override, height range, Trendelenburg ±25-30°, lateral tilt ±20°, kidney bridge, longitudinal slide, radiolucent top for C-arm, load ≥ 250 kg, accessories (arm boards, anaesthesia screen, shoulder/ body supports), battery, mattress, IEC 60601 safety, CE/ FDA", 7),
        ("(iii) OT light: LED, double dome (main + satellite), central illuminance ~ 140,000-160,000 lux, colour temperature ~ 4000-5000 K adjustable, CRI ≥ 95, low heat at the field, adjustable field size, depth of illumination, shadow dilution, sterilisable handle, ceiling mount with arms, intensity control, emergency battery, optional camera, life of LEDs, warranty/ service", 6)],
       "(i) Ob-gyn operating table: electro-hydraulic (with manual/ battery backup) table with handset control; height adjustable about 650-1000 mm; Trendelenburg and reverse Trendelenburg about ±25°; lateral tilt about ±15-20°; adjustable back section and removable or folding leg section; lithotomy leg holders (Goepel or candy-cane stirrups) with padding; stainless-steel drainage/ collection tray; safe working load at least 200 kg; radiolucent top; antistatic, waterproof, easy-to-clean mattress; corrosion-resistant stainless-steel frame; castors with central brakes; accessories (arm boards, anaesthesia screen, shoulder supports); compliance with IEC 60601-1 and CE/ FDA; warranty, user training, spare parts and service support. (ii) General operating table: motorised electro-hydraulic table with handset and back-up control panel; multi-section top (head, back, seat, leg sections) with kidney bridge; height about 650-1050 mm; Trendelenburg ±25-30°; lateral tilt ±20°; longitudinal slide for C-arm access; radiolucent top; safe working load at least 250 kg; battery operation for a full day; accessories - arm boards, head rest, body and shoulder supports, anaesthesia screen, leg plates; pressure-relieving antistatic mattress; IEC 60601 safety; warranty and service. (iii) OT light: ceiling-mounted LED light with main and satellite domes on balanced arms; central illuminance about 140,000-160,000 lux each; adjustable colour temperature about 4,000-5,000 K; colour rendering index at least 95; low heat at the surgical field; adjustable light-field diameter; good depth of illumination and shadow dilution; autoclavable sterile handle; intensity control on the dome and wall panel; battery or emergency supply; LED life over 40,000 hours; optional HD camera; compliance with IEC 60601-2-41; warranty and service."),
    it("4. What are the most common types of operating rooms available in modern hospitals? (9 marks) What are the specifications to be considered as a biomedical engineer while planning for an OT? (6 marks)", 15,
       [("Types: general OT, specialised OTs (cardiothoracic, neuro, orthopaedic, ob-gyn, ENT/ eye), modular OT, hybrid OT (integrated imaging), integrated/ digital OT (video, PACS), minimally invasive/ laparoscopic, day-care/ ambulatory, emergency/ trauma OT - explained", 9),
        ("Planning specifications: size/ layout and zoning (clean/ sterile flow), HVAC with HEPA filters, positive pressure, air changes (≥ 20/h), temperature and humidity, medical gas pipeline and outlets, electrical (isolated power, UPS/ generator, earthing, enough sockets), lighting, pendants, antistatic floors, infection control surfaces, equipment list and integration, AGSS, safety standards", 6)],
       "Common types: (1) general (conventional) OT for general surgery; (2) specialised OTs - cardiothoracic, neurosurgery, orthopaedic (with laminar flow), ob-gyn, ENT and ophthalmic; (3) modular OT - prefabricated wall and ceiling panels, seamless and easy to clean, with integrated pendants and laminar air flow; (4) hybrid OT - a theatre with fixed imaging (angiography C-arm, CT or MRI) for combined surgical and interventional procedures; (5) integrated/digital OT - video routing, PACS and recording integrated on a central control system; (6) minimally invasive (laparoscopic/ endoscopic) suites; (7) day-care (ambulatory) OTs; (8) emergency/trauma OTs. Planning specifications: adequate size (about 36-42 m² for a general OT, more for hybrid) and layout with zoning and one-way clean/dirty flow; HVAC with HEPA filtration, positive pressure, at least about 20 air changes per hour, temperature about 18-24 °C and humidity about 40-60%; medical gas pipeline (O2, N2O, medical air, vacuum, AGSS) with alarms and pendants; reliable electrical supply - isolated power, earthing and equipotential bonding, UPS and generator back-up, enough sockets; OT lights and general lighting; antistatic, seamless floors and cleanable walls; space and utilities for each piece of equipment and future integration; compliance with relevant standards and infection control."),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. What are the requirements you should consider while establishing the facility? Why is there a need for a separate ICU facility for Covid-19 patients?", 10,
       [("Requirements: suitable location/ separate entrance, negative-pressure rooms or exhaust ventilation (≥ 12 air changes/h), anterooms/ donning-doffing areas, zoning (red/ yellow/ green), bed spacing, oxygen supply (pipeline/ concentrators/ cylinders, PSA), reliable power with back-up, equipment list, HR and training, IPC supplies (PPE), waste management, communication, budget/ procurement within a month", 6),
        ("Separate ICU needed: highly infectious airborne/ droplet spread - protect other patients and staff, aerosol-generating procedures, special ventilation and dedicated equipment/ staff, cohorting, high oxygen demand, continuity of other ICU services", 4)],
       "Requirements: a suitable, separate location with its own entrance and clear zoning (clean, buffer and contaminated zones) and donning/doffing areas; negative-pressure isolation rooms or mechanical exhaust ventilation with enough air changes (about 12 per hour or more) and HEPA-filtered exhaust; bed spacing of at least about 2 m; a reliable oxygen supply (pipeline from a PSA plant or manifold, cylinders and concentrators) and medical air and suction; reliable electricity with UPS and generator back-up and enough sockets per bed; the equipment for each ICU bed; trained staff and rosters; infection prevention and control supplies (PPE, hand-hygiene stations, disinfectants); biomedical waste management; communication and monitoring systems; procurement, installation and testing of equipment and user training within the one-month timeline. A separate COVID-19 ICU is needed because the virus spreads by droplets and aerosols, especially during aerosol-generating procedures such as intubation and non-invasive ventilation; isolating these patients protects other critically ill patients and staff, allows cohorting with dedicated staff, equipment and ventilation, handles the very high oxygen demand of COVID patients, and keeps the regular ICU running for non-COVID patients."),
    it("2. Compile a list of medical equipments required in the ICU facility at the isolation ward.", 10,
       [("Per bed: ICU bed (electric, with pressure-relief mattress), ICU ventilator, multiparameter monitor, infusion and syringe pumps, oxygen flowmeters/ humidifiers, suction, high-flow nasal cannula/ NIV (CPAP/ BiPAP)", 6),
        ("Shared: central monitoring station, defibrillator/ crash cart, ABG analyser, portable X-ray/ ultrasound, video laryngoscope/ intubation kit, transport ventilator and monitor, ECG machine, oxygen concentrators/ cylinders, patient warmers, bedside glucometer, autoclave/ disinfection equipment, PPE", 4)],
       "For each ICU bed: electric ICU bed with pressure-relieving mattress; ICU ventilator (invasive and non-invasive modes); multiparameter monitor (ECG, SpO2, NIBP, IBP, EtCO2, temperature); infusion pumps and syringe pumps; oxygen flowmeters with humidifiers; high-flow nasal oxygen device or CPAP/BiPAP; wall or portable suction; bedside pulse oximeter. Shared in the unit: central monitoring station; defibrillator and crash cart; arterial blood gas and electrolyte analyser; portable X-ray and ultrasound machines; video laryngoscope and airway kits; transport ventilator and transport monitor; 12-lead ECG machine; oxygen concentrators and cylinders as back-up; glucometers; blood and fluid warmers; patient warming device; dialysis machine if possible; disinfection and sterilisation equipment; PPE."),
    it("3. Draw a complete block diagram of ventilator with compressor.", 20,
       [("Gas supply blocks: air compressor (intake filter, compressor, cooler/ dryer, reservoir), oxygen supply (pipeline/ cylinder), pressure regulators, inlet filters/ water traps", 5),
        ("Gas mixing (blender/ proportional valves for FiO2) and inspiratory flow control valve, safety/ pressure relief valve", 4),
        ("Patient circuit: inspiratory limb, humidifier, Y-piece/ patient, expiratory limb, exhalation valve (PEEP), expiratory filter/ flow sensor", 5),
        ("Control and monitoring: microprocessor control unit, user interface/ display, pressure, flow and O2 sensors, alarms, power supply with battery; correct arrows/ labels and brief explanation", 6)],
       "Block diagram (drawn and labelled with arrows for gas flow and signal lines): Room air → intake filter → air compressor (motor-driven) → aftercooler/ water trap → reservoir tank → air pressure regulator → inlet check valve. Oxygen pipeline or cylinder → oxygen regulator → filter/ check valve. Both gases → gas blender / proportional solenoid valves (sets FiO2) → inspiratory flow control valve → safety (over-pressure) and anti-asphyxia valve → inspiratory limb → heated humidifier → Y-piece → patient (endotracheal tube or mask) → expiratory limb → expiratory filter → expiratory flow sensor → exhalation valve (controls PEEP) → room. Control and monitoring: microprocessor control unit receives settings from the user interface (touch screen, knobs: mode, tidal volume, rate, I:E ratio, PEEP, FiO2, pressure limits) and feedback from pressure sensors, inspiratory and expiratory flow sensors and an oxygen sensor; it drives the flow and exhalation valves and shows waveforms and values on the display; the alarm system warns of high/low pressure, disconnection, apnoea, low FiO2, gas supply or power failure. Power supply: mains with internal battery back-up. Explanation: the compressor provides medical-grade air where there is no pipeline air; air and oxygen are mixed to the set FiO2, delivered under control during inspiration, and the exhalation valve opens during expiration while keeping PEEP."),
    it("4. What is medical equipment inventory? Why is it important to have an inventory at the hospital during situations like coronavirus pandemic? Write in detail its advantages and disadvantages, if any.", 10,
       [("Definition: complete, up-to-date record (register/ database) of all medical equipment - ID/ asset number, name, make, model, serial number, location, department, date of installation, cost, warranty, supplier, status, maintenance history", 2),
        ("Importance in a pandemic: know quickly what is available and working (ventilators, oxygen concentrators, monitors), redistribute between wards/ hospitals, identify gaps for procurement/ donations, plan maintenance and spare parts, track donated equipment, report to the ministry", 4),
        ("Advantages: planning and budgeting, preventive maintenance scheduling, reduced downtime, recalls, accountability/ prevents loss, replacement planning; Disadvantages/ challenges: time and staff to keep updated, cost of software/ training, wrong data if not updated, data security", 4)],
       "A medical equipment inventory is a complete and up-to-date record of all medical equipment in the hospital, usually in a computerised maintenance management system, with each item's asset/ID number, name, make, model, serial number, location and department, supplier, date of purchase and installation, cost, warranty, condition/status and maintenance history. Importance during a pandemic like COVID-19: the hospital can quickly see how many ventilators, oxygen concentrators, monitors, pulse oximeters and infusion pumps it has and whether they work; equipment can be redistributed to the isolation ward or other hospitals; gaps can be identified for urgent procurement or donations; preventive maintenance and spare parts can be planned so critical items do not fail; donated equipment can be tracked; and accurate reports can be sent to the Ministry. Advantages: better planning and budgeting; scheduling of preventive maintenance and calibration; less downtime; easy tracing of items for recalls and safety alerts; accountability and prevention of loss; data for replacement and disposal decisions; supports accreditation. Disadvantages/challenges: needs staff time and discipline to keep it updated; cost of software, computers and training; incomplete or outdated data can mislead decisions; data must be backed up and secured."),
])
PATTERN = STANDARD
