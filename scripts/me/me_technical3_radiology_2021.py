"""ME Technical Paper III (Subject Specialisation Paper), Radiology, BCSE 2021 - real paper (PDF sent by the founder,
30 Nov 2026; RCSC title "Subject Specialisation Paper for Radiodiagnosis"). Standard pattern, the same as the 2024
Radiology paper (the latest): 30 MCQs, 4 short answers x 5, Case I or II x 50. The 2021 paper already has this layout.
Repeats (already in the bank; recorded as 2021 appearances, not loaded again, MCQs not padded):
- MCQs 1 (X-ray attenuation = 2022 MCQ 3), 8 (annual dose limit for workers = 2022 MCQ 6), 9 (highest-energy
  electromagnetic radiation = 2022 MCQ 10), 10 (isotopes = 2022 MCQ 9, 2022 corrected option d), 11 (stochastic effect
  = 2022 MCQ 24), 13 (transducer frequency = 2022 MCQ 12), 16 (CT number = 2022 MCQ 13), 24 (mammography dose = 2022
  MCQ 17), 27 (dimeric contrast = 2022 MCQ 18). 21 MCQs loaded (16 real + 5 new).
- Case I Q4 (CT urogram = 2022 Case II Q5 "Give an account of CT urography"). Case I re-marked so it still totals 50:
  Q1 CT head 5 -> 6, Q2 MRI ages of bleed 10 -> 12, Q3 rotator cuff 5+5 -> 6+6, Q5 MDCT focal liver lesions 8 -> 10,
  Q6 osteonecrosis/ AVN kept at 5+5. Printed Q5-Q6 are shown as 4-5.
- Case II Q1 (possible CT brain findings in sudden confusion/ slurred speech = 2022 Case I Q1(ii), same stroke
  presentation), Q2 (MRI stroke protocol = 2022 Case I Q3) and the first half of Q3 (calcium scoring = 2022 Case II Q6).
  Case II keeps DSA (from Q3), Q4 epilepsy, Q5 Seldinger and Q6 functional MRI, re-marked to total 50: DSA 5 -> 12,
  epilepsy 5+5 -> 7+7, Seldinger 8 -> 12, functional MRI 5 -> 12 (deeper key points). Shown as Q1-Q4.
Replaced by new MCQs (marked new): 3 (line-focus principle: b and d can both be defended, as in 2022), 5 (photoelectric
effect: options a and d are both partly true, and a is garbled), 15 (Doppler: a change of wavelength (a) and of frequency
(d) both happen), 17 (CT noise: no option decreases noise - shorter scan time, obese patients, lower dose and thinner
slices all increase it), 22 (MRI: options a and d are both true; real-time MRI also exists).
Similar topics already in the bank (kept, different questions): MCQ 4 (beam QUALITY depends on kVp; 2022 MCQ 2 reuses
two of its options for a beam QUANTITY question with another answer); MCQ 7 uses the same options as 2022 MCQ 5 but asks
about patient dose (answer d, not a); MCQ 25 TLD (2024 new MCQ asks which dosimeter is heated); Case I Q2 ages of bleed
(2022 Case I Q5 compares CT and MRI in acute bleed); Case I Q4 MDCT focal liver lesions (2022 Case II Q2 asks for the
triphasic protocol - here the answer is about lesion characterisation).
Short answer 1 (CO-RADS and post-COVID lung) has no printed mark split; the key points give 3 + 2.
No figures in this paper.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Radiology): BCSE 2021, batch 1"
GROUP_TAG = "radio2021"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "radiology"
ADDS_TO_PAPER = True  # 2024 is the latest Radiology paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2021 Main Examination, Technical Paper III, Radiology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Radiology"

MCQ = r"""[
{
"n": 1,
"stem": "The X-ray attenuation is increased by",
"opts": [
"increase in the energy of the X-ray.",
"increase in the atomic number.",
"low density of the material.",
"the polychromatic beam."
]
},
{
"n": 2,
"stem": "In high KV radiography",
"opts": [
"skin dose is increased.",
"subject contrast is high.",
"tube heat loading is less.",
"amount of scattered radiation is relatively low."
]
},
{
"n": 3,
"stem": "The line focus principle",
"opts": [
"reduces the heel effect.",
"optimizes the anode heat loading.",
"does not apply to dual focus tube.",
"gives asymmetric effective focal spot."
]
},
{
"n": 4,
"stem": "The quality of an X-ray beam is",
"opts": [
"affected by the mAs setting.",
"dependent of the kVp setting.",
"controlled solely by the target material.",
"unaffected by the presence of characteristic X-rays."
]
},
{
"n": 5,
"stem": "The probability of a photoelectric reaction is",
"opts": [
"low for high energy photons using contrast media.",
"proportional to the cube of the photon energy.",
"proportional to the cube of the atomic mass.",
"proportional to the material density."
]
},
{
"n": 6,
"stem": "In the Compton effect",
"opts": [
"it produces photoelectrons.",
"it is dependent on the atomic number of the material.",
"there is interaction between a photon & a free electron.",
"the incident photon has the same energy as the scattered photon."
]
},
{
"n": 7,
"stem": "The patient dose is reduced by",
"opts": [
"usage of grids.",
"usage of low voltages.",
"a short focus to skin distance.",
"using a compression paddle in mammography."
]
},
{
"n": 8,
"stem": "The radiation dose for an employee within one year should not exceed",
"opts": [
"10 mSV",
"20 mSV",
"30 mSV",
"40 mSV"
]
},
{
"n": 9,
"stem": "The electromagnetic radiation with the highest energy is",
"opts": [
"X-rays",
"Gamma rays",
"Radio waves",
"Micro waves"
]
},
{
"n": 10,
"stem": "Isotopes",
"opts": [
"are radioactive.",
"have the same half life.",
"have near identical electrical properties.",
"have same mass and different atomic number."
]
},
{
"n": 11,
"stem": "An example of stochastic effect of ionizing radiation is",
"opts": [
"Cataract formation",
"Skin erythema",
"Sterilization",
"Leukemia"
]
},
{
"n": 12,
"stem": "Acoustic impedance in tissue",
"opts": [
"is related to propagation of speed.",
"depends on ultrasound frequency.",
"is independent of tissue density.",
"is measured in Hz."
]
},
{
"n": 13,
"stem": "The frequency of the transducer effects",
"opts": [
"Contrast",
"Brightness",
"Penetration",
"Magnification"
]
},
{
"n": 14,
"stem": "In diagnostic ultrasound",
"opts": [
"refraction is the change of beam direction when passing between different media.",
"dispersion is the loss of low frequencies in the sound beam.",
"the frequency of the beam is between 15,000 to 20,000 Hz.",
"partial reflection at interfaces reduces the image quality."
]
},
{
"n": 15,
"stem": "The Doppler transducer",
"opts": [
"depends on change of wavelength.",
"operates only in continuous mode.",
"preferentially uses low frequency.",
"depends on change of frequency."
]
},
{
"n": 16,
"stem": "The CT number is",
"opts": [
"dependent on the kV used.",
"highest for blood.",
"measured in mAs.",
"negative for fat."
]
},
{
"n": 17,
"stem": "CT image noise is decreased by",
"opts": [
"decreasing scan time.",
"imaging obese patients.",
"decreasing patient dose.",
"choosing smaller slice thickness."
]
},
{
"n": 18,
"stem": "Spiral CT depends on",
"opts": [
"pulsed low-frequency power supply.",
"a 360 degree detector ring.",
"wide beam collimation.",
"slip ring technology."
]
},
{
"n": 19,
"stem": "Patient CT dose",
"opts": [
"spiral studies always give more dose than sequential studies.",
"is the sum of the individual slice doses.",
"fast scan time increases the dose.",
"is proportional to mAs."
]
},
{
"n": 20,
"stem": "Spatial resolution in CT is improved by",
"opts": [
"use of a filter.",
"decreasing pixel size.",
"decreasing the matrix size.",
"increasing the slice thickness."
]
},
{
"n": 21,
"stem": "The T1 relaxation value",
"opts": [
"depends on exchange of energy between spins and the material lattice.",
"depends on the exchange of energy between adjacent spins.",
"is short for simple compound like water.",
"is long for more complex like fat."
]
},
{
"n": 22,
"stem": "The MRI",
"opts": [
"can demonstrate function.",
"reconstruction is not possible.",
"is a real time imaging modality.",
"can suffer from partial volume effect."
]
},
{
"n": 23,
"stem": "With regard to MRI artifacts",
"opts": [
"the artifacts from ferromagnetic objects are reduced by reducing the bandwidth.",
"the chemical shift artifacts can be reduced using smallest possible field of view.",
"the aliasing artefacts can be generated from anatomy outside the field of view.",
"the chemical shift artefacts are observed in the phase encoding direction."
]
},
{
"n": 24,
"stem": "Patient dose for mammography is best measured as",
"opts": [
"Mean glandular dose",
"Entrance dose rate",
"Half-value layer",
"Exit dose rate"
]
},
{
"n": 25,
"stem": "All of the following statements regarding TLD is correct, EXCEPT",
"opts": [
"Hold their exposure information for a long time.",
"Can be used as high sensitivity room monitors.",
"Require ultraviolet radiation for read out.",
"Can be used as personal monitors."
]
},
{
"n": 26,
"stem": "The correct statement regarding effective doses for the following radiology imaging procedures is",
"opts": [
"IVU-1 mSv",
"CXR-0.02mSv",
"CT abdomen-2 mSv",
"Barium enema- 5 mSv"
]
},
{
"n": 27,
"stem": "Which one of the following is the dimeric contrast media?",
"opts": [
"Iothalamate",
"Gadolinium",
"Iopamidol",
"Ioxaglate"
]
},
{
"n": 28,
"stem": "In digital subtraction angiography",
"opts": [
"image archival on optical disc is impossible.",
"spatial resolution is about 5 to 10 lines per mm.",
"image intensifiers are used to create the images.",
"a digital-to-analog converter samples the video signal."
]
},
{
"n": 29,
"stem": "Which of the following statements is INCORRECT regarding radionuclide imaging?",
"opts": [
"The radionuclide most commonly used is Technetium-99m (99mTc).",
"A gamma camera consists of large sodium iodide crystal.",
"Gamma rays are produced by radioactive decay.",
"Technetium 99m has half-life of 6 minutes."
]
},
{
"n": 30,
"stem": "The suture that separates the parietal bones is called as",
"opts": [
"Coronal suture",
"Sagittal suture",
"Metopic suture",
"Lambdoid suture"
]
}
]"""

KEY = {
    2: ("c", "High-kV technique uses a much lower mAs, so the heat produced in the tube (about kV x mAs) is less; skin dose falls, subject contrast is lower and relatively more scatter is produced."),
    4: ("b", "Beam quality (penetrating power, mean energy) depends on the kVp (and filtration); mAs changes only the quantity."),
    6: ("c", "Compton scattering is an interaction between a photon and a loosely bound (effectively free) outer-shell electron; it is almost independent of atomic number and the scattered photon has less energy."),
    7: ("d", "Compression in mammography reduces breast thickness, so less radiation is needed; grids, low kV and a short focus-skin distance all increase patient dose."),
    12: ("a", "Acoustic impedance Z = density x speed of sound, so it is related to propagation speed; it does not depend on frequency and is measured in rayls, not Hz."),
    14: ("a", "Refraction is the change in direction of the beam as it crosses an interface between media with different sound speeds; diagnostic frequencies are 2-15 MHz, and partial reflection at interfaces is what forms the image."),
    18: ("d", "Slip rings let the tube and detectors rotate continuously while the table moves, which makes spiral (helical) scanning possible."),
    19: ("d", "For fixed kV, pitch and slice settings, CT dose is directly proportional to the mAs; spiral studies with pitch > 1 can give less dose than sequential scans."),
    20: ("b", "Smaller pixels (smaller field of view or larger matrix) improve spatial resolution; decreasing the matrix size or using thicker slices worsens it (of the filters, only a sharp reconstruction kernel would help)."),
    21: ("a", "T1 (spin-lattice) relaxation is the return of longitudinal magnetisation by exchange of energy between the spins and the surrounding lattice; water has a long T1 and fat a short T1."),
    23: ("c", "Aliasing (wrap-around) occurs when anatomy outside the field of view is mapped back into the image; chemical shift is seen in the frequency-encoding direction and is reduced by a wider bandwidth."),
    25: ("c", "TLDs are read out by HEATING the crystal (thermoluminescence), not by ultraviolet light; they store their reading for a long time and are used as personal and area monitors."),
    26: ("b", "A PA chest X-ray gives about 0.02 mSv; typical values are IVU about 2.5-3 mSv, CT abdomen about 8-10 mSv and barium enema about 7 mSv."),
    28: ("c", "Conventional DSA uses an image intensifier-TV chain (now often flat-panel detectors); an analogue-to-digital converter digitises the signal and spatial resolution is only about 1-2 lp/mm."),
    29: ("d", "Technetium-99m has a half-life of about 6 HOURS, not 6 minutes; the other statements are correct."),
    30: ("b", "The sagittal suture lies in the midline between the two parietal bones; the coronal separates frontal and parietal, the lambdoid parietal and occipital."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "In an X-ray tube, the line-focus principle (an angled anode target) makes it possible to have", ["A small effective focal spot while the actual focal area stays large for heat loading", "A uniform X-ray intensity across the whole beam", "A lower tube voltage for the same exposure", "A stationary anode instead of a rotating anode"], "a",
            "Angling the target makes the effective focal spot (seen from the patient) much smaller than the actual area hit by electrons, so sharpness improves while heat is spread over a larger area; it also causes the heel effect."),
    new_mcq(2, T, "The probability of photoelectric absorption is approximately proportional to", ["Z³/E³ (atomic number cubed divided by photon energy cubed)", "E³/Z³", "Z/E", "Physical density only"], "a",
            "Photoelectric absorption rises steeply with atomic number (about Z³) and falls steeply with photon energy (about 1/E³), which is why contrast media (iodine, barium) and low kV give high contrast."),
    new_mcq(3, T, "In Doppler ultrasound, the Doppler shift frequency INCREASES when", ["The velocity of the moving blood increases", "The angle of insonation approaches 90 degrees", "The transmitted frequency is decreased", "The speed of sound in tissue increases"], "a",
            "Doppler shift = 2 f v cos θ / c: it increases with blood velocity and transmitted frequency, falls to zero as the angle approaches 90 degrees and falls if the speed of sound is higher."),
    new_mcq(4, T, "CT image noise is DECREASED by", ["Increasing the tube current-time product (mAs)", "Decreasing the slice thickness", "Using a sharper (high-resolution) reconstruction kernel", "Decreasing the pixel size"], "a",
            "Noise falls as the number of photons rises: more mAs (or thicker slices, a smoother kernel, larger pixels) reduces noise, at the cost of dose or resolution."),
    new_mcq(5, T, "Which MRI sequence suppresses the signal from cerebrospinal fluid so that periventricular lesions are seen clearly?", ["FLAIR (fluid-attenuated inversion recovery)", "STIR (short tau inversion recovery)", "T1-weighted spin echo with gadolinium", "Gradient echo (T2*)"], "a",
            "FLAIR uses a long inversion time to null free water (CSF), leaving T2-bright lesions visible next to the ventricles; STIR nulls fat."),
    saq(1, T, "Write short notes on CORADS and post COVID lung.",
        [("CO-RADS: standardised CT reporting scheme (Dutch Radiological Society, 2020) for suspicion of COVID-19 lung involvement on non-contrast chest CT; categories 0 (not interpretable), 1 very low (normal/ non-infectious), 2 low (other infection), 3 equivocal, 4 high (typical features but some overlap), 5 very high (typical: bilateral, multifocal, peripheral/ posterior ground-glass opacities, crazy paving, consolidation, reverse halo), 6 PCR-proven; aids triage and communication", 3),
         ("Post-COVID lung: residual/ fibrotic changes after COVID pneumonia - persistent ground-glass, reticulation, parenchymal bands, traction bronchiectasis, organising pneumonia pattern, fibrosis (rarely honeycombing), also pulmonary embolism, air-trapping; HRCT (prone/ expiratory) for follow-up, most changes improve over months", 2)],
        """CO-RADS (COVID-19 Reporting and Data System) is a standardised scheme, proposed by the Dutch Radiological Society in 2020, for reporting the level of suspicion of COVID-19 lung involvement on non-contrast chest CT. It uses a 5-point scale with two extra categories:
