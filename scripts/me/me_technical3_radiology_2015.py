"""ME Technical Paper III (Subject Specialisation Paper), Radiology, BCSE 2015 (exam held 11 October 2015) - real paper (PDF
sent by the founder; RCSC title "Subject Specialisation Paper for Radiology & Imaging Science Technology"). Standard pattern, the
same as the 2024 Radiology paper (the latest): 30 MCQs, 4 short answers x 5, Case 1 or 2 x 50. The 2015 paper already has this
layout (Case 1: 10+10+10+10+10; Case 2: 5+10+10+5+5+10+5), so it is ADDED to the pattern; no re-laying was needed.
Repeats (already live as real RCSC questions in other years; recorded as 2015 appearances, NOT loaded and not padded):
MCQ 2 (emulsion layer of a film), 7 (thickness of lead aprons), 9 (SI unit of absorbed dose), 10 (what does not affect beam
quality - mA), 16 (tube current in fluoroscopy), 17 (inversion recovery begins with an RF pulse of), 19 (spatial resolution in CT
is improved by), 24 (road mapping), 26 (stochastic effect example).
MCQs replaced by new ones (marked new): MCQ 1 (all electromagnetic radiation: options flawed, overlaps a live question on EM waves),
6 (collimation, compression, grids and air gap all IMPROVE contrast, so the question has no clear answer), 8 (first part of the
corpus callosum: rostrum or genu depending on the textbook), 27 (all four listed vessels can arise from the right coronary artery),
30 ('peaking artifact' - term not found in standard CT references (web search), answer cannot be confirmed).
Short answers 1-4 and both cases are loaded as set; the CT-generation and film diagrams are asked as text/labelled-diagram
descriptions in the model answers (no figure in the paper).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Radiology): BCSE 2015, batch 1"
GROUP_TAG = "radio2015"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "radiology"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "BCSE 2015 Main Examination, Technical Paper III, Radiology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Radiology"

MCQ = r"""[
 {
  "n": 1,
  "stem": "All electromagnetic radiation:",
  "opts": [
   "Travel through the vacuums with a different velocity",
   "Travel in straight lines",
   "Have the same wavelength",
   "Are able to penetrate a bricks wall"
  ]
 },
 {
  "n": 2,
  "stem": "The emulsion layer of a film consists of:",
  "opts": [
   "Calcium Tungstate and polyester",
   "Potassium bromide and gadolinium",
   "Gelatin and silver bromides",
   "Polyester and phenidone"
  ]
 },
 {
  "n": 3,
  "stem": "Why is carbon fibre selected for the table top of an X-ray table:",
  "opts": [
   "High attenuation of the material",
   "Higher absorption of the primary beam",
   "Cool to the touch",
   "Reduces dose when undertaking grid radiography"
  ]
 },
 {
  "n": 4,
  "stem": "Replenishment of processing solution:",
  "opts": [
   "Is activated by the crossover rollers",
   "Ensures chemicals operate at the correct temperature",
   "Prevents chemicals passing to waste",
   "Maintains solution activity"
  ]
 },
 {
  "n": 5,
  "stem": "What is used to carry out an erase cycle on a CR plate?",
  "opts": [
   "Eraser",
   "White light source",
   "Laser",
   "Heat source"
  ]
 },
 {
  "n": 6,
  "stem": "Which of the following factors does not reduce the contrast of the image?",
  "opts": [
   "Collimation",
   "Compression",
   "Use of grids",
   "Air gap technique"
  ]
 },
 {
  "n": 7,
  "stem": "The thickness of lead aprons is:",
  "opts": [
   "1mm",
   "2mm",
   "0.5mm",
   "0.25mm"
  ]
 },
 {
  "n": 8,
  "stem": "The first part of the corpus callosum is known as:",
  "opts": [
   "Rostrum",
   "Genu",
   "Trunk",
   "Splenium"
  ]
 },
 {
  "n": 9,
  "stem": "The S.I unit of absorbed dose is:",
  "opts": [
   "Becquerel (Bq)",
   "Curie (Ci)",
   "Gray (Gy)",
   "Roentgen (R)"
  ]
 },
 {
  "n": 10,
  "stem": "Which one of the following does not affect the quality / energy of the X-ray beam:",
  "opts": [
   "Atomic number of the target",
   "kV(tube voltage)",
   "mA (tube current)",
   "filtration"
  ]
 },
 {
  "n": 11,
  "stem": "The following are the advantages of high kVp technique, EXCEPT:",
  "opts": [
   "Scatter radiation is reduced",
   "Radiation close to the patient is reduced",
   "mAs can be reduced",
   "heating the X-ray tube is reduced"
  ]
 },
 {
  "n": 12,
  "stem": "The main source of scatter radiation during any radiological investigation is:",
  "opts": [
   "X-ray tube glass envelop",
   "X-ray grids",
   "Patient",
   "Patient table"
  ]
 },
 {
  "n": 13,
  "stem": "T1 weight MR images are commonly used for getting information about:",
  "opts": [
   "Pathology",
   "Morphology",
   "Patho-physiology",
   "Physiology"
  ]
 },
 {
  "n": 14,
  "stem": "The most important advantage of MRI over other imaging modalities is excellent:",
  "opts": [
   "Soft tissue contrast resolution",
   "Bone imaging",
   "Spatial resolution",
   "Signal to nose ratio"
  ]
 },
 {
  "n": 15,
  "stem": "The ultrasound display mode which has its application in echo cardiography is:",
  "opts": [
   "A-Mode",
   "B-Mode",
   "T-M Mode",
   "C-Mode"
  ]
 },
 {
  "n": 16,
  "stem": "The tube current used for fluoroscopic mode is:",
  "opts": [
   "<5mA",
   "50mA",
   "100mA",
   "200mA"
  ]
 },
 {
  "n": 17,
  "stem": "Inversion recovery pulse sequence in MRI begins with a RF pulse of:",
  "opts": [
   "150",
   "300",
   "900",
   "1800"
  ]
 },
 {
  "n": 18,
  "stem": "Motion artifacts in MR Imaging mostly occur along:",
  "opts": [
   "Slice encoding direction",
   "Phase encoding direction",
   "Frequency encoding direction",
   "The main magnetic field"
  ]
 },
 {
  "n": 19,
  "stem": "Spatial resolution of the image in CT is improved with:",
  "opts": [
   "Large matrix size",
   "Large pixel size",
   "Increasing detector size",
   "Increasing focal sport size"
  ]
 },
 {
  "n": 20,
  "stem": "One Tesla equal to:",
  "opts": [
   "10 gauss",
   "100 gauss",
   "1000 gauss",
   "10,000 gauss"
  ]
 },
 {
  "n": 21,
  "stem": "Which of the following is a factor that differentiates X-ray and Gamma rays:",
  "opts": [
   "Electrical charge",
   "Speed in the vacuum",
   "Source of origin",
   "Particulate nature"
  ]
 },
 {
  "n": 22,
  "stem": "The average speed of ultrasound in soft tissue is:",
  "opts": [
   "450m/s",
   "1300m/s",
   "1450m/s",
   "1540m/s"
  ]
 },
 {
  "n": 23,
  "stem": "The backing block inside the ultrasound transducer probe:",
  "opts": [
   "Dampens the ultrasound pulse",
   "Provides electrical shielding",
   "Tunes the crystal",
   "Excites the transducer"
  ]
 },
 {
  "n": 24,
  "stem": "Road mapping is a technique used in:",
  "opts": [
   "CT",
   "MRI",
   "DSA",
   "Fluoroscopy"
  ]
 },
 {
  "n": 25,
  "stem": "If a radiographic image requires 40mAs to produce the required density and the mA was set at 400mA, what is the time setting?",
  "opts": [
   "4s",
   "10s",
   "0.1s",
   "0.04s"
  ]
 },
 {
  "n": 26,
  "stem": "A stochastic effect of ionizing radiation is:",
  "opts": [
   "Cataract formation",
   "Leukaemia",
   "Skin erythema",
   "Sterilization"
  ]
 },
 {
  "n": 27,
  "stem": "Which of the following is not a branch of right coronary artery:",
  "opts": [
   "Conus Artery",
   "Sinus node Artery",
   "Marginal Artery",
   "Posterior descending Artery"
  ]
 },
 {
  "n": 28,
  "stem": "Which of the following is a posterior branches of the aorta:",
  "opts": [
   "Lumbar artery",
   "Renal artery",
   "Coeliac artery",
   "Gonadal artery"
  ]
 },
 {
  "n": 29,
  "stem": "Which of the following is characteristic of a first generation CT images",
  "opts": [
   "Detector array",
   "Fan beam",
   "Pencil beam",
   "Rotate geometry"
  ]
 },
 {
  "n": 30,
  "stem": "Peaking artifact in a CT image is an example of:",
  "opts": [
   "Poor image resolution",
   "Poor image uniformity",
   "Poor image linearity",
   "Poor spatial resolution"
  ]
 }
]"""

KEY = {
    3: ("d", "Carbon fibre has very low X-ray attenuation, so less primary beam is absorbed by the table top and the patient dose needed (especially with a grid under the table) is reduced."),
    4: ("d", "Replenisher is added as films are processed to keep the developer and fixer at their working strength (activity)."),
    5: ("b", "A CR plate is erased by exposing it to bright white light, which releases remaining trapped electrons."),
    11: ("a", "High kVp gives MORE scatter (lower contrast); it lowers entrance dose, allows a lower mAs and reduces tube loading."),
    12: ("c", "The patient (the irradiated tissue) is the main source of scatter radiation."),
    13: ("b", "T1-weighted images show good anatomical detail (morphology); T2-weighted images show pathology best."),
    14: ("a", "MRI's main advantage is excellent soft-tissue contrast resolution."),
    15: ("c", "Time-motion (TM or M-mode) display records moving structures such as heart valves in echocardiography."),
    18: ("b", "Motion causes ghosting along the phase-encoding direction because phase encoding is slow compared with frequency encoding."),
    20: ("d", "1 tesla = 10 000 gauss."),
    21: ("c", "X-rays and gamma rays are both photons; they differ in origin - X-rays from electron interactions outside the nucleus, gamma rays from the nucleus."),
    22: ("d", "The average speed of sound in soft tissue is 1540 m/s."),
    23: ("a", "The backing (damping) block shortens the ultrasound pulse, improving axial resolution."),
    25: ("c", "Time = mAs / mA = 40 / 400 = 0.1 s."),
    28: ("a", "Lumbar arteries arise from the back of the abdominal aorta; renal and gonadal arteries are lateral branches and the coeliac artery is anterior."),
    29: ("c", "First-generation CT used a single pencil beam with one detector (translate-rotate)."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "Which of the following statements about electromagnetic waves in a vacuum is correct?", ["They all travel at the speed of light", "Their speed depends on their wavelength", "They need a material medium to travel", "X-rays travel more slowly than visible light"], "a",
            "All electromagnetic radiation travels at the speed of light (about 3 x 10^8 m/s) in a vacuum and needs no medium; photons differ in frequency and wavelength."),
    new_mcq(2, T, "Which of the following is used to reduce scatter radiation reaching the image receptor?", ["A grid", "Increased kVp", "Larger field size", "Removing the filtration"], "a",
            "A grid of lead strips placed between patient and receptor absorbs scattered photons; higher kVp and larger fields increase scatter."),
    new_mcq(3, T, "Which is the first branch of the aortic arch in a normal person?", ["Brachiocephalic trunk", "Left common carotid artery", "Left subclavian artery", "Right vertebral artery"], "a",
            "The aortic arch gives the brachiocephalic trunk, left common carotid and left subclavian arteries, in that order."),
    new_mcq(4, T, "Which of the following arteries is a branch of the abdominal aorta in the anterior (unpaired) group?", ["Coeliac trunk", "Renal artery", "Lumbar artery", "Gonadal artery"], "a",
            "The coeliac trunk, superior mesenteric and inferior mesenteric arteries are the anterior unpaired branches of the abdominal aorta."),
    new_mcq(5, T, "In CT, a beam hardening artefact typically appears as", ["Cupping and dark streaks between dense objects", "Concentric rings", "Ghost images along the phase direction", "Star-like streaks only at the skin"], "a",
            "Beam hardening shifts the mean photon energy upward, giving cupping (centre darker) and dark bands between dense structures such as bone."),
    saq(1, T, "Describe the generations of CT scanners and their differences.",
        [("First generation: single pencil beam, one detector, translate-rotate, scan time minutes", 1),
         ("Second generation: narrow fan beam, a few detectors, translate-rotate, scan 20-60 s", 1),
         ("Third generation: wide fan beam, curved detector array, tube and detectors rotate together (rotate-rotate), seconds; ring artefacts", 1),
         ("Fourth generation: fixed ring of detectors, only the tube rotates (rotate-stationary), rarely used now", 1),
         ("Later: electron-beam, spiral/ helical and multislice CT (third-generation geometry) - fastest, volume data", 1)],
        """CT scanner generations:
