"""ME Technical Paper III (Subject Specialisation Paper), Biomedical Engineering: NEW questions, batch 2.
Written by Claude (not from a real paper): 9 short answers (5 marks each, usually split 2+3) and 4 case studies (50 marks each, in the
style of the BCSE 2022-2024 papers: a Bhutan hospital scenario with a few large questions). Every item is marked new, flagged for editors,
and records no past-paper appearance (SOURCE year is None). Topics are the ones earlier papers cover least: pulse oximetry, steam
sterilisers, electrosurgery, Doppler ultrasound, radiation protection, ECG amplifier CMRR, oxygen concentrators, oscillometric NIBP,
neonatal phototherapy; oxygen planning, laboratory equipment (spectrophotometer, centrifuge, QC), hospital power supply (UPS sizing),
and tender evaluation with life-cycle cost. All numbers were worked out with python3. Facts checked by web search summaries only
(full pages were not opened); sources are recorded in ai_review.issues. Everything is in Claude's own words.
Answer keys and models: please check before publishing.
"""
import os, runpy, math
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, saq_new, case_new = _c["RUBRIC"], _c["STANDARD"], _c["saq_new"], _c["case_new"]

BATCH = "ME Paper III (Technical, Biomedical Engineering): new questions, batch 2"
GROUP_TAG = "biomednew2"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "biomedical-engineering"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Biomedical Engineering"
T = TOPIC

S_STEAM = "Source: CDC, Guideline for Disinfection and Sterilization in Healthcare Facilities (2008), steam sterilization and Table 7 minimum cycle times (wrapped supplies: 30 min at 121 C gravity displacement; 4 min at 132 C prevacuum) https://www.cdc.gov/infection-control/hcp/disinfection-and-sterilization/steam-sterilization-cycle-times.html (search summary only)"
S_ICRP = "Source: ICRP Publication 103 (2007) effective dose limits as summarised by Health Physics Society https://hps.org/publicinformation/ate/q8900/ and Radiopaedia 'Dose limits' https://radiopaedia.org/articles/dose-limits : workers 20 mSv per year averaged over 5 years (not above 50 mSv in a year), public 1 mSv per year (search summaries only)"
S_O2 = "Source: PATH/CHAI, oxygen concentrators overview https://media.path.org/documents/O2_generation_and_storage_oxygen_concentrators_v2.pdf (typical output 90-96 per cent oxygen, 3-12 L/min, search summary only); UNICEF supply catalogue 5 L/min concentrator 93 +/- 3 per cent, ISO 80601-2-69 https://supply.unicef.org/s0002633.html ; WHO-UNICEF technical specifications and guidance for oxygen therapy devices https://www.who.int/publications/i/item/9789241516914"
S_PHOTO = "Source: AAP 2022 phototherapy guidance as summarised in Pediatric Research / Stanford Newborn Nursery FAQ https://med.stanford.edu/newborns/professional-education/jaundice-and-phototherapy/faqs-about-phototherapy.html : intensive phototherapy is narrow-spectrum blue light (about 460-490 nm, central about 475 nm) with irradiance at least 30 uW/cm2/nm measured at the skin with a suitable radiometer (search summaries only)"

Q = []


def kp_ok(kp, m):
    assert abs(sum(x for _, x in kp) - m) < 1e-9, (m, sum(x for _, x in kp), kp[0][0][:40])


def sa(n, stem, kp, model, issues=()):
    kp_ok(kp, 5)
    Q.append(saq_new(n, T, stem, kp, model, marks=5, issues=issues))


# ------------------------------------------------------------ numbers
dop = 2 * 2e6 * 0.5 * math.cos(math.radians(60)) / 1540
assert round(dop) == 649
r_val = (0.02 / 1.0) / (0.04 / 1.0)
assert abs(r_val - 0.5) < 1e-9
dose1, dose3 = 3.6, 3.6 / 9
dose_shield = dose3 / 2 ** 4
hours_free = 20 / dose3
assert (round(dose3, 2), round(dose_shield, 4), round(hours_free)) == (0.4, 0.025, 50)
cm_out = 1e-3 * (1000 / 10 ** (100 / 20))
assert abs(cm_out - 1e-5) < 1e-12
cyl_l = 7000
o2_5 = cyl_l / 5 / 60
assert round(o2_5, 1) == 23.3
led_years = 20000 / 16 / 365
assert round(led_years, 1) == 3.4

sa(1, """Answer the following on pulse oximetry.
a) State the principle of operation. (2 marks)
b) In a probe the red channel has AC 0.02 and DC 1.0 and the infrared channel has AC 0.04 and DC 1.0. Calculate the ratio R = (AC/DC red) / (AC/DC infrared) and state how SpO2 is obtained from it. (1.5 marks)
c) State two causes of false readings. (1.5 marks)""",
   [("a) Oxyhaemoglobin and deoxyhaemoglobin absorb red (about 660 nm) and infrared (about 940 nm) light differently (Beer-Lambert law); LEDs of the two wavelengths shine through a finger/ear, a photodiode on the other side measures the transmitted light; only the pulsatile (AC) part, caused by arterial blood, is used, which removes tissue and venous absorption (2 marks)", 2),
    (f"b) R = (0.02/1.0)/(0.04/1.0) = {r_val:.1f}; the monitor converts R to SpO2 with an empirical calibration curve stored in the device (R about 0.5 corresponds to high saturation in the high 90s; R = 1 to about 85 per cent) (1.5 marks)", 1.5),
    ("c) Motion, poor perfusion/ cold fingers, nail polish, bright ambient light, carboxyhaemoglobin (reads falsely high), methaemoglobin, severe anaemia, dark skin pigment (small overestimate) (1.5 marks)", 1.5)],
   f"""a) Oxygenated and deoxygenated haemoglobin absorb light differently: deoxyhaemoglobin absorbs more red light (about 660 nm) while oxyhaemoglobin absorbs more infrared (about 940 nm). Two LEDs shine alternately through the finger or earlobe and a photodiode on the other side measures the transmitted light. Only the pulsating (AC) component, produced by arterial blood volume change with each heartbeat, is used, so absorption by tissue, bone and venous blood (the DC part) is cancelled out.
b) R = (0.02 / 1.0) / (0.04 / 1.0) = {r_val:.1f}. The ratio is looked up in an empirical calibration curve (made from measurements on healthy volunteers) built into the device to give SpO2; a ratio near 0.5 corresponds to a saturation in the high 90s, and a ratio of 1 to about 85 per cent.
c) False readings occur with movement, cold or poorly perfused fingers, nail polish, strong ambient light, carbon monoxide poisoning (carboxyhaemoglobin is read as oxyhaemoglobin, so the value is falsely high), methaemoglobinaemia and severe anaemia.""")

