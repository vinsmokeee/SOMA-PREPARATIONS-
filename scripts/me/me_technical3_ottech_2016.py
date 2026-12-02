"""ME Technical Paper III (Subject Specialisation Paper), OT Technologist (Operation Theatre), BCSE 2016 (2 October 2016) -
real paper (PDF sent by the founder). The paper is headed 'OT Technology' and is operation theatre/ anaesthesia content,
so it goes under the same entry as the 2023 and 2025 OT papers ('occupational-therapy-technology'). It is ADDED to the
pattern.
Re-laid to the 2025 layout (the latest): Part I 50 MCQ; Part II 3 short answers x 10; Section B either Case I or II x 20.
- Part II: the 2016 paper had four short answers x 5, each with two parts. Short answers 1 (ECG) and 2 (ETT
  confirmation, EtCO2) are re-marked 5 -> 10 (6 + 4 and 4 + 6); short answers 3 (parameters monitored, hypothermia in an
  anaesthetised child) and 4 (machine check, safety mechanisms) are merged into short answer 3, parts a)-d), 2.5 each.
- Case 1 (four questions a-d, 10/10/15/15 = 50) re-marked to 20: 4/4/6/6. Case 2 (eight questions a-h,
  10/5/5/5/10/5/5/5 = 50) re-marked to 20: 4/2/2/2/4/2/2/2. Case questions are numbered 1., 2., ... instead of the
  paper's a), b), ... (sub-parts inside a case are not lettered).
Part I has 27 MCQs (25 real + 2 new); the OT pattern asks 50 per mock - not padded with invented questions (the mocks
draw from the whole OT pool).
Repeats (dropped, not padded): MCQ 3 (ETT size = internal diameter) = 2025 MCQ 25; MCQ 22 (vaporiser knocked over) =
2023 MCQ 44 (same words); MCQ 29 (machine left with oxygen flowing all weekend -> change the CO2 absorbent) = 2023 MCQ 29
(Monday morning, oxygen flowing since Thursday).
Similar topics kept as different questions: MCQ 7 (name of the cricoid-pressure manoeuvre) beside 2023 MCQ 18 (what
Sellick's manoeuvre involves - asked the other way round); MCQ 9 (what a pulse oximeter shows) beside 2025 MCQ 14 (NOT
true of pulse oximetry); MCQ 26 (negative-pressure leak test) - the only similar live item is a NEW question Claude wrote
(2023 N10), so the real RCSC item is kept; MCQ 21 (soda lime products) beside 2023 MCQ 4 (soda lime composition); Case 2
Q6/Q7 (Spaulding classes, semi-critical items) beside live Spaulding MCQs.
Replaced by new MCQs (marked new): 20 ('uvula cannot be visualised' fits class III in the original Mallampati grading
(soft palate only) but class IV in the Samsoon-Young modification - two defensible keys), 28 (second-stage O2 regulator
outlet pressure differs by machine maker: about 12-16 psig, so no single key).
Fixed/ clarified: MCQ 15 stem starts 'In the United States,' (the rule-maker named, the US Department of
Transportation, is American); MCQ 23 stem reads 'circle (semi-closed) breathing system' (the circle system has two
unidirectional valves); MCQ 9 option d 'Total' (printed 'potal').
Figures (cropped from the paper): MCQ 13 capnogram (/papers/me/tech3-ottech-2016-capnogram-q13.png: first breath normal
square wave, then a slanted upstroke 'shark-fin' shape - obstruction, key d kinked tube; the hand-written y-axis label reads
'PaCO2' with a scale 0-40 and is kept as printed) and MCQ 25 capnogram (/papers/me/tech3-ottech-2016-capnogram-q25.png:
a few small, falling waves fading to near zero - oesophageal intubation).
MCQ keys checked: 6 (death from failure to oxygenate, not failure to intubate - Difficult Airway Society guidance), 19 and
24 (intermediate/ pipeline-pressure parts vs low-pressure flowmeters and common gas outlet - Morgan and Mikhail,
'The anesthesia machine'), 26 (negative-pressure test detects low-pressure leaks in any machine), 27 (check valves prevent
transfilling between cylinders).
Flag for the expert: Case 2 Q1 classes the haemorrhage as ATLS class III (pulse 120, BP 80/40); Case 2 Q3 follows WHO/
national PEP guidance (start within 72 hours, ideally within 2 hours; 28 days).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, OT Technologist): BCSE 2016, batch 1"
GROUP_TAG = "ottech2016"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "occupational-therapy-technology"
ADDS_TO_PAPER = True  # 2025 is the latest OT paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2016 Main Examination, Technical Paper III, OT Technologist", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "OT Technologist"

MCQ = r"""[
{
"n": 1,
"stem": "Which of the following is considered part of the Nasopharynx?",
"opts": [
"Arytenoid folds",
"Nares",
"soft palate",
"mandible"
]
},
{
"n": 2,
"stem": "The “Adam’s apple” is also referred to as the",
"opts": [
"Hyoid",
"Carina",
"Thyroid cartilage",
"Trachea"
]
},
{
"n": 3,
"stem": "The endotracheal tube size refers to the ______________________ in millimeters:",
"opts": [
"length of tube that will pass beyond the vocal chords",
"length",
"internal diameter",
"external diameter"
]
},
{
"n": 4,
"stem": "An unconscious stroke patient has snoring-type breathing. If the sounds persist after repositioning the patient’s head and neck you should",
"opts": [
"ventilate every 5 seconds.",
"suction vigorously.",
"perform the Sellick maneuver.",
"insert an oropharyngeal or nasopharyngeal airway."
]
},
{
"n": 5,
"stem": "___________________ in the spontaneously breathing patient is indicative of partial upper airway obstruction.",
"opts": [
"Tracheal deviation",
"Flushed skin",
"Rales",
"Stridor"
]
},
{
"n": 6,
"stem": "The most likely cause of death during intubation is",
"opts": [
"failure to intubate and obtain airway.",
"failure to put laryngeal mask.",
"failure to insert oropharyngeal airway.",
"failure to oxygenate the patient due to airway block."
]
},
{
"n": 7,
"stem": "The procedure of compressing cricoid cartilage posteriorly against vertebral bodies during intubation is called",
"opts": [
"Valsava maneuver",
"Sellick maneuver",
"Heimlich maneuver",
"Leopold’s maneuver"
]
},
{
"n": 8,
"stem": "Which of the following statement about the mean arterial pressure is true?",
"opts": [
"MAP above 80 mmHg is necessary for coronary and brain perfusion.",
"MAP pressure is the difference between systolic and diastolic pressure.",
"MAP is calculated as ( 2 x diastolic plus systolic) divided by 3.",
"MAP is the sum of diastolic and systolic pressure."
]
},
{
"n": 9,
"stem": "Pulse oximeter indicates the",
"opts": [
"percentage oxygen dissolve in the plasma.",
"percentage of oxygen combined to the haemoglobin.",
"percentage of oxygen that is present in blood.",
"potal of oxygen dissolved in plasma and combined to Hb."
]
},
{
"n": 10,
"stem": "The outer meningeal layer is called the",
"opts": [
"Dura mater",
"Arachnoid membrane",
"Pia mater",
"Subarachnoid space"
]
},
{
"n": 11,
"stem": "A protein that bonds oxygen to the red blood cells is called",
"opts": [
"globulin",
"albumen",
"Platelet",
"Hemoglobin"
]
},
{
"n": 12,
"stem": "The only vein in the body that carries oxygenated blood is",
"opts": [
"Superior vena cava",
"Inferior vena cava",
"Pulmonary veins",
"Coronary veins"
]
},
{
"n": 13,
"stem": "Which situation explains the following capnogram?",
"opts": [
"Hypoventilation",
"Incompetent expiratory valve",
"Esophageal intubation",
"Kinked endotracheal tube"
]
},
{
"n": 14,
"stem": "The second heart sound occurs when the",
"opts": [
"Aortic and pulmonic valves open.",
"Aortic and pulmonic valves close.",
"Mitral and tricuspid valves open.",
"Mitral and tricuspid valves close."
]
},
{
"n": 15,
"stem": "The requirements for manufacturing and transportation of medical gas cylinders are set by the",
"opts": [
"Department of Transportation",
"Occupational Safety and Health Administration",
"Food and Drug Administration",
"American National Standards Institute"
]
},
{
"n": 16,
"stem": "The most effective method of keeping the adult patient warm is the",
"opts": [
"heated humidifier.",
"heating blanket.",
"forced air warmer (Bair hugger).",
"heating lamp."
]
},
{
"n": 17,
"stem": "The purpose of unidirectional valves in the circle system is to",
"opts": [
"protect the patient from a build-up of positive pressure.",
"protect the patient from a negative pressure",
"prevent disconnect.",
"prevent rebreathing of exhaled gases."
]
},
{
"n": 18,
"stem": "What will disinfect the laryngoscope blade after intubating a HIV-infected patient?",
"opts": [
"Hexachlorophene",
"Alcohol",
"Glutaraldehyde",
"Soap"
]
},
{
"n": 19,
"stem": "Which of the following components of the gas machine is not under intermediate pressure?",
"opts": [
"The ventilator power inlet",
"Flush valve",
"Flowmeter tubes",
"Oxygen pressure-failure device"
]
},
{
"n": 20,
"stem": "When the uvula cannot be visualized, the patient is considered Mallampati class",
"opts": [
"I",
"II",
"III",
"IV"
]
},
{
"n": 21,
"stem": "In the reaction of CO2 with soda lime, the final products are",
"opts": [
"Bicarbonates.",
"Carbonic acids.",
"Hydroxides.",
"Carbonates."
]
},
{
"n": 22,
"stem": "If a vaporizer accidentally gets knocked over and then used, would the concentration to the patient read differently than dialed?",
"opts": [
"The patient only receives what is dialed.",
"The patient concentration would be greater.",
"The patient concentration would be less.",
"The patient will not receive any inhalational agent."
]
},
{
"n": 23,
"stem": "How many unidirectional valves does the semi closed anesthetic breathing system have?",
"opts": [
"One",
"Two",
"Three",
"Four"
]
},
{
"n": 24,
"stem": "Which of the following gas machine components is not exposed to intermediate, pipeline pressure (50 psig)?",
"opts": [
"Pipeline inlets",
"Common gas outlet",
"Oxygen flush valve",
"Ventilator driving inlet"
]
},
{
"n": 25,
"stem": "The Capnograph shown below is most consistent with",
"opts": [
"Pulmonary embolism",
"Esophageal intubation",
"Cardiogenic oscillation",
"External chest compression"
]
},
{
"n": 26,
"stem": "Which of the following methods can be used to detect all leaks in the low-pressure circuit of any contemporary anesthesia machine?",
"opts": [
"Oxygen flush test",
"Common gas outlet occlusion test",
"Traditional positive-pressure leak test",
"Negative-pressure leak test"
]
},
{
"n": 27,
"stem": "Which of the following valves prevents transfilling between compressed-gas cylinders?",
"opts": [
"Fail-safe valve",
"Pressure-sensor shutoff valve",
"Adjustable pressure-limiting valve",
"Check valve"
]
},
{
"n": 28,
"stem": "The second-stage O2 pressure regulator delivers a constant O2 pressure to the rotameters of",
"opts": [
"4 psi",
"8 psi",
"16 psi",
"32 psi"
]
},
{
"n": 29,
"stem": "If the anesthesia machine is discovered Monday morning having run with 5 L/min of oxygen all weekend long, the most reasonable course of action to take before administering the next anesthetic would be",
"opts": [
"turn machine off for 30 minutes before induction.",
"avoid use of sevoflurane.",
"change the CO2 absorbent.",
"administer 100% oxygen for the first hour of the next case."
]
},
{
"n": 30,
"stem": "The device on anesthesia machines that most reliably detects delivery of hypoxic gas mixtures is the",
"opts": [
"Fail-safe valve",
"O2 analyzer",
"Second-stage O2 pressure regulator",
"Proportion-limiting control system"
]
}
]"""

FIX = {
    9: {"opts": ["percentage oxygen dissolved in the plasma.", "percentage of oxygen combined to the haemoglobin.", "percentage of oxygen that is present in blood.", "total of oxygen dissolved in plasma and combined to Hb."]},
    13: {"image": "/papers/me/tech3-ottech-2016-capnogram-q13.png"},
    15: {"stem": "In the United States, the requirements for manufacturing and transportation of medical gas cylinders are set by the"},
    23: {"stem": "How many unidirectional valves does the circle (semi-closed) anaesthetic breathing system have?"},
    25: {"image": "/papers/me/tech3-ottech-2016-capnogram-q25.png"},
}
KEY = {
    1: ("c", "The upper surface of the soft palate forms the floor of the nasopharynx; the nares belong to the nose and the arytenoids to the larynx."),
    2: ("c", "The Adam's apple is the laryngeal prominence of the thyroid cartilage."),
    4: ("d", "If snoring persists after head tilt/ jaw thrust, the tongue is still obstructing: insert an oropharyngeal or nasopharyngeal airway."),
    5: ("d", "Stridor (noisy, high-pitched breathing) signals partial upper airway obstruction."),
    6: ("d", "Patients die from failure to oxygenate, not from failure to intubate - oxygenation by any means comes first."),
    7: ("b", "Backward pressure on the cricoid cartilage to compress the oesophagus is Sellick's manoeuvre (cricoid pressure)."),
    8: ("c", "MAP ≈ (2 x diastolic + systolic) / 3; a MAP of about 60-65 mmHg usually maintains organ perfusion."),
    9: ("b", "SpO2 is the percentage of haemoglobin saturated with oxygen, not dissolved oxygen."),
    10: ("a", "Dura mater is the tough outer meningeal layer; arachnoid and pia mater lie inside it."),
    11: ("d", "Haemoglobin in red cells binds and carries oxygen."),
    12: ("c", "After birth, the pulmonary veins carry oxygenated blood from the lungs to the left atrium."),
    13: ("d", "Slanted upstroke (shark-fin) with a normal baseline = expiratory obstruction, e.g. a kinked tube; hypoventilation raises the plateau, a faulty expiratory valve raises the baseline."),
    14: ("b", "S2 ('dub') is closure of the aortic and pulmonary valves."),
    15: ("a", "In the USA, the Department of Transportation (DOT) regulates the manufacture and transport of gas cylinders."),
    16: ("c", "Forced-air warming (e.g. Bair Hugger) is the most effective way to prevent intra-operative hypothermia."),
    17: ("d", "The inspiratory and expiratory unidirectional valves keep gas flowing one way so exhaled CO2 is not rebreathed."),
    18: ("c", "Laryngoscope blades are semi-critical items: high-level disinfection, e.g. 2% glutaraldehyde (HIV is easily killed)."),
    19: ("c", "Flowmeter tubes are in the low-pressure system; the ventilator power inlet, flush valve and fail-safe device are at intermediate (pipeline) pressure."),
    21: ("d", "CO2 reacts with water and hydroxides to form carbonates (CaCO3, Na2CO3), water and heat."),
    23: ("b", "A circle system has two unidirectional valves: one inspiratory and one expiratory."),
    24: ("b", "The common gas outlet is downstream of the flowmeters and vaporisers (low pressure); the others are at pipeline pressure."),
    25: ("b", "A few small, falling CO2 waves that fade to near zero are typical of oesophageal intubation."),
    26: ("d", "The negative-pressure (suction bulb) leak test detects low-pressure circuit leaks on any machine, even with check valves."),
    27: ("d", "Check valves in the yokes prevent gas transfilling from one cylinder into another (or into an empty one)."),
    30: ("b", "Only an oxygen analyser measures the actual oxygen concentration delivered, so it reliably detects a hypoxic mixture."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "In airway assessment of an adult, a thyromental distance of less than about 6 cm suggests",
            ["Possible difficult laryngoscopy and intubation", "Easy intubation", "A full stomach", "Need for a larger endotracheal tube"], "a",
            "A short thyromental (Patil) distance (< 6-6.5 cm) means little space to displace the tongue, predicting difficult laryngoscopy."),
    new_mcq(2, T, "A nitrous oxide cylinder pressure gauge does not show how full the cylinder is until it is nearly empty because",
            ["Nitrous oxide is stored partly as a liquid, so the pressure stays constant until the liquid is used up", "The gauge is calibrated only for oxygen",
             "Nitrous oxide is stored at very low pressure", "The cylinder has no pressure regulator"], "a",
            "N2O is a liquid in the cylinder (below its critical temperature); the vapour pressure stays about 52 bar until the liquid is gone, so contents are judged by weight."),
]
Q += [
    saq(1, T, """On the electrocardiogram (ECG):