First generation: a single X-ray tube producing a pencil beam and a single detector moved across the patient (translate) then rotated 1 degree (translate-rotate); a slice took several minutes and was used only for the head.
Second generation: a narrow fan beam and a row of several detectors, still translate-rotate but with larger rotation steps; scan time about 20-60 seconds.
Third generation: a wide fan beam covering the whole patient and a curved array of many detectors; tube and detectors rotate together continuously (rotate-rotate); scan time one to a few seconds; detector faults cause ring artefacts. This is the geometry used in modern scanners.
Fourth generation: a stationary ring of detectors all around the gantry with only the tube rotating (rotate-stationary); fast, but needs very many detectors, is costly and has higher scatter and dose, so it is rarely used now.
Later developments: electron-beam CT (very fast, for the heart), spiral/ helical CT with slip rings (continuous rotation while the table moves) and multislice (multidetector) CT, which give volume data in seconds with thin slices."""),
    saq(2, T, """Answer the following on magnetic resonance imaging.
a) What is meant by shimming in MRI? (2 marks)
b) Write down the three types of magnet used in MRI and their properties. (3 marks)""",
        [("a) Shimming = adjusting/ correcting the main magnetic field to make it highly homogeneous (uniform) over the imaging volume, using passive shims (iron pieces) and active shim coils (1); inhomogeneity gives distortion, poor fat suppression and artefacts (1)", 2),
         ("b) Permanent magnet: made of ferromagnetic material, low field (0.1-0.3 T), open design, no power or cryogen, cheap running cost, low SNR (1); Resistive (electromagnet): current through copper coils, up to 0.3 T, needs power and cooling, can be switched off (1); Superconducting: niobium-titanium coils cooled by liquid helium, 1.5-3 T and more, high homogeneity and SNR, always on, costly, needs cryogen/ quench pipe (1)", 3)],
        """a) Shimming is the process of adjusting the main magnetic field so that it is as homogeneous (uniform) as possible over the imaging volume. Small field variations come from the magnet design, the building and the patient's own body. Passive shimming uses small pieces of iron placed in the bore; active shimming uses extra shim coils carrying adjustable current. A homogeneous field is needed for accurate Larmor frequency, uniform fat suppression and to avoid geometric distortion and artefacts.