sa(2, """Answer the following on steam sterilisation (autoclave).
a) Explain the principle and name the two main types of steriliser. (2 marks)
b) Give two typical time-temperature combinations for wrapped instruments. (1.5 marks)
c) List the checks a biomedical engineer makes during planned maintenance. (1.5 marks)""",
   [("a) Moist heat under pressure: saturated steam at high temperature denatures proteins and kills spores; steam condenses on items and releases latent heat; types: gravity-displacement (downward displacement) and pre-vacuum (dynamic air removal) (2 marks)", 2),
    ("b) Gravity displacement: 121 C for 30 minutes (wrapped); pre-vacuum: 132 C for 4 minutes (wrapped), as minimum exposure times in the CDC guideline (1.5 marks)", 1.5),
    ("c) Door gasket and safety valve, pressure and temperature gauges/ sensors calibration, steam trap and strainer, heater/ steam generator and water quality, vacuum pump and leak test, printer/ cycle record, Bowie-Dick and biological/ chemical indicators, earthing and electrical safety (1.5 marks)", 1.5)],
   """a) A steam steriliser kills micro-organisms, including spores, with saturated steam under pressure. The steam condenses on the cooler load and releases its latent heat, raising the temperature of the items quickly and coagulating microbial proteins. Gravity-displacement sterilisers push air out by the lighter steam through a drain; pre-vacuum (dynamic air removal) sterilisers remove air with a vacuum pump before steam is admitted, which gives better steam penetration into packs and hollow items and a shorter cycle.
b) The CDC guideline gives minimum exposure times for wrapped healthcare supplies of 30 minutes at 121 degrees C in a gravity-displacement steriliser and 4 minutes at 132 degrees C in a pre-vacuum steriliser (plus a drying period).
c) Planned maintenance checks: the door gasket and locking; the safety valve and pressure relief; the temperature and pressure gauges and sensors (calibrate against a reference); the steam trap, filters and strainers; the steam generator or heater and water quality (descaling); the vacuum pump and a vacuum leak test for pre-vacuum models; the cycle printer or record; a Bowie-Dick (air removal) test and the use of chemical and biological indicators; and earthing and electrical safety.""",
   [S_STEAM])

sa(3, """Explain the working of an electrosurgical unit (diathermy).
a) Describe the principle and the frequency used. (2 marks)
b) Differentiate monopolar and bipolar modes. (1.5 marks)
c) State the safety measures to avoid patient burns. (1.5 marks)""",
   [("a) High-frequency alternating current (about 0.3-5 MHz, typically 0.5 MHz) passed through tissue produces heat at the active electrode because of high current density; at this frequency it does not stimulate nerves and muscle; waveform: continuous for cutting, interrupted/ modulated for coagulation (2 marks)", 2),
    ("b) Monopolar: active electrode at the surgical site, current returns through the patient to a large return (neutral) plate; bipolar: current flows only between the two tips of forceps, so less spread (1.5 marks)", 1.5),
    ("c) Correct, full contact return plate away from bony prominences/ metal implants and scars; no direct contact of patient with earthed metal; remove jewellery; dry skin; non-flammable skin preparation; return electrode contact quality monitor; keep leads away from ECG leads; check the unit and cables before use (1.5 marks)", 1.5)],
   """a) The unit generates a high-frequency alternating current (typically a few hundred kilohertz to a few megahertz) that passes through the tissue. At this frequency the current does not cause nerve and muscle stimulation (electric shock), and the heat produced at the small active electrode, where the current density is high, vaporises or coagulates tissue. A continuous waveform gives cutting; an interrupted or modulated waveform of high peak voltage gives coagulation; a blend mixes the two.
b) In monopolar mode the surgeon's active electrode is at the operating site and the current returns through the body to a large return (neutral) plate fixed to the patient, which has a low current density and so produces no heating. In bipolar mode the current passes only between the two tips of the forceps, so the path in the body is very small, which is safer for pacemaker patients and small structures.
c) Burn prevention: apply the whole return plate on clean, dry, well-perfused muscular skin near the site (not over bone prominences, scars or metal implants); use a return electrode contact quality monitor (alarm); keep the patient from touching earthed metal parts; keep cables from forming loops or touching the skin; do not use flammable skin preparations or oxygen-enriched areas without precaution; remove metal jewellery; and test the unit and accessories before use.""")