a) Draw a neat diagram of a normal ECG and label its parts. (6 marks)
b) How will you calculate the heart rate from an ECG tracing? (4 marks)""",
        [("a) Correct diagram of one complex with labels: P wave, PR interval/ segment, QRS complex (Q, R, S), ST segment, T wave (U wave), QT interval, isoelectric baseline", 4),
         ("a) Meaning and normal values: P = atrial depolarisation; PR 0.12-0.20 s; QRS = ventricular depolarisation < 0.12 s; T = ventricular repolarisation; QTc about < 0.44 s", 2),
         ("b) Paper speed 25 mm/s: small square 0.04 s, large square 0.2 s; regular rhythm: HR = 300 / number of large squares between two R waves, or 1500 / number of small squares", 3),
         ("b) Irregular rhythm: count QRS complexes in a 6-second strip (30 large squares) x 10; worked example", 1)],
        """a) A normal ECG complex (lead II) drawn on a flat isoelectric baseline: a small rounded upward P wave; a short flat PR segment; the QRS complex - a small downward Q, a tall sharp upward R and a downward S; a flat ST segment; a broad rounded upward T wave; sometimes a small U wave. Intervals labelled: PR interval (start of P to start of QRS, 0.12-0.20 s), QRS duration (less than 0.12 s), QT interval (start of QRS to end of T, corrected QT about 0.36-0.44 s) and the R-R interval. Meaning: P wave = atrial depolarisation; PR interval = conduction through the AV node; QRS = ventricular depolarisation (atrial repolarisation is hidden in it); ST segment = early ventricular repolarisation (should be at the baseline); T wave = ventricular repolarisation.
