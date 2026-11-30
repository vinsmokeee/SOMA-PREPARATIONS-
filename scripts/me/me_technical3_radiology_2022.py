"""ME Technical Paper III (Subject Specialisation Paper), Radiology, BCSE 2022 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern (paper title: Radiology and Imaging Science Technology), the same as the 2024 Radiology paper (the latest).
Repeats (already in the bank; recorded as 2022 appearances, not loaded again):
- MCQ 14 (highest-quality X-ray beam, kV and aluminium filter options = 2024 MCQ 6, options changed). MCQs are 29 (not padded).
- Case I Q3 ("Discuss how and why you will perform CTPA?" = 2024 Case I Q4 "How will you perform CT pulmonary angiography?").
  Case I is re-marked so it still totals 50: Q1 2+8 -> 2+10 (12), Q2 4+3 -> 5+4 (9), Q4 MRI stroke protocol 10 -> 12,
  Q5 MR lower-limb angiography 8 -> 10, Q6 kept at 7. Printed Q4-Q6 are shown as 3-5.
Replaced by new MCQs (marked new): 1 (deterministic effects: only statement II is true and no option gives II alone),
4 (line-focus principle: options a and d can both be defended - the heel effect is a consequence of the anode angle),
26 (AP outlet projection of the shoulder: the printed angle/ centring could not be confirmed and textbooks differ).
Short answers: printed mark splits (2+3, 1+4) written as parts a) and b).
Similar topics already in the bank (kept, different questions): short answer 2 (TLD/ deterministic effects - 2024 short
answer 1 and Case II Q4), Case I Q1 CT brain and Q2 chest X-ray PA (2024 Case I Q1-Q2, but here with findings and image
quality criteria), Case I Q3 MRI stroke protocol (2024 short answer 2c lists the sequences only).
No figures in this paper (short answer 3 asks the candidate to draw a transducer).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Radiology): BCSE 2022, batch 1"
GROUP_TAG = "radio2022"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "radiology"
ADDS_TO_PAPER = True  # 2024 is the latest Radiology paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2022 Main Examination, Technical Paper III, Radiology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Radiology"

MCQ = r"""[
{
"n": 1,
"stem": "The characteristics of deterministic effect of radiation includes I. Linear dose response relationship II. They have a threshold III. Even small dose can cause deterministic effects",
"opts": [
"I and II only",
"I and III only",
"II and III only",
"I, II and III"
]
},
{
"n": 2,
"stem": "The quantity of the X-ray beam doubles",
"opts": [
"when mA is doubled.",
"when KVp is doubled.",
"is controlled solely by the target material.",
"is unaffected by the presence of characteristic X-rays."
]
},
{
"n": 3,
"stem": "In which of the following conditions does the X-ray attenuation increases?",
"opts": [
"Increase in the energy of the incident X-ray",
"Increase in the atomic number of materials",
"Low density of the absorbing material",
"The polychromatic nature of X-ray"
]
},
{
"n": 4,
"stem": "The line focus principle",
"opts": [
"initiates anode the heel effect.",
"does not apply to dual focus tube.",
"gives asymmetric effective focal spot.",
"optimizes the anode heat dissipation and focal spot size."
]
},
{
"n": 5,
"stem": "Which techniques given below is the best to reduce scatter radiation?",
"opts": [
"Usage of grids",
"Usage of low voltages",
"A short focus to skin distance",
"Using a compression paddle in mammography"
]
},
{
"n": 6,
"stem": "The radiation dose limit for a radiation worker within one year is:",
"opts": [
"10 mSV.",
"20 mSV.",
"30 mSV.",
"40 mSV."
]
},
{
"n": 7,
"stem": "Which of the following interaction enhances the natural tissue contrast on radiographic image?",
"opts": [
"Compton scattering",
"Coherent scattering",
"Photodisintegration",
"Photoelectric absorption"
]
},
{
"n": 8,
"stem": "The main source of occupational exposure is",
"opts": [
"patient.",
"collimator.",
"X-ray tube.",
"X-ray table."
]
},
{
"n": 9,
"stem": "Isotopes are atoms that",
"opts": [
"are radioactive.",
"have the same half-life.",
"have near identical electrical properties.",
"have same atomic number and different mass number."
]
},
{
"n": 10,
"stem": "The electromagnetic radiation with highest energy is",
"opts": [
"X-rays.",
"Gamma rays.",
"Radio waves.",
"Micro waves."
]
},
{
"n": 11,
"stem": "In which of the following tissue will ultrasound not pass through?",
"opts": [
"Water",
"Blood",
"Bone",
"Fat"
]
},
{
"n": 12,
"stem": "The frequency of the transducer effects:",
"opts": [
"Contrast",
"Brightness",
"Penetration",
"Magnification."
]
},
{
"n": 13,
"stem": "The CT number is",
"opts": [
"dependent on CT scanner slice.",
"highest for blood.",
"measured in mAs.",
"negative for fat."
]
},
{
"n": 14,
"stem": "Which of the following x-ray beam possesses the highest quality?",
"opts": [
"90 KV with 1.0 mm AL filter",
"90 KV with 1.5 mm AL filter",
"90 KV with 2.0 mm AL filter",
"90 KV with 2.5 mm AL filter"
]
},
{
"n": 15,
"stem": "Proton density is a Magnetic Resonance image contrast acquired by",
"opts": [
"Long TR, long TE",
"Short TR, long TE",
"Long TR, short TE",
"Short TR, short TE"
]
},
{
"n": 16,
"stem": "Ghosting due to involuntary motion of aorta in MRI can be removed by",
"opts": [
"larger FOV.",
"phase and frequency oversampling.",
"use an inversion recovery sequence.",
"swapping phase and frequency encode."
]
},
{
"n": 17,
"stem": "Patient dose for mammography is best measured as",
"opts": [
"mean glandular dose.",
"entrance dose rate.",
"half-value layer.",
"exit dose rate."
]
},
{
"n": 18,
"stem": "Which one of the following is the dimeric contrast media?",
"opts": [
"Iothalamate",
"Gadolinium",
"Iopamidol",
"Ioxaglate"
]
},
{
"n": 19,
"stem": "The emulsion layer of a film consists of",
"opts": [
"potassium bromide and gadolinium.",
"calcium tungstate and polyester.",
"gelatin and silver bromides.",
"polyester and phenidone."
]
},
{
"n": 20,
"stem": "The number of cycles per second is called_________________.",
"opts": [
"frequency",
"wavelength",
"wave period",
"wave repetition period"
]
},
{
"n": 21,
"stem": "The thickness of the lead apron is",
"opts": [
"0.5 mm.",
"1.0 mm.",
"1.5 mm.",
"2.0 mm."
]
},
{
"n": 22,
"stem": "The tube current used for fluoroscopic mode is",
"opts": [
"5mA.",
"50mA.",
"100mA.",
"200mA."
]
},
{
"n": 23,
"stem": "Inversion recovery pulse sequence in MRI begins with RF pulse of:",
"opts": [
"15 degrees",
"30 degrees",
"90 degrees",
"180 degrees"
]
},
{
"n": 24,
"stem": "An example of stochastic effect of ionizing radiation is",
"opts": [
"cataract formation.",
"skin erythema.",
"sterilization.",
"leukaemia."
]
},
{
"n": 25,
"stem": "The SI unit of radiation exposure to living tissue is__________.",
"opts": [
"rem",
"rad",
"sievert",
"roentgen"
]
},
{
"n": 26,
"stem": "In the antero-posterior outlet projection of the shoulder, the central-ray beam is centred to the palpable coracoid process of the scapula:",
"opts": [
"30 degrees laterally",
"30 degrees caudally",
"30 degrees medially",
"30 degrees cranially"
]
},
{
"n": 27,
"stem": "Hypothetically it is said that a small amount of radiation is good for health. This is known as",
"opts": [
"Protraction",
"Fractionation",
"Oxygen effect",
"Radiation hormesis"
]
},
{
"n": 28,
"stem": "A sudden feeling of warmth, usually intense over the neck, face and chest after administration of contrast media is called",
"opts": [
"Hot flushing",
"Warmth feeling",
"Mild hot reactions",
"Adverse hot reactions"
]
},
{
"n": 29,
"stem": "The foramen of Monroe connects the",
"opts": [
"lateral ventricle to the third ventricle.",
"fourth ventricle to the lateral ventricle.",
"third ventricle to the fourth ventricle.",
"right lateral ventricle to left lateral ventricle."
]
},
{
"n": 30,
"stem": "Road mapping is a technique used in",
"opts": [
"CT",
"MRI",
"DSA",
"Fluoroscopy"
]
}
]"""

KEY = {
    2: ("a", "Beam quantity (number of photons) is directly proportional to mAs: doubling mA doubles the quantity; doubling kVp roughly quadruples it."),
    3: ("b", "Attenuation increases with the atomic number (photoelectric absorption rises with about Z cubed) and density; it falls as photon energy rises."),
    5: ("a", "A grid absorbs scattered photons before they reach the image receptor; of the options it is the most effective way to reduce scatter (low kV alone raises dose, a short FSD increases dose)."),
    6: ("b", "The occupational effective dose limit is 20 mSv per year averaged over 5 years (with no more than 50 mSv in any single year)."),
    7: ("d", "Photoelectric absorption depends strongly on atomic number, so it gives the differential absorption between bone and soft tissue that makes contrast; Compton scatter reduces contrast."),
    8: ("a", "Staff are mainly exposed to radiation scattered from the patient."),
    9: ("d", "Isotopes have the same atomic number (protons) but a different mass number (neutrons)."),
    10: ("b", "On the electromagnetic spectrum gamma rays occupy the highest-energy (shortest wavelength) end; radio and microwaves have the lowest energy."),
    11: ("c", "Bone reflects and absorbs most of the ultrasound beam (acoustic shadow), so ultrasound hardly passes through it; water, blood and fat transmit it."),
    12: ("c", "Higher-frequency transducers give better resolution but less penetration; lower frequencies penetrate deeper."),
    13: ("d", "Fat has a negative CT number (about -100 HU); water is 0, blood about +40 HU and bone up to +1000 HU."),
    15: ("c", "Proton density weighting uses a long TR (to remove T1 effects) and a short TE (to remove T2 effects)."),
    16: ("d", "Swapping the phase- and frequency-encoding directions moves pulsation ghosts of the aorta away from the area of interest (flow saturation bands and gating also help)."),
    17: ("a", "Mammography dose is expressed as the mean glandular dose, because the glandular tissue is the tissue at risk."),
    18: ("d", "Ioxaglate is an ionic dimer; iothalamate is an ionic monomer, iopamidol a non-ionic monomer and gadolinium an MRI agent."),
    19: ("c", "The emulsion is silver halide (mainly silver bromide) crystals suspended in gelatin."),
    20: ("a", "Frequency is the number of cycles per second (hertz)."),
    21: ("a", "Lead aprons are usually 0.25-0.5 mm lead equivalent; 0.5 mm is standard for fluoroscopy and interventional work."),
    22: ("a", "Fluoroscopy uses a low tube current, about 0.5-5 mA, compared with hundreds of mA for radiography."),
    23: ("d", "An inversion recovery sequence starts with a 180-degree inverting pulse, followed after the inversion time by a 90-degree pulse."),
    24: ("d", "Cancer such as leukaemia is a stochastic effect; cataract, erythema and sterility are deterministic effects."),
    25: ("c", "The sievert is the SI unit of equivalent and effective dose to living tissue; rem, rad and roentgen are older non-SI units."),
    27: ("d", "Radiation hormesis is the hypothesis that low doses of radiation are beneficial."),
    28: ("a", "A transient feeling of warmth/ flushing over the face, neck and chest is a common, expected physiological effect of iodinated contrast."),
    29: ("a", "The interventricular foramen (of Monro) joins each lateral ventricle to the third ventricle."),
    30: ("c", "Road mapping is a DSA technique: a contrast-filled vessel image is used as a mask over live fluoroscopy to guide wires and catheters."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "Which statement about deterministic effects (tissue reactions) of radiation is correct?", ["They have a threshold dose, and their severity increases with dose", "Their probability increases with dose and they have no threshold", "Leukaemia is a typical example", "They appear only in the children of exposed people"], "a",
            "Deterministic effects (e.g. skin erythema, cataract) occur only above a threshold and get more severe as dose rises; options b, c and d describe stochastic effects."),
    new_mcq(2, T, "According to the line-focus principle, making the anode target angle smaller makes the effective focal spot", ["Smaller, while the actual focal spot area stays the same", "Larger", "Unchanged", "Disappear on the cathode side"], "a",
            "The effective focal spot = actual focal spot x sin(target angle): a smaller angle gives a smaller effective focal spot (sharper image) while heat is spread over the larger actual area (but the heel effect increases)."),
    new_mcq(3, T, "In the AP projection of the shoulder with the arm in external rotation, which structure is seen in profile on the lateral side of the humeral head?", ["Greater tubercle", "Lesser tubercle", "Coracoid process", "Acromion"], "a",
            "External rotation brings the greater tubercle into profile laterally; internal rotation shows the lesser tubercle in profile medially."),
    saq(1, T, """Knee radiography.
