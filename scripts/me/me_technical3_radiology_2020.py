"""ME Technical Paper III (Subject Specialisation Paper), Radiology, BCSE 2020 - real paper (PDF sent by the founder;
RCSC title "Subject Specialisation Paper for Radiology and Imaging Science Technology"). Standard pattern, the same as the
2024 Radiology paper (the latest): 30 MCQs, 4 short answers x 5, Case I or II x 50. The 2020 paper already has this
layout, so it is ADDED to the pattern.
Repeats (already in the bank; recorded as 2020 appearances, not loaded again and not padded):
- MCQ 9 (patient dose is reduced by ... - same stem and options as 2021 MCQ 7), MCQ 11 (annual dose limit for an
  occupational worker = 2022 MCQ 6; the 2020 options in rem also give the old 5 rem (50 mSv) limit), MCQ 13 (which is a
  stochastic effect = 2022 MCQ 24), MCQ 26 (T1-weighted images for anatomy = 2024 MCQ 25). 26 MCQs loaded
  (23 real + 3 new).
- Short answer 2 (stochastic and deterministic effects with examples) = 2024 short answer 1 (compare deterministic and
  stochastic effects), so Part II has 3 short answers here.
- Case I Q4 (CT urogram) = 2022 Case II Q5 (give an account of CT urography; 2021 Case I Q4 was dropped for the same
  reason). Case I Q5 (compare CT and MRI brain of this patient with "extra-cranial" bleed) = 2022 Case I Q5 (compare CT
  and MRI brain of a patient with acute intracranial bleed, same 7 marks).
- Case II Q3 (MRI stroke protocol at your centre) = 2022 Case I Q3 (MRI stroke protocol at your center).
Re-marking to keep each case at 50 (deeper key points): Case I (Q4 and Q5 dropped, 17 marks) Q1 2+5 -> 3+7,
Q2 4+4 -> 6+6, Q3 8 -> 14, Q6 5+5 -> 7+7; printed Q6 is shown as Q4. Case II (Q3 dropped, 10 marks) Q1 2+3 -> 2+4,
Q2 5+5 -> 6+6, Q4 10 -> 12, Q5 3+7 -> 4+8, Q6 5 -> 8; printed Q4-Q6 are shown as Q3-Q5.
Kept although similar to live questions: MCQ 22 (contrast media and photoelectric absorption - 2022 asked which
interaction gives natural tissue contrast), MCQ 27 (what inversion recovery is used for - 2022 asked its first RF
pulse), short answer 4 (what is ultrasound + parts of the machine - 2022 asked what is ultrasound + a transducer diagram),
Case I Q3 (contrast CT protocol for abdomen - 2022 asked for CT abdomen preparation), Case II Q2 (perfusion imaging and
MR angiography - 2022 asked for the lower-limb MRA protocol), Case II Q3 (CT vs MRI brain in this stroke patient - 2022
asked it for an acute bleed; expert may treat it as a repeat), Case II Q5 (hazards of radiation - 2024 short answer 1
compares deterministic and stochastic effects).
Replaced by new MCQs (marked new): 3 (with mAs adjusted for constant density, b, c and d are all true), 24 (MRI:
"thickness effect" (partial volume) b and real-time/ functional imaging c are both true), 25 (hydrogen protons: textbooks
say "line up and precess" (b), but physically only a tiny excess aligns and most stay nearly random (a) - two
defensible answers).
MCQ tidy-ups: 18 ("MHZ"), 22 ("principle reason"), 30 ("Intervention Radiology"). Case I text: "veered of" -> "veered off".
Short answers 1, 3 and 4 print a mark split (3+2, 1+4, 1+4); the key points follow it.
No figures in this paper. Drawing answers (image intensifier) are sketched on paper and uploaded as photos.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Radiology): BCSE 2020, batch 1"
GROUP_TAG = "radio2020"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "radiology"
ADDS_TO_PAPER = True  # 2024 is the latest Radiology paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2020 Main Examination, Technical Paper III, Radiology", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Radiology"

MCQ = r"""[
{
"n": 1,
"stem": "The nucleus of an atom consists of",
"opts": [
"electrons and protons.",
"protons and neutrons.",
"electrons, protons and neutrons.",
"electrons, positrons and neutrons."
]
},
{
"n": 2,
"stem": "The binding energy of electrons",
"opts": [
"is influenced by the number of neutrons within an atom.",
"is lower for an L- shell electron than an M- shell electron.",
"is the energy expended in moving an electron from an inner to an outer shell.",
"determines the energy of the photoelectron produced following photoelectric absorption."
]
},
{
"n": 3,
"stem": "If on taking an X-ray, the exposure (mAs) is set to keep the film density consistent, then",
"opts": [
"increasing the exposure time might result in increased patient dose.",
"increasing the X-ray field size will increase the effective dose to the patient.",
"an increase in the tube potential (kV) will reduce the effective dose to the patient.",
"using a faster film screen combination will reduce the effective dose to the patient."
]
},
{
"n": 4,
"stem": "The intensity of the X-ray beam",
"opts": [
"depends on the atomic number of the target.",
"is inversely proportional to the current.",
"is directly proportional to the kVp.",
"is increased by filtration."
]
},
{
"n": 5,
"stem": "Regarding Image intensifiers,",
"opts": [
"the electrostatic focusing lens focus the electron beam as it flows from photocathode to output phosphor.",
"magnification gain is one of the artifacts seen in image intensifier tube.",
"the input fluorescent phosphor is made of calcium tungstate.",
"the photocathode is at the output screen."
]
},
{
"n": 6,
"stem": "The typical range of kVp used in mammography is",
"opts": [
"55-60",
"45-50",
"20-35",
"15-20"
]
},
{
"n": 7,
"stem": "Concerning radiation protection to staff and patients",
"opts": [
"2.5 mm of lead equivalent filter should be used for routine radiological procedures.",
"lead screen panels used in the X-ray rooms to protect staff are usually 5 mm thick.",
"for chest radiography, the film to focus distance should not be less than 30 cm.",
"thyroid collars used in radiology have 0.5 mm lead equivalence."
]
},
{
"n": 8,
"stem": "Regarding the hysterosalpingography, the correct statement is",
"opts": [
"it is ideally performed on the 4th-6th day of the cycle.",
"it can be performed if there is active pelvic infection.",
"venous intravasation is a recognized complication.",
"it is used for the study of lower urinary tract."
]
},
{
"n": 9,
"stem": "The patient radiation dose is reduced by",
"opts": [
"using a compression paddle in mammography.",
"a short focus to skin distance.",
"usage of low voltages.",
"usage of grids."
]
},
{
"n": 10,
"stem": "Barium follow through study is performed to assess",
"opts": [
"Colon",
"Stomach",
"Small intestine",
"Stomach & small intestine"
]
},
{
"n": 11,
"stem": "The MPD for a male occupationally exposed worker is about",
"opts": [
"50 rem/year",
"5.0 rem/ year",
"0.5 rem /year",
"0.05 rem/year"
]
},
{
"n": 12,
"stem": "Which of following statements is true about dosimetry?",
"opts": [
"1 Gray=1 J/g.",
"The effective dose is measured in Gray(Gy).",
"The absorbed dose is measured in Gray(Gy).",
"Kerma takes into account the type of tissue being irradiated."
]
},
{
"n": 13,
"stem": "The stochastic type of radiation injury causes",
"opts": [
"Cataract formation",
"Hereditary effects",
"Skin necrosis",
"Erythema"
]
},
{
"n": 14,
"stem": "The linear attenuation coefficient (LAC) of the material",
"opts": [
"has unit in centimetres.",
"does not depend on the atomic number and density.",
"is equal to the product of the individual interaction coefficients.",
"relates to the probability that a photon interaction will occur in the material."
]
},
{
"n": 15,
"stem": "Regarding the Electromagnetic radiation, all EM waves have the same",
"opts": [
"Wavelength",
"Amplitude",
"Frequency",
"Velocity"
]
},
{
"n": 16,
"stem": "Which of the following is an ionizing radiation?",
"opts": [
"Gamma rays",
"Radio waves",
"Microwaves",
"Light waves"
]
},
{
"n": 17,
"stem": "The device that converts Alternating current to Direct current is_____________.",
"opts": [
"resistor",
"rectifier",
"amplifier",
"transformer"
]
},
{
"n": 18,
"stem": "The frequencies of ultrasound used in medical imaging are in the range of",
"opts": [
"1-20 Hz",
"10-20 Hz",
"1-10 MHz",
"10-20 MHz"
]
},
{
"n": 19,
"stem": "Regarding the ultrasound,",
"opts": [
"thyroid gland is best imaged with a linear transducer.",
"ultrasonography is the best imaging modality for lung pathology.",
"the frequency of a sound wave is directly related to its wavelength.",
"the thicker the piezoelectric crystal, the greater the resonance frequency."
]
},
{
"n": 20,
"stem": "During ultrasonography, the structure that does not produce any echoes is called",
"opts": [
"Heteroechoic",
"Hypoechoic",
"Echogenic",
"Anechoic"
]
},
{
"n": 21,
"stem": "Multi-slice CT scanner",
"opts": [
"gives a higher spatial resolution than the single slice scanners.",
"takes longer scanning time than the single slice scanners.",
"has lesser anatomic coverage.",
"always uses contrast media."
]
},
{
"n": 22,
"stem": "The principal reason that the contrast media will increase contrast resolution of a CT image is",
"opts": [
"Coherent scatter",
"Compton scattering",
"Photoelectric absorption",
"Bremsstrahlung reaction"
]
},
{
"n": 23,
"stem": "Motion artifact in CT image normally appears as",
"opts": [
"Streaks",
"Peaking",
"Cupping",
"Herringbone pattern"
]
},
{
"n": 24,
"stem": "The MRI",
"opts": [
"show bone as hyper signal.",
"can suffer from thickness effect.",
"can demonstrate real-time function.",
"the spatial resolution is as good as fluoroscopy."
]
},
{
"n": 25,
"stem": "In the presence of a uniform magnetic field, the hydrogen protons",
"opts": [
"remain oriented mostly randomly and precess around the field axis.",
"line up along the field and precess around the axis.",
"line up along the field and rotate around the axis.",
"are not affected by the magnetic field."
]
},
{
"n": 26,
"stem": "T1 weighted images in MRI are usually used for obtaining information about",
"opts": [
"CSF",
"edema",
"blood flow",
"brain anatomy"
]
},
{
"n": 27,
"stem": "Inversion recovery (IR) sequences are helpful to",
"opts": [
"shorten imaging time.",
"improve T2 weighting.",
"improve tissue contrast.",
"improve signal to noise ratio."
]
},
{
"n": 28,
"stem": "Regarding the imaging modalities of the chest, which of the following is the correct statement?",
"opts": [
"MRI shows excellent detail of the lung anatomy.",
"Bronchography is the technique of choice to visualize the bronchial tree.",
"Spiral CT ensures that no portion of the lung is missed due to variable inspiratory effort.",
"High Resolution CT (HRCT) uses a slice thickness of 4-6 mm to identify mass lesions in the lung."
]
},
{
"n": 29,
"stem": "All of the following are branches of the arch of Aorta EXCEPT",
"opts": [
"Left common carotid artery",
"Left Subclavian artery",
"Brachiocephalic artery",
"Vertebral artery"
]
},
{
"n": 30,
"stem": "Interventional Radiology is the subspecialty of radiology that",
"opts": [
"uses X-rays to treat cancers.",
"uses radio-isotopes to detect cancer spread.",
"uses imaging modalities to typically access structures through a tiny nick in the skin & vessels for diagnostic or therapeutic purposes.",
"uses imaging modalities for real time assessment of following vessels and cardiac function for planning of high energy X-radiations to a patient."
]
}
]"""

KEY = {
    1: ("b", "The nucleus contains protons and neutrons (nucleons); electrons orbit outside it."),
    2: ("d", "Photoelectron energy = incident photon energy - binding energy of the ejected electron."),
    4: ("a", "Bremsstrahlung output is proportional to the target atomic number (Z); intensity rises with mA and about kVp squared and falls with filtration."),
    5: ("a", "Electrostatic focusing electrodes focus and accelerate the electrons from the photocathode (at the input) to the output phosphor; the input phosphor is caesium iodide."),
    6: ("c", "Mammography uses low kVp, about 25-35 (range 20-35), for high soft-tissue contrast."),
    7: ("d", "Thyroid collars (shields) are usually 0.5 mm lead equivalent."),
    8: ("c", "Venous (or lymphatic) intravasation of contrast is a recognised complication; HSG is done on about days 7-10, never with active pelvic infection."),
    10: ("c", "A barium follow-through studies the small intestine as barium passes from the stomach to the caecum."),
    12: ("c", "Absorbed dose is in gray (1 Gy = 1 J/kg); effective dose is in sievert; kerma does not depend on tissue type."),
    14: ("d", "The linear attenuation coefficient (per cm) is the probability per unit path that a photon interacts; it is the SUM of the interaction coefficients and depends on Z and density."),
    15: ("d", "All electromagnetic waves travel at the same speed in a vacuum, 3 x 10^8 m/s."),
    16: ("a", "Gamma rays have enough energy to ionise atoms; radio, micro and light waves do not."),
    17: ("b", "A rectifier (diodes) converts alternating current to direct current."),
    18: ("c", "Diagnostic ultrasound mostly uses about 1-10 MHz (2-15 MHz); 1-20 Hz is infrasound."),
    19: ("a", "The superficial thyroid is best imaged with a high-frequency linear transducer."),
    20: ("d", "A structure that produces no echoes (e.g. simple fluid) is anechoic - black on the image."),
    21: ("a", "Multi-slice CT acquires thin slices quickly, giving better (z-axis) spatial resolution, faster scans and more coverage."),
    22: ("c", "Iodine (high Z, K-edge 33 keV) greatly increases photoelectric absorption, raising contrast."),
    23: ("a", "Patient motion during CT acquisition appears as streaks (and blurring/ double edges)."),
    27: ("c", "Inversion recovery (180 degree inversion pulse) gives strong T1 contrast and nulls chosen tissues (STIR fat, FLAIR fluid) - improves tissue contrast."),
    28: ("c", "Spiral (helical) CT covers the whole chest in one breath hold, so no lung is missed through variable inspiration; HRCT uses 1-2 mm slices."),
    29: ("d", "The arch gives the brachiocephalic trunk, left common carotid and left subclavian arteries; the vertebral artery arises from the subclavian."),
    30: ("c", "Interventional radiology uses image guidance to reach structures through a small skin nick or vessel puncture for diagnosis or treatment."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "Opening the collimators to a larger X-ray field size, with all other factors unchanged, will",
            ["Increase the patient dose and the scattered radiation", "Decrease the patient dose", "Improve image contrast", "Reduce the scatter reaching the image receptor"], "a",
            "A larger field irradiates more tissue: more energy imparted (higher effective dose) and more scatter, which lowers contrast."),
    new_mcq(2, T, "On MRI, normal cortical bone appears",
            ["Dark (low signal) on all routine sequences", "Bright on T1-weighted images only", "Bright on T2-weighted images only", "Bright on all sequences"], "a",
            "Cortical bone has very few mobile protons and very short T2, so it gives almost no signal on any sequence."),
    new_mcq(3, T, "The Larmor (precessional) frequency of hydrogen protons in a 1.5 tesla MRI scanner is about",
            ["21 MHz", "64 MHz", "128 MHz", "300 MHz"], "b",
            "Larmor frequency = 42.58 MHz/T x 1.5 T = about 63.9 MHz (128 MHz at 3 T)."),
    saq(1, T, "List the factors that affect the density on a radiograph. Explain what is meant by attenuation.",
        [("Exposure factors: mAs (main controller of density, directly proportional), kVp (15% rule), source-to-image distance (inverse square law), exposure time", 1.5),
         ("Other factors: patient thickness/ tissue density/ pathology, grid (ratio), collimation/ field size, filtration, film-screen speed or detector, processing (temperature, time, chemicals), anode heel effect, generator type", 1.5),
         ("Attenuation: reduction in the intensity of the X-ray beam as it passes through matter, by absorption (photoelectric) and scattering (Compton, coherent); I = I0 e^(-mu x); depends on photon energy, atomic number, density and thickness; differential attenuation produces the image", 2)],
        """Factors affecting radiographic (optical) density: (1) Milliampere-seconds (mAs) - the main controlling factor; density is directly proportional to mAs. (2) Kilovoltage (kVp) - higher kVp gives more penetrating photons and greater density (the 15% rule: a 15% rise in kVp about doubles density). (3) Source-to-image distance - intensity and density fall with the square of the distance (inverse square law). (4) Patient factors - thickness, tissue density and pathology (e.g. effusion, emphysema). (5) Grid - a higher grid ratio absorbs more scatter and lowers density unless exposure is raised. (6) Collimation/ field size - a smaller field means less scatter and less density. (7) Filtration and the anode heel effect. (8) Film-screen speed or detector sensitivity. (9) Film processing - developer temperature, time and chemical strength. (10) Generator type (three-phase/ high-frequency give more output).