b) Standard paper speed is 25 mm/s, so one small square (1 mm) = 0.04 s and one large square (5 mm) = 0.2 s; 300 large squares = 1 minute. For a regular rhythm: heart rate = 300 / number of large squares between two consecutive R waves (e.g. 4 large squares → 75 beats/min), or more precisely 1500 / number of small squares between two R waves (e.g. 20 small squares → 75 beats/min). For an irregular rhythm (e.g. atrial fibrillation): count the QRS complexes in a 6-second strip (30 large squares) and multiply by 10 (or in a 10-second rhythm strip and multiply by 6)."""),
    saq(2, T, """On endotracheal intubation:
a) What are the methods of confirming endotracheal tube placement? (4 marks)
b) Write in detail about end-tidal carbon dioxide monitoring. (6 marks)""",
        [("a) Gold standard: sustained EtCO2 waveform (capnography) over several breaths; seeing the tube pass through the cords (direct/ video laryngoscopy)", 2),
         ("a) Supporting signs: bilateral chest rise, equal breath sounds on both sides and none over the epigastrium, misting of the tube, SpO2 maintained, reservoir bag movement, fibreoptic view of rings/ carina, chest X-ray for depth (tip 2-5 cm above carina), oesophageal detector device, ultrasound", 2),
         ("b) Definition and principle: EtCO2 is the CO2 partial pressure at the end of expiration (normal 35-45 mmHg, 2-5 mmHg lower than PaCO2); measured by infrared absorption; mainstream vs sidestream; capnometry (number) vs capnography (waveform)", 2),
         ("b) Normal capnogram phases: I baseline (dead space, zero), II expiratory upstroke, III alveolar plateau (EtCO2 at its end), 0/IV inspiratory downstroke", 2),
         ("b) Uses and abnormal patterns: confirms ETT (oesophageal intubation - no/ fading CO2), disconnection, ventilation adequacy (hypo/ hyperventilation), rebreathing (raised baseline - exhausted absorbent/ valve), obstruction (shark-fin - bronchospasm, kinked tube), malignant hyperthermia (rising), cardiac arrest/ low output/ PE (falling), CPR quality and ROSC", 2)],
        """a) Methods: (1) Capnography - a persistent normal EtCO2 waveform over at least 4-6 breaths is the most reliable confirmation (no trace = oesophageal intubation until proven otherwise); (2) seeing the tube pass between the vocal cords during direct or video laryngoscopy; (3) clinical signs - equal bilateral chest rise and breath sounds in both axillae, no gurgling over the epigastrium, condensation (misting) in the tube, normal reservoir bag movement and compliance, maintained SpO2; (4) fibreoptic bronchoscopy showing tracheal rings and carina; (5) oesophageal detector device or ultrasound of the neck; (6) chest X-ray to check depth (tip about 2-5 cm above the carina, not for placement). Clinical signs alone can mislead.