a) What are the different views for taking knee X-ray? (2 marks)
b) Describe the positioning and technical factors of Sunrise view. (3 marks)""",
        [("a) AP (or weight-bearing AP/ PA), lateral (mediolateral, knee flexed 20-30 degrees), medial and lateral obliques, intercondylar fossa (tunnel - Camp-Coventry/ Holmblad), tangential patella (sunrise/ skyline - Settegast, Merchant, Hughston), PA patella", 2),
         ("b) Positioning: patient prone (Settegast) with knee flexed about 90 degrees (or supine/ seated with knee flexed for Merchant/ inferosuperior method), receptor under the knee/ on thigh, foot supported, leg not rotated", 1.5),
         ("b) Technical factors: central ray angled about 15-20 degrees to the long axis of the lower leg, through the patellofemoral joint space; about 60-65 kV, low mAs, no grid, SID 100 cm, tight collimation, gonad shielding, marker; image shows patella tangentially and the patellofemoral joint space", 1.5)],
        """a) Routine and special views of the knee: AP (antero-posterior), with weight-bearing AP or PA views for joint space in arthritis; lateral (mediolateral, knee flexed about 20-30 degrees, central ray angled 5-7 degrees cephalad); medial (internal) and lateral (external) oblique views; intercondylar fossa ("tunnel") view - PA axial Camp-Coventry or Holmblad method; PA projection of the patella; and the tangential (axial) patella view - sunrise/ skyline view (Settegast, Hughston or Merchant method).
