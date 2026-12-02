"""ME Technical Paper III (Subject Specialisation Paper), Radiology, BCSE 2019 - real paper (PDF sent by the founder; exam
13 October 2019; RCSC title "Subject Specialisation Paper for Radiology and Imaging Science Technology"). Standard pattern,
the same as the 2024 Radiology paper (the latest): 30 MCQs, 4 short answers x 5, Case I or II x 50. The 2019 paper has
this layout, so it is ADDED to the pattern. Many later papers (2020-2022) re-used 2019 questions.
Repeats (already in the bank; recorded as 2019 appearances, NOT loaded and not padded):
- MCQs 1 (intensity of the X-ray beam = 2020), 5 (linear attenuation coefficient = 2020), 11 (image intensifiers = 2020),
  15 (annual occupational dose limit = 2022 MCQ 6), 16 (patient dose is reduced by = 2021 MCQ 7), 18 (all EM waves have
  the same ... = 2020), 20 (regarding the ultrasound = 2020), 21 (in diagnostic ultrasound = 2021, same key: refraction),
  26 (multi-slice CT = 2020), 30 (MRI artefacts = 2021, same key: aliasing).
- Short answer 1 (justification; hazards of radiation): hazards = 2020 Case II Q5, justification = 2024 Case II Q2
  (radiation safety principles). Short answer 4 (principles of CT and MRI; MDCT) = 2020 Case II Q4 (principle of CT;
  short note on MDCT).
- Case I (65-year-old woman with stroke - the same case as 2020 Case II): Q1 provisional diagnosis and MRI brain = 2022
  Case I Q3 (MRI stroke protocol); Q2 basic MRI sequences = 2020 Case I Q4; Q3 MR angiography = 2020 Case II Q2(ii);
  Q5 role of CT and principle of CT = 2020 Case II Q4(i) (and 2022 Case I Q1). Only Q4 (dynamic MRI of the pituitary,
  10 marks, not linked to the case) was new: it is kept as short answer 5 (re-marked 10 -> 5) and Case I is dropped.
- Case II (polytrauma - the same case as 2020 Case I): Q3 FAST and probable findings = 2020 Case I Q2; Q4 first half (how
  to perform CT head) = 2021 Case I Q1 / 2024 Case I Q2; Q5 first half (CT protocol for abdomen) = 2020 Case I Q3;
  Q6 (basic MRI sequences and MRI artefacts) = 2020 Case I Q4.
Re-layout of Case II so it still totals 50 (deeper key points): Q1 4+3 -> 8+6 (14), Q2 2+5 -> 4+10 (14), and the new
halves of Q4 (disadvantages of CT, 5) and Q5 (contraindications of contrast in CT, 3) are joined as Q3 (11+11 = 22).
So: 20 MCQs (14 real + 6 new), 3 short answers, one case (Case II).
Similar topics kept (not the same question): MCQ 3 (staff exposure mainly scatter - 2022 asked the main source of
occupational exposure as a single fact), short answer 3 (describe the transducer + US artefacts -
2022 short answer 3 asked to draw a labelled transducer; an expert may treat part a) as a repeat), Case II Q1-Q2
(modalities, findings and abdominal X-ray in polytrauma - 2020 Case I Q1 asked the provisional diagnosis and the role of
X-ray in general).
Replaced by new MCQs (marked new): 7 (attenuation FALSE: besides d, statement a about polyenergetic beams is debatable),
10 (scatter EXCEPT: tube current and filtration can both be argued), 13 (pregnancy: "about a doubling of the natural
cancer risk" could not be confirmed as a fixed figure), 23 (spiral CT EXCEPT: narrow collimation and a fixed gantry are
both not required), 24 (CT artefacts WRONG: option d on slice width is unclear besides a), 29 ("The MRI": function and
"thickness effect" are both true - replaced in 2020 for the same reason).
Tidy-up: MCQ 2 option b quotes. No figures in this paper.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Radiology): BCSE 2019, batch 1"
GROUP_TAG = "radio2019"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "radiology"
ADDS_TO_PAPER = True  # 2024 is the latest Radiology paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Technical Paper III, Radiology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Radiology"

MCQ = r"""[
{
"n": 1,
"stem": "The intensity of the X-ray beam",
"opts": [
"is directly proportional to the kvp.",
"depends on the atomic number of the target.",
"is increased by filtration.",
"is inversely proportional to the current."
]
},
{
"n": 2,
"stem": "X-rays are produced by",
"opts": [
"heating a tungsten filament.",
"moving orbital electrons from a ” L “shell.",
"heating a molybdenum anode.",
"bombarding a target with electrons."
]
},
{
"n": 3,
"stem": "Regarding radiation protection in the X-ray room:",
"opts": [
"Providing exposure to primary radiation is avoided, the major source for the staff will be scattered radiation.",
"If distance from the source of radiation doubles, then radiation exposure is reduced by a factor of 2.",
"Lead aprons are useless for radiation protection.",
"Radiation protection in a fluoroscopy room can be minimal as the dose exposure is less."
]
},
{
"n": 4,
"stem": "Which of the following does not affect the quality of the primary X-ray beam?",
"opts": [
"Tube kilo-voltage",
"Tube current",
"Anode target material",
"Tube fixed filtration."
]
},
{
"n": 5,
"stem": "The linear attenuation coefficient (LAC) of a material",
"opts": [
"relates to the probability that a photon interaction will occur in the material.",
"has unit in centimeters.",
"does not depend on the atomic number & density.",
"is equal to the product of the individual interaction coefficients."
]
},
{
"n": 6,
"stem": "The probability of a photoelectric reaction",
"opts": [
"is low for low energy photons in soft tissue.",
"has no effect with use of contrast media.",
"is directly proportional to the material density.",
"is independent of the atomic number."
]
},
{
"n": 7,
"stem": "Regarding the attenuation of an X-ray beam, which statement is FALSE?",
"opts": [
"Is higher for a polyenergetic beam than monoenergetic beam.",
"Is less for a broad beam.",
"Is measured using a narrow collimated beam.",
"Is due to photoelectric reaction only."
]
},
{
"n": 8,
"stem": "Filtration in X-ray",
"opts": [
"increases the contrast.",
"increases the effective energy.",
"decreases MAS.",
"increases patient dose."
]
},
{
"n": 9,
"stem": "Exposure is measured as",
"opts": [
"Coulombs per kilogram.",
"the photon reflux.",
"Sieverts.",
"the energy deposited in tissue."
]
},
{
"n": 10,
"stem": "Increase in the following factors contribute to the increase in scatter radiation, EXCEPT",
"opts": [
"Tube current",
"Field size",
"Anatomic part thickness",
"Filtration"
]
},
{
"n": 11,
"stem": "Regarding Image intensifiers:",
"opts": [
"The input fluorescent phosphor is made of calcium tungstate.",
"The photocathode is at the output screen.",
"The electrostatic focusing lens focus the electron beam as it flows from photocathode to output phosphor.",
"Magnification gain is one of the artefacts seen in image intensifier tube."
]
},
{
"n": 12,
"stem": "The digital subtraction angiography (DSA) is",
"opts": [
"continued luminescence after X-ray stimulation has stopped.",
"the subtraction from subsequent frames following contrast administration to generate a subtracted image showing only the contrast filled vessels.",
"the increase in image brightness that results from reduction in image size from the input phosphor to the output phosphor.",
"performed even with simple X-ray machine."
]
},
{
"n": 13,
"stem": "Regarding radiation & pregnancy:",
"opts": [
"Ten-day rule applies to the first 10 days after the menstruation has ceased.",
"Stochastic effects have no impact on the embryo.",
"Early pregnancy is safe for x-ray.",
"For a fetus exposed to high dose procedure there is about a doubling of the natural cancer risk."
]
},
{
"n": 14,
"stem": "When discussing radiation damage to the cell, which statement is FALSE?",
"opts": [
"Mammalian cells have a linear survival response.",
"Indirect damage is caused by free radical.",
"Water is major source of free radical.",
"Direct & indirect damage events can form chain events."
]
},
{
"n": 15,
"stem": "The radiation dose for an occupational employee within one year should not exceed",
"opts": [
"30mSv.",
"40mSv.",
"20mSv.",
"10mSv."
]
},
{
"n": 16,
"stem": "The patient dose is reduced by",
"opts": [
"usage of grids.",
"using a compression paddle in mammography.",
"usage of low voltages.",
"a short focus to skin distance."
]
},
{
"n": 17,
"stem": "Standard protective body aprons",
"opts": [
"should be about 0.25 mm lead equivalent.",
"are effective against gamma radiation.",
"are used to protect the wearer from primary beam.",
"are not used in children."
]
},
{
"n": 18,
"stem": "Regarding electromagnetic radiation, all EM waves have the same",
"opts": [
"frequency.",
"amplitude.",
"velocity.",
"wavelength."
]
},
{
"n": 19,
"stem": "All of the following are examples of EM waves, EXCEPT",
"opts": [
"Radio waves",
"Gamma rays",
"Microwaves",
"Ultrasound waves"
]
},
{
"n": 20,
"stem": "Regarding the ultrasound:",
"opts": [
"The frequency of a sound wave is directly related to its wavelength.",
"The thicker the piezoelectric crystal the greater the resonance frequency.",
"The thyroid gland is best imaged with a linear transducer.",
"Ultrasound is best imaging modality for lung pathology."
]
},
{
"n": 21,
"stem": "In diagnostic ultrasound:",
"opts": [
"The frequency of the beam is between 15,000 & 20,000hz.",
"Refraction is the change of beam direction when passing between different media.",
"The doppler effect is used for bone mineral measurement.",
"The superficial transducer has low frequency."
]
},
{
"n": 22,
"stem": "Following are interactions between ultrasound & matter, EXCEPT",
"opts": [
"Reflection",
"Absorption",
"Acoustic Impedance",
"Refraction."
]
},
{
"n": 23,
"stem": "Spiral CT depends on all the following, EXCEPT",
"opts": [
"Slip ring technology",
"Narrow beam collimation",
"Pulsed high-frequency power supply",
"Fixed gantry system"
]
},
{
"n": 24,
"stem": "Which statement regarding CT artifacts is WRONG?",
"opts": [
"Detector malfunction gives beam hardening artifact.",
"Cardiac motion produces streak artifacts.",
"Dental amalgam gives star artifacts.",
"Geometrical artifacts are due to diverging beam, CT slices are narrower at the center than at the edge."
]
},
{
"n": 25,
"stem": "Which of the following regarding Computed Tomography (CT) is TRUE?",
"opts": [
"Increasing scanning time reduces patient dose.",
"CT number is zero for fat.",
"Barium contrast can be used for obese patients.",
"Reducing slice thickness increases spatial resolution."
]
},
{
"n": 26,
"stem": "Multi-slice CT scanner:",
"opts": [
"Takes longer scanning time than single slice scanners.",
"Always uses contrast.",
"Gives a higher spatial resolution then the single slice scanners.",
"Lesser anatomic coverage."
]
},
{
"n": 27,
"stem": "The CT X-ray generator supply",
"opts": [
"is commonly single-phase full wave rectified.",
"have special long leads.",
"can be sited within the gantry with high frequency circuit.",
"requires single-phase main supply."
]
},
{
"n": 28,
"stem": "Which following statement regarding MRI is INCORRECT?",
"opts": [
"T1W image show water as dark signal.",
"T2W image show CSF as bright signal.",
"Fat signal is bright in both T1 & T2 images.",
"STIR images are used to suppress the fluid signal."
]
},
{
"n": 29,
"stem": "The MRI:",
"opts": [
"Can demonstrate function.",
"The spatial resolution is as good as fluoroscopy.",
"Can suffer from thickness effect.",
"Show bone as hyper signal."
]
},
{
"n": 30,
"stem": "With regard to MRI artifact:",
"opts": [
"Chemical artifacts can be reduced by using the smallest possible field of view.",
"Motion has no effect.",
"Ferromagnetic objects only alter t1 decay characteristics so only t1w images affected.",
"Aliasing artifact show the structures peripheral to the field of view wrapping up around the image and can be seen on the opposite edge."
]
}
]"""

FIX = {2: {"opts": ["heating a tungsten filament.", "moving orbital electrons from an \"L\" shell.", "heating a molybdenum anode.", "bombarding a target with electrons."]}}
KEY = {
    2: ("d", "X-rays are produced when fast electrons from the cathode strike (bombard) the target and are slowed (bremsstrahlung) or knock out inner-shell electrons (characteristic radiation)."),
    3: ("a", "If staff keep out of the primary beam, their main exposure is radiation scattered from the patient; doubling distance cuts exposure to a quarter (inverse square law)."),
    4: ("b", "Tube current (mA) changes the number of photons (quantity), not their energy (quality); kVp, target material and filtration change quality."),
    6: ("c", "Photoelectric absorption per unit length rises with the density of the material (and steeply with Z, about Z³); it is high for low-energy photons and is the basis of contrast media."),
    8: ("b", "Filtration removes low-energy photons, hardening the beam: its effective (mean) energy rises and skin dose falls; contrast falls slightly."),
    9: ("a", "Exposure is the charge produced by ionisation per unit mass of air: coulombs per kilogram (C/kg); the old unit is the roentgen."),
    12: ("b", "In DSA a mask image taken before contrast is subtracted from the later contrast images, leaving only the contrast-filled vessels."),
    14: ("a", "Mammalian cell survival curves have a shoulder (linear-quadratic), not a straight line; the other statements are true."),
    17: ("a", "Standard aprons are about 0.25-0.35 mm lead equivalent (0.5 mm for fluoroscopy and interventional work); they protect against scatter, not the primary beam or high-energy gamma rays."),
    19: ("d", "Ultrasound is a mechanical (sound) wave that needs a medium; radio waves, gamma rays and microwaves are electromagnetic."),
    22: ("c", "Acoustic impedance (density x speed of sound) is a property of tissue; reflection, absorption and refraction are interactions."),
    25: ("d", "Thinner slices reduce partial volume averaging and improve spatial (z-axis) resolution; longer scans do not reduce dose, fat is about -100 HU and barium is not used for obese patients."),
    27: ("c", "Modern CT uses compact high-frequency generators that can be mounted within the gantry (on the rotating part); not single-phase rectified units."),
    28: ("d", "STIR (short tau inversion recovery) suppresses FAT, not fluid; FLAIR suppresses fluid. The other statements are true."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "The half-value layer (HVL) of an X-ray beam is the thickness of an absorber that", ["Reduces the beam intensity to half its original value", "Doubles the beam intensity",
            "Absorbs all low-energy photons", "Reduces the beam energy to half the kVp"], "a",
            "HVL is the thickness of material (usually mm of aluminium) that halves the intensity of the beam; it is a measure of beam quality."),
    new_mcq(2, T, "Which of the following reduces the amount of scattered radiation produced in the patient?", ["Collimating the beam to a smaller field size", "Increasing the kVp",
            "Increasing the thickness of the part examined", "Using a larger field size"], "a",
            "Scatter rises with irradiated volume (field size and thickness) and with kVp; tight collimation reduces it."),
    new_mcq(3, T, "The 'ten-day rule' in radiation protection means that non-urgent X-ray examinations of the lower abdomen and pelvis of women of reproductive age are done within the first ten days",
            ["After the onset of menstruation", "After the end of menstruation", "Before the expected menstrual period", "After ovulation"], "a",
            "In the first ten days after the start of a period conception is very unlikely, so the risk of irradiating an early pregnancy is minimal."),
    new_mcq(4, T, "In helical (spiral) CT, pitch is defined as", ["Table movement per 360° rotation divided by the total beam collimation", "Total beam collimation divided by table movement per rotation",
            "Number of rotations per second", "Slice thickness multiplied by the number of detector rows"], "a",
            "Pitch = table feed per rotation / total collimated beam width; pitch above 1 lowers dose, below 1 overlaps the data."),
    new_mcq(5, T, "Ring artefacts on a CT image are usually caused by", ["A faulty or miscalibrated detector element", "Patient motion", "Metal implants", "Beam hardening by bone"], "a",
            "A detector element that reads wrongly gives a ring centred on the rotation axis (third-generation CT); motion and metal give streaks."),
    new_mcq(6, T, "Which tissue normally appears dark (low signal) on both T1- and T2-weighted MRI images?", ["Cortical bone", "Subcutaneous fat", "Cerebrospinal fluid", "Grey matter"], "a",
            "Cortical bone has very few mobile protons and gives almost no signal on any sequence; CSF is bright on T2, fat is bright on T1."),
    saq(2, T, """Contrast radiography of the genito-urinary system.