sa(4, f"""Answer the following on Doppler ultrasound.
a) State the Doppler equation for blood flow velocity. (1 mark)
b) A 2 MHz probe is used with the beam at 60 degrees to a vessel and the blood speed is 0.5 m/s. Take the speed of sound in tissue as 1540 m/s. Calculate the Doppler shift. (2 marks)
c) Differentiate continuous wave and pulsed wave Doppler. (2 marks)""",
   [("a) delta f = 2 f0 v cos(theta) / c (delta f Doppler shift, f0 transmitted frequency, v blood speed, theta beam-flow angle, c speed of sound) (1 mark)", 1),
    (f"b) delta f = 2 x 2 x 10^6 x 0.5 x cos 60 / 1540 = 2 x 10^6 x 0.5 / 1540 = {dop:.0f} Hz (audible range) (2 marks)", 2),
    ("c) CW: separate transmit and receive crystals working continuously, no range resolution, can measure high velocities without aliasing; PW: a single crystal transmits short bursts and listens in between, gives depth (range gating) but velocity limited by pulse repetition frequency (aliasing) (2 marks)", 2)],
   f"""a) delta f = 2 f0 v cos(theta) / c, where f0 is the transmitted frequency, v the speed of the blood, theta the angle between the beam and the flow direction and c the speed of sound in tissue.
b) delta f = 2 x (2 x 10^6) x 0.5 x cos 60 degrees / 1540 = (2 x 10^6 x 0.5) / 1540 = {dop:.0f} Hz. The shift is in the audible range, which is why Doppler instruments can feed the signal to a loudspeaker.
c) Continuous wave Doppler uses two crystals, one transmitting and one receiving all the time; it measures high velocities without aliasing but has no information on depth. Pulsed wave Doppler uses short bursts from one crystal with a gate set to a chosen depth, so the position of the vessel is known, but the highest velocity that can be measured is limited by the pulse repetition frequency (aliasing occurs above half of it).""")

sa(5, f"""Answer the following on radiation protection in a radiology department.
a) State the three basic principles of radiation protection and the dose limits recommended by ICRP for workers and the public. (2 marks)
b) For the scatter radiation at 1 m from a patient, the dose rate is {dose1:.1f} mSv/h (a hypothetical value). Calculate the dose rate at 3 m. (1.5 marks)
c) A lead apron attenuates the radiation by 4 half-value layers. By what factor is the dose reduced and what is the dose rate at 3 m behind it? (1.5 marks)""",
   [("a) Justification, optimisation (ALARA: time, distance, shielding), dose limitation; ICRP 103: workers 20 mSv/year averaged over 5 years (not above 50 mSv in one year), public 1 mSv/year (2 marks)", 2),
    (f"b) Inverse square law: dose rate at 3 m = {dose1:.1f} x (1/3)^2 = {dose3:.1f} mSv/h (1.5 marks)", 1.5),
    (f"c) Factor = (1/2)^4 = 1/16 (0.0625); {dose3:.1f}/16 = {dose_shield:.3f} mSv/h (1.5 marks)", 1.5)],
   f"""a) The three principles are justification (the benefit of any exposure must outweigh the risk), optimisation (keep doses as low as reasonably achievable using short time, long distance and shielding) and dose limitation. ICRP Publication 103 recommends an effective dose limit of 20 mSv per year averaged over five years (and no more than 50 mSv in any single year) for radiation workers and 1 mSv per year for the public.
b) The dose rate falls with the square of the distance: at 3 m it is {dose1:.1f} x (1/3)^2 = {dose3:.1f} mSv/h. At this rate a worker would reach 20 mSv in {hours_free:.0f} hours, so shielding and time limits are still needed.
c) Four half-value layers reduce the dose by (1/2)^4 = 1/16, so the dose rate behind the apron at 3 m is {dose3:.1f}/16 = {dose_shield:.3f} mSv/h (the figures are hypothetical).""",
   [S_ICRP])

sa(6, f"""An ECG amplifier is built with an instrumentation amplifier of differential gain 1000 and a CMRR of 100 dB.
a) Define CMRR. (1 mark)
b) A 50 Hz common-mode interference of 1 mV amplitude appears on both electrodes while the ECG signal is 1 mV. Calculate the amplitude of the amplified ECG and of the interference at the output. (2 marks)
c) State two circuit techniques that further reduce mains interference. (2 marks)""",
   [("a) CMRR = differential gain / common-mode gain (in dB: 20 log of the ratio); measures how well the amplifier rejects signals common to both inputs (1 mark)", 1),
    (f"b) CMRR 100 dB = 10^5, so common-mode gain = 1000/10^5 = 0.01; ECG output = 1 mV x 1000 = 1 V; interference output = 1 mV x 0.01 = {cm_out * 1e6:.0f} microvolt, which is 10^-5 of the ECG output (2 marks)", 2),
    ("c) Right-leg drive (driven-right-leg) circuit, shielded and twisted leads, input filter/ notch filter, good electrode contact and low skin impedance, isolation amplifier, patient grounding (2 marks)", 2)],
   f"""a) The common-mode rejection ratio is the ratio of the differential gain to the common-mode gain; in decibels CMRR = 20 log10(Ad/Acm). A high value means the amplifier removes interference that appears equally on both inputs.
b) 100 dB corresponds to a ratio of 10^5, so the common-mode gain is 1000 / 10^5 = 0.01. The ECG of 1 mV is amplified to 1 mV x 1000 = 1 V. The 1 mV common-mode interference becomes 1 mV x 0.01 = {cm_out * 1e6:.0f} microvolt, only 10^-5 of the ECG output, so it is negligible (in practice the CMRR is reduced by unequal electrode impedances, so the real interference is greater).
c) A right-leg drive circuit senses the common-mode voltage on the body, inverts it and feeds it back through the right leg electrode, cancelling the interference; shielded twisted lead wires reduce capacitively coupled mains pickup; other aids are a 50 Hz notch filter, low skin-electrode impedance (clean skin, good gel) and an isolation stage.""")