b) Sunrise (tangential patella) view, Settegast method: patient prone on the table with the image receptor under the knee; the knee is slowly flexed to at least 90 degrees (the patient may hold the foot with a strap), with the leg in a true position without rotation. The central ray is directed through the patellofemoral joint space, angled about 15-20 degrees from the long axis of the lower leg (cephalad). (Alternatives: patient supine or seated with the knee flexed about 40-45 degrees and the receptor resting on the shins or thighs, beam directed inferosuperiorly or with a 30-degree caudal angle - Merchant method - which avoids sharp knee flexion in injured patients.) Technical factors: about 60-65 kV and low mAs (about 4-8 mAs), tabletop (no grid) because the part is thin, SID 100 cm, tight collimation to the patella, gonad shielding and the side marker. The image should show the patella in profile with an open patellofemoral joint space and the femoral condyles - used for patellar fractures, subluxation and chondromalacia."""),
    saq(2, T, """Radiation dosimetry and effects.
a) What is thermoluminiscent dosimeter (TLD)? (1 mark)
b) Describe the deterministic effects of radiation. (4 marks)""",
        [("a) Personal dosimeter using a thermoluminescent crystal (e.g. LiF) that stores absorbed energy and gives off light in proportion to dose when heated in a reader; worn to measure occupational dose", 1),
         ("b) Definition: tissue reactions from killing of many cells; threshold dose; severity increases with dose; usually early (except cataract)", 2),
         ("b) Examples with approximate thresholds: skin erythema (about 2 Gy), epilation (about 3 Gy), desquamation/ necrosis at higher doses, cataract (about 0.5 Gy), sterility (temporary/ permanent), bone marrow depression and acute radiation syndrome, fetal malformation (about 100 mGy)", 2)],
        """a) A thermoluminescent dosimeter (TLD) is a small passive personal radiation monitor containing crystals of a thermoluminescent material such as lithium fluoride (LiF:Mg,Ti). The crystal stores part of the energy of the absorbed radiation in trapped electrons; when it is heated in a TLD reader it gives off light, and the amount of light is proportional to the dose received. Radiation workers wear it (usually on the chest, under the apron) to measure their occupational dose over a month or quarter.
b) Deterministic effects (tissue reactions) are caused by the killing or malfunction of a large number of cells in an organ or tissue. They have a threshold dose below which they do not occur; above the threshold their severity increases with dose. They usually appear early (hours to weeks), except cataract and some late tissue effects. Examples and approximate thresholds (acute doses): skin erythema at about 2 Gy, temporary hair loss (epilation) at about 3 Gy, dry and moist desquamation and skin necrosis at higher doses (e.g. after long fluoroscopic procedures); cataract of the eye lens (ICRP threshold about 0.5 Gy); temporary sterility in men at about 0.15 Gy and permanent sterility at several gray; depression of the bone marrow (fall in blood counts); acute radiation syndrome after whole-body doses above about 1 Gy (haematopoietic, gastrointestinal and central nervous system syndromes); and effects on the embryo or fetus such as malformations and mental retardation above about 100 mGy. Radiation protection aims to prevent deterministic effects completely by keeping doses below the thresholds."""),
    saq(3, T, """Ultrasound.
a) What is an ultrasound? (1 mark)
b) Draw a labelled diagram of a Transducer. (4 marks)""",
        [("a) Sound waves of frequency above 20 kHz (diagnostic 2-18 MHz) produced by a piezoelectric transducer; echoes from tissue interfaces form the image - no ionising radiation", 1),
         ("b) Labelled: piezoelectric crystal (PZT) element(s) with electrodes, backing (damping) block, matching layer(s), acoustic lens/ protective face, acoustic insulator, plastic housing/ case, coaxial cable/ electrical connections", 4)],
        """a) Ultrasound is sound with a frequency above the range of human hearing (above 20 kHz); diagnostic ultrasound uses about 2-18 MHz. A transducer converts electrical energy into ultrasound pulses (piezoelectric effect); the pulses travel into the body and are partly reflected at tissue interfaces, and the returning echoes are converted back into electrical signals to form a real-time image. It uses no ionising radiation.
b) Diagram of an ultrasound transducer (cross-section) - labels expected:
- Piezoelectric crystal (lead zirconate titanate, PZT) element(s), with thin electrodes (silver coating) on the front and back faces - produce and receive ultrasound.
- Backing (damping) block behind the crystal (e.g. epoxy with tungsten powder) - absorbs backward sound and shortens the pulse for better axial resolution.
- Matching layer(s) in front of the crystal (about a quarter-wavelength thick) - reduce the impedance mismatch between crystal and skin so more sound is transmitted.
- Acoustic lens/ protective face - focuses the beam and protects the crystal.
- Acoustic insulator (rubber/ cork) - isolates the crystal from the housing to stop vibration passing to the case.
- Plastic housing (case) and the coaxial cable/ electrical connections to the machine (and a plastic or metal shield)."""),
    saq(4, T, "Compare and contrast between the principle of Computed Tomography (CT) and Computed Radiography (CR).",
        [("Both use X-rays and produce digital images that can be processed, displayed and stored in PACS (DICOM)", 1),
         ("CT: rotating X-ray tube and detector array around the patient, thin fan/ cone beam, many transmission measurements (attenuation profiles), computer reconstruction (filtered back projection/ iterative) into cross-sectional slices of voxels in Hounsfield units, 3D/ MPR", 2),
         ("CR: conventional projection radiography; photostimulable phosphor (BaFBr:Eu) imaging plate in a cassette stores latent image; laser scanned in a reader, emitted light to photomultiplier, digitised; 2D superimposed image; plate erased and reused; dose much lower than CT but contrast resolution lower", 2)],
        """Similarities: both use X-rays as the source of information, both rely on differential attenuation of the beam by tissues, and both give digital images that can be post-processed (window, zoom, measure), sent and stored in PACS in DICOM format.