b) The three types of magnet:
(1) Permanent magnet: made of ferromagnetic material (e.g. alloys of iron, neodymium); field strength low (about 0.1-0.3 T); open design suited to claustrophobic patients; needs no electric power or cryogens, so running cost is low, but it is very heavy, cannot be switched off and gives lower signal-to-noise ratio and homogeneity.
(2) Resistive (electromagnet): current passing through copper coils creates the field; up to about 0.3 T; can be turned off in an emergency; needs a large power supply and water cooling because of heat; field stability is limited.
(3) Superconducting magnet: coils of niobium-titanium alloy cooled to about 4 K (-269 C) in liquid helium, so resistance is zero; strong (1.5 T, 3 T and above), very stable and homogeneous with high signal-to-noise ratio; always on, expensive to buy and maintain, needs cryogens and a quench pipe for emergency venting."""),
    saq(3, T, """Answer the following on the X-ray film.
a) Draw a neat diagram of an X-ray film and label its parts. (3 marks)
b) What are the functions of the emulsion? (2 marks)""",
        [("a) Diagram showing, from top to bottom: supercoat (protective layer), emulsion (silver halide crystals in gelatin), adhesive/ subbing layer, base (polyester, 175 micron, blue tint) - then repeated on the other side for double-coated film (3, about 0.5 per correctly labelled layer)", 3),
         ("b) Emulsion: contains silver bromide (with a little iodide) crystals held evenly in gelatin; crystals absorb X-ray/ light photons and form the latent image (1); gelatin keeps crystals in place, swells in processing so chemicals reach them, and is permeable (1)", 2)],
        """a) A double-emulsion radiographic film in cross-section, labelled from the outside inwards:
