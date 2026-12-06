"""ME Technical Paper III (Subject Specialisation Paper), Biomedical Engineering: NEW questions, batch 1.
Written by Claude (not from a real paper): 75 MCQs on topics the existing biomedical papers cover least (instrument
electronics and signal conditioning, ultrasound / X-ray / CT / MRI / nuclear physics with calculations, radiation
protection, ventilation and anaesthesia, dialysis, infusion, pacing and defibrillation, sterilisation, electrical safety
values, maintenance engineering (MTBF, MTTR, cost), biomechanics, digital logic, biostatistics). Every item is marked new,
flagged for editors, and records no past-paper appearance (SOURCE year is None). All calculations were run in python3.
Facts checked on the web (search summaries only; full pages were not opened): IEC 60601-1 leakage limits, ISO 32 cylinder
colours, NBG pacemaker code, Hounsfield scale, Tc-99m, proton Larmor frequency, ICRP dose limits, WHO hand hygiene,
Bowie-Dick test, MAC. Sources are recorded in ai_review.issues. Everything is in Claude's own words.
Answer keys: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, new_mcq = _c["RUBRIC"], _c["STANDARD"], _c["new_mcq"]

BATCH = "ME Paper III (Technical, Biomedical Engineering): new questions, batch 1"
GROUP_TAG = "biomednew1"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "biomedical-engineering"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Biomedical Engineering"
T = TOPIC

S_LEAK = "Source: IEC 60601-1 patient/earth/touch leakage limits as summarised in MDDI 'Leakage Current Standards Simplified' https://www.mddionline.com/components/leakage-current-standards-simplified and Delta 'Leakage Current Considerations for Medical Power Supplies' https://psu.deltaww.com/en/industry-know-how/leakage-current-considerations-for-medical-power-supplies (search summaries only; check against the standard)"
S_GAS = "Source: ISO 32 Gas cylinders for medical use - marking for identification of content https://www.iso.org/standard/3659.html ; NSW Health 2016-SN-010 https://www.health.nsw.gov.au/sabs/Documents/2016-sn-010.pdf (colours differ by country; question says international scheme)"
S_NBG = "Source: NASPE/BPEG revised generic pacemaker code (HRS 2002) https://hrsonline.org/guidance/clinical-resources/2002-naspe-position-statement-revised-naspebpeg-generic-code-antibradycardia-adaptive-rate-and ; NICE TA88 Appendix B https://www.nice.org.uk/guidance/ta88/chapter/Appendix-B-Pacemaker-nomenclature"
S_HU = "Source: Radiopaedia, Hounsfield unit https://radiopaedia.org/articles/hounsfield-unit ; StatPearls NBK547721"
S_TC = "Source: StatPearls NBK396163 (Technetium-99m); UMich EHS Technetium-99m fact sheet https://ehs.umich.edu/wp-content/uploads/2016/04/Technetium-99m.pdf"
S_MRI = "Source: proton gyromagnetic ratio 42.577 MHz/T (CODATA via Wikipedia 'Gyromagnetic ratio'; Radiopaedia 'Gyromagnetic ratio' https://radiopaedia.org/articles/gyromagnetic-ratio)"
S_ICRP = "Source: ICRP Publication 103 (2007) dose limits, as summarised by Radiopaedia 'Dose limits' https://radiopaedia.org/articles/dose-limits and HPS https://hps.org/?p=34729"
S_WHO = "Source: WHO, Five moments for hand hygiene https://www.who.int/publications/m/item/five-moments-for-hand-hygiene ; Virginia Dept of Health summary of WHO posters"
S_BD = "Source: patent literature describing the Bowie-Dick test (e.g. US 4596696A, US 5270217): test of air removal in pre-vacuum steam sterilisers"
S_MAC = "Source: StatPearls 'Minimum Alveolar Concentration' https://statpearls.com/point-of-care/25177"
S_US = "Source: speed of sound in soft tissue taken as 1540 m/s, the standard value used in diagnostic ultrasound (e.g. Radiopaedia 'Ultrasound physics')"

# (stem, options with the correct one FIRST, "a", explanation, issues)
_M = [
 # ---- MRI / nuclear / CT
 ("Taking the proton gyromagnetic ratio as 42.58 MHz per tesla, the Larmor (resonance) frequency of hydrogen in a 3 T MRI scanner is about:", ["127.7 MHz", "63.9 MHz", "42.6 MHz", "255.5 MHz"], "a",
  "f = 42.58 x 3 = 127.7 MHz; a 1.5 T scanner would use 63.9 MHz.", [S_MRI]),
 ("An old 0.5 T MRI magnet is used for hydrogen imaging. Its RF transmit frequency should be near:", ["21.3 MHz", "42.6 MHz", "63.9 MHz", "85.2 MHz"], "a",
  "Resonance frequency is proportional to field strength: 42.58 x 0.5 = 21.3 MHz.", [S_MRI]),
 ("A vial holds 400 MBq of technetium-99m (half-life about 6 hours) at 8:00 a.m. What activity remains at 8:00 p.m. the same day?", ["100 MBq", "200 MBq", "50 MBq", "25 MBq"], "a",
  "12 hours is two half-lives, so the activity falls to 400/4 = 100 MBq.", [S_TC]),
 ("The main gamma photon emitted by technetium-99m, which suits gamma-camera imaging, has an energy of about:", ["140 keV", "511 keV", "1.25 MeV", "30 keV"], "a",
  "Tc-99m emits a 140 keV photon; 511 keV is the annihilation photon of PET isotopes.", [S_TC]),
 ("A hospital nuclear medicine department obtains Tc-99m by milking (eluting) a generator with saline. Which parent isotope is held on the column?", ["Molybdenum-99", "Iodine-131", "Fluorine-18", "Cobalt-60"], "a",
  "Mo-99 (half-life about 66 h) decays to Tc-99m, which is washed off the alumina column with saline.", [S_TC]),
 ("On the Hounsfield scale used in CT, water and air are defined as", ["0 HU and -1000 HU", "+1000 HU and 0 HU", "0 HU and +1000 HU", "-1000 HU and 0 HU"], "a",
  "The scale is anchored at water = 0 HU and air = -1000 HU; fat is negative and bone strongly positive.", [S_HU]),
 ("A tissue region on a CT slice reads about -100 HU. It is most likely:", ["fat", "cortical bone", "blood", "contrast-filled vessel"], "a",
  "Fat lies roughly between -120 and -90 HU, blood about +30 to +45 HU, and bone several hundred HU or more.", [S_HU]),
 ("In CT, narrowing the display window width while keeping the same level mainly:", ["increases the contrast between similar tissues", "reduces the radiation dose", "increases the spatial resolution of the scanner", "removes beam-hardening artefacts"], "a",
  "A narrow window spreads the grey scale over fewer HU values, so small density differences look more different.", []),
 ("In MRI, T1 relaxation describes the:", ["recovery of longitudinal magnetisation", "loss of transverse magnetisation caused by field inhomogeneity only", "heating of tissue by RF", "rotation of the patient table"], "a",
  "T1 is the time constant for longitudinal magnetisation to regrow; T2 describes decay of transverse magnetisation.", []),
 ("Which is an absolute safety concern for a patient entering an MRI scanner room?", ["an old ferromagnetic aneurysm clip", "a cotton gown", "a plastic ID wrist band", "an elastic bandage"], "a",
  "Ferromagnetic implants can twist or move in the strong field; non-metallic items are not a magnetic hazard.", []),
 # ---- Ultrasound
 ("An ultrasound pulse takes 130 microseconds to travel to a reflector and back. Taking the speed of sound as 1540 m/s, how deep is the reflector?", ["10.0 cm", "20.0 cm", "5.0 cm", "1.0 cm"], "a",
  "Depth = c x t / 2 = 1540 x 130e-6 / 2 = 0.100 m.", [S_US]),
 ("What is the wavelength of 5 MHz ultrasound in soft tissue (c = 1540 m/s)?", ["0.31 mm", "3.1 mm", "0.031 mm", "7.7 mm"], "a",
  "Wavelength = c / f = 1540 / 5e6 = 3.08e-4 m = 0.31 mm.", [S_US]),
 ("An ultrasound scanner images to a depth of 15 cm with 100 scan lines per frame (c = 1540 m/s). The highest possible frame rate is about:", ["51 frames per second", "100 frames per second", "10 frames per second", "513 frames per second"], "a",
  "Time per line = 2 x 0.15 / 1540 = 195 microseconds; per frame 19.5 ms, so about 51 frames/s.", [S_US]),
 ("A 5 MHz Doppler beam meets blood moving at 0.5 m/s at an angle of 60 degrees to the beam (c = 1540 m/s). The Doppler shift is about:", ["1.6 kHz", "3.2 kHz", "0.8 kHz", "16 kHz"], "a",
  "fd = 2 f v cos(theta) / c = 2 x 5e6 x 0.5 x 0.5 / 1540 = 1623 Hz.", [S_US]),
 # ---- X-ray / radiation protection
 ("An X-ray exposure uses 200 mA for 0.05 s. The tube current-time product is:", ["10 mAs", "4 mAs", "250 mAs", "0.25 mAs"], "a",
  "mAs = 200 x 0.05 = 10 mAs.", []),
 ("The air dose at 1 m from an X-ray source is 8 mGy. Ignoring attenuation, what is the dose at 2 m?", ["2 mGy", "4 mGy", "1 mGy", "16 mGy"], "a",
  "By the inverse square law doubling the distance divides the dose by 4.", []),
 ("A lead sheet has a half-value layer of 0.25 mm for a given beam. By what fraction does a 0.75 mm sheet reduce the intensity?", ["to 12.5 per cent", "to 25 per cent", "to 37.5 per cent", "to 6.25 per cent"], "a",
  "0.75 mm is 3 HVLs, so the transmission is (1/2)^3 = 12.5 per cent.", []),
 ("A material attenuates a narrow X-ray beam with a linear attenuation coefficient of 0.231 per cm. Its half-value layer is about:", ["3.0 cm", "0.33 cm", "1.5 cm", "6.0 cm"], "a",
  "HVL = ln 2 / mu = 0.693 / 0.231 = 3.0 cm.", []),
 ("According to the ICRP (Publication 103) recommended limits, the annual effective dose limit for a member of the public is:", ["1 mSv", "20 mSv", "5 mSv", "50 mSv"], "a",
  "ICRP gives 1 mSv per year for the public and 20 mSv per year (averaged over 5 years) for radiation workers.", [S_ICRP]),
 ("The ICRP occupational effective dose limit averaged over five years is", ["20 mSv per year", "1 mSv per year", "100 mSv per year", "0.1 mSv per year"], "a",
  "Workers: 20 mSv per year averaged over 5 years, with no more than 50 mSv in any single year.", [S_ICRP]),
 ("Raising the tube voltage (kVp) while keeping everything else the same will generally:", ["make the beam more penetrating and lower the image contrast", "make the beam less penetrating and raise the contrast", "stop X-ray production", "lengthen the half-life of the target"], "a",
  "Higher-energy photons penetrate more and differences in attenuation between tissues shrink, so contrast falls.", []),
 ("The anode heel effect in an X-ray tube means that the beam intensity is:", ["lower on the anode side of the field", "lower on the cathode side of the field", "the same everywhere", "zero at the centre"], "a",
  "X-rays emitted towards the anode side travel through more target material and are absorbed more.", []),
 ("An aluminium filter placed in the X-ray beam is used to:", ["remove low-energy photons that only add skin dose", "increase the tube current", "produce more characteristic radiation", "convert X-rays to visible light"], "a",
  "Low-energy photons are absorbed in the patient and do not reach the detector, so filtration lowers dose without harming the image.", []),
 # ---- ventilation / anaesthesia / gases
 ("A ventilator delivers a tidal volume of 500 mL at 12 breaths per minute. The minute ventilation is:", ["6 L/min", "5 L/min", "0.5 L/min", "12 L/min"], "a",
  "500 mL x 12 = 6000 mL per minute.", []),
 ("A ventilator is set to a rate of 20 breaths/min with an I:E ratio of 1:2. The inspiratory time is:", ["1 s", "2 s", "0.5 s", "3 s"], "a",
  "One breath takes 60/20 = 3 s; inspiration is 1 part in 3, i.e. 1 s.", []),
 ("A patient receives 400 mL of air when the airway pressure rises by 20 cmH2O. The compliance is:", ["20 mL/cmH2O", "8000 mL/cmH2O", "0.05 mL/cmH2O", "380 mL/cmH2O"], "a",
  "Compliance = change in volume / change in pressure = 400 / 20.", []),
 ("PEEP on a ventilator stands for", ["positive end-expiratory pressure", "peak expiratory exhaust pressure", "preset end-inspiratory pause", "positive effort expiration power"], "a",
  "PEEP keeps a positive pressure in the airway at the end of expiration so alveoli do not collapse.", []),
 ("A full oxygen cylinder holds about 6800 L of gas. At a flow of 4 L/min it will last roughly:", ["28 hours", "17 hours", "2.8 hours", "68 hours"], "a",
  "6800 / 4 = 1700 minutes, about 28 hours.", []),
 ("Under the international ISO 32 colour scheme, a medical oxygen cylinder has a body painted", ["white", "black", "grey", "brown"], "a",
  "ISO 32 gives oxygen a white body (some countries, such as the USA, use green).", [S_GAS]),
 ("Minimum alveolar concentration (MAC) of an inhaled anaesthetic is the alveolar concentration that prevents movement to a surgical incision in:", ["50 per cent of patients", "100 per cent of patients", "10 per cent of patients", "99 per cent of patients"], "a",
  "MAC is a median value; a lower MAC means a more potent agent.", [S_MAC]),
 ("In pulse oximetry, deoxygenated haemoglobin absorbs more light than oxygenated haemoglobin at", ["about 660 nm (red)", "about 940 nm (infrared)", "about 1500 nm", "about 400 nm (violet) only"], "a",
  "Reduced haemoglobin absorbs red light strongly, while oxyhaemoglobin absorbs more infrared.", []),
 # ---- dialysis / infusion
 ("A patient loses 3 kg of fluid by ultrafiltration in a 4-hour haemodialysis session (assume 1 kg = 1 L). The average ultrafiltration rate is:", ["0.75 L/h", "1.33 L/h", "12 L/h", "3 L/h"], "a",
  "3 L / 4 h = 0.75 L per hour.", []),
 ("Blood enters a dialyser at 300 mL/min with urea concentration 100 mg/dL and leaves at 20 mg/dL. The clearance is:", ["240 mL/min", "60 mL/min", "80 mL/min", "300 mL/min"], "a",
  "K = Qb (Cin - Cout) / Cin = 300 x 80 / 100 = 240 mL/min.", []),
 ("An intravenous set delivers 20 drops per mL. To infuse 1000 mL in 8 hours the drip rate should be about:", ["42 drops per minute", "20 drops per minute", "83 drops per minute", "125 drops per minute"], "a",
  "1000 x 20 / 480 minutes = 41.7, about 42 drops/min.", []),
 # ---- cardiac devices
 ("A defibrillator capacitor of 32 microfarads is charged to 3.5 kV. The stored energy is about:", ["196 J", "392 J", "98 J", "56 J"], "a",
  "E = 1/2 C V^2 = 0.5 x 32e-6 x 3500^2 = 196 J.", []),
 ("Synchronised cardioversion differs from defibrillation because the shock is:", ["timed to the R wave of the ECG", "given only with a pacemaker", "always at maximum energy", "given without electrodes"], "a",
  "Delivering the shock on the R wave avoids the vulnerable T-wave period which could cause ventricular fibrillation.", []),
 ("In the NBG pacemaker code, the letters VVIR mean:", ["ventricle paced, ventricle sensed, inhibited by sensing, rate-adaptive", "ventricle paced, atrium sensed, triggered, rate-adaptive", "dual-chamber pacing with triggering", "atrial pacing only with no sensing"], "a",
  "Position IV 'R' stands for rate modulation (rate response to activity).", [S_NBG]),
 ("A pacemaker in DDD mode can:", ["pace and sense both atrium and ventricle", "pace the ventricle only", "sense only and never pace", "pace without any sensing"], "a",
  "D means dual in both the pacing and sensing positions; the response is also dual (triggered and inhibited).", [S_NBG]),
 ("A pacemaker battery supplies a mean current of 20 microamperes from a 1 Ah (1000 mAh) cell. The expected life is about:", ["5.7 years", "0.57 years", "57 years", "2 years"], "a",
  "1 Ah / 20 uA = 50 000 h, about 5.7 years.", []),
 ("A patient has a stroke volume of 70 mL and a heart rate of 72 beats/min. The cardiac output is about:", ["5.0 L/min", "0.5 L/min", "50 L/min", "1.0 L/min"], "a",
  "70 mL x 72 = 5040 mL/min.", []),
 ("A blood pressure of 120/80 mmHg gives a mean arterial pressure of about:", ["93 mmHg", "100 mmHg", "80 mmHg", "120 mmHg"], "a",
  "MAP is about diastolic + one third of pulse pressure = 80 + 40/3 = 93 mmHg.", []),
 # ---- ECG / biosignals
 ("On an ECG recorded at 25 mm/s the R-R interval is 20 mm. The heart rate is:", ["75 beats/min", "60 beats/min", "100 beats/min", "150 beats/min"], "a",
  "20 mm is 0.8 s; 60/0.8 = 75 beats per minute.", []),
 ("On a 25 mm/s ECG strip the R-R interval is 15 small squares (1 mm each). The heart rate is:", ["100 beats/min", "75 beats/min", "125 beats/min", "60 beats/min"], "a",
  "15 mm = 0.6 s at 25 mm/s, so 60/0.6 = 100 beats per minute.", []),
 ("If lead I is 0.6 mV and lead III is 0.4 mV in the same cardiac instant, Einthoven's law gives lead II as:", ["1.0 mV", "0.2 mV", "0.24 mV", "0.5 mV"], "a",
  "Lead II = lead I + lead III = 1.0 mV.", []),
 ("The V1 chest electrode is placed in the:", ["fourth intercostal space at the right sternal border", "fifth intercostal space at the left mid-axillary line", "second intercostal space at the left", "sixth intercostal space at the right"], "a",
  "V1 sits right of the sternum in the 4th intercostal space; V2 is on the left side of the sternum.", []),
 ("The alpha rhythm of a relaxed adult with closed eyes in the EEG has a frequency of about", ["8-13 Hz", "0.5-4 Hz", "14-30 Hz", "40-100 Hz"], "a",
  "Alpha is 8-13 Hz, beta 14-30 Hz, theta 4-8 Hz and delta below 4 Hz.", []),
 ("A nerve stimulated at two points 0.24 m apart gives muscle responses 4 ms apart in latency. The nerve conduction velocity is:", ["60 m/s", "6 m/s", "0.6 m/s", "96 m/s"], "a",
  "Velocity = distance / latency difference = 0.24 / 0.004 = 60 m/s.", []),
 ("An instrumentation amplifier has a CMRR of 80 dB. This means the differential gain is larger than the common-mode gain by a factor of:", ["10 000", "80", "800", "100 000"], "a",
  "80 dB = 20 log10(ratio), so the ratio is 10^4.", []),
 ("An inverting op-amp has Rf = 100 kilohm and Rin = 10 kilohm. For an input of +0.3 V the output is:", ["-3 V", "+3 V", "-0.03 V", "+3.3 V"], "a",
  "Gain = -Rf/Rin = -10, so Vout = -10 x 0.3 = -3 V.", []),
 ("A non-inverting amplifier uses Rf = 47 kilohm and R1 = 4.7 kilohm. Its voltage gain is:", ["11", "10", "-10", "9"], "a",
  "Gain = 1 + Rf/R1 = 1 + 10 = 11.", []),
 ("A first-order RC low-pass filter has R = 10 kilohm and C = 0.1 microfarad. The cut-off frequency is about:", ["159 Hz", "1.59 kHz", "15.9 Hz", "63 Hz"], "a",
  "fc = 1/(2 pi R C) = 1 / (2 pi x 10^4 x 10^-7) = 159 Hz.", []),
 ("An ECG amplifier high-pass stage has R = 3.18 megohm and C = 1 microfarad. Its lower cut-off frequency is about:", ["0.05 Hz", "0.5 Hz", "5 Hz", "50 Hz"], "a",
  "fc = 1/(2 pi x 3.18e6 x 1e-6) = 0.05 Hz, which lets the slow ST segment through while stopping drift.", []),
 ("An ECG has useful components up to 150 Hz. By the Nyquist criterion the sampling rate must be at least:", ["300 Hz", "150 Hz", "75 Hz", "600 Hz"], "a",
  "Sampling must exceed twice the highest frequency component.", []),
 ("A 12-bit analogue-to-digital converter has a 5 V input range. The size of one step (LSB) is about:", ["1.22 mV", "12.2 mV", "0.12 mV", "2.44 mV"], "a",
  "5 V / 4096 = 1.22 mV.", []),
 # ---- electrical safety & electronics
 ("IEC 60601-1 allows a patient leakage current of 10 microamperes in normal condition for which type of applied part?", ["Type CF", "Type B", "Type BF", "Class II enclosure"], "a",
  "CF parts, which may touch the heart, have limits ten times tighter than B and BF (10 uA normal, 50 uA single fault).", [S_LEAK]),
 ("The normal-condition patient leakage current limit for a Type BF applied part under IEC 60601-1 is", ["100 microamperes", "10 microamperes", "500 milliamperes", "1 milliampere"], "a",
  "BF and B parts: 100 uA normal condition, 500 uA single fault.", [S_LEAK]),
 ("Under IEC 60601-1, the permitted earth leakage current of ordinary Class I equipment in normal condition is", ["500 microamperes", "10 microamperes", "5 milliamperes", "50 microamperes"], "a",
  "The general limit is 0.5 mA normal condition and 1 mA in single-fault condition.", [S_LEAK]),
 ("A fault puts 230 V across a person whose body resistance is 2300 ohm. The current through the body is:", ["100 mA", "10 mA", "1 A", "1 mA"], "a",
  "I = V / R = 230 / 2300 = 0.1 A, enough to cause ventricular fibrillation.", []),
 ("A 12 V, 100 Ah battery supplies a 240 W load through an inverter of 80 per cent efficiency. The run time is about:", ["4 hours", "5 hours", "0.4 hours", "3.2 hours"], "a",
  "Usable energy = 12 x 100 x 0.8 = 960 Wh; 960 / 240 = 4 hours.", []),
 ("A transformer secondary gives 12 V rms to a bridge rectifier of silicon diodes. The peak output (two diode drops of 0.7 V) is about:", ["15.6 V", "17.0 V", "12.0 V", "8.5 V"], "a",
  "Peak input = 12 x 1.414 = 16.97 V; minus 1.4 V = 15.6 V.", []),
 # ---- digital logic
 ("The binary number 1011 equals which decimal number?", ["11", "13", "9", "10"], "a",
  "8 + 0 + 2 + 1 = 11.", []),
 ("A JK flip-flop with J = K = 1 on each clock pulse will:", ["toggle its output", "hold its output", "reset to 0", "set to 1"], "a",
  "J = K = 1 is the toggle condition and gives divide-by-2 action.", []),
 ("A 1 MHz clock is passed through three flip-flops connected as a ripple counter. The output of the last stage is:", ["125 kHz", "333 kHz", "500 kHz", "250 kHz"], "a",
  "Each stage divides by 2, so 1 MHz / 8 = 125 kHz.", []),
 # ---- maintenance & management
 ("A medical device has an MTBF of 1000 hours and an MTTR of 10 hours. Its availability is about:", ["99.0 per cent", "90 per cent", "99.9 per cent", "10 per cent"], "a",
  "Availability = MTBF / (MTBF + MTTR) = 1000/1010 = 0.990.", []),
 ("A device has an MTBF of 2000 hours. Assuming a constant failure rate, the failure rate is:", ["0.0005 per hour", "0.002 per hour", "0.05 per hour", "2000 per hour"], "a",
  "Failure rate = 1/MTBF = 0.0005 failures per hour.", []),
 ("In the 'bathtub curve' of equipment reliability, the early period of high failures is the:", ["infant mortality (burn-in) phase", "useful life phase", "wear-out phase", "calibration phase"], "a",
  "Early failures come from manufacturing or installation faults; the flat middle section is random failures, then wear-out rises.", []),
 ("Equipment costs 100 000 to buy and 8 000 a year to maintain, plus 5 000 a year in consumables, over a 10-year life. The total cost of ownership is:", ["230 000", "130 000", "180 000", "113 000"], "a",
  "100 000 + 10 x 8 000 + 10 x 5 000 = 230 000.", []),
 ("A Bowie-Dick test pack is used to check that a pre-vacuum steam steriliser:", ["removes air and lets steam penetrate the load", "reaches exactly 121 degrees C", "kills Bacillus spores", "has a leak-free door seal against water"], "a",
  "A uniform colour change of the indicator sheet shows that air was removed and steam reached the centre of the pack.", [S_BD]),
 ("The first of the WHO 'My 5 Moments for Hand Hygiene' is", ["before touching a patient", "after touching surroundings", "after body fluid exposure", "before leaving the ward"], "a",
  "The five moments: before patient contact, before a clean/aseptic procedure, after body-fluid exposure, after patient contact, after touching patient surroundings.", [S_WHO]),
 ("HL7 and DICOM are used in hospitals respectively for exchange of:", ["clinical/administrative messages and medical images", "power signals and gas flows", "radio and television signals", "sterilisation records only"], "a",
  "HL7 carries health information messages between systems; DICOM stores and transmits imaging data.", []),
 # ---- biomaterials / biomechanics / misc physics
 ("The grade 316L stainless steel used in orthopaedic implants has 'L' to show that it has:", ["low carbon content", "large grain size", "light weight", "laser finish"], "a",
  "Low carbon limits carbide formation and improves corrosion resistance in body fluids.", []),
 ("A force of 500 N acts on a bone cross-section of 2 cm2. The stress is:", ["2.5 MPa", "250 kPa", "25 MPa", "0.25 MPa"], "a",
  "2 cm2 = 2e-4 m2; 500 / 2e-4 = 2.5e6 Pa.", []),
 ("The energy of a photon of wavelength 500 nm is about:", ["2.48 eV", "24.8 eV", "0.248 eV", "248 eV"], "a",
  "E (eV) = 1240 / wavelength (nm) = 2.48 eV.", []),
 ("A sound pressure that is ten times larger corresponds to an increase in level of:", ["20 dB", "10 dB", "3 dB", "100 dB"], "a",
  "Level change = 20 log10(10) = 20 dB for pressure.", []),
 ("A test finds 90 of 100 diseased patients positive and 10 negative. The sensitivity of the test is:", ["90 per cent", "10 per cent", "100 per cent", "45 per cent"], "a",
  "Sensitivity = true positives / all diseased = 90/100.", []),
]
assert len(_M) == 75, len(_M)


def _rot(i, o):
    """Move the correct option (listed first above) to a varied position (A-D used about equally)."""
    k = (i * 3 + i // 4) % 4
    ok = o[0]; rest = o[1:]
    return rest[:k] + [ok] + rest[k:], "abcd"[k]


Q = []
for i, (s, o, l, e, iss) in enumerate(_M):
    o2, l2 = _rot(i, list(o))
    Q.append(new_mcq(i + 1, T, s, o2, l2, e, issues=iss))

PATTERN = STANDARD