sa(7, f"""Answer the following on oxygen concentrators.
a) Explain the working principle (pressure swing adsorption). (2 marks)
b) State the typical oxygen purity and two checks made during maintenance. (1.5 marks)
c) A 7000 litre cylinder is used at 5 L/min. How long will it last and why is a concentrator an alternative where supply is difficult? (1.5 marks)""",
   [("a) Compressor feeds air through a zeolite sieve bed that adsorbs nitrogen at high pressure; oxygen-rich gas goes to a product tank; the two beds alternate, the saturated bed is depressurised and purged; filters, flow meter and alarms (2 marks)", 2),
    ("b) Typical output about 90-96 per cent (5 L/min units about 93 +/- 3 per cent); checks: oxygen purity with an analyser, flow and pressure, inlet and bacterial filters, cooling fan, hours meter and alarms, power cord, sieve bed condition (1.5 marks)", 1.5),
    (f"c) 7000/5 = 1400 minutes = {o2_5:.1f} hours; the concentrator needs only electricity and clean air, so no refilling or transport from the plant (1.5 marks)", 1.5)],
   f"""a) An oxygen concentrator uses pressure swing adsorption. A compressor pushes filtered room air at pressure through a bed of zeolite sieve that adsorbs nitrogen preferentially, so the gas leaving the bed is rich in oxygen and passes to a product tank, from which the flow meter delivers it to the patient. Two beds work alternately: while one produces oxygen, the other is depressurised and purged with some product gas to release the nitrogen. Inlet filters, a pressure regulator and alarms (low purity, low flow, power failure) complete the system.
b) Concentrators typically give about 90 to 96 per cent oxygen (a 5 L/min medical unit is specified at 93 per cent plus or minus 3). Maintenance checks include measuring purity with an oxygen analyser, checking flow and outlet pressure, cleaning or replacing the cabinet and bacterial filters, checking the cooling fan, alarms and hours meter and the power cord, and replacing the sieve beds or compressor when the purity falls.
c) 7000 L / 5 L/min = 1400 minutes = {o2_5:.1f} hours. A concentrator needs only electricity and room air, so it avoids refilling and the transport of cylinders on mountain roads, though it needs a stable power supply (a stabiliser or UPS) and regular maintenance.""",
   [S_O2])

sa(8, """Explain how an automatic oscillometric non-invasive blood pressure (NIBP) monitor measures blood pressure.
a) Describe the method and the block diagram. (3 marks)
b) State two sources of measurement error. (2 marks)""",
   [("a) Cuff is inflated above systolic pressure then deflated stepwise; pressure transducer senses the small oscillations superimposed on cuff pressure; amplitude is largest at mean arterial pressure; systolic and diastolic are calculated from fixed fractions of the maximum amplitude by an algorithm; block diagram: pump, valve, cuff, pressure transducer, amplifier/ filter, ADC, microcontroller, display, safety (over-pressure) circuits", 3),
    ("b) Wrong cuff size, cuff not at heart level, patient movement, arrhythmia, irregular pulse, shivering, kinked tube, leaks; calibration drift of the transducer", 2)],
   """a) The cuff is inflated by a pump above the expected systolic pressure and the exhaust valve then releases the pressure in steps. The pressure transducer measures the cuff pressure, and the small pressure oscillations caused by arterial pulsations are separated by a band-pass filter, amplified and digitised. The oscillation amplitude rises as the cuff pressure falls, reaches a maximum close to the mean arterial pressure and then falls. The microcontroller finds the maximum and calculates the systolic and diastolic pressures from characteristic fractions of the maximum amplitude (an algorithm specific to the manufacturer). Block diagram: pump and valve, cuff and tube, pressure transducer, amplifier and filter, ADC, microcontroller (algorithm, timing, over-pressure safety), display and alarms.
b) Errors arise from a cuff of the wrong size (too small reads high), a cuff not at heart level, patient movement, shivering, arrhythmias such as atrial fibrillation which give irregular oscillations, kinked tubing or leaks, and transducer drift, which is why the device is calibrated against a reference manometer.""")

sa(9, f"""Answer the following on neonatal phototherapy.
a) Explain how phototherapy treats neonatal jaundice. (2 marks)
b) State the light specification of an intensive phototherapy unit and how it is checked. (1.5 marks)
c) An LED phototherapy lamp has a rated life of 20 000 hours and is used 16 hours a day. How many years will it last? List two safety precautions. (1.5 marks)""",
   [("a) Blue light changes bilirubin in the skin into water-soluble isomers (photoisomerisation, lumirubin) which are excreted in bile and urine without liver conjugation (2 marks)", 2),
    ("b) Narrow-spectrum blue light about 460-490 nm (peak about 475 nm), irradiance at least 30 microwatt per cm2 per nm at the baby's skin; measured with a suitably calibrated radiometer at the baby's position; also check total irradiance and uniform footprint (1.5 marks)", 1.5),
    (f"c) 20 000 / 16 = 1250 days = {led_years:.1f} years; safety: eye protection for the baby, keep the baby's temperature monitored, correct distance, keep the unit clean and lamp hours recorded; electrical safety check (1.5 marks)", 1.5)],
   f"""a) Blue light is absorbed by unconjugated bilirubin in the skin and changes its shape (photoisomerisation and cyclisation to lumirubin). These altered forms are water-soluble, so they can be excreted in bile and urine without the slow conjugation step in the liver, and the serum bilirubin falls.
b) Intensive phototherapy uses narrow-spectrum blue light in the band of about 460 to 490 nm (central wavelength about 475 nm) with an irradiance of at least 30 microwatts per square centimetre per nanometre measured at the baby's skin. The irradiance must be checked with a suitably calibrated radiometer placed at the baby's position (at several points), at commissioning and during routine maintenance; the lamp-to-baby distance is set as the manufacturer recommends.
c) 20 000 hours / 16 hours a day = 1250 days = {led_years:.1f} years. Safety: cover the baby's eyes with an opaque shield, monitor the baby's temperature and hydration, keep the lamp clean, record hours and replace modules as their output falls, and carry out electrical safety checks.""",
   [S_PHOTO])

# ------------------------------------------------------------ cases
CASEL = []


def cs(intro, items, issues=()):
    assert sum(it[1] for it in items) == 50, sum(it[1] for it in items)
    for it in items:
        kp_ok(it[2], it[1])
    CASEL.append((intro, items, list(issues)))