- Supercoat: thin protective layer of gelatin against scratches, pressure and chemical or bacterial damage.
- Emulsion layer (on both sides): silver halide (mostly silver bromide with a little iodide) crystals suspended in gelatin.
- Adhesive (subbing) layer: bonds the emulsion to the base.
- Base: clear polyester, about 0.18 mm thick, often tinted blue, which gives rigid support, is dimensionally stable and transparent.
The layers are repeated symmetrically on the opposite side of the base (supercoat - emulsion - adhesive).
b) Functions of the emulsion: it is the radiation-sensitive part of the film. The silver halide crystals, with sensitivity specks, absorb light from the intensifying screens (or X-rays) and form the latent image; on developing, the exposed crystals are reduced to black metallic silver, which forms the visible image. The gelatin holds the crystals evenly distributed, keeps them from clumping, and swells to let developer and fixer reach the crystals."""),
    saq(4, T, """Answer the following on intravenous urography.
a) Define IVU. (1 mark)
b) Explain the procedure and the film timing. (4 marks)""",
        [("a) IVU (intravenous urogram/ pyelogram) = radiographic examination of the kidneys, ureters and bladder after intravenous injection of iodinated contrast medium which is excreted by the kidneys", 1),
         ("b) Preparation and procedure: consent, fasting, renal function/ allergy check, control (scout) KUB film, inject 50-100 ml non-ionic contrast IV, compression over ureters optional (2)", 2),
         ("b) Timing: immediate (nephrogram) 0-1 min, 5 min (KUB/ nephrogram), 10-15 min (pelvicalyceal system and ureters; release compression), 20-30 min or later full-length film/ bladder, post-micturition film; delayed films in obstruction (2)", 2)],
        """a) IVU (intravenous urography, also called intravenous pyelography) is a radiographic examination of the urinary tract - kidneys, ureters and bladder - after an intravenous injection of an iodinated contrast medium that is excreted by the kidneys.