b) End-tidal CO2 (EtCO2) is the partial pressure of CO2 at the end of expiration, which approximates alveolar CO2; normally 35-45 mmHg (about 4.5-6 kPa), about 2-5 mmHg below arterial PaCO2. Principle: CO2 absorbs infrared light (4.3 µm), so the analyser measures CO2 concentration. Sidestream analysers draw a gas sample (about 50-200 mL/min) to the monitor through a sampling line (watch for water traps and delay); mainstream analysers sit on the airway. Capnometry gives the number; capnography gives the waveform. Normal capnogram: phase I - inspiratory baseline at zero (dead space gas); phase II - rapid expiratory upstroke as alveolar gas arrives; phase III - alveolar plateau, with EtCO2 read at its end; phase 0/IV - rapid inspiratory downstroke. Uses: confirming tracheal intubation; detecting disconnection, apnoea and circuit leaks; judging ventilation (high EtCO2 = hypoventilation, low = hyperventilation); rebreathing (baseline above zero - exhausted soda lime or incompetent valve); airway obstruction or bronchospasm (slanted 'shark-fin' upstroke); a sudden fall in cardiac output, pulmonary embolism or cardiac arrest (sudden drop); malignant hyperthermia (rapid rise); quality of CPR and return of spontaneous circulation (sudden rise). It is an ASA/ international standard monitor for every general anaesthetic."""),
    saq(3, T, """On monitoring and the anaesthesia machine:
a) What are the common parameters monitored during anaesthesia? (2.5 marks)
b) What are the effects of hypothermia in an anaesthetised child? (2.5 marks)
c) Explain the steps of checking the anaesthesia machine at the start of the day. (2.5 marks)
d) Describe the safety mechanisms in the anaesthesia machine. (2.5 marks)""",
        [("a) Continuous presence of trained staff; oxygenation (FiO2, SpO2), ventilation (EtCO2, tidal/ minute volume, airway pressure, disconnection alarm), circulation (ECG, NIBP every 5 min, heart rate), temperature; also urine output, blood loss, neuromuscular block, depth of anaesthesia (BIS), invasive pressures as needed", 2.5),
         ("b) Children lose heat fast (large surface area, little fat, thin skin); effects: shivering/ raised O2 consumption, non-shivering thermogenesis (brown fat) - metabolic acidosis, hypoxaemia, delayed drug metabolism and slow recovery, prolonged neuromuscular block, coagulopathy and bleeding, arrhythmias/ bradycardia, apnoea in neonates, wound infection, hypoglycaemia", 2.5),
         ("c) Check: power and backup battery, gas supplies (pipelines tug test, cylinders full and closed), flowmeters, vaporisers filled and seated, low-pressure leak test, breathing circuit/ CO2 absorbent, high-pressure leak test of circuit, valves, ventilator, APL, suction, scavenging, monitors and alarms, oxygen analyser calibration, airway equipment; record in logbook", 2.5),
         ("d) Safety: pin index and diameter index (gas-specific connectors), colour coding, oxygen failure alarm and fail-safe valve, hypoxic guard/ proportioning system (N2O-O2 link), oxygen flowmeter downstream and fluted O2 knob, oxygen analyser, vaporiser interlock and keyed fillers, pressure relief valves, APL and high-pressure alarms, disconnection alarms, check valves, scavenging", 2.5)],
        """a) Standard monitoring (ASA/ AAGBI): a trained anaesthesia provider present throughout; oxygenation - inspired oxygen (oxygen analyser), pulse oximetry, skin colour; ventilation - capnography (EtCO2), tidal and minute volume, airway pressure and disconnection alarms, chest movement; circulation - continuous ECG, non-invasive blood pressure at least every 5 minutes, heart rate and pulse; temperature. As needed: urine output, blood loss, neuromuscular monitoring (train-of-four), depth of anaesthesia (BIS), invasive arterial and central venous pressure, blood glucose and blood gases.