# ===== Case 1: oxygen supply for a district hospital
icu, ward, neo, ot = (6, 10), (20, 4), (4, 1.5), (2, 6)
peak = sum(n * f for n, f in (icu, ward, neo, ot))
mean = peak * 0.6
daily_l = mean * 1440
cyl7 = 7000
n_cyl = math.ceil(daily_l / cyl7)
conc = math.ceil(peak / 5)
assert (peak, round(mean, 1), round(daily_l), n_cyl, conc) == (158, 94.8, 136512, 20, 32), (peak, mean, daily_l, n_cyl, conc)
cs(f"""Case I: Oxygen supply for a district hospital
You are the biomedical engineer of a 60-bed district hospital in Bhutan that receives oxygen cylinders by road from a plant three hours away; the road is sometimes closed in the monsoon. The hospital has a 6-bed HDU/ICU (about 10 L/min per patient at peak), 20 ward patients on oxygen (4 L/min each), 4 neonatal cots (1.5 L/min each) and 2 operating theatres (6 L/min each during surgery). Assume that on average only 60 per cent of the peak flow is actually used over 24 hours and that cylinders contain 7000 litres.""",
   [("1. Calculate the peak oxygen demand, the average daily consumption and the number of 7000 litre cylinders needed per day. Comment on the result.", 15,
     [(f"Peak = 6 x 10 + 20 x 4 + 4 x 1.5 + 2 x 6 = 60 + 80 + 6 + 12 = {peak:.0f} L/min", 4), (f"Average flow = 0.6 x {peak:.0f} = {mean:.1f} L/min; daily = {mean:.1f} x 1440 = {daily_l:,.0f} litres (about {daily_l / 1000:.0f} m3)", 5), (f"Cylinders = {daily_l:,.0f}/7000 = {daily_l / 7000:.1f}, so {n_cyl} cylinders per day (about 600 per month); concerns: storage space, handling, supply interruptions, cost and a reserve of 3-7 days", 6)],
     f"Peak demand = (6 x 10) + (20 x 4) + (4 x 1.5) + (2 x 6) = 60 + 80 + 6 + 12 = {peak:.0f} L/min. Average flow = 0.6 x {peak:.0f} = {mean:.1f} L/min, which gives {mean:.1f} x 1440 minutes = {daily_l:,.0f} litres a day (about {daily_l / 1000:.0f} cubic metres). A 7000 litre cylinder supplies {daily_l / 7000:.1f} of these, so {n_cyl} cylinders are used every day, about 600 a month. That is a heavy load for handling, storage and transport, and the hospital would need a reserve stock for several days of road closure, so another source of oxygen should be considered."),
    ("2. Compare the options of cylinders, oxygen concentrators and a pressure swing adsorption (PSA) plant for this hospital.", 15,
     [("Cylinders: easy, no electricity, but recurring transport cost, refilling dependence, handling hazards, limited by road", 4), (f"Concentrators: need electricity (stabiliser/ UPS); {conc} units of 5 L/min for the peak (not practical for ICU/ OT; useful for wards and neonates, as back-up)", 5), ("PSA plant: produces oxygen on site (about 93-95 per cent), pipeline to wards, cylinder manifold back-up, higher capital and maintenance cost, trained staff, stable power; best for continuous high demand", 6)],
     f"Cylinders are simple and need no electricity, but the hospital depends on roads and an outside plant, and there are handling and storage hazards and recurring costs. Concentrators (typically 90 to 96 per cent oxygen at up to 5 or 10 L/min) need only electricity; meeting the peak demand would need {conc} units of 5 L/min, which is not practical, but a few units are useful for wards and neonates and as back-up. A PSA plant makes oxygen on site from air (a purity of about 93 to 95 per cent), can supply the ICU, wards and theatres through a pipeline, and can fill cylinders; it has a high capital cost and needs stable power, trained staff and a maintenance contract. A good solution is a PSA plant sized for the peak plus a manifold with cylinders as an emergency reserve and concentrators as a third layer.",
     [S_O2]),
    ("3. Describe the planned maintenance programme for the oxygen system (plant, pipeline and outlets).", 12,
     [("Daily: pressure, purity (analyser), alarms, cylinder stock; weekly/ monthly: filters, dryers, compressor oil/ belts, receiver drain", 5), ("Pipeline: leak test, outlets, flow meters, regulators, pressure test after repairs; colour coding", 4), ("Records, spare parts, staff training, log of hours; annual overhaul by supplier", 3)],
     "Daily: check the plant pressure and flow, the oxygen purity with a calibrated analyser, alarms and the stock of cylinders. Weekly and monthly: clean or replace the air filters, drain the receivers and condensate traps, check the compressor oil level, belts and temperatures, and the dryer. Pipeline: leak and pressure tests, inspection of wall outlets, flow meters and regulators, labelling and gas-specific connectors, and a full test after any repair before use. Keep logbooks (hours run, purity readings), spare parts, trained operators, and an annual overhaul by the supplier under the maintenance contract."),
    ("4. State the safety precautions for oxygen systems in the hospital.", 8,
     [("Fire hazard: no oil/grease, no smoking or flames, oxygen-compatible materials, ventilation", 3), ("Cylinders: secured upright, valve protection, correct gas colour and labelling, trained handling, store away from heat", 3), ("Alarms for low pressure, backup supply, staff training and emergency plan", 2)],
     "Oxygen supports combustion, so there must be no smoking, naked flame or oil and grease near oxygen equipment, and only oxygen-compatible materials are used. Cylinders are kept upright and secured with chains, with valve guards, stored away from heat in a ventilated room, correctly colour coded and labelled, and moved on trolleys by trained staff. Pipelines need pressure alarms, a back-up supply that starts automatically, and staff are trained in emergency procedures.")
   ])