Attenuation is the reduction in the intensity of an X-ray beam as it passes through matter, because photons are removed from the beam by absorption (photoelectric effect) and scattering (Compton and coherent scatter). It follows the exponential law I = I0 e^(-mu x), where mu is the linear attenuation coefficient and x the thickness. Attenuation increases with atomic number, density and thickness of the material and decreases as photon energy increases. Different tissues attenuate differently (bone more than soft tissue, soft tissue more than air) - this differential attenuation produces the contrast of the radiographic image."""),
    saq(3, T, "What is a fluoroscopy? Draw a labelled diagram of an image intensifier.",
        [("Fluoroscopy: real-time (dynamic) X-ray imaging of moving structures using a continuous or pulsed low-mA beam and an image intensifier/ flat panel detector, displayed on a monitor (e.g. barium studies, angiography, guided procedures)", 1),
         ("Diagram: evacuated glass/ metal envelope; input window; input phosphor (caesium iodide); photocathode (antimony-caesium)", 1.5),
         ("Electrostatic focusing electrodes (lenses); accelerating anode (about 25-35 kV); output phosphor (zinc cadmium sulphide)", 1.5),
         ("Output to TV camera/ CCD and monitor; labels and direction of X-rays - light - electrons - light", 1)],
        """Fluoroscopy is a real-time (dynamic) X-ray imaging technique that shows moving structures and the flow of contrast as it happens. A continuous or pulsed X-ray beam of low tube current (about 0.5-5 mA) passes through the patient onto an image intensifier (or flat panel detector) and the image is shown live on a monitor. It is used for barium studies, HSG, angiography, interventional and orthopaedic procedures, and positioning of lines and tubes.