b) Procedure: the request is checked and the patient's consent taken; renal function (creatinine) and history of allergy, asthma and diabetes (metformin) are checked, and pregnancy is excluded. Preparation includes light diet and bowel preparation to clear gas, and normal hydration. A control (scout) film of the kidneys, ureters and bladder (KUB) is taken first. About 50-100 ml of non-ionic iodinated contrast (300 mg I/ml) is injected rapidly into an antecubital vein; resuscitation equipment is ready for reactions. Compression may be applied over the lower ureters to distend the pelvicalyceal systems.
Film timing: an immediate film (1 minute) of the kidneys shows the nephrogram; a 5-minute film of the kidneys; at 10-15 minutes a film of the kidneys and ureters is taken with compression released; at 20-30 minutes a full-length film including the bladder; finally a post-micturition film. In delayed excretion or obstruction, delayed films (1-24 hours) are taken as needed."""),
]
C1 = """Case I
You are appointed as the Chief Radio-Technologist in a Regional Referral Hospital after passing your civil service examination. In this context answer the following questions."""
C2 = """Case II
Radiology and imaging technology is a dynamic field and plays a vital role in the diagnosis of disease and treatment of patients. The government is planning to include selective radiology services in the Basic Health Unit (BHU) Grade I. In this context answer the following questions."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("radio2015", 1, T, C1, items=[
    it("a. How would you ensure that the staff, patients and public are safe from medical radiation?", 10,
       [("Principles: justification, optimisation (ALARA) and dose limits; time, distance, shielding", 2),
        ("Staff: lead aprons/ thyroid shields, dosimeters and monitoring, training, controlled/ supervised areas, interlocks and warning lights, rules for pregnant staff, health checks", 3),
        ("Patients: justify each request, ask pregnancy status, protect gonads/ shielding, collimation, correct exposure factors, avoid repeats, DRLs, child protocols, quality assurance", 3),
        ("Public: shielded walls and doors (lead/ concrete), room design and signs, restrict access, regulation/ licensing, waste and QA, accident/ emergency plan", 2)],
       """As Chief Radio-Technologist I would build safety on the three ICRP principles - justification of every exposure, optimisation (ALARA) and respect for dose limits - and on time, distance and shielding.
Staff: provide lead aprons (0.25-0.5 mm Pb equivalent), thyroid collars and lead glasses, and mobile screens; issue personal dosimeters (TLD or OSL) and review monthly doses; designate controlled and supervised areas; install door interlocks, warning lights and signs; keep the control booth shielded; train staff in protection and safe use of mobile and fluoroscopy units; restrict pregnant workers' exposure to 1 mSv for the rest of the pregnancy; do regular health checks.
Patients: accept only justified requests, check pregnancy status (10-day/28-day rules), use non-ionising alternatives (ultrasound, MRI) where possible; tight collimation, correct kVp/ mAs, filtration, grids only when needed, fast receptors, shielding of radiosensitive organs, correct positioning to avoid repeats; paediatric protocols; compare with diagnostic reference levels; regular quality assurance of equipment.
Public: shielded walls, doors and windows (lead or concrete) designed by a physicist; no public access to controlled areas; warning signs; waiting areas away from X-ray rooms; licensing by the regulator; and written emergency procedures for accidents."""),
    it("b. (i) When, where and how did Wilhelm Conrad Roentgen discover X-rays? (5 marks)  (ii) What is the difference between non-stochastic and stochastic effects of ionizing radiation? (5 marks)", 10,
       [("(i) 8 November 1895; Wurzburg, Germany (Physical Institute, University); while experimenting with a Crookes (cathode ray) tube covered in black cardboard he saw a barium platinocyanide screen glow, named the rays X-rays; first radiograph of his wife's hand (22 December 1895); Nobel Prize 1901", 5),
        ("(ii) Non-stochastic (deterministic): threshold dose, severity increases with dose, early, examples erythema, cataract, sterility; Stochastic: no threshold, probability increases with dose, severity independent, late, examples cancer, leukaemia, hereditary effects", 5)],
       """(i) Wilhelm Conrad Roentgen discovered X-rays on 8 November 1895 in his laboratory at the University of Wurzburg, Germany. He was studying cathode rays with a Crookes (gas discharge) tube covered with black cardboard in a darkened room when he noticed that a screen coated with barium platinocyanide, lying some distance away, glowed. He realised an unknown penetrating radiation was responsible, named it X-rays, and showed that it passed through paper and flesh but not bone or metal. On 22 December 1895 he made the first radiograph, of his wife's hand with her ring. He received the first Nobel Prize in Physics in 1901.
(ii) Non-stochastic (deterministic) effects have a threshold dose below which they do not occur; above it their severity increases with dose; they appear early (hours to weeks, cataract later) and result from the death of many cells - examples: skin erythema, epilation, cataract, sterility, radiation sickness. Stochastic effects are random: there is no threshold, the probability (not severity) rises with dose, they appear years later and result from DNA damage in one cell or a few cells - examples: radiation-induced cancer including leukaemia, and hereditary effects."""),
    it("c. (i) Name the types of personnel dosimeters used for measuring the individual exposure of the body to ionizing radiation. (4 marks)  (ii) What are their advantages and disadvantages? (6 marks)", 10,
       [("(i) Film badge, thermoluminescent dosimeter (TLD), optically stimulated luminescence (OSL) dosimeter, pocket (direct reading) ionisation chamber/ electronic personal dosimeter, (also Geiger/ semiconductor)", 4),
        ("(ii) Film badge: cheap, permanent record, identifies energy/ type; but affected by heat/ humidity, fading, single reading, less accurate at low dose, delay", 2),
        ("TLD/ OSL: accurate, wide dose range, reusable, small, not affected by humidity; but no permanent record (TLD), reading erases data, cost, needs reader; OSL can be re-read", 2),
        ("Pocket/ electronic dosimeter: immediate reading, alarms; but costly, fragile, can drift, no permanent record", 2)],
       """(i) Types of personnel dosimeters: (1) film badge, (2) thermoluminescent dosimeter (TLD), (3) optically stimulated luminescence (OSL) dosimeter, and (4) direct-reading dosimeters - the pocket ionisation chamber (self-reading) and the electronic personal dosimeter.
(ii) Film badge: advantages - cheap, light, gives a permanent record, can distinguish radiation type and energy using filters, can show the direction and nature of exposure; disadvantages - affected by heat, humidity and light, can fade, less accurate at low doses, used once, must be processed so result is delayed, and film can be tampered with.
TLD (lithium fluoride): advantages - accurate over a wide dose range, small, reusable, reads at low doses, not affected by humidity, tissue equivalent; disadvantages - reading erases the information (no permanent record), needs a reader and annealing, costlier than film, and is affected by heat.
OSL (aluminium oxide): advantages - very sensitive, can be re-read, gives a permanent record and is less affected by the environment; disadvantage - cost and reader needed.
Pocket/ electronic dosimeters: advantages - immediate reading and alarm for high dose; disadvantages - expensive, fragile, drift, no permanent record and less reliable at low doses."""),
    it("d. (i) What is a threshold dose? (2 marks)  (ii) Describe the radiation quantities and their units of measure. (8 marks)", 10,
       [("(i) Threshold dose: the minimum dose below which a given deterministic effect does not occur (e.g. skin erythema about 2 Gy)", 2),
        ("(ii) Exposure: coulomb per kg (old roentgen); absorbed dose: gray (Gy) = 1 J/kg (old rad, 1 Gy = 100 rad)", 3),
        ("Equivalent dose: sievert (Sv) = absorbed dose x radiation weighting factor (old rem); effective dose: Sv = sum of equivalent dose x tissue weighting factor", 3),
        ("Activity: becquerel (Bq) = 1 disintegration/ s (old curie, 1 Ci = 3.7 x 10^10 Bq)", 2)],
       """(i) A threshold dose is the minimum radiation dose below which a particular (deterministic) effect is not seen; above it the effect occurs and its severity increases with dose. For example, about 2 Gy is the threshold for early skin erythema.
(ii) Radiation quantities and SI units:
- Exposure: the ionisation produced in air by X- or gamma rays; unit coulomb per kilogram (C/kg); old unit roentgen (1 R = 2.58 x 10^-4 C/kg).
- Absorbed dose: energy absorbed per unit mass of any material; unit gray (Gy) = 1 joule per kilogram; old unit rad (1 Gy = 100 rad).
- Equivalent dose: absorbed dose multiplied by the radiation weighting factor (1 for X-rays, gamma and beta; 20 for alpha), which allows for biological effect of different radiations; unit sievert (Sv); old unit rem (1 Sv = 100 rem).
- Effective dose: the sum of the equivalent doses to organs, each multiplied by its tissue weighting factor, giving the whole-body risk; unit sievert.
- Activity: the number of nuclear disintegrations per second of a radioactive source; unit becquerel (Bq) = 1 per second; old unit curie (1 Ci = 3.7 x 10^10 Bq)."""),
    it("e. Describe in detail how you would go about planning the design and layout of the infrastructure of the CT unit in the Regional Referral Hospital.", 10,
       [("Needs assessment and site: ground floor near emergency/ ICU/ radiology, access for trolleys, ambulance, expandable; regulator approval and physicist advice", 2),
        ("Room layout: scanner room (about 25-30 sq m), separate control room with lead-glass window, equipment/ server room, patient preparation/ recovery, changing, injection room, waiting, reporting room, store", 3),
        ("Radiation shielding of walls, doors, windows (lead equivalent or concrete), warning light, interlock, signs", 2),
        ("Services: stable power with UPS and earthing, air conditioning (temperature/ humidity), floor strength, lighting, water, network/ PACS, emergency equipment (oxygen, crash cart), contrast injector, fire safety, waste", 3)],
       """I would first assess the need (patients, emergencies, referral load) and get the regulator's and a medical physicist's advice before design.
Site: ground floor close to the emergency department, ICU, operating theatre and the main radiology department so trolleys and stretchers move easily; wide corridors and doors; room for future expansion; away from strong magnetic or vibrating sources.
Layout: a scanner room of about 25-30 square metres (gantry, table, injector); a separate control room beside it with a lead-glass viewing window; a computer/ equipment room for electronics and UPS; a patient preparation and cannulation room, recovery area, changing cubicle and toilet; a waiting area for outpatients and a separate holding area for emergency patients; reporting/ consultation room; and store for contrast and consumables.
Radiation protection: walls, door and window shielded with lead or concrete to the thickness calculated by the physicist so that dose limits to staff (20 mSv) and public (1 mSv) are met; warning light and sign at the door, door interlock, no direct view of the beam by the public, and controlled access.
Services: reliable three-phase power with voltage stabiliser, UPS and good earthing; air conditioning keeping about 18-22 C and controlled humidity; floor able to carry the gantry weight; good lighting and dimmable lights; water and a sink; network and PACS/ RIS connection; emergency equipment (oxygen, suction, crash cart, drugs for contrast reaction); fire safety and clinical waste disposal; and a maintenance contract and staff training plan."""),
])
Q += case("radio2015", 2, T, C2, items=[
    it("a. What radiology services would you like to provide in the BHU Grade I and why?", 5,
       [("Services: basic digital/ conventional X-ray (chest, limbs, spine) and basic ultrasound (obstetric, abdominal)", 2),
        ("Reasons: common conditions (TB, pneumonia, fractures, pregnancy), reduces referrals, cost, low skill/ power need, safe, quick diagnosis, easy teleradiology", 2),
        ("Conditions: radiation protection, trained staff, power backup, referral for CT/ MRI", 1)],
       """In a BHU Grade I I would provide basic X-ray (a small, digital or computed radiography unit for chest and limb/ spine films) and basic ultrasound (obstetric and abdominal scans); a portable system can be added with teleradiology links to the district hospital.
Why: the commonest problems at this level - tuberculosis and pneumonia, fractures and injuries, pregnancy checks, gallstones, kidney stones, and fluid collections - can be diagnosed with these two modalities; they are relatively low cost and need only modest power and space; ultrasound uses no radiation, so it is safe in pregnancy; early diagnosis and fewer long, costly referrals to the regional hospital in a mountainous country like Bhutan; and teleradiology gives specialist reporting. Conditions: a shielded room and radiation safety rules, a trained radiographer/ sonographer, reliable power with a stabiliser or solar backup, and clear referral for CT and MRI."""),
    it("b. What is the principle used in X-ray, ultrasound, computed tomography and magnetic resonance imaging?", 10,
       [("X-ray: differential attenuation of an X-ray beam by tissues (photoelectric and Compton) recorded on film/ detector", 2),
        ("Ultrasound: high-frequency sound pulses (2-15 MHz) produced by piezoelectric crystal; echoes from interfaces of different acoustic impedance are timed and displayed", 3),
        ("CT: thin rotating X-ray fan beam, detectors measure transmitted intensity at many angles; computer reconstructs cross-sectional slices from attenuation values (Hounsfield units)", 2),
        ("MRI: protons (hydrogen) in a strong magnetic field are aligned, excited by RF pulse at the Larmor frequency; signal emitted during T1/ T2 relaxation is detected and made into images using gradients", 3)],
       """X-ray: a beam of X-rays passes through the body and is attenuated differently by different tissues (by photoelectric absorption and Compton scatter) - bone absorbs most and air least. The transmitted beam, recorded on film or a digital detector, forms a shadow image.
Ultrasound: a transducer containing a piezoelectric crystal converts electrical pulses into high-frequency sound waves (about 2-15 MHz). The waves travel through the tissue and are partly reflected at boundaries between tissues of different acoustic impedance; the returning echoes are detected by the same crystal, and the time taken and strength of each echo give the depth and brightness of the image (pulse-echo principle). No ionising radiation is used.
Computed tomography: a thin X-ray fan beam rotates around the patient and detectors on the opposite side measure the transmitted radiation from many angles. A computer reconstructs cross-sectional images from the attenuation measurements and displays them as CT numbers (Hounsfield units).
MRI: the patient lies in a strong static magnetic field, which aligns the hydrogen protons. A radiofrequency pulse at the Larmor frequency tips them; when the pulse is switched off they relax (T1 and T2) and emit an RF signal which is detected by receiver coils. Gradient coils encode the position of the signal and a Fourier transform produces the image. No ionising radiation is used."""),
    it("c. What are the advantages and disadvantages of X-ray, ultrasonography, computed tomography and magnetic resonance imaging?", 10,
       [("X-ray: cheap, quick, widely available, good for bone and chest; ionising radiation, poor soft-tissue contrast, 2D overlap", 2),
        ("Ultrasound: no radiation, real-time, portable, cheap, Doppler; operator dependent, limited by bone/ gas, obesity", 3),
        ("CT: fast, excellent bone and chest/ emergency imaging, 3D, good detail; high radiation dose, contrast reactions, costly, less soft-tissue contrast than MRI", 2),
        ("MRI: best soft-tissue contrast, multiplanar, no radiation; expensive, long scan, noise, claustrophobia, metal implants/ pacemaker contraindicated, poor for bone/ lung", 3)],
       """X-ray: advantages - quick, cheap, widely available, good for bones, chest and the abdomen in emergencies, low radiation dose per film; disadvantages - uses ionising radiation, poor soft-tissue contrast, structures overlap in a two-dimensional image.
Ultrasonography: advantages - no ionising radiation so safe in pregnancy and children, real-time images, portable, inexpensive, shows blood flow with Doppler; disadvantages - operator dependent, cannot penetrate bone or air-filled lung/ bowel, poor in obese patients, limited field of view.
Computed tomography: advantages - fast, cross-sectional images without overlap, excellent for bone, lung, trauma, stroke bleeding and acute abdomen, 3D reconstruction; disadvantages - high radiation dose, risk of contrast reaction and kidney injury, more expensive than X-ray and ultrasound, lower soft-tissue contrast than MRI.
MRI: advantages - best soft-tissue contrast (brain, spinal cord, joints), images in any plane, no ionising radiation; disadvantages - very expensive, long scan time and motion artefacts, noisy, claustrophobic, contraindicated with pacemakers and some metal implants, poor for bone cortex and lung, and needs strict safety zones."""),
    it("d. (i) State the main advantages of modern metal tube housing over glass. (3 marks)  (ii) Why is it not possible to use oil to lubricate the bearings of the X-ray anode? (2 marks)", 5,
       [("(i) Metal envelope: stronger, less likely to crack/ break; grounded metal reduces off-focus electrons and arcing, higher heat capacity, longer tube life; more stable, higher power, less filament/ window problems", 3),
        ("(ii) The bearings are inside the vacuum: oil would vaporise (give off gas) and spoil the vacuum, causing arcing; so solid lubricants such as silver or lead are used", 2)],
       """(i) In a metal-envelope tube the glass is largely replaced by a metal (e.g. stainless steel or copper) housing. Advantages: it is stronger and less likely to crack from heat or shock, so tube life is longer; the metal is earthed and collects stray (off-focus) electrons so less off-focus radiation and no arcing from tungsten deposited on the glass; it dissipates heat better and supports higher power and larger heat capacity (important for CT); and the anode can be supported at both ends for stability.
(ii) The anode bearings are inside the evacuated tube. An ordinary oil or grease would vaporise at the high temperature and low pressure, releasing gas that destroys the vacuum and leads to arcing and tube failure. Therefore dry solid lubricants such as silver or lead are used on the ball bearings."""),
    it("e. (i) What are the advantages of a 16-slice CT scanner over a single-slice CT scanner? (3 marks)  (ii) What is the difference between X-ray and computed tomography? (2 marks)", 5,
       [("(i) Faster scanning (large coverage per rotation), thinner isotropic slices, better 3D/ CT angiography, less motion artefact and breath-hold time, better use of tube output and contrast, higher throughput", 3),
        ("(ii) X-ray gives a 2D projection image with overlapping structures; CT gives cross-sectional (axial) slices from many projections reconstructed by computer, with better contrast resolution; CT dose is higher", 2)],
       """(i) A 16-slice scanner has 16 rows of detectors, so it acquires 16 slices per rotation. Advantages over a single-slice scanner: much faster scanning (the chest or abdomen in one breath-hold), so less motion artefact and less contrast needed; thinner slices with nearly equal resolution in all directions (isotropic voxels), giving excellent multiplanar and 3D reconstructions and CT angiography; better use of the X-ray tube output; larger coverage and higher patient throughput.
(ii) Conventional X-ray produces a single two-dimensional projection image in which all structures along the beam overlap. CT collects transmission data from many angles around the patient and a computer reconstructs thin cross-sectional (axial) slices with no overlap and much better contrast resolution, which can be reformatted in other planes; but the radiation dose is higher."""),
    it("f. (i) What is the difference between computed radiography and digital radiography? (5 marks)  (ii) Explain the type of system utilised for digital imaging. (5 marks)", 10,
       [("(i) CR: photostimulable phosphor plate in a cassette, exposed, then scanned by laser in a reader to give digital image; needs plate handling; DR: detector built into the system gives the image directly within seconds, no cassette handling, higher DQE, lower dose", 5),
        ("(ii) DR types: indirect conversion flat panel (scintillator CsI + photodiode TFT array), direct conversion flat panel (amorphous selenium + TFT), CCD/ CMOS based; CR uses PSP plate; images processed and sent to PACS", 5)],
       """(i) Computed radiography (CR) uses a reusable photostimulable phosphor imaging plate in a cassette. After exposure the plate holds a latent image; the cassette is carried to a reader where a laser scans the plate, the emitted light is detected and converted to a digital signal, and the plate is erased with white light and reused. It works with existing X-ray machines but needs cassette handling and takes a minute or more. Digital radiography (DR) uses a detector that is part of the X-ray system and converts X-rays into an electrical signal directly, so the image is available within seconds without any cassette handling; it usually gives better detective quantum efficiency (lower dose), higher throughput but costs more.
(ii) Digital radiography systems: (1) indirect conversion flat-panel detector - a scintillator (caesium iodide or gadolinium oxysulphide) turns X-rays to light, and a photodiode and thin-film-transistor (TFT) array converts the light to electrical charge; (2) direct conversion flat panel - amorphous selenium converts X-rays directly to charge read by a TFT array; (3) CCD or CMOS based systems using a lens or fibre optics. In all of these the signal is digitised, processed (windowing, edge enhancement) and displayed on a monitor or sent to PACS. CR with a phosphor plate and laser reader is the digital system for conventional rooms."""),
    it("g. (i) What does PACS stand for? (2 marks)  (ii) What is PACS used for? (3 marks)", 5,
       [("(i) Picture Archiving and Communication System", 2),
        ("(ii) Stores, retrieves, distributes and displays medical images (DICOM) from modalities; viewing at workstations in wards/ remote (teleradiology); links with RIS/ HIS; replaces films, saves space and time, backup; comparison with previous studies", 3)],
       """(i) PACS stands for Picture Archiving and Communication System.
(ii) PACS is a computer network used to acquire, store, retrieve, distribute and display medical images in DICOM format from modalities such as X-ray, CT, MRI and ultrasound. It lets radiologists and doctors view images on workstations in the wards, theatre and clinics or at a distant hospital (teleradiology), compare current images with earlier studies, and link them with the radiology and hospital information systems (RIS/ HIS) and reports. It removes films, chemicals and storage rooms, reduces lost images and repeat examinations, speeds up diagnosis and gives secure backup of patient images."""),
])
PATTERN = STANDARD