# ===== Case 2: clinical laboratory equipment
a_std, a_sam, c_std = 0.250, 0.375, 100
c_sam = a_sam / a_std * c_std
r_cm, rpm = 12, 3000
rcf = 1.118e-5 * r_cm * rpm ** 2
z = (105 - 100) / 2
assert round(c_sam) == 150 and round(rcf) == 1207 and z == 2.5
cs(f"""Case II: Equipment of a new hospital laboratory
A new district hospital laboratory is being commissioned. You are the biomedical engineer in charge of its photometer, centrifuge and chemistry analyser. A glucose assay with a spectrophotometer gives an absorbance of {a_std} for a standard of {c_std} mg/dL and {a_sam} for a patient sample. The centrifuge has a rotor radius of {r_cm} cm and runs at {rpm} rpm. The daily quality control (QC) sample has a target mean of 100 mg/dL and a standard deviation of 2 mg/dL; today's result is 105 mg/dL.""",
   [("1. Explain the principle of the spectrophotometer with a block diagram, and calculate the patient's glucose concentration (state the law used).", 15,
     [("Beer-Lambert law: absorbance A = epsilon x c x l, proportional to concentration at fixed path length; limits (linear range)", 4), ("Block diagram: lamp - monochromator/ filter - cuvette - detector (photodiode/ PMT) - amplifier - ADC - display", 5), (f"Sample = (A sample / A standard) x standard concentration = ({a_sam}/{a_std}) x {c_std} = {c_sam:.0f} mg/dL", 4), ("Blank and wavelength selection; maintenance (lamp, wavelength accuracy check, cuvette cleaning)", 2)],
     f"A spectrophotometer measures how much light of a selected wavelength is absorbed by a coloured solution. By the Beer-Lambert law the absorbance A = (molar absorptivity) x concentration x path length, so at a fixed path length the absorbance is proportional to concentration within the linear range. Block diagram: light source (tungsten or LED/ deuterium lamp) -> monochromator or interference filter selecting the wavelength -> cuvette with the sample -> detector (photodiode or photomultiplier) -> amplifier -> ADC -> display and data output. Calculation: concentration of the sample = (A sample / A standard) x concentration of the standard = ({a_sam} / {a_std}) x {c_std} = {c_sam:.0f} mg/dL. Always zero the instrument with a reagent blank, and check wavelength accuracy, stray light and lamp output periodically."),
    ("2. Calculate the relative centrifugal force (RCF) from the rotor radius and speed using RCF = 1.118 x 10^-5 x r(cm) x rpm^2. Explain how a centrifuge is checked and maintained.", 15,
     [(f"RCF = 1.118 x 10^-5 x {r_cm} x {rpm}^2 = {rcf:.0f} x g", 5), ("Checks: speed with a tachometer, timer, temperature (refrigerated), imbalance sensor, lid interlock", 4), ("Maintenance: balance tubes, brushes of motor, rotor and bucket inspection (cracks, corrosion), cleaning, lubrication, record of rotor hours, spills; electrical safety", 4), ("Safety: closed lid, balanced loads, biosafety aerosol containment", 2)],
     f"RCF = 1.118 x 10^-5 x 12 x 3000^2 = 1.118 x 10^-5 x 12 x 9 x 10^6 = {rcf:.0f} x g (about 1200 g). Checks: measure the actual speed with an optical tachometer and compare with the display; check the timer and, for refrigerated models, the temperature; test the imbalance cut-out and the lid interlock. Maintenance: inspect the rotor and buckets for cracks and corrosion and log the rotor hours; check or replace motor brushes (brush motors); clean and disinfect after spills; lubricate the bearings as the manual says; always balance the tubes; and carry out electrical safety tests. Safety rules: never open the lid until the rotor stops, balance the load and use sealed buckets for infectious samples."),
    ("3. Explain Levey-Jennings quality control and decide whether today's QC result is acceptable.", 10,
     [("Control chart: mean and +/-1, 2, 3 SD limits; results plotted daily; Westgard rules (1-2s warning, 1-3s reject, 2-2s, R-4s)", 4), (f"Z-score = (105 - 100)/2 = {z:.1f} SD: above +2 SD warning limit but below +3 SD", 3), ("Action: not a rejection by 1-3s alone, check other rules/ previous points, repeat control, check reagents/ calibration before releasing patient results", 3)],
     f"A Levey-Jennings chart plots daily control values against the mean with lines at +/-1, 2 and 3 standard deviations. The Westgard rules judge them: 1-2s is a warning when one value exceeds 2 SD, 1-3s rejects a run when a value exceeds 3 SD, 2-2s (two values beyond 2 SD on the same side) and R-4s (range of two values beyond 4 SD) show systematic or random error. Today's z = (105 - 100)/2 = {z:.1f} SD, so it is beyond the +2 SD warning limit but within 3 SD: the 1-2s warning is triggered, not an automatic rejection. Look at the earlier points (trend), repeat the control, and check reagents, calibration and the instrument before releasing patient results if another rule is broken."),
    ("4. Describe the principle of a semi-automated chemistry analyser and list its maintenance routines.", 10,
     [("Principle: sample and reagent pipetted into cuvettes, incubated, photometric measurement at set wavelengths, calibration curve gives concentration", 4), ("Daily: probe wash, water/ waste, lamp check, cuvette wash; weekly: filter, tubing; periodic: lamp change, pipette calibration, photometer check", 4), ("Records and QC; calibrators and reagent handling", 2)],
     "A chemistry analyser aspirates a small sample and reagent with a precision pipette into a cuvette or flow cell, mixes and incubates them at constant temperature, and measures absorbance at the selected wavelength (end-point or kinetic reading). The result is calculated from a calibration curve made with calibrators and checked with controls. Routine maintenance: daily wash of probes and lines, check of water and waste, and a lamp and cuvette check; weekly cleaning of filters and tubing; at set intervals replacement of the lamp, calibration of the pipette volume and temperature, and photometer accuracy tests; records of all maintenance and QC.")
   ])

