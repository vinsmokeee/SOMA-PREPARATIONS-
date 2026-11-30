"""ME Technical Paper III (Subject Specialisation Paper), OT Technologist (Operation Theatre), BCSE 2023 - real paper (PDF sent by the founder, 30 Nov 2026).
Re-laid to the 2025 layout (the latest): Part I 50 MCQ; Part II 3 short answers x 10; Section B either Case I or II x 20.
The 2023 paper had four short answers x 5 and cases of 30 marks: short answers 1 and 2 are re-marked to 10, short answers
3 and 4 become parts a) and b) of one 10-mark question; case parts are re-marked to total 20 (Case I 10/5/10/5 -> 7/3/7/3,
Case II 10/5/5/5/5 -> 6/4/4/3/3). Linked to the same entry as the 2025 OT paper ('occupational-therapy-technology').
Figure from the paper: MCQ 1 (Bain circuit photo). Fixed: MCQ 4 options had stray letters; MCQ 49 '2o months' kept as 20 months.
Replaced by new MCQs (marked new): 2, 9, 34 ('all of the above' vs single options both defensible), 3 and 36 (wording
unclear), 5 (outlet pressure - sources differ), 16 (several options are indications), 23 (O-negative lacks A, B and RhD -
two options partly right), 28 (both options garbled), 35 (temperature and moisture both not signs of exhaustion).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, OT Technologist): BCSE 2023, batch 1"
GROUP_TAG = "ottech2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "occupational-therapy-technology"
ADDS_TO_PAPER = True  # 2025 is the latest OT paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, OT Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "OT Technology"

MCQ = r"""[
{
"n": 1,
"stem": "Identify the device",
"opts": [
"Modification of Mapleson A circuit",
"Modification of Mapleson B circuit",
"Modification of Mapleson D circuit",
"Modification of Mapleson C circuit"
]
},
{
"n": 2,
"stem": "The main function of spirometer or respirometer is to",
"opts": [
"measure the exhaled tidal volume.",
"measure the efficiency.",
"monitor how effective of the breathing circuit is.",
"All of the above"
]
},
{
"n": 3,
"stem": "From Essential Features Low oxygen pressure alarm causes",
"opts": [
"Prevent oxygen delivery of less than 21%",
"Rapidly refill or flush the breathing circuit",
"Detect oxygen supply failure at the common gas outlet",
"Prevent hypoxia in the event of proximal gas leak"
]
},
{
"n": 4,
"stem": "Which among the following is correct with respect to the composition of soda lime?",
"opts": [
"Ca (OH)2 94 %",
"B Na (OH)2 94%",
"C K (0H)2 94%",
"D All of the above"
]
},
{
"n": 5,
"stem": "What is the pressure of a gaseous mixture finally delivered to the patient through machine outlet?",
"opts": [
"5-7 PSI",
"6-7 PSI",
"5-6 PSI",
"4-5 PSI"
]
},
{
"n": 6,
"stem": "Which among the following circuits is also called as Jackson and Rees circuit?",
"opts": [
"Circuit D",
"Circuit C",
"Circuit E",
"Circuit F"
]
},
{
"n": 7,
"stem": "MRI compatible cylinders are made up of",
"opts": [
"Molybdenum Steel",
"Chromium",
"Aluminium",
"All of the above"
]
},
{
"n": 8,
"stem": "Half-life of a drug is defined as",
"opts": [
"half way to the expiration date for a drug.",
"the time it takes the body to eliminate 50% of a drug.",
"the dose of drug that is effective in 50% of patients.",
"None of the above"
]
},
{
"n": 9,
"stem": "What is pharmacodynamics?",
"opts": [
"The effect of the drug on the body",
"Drugs acting on a cell",
"Drugs acting on a molecular level",
"All of the above"
]
},
{
"n": 10,
"stem": "Which of the following is TRUE about how blood flows through the heart?",
"opts": [
"RV to RA to pulmonary artery to LV to LA to aorta",
"RA to RV to pulmonary artery to LA to LV to aorta",
"RA to LV to pulmonary artery to LA to LV",
"None of the above"
]
},
{
"n": 11,
"stem": "Which of the following factors DO NOT affect the force of contraction of the heart?",
"opts": [
"The AV node",
"Preload",
"Contractility",
"Drugs"
]
},
{
"n": 12,
"stem": "Beta-blockers can be used to treat",
"opts": [
"Tachycardia",
"Low blood pressure",
"Severe heart failure",
"All of the above"
]
},
{
"n": 13,
"stem": "What is the main muscle of respiration?",
"opts": [
"Diaphragm",
"External intercostal muscle",
"Internal intercostal muscle",
"Sternocleidomastoid"
]
},
{
"n": 14,
"stem": "Which monitor is NOT used to monitor ventilation?",
"opts": [
"End-tidal carbon dioxide",
"Esophageal stethoscope",
"Arterial blood gas",
"Central venous pressure"
]
},
{
"n": 15,
"stem": "When providing moderate sedation for a patient, the anesthesia provider is",
"opts": [
"limited to using only oral medications.",
"expecting the patient to be able to maintain his/her own airway.",
"not required to record frequent vital signs.",
"not required to perform a physical exam prior to the case."
]
},
{
"n": 16,
"stem": "The indications for tracheal intubation include all of the following EXCEPT",
"opts": [
"A full stomach",
"External compression from a mass or bleeding",
"Inadequate spontaneous ventilation",
"General anesthesia for prolonged surgical procedures"
]
},
{
"n": 17,
"stem": "Which is the primary reason to pad peripheral nerves when positioning patients?",
"opts": [
"The pad improves blood flow.",
"The pad limits stretch of the nerve.",
"The pad increases strain on the nerve.",
"The pad distributes point pressure."
]
},
{
"n": 18,
"stem": "You are paged to the operating room and asked to assist in performing Sellick’s maneuver for a rapid sequence induction. This involves",
"opts": [
"applying pressure over the cricoid cartilage.",
"applying pressure over the thyroid cartilage.",
"applying pressure over the hyoid bone.",
"applying pressure over the sternum."
]
},
{
"n": 19,
"stem": "You are asked to assist in transporting a critically ill, intubated patient to the ICU. Which of the following will not be required to be taken during transportation?",
"opts": [
"Transport monitor",
"Full oxygen cylinder",
"Full nitrous cylinder",
"Ambu bag"
]
},
{
"n": 20,
"stem": "The Mallampati score is an assessment of the patient’s",
"opts": [
"Risk of aspiration",
"Risk of anesthesia",
"Ease of intubation",
"None of the above"
]
},
{
"n": 21,
"stem": "ASA standard monitors include all EXCEPT",
"opts": [
"Pulse oximeter",
"Blood pressure",
"Electrocardiogram",
"Radial arterial line"
]
},
{
"n": 22,
"stem": "Which of the following would NOT be required to be available during placement of a routine peripheral nerve block?",
"opts": [
"Ultrasound machine with gel",
"Sterile prep",
"X-ray equipment (e.g., fluoroscopy)",
"Basic monitoring equipment"
]
},
{
"n": 23,
"stem": "Why are O-negative patients considered universal donors?",
"opts": [
"They have a lower hematocrit.",
"They lack Rh (D) antigen.",
"They lack antigens on their cell surfaces.",
"They provide extra factor VII."
]
},
{
"n": 24,
"stem": "Which of the following are health care–related infections?",
"opts": [
"Community-acquired pneumonia",
"Contrast-induced nephropathy",
"Central line–associated sepsis",
"All of the above"
]
},
{
"n": 25,
"stem": "What is the best definition of a pathogen?",
"opts": [
"A microscopic organism that lives in mutual symbiosis with its host",
"Any bacteria, virus, or fungus that is capable of living in the environment without any host",
"A microorganism capable of causing disease",
"Human stem cells that can infect another human"
]
},
{
"n": 26,
"stem": "Which of the following is the process that kills all bacterial life forms, including spores?",
"opts": [
"Disinfection",
"Sterilization",
"Decontamination",
"Sanitation"
]
},
{
"n": 27,
"stem": "Which one of the following is an example of a critical item, according to the Spaulding classification system?",
"opts": [
"Laryngoscope blade",
"Pulse oximeter",
"IV catheter",
"Nasopharyngeal airway"
]
},
{
"n": 28,
"stem": "The use of special filters and single-use breathing circuits are always indicated in patients with",
"opts": [
"Known spongiform encephalopathy infection",
"Proven HIV",
"Both (a) and (b)",
"Both (a) and (c)"
]
},
{
"n": 29,
"stem": "You are scheduled to work at your hospital’s ambulatory surgery center on Monday morning. As you start setting up equipment for the first case, you notice that the anesthesia machine is on and the oxygen is fl owing at 10 L/min. You note that the operating room had not been in use since the previous Thursday when the surgery center was last open. What should you do?",
"opts": [
"Turn off the oxygen. Finish setting out equipment for this room and then continue setting up the rest of the rooms for the day.",
"Turn off the machine and the oxygen. Finish setting out equipment for this room and then continue setting up the rest of the rooms for the day.",
"Do not touch the machine. Finish setting out equipment for this room and then continue setting up the rest of the rooms for the day.",
"Replace the CO2 canister. Finish setting out equipment for this room and then continue setting up the rest of the rooms for the day."
]
},
{
"n": 30,
"stem": "The Pin Index Safety System is designed for which of the following purpose?",
"opts": [
"To prevent the gas hose from one gas to be connected to another",
"To prevent the backflow of gas from one cylinder to another",
"To prevent the placement of gas cylinder onto the wrong yoke",
"To allow the quick release/connection of gas hoses to the machine"
]
},
{
"n": 31,
"stem": "Piped gas pressure should be",
"opts": [
"20–25 psig",
"30–35 psig",
"40–45 psig",
"50–55 psig"
]
},
{
"n": 32,
"stem": "Which of the following statements about filling an isoflurane vaporizer with sevoflurane are TRUE?",
"opts": [
"Agent monitors cannot detect different anesthetic agents.",
"The output of the vaporizer would be unchanged.",
"The output of the vaporizer would change.",
"The vaporizer would not output any vapor."
]
},
{
"n": 33,
"stem": "The majority of modern vaporizers have the following characteristics EXCEPT",
"opts": [
"Agent-specific",
"Variable bypass",
"Temperature compensated",
"In-circuit"
]
},
{
"n": 34,
"stem": "To be an effective anesthesia breathing system, a device must have",
"opts": [
"A large reservoir",
"Low resistance",
"Low dead space",
"All of the above"
]
},
{
"n": 35,
"stem": "Which item is NOT an indication of exhausted CO2 absorbent?",
"opts": [
"Change in color of granules",
"Increase in temperature of absorber",
"Moisture in the circuit",
"Increased inspired CO2"
]
},
{
"n": 36,
"stem": "Which of the following would correctly identify a leak in an oxygen flow tube?",
"opts": [
"Positive-pressure leak check",
"Oxygen analyzer",
"Negative-pressure leak test",
"None of the above"
]
},
{
"n": 37,
"stem": "You are called into a room because of problems with the end-tidal carbon dioxide tracing not going back to a baseline of “0.” Which of the following could cause this?",
"opts": [
"Incompetent expiratory valve",
"Incompetent inspiratory valve",
"Exhausted soda lime granules",
"All of the above"
]
},
{
"n": 38,
"stem": "Which of the following is NOT a feature of ALL common laryngeal airways?",
"opts": [
"Inserted with a blind insertion technique",
"Allows passage of an endotracheal tube through the ventilation channel",
"Has a pharyngeal cuff or balloon to seal the pharynx",
"Intended for semiconscious, unconscious, or anesthetized patients"
]
},
{
"n": 39,
"stem": "To adjust the brightness of the US image, which of the following controls on the US machine should be adjusted?",
"opts": [
"Frequency",
"Focus depth",
"Depth",
"Gain"
]
},
{
"n": 40,
"stem": "At the end of a long operation, a new anesthetist calls you into the operating room. The anesthetist tells you that he is trying to switch volatile anesthetic agents from sevoflurane to Isoflurane but is unable to turn the dial on the isoflurane vaporizer to turn it on. He currently has the sevoflurane vaporizer on. Both vaporizers are noted to be full of medication. The anesthetist wants to know if he needs a new vaporizer. What should you tell the anesthetist?",
"opts": [
"Yes, the anesthetist needs a new vaporizer. You should be able to turn on both vaporizers at the same time to switch medications.",
"Yes, the anesthetist needs a new vaporizer. There must be a leak in the vaporizer as the anesthesia machine has a safety mechanism that prevents the vaporizer from turning on if there is a leak.",
"No, the vaporizer does not need to be replaced. You explain that there is a safety feature on the anesthesia machine that will not let him or her switch volatile anesthetics during an operation.",
"No, the vaporizer does not need to be replaced. You explain that there is a safety feature on the anesthesia machine that will not let more than one vaporizer from being open at a time."
]
},
{
"n": 41,
"stem": "US image formation at its most fundamental level involves a visual representation of the",
"opts": [
"Direct measurement of the natural resonant frequencies of varying tissue compositions averaged over time",
"Indirect measurement of electromagnetic waves emitted by movement of ions across cellular membranes",
"Generation of sound waves by a piezoelectric element, the reflections of which are measured by the element and processed by a computer",
"Direct measurement of microscopic oscillations of molecules, filtered through a white noise generator"
]
},
{
"n": 42,
"stem": "How does an AED differ from a manual external defibrillator?",
"opts": [
"User is provided guidance about whether the cardiac rhythm should be treated with defibrillation.",
"External pacing is automatically started without any user input.",
"Shock is applied without any user input.",
"All of the above."
]
},
{
"n": 43,
"stem": "Prior to the delivery of a defibrillating shock with a manual defibrillator, the device must first be",
"opts": [
"Charged",
"Synced",
"Paced",
"Analyzed"
]
},
{
"n": 44,
"stem": "If a vaporizer accidentally gets knocked over and then used, would the concentration to the patient read differently than dialed?",
"opts": [
"The patient only receives what is dialed.",
"The patient concentration would be greater.",
"The patient concentration would be less.",
"The patient will not receive any inhalational agent."
]
},
{
"n": 45,
"stem": "Head tilt, chin lift and jaw thrust maneuver in opening airway is also called as __________.",
"opts": [
"A1:Triple maneuver",
"Heimlich maneuver",
"Brain maneuver",
"Magill's maneuver"
]
},
{
"n": 46,
"stem": "Procedure 'crackling' of cylinder valve denotes",
"opts": [
"a high pressure in cylinder.",
"escape of extra gases.",
"presence of crack in the cylinder valve.",
"momentarily opening of valve to clear dust in the outlet."
]
},
{
"n": 47,
"stem": "Reserve (emergency) oxygen cylinders on anesthesia machines are of which size?",
"opts": [
"Size E",
"Size B",
"Size C",
"Size A"
]
},
{
"n": 48,
"stem": "Use of “Bodock” in anesthesia machine is",
"opts": [
"To seal between machine outlet and breathing circuit attachment",
"As a seal between small Cylinder and yoke assembly",
"As a seal or sealing washer of gas bottle in Goldman Halothane vaporizer",
"To seal leakage in Tubing"
]
},
{
"n": 49,
"stem": "Hydraulic test of cylinders should be done after",
"opts": [
"2o months",
"5 months",
"60 months",
"10 years"
]
},
{
"n": 50,
"stem": "Glutaraldehyde is effective against which class of organisms?",
"opts": [
"spores",
"viruses",
"Fungi",
"All of the above"
]
}
]"""
FIX = {1: {"stem": "Identify the device shown in the picture.", "image": "/papers/me/tech3-ot-2023-circuit.jpg"},
       4: {"opts": ["Ca(OH)2 94%", "NaOH 94%", "KOH 94%", "All of the above"]},
       45: {"opts": ["Triple manoeuvre", "Heimlich manoeuvre", "Brain manoeuvre", "Magill's manoeuvre"]},
       48: {"stem": "Use of a 'Bodok' seal in the anaesthesia machine is"},
       49: {"opts": ["20 months", "5 months", "60 months", "10 years"]}}
KEY = {
    1: ("c", "A coaxial Bain circuit - a modification of the Mapleson D system."), 4: ("a", "Soda lime is about 94% calcium hydroxide (with NaOH and water)."),
    6: ("d", "Jackson-Rees = Mapleson F (Ayre's T-piece with open bag)."), 7: ("c", "MRI-compatible cylinders are aluminium."), 8: ("b", "Time for the body to eliminate 50% (plasma level to halve)."),
    10: ("b", "RA → RV → pulmonary artery → (lungs) → LA → LV → aorta."), 11: ("a", "The AV node affects conduction/ rate, not force of contraction."), 12: ("a", "Beta-blockers slow tachycardia."),
    13: ("a", "The diaphragm."), 14: ("d", "CVP monitors circulation/ volume, not ventilation."), 15: ("b", "In moderate sedation the patient maintains the airway."),
    17: ("d", "Padding distributes point pressure."), 18: ("a", "Cricoid pressure."), 19: ("c", "Nitrous oxide is not needed for transport."), 20: ("c", "Mallampati predicts ease of intubation."),
    21: ("d", "An arterial line is not an ASA standard monitor."), 22: ("c", "Fluoroscopy is not needed for routine nerve blocks."), 24: ("c", "Central line-associated bloodstream infection."),
    25: ("c", "A microorganism capable of causing disease."), 26: ("b", "Sterilisation kills all microbial life including spores."), 27: ("c", "IV catheters enter sterile tissue/ vascular system: critical items."),
    29: ("d", "Gas flowing all weekend desiccates the CO₂ absorbent (risk of CO formation with volatiles): replace it."),
    30: ("c", "PISS prevents mounting a cylinder on the wrong yoke."), 31: ("d", "Pipeline pressure about 50-55 psig (about 4 bar)."), 32: ("c", "The output would be different from the dial setting."),
    33: ("d", "Modern vaporisers are out-of-circuit."), 37: ("d", "Valve incompetence and exhausted absorbent all cause rebreathing (non-zero baseline)."),
    38: ("b", "Not all laryngeal airways allow an ETT to pass."), 39: ("d", "Gain."), 40: ("d", "The interlock lets only one vaporiser be on at a time."),
    41: ("c", "Piezoelectric sound waves and their reflections."), 42: ("a", "The AED analyses the rhythm and advises whether to shock."), 43: ("a", "Charged."),
    44: ("b", "A tipped vaporiser can deliver a dangerously high concentration."), 45: ("a", "Triple airway manoeuvre."), 46: ("d", "Cracking: briefly opening the valve to blow out dust."),
    47: ("a", "Size E cylinders on the machine."), 48: ("b", "The Bodok seal sits between cylinder and yoke."), 49: ("c", "Hydraulic test every 5 years (60 months)."), 50: ("d", "Glutaraldehyde is sporicidal, virucidal and fungicidal."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "A Wright's respirometer in the breathing circuit is mainly used to measure", ["exhaled tidal and minute volume", "oxygen concentration", "airway pressure", "end-tidal CO₂"], "a",
            "The Wright respirometer measures expired gas volume."),
    new_mcq(2, T, "The oxygen failure warning device on an anaesthesia machine is activated by", ["a fall in oxygen supply pressure", "high nitrous oxide concentration", "low battery", "high airway pressure"], "a",
            "It alarms (and cuts off other gases) when oxygen supply pressure falls."),
    new_mcq(3, T, "Gas pressure in the anaesthesia machine is reduced from cylinder pressure to a lower, constant pressure by the", ["pressure regulator (reducing valve)", "flowmeter", "vaporiser", "APL valve"], "a",
            "Regulators reduce high cylinder pressure to a working pressure for the flowmeters."),
    new_mcq(4, T, "Pharmacokinetics describes", ["what the body does to a drug (absorption, distribution, metabolism, excretion)", "what the drug does to the body", "drug prices", "drug storage"], "a",
            "Pharmacokinetics = ADME; pharmacodynamics = drug effects on the body."),
    new_mcq(5, T, "Rapid sequence induction is indicated mainly in a patient with", ["a full stomach (risk of aspiration)", "a minor skin lesion", "an empty stomach for elective surgery", "local anaesthesia only"], "a",
            "RSI with cricoid pressure minimises time to intubation when aspiration risk is high."),
    new_mcq(6, T, "A patient with blood group AB positive can receive red cells from", ["any ABO group (universal recipient)", "only AB", "only O", "only A"], "a",
            "AB positive has no anti-A, anti-B or anti-D antibodies: universal recipient for red cells."),
    new_mcq(7, T, "Instruments used on a patient with known prion disease (CJD) should ideally be", ["single-use disposable or destroyed", "rinsed with water only", "reused after routine autoclaving only", "wiped with alcohol"], "a",
            "Prions resist routine sterilisation; disposable equipment is preferred."),
    new_mcq(8, T, "The adjustable pressure-limiting (APL) valve in a breathing system is used to", ["release excess gas and control circuit pressure", "measure oxygen concentration", "absorb CO₂", "humidify gases"], "a",
            "The APL (expiratory/ pop-off) valve vents excess gas and sets the pressure during manual ventilation."),
    new_mcq(9, T, "The colour indicator commonly added to soda lime (ethyl violet) turns which colour when exhausted?", ["Purple/ violet", "Green", "Yellow", "Red"], "a",
            "Ethyl violet changes from white to purple as absorbent becomes exhausted."),
    new_mcq(10, T, "A leak in the low-pressure system of the anaesthesia machine is best detected by the", ["negative-pressure (suction bulb) leak test", "oxygen analyser", "capnograph", "pulse oximeter"], "a",
            "The negative-pressure test detects leaks upstream of the common gas outlet, including flowmeters and vaporisers."),
    saq(1, T, "Explain any of the five patient positions and describe its advantages of application and injuries caused by impractical positioning during the surgeries in operation theatre. (10 marks)",
        [("Five positions described (supine, prone, lateral, lithotomy, Trendelenburg/ reverse, sitting) with uses/ advantages (2 marks for clear descriptions)", 5),
         ("Injuries from poor positioning: nerve injuries (ulnar, brachial plexus, common peroneal), pressure sores, eye injury/ blindness (prone), compartment syndrome (lithotomy), joint dislocation, venous air embolism (sitting), haemodynamic/ respiratory compromise; prevention", 5)],
        "Supine - lying flat on the back; used for most abdominal, chest and limb surgery; easy access and airway control; risks - ulnar nerve compression, occipital alopecia, heel pressure sores. Prone - face down; spine and posterior approaches; risks - pressure on eyes (blindness), face and breasts, brachial plexus stretch, abdominal compression reducing venous return, ETT displacement. Lateral (kidney) - on the side; thoracic and renal surgery; risks - brachial plexus injury (use axillary roll), common peroneal nerve compression, ear and eye pressure. Lithotomy - legs raised in stirrups; urology, gynaecology, perineal surgery; risks - common peroneal and saphenous nerve injury, compartment syndrome, hip dislocation, back strain. Trendelenburg (head down) - pelvic/ laparoscopic surgery, better exposure; risks - raised intracranial and intraocular pressure, facial oedema, sliding (shoulder brace injuries). Prevention: careful padding, neutral alignment, checking pressure points and documenting.", marks=10),
    saq(2, T, "Discuss the importance of conduct of Pre-Anesthesia Assessment checkup and include all necessary medical investigation required to carry out for assessment. (10 marks)",
        [("Importance: assess fitness/ ASA status, identify risks (airway, cardiac, respiratory), optimise conditions, plan anaesthesia and post-op care, informed consent, reduce anxiety and cancellations, fasting instructions", 5),
         ("Investigations as indicated: CBC/ Hb, blood sugar, renal (urea, creatinine, electrolytes), LFT, coagulation (PT/INR), blood grouping and cross-match, urine, ECG, chest X-ray, echocardiography, viral markers (HIV, HBsAg, HCV), pregnancy test, ABG/ PFT where needed", 5)],
        "Importance: the pre-anaesthesia check-up evaluates the patient's fitness for anaesthesia and surgery (ASA grading); identifies risk factors such as difficult airway (Mallampati, mouth opening, neck movement), heart and lung disease, diabetes, allergies and previous anaesthetic problems; allows optimisation of medical conditions before surgery; guides the choice of anaesthetic technique, monitoring and post-operative care; gives fasting and medication instructions; obtains informed consent; reduces anxiety, complications and same-day cancellations. Investigations (based on age, disease and surgery): haemoglobin/ complete blood count, blood sugar, urea, creatinine and electrolytes, liver function tests, coagulation profile (PT/INR, APTT), blood group and cross-match, urine routine, viral markers (HIV, HBsAg, HCV), pregnancy test in women of child-bearing age, ECG (above 40 years or cardiac disease), chest X-ray, echocardiography, pulmonary function tests and arterial blood gases where indicated.", marks=10),
    saq(3, T, """a) The concept of patient safety is primary focus for health care professionals both in terms of diagnostic or therapeutic treatment. Elaborate the concept using a principal word "Sterilization of all anesthetic equipment and devices used for the procedures". (5 marks)