Image intensifier (labelled diagram): an evacuated glass or metal envelope containing, from input to output: (1) input window (aluminium/ titanium); (2) input phosphor - caesium iodide crystals that convert X-ray photons into light; (3) photocathode - antimony-caesium layer in contact with the input phosphor that converts light into electrons (photoelectrons); (4) electrostatic focusing electrodes (electron lenses) that focus the electron beam and invert the image - changing their voltage gives the magnification modes; (5) accelerating anode at about 25-35 kV that accelerates the electrons; (6) output phosphor - small zinc cadmium sulphide screen that converts the electrons back into a bright, minified light image (brightness gain = minification gain x flux gain); (7) output window coupled by lenses or fibre optics to a TV camera or CCD and then to the monitor. The diagram shows X-rays entering, light, electron paths converging through the focusing electrodes, and light leaving the output."""),
    saq(4, T, "What is an ultrasound? Describe the parts of an ultrasound machine.",
        [("Ultrasound: sound waves of frequency above 20 kHz (diagnostic 2-15 MHz), produced by the piezoelectric effect; echoes from tissue interfaces form a real-time image; no ionising radiation", 1),
         ("Transducer (probe): piezoelectric crystal (PZT), matching layer, backing (damping) block, lens, housing; types - linear, curvilinear/ convex, phased array, endocavity", 1.5),
         ("Pulser/ transmitter, receiver/ beam former (amplification, TGC, compression, demodulation), scan converter/ image processor and memory", 1.5),
         ("Display monitor, control panel/ keyboard (gain, depth, focus, modes - B, M, Doppler), recording/ storage (printer, PACS), power supply", 1)],
        """Ultrasound is sound with a frequency above the human hearing range (above 20 kHz); diagnostic ultrasound uses about 2-15 MHz. A transducer produces short pulses by the piezoelectric effect, the pulses travel into the body, and echoes reflected from tissue interfaces return to the transducer; their time and strength are used to build a real-time grey-scale image. It uses no ionising radiation.