a) List the contrast radiographic studies of the genito-urinary system. (2 marks)
b) Write a short note on the micturating cystourethrogram (MCU). (3 marks)""",
        [("a) IVU/ IVP, retrograde pyelography, antegrade pyelography (nephrostogram), retrograde urethrogram (RGU/ ascending urethrogram), MCU, cystogram, hysterosalpingography (female genital), CT urography; loopogram", 2),
         ("b) Indications (VUR in children, posterior urethral valves, recurrent UTI, urethral stricture/ bladder outlet), preparation/ consent, sterile catheter, contrast (diluted water-soluble iodinated) filled under fluoroscopy until urge to void", 1.5),
         ("b) Images: filling (bladder, reflux), oblique views of urethra during voiding (posterior urethra in males), post-void film; grade reflux; contraindication active UTI; radiation protection (pulsed fluoro, gonads)", 1.5)],
        """a) Contrast radiographic studies of the genito-urinary system: intravenous urography (IVU/ IVP); retrograde pyelography (contrast through ureteric catheters at cystoscopy); antegrade pyelography/ nephrostogram (through a nephrostomy); cystography; micturating cystourethrography (MCU/ VCUG); retrograde (ascending) urethrography (RGU); loopogram (ileal conduit); CT urography; and for the female genital tract hysterosalpingography (in males, vasography and cavernosography are rare studies).