CO-RADS 0 - scan not interpretable (incomplete or poor quality);
CO-RADS 1 - very low suspicion: normal CT or clearly non-infectious findings;
CO-RADS 2 - low: typical of another infection (e.g. bronchiolitis with tree-in-bud, lobar consolidation, cavitation);
CO-RADS 3 - equivocal: features compatible with COVID-19 but also with other diseases (e.g. diffuse or perihilar ground-glass, homogeneous consolidation);
CO-RADS 4 - high: features typical of COVID-19 but some overlap with other viral pneumonia or without the typical distribution;
CO-RADS 5 - very high: typical bilateral, multifocal, peripheral and posterior basal ground-glass opacities with or without consolidation, crazy paving, reverse halo sign, vascular thickening;
CO-RADS 6 - RT-PCR-proven COVID-19.
It improves consistency between radiologists, helps triage and isolation decisions and is usually reported with a CT severity score (extent of involvement in each lobe).
Post-COVID lung: after COVID-19 pneumonia (especially severe disease, ICU care or ventilation) some patients have persistent changes on HRCT: residual ground-glass opacities, reticulation, curvilinear subpleural and parenchymal bands, an organising pneumonia pattern, traction bronchiectasis and architectural distortion (fibrotic-like change; honeycombing is rare), mosaic attenuation and air-trapping on expiratory scans, and thrombo-embolic complications (pulmonary embolism, which needs CT pulmonary angiography). Most changes gradually improve over 3-12 months; HRCT (with prone and expiratory images) and lung function tests are used to follow patients with persistent breathlessness."""),
    saq(2, T, "Classify arthritis. Give the radiological features of rheumatoid arthritis.",
        [("Classification: inflammatory (rheumatoid, seronegative spondyloarthropathies - ankylosing spondylitis, psoriatic, reactive, enteropathic; juvenile idiopathic), degenerative (osteoarthritis), crystal (gout, CPPD), infective (septic, tuberculous), others (haemophilic, neuropathic/ Charcot, SLE)", 2),
         ("RA X-ray: bilateral symmetrical involvement of small joints of hands (MCP, PIP), wrists (ulnar styloid), feet (MTP); soft-tissue swelling, periarticular osteopenia, uniform joint space narrowing, marginal erosions (bare areas), subchondral cysts", 2),
         ("Late/ other: deformities (ulnar deviation, swan-neck, boutonniere), subluxation, ankylosis (carpus), atlanto-axial subluxation (C1-C2 > 3 mm), protrusio acetabuli; no new bone formation; USG/ MRI show synovitis, effusion, early erosions, bone marrow oedema", 1)],
        """Classification of arthritis:
1. Inflammatory: rheumatoid arthritis; seronegative spondyloarthropathies (ankylosing spondylitis, psoriatic arthritis, reactive arthritis/ Reiter's, enteropathic arthritis); juvenile idiopathic arthritis; connective tissue disease (SLE, scleroderma).
2. Degenerative: osteoarthritis (primary or secondary).
3. Crystal-induced: gout, calcium pyrophosphate deposition disease (pseudogout), hydroxyapatite deposition.
4. Infective: septic (pyogenic) arthritis, tuberculous arthritis.
5. Others: haemophilic arthropathy, neuropathic (Charcot) joint.
Radiological features of rheumatoid arthritis:
Distribution: bilateral and symmetrical, involving the small joints of the hands (MCP and PIP joints, sparing the DIP joints), wrists (early erosion of the ulnar styloid), feet (MTP joints, especially the 5th) and later large joints and the cervical spine.
Early plain-film signs: fusiform periarticular soft-tissue swelling, juxta-articular (periarticular) osteopenia, uniform (concentric) joint space narrowing, marginal erosions at the 'bare areas' where synovium meets bone without cartilage cover, and subchondral cysts.
Late signs: severe erosions and joint destruction, subluxation and deformities - ulnar deviation at the MCP joints, swan-neck and boutonniere deformities, Z-deformity of the thumb - fibrous or bony ankylosis (especially carpal bones), atlanto-axial subluxation (atlanto-dens interval > 3 mm on flexion views) and protrusio acetabuli. There is characteristically no new bone formation (no osteophytes, no periostitis), unlike osteoarthritis and the seronegative arthritides.
Ultrasound and MRI show synovitis (thickened, hyperaemic synovium on power Doppler), joint effusions, tenosynovitis, bone marrow oedema and erosions earlier than X-rays."""),
    saq(3, T, "What are the differential diagnosis of solitary pulmonary nodule? How will you evaluate solitary pulmonary nodule?",
        [("Definition: single round opacity ≤ 3 cm surrounded by lung, no atelectasis/ adenopathy; DD - malignant (bronchogenic carcinoma, metastasis, carcinoid), benign tumours (hamartoma), infection (tuberculoma, fungal granuloma, round pneumonia, abscess, hydatid), vascular (AVM, infarct), others (rheumatoid nodule, granulomatosis, round atelectasis, bronchogenic cyst, mucoid impaction)", 2),
         ("Evaluation: history and risk (age, smoking, prior cancer, TB), compare old films (stable 2 years solid = benign), CT features - size, margins (spiculated = malignant), calcification (central/ popcorn/ laminated/ diffuse = benign), fat (hamartoma), density (solid/ part-solid/ ground-glass), growth/ doubling time, enhancement", 2),
         ("Further: risk-based follow-up (Fleischner guidelines), PET-CT for solid nodules ≥ 8 mm, CT-guided biopsy or bronchoscopy, surgical excision", 1)],
        """A solitary pulmonary nodule (SPN) is a single, round or oval opacity up to 3 cm in diameter, surrounded by lung tissue, with no associated collapse, pleural effusion or lymphadenopathy (lesions over 3 cm are 'masses').
Differential diagnosis:
Malignant - primary bronchogenic carcinoma, solitary metastasis (e.g. kidney, colon, breast, sarcoma), carcinoid tumour, lymphoma.
Benign neoplasm - hamartoma (commonest benign), lipoma, fibroma.
Infective/ inflammatory - tuberculoma (important in Bhutan), fungal granuloma, round pneumonia, lung abscess, hydatid cyst, septic embolus.
Vascular - arteriovenous malformation, pulmonary infarct, haematoma.
Others - rheumatoid nodule, granulomatosis with polyangiitis, round atelectasis, bronchogenic cyst, mucoid impaction, sequestration.
Evaluation:
1. Clinical: age, smoking, previous malignancy, TB exposure and symptoms - these give the pre-test probability of cancer.
2. Old radiographs/ CT: a solid nodule unchanged for 2 years is almost always benign; growth (volume doubling time about 20-400 days) suggests malignancy.
3. CT chest (thin sections): size and volume; margins (smooth = more likely benign; lobulated, spiculated, corona radiata or pleural tail = malignant); calcification (central, diffuse, laminated or popcorn = benign; eccentric or stippled = indeterminate); fat density (-40 to -120 HU) = hamartoma; cavitation (thick irregular wall suggests carcinoma); density type (solid, part-solid, pure ground-glass - part-solid nodules carry the highest risk); air bronchogram; feeding vessel (AVM); contrast enhancement > 15-20 HU suggests malignancy.
4. Management by risk and size (Fleischner Society guidelines for incidental nodules; Lung-RADS for screening): small low-risk nodules - CT follow-up or none; solid nodules ≥ 8 mm - PET-CT (FDG uptake, SUV > 2.5 suggests malignancy, but TB also takes up FDG), CT-guided percutaneous biopsy or bronchoscopic biopsy (EBUS/ navigation), sputum for AFB where TB is possible, or surgical (VATS) excision for high-risk nodules."""),
    saq(4, T, "What are the causes of IUGR? How will you evaluate IUGR?",
        [("Definition: fetus fails to reach growth potential, EFW/ AC < 10th centile; types symmetrical (early, intrinsic) and asymmetrical (late, placental, head sparing)", 1),
         ("Causes: maternal (hypertension/ pre-eclampsia, diabetes with vasculopathy, renal disease, anaemia, malnutrition, smoking/ alcohol, drugs, high altitude), placental (insufficiency, infarcts, abruption, previa, single umbilical artery), fetal (chromosomal anomalies, congenital malformations, TORCH infections, multiple pregnancy)", 2),
         ("Evaluation: accurate dating (early CRL), serial biometry BPD/ HC/ AC/ FL, EFW and growth charts, HC/AC and FL/AC ratios, amniotic fluid (AFI/ deepest pocket - oligohydramnios), placenta, anomaly scan; Doppler - umbilical artery (raised PI, absent/ reversed end-diastolic flow), MCA (brain sparing, low PI, CPR), ductus venosus, uterine arteries; biophysical profile, CTG; timing of delivery", 2)],
        """Intrauterine growth restriction (IUGR, fetal growth restriction) is failure of the fetus to reach its genetic growth potential, usually defined as an estimated fetal weight or abdominal circumference below the 10th centile for gestational age (severe below the 3rd centile) or a fall across centiles. Symmetrical IUGR (about 20-30%) starts early and affects all measurements (intrinsic fetal causes); asymmetrical IUGR is later, with a small abdomen and relative head sparing (placental insufficiency).
Causes:
Maternal - hypertension and pre-eclampsia, diabetes with vascular disease, chronic renal disease, autoimmune disease (SLE, antiphospholipid syndrome), severe anaemia, malnutrition and low pre-pregnancy weight, smoking, alcohol and drugs, chronic hypoxia (heart or lung disease, high altitude).
Placental/ cord - uteroplacental insufficiency, placental infarcts, abruption, placenta praevia, abnormal cord insertion, single umbilical artery.
Fetal - chromosomal abnormalities (trisomy 13, 18, 21), congenital malformations and syndromes, congenital infections (TORCH - toxoplasma, rubella, cytomegalovirus, herpes; malaria), multiple pregnancy.
Evaluation:
1. Confirm gestational age from the earliest scan (crown-rump length in the first trimester) - wrong dates are a common cause of 'small for dates'.
2. Ultrasound biometry - BPD, HC, AC and FL; estimated fetal weight (Hadlock) plotted on growth charts; serial scans every 2-3 weeks to assess growth velocity; HC/AC ratio (raised in asymmetrical IUGR) and FL/AC ratio.
3. Amniotic fluid - AFI or single deepest pocket (oligohydramnios supports placental insufficiency).
4. Detailed anomaly scan and placental assessment; karyotype or infection screening when IUGR is early or symmetrical.
5. Doppler studies - umbilical artery (raised pulsatility index, then absent or reversed end-diastolic flow), middle cerebral artery (low PI = 'brain sparing'; cerebro-placental ratio < 1), ductus venosus (absent or reversed a-wave = late, severe compromise) and maternal uterine arteries (high PI, notching).
6. Fetal well-being - biophysical profile and CTG; the findings guide the frequency of monitoring and timing of delivery."""),
]

C1 = """CASE I
A 45-year-old male came to ER and then to your department with trauma following motor vehicle accident. Preliminary examination showed injury to head, right shoulder, chest and abdomen. You will need to evaluate the case radiologically. Answer the following questions:"""
C2 = """CASE II
An adult lady presented with sudden onset of confusion, disorientation and slurred speech. How will you proceed to diagnose the case radiologically? Answer the following questions based on the above case:"""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("radio2021", 1, T, C1, items=[
    it("1. Describe the CT head/brain of the patient.", 6,
       [("Technique: urgent non-contrast CT head (axial, thin slices, brain and bone windows, subdural window, 3D bone reconstructions), include/ add CT cervical spine (trauma), check against NICE/ Canadian CT head rules", 2),
        ("Findings to look for: extradural haematoma (biconvex, limited by sutures, often with fracture), subdural (crescentic, crosses sutures), subarachnoid and intraventricular blood, contusions/ intracerebral haematoma, diffuse axonal injury (small haemorrhages at grey-white junction, corpus callosum)", 2),
        ("Secondary signs and bone: mass effect, midline shift, effacement of basal cisterns, herniation, cerebral oedema, hydrocephalus; skull vault and base fractures, pneumocephalus, fluid in sinuses/ mastoid, scalp haematoma; report urgently to neurosurgery", 2)],
       """For this head-injured patient an urgent non-contrast CT head is done (the indications include reduced GCS, vomiting, suspected skull fracture, amnesia or a dangerous mechanism such as a motor vehicle accident). Axial images are taken from the skull base to the vertex (thin slices with multiplanar reformats) and viewed on brain, subdural and bone windows, with 3D bone reconstructions; the cervical spine is scanned at the same time because of the high-energy mechanism.
Possible findings:
- Extradural haematoma: biconvex (lentiform) hyperdense collection that does not cross suture lines, usually under a skull fracture (middle meningeal artery); may have a 'swirl sign' of active bleeding.
- Acute subdural haematoma: crescentic hyperdense collection that crosses sutures but not the midline (falx), from torn bridging veins.
- Traumatic subarachnoid haemorrhage in sulci and cisterns, and intraventricular haemorrhage.
- Cerebral contusions (frontal and temporal poles, coup-contrecoup) and intracerebral haematoma.
- Diffuse axonal injury: small petechial haemorrhages at the grey-white junction, corpus callosum and brainstem (CT often under-shows it; MRI is better).
- Secondary effects: cerebral oedema, mass effect with midline shift, effacement of sulci and basal cisterns, subfalcine/ uncal/ tonsillar herniation, hydrocephalus.
- Bones and soft tissue: linear or depressed skull vault fractures, skull base fractures (fluid in the sphenoid sinus or mastoid air cells, pneumocephalus), facial fractures and scalp haematoma.
Critical findings are reported at once to the emergency and neurosurgical teams."""),
    it("2. Describe the MRI features of different ages of bleed in the brain.", 12,
       [("Principle: appearance depends on the state of haemoglobin (oxy-, deoxy-, intracellular and extracellular methaemoglobin, haemosiderin), the integrity of red cells and field strength; T2*/ GRE/ SWI show blooming", 2),
        ("Hyperacute (< 24 h, oxyHb): T1 iso/ hypo, T2 hyper; Acute (1-3 days, deoxyHb): T1 iso/ hypo, T2 hypo", 3),
        ("Early subacute (3-7 days, intracellular metHb): T1 hyper, T2 hypo; Late subacute (1-2 weeks to months, extracellular metHb): T1 hyper, T2 hyper", 4),
        ("Chronic (> 1 month, haemosiderin/ ferritin): T1 hypo, T2 hypo rim (dark ring), cavity/ cleft; mnemonic 'It Be, Iddy Biddy Baby, Doo Doo' (I-B, I-D, B-D, B-B, D-D)", 3)],
       """The MRI signal of intracranial haemorrhage depends on the oxidation state of haemoglobin, whether the red cells are intact and the field strength. Paramagnetic deoxyhaemoglobin, intracellular methaemoglobin and haemosiderin cause T2 shortening; methaemoglobin also shortens T1. Gradient echo (T2*) and susceptibility-weighted imaging (SWI) are the most sensitive sequences - blood products 'bloom' as dark areas at every stage after the hyperacute.
Stages (typical appearance at 1.5 T, relative to grey matter):
1. Hyperacute (less than 24 hours) - oxyhaemoglobin, intact red cells: T1 iso- to hypointense, T2 hyperintense (may have a thin dark rim).
2. Acute (1-3 days) - deoxyhaemoglobin, intact cells: T1 iso- to hypointense, T2 markedly hypointense.
3. Early subacute (3-7 days) - intracellular methaemoglobin: T1 hyperintense (starting at the periphery), T2 hypointense.
4. Late subacute (about 1-2 weeks up to 1 month or more) - extracellular methaemoglobin after red cell lysis: T1 hyperintense, T2 hyperintense.
5. Chronic (more than 1 month) - haemosiderin and ferritin in macrophages at the rim: T1 and T2 hypointense rim ('dark ring'), with a central cavity or slit (CSF-like signal) or complete resolution; the haemosiderin rim stays for life and is very dark on GRE/ SWI.
A useful memory aid for T1 then T2: 'It Be, Iddy Biddy Baby, Doo Doo' - Isointense/ Bright, Isointense/ Dark, Bright/ Dark, Bright/ Bright, Dark/ Dark.
FLAIR is sensitive to acute subarachnoid blood (hyperintense sulci), DWI may show restricted diffusion in the hyperacute stage, and the surrounding vasogenic oedema (T2/ FLAIR bright) peaks at about 3-5 days. Knowing the stages helps date bleeds, detect repeated (non-accidental or amyloid) haemorrhage and differentiate haemorrhage from other T1-bright lesions."""),
    it("3. Give the MR protocol and write in brief the findings of rotator cuff tear of the shoulder. (i) MR protocol (6 marks) (ii) findings of rotator cuff tear (6 marks)", 12,
       [("(i) Patient supine, arm by side in neutral/ slight external rotation, dedicated shoulder surface coil, small FOV (14-16 cm), thin slices (3-4 mm); planes - axial, oblique coronal (parallel to supraspinatus), oblique sagittal (perpendicular)", 3),
        ("(i) Sequences: T1 (anatomy), fat-suppressed PD/ T2 (oblique coronal, sagittal, axial), T2 or GRE axial for labrum; MR arthrography (intra-articular gadolinium, T1 fat-sat, ABER view) for labral/ partial tears", 3),
        ("(ii) Full-thickness tear: fluid-signal (bright on T2/ fat-sat) defect through whole tendon thickness, joint fluid communicates with subacromial-subdeltoid bursa, tendon retraction (grade by position), muscle atrophy and fatty infiltration (Goutallier), high-riding humeral head", 3),
        ("(ii) Partial tear: focal fluid signal involving articular or bursal surface or intrasubstance; tendinosis (intermediate signal, thickening without fluid signal), associated findings - subacromial spur, AC joint arthropathy, biceps tendon, bursal effusion; supraspinatus most commonly torn", 3)],
       """(i) MR protocol for the shoulder:
- Patient supine, arm by the side in neutral or slight external rotation (avoid internal rotation), dedicated shoulder surface coil, shoulder near the magnet centre; small field of view (about 14-16 cm), slice thickness 3-4 mm, matrix about 256-384.
- Planes: axial (from the AC joint to below the glenoid), oblique coronal (parallel to the supraspinatus tendon) and oblique sagittal (parallel to the glenoid face, perpendicular to the supraspinatus).
- Sequences: T1-weighted (oblique coronal, sagittal - anatomy, muscle fatty atrophy, marrow), fat-suppressed proton-density or T2-weighted (oblique coronal, oblique sagittal and axial - tears, oedema, fluid), T2* gradient echo or PD axial for the labrum and biceps tendon; STIR where fat suppression is poor.
- MR arthrography (dilute gadolinium injected into the joint, T1 fat-saturated images, ABER - abduction and external rotation - view) for labral tears and small partial-thickness articular-side tears.
(ii) Findings of rotator cuff tear (supraspinatus is most often involved):
- Full-thickness tear: a fluid-bright defect on T2/ fat-suppressed images extending from the articular to the bursal surface, with joint fluid passing into the subacromial-subdeltoid bursa; retraction of the torn tendon edge (measured and graded by its position relative to the humeral head and glenoid); in chronic tears, muscle atrophy and fatty infiltration (Goutallier grade on T1 sagittal) and a high-riding humeral head with reduced acromiohumeral distance (< 7 mm).
- Partial-thickness tear: focal fluid signal involving only the articular surface (commonest), the bursal surface or within the tendon substance (intrasubstance), without full-thickness extension.
- Tendinosis: tendon thickening and intermediate (not fluid) signal on PD/ T2.
- Associated findings: subacromial spur, acromial shape (type III hooked), AC joint osteoarthritis (impingement), subacromial bursitis, biceps tendon subluxation or tear, greater tuberosity cysts or fracture (important after trauma, as here)."""),
    it("4. Discuss the MDCT imaging of the focal liver lesions.", 10,
       [("Technique: multiphasic MDCT - non-contrast, late arterial (about 35-40 s, bolus tracking), portal venous (60-70 s), delayed/ equilibrium (3-5 min); thin slices, IV contrast 1.5-2 ml/kg at 3-5 ml/s, multiplanar reformats", 3),
        ("Benign: simple cyst (water density, no enhancement), haemangioma (peripheral nodular discontinuous enhancement with centripetal fill-in, matches blood pool), FNH (homogeneous arterial enhancement, isodense later, central scar enhancing on delay), adenoma (arterial enhancement, fat/ haemorrhage), abscess (rim enhancement, double target/ cluster), hydatid (cyst with daughter cysts, calcified wall)", 4),
        ("Malignant: HCC (arterial phase hyperenhancement with portal/ delayed washout and capsule, cirrhotic liver, portal vein tumour thrombus - LI-RADS), metastases (hypovascular - colon/ stomach, best in portal phase, rim enhancement; hypervascular - neuroendocrine, renal, thyroid, melanoma in arterial phase), cholangiocarcinoma (delayed enhancement, capsular retraction, biliary dilatation); trauma - laceration/ haematoma", 3)],
       """MDCT technique for focal liver lesions: multiphasic contrast-enhanced CT. A non-contrast scan (calcification, haemorrhage, fat, baseline density), a late arterial phase at about 35-40 seconds using bolus tracking (hypervascular lesions such as HCC, FNH, adenoma and hypervascular metastases), a portal venous phase at about 60-70 seconds (hypovascular metastases, most lesions, vessels) and a delayed/ equilibrium phase at 3-5 minutes (washout, capsule, fill-in of haemangioma, fibrous tissue in cholangiocarcinoma and the FNH scar). Non-ionic contrast about 1.5-2 ml/kg at 3-5 ml/s, thin slices (1-2.5 mm) with multiplanar and MIP reconstructions. (In trauma, as in this patient, a portal venous phase with or without an arterial phase shows lacerations, haematomas and active extravasation.)
Characterisation:
- Simple cyst: well-defined, water density (0-20 HU), thin imperceptible wall, no enhancement.
- Haemangioma: hypodense on plain scan; peripheral, nodular, discontinuous enhancement in the arterial phase with progressive centripetal fill-in, following the blood pool in all phases (small 'flash-filling' ones enhance fully at once).
- Focal nodular hyperplasia: intense homogeneous arterial enhancement, becomes isodense to liver in portal and delayed phases; central scar is hypodense early and enhances on delayed images.
- Hepatic adenoma: arterial enhancement, may contain fat or haemorrhage, little washout; young women on oral contraceptives.
- Abscess: hypodense lesion with rim enhancement, 'double target' sign, clustered or septated (pyogenic), air in some; amoebic abscess usually single, right lobe.
- Hydatid cyst: cyst with daughter cysts, floating membranes, wall calcification.
- Hepatocellular carcinoma: usually in a cirrhotic liver; arterial phase hyperenhancement followed by washout in the portal or delayed phase and an enhancing capsule; mosaic pattern, portal vein tumour thrombus; graded by LI-RADS in at-risk patients.
- Metastases: often multiple; hypovascular metastases (colon, stomach, pancreas, lung) best seen as hypodense lesions with rim enhancement in the portal venous phase; hypervascular metastases (neuroendocrine, renal cell, thyroid, melanoma, breast) best seen in the arterial phase; calcified ones from mucinous colorectal or ovarian tumours.
- Intrahepatic cholangiocarcinoma: hypodense mass with peripheral enhancement and progressive delayed enhancement (fibrous stroma), capsular retraction, upstream biliary dilatation.
MDCT also gives the number, size, segmental location and relation to vessels for surgical or ablation planning, and guides biopsy."""),
    it("5. Enumerate the causes of osteonecrosis. Describe the MRI findings of avascular necrosis (AVN) of the hip. (i) causes of osteonecrosis (5 marks) (ii) MRI findings of AVN of the hip (5 marks)", 10,
       [("(i) Causes: trauma (femoral neck fracture, hip dislocation), corticosteroids, alcohol, sickle cell and haemoglobinopathies, Gaucher disease, caisson (dysbaric) disease, SLE/ vasculitis, radiation, pancreatitis, pregnancy, HIV/ antiretrovirals, chemotherapy, Perthes disease, idiopathic (mnemonic ASEPTIC)", 5),
        ("(ii) MRI most sensitive; early marrow oedema; geographic subchondral lesion with serpiginous low-signal line on T1, 'double line sign' on T2 (inner bright granulation tissue, outer dark sclerosis), anterosuperior femoral head", 3),
        ("(ii) Later: subchondral fracture (crescent), articular collapse, joint effusion, secondary osteoarthritis; often bilateral - image both hips; staging (Ficat/ ARCO), coronal T1 and STIR/ fat-sat T2", 2)],
       """(i) Causes of osteonecrosis (avascular necrosis):
- Trauma: displaced fracture of the femoral neck, hip dislocation, fractures of the scaphoid and talus.
- Drugs and toxins: corticosteroids (commonest non-traumatic cause), alcohol abuse, chemotherapy, antiretroviral drugs.
- Haematological: sickle cell disease and other haemoglobinopathies, Gaucher disease, coagulation disorders (thrombophilia).
- Dysbaric (caisson) disease in divers.
- Connective tissue and vascular disease: SLE, vasculitis, antiphospholipid syndrome.
- Others: radiation, pancreatitis, pregnancy, hyperlipidaemia, chronic renal failure and transplantation, Legg-Calve-Perthes disease in children, and idiopathic cases.
(Mnemonic 'ASEPTIC': Alcohol/ AIDS, Sickle cell, Steroids, Exogenous (radiation), Pancreatitis/ Pregnancy, Trauma, Idiopathic/ Infection, Caisson/ Collagen disease/ Gaucher.)
(ii) MRI findings in AVN of the hip: MRI is the most sensitive and specific test (abnormal when X-rays are still normal). Coronal T1 and STIR/ fat-suppressed T2 images of BOTH hips are used, because the disease is often bilateral.
- Early: bone marrow oedema of the femoral head and neck (low T1, high STIR signal), joint effusion.
- Typical lesion: a geographic, well-defined subchondral area in the anterosuperior femoral head outlined by a serpiginous low-signal line on T1 (the reactive interface).
- 'Double line sign' on T2: an inner high-signal line (hyperaemic granulation tissue) next to an outer low-signal line (sclerosis) - characteristic of AVN.
- The centre of the lesion may keep fat signal (early) or become low signal (fibrosis, sclerosis).
- Later: subchondral fracture (crescent sign, fluid-like line under the cortex), flattening and collapse of the articular surface, then joint space narrowing and secondary osteoarthritis of the acetabulum.
- The size and site (percentage of the weight-bearing surface involved) and stage (Ficat-Arlet or ARCO) are reported, as they guide treatment (core decompression versus arthroplasty)."""),
])
Q += case("radio2021", 2, T, C2, items=[
    it("1. Write briefly about Digital Subtraction Angiography (DSA).", 12,
       [("Principle: a mask (pre-contrast) image is digitally subtracted from post-contrast images so bone and soft tissue disappear and only contrast-filled vessels remain; logarithmic subtraction, real-time", 3),
        ("Equipment and technique: C-arm with image intensifier or flat-panel detector, digital processing, pressure injector; arterial access (Seldinger, usually femoral or radial), catheter selective/ superselective injection of iodinated contrast, 2-6 frames/s; patient must keep still", 3),
        ("Uses: cerebral angiography (aneurysm, AVM, stroke thrombectomy), peripheral and visceral angiography, coronary/ renal, interventions - embolisation, angioplasty, stenting, road mapping", 3),
        ("Advantages and limitations: high contrast resolution with less contrast, real-time, therapeutic; limitations - misregistration (motion) artefacts, invasive (haematoma, dissection, stroke), radiation, contrast reactions/ nephropathy; pixel shifting/ remasking corrects motion", 3)],
       """Digital subtraction angiography (DSA) is a fluoroscopic technique that shows blood vessels clearly by removing (subtracting) the overlying bone and soft tissue.
Principle: a 'mask' image is acquired before contrast arrives; then a series of images is taken while iodinated contrast is injected into the vessel. The computer subtracts the mask from each contrast image pixel by pixel (after logarithmic amplification), so everything that is the same in both images (bone, soft tissue) disappears and only the contrast-filled vessels remain.
Equipment and technique: a C-arm angiography unit with an image intensifier-TV chain or (now) a flat-panel detector, an analogue-to-digital converter and image processor, high-resolution monitors and a pressure injector. Arterial access is gained by the Seldinger technique (usually common femoral or radial artery), a catheter is positioned selectively or superselectively, and contrast is injected while images are acquired at about 2-6 frames per second (faster for cardiac work). The patient must hold still and breath-hold, because movement causes misregistration.
Uses: diagnostic cerebral angiography (aneurysm, arteriovenous malformation, vascular stenosis), stroke thrombectomy, peripheral, renal, mesenteric and pulmonary angiography, and therapeutic interventions - angioplasty and stenting, embolisation (bleeding, tumours, fibroids), aneurysm coiling. Road mapping (using a subtracted contrast image as an overlay on live fluoroscopy) guides wires and catheters.
Advantages: excellent contrast resolution - vessels are seen with less and more dilute contrast, real-time and dynamic (flow, filling sequence), and diagnosis and treatment are done in the same session.
Limitations: misregistration artefacts from patient, bowel or cardiac motion (corrected by pixel shifting or re-masking), lower spatial resolution than film angiography, an invasive procedure (puncture-site haematoma, pseudoaneurysm, dissection, emboli and stroke), radiation dose to patient and staff, and contrast reactions or contrast-induced nephropathy. Non-invasive CT angiography and MR angiography are often used first, and DSA is kept for problem-solving and intervention."""),
    it("2. Give an account of MR protocol & MR evaluation of epilepsy. (i) MR protocol (7 marks) (ii) MR evaluation (7 marks)", 14,
       [("(i) Dedicated epilepsy protocol (HARNESS-MRI) at 3 T if possible: 3D T1 volumetric (isotropic 1 mm, MPRAGE), 3D FLAIR, high-resolution coronal T2 perpendicular to the long axis of the hippocampus, T2*/ SWI (blood, calcium), DWI; gadolinium only if tumour/ infection suspected", 4),
        ("(i) Thin slices (≤ 3 mm, no gap), oblique coronal and axial planes angled to hippocampus; advanced - MR spectroscopy, perfusion, fMRI (language/ motor mapping), DTI tractography, volumetry", 3),
        ("(ii) Mesial temporal sclerosis: hippocampal atrophy, T2/ FLAIR hyperintensity, loss of internal architecture, secondary signs (dilated temporal horn, atrophy of fornix/ mammillary body)", 3),
        ("(ii) Other causes: focal cortical dysplasia (cortical thickening, blurred grey-white junction, transmantle sign), tumours (DNET, ganglioglioma, glioma), vascular malformations (cavernoma - popcorn, haemosiderin rim; AVM), gliosis after trauma/ stroke, infection (neurocysticercosis, tuberculoma), developmental (heterotopia, polymicrogyria, schizencephaly), phakomatoses (tuberous sclerosis, Sturge-Weber), post-ictal changes", 4)],
       """(i) MR protocol for epilepsy: a dedicated epilepsy protocol (e.g. the ILAE 'HARNESS-MRI' protocol), preferably at 3 T with a multichannel head coil:
- 3D T1-weighted volumetric gradient echo (MPRAGE), isotropic 1 mm - cortical anatomy, grey-white junction, reformats in any plane and volumetry.
- 3D FLAIR (isotropic 1 mm) - cortical dysplasia, hippocampal signal, gliosis.
- High-resolution coronal T2 (in-plane < 0.5 mm, 2-3 mm slices) angled perpendicular to the long axis of the hippocampus (oblique coronal), plus axial images parallel to it - hippocampal internal architecture.
- T2* gradient echo or susceptibility-weighted imaging - cavernoma, haemosiderin, calcification.
- DWI (post-ictal changes, acute lesions); contrast (gadolinium) only when a tumour, infection or vascular lesion is suspected.
Advanced techniques before surgery: MR spectroscopy (reduced NAA in the epileptogenic hippocampus), perfusion, functional MRI for language and motor mapping, DTI tractography (e.g. optic radiation, Meyer's loop), and hippocampal volumetry.
(ii) MR evaluation - what to look for:
- Mesial temporal (hippocampal) sclerosis, the commonest cause of drug-resistant focal epilepsy in adults: hippocampal atrophy (small hippocampus), increased T2/ FLAIR signal, loss of the internal architecture (digitations), and secondary signs - dilated temporal horn, atrophy of the ipsilateral fornix and mammillary body, temporal lobe atrophy.
- Malformations of cortical development: focal cortical dysplasia (cortical thickening, blurring of the grey-white junction, T2/ FLAIR hyperintensity of the subcortical white matter, 'transmantle sign' tapering to the ventricle), grey matter heterotopia, polymicrogyria, schizencephaly, lissencephaly.
- Tumours: low-grade epilepsy-associated tumours (DNET, ganglioglioma), gliomas, meningiomas, metastases.
- Vascular: cavernous malformation (popcorn lesion with a dark haemosiderin rim), arteriovenous malformation, old infarcts.
- Gliosis and encephalomalacia after trauma, infarction or infection.
- Infections: neurocysticercosis (cyst with scolex, calcified granulomas - common in South Asia including Bhutan), tuberculoma, encephalitis (limbic, herpes).
- Phakomatoses: tuberous sclerosis (cortical tubers, subependymal nodules), Sturge-Weber syndrome (leptomeningeal enhancement, cortical calcification, atrophy).
- Post-ictal changes: transient cortical/ hippocampal swelling with restricted diffusion, which must not be mistaken for infarction.
In this adult with sudden confusion and slurred speech, MRI also excludes stroke, tumour and encephalitis as the cause of seizures; findings are correlated with EEG and clinical seizure semiology."""),
    it("3. Describe the Seldinger technique of vascular access in Interventional Radiology (IR).", 12,
       [("Preparation: indication, consent, coagulation profile/ platelets, renal function, allergy history, stop anticoagulants as needed, fasting, IV line; aseptic technique, local anaesthetic; ultrasound guidance and site selection (common femoral artery over femoral head, radial)", 3),
        ("Steps: puncture with hollow needle (single or double wall) at 30-45 degrees until pulsatile backflow; pass flexible guidewire (J-tip) through the needle under fluoroscopy; remove needle keeping wire in place; nick skin", 4),
        ("Pass dilator then sheath (with haemostatic valve) or catheter over the wire; remove wire, flush with heparinised saline; catheter manipulated under fluoroscopy for angiography/ intervention", 3),
        ("Removal and complications: manual compression 10-15 min or closure device, bed rest, check pulses; complications - haematoma, retroperitoneal bleed, pseudoaneurysm, AV fistula, dissection, thrombosis/ embolism, infection; modified Seldinger (single anterior-wall puncture), micropuncture set", 2)],
       """The Seldinger technique (Sven-Ivar Seldinger, 1953) is the standard method of percutaneous access to a vessel (or other lumen) over a guidewire, used for angiography and most interventional radiology procedures.
Preparation: confirm the indication and obtain informed consent; check coagulation (INR, platelets), renal function and contrast allergy; withhold anticoagulants as required; fasting and IV access; monitor vital signs. Select the site - usually the right common femoral artery, punctured over the medial third of the femoral head below the inguinal ligament (or the radial artery); ultrasound guidance reduces complications. Full aseptic technique, sterile drapes and local anaesthetic.
Steps:
1. Puncture the vessel with a hollow needle at about 30-45 degrees. In the classic technique both walls are punctured and the needle is withdrawn until pulsatile backflow appears; in the modified Seldinger technique only the anterior wall is punctured (preferred, especially with a micropuncture 21 G needle).
2. When bright red pulsatile blood flows, pass a flexible guidewire (soft J-tip) through the needle into the vessel lumen, checking under fluoroscopy that it moves freely.
3. Remove the needle while holding the wire in place, and compress the puncture site; make a small skin nick.
4. Pass a dilator and then a vascular sheath with a haemostatic valve (or the catheter itself) over the wire into the vessel.
5. Remove the dilator (and wire); aspirate and flush the sheath with heparinised saline. Catheters and wires are then exchanged through the sheath and guided under fluoroscopy to the target vessel for angiography (DSA) or intervention (angioplasty, stenting, embolisation).
After the procedure: remove the sheath and apply manual compression for about 10-15 minutes (or use a closure device), then bed rest and observation of the puncture site, distal pulses and vital signs.
Complications: puncture-site haematoma, retroperitoneal haemorrhage (high puncture), pseudoaneurysm, arteriovenous fistula, arterial dissection, thrombosis or distal embolism, vasovagal reaction, infection, and contrast reactions. The same over-the-wire principle is used for venous access, biliary drainage and nephrostomy."""),
    it("4. What do you understand by functional MRI?", 12,
       [("Definition: MRI technique that maps brain activity by detecting changes in blood oxygenation/ flow linked to neural activity (BOLD - blood oxygen level dependent contrast)", 3),
        ("Principle: active neurons - increased local blood flow exceeds oxygen use, so oxyHb rises and paramagnetic deoxyHb falls - less T2* dephasing, small signal increase (2-5%) in fast T2* echo-planar images", 3),
        ("Technique: task-based (block or event-related paradigms - finger tapping, language, visual) alternating with rest, or resting-state; EPI at 1.5/ 3 T, statistical analysis, activation maps overlaid on 3D T1; head motion correction", 3),
        ("Uses and limits: presurgical mapping of motor, language (lateralisation), memory, visual cortex near tumours/ epileptic foci, combined with DTI; research (cognition, psychiatry); limits - indirect, low signal, motion, susceptibility artefacts, patient cooperation, neurovascular uncoupling near tumours; other 'functional' MR - DWI, perfusion, spectroscopy", 3)],
       """Functional MRI (fMRI) is an MRI technique that shows which areas of the brain are active during a task (or at rest) by detecting the small changes in blood oxygenation and flow that accompany neural activity. It is non-invasive and uses no ionising radiation or injected contrast.
Principle - BOLD (blood oxygen level dependent) contrast: when a brain area becomes active, local blood flow rises more than its oxygen consumption, so the venous blood there contains more oxyhaemoglobin and less deoxyhaemoglobin. Deoxyhaemoglobin is paramagnetic and causes T2* dephasing; when its concentration falls the T2* signal rises slightly (about 2-5% at 1.5-3 T). Fast T2*-weighted echo-planar imaging (EPI) of the whole brain every 2-3 seconds detects this change.
Technique: the patient performs a task in the scanner - a block design (e.g. 30 seconds of finger tapping alternating with 30 seconds of rest) or an event-related design - for motor (hand, foot, lips), language (word generation, comprehension), visual or memory functions; resting-state fMRI looks at spontaneous connected networks without a task. The images are corrected for head motion, analysed statistically to find voxels whose signal follows the task, and the activation map is shown in colour on a high-resolution 3D T1 image (often with DTI tractography of the white-matter tracts).
Uses: presurgical planning for brain tumours, arteriovenous malformations and epilepsy surgery - locating the motor cortex and language areas, language lateralisation (replacing the invasive Wada test) and memory assessment - so that the surgeon can remove the lesion while sparing eloquent cortex; also research in cognition, psychiatry, neurodegenerative disease and stroke recovery.
Limitations: it measures blood flow (an indirect measure of neuronal activity) and the signal change is small; sensitive to head motion and susceptibility artefacts (near sinuses, metal, blood); needs a cooperative patient who can do the task; neurovascular uncoupling near tumours can cause false negatives; and it needs specialised software and expertise.
(In a wider sense 'functional' MRI also includes diffusion, perfusion and MR spectroscopy, which give physiological rather than purely anatomical information.)"""),
])
PATTERN = STANDARD