# ===== Case 3: hospital power supply
loads = {"surgical lights": 300, "anaesthesia machine": 400, "monitor and syringe pumps": 200, "electrosurgical unit": 400, "suction": 300, "ventilator": 300}
p_w = sum(loads.values())
pf = 0.8
s_va = p_w / pf
wh = p_w * 0.5
volt, dod, eta = 48, 0.8, 0.9
ah = wh / (volt * dod * eta)
ups_kva = 3.0
assert p_w == 1900 and abs(s_va - 2375) < 1e-9 and round(ah, 1) == 27.5, (p_w, s_va, ah)
cs(f"""Case III: Reliable power for the operating theatre
The district hospital's operating theatre (OT) is supplied from the grid, which fails several times a month, and a standby generator takes about 30 seconds to start. The theatre loads are: surgical lights 300 W, anaesthesia machine 400 W, patient monitor and syringe pumps 200 W, electrosurgical unit 400 W, suction 300 W and ventilator 300 W. The power factor of the load is {pf}. The hospital management asks you to design the protection of the theatre.""",
   [("1. Calculate the total load in watts and the minimum UPS rating in kVA, then choose a standard rating.", 10,
     [(f"Total real power = 300 + 400 + 200 + 400 + 300 + 300 = {p_w} W", 3), (f"Apparent power S = P / PF = {p_w}/{pf} = {s_va:.0f} VA = {s_va / 1000:.2f} kVA", 3), (f"Add 25-30 per cent margin for starting and growth: {s_va * 1.25 / 1000:.1f} kVA, choose a standard {ups_kva:.0f} kVA online double-conversion UPS", 4)],
     f"The total real power is 300 + 400 + 200 + 400 + 300 + 300 = {p_w} W. With a power factor of {pf}, the apparent power is {p_w} / {pf} = {s_va:.0f} VA = {s_va / 1000:.2f} kVA. Adding about 25 per cent margin for inrush and future loads gives {s_va * 1.25 / 1000:.1f} kVA, so a standard {ups_kva:.0f} kVA online (double-conversion) UPS is selected, which supplies a clean sine wave with no break during the changeover to the generator."),
    ("2. Calculate the battery capacity needed for 30 minutes of backup at the full load of the theatre with a 48 V battery bank, 80 per cent permitted depth of discharge and 90 per cent inverter efficiency.", 10,
     [(f"Energy = {p_w} W x 0.5 h = {wh:.0f} Wh", 3), (f"Capacity = {wh:.0f} / (48 x 0.8 x 0.9) = {ah:.1f} Ah at 48 V; choose the next standard size (for example four 12 V 40 Ah batteries in series) giving an ageing margin", 5), ("Comment: lead-acid or lithium; ageing, temperature, periodic discharge test", 2)],
     f"Energy needed = {p_w} W x 0.5 h = {wh:.0f} Wh. Battery capacity = energy / (voltage x depth of discharge x inverter efficiency) = {wh:.0f} / (48 x 0.8 x 0.9) = {ah:.1f} Ah at 48 V. In practice a larger standard size (for example four 12 V, 40 Ah sealed batteries in series) is chosen to allow for battery ageing and temperature. Battery health is checked with a periodic discharge test, and lead-acid batteries are replaced after about 3 to 5 years."),
    ("3. Explain the earthing and isolated power system that protect patients in the theatre.", 10,
     [("Equipotential bonding of all conductive parts to a common earth point (low resistance), earth continuity tests", 3), ("Isolation transformer (IT system) gives an unearthed supply so a first fault causes no shock current", 3), ("Line insulation monitor alarms when leakage rises; regular testing; equipment leakage current limits", 4)],
     "All exposed metal parts in the theatre (equipment cases, pipes, trolley and operating table frame) are bonded to a common equipotential earth point, and the earth resistance and continuity are tested regularly, so that no dangerous voltage difference can occur between objects touched by the surgeon or patient. An isolation transformer in the theatre supplies an unearthed (IT) circuit, so a first fault between a live conductor and earth does not make current flow through a person touching earth. A line insulation monitor measures the leakage to earth and gives an alarm if the insulation resistance falls below the set value so that the fault can be traced; the equipment leakage current is also tested as part of electrical safety checks."),
    ("4. Describe the preventive maintenance of the UPS, battery and generator.", 8,
     [("UPS: visual check, ventilation/ dust, bypass test, alarms, load test, firmware; batteries: voltage, terminals, electrolyte level, discharge test, temperature", 4), ("Generator: fuel, oil, coolant, battery, monthly test run on load, automatic transfer switch test, exhaust, log", 4)],
     "UPS and batteries: check the display and alarms, remove dust and keep the room cool and ventilated, test the bypass, check the load percentage, clean the terminals, measure the battery bank voltage and individual cells, and do a discharge test every six to twelve months. Generator: check fuel, engine oil, coolant, the starter battery and the exhaust, run the set on load every month, test the automatic transfer switch, and keep a logbook of hours and faults."),
    ("5. Explain how the UPS, generator and automatic transfer switch work together, and compare offline, line-interactive and online UPS types.", 12,
     [("Sequence: grid fails, UPS battery carries the load at once (no break), generator starts in about 30 s, ATS transfers the load, UPS recharges; when the grid returns the ATS transfers back", 5), ("Offline (standby): switches to battery in a few milliseconds, simple, cheap; line-interactive: with voltage regulation (AVR), small step; online double-conversion: load always runs from the inverter, zero transfer time, best isolation from supply disturbances, used for critical areas", 5), ("Reason for choosing online for theatre; bypass for maintenance", 2)],
     "When the grid fails the UPS battery takes the load without any break; the generator starts and reaches speed in about 30 seconds, the automatic transfer switch (ATS) connects the generator to the UPS input, and the UPS recharges its batteries. When the grid returns, the ATS transfers back and the generator stops after a cool-down. An offline (standby) UPS passes mains to the load and switches to the inverter in a few milliseconds when the supply fails; a line-interactive UPS adds automatic voltage regulation; an online double-conversion UPS rectifies the supply and always feeds the load from the inverter, so there is no transfer time and the load is protected from surges, sags and noise. The online type with a maintenance bypass is the right choice for life-support equipment in a theatre.")
   ])