Computed Tomography (CT): an X-ray tube and an opposite array of detectors rotate around the patient, who moves through the gantry. A thin fan (or cone) beam passes through the body from many angles, and the detectors measure the transmitted intensity, giving many attenuation profiles (projections). A computer reconstructs these data (filtered back projection or iterative reconstruction) into cross-sectional slices made of voxels, each given a CT number in Hounsfield units (water 0, air -1000, bone up to +1000). There is no superimposition of structures, contrast resolution is high, and multiplanar and 3D reconstructions are possible; the patient dose is relatively high.
Computed Radiography (CR): a form of conventional projection radiography in which the film-screen cassette is replaced by a cassette containing a photostimulable phosphor imaging plate (e.g. barium fluorohalide doped with europium). The X-rays passing through the patient excite electrons that are trapped in the phosphor, storing a latent image. In the CR reader a laser beam scans the plate, releasing the stored energy as light (photostimulated luminescence), which a photomultiplier tube converts to an electrical signal that is digitised into the image. The plate is then erased with bright light and reused. CR gives a two-dimensional projection image with superimposed structures, uses existing X-ray equipment and a much lower dose than CT, but has lower contrast resolution than CT and needs cassette handling."""),
]
C1 = """CASE I
A 55-years-old lady with a known case of hypertension was airlifted from Eastern Regional Referral Hospital after sudden onset of altered mental status, slurring of speech and sudden left sided weakness of the body. The ultrasound Doppler has confirmed that there is deep vein thrombosis (DVT). The emergency department has send the patient to your department for imaging in a trolley. She also complained of chest pain and shortness of breath. There is a history of loss of consciousness and fall from standing. In this case scenario, answer the following questions."""
C2 = """CASE II
A 25-year-old male was admitted through the surgical OPD with jaundice, upper abdominal pain and lump in the right upper abdomen. The patient also has complained of chronic right flank pain. The preliminary examinations showed raised liver enzyme and deranged RFT. The surgeon on duty has asked for some radiological imaging at your department. In this context, please answer the following questions."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("radio2022", 1, T, C1, items=[
    it("1. (i) What is your provisional diagnosis? (2 marks) (ii) Describe the CT brain protocol and possible CT brain findings in this patient. (10 marks)", 12,
       [("(i) Acute stroke (right cerebral hemisphere, right MCA territory - ischaemic or hypertensive haemorrhage) with suspected pulmonary embolism from DVT; possible head injury from the fall (paradoxical embolism through a PFO possible)", 2),
        ("(ii) Protocol: urgent non-contrast CT brain (code stroke), supine head first, immobilise, remove metal, scout, skull base to vertex, OML/ gantry tilt to spare lenses, ~120 kV, thin slices with 5 mm reconstructions, brain/ bone/ stroke windows, MPR; CT angiography (+/- perfusion) if thrombolysis/ thrombectomy candidate; send to PACS, inform radiologist", 5),
        ("(ii) Findings: hypertensive bleed - hyperdense haematoma (basal ganglia/ thalamus) with oedema, mass effect, midline shift, intraventricular extension; ischaemic infarct - hyperdense MCA sign, loss of grey-white differentiation, insular ribbon sign, obscured lentiform nucleus, sulcal effacement, later hypodensity (ASPECTS); traumatic - subdural/ extradural haematoma, contusion, SAH, skull fracture", 5)],
       """(i) Provisional diagnosis: acute stroke involving the right cerebral hemisphere (left-sided weakness, slurred speech, altered sensorium) in a hypertensive woman - either an ischaemic stroke (right middle cerebral artery territory) or a hypertensive intracerebral haemorrhage - together with suspected pulmonary embolism (chest pain and shortness of breath with confirmed DVT). With DVT, a paradoxical embolism through a patent foramen ovale is a possible cause of the stroke. The loss of consciousness and fall also raise the possibility of a head injury.
(ii) CT brain protocol (code stroke): the patient is taken to CT immediately. Check identity and request, remove metal objects from the head, transfer carefully from the trolley (she is unconscious-prone and may have injuries) with monitoring and oxygen. Supine, head first, head in the head holder and immobilised, median sagittal plane centred. Lateral scout; plan from the foramen magnum to the vertex, parallel to the orbitomeatal line (gantry tilt) to spare the eye lenses. Non-contrast CT first: about 120 kV with dose modulation, thin acquisition (0.6-1.25 mm) reconstructed as 5 mm axial slices, with sagittal and coronal reformats, in brain (W 80, L 40), narrow stroke window and bone window. If no haemorrhage and the patient is within the treatment window, CT angiography from the aortic arch to the vertex (bolus tracking, 50-70 mL contrast at 4-5 mL/s) and CT perfusion where available, to find a large vessel occlusion for thrombectomy - checking renal function and contrast history. Send images to PACS at once and inform the radiologist and stroke team.
Possible findings: (1) Hypertensive intracerebral haemorrhage - a hyperdense (about 50-80 HU) haematoma, typically in the right basal ganglia/ putamen or thalamus, with surrounding hypodense oedema, mass effect, compression of the ventricles, midline shift to the left, and possible intraventricular extension or hydrocephalus. (2) Acute ischaemic infarct - may be normal in the first hours; early signs are the hyperdense right MCA sign, loss of grey-white matter differentiation, insular ribbon sign, obscured lentiform nucleus, and sulcal effacement; later a wedge-shaped hypodense area in the MCA territory (scored by ASPECTS); haemorrhagic transformation may occur. (3) From the fall - subdural or extradural haematoma, contusions, traumatic subarachnoid haemorrhage, scalp haematoma or skull fracture (bone window). Old infarcts and small-vessel ischaemic changes from long-standing hypertension may also be seen."""),
    it("2. (i) Describe in detail how you will take the chest X-ray PA (5 marks) (ii) and how you will assure the chest X-ray image is up to the standard quality. (4 marks)", 9,
       [("(i) Preparation: identity/ request, explain, remove metal, gown, pregnancy check; trolley patient with stroke - erect PA if able, otherwise AP sitting/ supine (mobile/ trolley) and mark the projection; staff help, monitoring", 2),
        ("(i) Technique: erect, chest against detector, chin raised, hands on hips, shoulders rolled forward, MSP centred, CR horizontal at T7 (inferior angle of scapula), 180 cm SID, collimate apices to costophrenic angles, ~110-125 kV short time with grid/ AEC, full inspiration (second breath), side marker", 3),
        ("(ii) Quality criteria: correct ID/ marker; whole lungs from apices to costophrenic angles; no rotation (medial clavicle ends equidistant from spinous processes); scapulae outside lung fields; adequate inspiration (10 posterior/ 6 anterior ribs above diaphragm); correct exposure (vertebrae faintly through heart, lung markings to periphery); no motion, artefacts; collimation borders; exposure index within range; repeat if needed", 4)],
       """(i) Taking the chest X-ray PA: check the request and identify the patient; explain the procedure (she may not understand because of altered sensorium, so involve the nurse or relative); remove jewellery, clips and clothing with metal and give a gown; confirm pregnancy status. Because she came on a trolley with a stroke and possible PE, assess whether she can sit or stand safely - if not, do an AP erect/ sitting or supine view on the trolley and label it AP. For a true PA erect view: the patient stands facing the detector with the anterior chest against it, chin raised and resting on top of the detector, feet apart for stability; backs of the hands on the hips and elbows and shoulders rolled forward to move the scapulae out of the lung fields; shoulders depressed; median sagittal plane perpendicular to and centred on the detector, no rotation. Horizontal central ray at the level of T7 (inferior angles of the scapulae); source-image distance 180 cm (72 inches) to reduce magnification of the heart; collimate to include the apices, both lateral rib margins and the costophrenic angles; high kV (about 110-125 kV) with a grid or AEC and a short exposure time; expose on full arrested inspiration (second deep breath); apply the right/ left marker. Keep her monitored and do not leave her unattended.
(ii) Assuring standard quality - check the image before the patient leaves: correct patient identification, date, side marker and projection; whole of both lungs included from the apices to the costophrenic angles and lateral rib margins; no rotation - the medial ends of the clavicles are equidistant from the spinous processes; scapulae projected outside the lung fields; adequate inspiration - about 10 posterior ribs (6 anterior) visible above the right hemidiaphragm; correct exposure - thoracic vertebrae faintly visible through the heart, lung markings visible to the periphery, and the exposure index within the recommended range; sharp image without motion blur; no artefacts (jewellery, clothing); suitable collimation borders. If the image fails these criteria, correct the cause and repeat once, then send to PACS and record the exposure."""),
    it("3. Describe the MRI stroke protocol at your center.", 12,
       [("Safety and preparation: urgent MRI safety screening (pacemaker, clips, implants - ask relatives, check for metal from fall), remove metal, MR-safe trolley/ monitoring and oxygen, immobilise, ear protection, sedation only if needed, renal function if contrast", 3),
        ("Positioning: supine, head first, head coil, centre at nasion, localiser", 1),
        ("Sequences: DWI (b0/ b1000) with ADC map - acute infarct within minutes; FLAIR (DWI-FLAIR mismatch < 4.5 h, SAH); GRE T2*/ SWI - haemorrhage, microbleeds, clot (susceptibility vessel sign); T2 axial; T1 if needed", 5),
        ("Vascular/ perfusion: 3D TOF MRA circle of Willis (+/- contrast-enhanced MRA neck), DSC perfusion for penumbra (mismatch); short protocol ~10-15 min; images to PACS, inform stroke team", 3)],
       """Preparation and safety: because this is an emergency, MRI safety screening is done quickly but carefully with the patient (if able) and relatives - pacemaker or other implants, aneurysm clips, cochlear implants, metal fragments, previous surgery; after a fall check for metallic objects. Remove all metal, change to a gown, transfer to an MR-conditional trolley, and use MR-conditional monitoring, oxygen and infusion pumps; the patient is unstable, so a doctor/ nurse accompanies her. Give ear protection, immobilise the head with pads, and check renal function if gadolinium is planned.
Positioning: supine, head first, in the head coil (or head-neck coil for MRA of the neck), centred at the nasion; three-plane localiser.
Typical short stroke protocol (about 10-20 minutes):
1. Diffusion-weighted imaging (DWI, b = 0 and 1000) with the ADC map - the key sequence: acute infarcts show restricted diffusion (bright on DWI, dark on ADC) within minutes.
2. FLAIR (axial) - shows established infarcts and subarachnoid blood; a DWI-positive, FLAIR-negative lesion (DWI-FLAIR mismatch) suggests onset within about 4.5 hours, useful when the onset time is unknown.
3. Gradient echo T2* or susceptibility-weighted imaging (SWI) - detects haemorrhage and microbleeds (to exclude bleeding before thrombolysis) and the thrombus in the vessel (susceptibility vessel sign).
4. T2-weighted axial (and T1 if needed) - anatomy, oedema, older lesions, stroke mimics.
5. Time-of-flight 3D MR angiography of the circle of Willis (with contrast-enhanced MRA of the neck vessels) - to show vessel occlusion or stenosis.
6. Perfusion imaging (dynamic susceptibility contrast with gadolinium, or arterial spin labelling) where available - the diffusion-perfusion mismatch shows the salvageable penumbra for thrombectomy decisions.
Process the ADC maps, MRA MIPs and perfusion maps, send to PACS immediately and inform the radiologist and stroke team. At centres with limited time or a less stable patient, an abbreviated protocol of DWI/ADC, FLAIR and GRE/ SWI (with TOF MRA) is used."""),
    it("4. Give an account of MR protocol for lower limb angiography.", 10,
       [("Indication/ preparation: DVT/ peripheral arterial disease; MRI safety screening, eGFR (gadolinium - NSF risk), IV cannula, consent, remove metal, explain breath/ still, ear protection", 2),
        ("Positioning: supine feet first, peripheral angiography/ body array coils over abdomen-pelvis-legs, legs immobilised, table moving (multi-station)", 2),
        ("Technique: contrast-enhanced 3D MRA (bolus chase, multi-station: aorto-iliac, thigh, calf - or time-resolved TRICKS/ TWIST for calves), gadolinium ~0.1-0.2 mmol/kg at 1-2 mL/s with saline flush, test bolus/ fluoroscopic triggering; pre-contrast mask and subtraction; venous phase/ MR venography for DVT", 4),
        ("Non-contrast options: TOF, ECG-gated fresh-blood imaging/ QISS; post-processing - subtraction, MIP, MPR, 3D; check and send to PACS", 2)],
       """MR angiography of the lower limbs (peripheral MRA) is used for peripheral arterial disease, and MR venography can show deep vein thrombosis.
Preparation: request and identity checks; full MRI safety screening; check renal function (eGFR) because of the risk of nephrogenic systemic fibrosis with gadolinium, and any previous contrast reaction; consent; remove all metal and give a gown; insert an IV cannula (antecubital, 20-22G) connected to the MR injector; explain that she must keep still; ear protection.
Positioning: supine, feet first, legs straight and slightly apart and immobilised with pads/ straps; dedicated peripheral angiography coil or several body array coils covering the abdomen, pelvis, thighs and calves; the table moves between stations (multi-station/ bolus chase).
Technique (contrast-enhanced MRA): localisers for each station (aorto-iliac, thighs, calves). A pre-contrast 3D T1 gradient echo (mask) is acquired at each station. Gadolinium (about 0.1-0.2 mmol/kg) is injected at about 1-2 mL/s followed by a 20-30 mL saline flush; the arrival time is found with a test bolus or real-time fluoroscopic triggering. The 3D acquisitions are then taken station by station, moving the table to follow the bolus down the legs (bolus chase). Often a time-resolved MRA (TRICKS/ TWIST) is done first for the calves to avoid venous contamination. Delayed (venous phase) images or MR venography show the deep veins and DVT.
Non-contrast alternatives (renal impairment): 2D time-of-flight, ECG-gated fresh-blood imaging or quiescent-interval single-shot (QISS) MRA; for veins, TOF venography.
Post-processing: subtract the mask from the contrast images, produce MIP images rotated in several planes, MPR and 3D volume rendering; check coverage and image quality, send to PACS, and observe the patient for contrast reactions."""),
    it("5. Compare and contrast between CT & MRI brain of patient with acute intracranial bleed.", 7,
       [("CT: first-line in emergency - fast, widely available, few contraindications, easy monitoring; acute blood hyperdense (50-80 HU) - very sensitive for acute haemorrhage/ SAH; shows mass effect, fractures; uses radiation, less sensitive for small/ posterior fossa lesions and age of bleed", 3.5),
        ("MRI: longer, safety screening, monitoring difficult; GRE/ SWI very sensitive (blooming) incl. microbleeds; appearance changes with age of blood (T1/T2 - hyperacute oxyhaemoglobin, acute deoxyhaemoglobin T2 dark, subacute methaemoglobin T1 bright, chronic haemosiderin rim); FLAIR for SAH; shows underlying cause (tumour, AVM, cavernoma, venous thrombosis) and associated infarct; no radiation", 3.5)],
       """Similarities: both can show an acute intracranial bleed, its site, size and mass effect, and both can be combined with angiography (CTA/ MRA) to look for a cause.
CT brain: the first-line test in the emergency - quick (seconds), widely available, few contraindications and easy to monitor an unstable patient. Acute blood appears hyperdense (about 50-80 HU) and becomes iso- then hypodense over 1-3 weeks. It is highly sensitive for acute parenchymal, subdural, extradural and subarachnoid haemorrhage, shows midline shift, hydrocephalus and skull fractures, and guides surgery and thrombolysis decisions. Disadvantages: ionising radiation; less sensitive for small bleeds, microbleeds, posterior fossa lesions and for the underlying cause; poor at dating older blood.
MRI brain: takes longer, needs safety screening, and monitoring of an unstable patient is difficult, so it is not first-line in the acute emergency. It has no radiation. Gradient echo T2* and SWI are extremely sensitive to blood (blooming), including microbleeds; FLAIR shows subarachnoid blood. The signal of blood changes with its age (hyperacute oxyhaemoglobin - T1 iso, T2 bright; acute deoxyhaemoglobin - T2 dark; early subacute intracellular methaemoglobin - T1 bright, T2 dark; late subacute extracellular methaemoglobin - T1 and T2 bright; chronic haemosiderin - dark rim), so MRI can date the bleed. MRI is better for finding an underlying cause (tumour, AVM, cavernoma, amyloid angiopathy, venous sinus thrombosis) and for associated infarction (DWI)."""),
])
Q += case("radio2022", 2, T, C2, items=[
    it("1. Describe in detail the process of preparation for (i) standard ultrasonography of the hepato-biliary system (HBS) (3 marks) and (ii) for CT abdomen. (4 marks)", 7,
       [("(i) USG HBS: fasting 6-8 hours (gallbladder distended, less bowel gas), water allowed/ no fatty food, explain, consent, supine (and left lateral/ oblique), gel, clinical details/ previous reports", 3),
        ("(ii) CT abdomen: request and justification, fasting 4-6 h, renal function (deranged RFT - discuss with radiologist: hydration, reduced dose or non-contrast/ alternative), allergy and asthma history, metformin, consent, IV cannula 18-20G, oral contrast (water/ dilute iodine ~1 L over 1 h), remove metal, gown, explain breath-hold, emergency drugs ready", 4)],
       """(i) Ultrasonography of the hepato-biliary system: the patient fasts for 6-8 hours (overnight for morning scans) so that the gallbladder is distended and bowel gas is reduced; sips of plain water are allowed, but no food, fatty meals, milk, chewing gum or smoking. Check the request and clinical details (jaundice, RUQ lump, raised liver enzymes) and previous reports; explain the procedure (painless, no radiation) and take verbal consent; expose the abdomen and give a gown; position supine, then left lateral decubitus or oblique as needed; warm gel; ask for deep inspiration to bring the liver and gallbladder below the ribs.
(ii) CT abdomen: confirm the request is justified and discuss the protocol with the radiologist. Fast for about 4-6 hours (clear fluids allowed). Because the RFT is deranged, check serum creatinine/ eGFR and discuss with the radiologist - consider a non-contrast scan, a reduced contrast dose, an alternative (ultrasound/ MRI), and ensure IV hydration before and after contrast. Ask about previous contrast reactions, allergies, asthma, diabetes and metformin; keep emergency drugs and resuscitation equipment ready. Take written informed consent. Give oral contrast if requested (about 1 litre of water or dilute iodinated contrast over 45-60 minutes) to outline the bowel. Insert an 18-20G cannula in the antecubital vein. Remove metal objects and change into a gown; explain breath-hold instructions; position supine with arms above the head."""),
    it("2. Discuss the Tri-phasic MDCT protocol of the liver.", 10,
       [("Purpose: characterise focal liver lesions (HCC, haemangioma, metastases), using different enhancement phases; liver gets ~75% portal/ 25% arterial blood", 2),
        ("Preparation and contrast: fasting, renal function, IV 18G, water as oral contrast, 1.5-2 mL/kg (about 100-120 mL) 300-370 mgI/mL at 4-5 mL/s, saline flush, bolus tracking on aorta (~150 HU)", 3),
        ("Phases: non-contrast (calcification, fat, haemorrhage, baseline); late arterial ~35-40 s (hypervascular lesions - HCC, FNH, adenoma, hypervascular mets); portal venous ~65-70 s (most metastases, hypovascular lesions, veins); (delayed/ equilibrium 3-5 min - washout, cholangiocarcinoma, haemangioma fill-in)", 4),
        ("Scan parameters: supine, arms up, diaphragm to iliac crest/ whole abdomen in portal phase, thin slices (0.6-1.25 mm), 120 kV with dose modulation, breath-hold, reconstruct 3-5 mm axial, MPR; send to PACS", 1)],
       """Triphasic (multiphase) MDCT of the liver uses the liver's dual blood supply (about 75% from the portal vein and 25% from the hepatic artery) and the different enhancement of lesions in each phase to detect and characterise focal liver lesions - e.g. hepatocellular carcinoma, haemangioma, focal nodular hyperplasia, adenoma and metastases - and to plan surgery.
Preparation: fasting 4-6 hours, renal function and contrast-allergy checks (here the RFT is deranged - discuss with the radiologist and hydrate), consent, 18G antecubital cannula, water as neutral oral contrast.
Contrast: non-ionic iodinated contrast about 1.5-2 mL/kg (about 100-120 mL of 300-370 mgI/mL) by pressure injector at 4-5 mL/s, followed by a 30-40 mL saline flush. Timing by bolus tracking with the region of interest in the abdominal aorta (trigger at about 150 HU) or a fixed delay.
Phases:
1. Non-contrast (plain) phase - baseline density, calcification, fat, haemorrhage, and the enhancement measurement later.
2. Late hepatic arterial phase - about 35-40 seconds after the start of injection (about 15-20 s after the trigger): hypervascular lesions (HCC, FNH, adenoma, hypervascular metastases such as neuroendocrine/ renal) enhance brightly; arterial anatomy for surgery.
3. Portal venous phase - about 65-70 seconds: maximum enhancement of normal liver, so hypovascular lesions (most metastases, e.g. colorectal) are best seen; portal and hepatic veins (thrombosis, tumour invasion); the whole abdomen and pelvis is usually scanned in this phase.
(A delayed/ equilibrium phase at about 3-5 minutes is often added: washout of HCC with a capsule, progressive fill-in of haemangioma, delayed enhancement of cholangiocarcinoma.)
Scan parameters: supine, arms above the head, from the dome of the diaphragm to the lower edge of the liver (whole abdomen in the portal phase), single breath-hold, about 120 kV (or lower kV for better iodine contrast) with dose modulation, thin collimation (0.6-1.25 mm), reconstructed as 3-5 mm axial slices with coronal and sagittal MPR. Check images, send to PACS and observe the patient for contrast reactions."""),
    it("3. Write about Magnetic resonance cholangiopancreaticography (MRCP).", 10,
       [("Definition/ principle: non-invasive MRI of biliary and pancreatic ducts using heavily T2-weighted sequences - static fluid (bile, pancreatic juice) bright, surrounding tissue dark; no contrast, no radiation", 2),
        ("Indications/ contraindications: obstructive jaundice, choledocholithiasis, strictures, tumours (cholangiocarcinoma, pancreatic head), choledochal cyst, anatomical variants, pancreatitis, before/ instead of ERCP; MRI contraindications, claustrophobia", 2),
        ("Preparation: fasting 4-6 h (gallbladder distended, less bowel/ gastric fluid), negative oral contrast (pineapple juice/ ferumoxsil) optional, safety screening, breath-hold training, (secretin optional)", 2),
        ("Technique: supine, torso coil, respiratory triggering/ breath-hold; axial/ coronal T2 HASTE/ SSFSE, thick-slab 2D radial MRCP, 3D respiratory-triggered heavily T2 FSE (thin slices), plus T1 in/ out phase, (contrast-enhanced T1 for masses); MIP and MPR post-processing", 3),
        ("Advantages and limitations: non-invasive, no radiation/ contrast, no complications; diagnostic only (no stone removal/ stenting), lower spatial resolution, artefacts (motion, flow voids, pseudo-stricture)", 1)],
       """Magnetic resonance cholangiopancreatography (MRCP) is a non-invasive MRI technique that shows the biliary tree, gallbladder and pancreatic duct. It uses heavily T2-weighted sequences (very long TE) in which static or slowly moving fluid such as bile and pancreatic juice is very bright, while solid tissues and flowing blood are dark; no contrast medium and no ionising radiation are needed.
Indications: obstructive jaundice (as in this patient), suspected choledocholithiasis, biliary strictures and tumours (cholangiocarcinoma, pancreatic head carcinoma), choledochal cyst and congenital anomalies, chronic pancreatitis and pancreas divisum, post-operative biliary complications, and to select patients for ERCP or when ERCP fails. Contraindications: those for MRI (pacemakers, some implants, metallic foreign bodies) and severe claustrophobia.
Preparation: fast for 4-6 hours to distend the gallbladder and reduce fluid in the stomach and duodenum and bowel peristalsis; a negative oral contrast (e.g. pineapple juice or a ferumoxsil agent) may be given to suppress the bright signal of fluid in the stomach and duodenum; MRI safety screening and removal of metal; explain and practise breath-holding; secretin can be used to assess pancreatic duct function.
Technique: supine, feet or head first, with a phased-array torso coil, respiratory triggering (navigator or bellows) or breath-hold. Sequences: localisers; axial and coronal T2-weighted single-shot fast spin echo (HASTE/ SSFSE) for anatomy; thick-slab 2D MRCP images acquired radially around the common bile duct; 3D respiratory-triggered heavily T2-weighted FSE with thin slices covering the ducts; T1-weighted in-phase/ out-of-phase images; with gadolinium-enhanced T1 imaging (or hepatobiliary agents) when a mass is suspected.
Post-processing: maximum intensity projection (MIP) and multiplanar reconstruction of the 3D data, viewed with the source images (small stones can be hidden on MIPs).
Advantages: non-invasive, safe, no radiation or iodinated contrast (useful with deranged renal function), no risk of pancreatitis or perforation as with ERCP, and shows ducts above and below an obstruction. Limitations: purely diagnostic (no stone removal, stenting or biopsy), lower spatial resolution than ERCP for small stones and fine ducts, and artefacts from motion, flow voids, surgical clips and duodenal fluid."""),
    it("4. (i) List at least 8 contrast radiography of GI system. (4 marks) (ii) Describe how you will perform T-tube cholangiogram. (6 marks)", 10,
       [("(i) Any 8 (0.5 each): barium swallow, barium meal, barium follow-through, small bowel enema (enteroclysis), barium enema (single/ double contrast), water-soluble contrast swallow/ enema (leak), sialography, defecating proctography, T-tube cholangiogram, ERCP, PTC, operative cholangiogram, fistulogram/ sinogram, loopogram, herniography", 4),
        ("(ii) Indication/ preparation: post-cholecystectomy/ CBD exploration (7-10 days), residual stones, leak, patency before T-tube removal; explain, consent, contrast allergy, no special prep; aseptic technique; clamp tube, remove air bubbles", 2),
        ("(ii) Procedure: supine (slight RPO), control film; water-soluble iodinated contrast (diluted ~150-200 mgI/mL, about 20-30 mL) injected slowly through T-tube under fluoroscopy, avoid air bubbles (mimic stones); images AP and obliques, filling of intrahepatic ducts and CBD, flow into duodenum; delayed film; drain, reconnect, observe for pain/ fever/ cholangitis", 4)],
       """(i) Contrast radiographic examinations of the gastrointestinal (and hepatobiliary) system: (1) barium swallow; (2) barium meal; (3) barium meal follow-through; (4) small bowel enema (enteroclysis); (5) barium enema - single or double contrast; (6) water-soluble contrast swallow or enema (suspected perforation or leak); (7) sialography; (8) defecating proctography; (9) T-tube cholangiogram; (10) ERCP; (11) percutaneous transhepatic cholangiography; (12) operative cholangiography; (13) loopogram/ stoma study; (14) fistulogram/ sinogram; (15) herniography.
(ii) T-tube cholangiogram: done about 7-10 days after cholecystectomy with exploration of the common bile duct, to check for retained stones, leaks or strictures and that bile flows freely into the duodenum before the T-tube is removed. Preparation: check the request and identity; explain and take consent; ask about allergy to iodinated contrast; no fasting is usually needed; prepare a sterile tray, water-soluble iodinated contrast (diluted to about 150-200 mgI/mL so small stones are not hidden), saline, syringes and gloves. Procedure: patient supine on the fluoroscopy table, slightly rotated with the right side raised (RPO) so the CBD is clear of the spine; take a control (scout) image of the right upper quadrant. Under aseptic technique clean the T-tube, clamp it and connect a syringe; fill the system with saline/ contrast and remove all air bubbles, which can mimic stones. Inject about 20-30 mL contrast slowly under fluoroscopy (fast injection causes pain and spasm, and can cause cholangitis). Take images as the intrahepatic ducts, common hepatic duct and CBD fill and as contrast flows into the duodenum - AP and oblique views, and with head-down tilt if needed to fill the upper ducts. Look for filling defects (stones), leakage, strictures and free flow. A delayed image shows drainage. Afterwards unclamp the tube and leave it on free drainage, and observe the patient for pain, fever or rigors (cholangitis)."""),
    it("5. Give an account of CT urography.", 7,
       [("Definition/ indications: CT of kidneys, ureters and bladder with excretory phase - haematuria, urolithiasis, urothelial tumour, obstruction, congenital anomalies, trauma; flank pain in this patient", 1.5),
        ("Preparation: renal function (deranged RFT - discuss/ hydrate/ alternative), allergy, metformin, hydration ~500-1000 mL water before, full bladder, IV cannula, consent", 1.5),
        ("Phases: non-contrast (stones, baseline), nephrographic ~90-100 s (renal masses), excretory/ urographic 8-15 min (collecting systems, ureters, bladder); split-bolus technique to reduce dose; furosemide/ saline to distend; prone if needed", 3),
        ("Post-processing: thin slices, MPR, MIP, 3D volume rendering; dose considerations", 1)],
       """CT urography (CTU) is a multiphase CT examination of the kidneys, ureters and bladder that includes an excretory (urographic) phase in which the collecting systems are filled with contrast. It has largely replaced the intravenous urogram.
Indications: haematuria (especially to exclude urothelial carcinoma), urolithiasis, unexplained flank pain (as in this patient), hydronephrosis/ obstruction, congenital anomalies, trauma and post-operative assessment.
Preparation: check renal function (here the RFT is deranged - discuss with the radiologist; hydrate, reduce dose, or use non-contrast CT, ultrasound or MR urography), contrast allergy and metformin; consent; IV cannula; good oral hydration (about 500-1000 mL of water 30-60 minutes before) and a comfortably full bladder.
Technique (patient supine, arms up, scanning from above the kidneys to the pubic symphysis):
1. Non-contrast phase - urinary calculi, baseline density of masses.
2. Nephrographic phase - about 90-100 seconds after IV contrast (about 100 mL): renal masses and parenchyma (a corticomedullary phase at 30-40 s is sometimes added).
3. Excretory (urographic) phase - about 8-15 minutes after injection: contrast fills the pelvicalyceal systems, ureters and bladder to show filling defects, strictures and obstruction. A split-bolus technique (part of the contrast early, the rest later, scanning once to give combined nephrographic-excretory images) reduces the radiation dose. IV saline or low-dose furosemide helps distend the ureters; prone or delayed scans help fill segments that are not opacified.
Post-processing: thin slices (about 1 mm) with coronal MPR, MIP and 3D volume-rendered images of the urinary tract. Because the dose is high, low-dose protocols are used, especially in young patients such as this 25-year-old."""),
    it("6. Write short note on calcium scoring in coronary angiogram.", 6,
       [("Definition/ purpose: quantifies coronary artery calcium on non-contrast ECG-gated CT (usually before CT coronary angiography) as marker of atherosclerotic burden and future cardiac risk; asymptomatic intermediate-risk patients", 2),
        ("Technique: non-contrast, prospective ECG-gated (~70-75% R-R), 120 kV, 3 mm slices, carina to cardiac apex, breath-hold, low dose (~1 mSv), heart rate control", 2),
        ("Agatston score: area of lesions >= 130 HU x density weighting factor (1-4) summed; 0 = no calcium, 1-10 minimal, 11-100 mild, 101-400 moderate, > 400 severe/ high risk; also volume and mass scores; percentiles by age/ sex; limitation - does not show non-calcified plaque/ stenosis", 2)],
       """Coronary artery calcium (CAC) scoring measures the amount of calcium in the walls of the coronary arteries, a marker of the total atherosclerotic plaque burden and a strong predictor of future coronary events. It is done on a non-contrast, ECG-gated CT scan, usually as the first part of a CT coronary angiography examination or as a stand-alone test in asymptomatic people at intermediate cardiovascular risk.
Technique: patient supine, arms above the head, ECG electrodes attached; heart rate controlled if needed; non-contrast prospective ECG-triggered acquisition at about 70-75% of the R-R interval (diastole), 120 kV, 3 mm slices, from the carina to the cardiac apex, in one breath-hold; the dose is low (about 1 mSv).
Scoring: software identifies calcified lesions of 130 HU or more in each coronary artery. The Agatston score = area of each lesion x a density weighting factor (1 for 130-199 HU, 2 for 200-299, 3 for 300-399, 4 for 400 HU or more), added for all lesions and arteries. Interpretation: 0 = no detectable calcium (very low risk); 1-10 minimal; 11-100 mild; 101-400 moderate; above 400 extensive calcification (high risk). Volume and mass scores and age- and sex-specific percentiles (e.g. MESA) are also reported.
Uses and limitations: guides decisions on preventive treatment (statins, aspirin) and further tests; however it does not show non-calcified (soft) plaque or the degree of stenosis, which need contrast-enhanced CT coronary angiography, and heavy calcium causes blooming artefacts on the angiogram."""),
])
PATTERN = STANDARD