b) Operation room number one has scheduled Pneumonectomy on fine Tuesday morning. Discuss preparation of all necessary procedural requirement to carry out the surgery. (5 marks)""",
        [("a) Infection prevention as patient safety: Spaulding classification (critical - sterilise, semi-critical - high-level disinfection e.g. laryngoscope blades, non-critical - clean), methods (autoclave, ETO, plasma, glutaraldehyde), single-use items, bacterial filters, cleaning/ tracking, monitoring indicators", 5),
         ("b) Pneumonectomy: pre-op assessment/ PFTs, blood cross-match, consent; equipment - double-lumen tube/ bronchial blocker, fibreoptic bronchoscope, lateral positioning aids, arterial and central lines, epidural/ analgesia, warming, chest drain, ventilator for one-lung ventilation, suction, drugs, ICU bed", 5)],
        """a) Sterilisation and disinfection of anaesthetic equipment protect patients from cross-infection (e.g. hepatitis, TB, resistant bacteria). Following the Spaulding classification: critical items entering sterile tissue (needles, IV cannulae, epidural catheters) must be sterile, preferably single-use; semi-critical items touching mucous membranes (laryngoscope blades, face masks, breathing circuits, airways) need sterilisation or high-level disinfection (e.g. autoclave, glutaraldehyde/ OPA); non-critical items (BP cuffs, monitors) need cleaning and low-level disinfection. Use bacterial-viral filters and single-use circuits where possible, follow cleaning protocols between cases, monitor sterilisation with chemical/ biological indicators, store items properly and keep records for traceability.