b) Micturating cystourethrogram (MCU): a fluoroscopic study of the bladder and urethra during filling and voiding. Indications: vesico-ureteric reflux (VUR) in children with urinary tract infection or hydronephrosis, posterior urethral valves in boys, urethral strictures and diverticula, bladder outlet obstruction, neurogenic bladder. Contraindication: active urinary infection (treat first), contrast allergy is relative. Preparation: explain the procedure (sedation not usual in children), consent, check pregnancy in women, antibiotic cover as per protocol. Technique: under aseptic precautions a fine urethral (feeding) catheter is passed into the bladder (or suprapubic puncture), urine is drained, and diluted water-soluble iodinated contrast (about 15-30%) is run in by gravity under intermittent pulsed fluoroscopy until the patient feels the urge to void (bladder capacity in children about (age + 2) x 30 mL). Images: early filling (ureteroceles), full bladder (frontal and oblique for reflux), voiding images with the catheter removed - oblique/ lateral views of the urethra (whole urethra in males), and a post-void image of residual urine and renal areas for reflux. VUR is graded I-V. Radiation protection: pulsed low-dose fluoroscopy, last-image hold, tight collimation, gonad shielding where possible."""),
    saq(3, T, """Ultrasound.
a) Briefly describe the ultrasound transducer. (3 marks)
b) What are the artefacts of USG? (2 marks)""",
        [("a) Converts electrical energy to sound and back (piezoelectric effect, PZT crystal); parts: crystal with electrodes, backing/ damping block, matching layer, acoustic lens, insulation, housing, cable", 2),
         ("a) Frequency set by crystal thickness (thinner = higher); types: linear, curvilinear/ convex, phased/ sector, endocavity; high frequency - superficial/ better resolution, low frequency - deeper", 1),
         ("b) Reverberation (comet tail, ring-down), acoustic shadowing, posterior acoustic enhancement, mirror image, refraction/ edge shadow, side lobe/ beam width, speed-propagation error, anisotropy; Doppler aliasing", 2)],
        """a) The ultrasound transducer (probe) both produces and receives ultrasound using the piezoelectric effect: an electrical pulse makes the crystal vibrate and emit sound, and returning echoes make it vibrate and produce a voltage. Parts: (1) piezoelectric element(s) - usually lead zirconate titanate (PZT) with thin electrodes on each face; the resonant frequency depends on crystal thickness (half a wavelength - a thinner crystal gives a higher frequency); (2) backing (damping) block of epoxy with tungsten powder behind the crystal - absorbs backward sound and shortens the pulse, improving axial resolution; (3) matching layer(s) in front (quarter-wavelength thick) - reduce the impedance mismatch between crystal and skin; (4) acoustic lens and protective face - focus the beam; (5) acoustic insulator, plastic housing and cable. Modern probes are arrays of many small elements fired electronically to steer and focus the beam. Types: linear array (high frequency 7-15 MHz; thyroid, breast, vessels, musculoskeletal), curvilinear/ convex (2-6 MHz; abdomen, obstetrics), phased array/ sector (heart, between ribs), endocavity (transvaginal, transrectal). Higher frequency gives better resolution but less penetration. Coupling gel removes air between probe and skin.