Parts of an ultrasound machine: (1) Transducer (probe) - piezoelectric crystal (lead zirconate titanate) that converts electrical energy to sound and back; matching layer (reduces impedance mismatch with skin), backing/ damping block (shortens the pulse - better axial resolution), acoustic lens and housing; types - linear (superficial, vascular), curvilinear/ convex (abdomen, obstetrics), phased array (cardiac), endocavity (transvaginal, transrectal). (2) Pulser/ transmitter - sends voltage pulses to the crystal and controls the pulse repetition frequency and output power. (3) Receiver and beam former - amplifies the returning signals (gain), applies time-gain compensation (TGC) for depth, compression, demodulation and rejection; electronic focusing and steering. (4) Scan converter/ image processor and memory - converts the echo data into a grey-scale image, with pre- and post-processing, Doppler processing (colour, spectral). (5) Display monitor. (6) Control panel/ keyboard - gain, TGC, depth, focus, frequency, modes (B-mode, M-mode, Doppler), measurements, annotation. (7) Recording and storage - thermal printer, hard disk, DICOM/ PACS. (8) Power supply and cart."""),
]
C1 = """CASE I
A young man of 25 years of age has been brought to the Emergency Department with polytrauma to head and body when the Bolero pickup he was driving veered off the road at Dochula. The Physician at ED found cut wounds on his head, difficulty in breathing, tender and slightly distended abdomen. He also has frank hematuria. The duty physician has asked for various radiological imaging. As you are the Radio-technologist on-call duty, answer the following questions in this case scenario:"""
C2 = """CASE II
A 65-year-old lady, known case of Diabetes Mellitus & Hypertension is brought to Emergency Department by her family with complaint of acute altered sensorium, slurring of her speech and weakness in her right half of body for one day. After examining her, the ED physician orders some radiological imaging. You as the Radio-technologist attending the case, answer the following questions in this context:"""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("radio2020", 1, T, C1, items=[
    it("1. (i) What is your provisional diagnosis? (3 marks)\n(ii) What is the role of X-ray in this patient? (7 marks)", 10,
       [("(i) Polytrauma (road traffic accident): head injury (scalp lacerations, possible skull fracture/ intracranial bleed), chest injury (rib fractures, pneumo/ haemothorax, lung contusion), blunt abdominal injury with haemoperitoneum (liver/ spleen) and renal/ urinary tract injury (frank haematuria); also cervical spine and pelvic injury", 3),
        ("(ii) Trauma series in the resuscitation room (ATLS): chest X-ray (supine AP) - pneumothorax/ tension, haemothorax, rib/ clavicle fractures, flail chest, widened mediastinum, lung contusion, tube/ line positions", 2.5),
        ("(ii) Pelvis AP - pelvic fractures (bleeding, bladder/ urethral injury with haematuria); lateral cervical spine (if CT not available); skull/ facial and limb X-rays for fractures", 2),
        ("(ii) Abdomen: free gas (perforation), psoas shadow, fractures of lower ribs/ transverse processes; limits - CT is the definitive test for head, abdomen and urinary tract; X-ray is quick, portable, done without moving an unstable patient", 2.5)],
       """(i) Provisional diagnosis: polytrauma from a road traffic accident - head injury (scalp lacerations, possible skull fracture and intracranial haemorrhage), blunt chest trauma (rib fractures, pneumothorax or haemothorax, lung contusion - difficulty in breathing), blunt abdominal trauma with probable solid organ injury and haemoperitoneum (tender, distended abdomen - liver, spleen) and renal/ urinary tract injury (frank haematuria - kidney laceration, bladder rupture); cervical spine and pelvic injuries must also be excluded.