b) Preparation: confirm pre-operative assessment (pulmonary function, ABG, cardiac evaluation), consent and cross-matched blood; prepare the anaesthesia machine and check it, ventilator capable of one-lung ventilation, double-lumen endobronchial tubes (left and right, various sizes) or bronchial blocker, fibreoptic bronchoscope to confirm placement, difficult airway kit; monitoring - ECG, SpO₂, capnography, invasive arterial line, central venous line, temperature, urine output; epidural/ paravertebral analgesia kit; lateral positioning supports and padding; warming devices; suction; drugs (anaesthetic agents, muscle relaxants, vasopressors, emergency drugs); chest drain system; and an ICU/ HDU bed arranged for post-operative care.""", marks=10),
]
C1 = """CASE I
An obese male of 55-year-old, physically observed as pale appearance with Hb 10 g/dL and suspected internal abdominal bleeding is scheduled for routine laparotomy surgery. The pre-induction vital signs on operation table reads BP 130/90, pulse 75, arterial oxygen saturation 97% with normal EKG reading. Blood transfusion and Invasive Blood Pressure monitor are planned procedure for managing and monitoring intra-operative blood loss."""
C2 = """CASE II
As a focal, you are assigned to setup functional operation theatre for upcoming Jetsun Pema Mother and Child Hospital under Jigme Dorji Wangchuck National Referral Hospital, Thimphu."""
Q += case("ottech2023", 1, T, C1, items=[
    ("1. Describe your plan of preparation including all anesthetic equipment and drugs required to setup and proceed the case.", 7,
     [("Machine check, airway equipment (laryngoscopes, ETTs, difficult airway for obesity, suction), RSI preparation (full stomach/ bleeding)", 3), ("Monitoring (ECG, SpO₂, NIBP, EtCO₂, temperature, IBP, urine output), IV access large-bore x2, warmers, rapid infusers, blood products", 2), ("Drugs: induction agents, muscle relaxants (suxamethonium/ rocuronium), opioids, vasopressors, emergency drugs, antibiotics", 2)],
     "Check the anaesthesia machine, suction and oxygen supply; prepare airway equipment for an obese patient with possible full stomach (rapid sequence induction) - laryngoscopes and video laryngoscope, ETTs of several sizes, bougie, supraglottic airway, difficult airway trolley; ramp positioning aids. Monitoring: ECG, SpO₂, NIBP, capnography, temperature, urine catheter, invasive arterial pressure set. Two large-bore IV lines, fluid and blood warmers, rapid infusion set, cross-matched blood and products. Drugs: induction agents (e.g. ketamine or titrated propofol), suxamethonium/ rocuronium, opioids, maintenance agents, vasopressors (phenylephrine, ephedrine, noradrenaline), emergency drugs (adrenaline, atropine), antibiotics, antiemetics and analgesics."),
    ("2. How do you undertake the procedure for blood administration and mention adverse reactions and complications related to blood products?", 3,
     [("Procedure: verify prescription, two-person check of patient ID and unit (group, number, expiry), blood warmer, filter set, observe vitals before/ 15 min/ end, document", 1.5), ("Reactions/ complications: haemolytic (ABO incompatibility), febrile non-haemolytic, allergic/ anaphylaxis, TRALI, TACO, infection, hypothermia, hyperkalaemia, hypocalcaemia, coagulopathy in massive transfusion", 1.5)],
     "Procedure: check the prescription and consent; two staff independently verify patient identity against the unit (blood group, unit number, expiry, compatibility label); inspect the bag; use a blood administration set with filter and a blood warmer; record vital signs before, 15 minutes after starting and at the end; transfuse within the time limit; document. Adverse reactions: acute haemolytic reaction (ABO incompatibility), febrile non-haemolytic reaction, allergic reaction/ anaphylaxis, transfusion-related acute lung injury, circulatory overload, bacterial contamination and transmission of infections; with massive transfusion - hypothermia, hypocalcaemia (citrate), hyperkalaemia and dilutional coagulopathy."),
    ("3. What are the necessary equipment and devices required to setup invasive blood pressure monitoring? And why it is recommended for the above procedure?", 7,
     [("Equipment: arterial cannula (20G), pressure transducer, non-compliant pressure tubing, pressurised heparinised/ saline flush bag (300 mmHg) with flush device, three-way tap, monitor cable/ module, zeroing at phlebostatic axis, Allen's test", 4), ("Reason: beat-to-beat BP in expected major blood loss/ haemodynamic instability, obesity (cuff inaccurate), frequent ABG/ Hb sampling, guiding transfusion and vasopressors", 3)],
     "Equipment: arterial cannula (20 G for the radial artery), transducer set with non-compliant pressure tubing, three-way stopcock, a 500 ml saline (or heparinised saline) bag in a pressure bag inflated to 300 mmHg with a continuous flush device (about 3 ml/h), transducer cable and monitor module, dressing and fixation; perform a modified Allen's test, zero and level the transducer at the phlebostatic axis (mid-axillary line, 4th intercostal space). It is recommended here because the patient has suspected internal bleeding and large blood loss is expected, so beat-to-beat blood pressure detects sudden changes; non-invasive cuffs are inaccurate in obesity; and the line allows repeated arterial blood gas, haemoglobin and electrolyte sampling to guide transfusion and vasopressors."),
    ("4. Describe post-operative care management and monitoring required and standard protocol to be followed while transferring from post-operative care unit to the respective ward.", 3,
     [("PACU care: airway/ oxygen, vitals, pain, nausea, bleeding/ drains, urine output, temperature, fluids/ Hb", 1.5), ("Transfer: discharge criteria (Aldrete score), handover (SBAR) with documentation, stable vitals, escort with oxygen/ monitor as needed", 1.5)],
     "In the post-anaesthesia care unit: maintain airway and give oxygen, monitor vital signs, SpO₂, consciousness, pain and nausea scores, wound and drain bleeding, urine output, temperature (warming), fluid balance and haemoglobin; give analgesia and antiemetics as prescribed; watch for re-bleeding. Transfer: when discharge criteria are met (e.g. modified Aldrete score of 9 or more, stable vitals, controlled pain and bleeding), give a structured handover (SBAR) with the anaesthetic and surgical record, drugs, fluids and blood given, and instructions; transport with oxygen, monitoring and trained staff as needed."),
])
Q += case("ottech2023", 2, T, C2, items=[
    ("1. Describe 10 essential approaches for standard layout of operation room settings.", 6,
     [("Any ten (0.6 each): zoning (protective/ clean/ sterile/ disposal), unidirectional flow of staff, patients, supplies and waste, OR size (~40 m² general), ventilation (HEPA, positive pressure, 20 air changes/h), temperature/ humidity control, lighting, medical gas pipelines and outlets, electrical safety/ backup power, smooth washable surfaces and coved corners, scrub area, sterile store, recovery room, communication, doors and access control", 6)],
     "(1) Zoning into protective, clean, sterile and disposal zones; (2) one-way flow of patients, staff, sterile supplies and waste; (3) adequate room size (about 40-55 m² for general surgery); (4) laminar or high-efficiency filtered ventilation with positive pressure and about 20 air changes per hour; (5) temperature (about 20-24 °C) and humidity (40-60%) control; (6) shadowless operating lights and good general lighting; (7) piped medical gases, suction and scavenging outlets (ceiling pendants); (8) electrical safety, isolated power and uninterrupted/ backup supply; (9) seamless, washable floors, walls and coved corners, minimal ledges; (10) scrub stations, sterile supply store, pre-operative holding and recovery areas, staff change rooms, controlled access doors and communication systems."),
    ("2. Explain in details the differences between the standard and modular operation room.", 4,
     [("Standard (conventional): built with brick/ concrete, plaster/ paint or tiles, joints harbour dust/ microbes, fixed services, longer to build", 2), ("Modular: prefabricated panels (steel/ glass), seamless antibacterial surfaces, integrated HEPA/ laminar flow, pendants, quick installation, easy maintenance and upgrade, higher initial cost", 2)],
     "A standard (conventional) operating room is built with brick or concrete walls finished with plaster, paint or tiles; joints and cracks can harbour dust and microbes; services are fixed in the walls, construction takes long and changes are difficult. A modular operating room uses prefabricated wall and ceiling panels (powder-coated steel, glass or high-pressure laminate) with seamless, antibacterial, easy-to-clean surfaces, integrated laminar airflow with HEPA filters, ceiling pendants for gases and power, hermetically sealed doors and integrated control panels; it is installed quickly, easy to maintain and upgrade, gives better infection control, but costs more initially."),
    ("3. Anesthetic waste gas and explosive agents in the operation room are the concerned topic for both the patient and staff. List methods and measures used to reduce the side effects.", 4,
     [("Waste gas: active scavenging systems, low-flow anaesthesia, leak checks of machine and circuits, well-fitting masks/ cuffed tubes, adequate ventilation (air changes), TIVA, turning off gases when not in use, monitoring exposure", 2.5), ("Explosion/ fire: avoid flammable agents (ether), antistatic measures, humidity control, safe use of diathermy/ lasers with alcohol preps and oxygen (fire triangle), fire safety training/ extinguishers", 1.5)],
     "Waste anaesthetic gases: active scavenging connected to the APL valve and ventilator exhaust; low-flow anaesthesia; regular leak testing of machines, circuits and connections; well-fitting masks and cuffed tubes; turning off vaporisers and gas flows when disconnected; adequate room ventilation; using total intravenous anaesthesia where suitable; monitoring staff exposure. Explosive/ fire risks: avoid flammable agents (ether, cyclopropane are no longer used); antistatic flooring and footwear, proper humidity; let alcohol-based skin preparations dry before diathermy; minimise oxygen concentration near the surgical site; safe use of diathermy and lasers; fire extinguishers and staff fire-safety training."),
    ("4. Describe the sterile technique and measures to maintain minimum load of micro-organism in operation room.", 3,
     [("Sterile technique: surgical hand scrub, sterile gowns/ gloves, sterile field, no-touch technique, handling sterile items, limit traffic/ talking, OT attire, caps/ masks", 1.5), ("Environment: cleaning protocols between cases and terminal cleaning, HEPA ventilation/ positive pressure, closed doors, sterilisation monitoring, waste management, surveillance cultures", 1.5)],
     "Sterile technique: correct OT attire, caps and masks; surgical hand scrub; sterile gowns and gloves; establishing and maintaining a sterile field (only sterile items touch sterile items, no reaching across); careful opening and passing of sterile supplies; minimising movement, talking and the number of people. Environment: positive-pressure HEPA-filtered ventilation with doors kept closed; cleaning and disinfection of surfaces between cases and terminal cleaning at the end of the day; proper sterilisation with monitoring indicators; correct waste and linen handling; regular surveillance (swabs/ air sampling) and infection control audits."),
    ("5. What are the common occupational hazards encountered in operation room?", 3,
     [("Biological (needle-stick, blood-borne infections), chemical (waste anaesthetic gases, disinfectants, latex allergy, surgical smoke), physical (radiation, noise, fire/ burns, electrical, laser), ergonomic (standing, lifting), psychosocial (stress, long hours)", 3)],
     "Biological - needle-stick and sharps injuries, exposure to blood-borne viruses (HIV, hepatitis B and C) and airborne infections such as TB; chemical - waste anaesthetic gases, disinfectants (glutaraldehyde), latex allergy, surgical smoke, cytotoxic drugs; physical - ionising radiation from fluoroscopy, lasers, electrical hazards, fire and burns, noise, slips; ergonomic - prolonged standing, lifting and moving patients, awkward postures; psychosocial - stress, long hours, workplace conflict and burnout."),
])
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 50, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 3, "marks_each": 10, "answer_any": None},
    {"title": "Section B: Case study (answer either Case I or Case II)", "type": "passage", "count": 2, "marks_each": 20, "answer_any": 1},
]