b) Ultrasound artefacts: reverberation (repeated parallel lines between strong reflectors; comet-tail and ring-down artefacts from gas or metal); acoustic shadowing behind strongly reflecting or attenuating structures (gallstones, bone, calcification, gas); posterior acoustic enhancement behind fluid-filled structures (cysts, bladder); mirror-image artefact (e.g. liver seen above the diaphragm); refraction and edge (lateral) shadowing at curved margins; side-lobe and beam-width (slice thickness) artefacts giving false echoes in cysts or bladder; speed-propagation error (wrong depth or broken outline); anisotropy in tendons; and in Doppler, aliasing and blooming."""),
    saq(5, T, "How will you perform the dynamic MRI of the pituitary gland?", 
        [("Indication and preparation: suspected microadenoma (Cushing's, prolactinoma, acromegaly); safety screening, consent, IV cannula, renal function; head coil, supine, centre on nasion/ sella", 1),
         ("Pre-contrast: sagittal and coronal thin (2-3 mm) T1 and coronal T2 through the sella, small FOV, high matrix", 1.5),
         ("Dynamic: coronal T1 (fast spin echo/ gradient) repeated every 10-30 s for about 2-3 min during and after a half-dose/ standard dose gadolinium bolus by injector, then delayed post-contrast coronal and sagittal T1", 1.5),
         ("Interpretation: normal gland enhances early and uniformly (posterior pituitary, infundibulum first); microadenoma enhances later/ less - hypointense on early dynamic images; review in cine, subtraction", 1)],
        """Dynamic contrast-enhanced MRI of the pituitary is done mainly to find small (micro-) adenomas (less than 10 mm) in Cushing's disease, prolactinoma or acromegaly when routine images are normal.