# ===== Case 4: tender evaluation
price = {"A": 18000, "B": 15500, "C": 21000}
tech = {"A": 82, "B": 70, "C": 90}
maint = {"A": 1800, "B": 2000, "C": 1500}
cons = {"A": 1200, "B": 1200, "C": 1000}
yrs = 10
lcc = {k: price[k] + yrs * (maint[k] + cons[k]) for k in price}
low = min(lcc.values())
fin = {k: low / lcc[k] * 100 for k in lcc}
ws = {k: 0.7 * tech[k] + 0.3 * fin[k] for k in lcc}
best = max(ws, key=ws.get)
assert lcc == {"A": 48000, "B": 47500, "C": 46000}, lcc
assert best == "C", ws
cs(f"""Case IV: Evaluating tenders for ICU ventilators
The Department has received three bids for an ICU ventilator. All bidders met the mandatory requirements. Technical scores (out of 100): A {tech['A']}, B {tech['B']}, C {tech['C']}. Purchase price: A {price['A']:,}, B {price['B']:,}, C {price['C']:,}. Annual maintenance cost: A {maint['A']:,}, B {maint['B']:,}, C {maint['C']:,}. Annual consumables: A {cons['A']:,}, B {cons['B']:,}, C {cons['C']:,} (all in the same currency units). Expected life is {yrs} years. The evaluation committee decides to use 70 per cent weight for the technical score and 30 per cent for the financial score, where the financial score is (lowest life-cycle cost / bidder's life-cycle cost) x 100.""",
   [("1. Calculate the life-cycle cost of each bid over the expected life (ignore discounting).", 12,
     [(f"A = {price['A']:,} + 10 x ({maint['A']:,} + {cons['A']:,}) = {lcc['A']:,}", 4), (f"B = {price['B']:,} + 10 x ({maint['B']:,} + {cons['B']:,}) = {lcc['B']:,}", 4), (f"C = {price['C']:,} + 10 x ({maint['C']:,} + {cons['C']:,}) = {lcc['C']:,}; lowest life-cycle cost is C although it has the highest purchase price", 4)],
     f"Life-cycle cost = purchase price + years x (annual maintenance + consumables). A: {price['A']:,} + 10 x ({maint['A']:,} + {cons['A']:,}) = {lcc['A']:,}. B: {price['B']:,} + 10 x ({maint['B']:,} + {cons['B']:,}) = {lcc['B']:,}. C: {price['C']:,} + 10 x ({maint['C']:,} + {cons['C']:,}) = {lcc['C']:,}. Bid C has the highest purchase price but the lowest cost over the life of the ventilator, which shows why the purchase price alone must not decide the award."),
    ("2. Compute the combined score of each bidder and recommend the winner.", 14,
     [(f"Financial scores: A = {low:,}/{lcc['A']:,} x 100 = {fin['A']:.1f}; B = {fin['B']:.1f}; C = 100", 5), (f"Combined = 0.7 x technical + 0.3 x financial: A = {ws['A']:.1f}; B = {ws['B']:.1f}; C = {ws['C']:.1f}", 6), (f"Recommend C (highest score {ws['C']:.1f}), subject to references, warranty, local service support and budget", 3)],
     f"Financial score = (lowest life-cycle cost / bidder's cost) x 100: A = {low:,}/{lcc['A']:,} x 100 = {fin['A']:.1f}; B = {low:,}/{lcc['B']:,} x 100 = {fin['B']:.1f}; C = 100. Combined score = 0.7 x technical + 0.3 x financial: A = 0.7 x {tech['A']} + 0.3 x {fin['A']:.1f} = {ws['A']:.1f}; B = 0.7 x {tech['B']} + 0.3 x {fin['B']:.1f} = {ws['B']:.1f}; C = 0.7 x {tech['C']} + 0.3 x 100 = {ws['C']:.1f}. Bidder C has the highest score and is recommended, subject to checks of references, the warranty, the availability of local service engineers and spare parts, and the available budget."),
    ("3. List the other factors, apart from price and technical performance, that the committee should evaluate for medical equipment in Bhutan.", 12,
     [("Warranty period, after-sales service and spare parts availability in or near Bhutan, response time", 4), ("Training of users and engineers, manuals, installation requirements (power, gases), consumables supply", 4), ("Standards and approvals (CE/ FDA/ ISO 13485, IEC 60601), reference sites, compatibility, delivery time, disposal", 4)],
     "Warranty period and what it covers; after-sales service (local agent or engineer in Bhutan, response time, spare parts stock, supply of consumables); training for users and biomedical staff and the supply of operation and service manuals; site requirements (power, gases, room); conformity with standards and approvals (CE or FDA marking, ISO 13485 quality system, IEC 60601 safety standards); compatibility with existing equipment; delivery time; references from other hospitals; the cost of consumables and software updates; and disposal at end of life."),
    ("4. Describe the acceptance (commissioning) tests you would do before the hospital pays for the ventilators.", 12,
     [("Check against the contract: model, accessories, serial numbers, documents, damage; installation in the ICU", 4), ("Functional and performance tests: modes, alarms, tidal volume/ pressure accuracy with a ventilator analyser/ test lung, FiO2, battery backup", 4), ("Electrical safety test and records; user training; asset registration and warranty start", 4)],
     "Check the delivery against the contract (model, accessories, consumables, serial numbers, manuals and certificates) and inspect for damage. Install in the ICU with the required power, medical gas and air connections. Run functional tests of all modes and alarms, and measure tidal volume, pressure, flow, PEEP, respiratory rate and FiO2 with a calibrated ventilator analyser and a test lung, and check the battery backup. Perform electrical safety tests (earth resistance and leakage current), record the results, complete user training, register the asset in the inventory and start the warranty period only after the signed acceptance certificate.")
   ])

for c, (intro, items, iss) in enumerate(CASEL, 1):
    extra = [x for it in items if len(it) > 4 and isinstance(it[4], list) for x in it[4]]
    iss = list(dict.fromkeys(list(iss) + extra))
    Q += case_new(GROUP_TAG, c, T, intro, [it[:4] for it in items], issues=iss)
assert len([q for q in Q if q["type"] == "short_answer"]) == 9 and len(CASEL) == 4
PATTERN = STANDARD