(ii) Role of X-ray: plain radiographs are the first, quick, portable trauma series done in the resuscitation bay without moving an unstable patient. (1) Chest X-ray (supine AP, mobile) - pneumothorax (including tension), haemothorax, rib and clavicle fractures, flail segment, lung contusion, widened mediastinum (aortic injury), diaphragmatic rupture, and position of endotracheal tube, chest drain and lines. (2) Pelvis AP - pelvic ring fractures, which can cause massive bleeding and bladder or urethral injury (haematuria). (3) Lateral cervical spine (and AP/ open-mouth) if CT is not immediately available. (4) Abdomen X-ray - free intraperitoneal gas (bowel perforation), lower rib and lumbar transverse process fractures (suggest renal injury), loss of the psoas shadow; foreign bodies. (5) Skull, facial and limb X-rays for fractures once the patient is stable. Limits: X-rays cannot show intracranial bleeding or solid organ and renal injuries well - contrast CT (trauma CT) is the definitive test once the patient is stable, and FAST is done at the bedside for free fluid."""),
    it("2. (i) What do you understand by FAST? (6 marks)\n(ii) List some probable findings in this patient. (6 marks)", 12,
       [("(i) Focused Assessment with Sonography for Trauma: rapid bedside ultrasound (3-5 min) by trained staff to detect free fluid (blood) in the peritoneum, pericardium (and pleura); part of the primary survey; repeatable, no radiation, portable", 2),
        ("(i) Four windows: right upper quadrant (Morison's pouch, hepatorenal), left upper quadrant (splenorenal), pelvis/ suprapubic (rectovesical/ pouch of Douglas), subxiphoid (pericardial); eFAST adds lungs for pneumothorax (lung sliding) and haemothorax", 2.5),
        ("(i) Limits: operator-dependent, misses solid organ, bowel, retroperitoneal and renal injury, needs about 200+ mL fluid; positive + unstable - laparotomy; stable - CT", 1.5),
        ("(ii) Free fluid (anechoic/ hypoechoic) in Morison's pouch, splenorenal recess, pelvis - haemoperitoneum from liver/ spleen laceration", 2),
        ("(ii) Haemothorax (fluid above the diaphragm), pneumothorax (absent lung sliding, no B-lines, barcode sign on M-mode); pericardial effusion/ tamponade", 2),
        ("(ii) Perirenal haematoma/ renal laceration, bladder injury/ clot in the bladder; heterogeneous solid organ (liver, spleen) lacerations", 2)],
       """(i) FAST (Focused Assessment with Sonography for Trauma) is a rapid, bedside, point-of-care ultrasound examination done during the primary survey of a trauma patient to look for free fluid (blood) in the peritoneal cavity and pericardium. It takes 3-5 minutes, uses no radiation, is portable and can be repeated. Four standard windows: (1) right upper quadrant - hepatorenal space (Morison's pouch), the most dependent part of the upper abdomen; (2) left upper quadrant - splenorenal recess and subphrenic space; (3) pelvic/ suprapubic - rectovesical pouch (pouch of Douglas in women) behind the bladder; (4) subxiphoid (subcostal) - pericardium for haemopericardium/ tamponade. Extended FAST (eFAST) adds both hemithoraces for haemothorax and the anterior chest for pneumothorax (lung sliding). Limitations: operator-dependent; needs about 200 mL or more of fluid; does not reliably show solid organ, bowel, retroperitoneal, renal or pancreatic injury; obesity and subcutaneous emphysema limit views. A positive FAST in an unstable patient leads to emergency laparotomy; a stable patient goes to contrast CT.
(ii) Probable findings in this patient: anechoic/ hypoechoic free fluid (blood) in Morison's pouch, the splenorenal recess and the pelvis (haemoperitoneum from liver or spleen laceration - tender, distended abdomen); heterogeneous areas or irregular contours of the liver or spleen (lacerations, haematoma); perirenal fluid/ haematoma or a disrupted kidney outline, and clot in the bladder (frank haematuria), or free fluid from bladder rupture; fluid above the diaphragm (haemothorax) and absent lung sliding, absent B-lines and a 'barcode' sign on M-mode (pneumothorax) - explaining his difficulty in breathing; pericardial fluid (haemopericardium) if there is cardiac injury."""),
    it("3. Describe the contrast CT protocol for abdomen.", 14,
       [("Indication/ preparation: haemodynamically stable patient (after resuscitation/ FAST), request and justification, consent, check allergy, renal function (creatinine/ eGFR - not to delay in trauma), metformin, pregnancy (women), remove metal, IV access 18-20G antecubital; oral contrast usually not used in acute trauma", 3),
        ("Positioning: supine, feet/ head first, arms raised above head (out of the field), centred; topogram (scout) from diaphragm/ chest to symphysis pubis; with head and chest in polytrauma (whole-body trauma CT)", 2),
        ("Contrast: non-ionic iodinated (300-370 mgI/mL), about 1.5-2 mL/kg (80-120 mL) at 3-5 mL/s by pressure injector with saline chaser; bolus tracking on aorta (trigger about 100-150 HU) or fixed delay", 3),
        ("Phases: (non-contrast optional) arterial phase about 25-35 s (active bleeding, vascular injury); portal venous phase about 60-70 s (solid organ injury - liver, spleen, kidneys); delayed/ excretory phase about 5-10 min (renal collecting system, ureters, bladder - urine leak; CT cystography for bladder rupture) - important here because of haematuria", 3.5),
        ("Parameters and post-processing: helical, 120 kV with dose modulation, thin collimation (0.6-1.25 mm), reconstruct 3-5 mm axial, MPR coronal/ sagittal, MIP/ VR; soft tissue, bone and lung windows; observe patient for reactions/ extravasation, send to PACS, inform radiologist of critical findings", 2.5)],
       """Preparation: the patient must be haemodynamically stable (an unstable patient with positive FAST goes to theatre). Check the request and justification, identify the patient and obtain consent (or proceed in an emergency as per policy). Ask about contrast allergy, asthma, renal disease, diabetes/ metformin and pregnancy (in women); check serum creatinine/ eGFR when available - in major trauma the scan should not be delayed waiting for results. Remove metal objects and clothing from the scan field. Insert an 18-20G cannula in the antecubital vein and check it with saline. Oral contrast is usually not given in acute trauma (it delays the scan and risks aspiration); in elective scans 1-1.5 L of dilute oral contrast or water is given over 60 minutes.
Positioning: supine on the table, arms raised above the head (out of the abdominal field to reduce streak artefact), centred with the lasers; in this polytrauma patient a whole-body trauma CT (non-contrast head and cervical spine, then contrast chest, abdomen and pelvis) is usually done. Take a scout (topogram) from the diaphragm (or lung apices) to the symphysis pubis.
Contrast: non-ionic low-osmolar iodinated contrast (300-370 mgI/mL), about 1.5-2 mL/kg (usually 80-120 mL) by pressure injector at 3-5 mL/s, followed by a 30-40 mL saline chaser. Timing by bolus tracking (region of interest on the abdominal aorta, trigger at about 100-150 HU) or fixed delays.
Phases: (1) optional non-contrast phase (baseline for haematoma density); (2) arterial phase at about 25-35 seconds - active arterial bleeding (contrast blush), pseudoaneurysm, vascular injury; (3) portal venous phase at about 60-70 seconds - the main phase for solid organ injury (liver, spleen, kidney, pancreas lacerations and haematomas), haemoperitoneum, bowel and mesenteric injury; (4) delayed (excretory) phase at about 5-10 minutes - opacifies the renal collecting systems, ureters and bladder to show urine leak, ureteric and bladder injury; this is important here because of frank haematuria (CT cystography with diluted contrast through a catheter if bladder rupture is suspected).
Scan parameters: helical acquisition, about 120 kV with automatic tube current modulation, thin collimation (0.6-1.25 mm), pitch about 1, single breath hold if the patient can manage. Reconstruction: 3-5 mm axial slices plus thin slices for multiplanar (coronal, sagittal) reformats, MIP and volume rendering for vessels; soft tissue, bone (spine, pelvis, ribs) and lung windows.
After the scan: check image quality and coverage, observe the patient for contrast reaction and extravasation, document contrast and dose, send images to PACS and inform the radiologist and trauma team immediately of critical findings."""),
    it("4. (i) What are the common artifacts in MRI? (7 marks)\n(ii) Write about the basic sequences in MRI. (7 marks)", 14,
       [("(i) Patient-related: motion/ ghosting (breathing, cardiac, swallowing, blood flow - in the phase direction), susceptibility/ metal artifacts (signal void, distortion)", 2.5),
        ("(i) Chemical shift (fat-water boundary, frequency direction), aliasing/ wrap-around (anatomy outside FOV, phase direction), truncation/ Gibbs ringing, partial volume", 2.5),
        ("(i) Hardware: zipper (RF leak, door open), RF inhomogeneity/ dielectric effect, gradient non-linearity, magic angle; remedies - immobilisation, saturation bands, gating, oversampling/ larger FOV, swap phase-frequency, increase matrix", 2),
        ("(ii) Spin echo (90-180 degree pulses): T1-weighted (short TR, short TE - anatomy, fat bright, fluid dark, post-gadolinium), T2-weighted (long TR, long TE - fluid/ oedema bright, pathology), proton density (long TR, short TE); fast/ turbo spin echo", 3),
        ("(ii) Inversion recovery: STIR (fat suppression, oedema), FLAIR (CSF suppressed - periventricular lesions)", 1.5),
        ("(ii) Gradient echo (flip angle under 90 degrees, fast; T2* - blood products, calcium/ SWI), diffusion-weighted imaging (DWI/ ADC - acute infarct, abscess, tumour cellularity), echo planar imaging; fat saturation/ Dixon", 2.5)],
       """(i) Common MRI artifacts: (1) Motion and ghosting - breathing, cardiac and bowel movement, swallowing, eye movement and pulsatile blood flow produce blurring and repeated ghost images in the phase-encoding direction; reduced by immobilisation, breath-hold, respiratory/ cardiac gating, saturation bands, faster sequences and swapping phase and frequency directions. (2) Susceptibility (metal) artifacts - ferromagnetic or even non-ferromagnetic metal (clips, dental work, implants) and air-tissue interfaces distort the field, causing signal voids, bright edges and geometric distortion; worse on gradient echo; reduced with spin echo, higher bandwidth and metal artefact reduction sequences. (3) Chemical shift artifact - fat and water precess at slightly different frequencies (about 3.5 ppm), causing a dark and bright band at fat-water boundaries (e.g. kidney, vertebral end plates) in the frequency-encoding direction; reduced by higher bandwidth or fat suppression. (4) Aliasing (wrap-around) - anatomy outside the field of view is folded into the image in the phase direction; prevented by a larger FOV, phase oversampling (no phase wrap) or saturation bands. (5) Truncation (Gibbs ringing) - parallel lines at sharp high-contrast boundaries (e.g. mimicking a syrinx in the spinal cord); reduced by a larger matrix. (6) Partial volume - thick slices average different tissues; use thinner slices. (7) Zipper artefact - RF leak, e.g. scan room door open or faulty RF shielding. (8) RF/ field inhomogeneity and dielectric (standing wave) effects, especially at 3 T; magic angle effect in tendons at 55 degrees on short-TE sequences.
(ii) Basic sequences: (1) Spin echo (90 degree excitation then 180 degree refocusing pulse) and fast/ turbo spin echo - T1-weighted (short TR about 400-600 ms, short TE about 10-20 ms): fat bright, fluid dark, good anatomy, used after gadolinium; T2-weighted (long TR over 2000 ms, long TE about 80-120 ms): fluid, oedema and most pathology bright; proton density (long TR, short TE): signal from proton density, used for joints. (2) Inversion recovery (180 degree inversion pulse first) - STIR (short TI about 150 ms at 1.5 T) suppresses fat, showing oedema and bone marrow lesions; FLAIR (long TI about 2000-2500 ms) suppresses CSF so periventricular and cortical lesions stand out. (3) Gradient (recalled) echo - flip angle under 90 degrees, gradient reversal instead of a 180 degree pulse; fast, used for T2* (blood products, haemosiderin, calcification), susceptibility-weighted imaging (SWI), MR angiography (time of flight), dynamic contrast and cardiac imaging. (4) Diffusion-weighted imaging (echo planar) with ADC maps - restricted diffusion in acute infarction (within minutes), abscess, cellular tumours. (5) Fat suppression techniques (spectral fat saturation, Dixon) and contrast-enhanced T1 sequences."""),
])
Q += case("radio2020", 2, T, C2, items=[
    it("1. (i) What is your provisional diagnosis? (2 marks)\n(ii) Mention the required imaging modalities for this patient. (4 marks)", 6,
       [("(i) Acute stroke (cerebrovascular accident) in the left cerebral hemisphere (left MCA territory - right hemiparesis, slurred speech/ dysarthria-aphasia), ischaemic or haemorrhagic, in a diabetic hypertensive", 2),
        ("(ii) Urgent non-contrast CT brain (exclude haemorrhage, early ischaemic signs, ASPECTS) - first; CT angiography (large vessel occlusion, for thrombectomy) and CT perfusion (core vs penumbra)", 2),
        ("(ii) MRI brain with DWI/ ADC, FLAIR, SWI/ GRE and MRA (small/ early infarcts, posterior fossa); carotid Doppler ultrasound and echocardiography (source of embolus); chest X-ray", 2)],
       """(i) Acute stroke (cerebrovascular accident) involving the left cerebral hemisphere - probably the left middle cerebral artery territory, causing right-sided weakness (hemiparesis) and slurred speech (dysarthria/ aphasia) with altered sensorium. In a 65-year-old diabetic hypertensive woman it may be ischaemic (most common - thrombotic or embolic infarct) or haemorrhagic (hypertensive intracerebral haemorrhage, e.g. basal ganglia/ thalamus); imaging must decide which.
(ii) Imaging: (1) urgent non-contrast CT brain - the first test, to exclude haemorrhage before thrombolysis and to look for early ischaemic signs (hyperdense MCA, loss of grey-white differentiation, insular ribbon sign; ASPECTS); (2) CT angiography of the head and neck - large vessel occlusion (for mechanical thrombectomy), carotid stenosis; (3) CT perfusion - infarct core versus salvageable penumbra (especially as she presented after one day, beyond the usual window); (4) MRI brain - DWI/ ADC (most sensitive for acute infarction), FLAIR, GRE/ SWI (haemorrhage) and MR angiography; (5) carotid Doppler ultrasound and echocardiography to find the source of emboli; (6) chest X-ray (aspiration, heart size)."""),
    it("2. (i) What do you understand by perfusion imaging? (6 marks)\n(ii) Write briefly on MR Angiography. (6 marks)", 12,
       [("(i) Perfusion imaging: measures capillary-level blood flow to tissue by tracking a contrast bolus (or labelled blood) through the brain over time; maps - CBF, CBV, MTT, Tmax/ TTP", 2),
        ("(i) Techniques: CT perfusion (iodinated bolus, repeated scanning of a slab/ whole brain about 45-60 s); MR perfusion - DSC (gadolinium, T2*), DCE (T1, permeability), ASL (no contrast, magnetically labelled arterial water)", 2),
        ("(i) Use in stroke: core (reduced CBF and CBV) vs penumbra (prolonged MTT/ Tmax, preserved CBV) - mismatch selects patients for thrombolysis/ thrombectomy in late window; also tumours (grade, recurrence vs radiation necrosis)", 2),
        ("(ii) MR angiography: imaging of blood vessels with MRI - non-contrast time of flight (TOF, inflow of unsaturated spins, 3D for circle of Willis, 2D for neck), phase contrast (velocity encoding, flow direction/ velocity, venography)", 3),
        ("(ii) Contrast-enhanced MRA (gadolinium bolus, short TR 3D GRE, bolus timing/ fluoroscopic triggering; aortic arch, carotids, renal, peripheral); MIP/ VR reconstruction; uses - stenosis, occlusion, aneurysm, AVM, dissection, venous thrombosis; advantages - no ionising radiation/ iodine; limits - flow artefacts, overestimation of stenosis, pacemakers, gadolinium in renal failure (NSF)", 3)],
       """(i) Perfusion imaging is a functional technique that measures blood flow at the capillary (tissue) level. A bolus of contrast (or magnetically labelled blood) is tracked as it passes through the tissue by repeated rapid imaging, and time-attenuation or time-signal curves are used to calculate parameter maps: cerebral blood flow (CBF), cerebral blood volume (CBV), mean transit time (MTT), time to peak (TTP) and Tmax. Techniques: CT perfusion - a bolus of iodinated contrast (about 40-50 mL at 4-6 mL/s) with repeated scanning of the same slab or the whole brain for about 45-60 seconds; MR perfusion - dynamic susceptibility contrast (DSC, gadolinium bolus on T2*-weighted echo planar imaging), dynamic contrast-enhanced (DCE, T1, permeability) and arterial spin labelling (ASL, no contrast - magnetically labelled water in arterial blood). In stroke, the infarct core (markedly reduced CBF and CBV, or restricted diffusion) is distinguished from the penumbra (prolonged MTT/ Tmax with preserved CBV) - a mismatch identifies salvageable brain and selects patients for thrombolysis or thrombectomy, especially in the late (6-24 hour) window, as in this patient. Other uses: tumour grading, recurrence versus radiation necrosis, vasospasm.
(ii) MR angiography (MRA) is imaging of blood vessels with MRI. Techniques: (1) time of flight (TOF) - no contrast; relies on inflow of fresh, unsaturated blood into a saturated slab, so flowing blood is bright; 3D TOF for the circle of Willis, 2D TOF for the neck vessels and veins; (2) phase contrast - no contrast; uses velocity-encoding gradients to show flow direction and velocity (also MR venography, CSF flow); (3) contrast-enhanced MRA - fast 3D gradient echo during the first pass of a gadolinium bolus, with bolus timing or fluoroscopic triggering; for the aortic arch, carotid and vertebral arteries, renal and peripheral arteries. Images are reconstructed with maximum intensity projection (MIP), MPR and volume rendering. Uses: stenosis and occlusion (stroke work-up), aneurysms, AVMs, dissection, venous sinus thrombosis, renal artery stenosis, peripheral vascular disease. Advantages: no ionising radiation; non-contrast techniques avoid iodine and gadolinium. Limitations: flow-related artefacts and overestimation of stenosis on TOF, long scan time, motion, MRI contraindications (pacemakers, some implants), and gadolinium caution in severe renal failure (nephrogenic systemic fibrosis)."""),
    it("3. Compare and contrast the CT & MRI of brain in this patient.", 12,
       [("CT: fast, widely available, cheap, easy with unstable/ monitored patients, no MRI safety issues; best first test to exclude haemorrhage (acute blood hyperdense) before thrombolysis; also CTA/ CTP in one visit", 3),
        ("CT limits: ionising radiation, insensitive to early/ small ischaemia in the first hours (normal in many), poor posterior fossa (beam hardening), iodinated contrast risk (diabetic - renal function, metformin)", 2.5),
        ("MRI: DWI shows infarct within minutes (bright DWI, dark ADC), more sensitive for small, lacunar, brainstem/ posterior fossa infarcts; FLAIR (DWI-FLAIR mismatch - onset under 4.5 h), SWI/ GRE for haemorrhage and microbleeds, MRA without contrast; no radiation", 3.5),
        ("MRI limits: longer scan, less available, costly, motion with confused patient, safety screening (pacemaker, implants), difficult monitoring; findings in this patient: after one day CT may show hypodense infarct with mass effect, MRI clearly bright DWI/ T2/ FLAIR in left MCA territory, or a haemorrhage", 3)],
       """CT brain: fast (seconds), widely available, cheaper, easy to do in a confused or unstable patient on monitors, and has no MRI safety restrictions. It is the first test in acute stroke because it reliably excludes haemorrhage (acute blood is hyperdense, about 60-80 HU) before thrombolysis; CT angiography and perfusion can be done at the same visit. Limitations: ionising radiation; it may be normal in the first hours of ischaemic stroke (early signs - hyperdense MCA sign, loss of the insular ribbon and grey-white differentiation, sulcal effacement - are subtle); small, lacunar and brainstem/ posterior fossa infarcts are often missed (beam-hardening artefact); iodinated contrast for CTA/ CTP needs care in a diabetic (renal function, metformin).
MRI brain: diffusion-weighted imaging shows an acute infarct within minutes as bright on DWI with low ADC, so it is far more sensitive than CT for early, small, lacunar and posterior circulation infarcts; FLAIR shows established infarcts (and a DWI-FLAIR mismatch suggests onset within about 4.5 hours); GRE/ SWI are as sensitive as CT for acute haemorrhage and better for microbleeds; MR angiography (TOF) shows vessel occlusion without contrast; perfusion imaging and no ionising radiation. Limitations: longer scan time, motion artefacts in a confused patient, less availability and higher cost, need for safety screening (pacemaker, implants), harder monitoring of an unwell patient.
In this patient (one day after onset): CT would probably show an established low-density (hypodense) area in the left MCA territory with mild swelling, or a hyperdense haematoma if haemorrhagic; MRI would clearly show the infarct as restricted diffusion (bright DWI, dark ADC) with T2/ FLAIR hyperintensity and define its extent, small additional infarcts and the occluded vessel."""),
    it("4. (i) What is the principle used in CT? (4 marks)\n(ii) Write a short note on MDCT. (8 marks)", 12,
       [("(i) A thin, collimated, fan (or cone) X-ray beam rotates around the patient; detectors measure transmitted intensity (attenuation) from many angles; attenuation profiles (projections) are reconstructed by computer (filtered back projection/ iterative reconstruction) into cross-sectional images", 2.5),
        ("(i) Each pixel has a CT number in Hounsfield units relative to water (water 0, air -1000, bone +1000); window width/ level for display", 1.5),
        ("(ii) MDCT: multiple rows of detectors (4 to 320) along the z-axis acquire many slices per rotation with helical (slip-ring) scanning; fast rotation (0.25-0.5 s)", 2.5),
        ("(ii) Advantages: faster scans (one breath hold, less motion), larger coverage, thin isotropic voxels - MPR, MIP, 3D/ VR, CT angiography, cardiac CT, perfusion, virtual endoscopy; better contrast bolus use", 3),
        ("(ii) Disadvantages/ issues: higher radiation dose if not optimised (dose modulation, iterative reconstruction), large data sets, cone-beam artefacts, cost", 2.5)],
       """(i) Principle of CT: a thin, collimated fan-shaped (or cone-shaped) X-ray beam from a tube rotating around the patient passes through a section of the body, and an arc of detectors opposite measures the transmitted intensity. The attenuation of the beam along thousands of paths is measured from many angles (projections). A computer uses mathematical reconstruction (filtered back projection, or iterative reconstruction) to calculate the linear attenuation coefficient of each small volume (voxel) and builds a cross-sectional image. Each pixel is given a CT number in Hounsfield units relative to water: HU = 1000 x (mu tissue - mu water) / mu water - water 0, air -1000, fat about -100, soft tissue +20 to +80, bone up to +1000 or more; window width and level select the range shown.
(ii) MDCT (multidetector or multislice CT): a CT scanner with multiple parallel rows of detectors along the z-axis (from 4 to 64, 128 and up to 320 rows), so many slices are acquired in each rotation. It uses slip-ring technology for continuous rotation and helical (spiral) scanning, with fast gantry rotation (0.25-0.5 s). Advantages: (1) very fast scanning - large regions in one breath hold, less motion artefact, useful in trauma, children and unwell patients; (2) large coverage (whole body trauma CT, whole-organ perfusion, one-beat cardiac CT with 320 rows); (3) thin, near-isotropic voxels - high-quality multiplanar reformats (coronal, sagittal), MIP, volume rendering, 3D and virtual endoscopy; (4) precise timing of contrast phases - CT angiography, multiphase liver and renal studies, CT perfusion, coronary CT angiography and calcium scoring, dual-energy applications. Disadvantages: potential for higher radiation dose (needs tube current modulation, low kV, iterative reconstruction, protocol optimisation), very large image data sets for storage and reporting, cone-beam artefacts, and high cost and maintenance."""),
    it("5. Write a short note on hazards of radiation.", 8,
       [("Ionising radiation damages DNA directly or indirectly (free radicals from water); sources - X-ray, CT, fluoroscopy, nuclear medicine; risk higher in children, foetus", 1.5),
        ("Deterministic (tissue reactions): threshold dose, severity rises with dose - skin erythema, epilation, burns (fluoroscopy/ interventions), cataract (0.5 Gy), sterility, acute radiation syndrome, bone marrow depression", 2),
        ("Stochastic: no threshold, probability rises with dose - cancer (leukaemia, thyroid, breast), hereditary/ genetic effects", 1.5),
        ("Foetal effects: death, malformation, growth/ mental retardation, childhood cancer - pregnancy checks (10-day/ 28-day rule)", 1),
        ("Protection: justification, optimisation (ALARA), dose limits (20 mSv/ year workers, 1 mSv public); time, distance, shielding; dosimetry/ monitoring, QA", 2)],
       """Ionising radiation (X-rays, gamma rays) used in radiography, fluoroscopy, CT and nuclear medicine damages living cells, mainly their DNA, either directly or indirectly through free radicals formed from water. Children and the foetus are more sensitive, and the risk rises with dose.
Deterministic effects (tissue reactions): occur above a threshold dose and become more severe as dose increases - skin erythema, epilation and radiation burns (long fluoroscopy and interventional procedures), cataract (threshold about 0.5 Gy to the lens), temporary or permanent sterility, bone marrow depression and acute radiation syndrome after very high whole-body doses.
Stochastic effects: no threshold; the probability (not the severity) increases with dose - radiation-induced cancer (leukaemia, thyroid, breast, lung) years later and hereditary (genetic) effects in descendants.
Effects on the embryo and foetus: death, malformations, growth and mental retardation and childhood cancer, depending on the stage of pregnancy - so pregnancy status is checked (10-day/ 28-day rule) before examinations of the abdomen and pelvis.
Prevention: radiation protection principles of justification, optimisation (ALARA) and dose limitation (occupational 20 mSv per year averaged over 5 years, public 1 mSv per year); time, distance and shielding (lead aprons, thyroid collars, barriers); collimation, appropriate exposure factors and avoiding repeats; personal dosimeters (TLD) for staff, equipment quality assurance, warning signs and controlled areas."""),
])
PATTERN = STANDARD