Preparation: check the request and indication; complete MRI safety screening (pacemaker, implants, metal); explain, get consent; check renal function/ eGFR and allergy history for gadolinium; insert an IV cannula (antecubital) connected to the pressure injector; remove metal.
Positioning: supine, head first in the head coil, immobilised with pads; laser centred on the nasion (sella region).
Pre-contrast sequences: localiser; sagittal T1 and coronal T1 (thin slices 2-3 mm, small field of view about 16-20 cm, high matrix) through the sella; coronal T2 (fast spin echo); optional sagittal T2.
Dynamic series: a fast coronal T1-weighted sequence (fast spin echo or 3D gradient echo) of a few thin slices covering the gland is repeated every 10-30 seconds for about 2-3 minutes; gadolinium (half or standard dose, 0.05-0.1 mmol/kg) is injected as a bolus at the start of the second acquisition, followed by a saline flush.
Post-contrast: delayed coronal and sagittal T1-weighted images (with fat suppression if needed).
Review: images are viewed in sequence (cine) and as subtraction images or time-intensity curves. The normal pituitary (posterior lobe and infundibulum first, then the anterior lobe) enhances early and uniformly, while a microadenoma enhances more slowly and appears as a hypointense focus on early dynamic images (sometimes hyperintense on delayed images). The cavernous sinus, optic chiasm and stalk deviation are also assessed.""",
        issues=["Printed as Section B Case I Q4 (10 marks); moved to Part II and re-marked to 5 because the rest of Case I repeats live questions."]),
]
C2 = """CASE II
An Indian labourer was brought to the Emergency Department with a history of a fall from height while working at a construction site. He is confused and gives a history of loss of consciousness, vomiting and bleeding from the nose. On examination there is a rapid pulse rate, increased respiration, a few cut wounds and tenderness of the head, chest and abdomen. The ER physician says he is a case of polytrauma. You are the technologist attending the case. In this context, answer the following questions."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. (i) What are the radiological imaging modalities required for this patient? (8 marks)\n(ii) What are your preliminary findings? (6 marks)", 14,
       [("(i) Resuscitation-room imaging: chest X-ray (supine AP), pelvis AP, (lateral C-spine), eFAST ultrasound - portable, done during primary survey", 3),
        ("(i) CT: non-contrast CT head and cervical spine (LOC, vomiting, epistaxis - base of skull/ facial fractures), whole-body contrast CT chest/ abdomen/ pelvis when stable; CT angiography if vascular injury", 3),
        ("(i) Others: limb/ spine X-rays, MRI later (spinal cord, diffuse axonal injury, ligaments), angiography/ embolisation for bleeding; choose by haemodynamic stability, ALARA", 2),
        ("(ii) Head: scalp lacerations, skull vault/ base fracture, facial (nasal) fractures, extradural/ subdural/ subarachnoid haemorrhage, contusion, oedema, pneumocephalus", 2),
        ("(ii) Chest: rib fractures, pneumothorax/ haemothorax, lung contusion, widened mediastinum; abdomen: free fluid (haemoperitoneum), liver/ spleen/ kidney laceration, free gas", 2),
        ("(ii) Spine and pelvis fractures, limb fractures; signs of shock (flat IVC); report critical findings at once", 2)],
       """(i) Imaging modalities: in a polytrauma patient imaging follows the ATLS primary survey and his haemodynamic state.
- In the resuscitation bay (portable, quick): supine AP chest X-ray (pneumothorax, haemothorax, rib fractures, tube positions), AP pelvis (pelvic fractures), lateral cervical spine where CT is not immediately available, and eFAST ultrasound (free fluid in the abdomen and pericardium, pneumothorax, haemothorax).
- CT: urgent non-contrast CT head (loss of consciousness, confusion, vomiting and bleeding from the nose suggest a significant head injury and possible skull base or facial fracture) with CT cervical spine; once stable, contrast-enhanced CT of chest, abdomen and pelvis (whole-body trauma CT) for solid organ, vascular, spinal and pelvic injury; CT angiography when vascular injury is suspected.
- Others: X-rays of injured limbs and spine; MRI later for spinal cord or ligament injury and diffuse axonal injury; catheter angiography for embolisation of active bleeding.
The choice depends on stability (an unstable patient with a positive FAST goes to theatre), and every request is justified and done with ALARA.
(ii) Preliminary (expected) findings: head - scalp lacerations and haematoma, skull vault or base fracture (fluid in sphenoid sinus/ mastoid, pneumocephalus), nasal/ facial fractures, extradural or subdural haematoma, subarachnoid haemorrhage, contusions, cerebral oedema with mass effect; chest - rib fractures, pneumothorax or haemothorax, lung contusion, possibly widened mediastinum; abdomen - free fluid (haemoperitoneum) in Morison's pouch, splenorenal recess and pelvis, liver, spleen or kidney laceration, free intraperitoneal gas if bowel is perforated; also vertebral, pelvic and limb fractures. Critical findings are reported immediately to the trauma team."""),
    it("2. (i) What is the role of an abdominal X-ray in this patient? (4 marks)\n(ii) Describe the technique and positioning for the abdominal X-ray (AXR). (10 marks)", 14,
       [("(i) Limited role in blunt trauma (CT/ FAST better): pneumoperitoneum (perforation), fractures of lower ribs, spine, transverse processes and pelvis, loss of psoas/ organ outlines, displaced bowel, foreign bodies/ tubes; quick, portable", 4),
        ("(ii) Preparation: request/ identity, explain, remove metal/ clothing, pregnancy check if female, move carefully (spinal precautions, log-roll), monitor patient", 2),
        ("(ii) Supine AP: patient supine, MSP centred to table/ detector, no rotation, detector from diaphragm to symphysis pubis (pubic symphysis at lower border), central ray at iliac crests (L4), 100 cm SID, expiration", 4),
        ("(ii) Exposure about 70-80 kV with grid/ Bucky, short time, collimate, gonad shielding where it does not hide anatomy, markers; extra views: erect AP/ chest (free gas under diaphragm) or left lateral decubitus with horizontal beam when erect impossible; image criteria", 4)],
       """(i) Role of the abdominal X-ray in this patient: in blunt abdominal trauma it has a limited role because FAST and contrast CT show solid organ injury and bleeding far better. It can still be done quickly with a mobile unit to show free intraperitoneal gas (bowel perforation - best on an erect chest X-ray or a left lateral decubitus view), fractures of the lower ribs, lumbar spine, transverse processes and pelvis, loss of the psoas shadow or organ outlines (retroperitoneal or intraperitoneal haematoma), displacement of bowel loops, foreign bodies and the position of tubes. It must never delay CT in an unstable or seriously injured patient.
(ii) Technique and positioning:
Preparation: check the request and the patient's identity; explain the procedure; remove clothing with metal, belts and objects from the abdomen; ask female patients about pregnancy; keep spinal precautions - move the patient by log-rolling or slide the detector under him on the trolley; keep him monitored and accompanied by the nurse.
Supine AP abdomen (KUB): patient supine with arms by the sides away from the abdomen; median sagittal plane perpendicular to and centred on the detector/ table midline; no rotation (anterior superior iliac spines equidistant); detector (35 x 43 cm, lengthwise) positioned so that the symphysis pubis is at the lower border (and the diaphragm included in a second film or the erect chest X-ray if the patient is large); vertical central ray to the midline at the level of the iliac crests (L4); source-image distance 100 cm; exposure on arrested expiration.
Exposure: about 70-80 kVp with a grid (Bucky or grid cassette) to reduce scatter; short exposure time to reduce motion blur; collimate to the abdomen; gonad shielding for men where it does not hide the area of interest; right/ left anatomical markers.
Additional views: erect chest X-ray or erect abdomen (sitting 5-10 minutes first) for free gas under the diaphragm and air-fluid levels; if the patient cannot sit up - left lateral decubitus abdomen with a horizontal beam (free gas over the liver); cross-table lateral if needed.
Image quality: whole abdomen from diaphragm to symphysis, no rotation (spinous processes central), psoas margins and kidney outlines visible, no motion blur."""),
    it("3. (i) What are the disadvantages of CT? (11 marks)\n(ii) What are the contraindications of contrast in CT? (11 marks)", 22,
       [("(i) Ionising radiation - higher dose than X-ray (e.g. CT abdomen about 8-10 mSv), cancer risk, care in children and pregnancy; repeated scans", 3),
        ("(i) Contrast-related risks (allergy, contrast nephropathy, extravasation); limited soft-tissue contrast compared with MRI (posterior fossa, spinal cord, ligaments, early infarct, diffuse axonal injury)", 3),
        ("(i) Artefacts (motion, metal streaks, beam hardening - posterior fossa, partial volume); unstable patient must be moved to the scanner; cost, availability, weight/ gantry limits, claustrophobia rare, needs trained staff and power", 3),
        ("(i) In this patient: may miss ligamentous/ cord injury, small bowel injury; not for an unstable patient (FAST/ surgery first)", 2),
        ("(ii) Absolute/ strong: previous severe (anaphylactoid) reaction to iodinated contrast; untreated hyperthyroidism/ thyroid storm or planned radioiodine therapy", 4),
        ("(ii) Relative/ risk factors: renal impairment (eGFR <30, acute kidney injury), dehydration, diabetes on metformin (stop after contrast if eGFR low), multiple myeloma, phaeochromocytoma (with ionic), severe asthma/ atopy, heart failure, pregnancy, myasthenia gravis, sickle cell disease", 4),
        ("(ii) Precautions: weigh benefit in trauma (do not delay life-saving scan), lowest dose of non-ionic low-osmolar contrast, hydration, premedication for previous mild reaction, resuscitation trolley ready, observe 30 min", 3)],
       """(i) Disadvantages of CT:
1. Ionising radiation: the dose is much higher than plain radiography (CT head about 2 mSv, CT abdomen-pelvis about 8-10 mSv, whole-body trauma CT 15-20 mSv), increasing the lifetime risk of cancer; special care is needed in children and pregnancy, and repeat scans add up.
2. Contrast risks: iodinated contrast can cause allergic-like reactions, contrast-induced nephropathy, thyroid problems and extravasation injury.
3. Limited soft-tissue contrast compared with MRI: poor for the spinal cord, ligaments, posterior fossa, early ischaemic stroke, diffuse axonal injury, marrow and some liver lesions; not a functional study.
4. Artefacts: motion (a confused, restless patient), metal streaks (implants, foreign bodies, dental fillings), beam hardening (posterior fossa), partial volume and ring artefacts degrade images.
5. Practical limits: the patient must be moved to the scanner, so an unstable patient is at risk away from the resuscitation room; table weight and gantry size limits; high cost, need for trained staff, reliable power and maintenance; not available in every hospital in Bhutan, so referral delays may occur.
6. In this patient CT may miss injuries of ligaments, the spinal cord and some bowel and mesenteric injuries, and it is not used in an unstable patient (FAST and surgery first).
(ii) Contraindications to iodinated contrast in CT:
Absolute or strong contraindications: a previous severe (anaphylactoid) reaction to iodinated contrast; untreated hyperthyroidism or thyroid storm, and patients due for radioactive iodine treatment or thyroid scan (iodine load).
Relative contraindications/ risk factors (weigh risk against benefit and take precautions): renal impairment (eGFR below about 30 mL/min/1.73 m², acute kidney injury) and dehydration; diabetes, especially on metformin (withhold metformin for 48 hours after contrast when eGFR is low and check renal function); multiple myeloma and paraproteinaemia; previous mild reaction, asthma, multiple allergies (atopy); severe heart failure; phaeochromocytoma (hypertensive crisis risk mainly with ionic agents); myasthenia gravis; sickle cell disease; pregnancy (fetal thyroid) and breastfeeding (minor); poor venous access.
Precautions: in life-threatening trauma the scan is not delayed for blood results; use the lowest effective dose of non-ionic low- or iso-osmolar contrast; hydrate the patient; use premedication (steroid and antihistamine) only as per local protocol for a previous mild reaction; keep emergency drugs, oxygen and a resuscitation trolley ready; observe the patient for at least 30 minutes; document the contrast given."""),
])
PATTERN = STANDARD