b) Children (especially neonates and infants) lose heat quickly because of their large surface area relative to weight, thin skin and little subcutaneous fat, and anaesthesia stops their normal responses. Effects of hypothermia: raised oxygen consumption and non-shivering thermogenesis (brown fat), leading to hypoxaemia and metabolic acidosis; bradycardia, arrhythmias and reduced cardiac output; slower drug metabolism, prolonged action of muscle relaxants and delayed recovery; impaired clotting and more bleeding; post-operative apnoea and respiratory depression in neonates; hypoglycaemia; and more wound infection. Prevention: warm theatre, forced-air warmer, warmed fluids, covering the head.
c) Daily machine check (manufacturer and AAGBI checklist): connect to mains power and check the backup battery; check gas supplies - pipelines connected (tug test) at correct pressure, reserve cylinders present, full and turned off; turn on and check flowmeters move smoothly and the hypoxic guard works; check vaporisers are filled, seated and locked, with interlock working; perform the low-pressure leak test (negative-pressure test); check the oxygen flush; check the breathing system - correct circuit, CO2 absorbent fresh, unidirectional valves working, pressure leak test of the circuit (close APL, fill to 30 cmH2O), APL valve works; check the ventilator and its alarms; suction working; scavenging connected; calibrate the oxygen analyser and test all monitors and alarm limits; airway equipment ready; sign the logbook.
d) Safety mechanisms: gas-specific non-interchangeable connections (pin index system for cylinders, diameter index/ NIST for pipelines) and colour coding; oxygen supply failure alarm and fail-safe valve that cuts off nitrous oxide; hypoxic guard (mechanical or electronic N2O-O2 proportioning, minimum about 25% oxygen); oxygen flowmeter placed last (downstream) and a fluted, larger oxygen control knob; oxygen analyser; vaporiser interlock (only one on at a time) and agent-specific keyed fillers; check valves; pressure regulators and relief valves; APL valve and high-airway-pressure and disconnection alarms; scavenging of waste gases."""),
]
for q in Q:
    if q["key"] in ("S1", "S2", "S3"): q["marks"] = 10
C1 = """Case I: Thyroidectomy with an expected difficult airway
A 50-year-old woman with a large goitre has been posted for elective thyroidectomy under general anaesthesia. At the pre-operative check-up she has: BP 130/80 mmHg, pulse 90/min; airway Mallampati grade 3; all routine laboratory results within normal limits. She was classed as ASA II."""
C2 = """Case II: Blunt abdominal injury in a patient with HIV
A 30-year-old driver has been admitted to the emergency ward with a blunt abdominal injury from a motor vehicle accident. The emergency physicians report that he is in shock with intra-abdominal bleeding. He looks pale and sweaty (diaphoretic), with pulse 120/min and blood pressure 80/40 mmHg. An emergency abdominal ultrasound shows fluid collection in the retroperitoneum. His haemoglobin is 8 g/dL. He has received 3 pints of normal saline in the emergency department. His medical record shows that he has HIV and is on antiretroviral therapy. The surgeon on call has planned an emergency laparotomy, and you have been called to assist the anaesthesiologist in managing the patient in the OT."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("ottech2016", 1, T, C1, items=[
    it("1. Describe the ASA classification.", 4,
       [("ASA physical status: I normal healthy; II mild systemic disease; III severe systemic disease; IV severe systemic disease that is a constant threat to life; V moribund, not expected to survive without the operation; VI brain-dead organ donor", 3),
        ("'E' added for emergency surgery; purpose - pre-operative assessment of fitness/ risk, communication; example: this patient ASA II", 1)],
       "The American Society of Anesthesiologists (ASA) physical status classification grades a patient's general health before anaesthesia: ASA I - a normal healthy patient (non-smoker, little or no alcohol); ASA II - mild systemic disease without functional limitation (e.g. controlled hypertension or diabetes, smoker, pregnancy, BMI 30-40, or - as here - a goitre without major effects); ASA III - severe systemic disease with functional limitation (e.g. poorly controlled diabetes or hypertension, COPD, BMI ≥ 40, stable angina, dialysis); ASA IV - severe systemic disease that is a constant threat to life (recent myocardial infarction or stroke, sepsis, severe heart failure); ASA V - a moribund patient not expected to survive without the operation (ruptured aortic aneurysm, massive trauma); ASA VI - a brain-dead patient whose organs are being removed for donation. The suffix 'E' marks emergency surgery (e.g. ASA IIIE). It helps communicate risk and plan anaesthesia, though it does not include the risk of the operation itself."),
    it("2. You have been asked to prepare for a difficult intubation. Describe in detail how you will prepare the difficult intubation/ airway management tray for this case.", 4,
       [("Oxygenation and basics: working suction (two), oxygen source, face masks, oral/ nasal airways, bag-valve-mask, high-flow nasal oxygen", 1),
        ("Laryngoscopes: Macintosh blades of several sizes, McCoy, short handle, video laryngoscope; spare batteries/ bulbs", 1),
        ("Tubes and aids: ETTs of several sizes (smaller and reinforced/ armoured), stylet, gum-elastic bougie, Magill forceps, syringe, tape; supraglottic airways (2nd generation LMA, i-gel, intubating LMA); fibreoptic bronchoscope for awake intubation, local anaesthetic spray", 1),
        ("Rescue: front-of-neck access kit (scalpel, bougie, size 6.0 cuffed tube, cricothyroidotomy set); drugs (induction, suxamethonium/ rocuronium and sugammadex); capnography; difficult airway algorithm (DAS) displayed; trolley checked, extra skilled help available", 1)],
       "Prepare a dedicated difficult airway trolley and check that everything works before the patient arrives: (1) Oxygenation - oxygen supply, face masks of several sizes, oropharyngeal and nasopharyngeal airways, bag-valve-mask, high-flow nasal oxygen if available, and two working suction units with Yankauer suckers. (2) Laryngoscopes - handles (including a short handle for a large neck mass) with Macintosh blades of sizes 3 and 4, a McCoy blade and a video laryngoscope, with spare batteries and bulbs. (3) Tubes and aids - endotracheal tubes in several sizes including smaller ones and reinforced (armoured) tubes, because the goitre may compress or deviate the trachea; stylet, gum-elastic bougie, Magill forceps, 10 mL syringe, lubricant and tube ties. (4) Supraglottic airways - second-generation LMA, i-gel and intubating LMA in suitable sizes. (5) Fibreoptic bronchoscope with light source for awake fibreoptic intubation, local anaesthetic (lignocaine spray, nebuliser), antisialagogue. (6) Emergency front-of-neck access kit - scalpel (no. 10 blade), bougie and size 6.0 cuffed tube, or a cricothyroidotomy set; tracheostomy set and surgeon ready if the trachea is badly compressed. (7) Drugs - induction agents, suxamethonium or rocuronium with sugammadex ready, and resuscitation drugs; capnography connected. Display the Difficult Airway Society algorithm, and have an experienced anaesthetist and an extra assistant present."),
    it("3. Describe in detail the difficult airway assessment, and what is Mallampati grading of the airway?", 6,
       [("History: previous difficult intubation, snoring/ sleep apnoea, stridor, breathing difficulty lying flat, dysphagia, voice change (goitre - tracheal compression, retrosternal extension)", 1),
        ("Examination: LEMON - look externally (short neck, receding jaw, large goitre), evaluate 3-3-2 (mouth opening ≥ 3 fingers, thyromental ≥ 3 fingers/ 6 cm, hyoid-thyroid 2 fingers), Mallampati, obstruction, neck mobility; upper lip bite test, sternomental distance, dentition, tracheal deviation", 2),
        ("Investigations for goitre: neck and chest X-ray/ CT (tracheal deviation or narrowing, retrosternal extension), indirect laryngoscopy/ nasendoscopy for vocal cords, thyroid function (euthyroid)", 1),
        ("Mallampati grading (sitting, mouth wide open, tongue out, no phonation): class I - soft palate, fauces, whole uvula, pillars; II - soft palate, fauces, uvula; III - soft palate and base of uvula; IV - hard palate only (soft palate not seen); III-IV predict difficult intubation; this patient class 3", 2)],
       """Difficult airway assessment:
History - previous difficult intubation or anaesthetic problems; snoring and sleep apnoea; and, with a goitre, symptoms of airway compression: breathlessness or stridor, especially lying flat, difficulty swallowing, voice change (recurrent laryngeal nerve), and a retrosternal goitre.
Examination (LEMON): Look externally - short thick neck, small or receding jaw, large tongue, protruding teeth, beard, obesity, and the size and position of the goitre; Evaluate 3-3-2 - mouth opening at least 3 fingers, thyromental distance at least 3 fingers (about 6 cm), hyoid-to-thyroid at least 2 fingers; Mallampati class; Obstruction - stridor, tracheal deviation or compression by the goitre; Neck mobility - extension at the atlanto-occipital joint. Also the upper lip bite test, sternomental distance (< 12.5 cm), loose teeth, and mask ventilation risk (beard, obesity, no teeth, age > 55, snoring).
Investigations for this goitre: neck and chest X-ray and CT scan to look for tracheal deviation, narrowing and retrosternal extension; indirect laryngoscopy or nasendoscopy to document vocal cord movement before surgery; thyroid function tests to confirm she is euthyroid. Cormack-Lehane grades (I-IV) describe the view actually seen at laryngoscopy.
Mallampati grading: with the patient sitting upright, mouth opened as wide as possible and tongue fully out, without saying 'ah', the observer looks at the visible structures - class I: soft palate, fauces, the whole uvula and the tonsillar pillars; class II: soft palate, fauces and uvula; class III: soft palate and the base of the uvula only; class IV: hard palate only (soft palate not visible). Classes III and IV predict difficult laryngoscopy and intubation, so for this patient (Mallampati 3 with a large goitre) a difficult airway plan - awake fibreoptic or video laryngoscopy with backup and front-of-neck access - is needed."""),
    it("4. What parameters will you monitor in the intra-operative period? Describe the anaesthesia record chart in detail.", 6,
       [("Monitoring: ECG, NIBP (every 3-5 min), SpO2, EtCO2/ capnography, FiO2, airway pressure, tidal/ minute volume, temperature, neuromuscular block, depth of anaesthesia; urine output, blood loss, fluids; for thyroidectomy - nerve integrity monitoring (recurrent laryngeal nerve), watch for thyroid storm (tachycardia, fever), airway pressure/ tube kinking", 2.5),
        ("Record chart contents: patient details, date, procedure, surgeon/ anaesthetist, pre-op assessment (ASA, airway, allergies, fasting, investigations), consent; equipment check", 1),
        ("Intra-op record: time-based chart of vital signs (BP, pulse, SpO2, EtCO2, temperature) every 5 min, drugs with doses and times, airway details (tube size, grade, difficulty), ventilation settings, fluids/ blood given, urine and blood loss, positioning, events/ complications, times of induction, incision, end", 2),
        ("Post-op/ legal: handover to recovery, instructions, signature; legal document, continuity of care, audit", 0.5)],
       """Intra-operative monitoring: continuous ECG (rate, rhythm, ischaemia); non-invasive blood pressure every 3-5 minutes; pulse oximetry; capnography (EtCO2); inspired oxygen and anaesthetic agent concentrations; airway pressure, tidal and minute volume and disconnection alarms (the tube may kink or be compressed during neck surgery); temperature; neuromuscular block (train-of-four) and depth of anaesthesia where available; blood loss, fluids and urine output. Specific to thyroidectomy: recurrent laryngeal nerve monitoring if used, signs of thyroid storm (tachycardia, fever, arrhythmia), and air embolism or bleeding from neck vessels.
The anaesthesia record chart is a legal, time-based document of the whole anaesthetic. It contains: (1) patient identification - name, age, sex, weight, hospital number, date, ward, diagnosis and procedure, names of surgeon and anaesthetist; (2) pre-operative information - ASA grade, airway assessment (Mallampati), allergies, fasting time, investigations, premedication, consent and machine check; (3) the intra-operative record - a grid against time (every 5 minutes) of blood pressure, pulse, SpO2, EtCO2 and temperature using standard symbols; times of induction, intubation, incision, end of surgery and extubation; all drugs given with dose, route and time; airway details (mask, LMA or tube size, laryngoscopy grade, difficulty, cuff); ventilation mode and settings, gas flows and agent; position and pressure-point care; IV lines, fluids and blood products given; blood loss and urine output; events and complications and their treatment; (4) the end of the anaesthetic - condition at transfer, handover to the recovery room, post-operative orders (analgesia, fluids, oxygen, monitoring) and signatures. It provides continuity of care, a legal record and data for audit and research."""),
])
Q += case("ottech2016", 2, T, C2, items=[
    it("1. Define shock and its types. What type of shock is this patient suffering from?", 4,
       [("Definition: acute circulatory failure in which tissue perfusion and oxygen delivery are inadequate for the body's needs, leading to cellular hypoxia and organ dysfunction", 1),
        ("Types: hypovolaemic (haemorrhagic, fluid loss), cardiogenic, distributive (septic, anaphylactic, neurogenic), obstructive (tension pneumothorax, cardiac tamponade, PE)", 1.5),
        ("This patient: hypovolaemic (haemorrhagic) shock from intra-abdominal/ retroperitoneal bleeding - pulse 120, BP 80/40, pale, sweaty, Hb 8; about class III (30-40% blood loss)", 1.5)],
       "Shock is an acute failure of the circulation in which blood flow and oxygen delivery to the tissues are inadequate for their needs, causing cellular hypoxia, anaerobic metabolism (lactic acidosis) and, if not corrected, organ failure and death. Types: (1) hypovolaemic - loss of blood (haemorrhagic) or fluid (burns, diarrhoea, vomiting); (2) cardiogenic - pump failure (myocardial infarction, arrhythmia, cardiomyopathy); (3) distributive - abnormal vasodilatation (septic, anaphylactic, neurogenic shock); (4) obstructive - obstruction to blood flow (tension pneumothorax, cardiac tamponade, massive pulmonary embolism). This patient has hypovolaemic (haemorrhagic) shock from intra-abdominal and retroperitoneal bleeding after blunt trauma: tachycardia 120/min, hypotension 80/40 mmHg, pallor, sweating and Hb 8 g/dL despite 3 pints of saline - about ATLS class III haemorrhage (30-40% of blood volume, roughly 1.5-2 litres). He needs blood transfusion, control of bleeding at laparotomy and careful anaesthesia."),
    it("2. Describe universal precautions.", 2,
       [("Principle: treat blood and body fluids of ALL patients as potentially infectious (HIV, HBV, HCV), regardless of diagnosis", 0.5),
        ("Measures: hand hygiene; PPE (gloves, gown/ apron, mask, eye protection/ face shield) by risk; safe sharps - no recapping, sharps containers; safe handling of linen, waste and spills; cleaning/ disinfection/ sterilisation of equipment; hepatitis B vaccination of staff; post-exposure management", 1.5)],
       "Universal (now called standard) precautions mean treating the blood and body fluids of every patient as potentially infectious for HIV, hepatitis B, hepatitis C and other pathogens, whatever the diagnosis. Measures: hand hygiene before and after every patient contact and after removing gloves; personal protective equipment according to risk - gloves, impervious gown or apron, mask and eye protection or face shield where splashes are likely (as in a trauma laparotomy); safe handling of sharps - no recapping, pass instruments in a tray, dispose immediately into puncture-proof sharps containers; prompt cleaning of blood spills with hypochlorite; safe handling of soiled linen and segregation of waste; correct cleaning, disinfection and sterilisation of equipment; covering cuts; hepatitis B vaccination of all staff; and a clear post-exposure plan."),
    it("3. What will you do if you accidentally get a needle-stick injury with the same needle used on this patient?", 2,
       [("Immediate first aid: let the wound bleed freely, wash with soap and running water (do not scrub, suck or use strong antiseptics/ bleach); splashes - rinse eyes/ mouth with water", 0.5),
        ("Report at once to the in-charge/ infection control; document; assess risk (source known HIV-positive on ART - check viral load, HBV/ HCV status)", 0.5),
        ("Post-exposure prophylaxis: start HIV PEP as soon as possible, ideally within 2 hours and not later than 72 hours, for 28 days; baseline HIV, HBV (anti-HBs), HCV tests; hepatitis B vaccine/ immunoglobulin if not immune", 0.5),
        ("Follow-up testing (about 6 weeks, 3 and 6 months), counselling, safe sex/ no blood donation until cleared, adherence and side-effect monitoring", 0.5)],
       "1. First aid: stop work safely, remove gloves, let the wound bleed freely under running water and wash with soap and water; do not squeeze hard, suck, scrub or apply bleach. 2. Report immediately to the OT in-charge and infection control/ PEP focal person and record the incident (date, time, device, depth, source). 3. Risk assessment: a hollow-bore needle with blood from a known HIV-positive patient is a high-risk exposure; check the source patient's viral load and ART regimen, and his hepatitis B and C status (with consent). 4. Post-exposure prophylaxis: start antiretroviral PEP as soon as possible - ideally within 2 hours, and not later than 72 hours - and continue for 28 days (regimen adjusted if the source has drug resistance); take baseline tests for HIV, hepatitis B (anti-HBs) and hepatitis C; give hepatitis B vaccine and/ or immunoglobulin if not immune. 5. Follow-up: repeat HIV testing at about 6 weeks, 3 months (and 6 months as per protocol), counselling, adherence support and side-effect checks; use condoms and avoid donating blood until cleared."),
    it("4. You are asked to take consent for the surgery and anaesthesia. What will you inform the patient while taking consent?", 2,
       [("Diagnosis and the planned operation (emergency laparotomy) and anaesthesia (general anaesthesia), why they are needed and urgency", 0.5),
        ("Benefits, common and serious risks (bleeding, blood transfusion, infection, organ injury, ICU/ ventilation, death; anaesthetic risks - sore throat, aspiration, awareness, reactions), alternatives and risk of no treatment", 1),
        ("Possible extra procedures (stoma, splenectomy), blood transfusion consent, post-op care, chance to ask questions, right to refuse; HIV status kept confidential", 0.5)],
       "Explain, in language the patient understands (with an interpreter if needed): his diagnosis (internal bleeding after the accident) and the planned emergency laparotomy and general anaesthesia - what they involve and why they are urgent; the expected benefits (stopping the bleeding, saving life); the risks - of surgery (bleeding, need for blood transfusion, infection, injury to bowel or other organs, possible removal of the spleen or a stoma, wound problems, return to theatre) and of anaesthesia (sore throat, nausea, aspiration, drug reactions, awareness, dental injury, need for ventilation in ICU, and the rare risk of death); the alternatives and the consequences of refusing; the need for blood transfusion (separate consent); what to expect after surgery (pain relief, drains, catheter, ICU); that his HIV status will be kept confidential and used only for safe care; and that he can ask questions and is free to refuse. The consent is taken by or with the responsible doctor, documented and signed by the patient and witness."),
    it("5. Describe informed consent and its importance.", 4,
       [("Definition: voluntary agreement by a competent patient to a procedure after being given and understanding adequate information (nature, purpose, benefits, risks, alternatives)", 1),
        ("Elements: disclosure of information, understanding, capacity/ competence, voluntariness (no coercion), decision and authorisation (written/ signed, witness); age of consent/ guardian for minors; emergency exception; can withdraw", 1.5),
        ("Importance: respects autonomy and dignity; ethical and legal requirement - protects patient and staff (without it, treatment can be assault/ negligence); builds trust and cooperation; shared decision-making; documentation", 1.5)],
       """Informed consent is the voluntary permission given by a competent patient (or a legal guardian) for a medical procedure after receiving and understanding adequate information about it.
Elements: (1) disclosure - the nature and purpose of the procedure, expected benefits, material risks, alternatives (including no treatment) and who will perform it; (2) understanding - in the patient's own language, checked by asking questions; (3) capacity - the patient is an adult of sound mind, not confused or heavily sedated (for minors or patients without capacity, a parent or guardian consents); (4) voluntariness - no pressure or coercion; (5) authorisation - documented, usually a signed form with a witness, for a specific procedure; the patient may withdraw at any time. In a life-threatening emergency when the patient cannot consent and no relative is available, doctors may act in the patient's best interests and document why.
Importance: it respects the patient's autonomy, dignity and right to decide about his own body; it is an ethical and legal requirement - treating without valid consent can amount to assault or negligence; it protects both patient and health workers and the hospital; it builds trust and cooperation and helps the patient prepare for and accept outcomes; it supports shared decision-making; and the record serves as evidence in any dispute."""),
    it("6. How do you classify equipment for sterilisation?", 2,
       [("Spaulding classification by infection risk: critical - enter sterile tissue/ vascular system (surgical instruments, needles, implants, catheters) → sterilisation", 1),
        ("Semi-critical - contact mucous membranes or non-intact skin (laryngoscope blades, endoscopes, ETTs, face masks) → high-level disinfection at least; non-critical - contact intact skin (BP cuffs, stethoscopes, laryngoscope handles) → low-level disinfection/ cleaning", 1)],
       "Equipment is classified by the Spaulding classification according to the risk of infection from its use: critical items enter sterile tissue or the vascular system (surgical instruments, needles, cannulae, urinary catheters, implants) and must be sterilised; semi-critical items touch mucous membranes or non-intact skin (laryngoscope blades, endoscopes, endotracheal tubes, airways, face masks, breathing circuits) and need at least high-level disinfection (sterilisation preferred); non-critical items touch only intact skin (blood pressure cuffs, stethoscopes, ECG leads, laryngoscope handles, OT table) and need cleaning with low- or intermediate-level disinfection."),
    it("7. What is meant by semi-critical items?", 2,
       [("Definition: items that come into contact with mucous membranes or non-intact skin but do not normally enter sterile tissue", 1),
        ("Examples and processing: laryngoscope blades, ETTs, oral/ nasal airways, LMAs, face masks, endoscopes, breathing circuits; require high-level disinfection (e.g. 2% glutaraldehyde, OPA, peracetic acid, pasteurisation) or sterilisation, after thorough cleaning", 1)],
       "Semi-critical items are instruments and devices that come into contact with mucous membranes or non-intact skin but do not normally penetrate sterile tissue. Intact mucous membranes resist common spores but are susceptible to other organisms such as bacteria, mycobacteria and viruses. Examples in the OT are laryngoscope blades, endotracheal tubes, oral and nasal airways, laryngeal mask airways, face masks, breathing circuits and endoscopes. After thorough cleaning they need at least high-level disinfection - e.g. 2% glutaraldehyde, ortho-phthalaldehyde, peracetic acid or hydrogen peroxide, or pasteurisation/ thermal washer-disinfectors - or sterilisation if they are heat-stable, or single-use disposable items."),
    it("8. Describe the methods of disinfection of equipment used in the operating room.", 2,
       [("Cleaning first (detergent, water, enzymatic cleaner) to remove organic matter", 0.5),
        ("Physical: boiling (100 °C for 10-20 min), pasteurisation/ thermal washer-disinfector (70-80 °C), UV for surfaces/ air", 0.5),
        ("Chemical: high-level - 2% glutaraldehyde (20 min, longer for TB), OPA, peracetic acid, hydrogen peroxide; intermediate/ low - alcohol 70%, sodium hypochlorite 0.5-1% (blood spills, surfaces), chlorhexidine, phenolics, quaternary ammonium compounds; follow contact time, rinse, PPE", 1)],
       "All disinfection begins with thorough cleaning (detergent or enzymatic cleaner and water, manual or ultrasonic) to remove blood and organic matter. Physical methods: boiling in water at 100 °C for 10-20 minutes (kills vegetative organisms, not reliably spores); pasteurisation or thermal washer-disinfectors at about 70-90 °C for anaesthetic circuits and masks; ultraviolet light for air and surfaces. Chemical methods: high-level disinfectants for semi-critical items - 2% activated glutaraldehyde (about 20 minutes; longer for mycobacteria; 10 hours for sterilisation), ortho-phthalaldehyde, peracetic acid and hydrogen peroxide - followed by rinsing with sterile water; intermediate- and low-level disinfectants for surfaces and non-critical items - 70% alcohol (stethoscopes, laryngoscope handles), sodium hypochlorite 0.5-1% (blood spills, floors and surfaces; 1% for HIV/ HBV-contaminated spills), chlorhexidine, phenolic compounds and quaternary ammonium compounds. Use the right concentration and contact time, with PPE and good ventilation, and keep records."),
])
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 50, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 3, "marks_each": 10, "answer_any": None},
    {"title": "Section B: Case study (answer either Case I or Case II)", "type": "passage", "count": 2, "marks_each": 20, "answer_any": 1},
]
