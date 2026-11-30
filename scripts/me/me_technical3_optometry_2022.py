"""ME Technical Paper III (Subject Specialisation Paper), Optometry, BCSE 2022 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2025 Optometry paper (the latest), so it is ADDED to the pattern.
Each 2022 case has two scenarios (Part A and Part B; Case II prints 'Part I' and 'Part B'): both scenarios are printed in
the case text and the questions are labelled 'Part A' / 'Part B'.
Repeats (already in the bank; recorded as 2022 appearances, not loaded again and not padded):
- Short answer 1 (draw the fundus findings in pathological myopia) = 2023 Case II (vi) (fundus changes in the -8.50 D eye),
  so Part II has 3 short answers here.
- Case II Part B Q5 (three causes of a dull retinoscopic reflex and troubleshooting) = 2023 Case I (vi).
- Case II Part B Q6 (working principle of retinoscopy with a diagram) = 2023 Case II (iv) (also 2025 Case I Q12).
  To keep Case II at 50 marks, the remaining Part B questions are re-marked: Q1 6 -> 8, Q2 5 -> 8, Q3 4 -> 6, Q4 2 -> 3.
Replaced by new MCQs (marked new): 10 (soft lenses are not PMMA, and three-point touch is not the ideal fit for regular
corneas either - two incorrect statements), 11 (Bhutan RAAB and school-screening figures could not be confirmed), 13 (RGP
versus soft toric for -4.00 D cylinder depends on whether the astigmatism is corneal), 23 (Fresnel prisms are also used to
relocate images in macular disease, and telescopes are hard to use with nystagmus - no single incorrect pair), 26 (Bhutan
spectacle donation could not be confirmed), 27 (models of adjustment to vision loss start with shock or with denial -
sources differ), 28 ('atypical of a dull reflex' - all four options can dull the reflex).
MCQ tidy-ups: 9 (powers of ten restored), 24 (closing quote added).
Figure: short answer 4 shows the progressive addition lens diagram cropped from the paper
(/papers/me/tech3-optom-2022-pal.png; labels A-E read clearly). Drawing answers (ray diagrams, lens and fundus drawings)
are sketched on paper and uploaded as photos.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Optometry): BCSE 2022, batch 1"
GROUP_TAG = "optom2022"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "optometry"
ADDS_TO_PAPER = True  # 2025 is the latest Optometry paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Optometry"

MCQ = r"""[
{
"n": 1,
"stem": "An individual wearing aphakic glasses will mostly experience:",
"opts": [
"Barrel distortion",
"Pin-cushion distortion",
"Spherical aberration",
"Chromatic aberration"
]
},
{
"n": 2,
"stem": "All of the following are risk factor for retinopathy of prematurity in newborn EXCEPT",
"opts": [
"Low birth weight",
"Low gestational age",
"High APGAR score",
"O2 supplementation"
]
},
{
"n": 3,
"stem": "Which of the following statements is NOT TRUE regarding prescription for ametropia?",
"opts": [
"Small amount of astigmatism may not be prescribed if the sphere power is high.",
"Hyperopia should be under-corrected in individuals with exophoria.",
"Myopia should be under-corrected as a myopia control strategy.",
"Pseudo myopia can be ruled out by cycloplegic refraction."
]
},
{
"n": 4,
"stem": "Spectacle temples vary significantly in their construction. Which of the following is NOT a category of a temple?",
"opts": [
"Skull",
"Saddle",
"Library",
"Riding bow"
]
},
{
"n": 5,
"stem": "Which of the following statements is CORRECT regarding biometry?",
"opts": [
"Standard SRK formula can be used for all eyes irrespective of axial length.",
"Curvature of the cornea will not interfere with the final IOL power.",
"‘A constant’ of an IOL does not influence the final IOL power.",
"Longer the axial length, the lower will be the IOL power."
]
},
{
"n": 6,
"stem": "Recurrent bilateral conjunctivitis occurring with the onset of hot weather in young boys with symptoms of burning, itching, and lacrimation with cobblestone papillae in the palpebral conjunctiva is:",
"opts": [
"Trachoma",
"Phlyctenular conjunctivitis",
"Vernal keratoconjunctivitis",
"Mucopurulent conjunctivitis"
]
},
{
"n": 7,
"stem": "Effective treatment option for dendritic corneal ulcers is:",
"opts": [
"Chloramphenicol ointment",
"Moxifloxacine eye drop",
"Acyclovir ointment",
"Ketorolac eye drop"
]
},
{
"n": 8,
"stem": "With regard to visual optics, which one of the following statements is FALSE?",
"opts": [
"Reddish appearance of the sun at sunrise is explained by Rayleigh’s law of scattering.",
"Rearview mirror of a vehicle should produce a diminished and virtual image.",
"Colours in a rainbow are formed by the phenomenon of dispersion.",
"Mirage is an example of total internal refraction of light."
]
},
{
"n": 9,
"stem": "What is the velocity of light in a diamond if the refractive index of the diamond with respect to vacuum is 2.5?",
"opts": [
"1.2 x108 m/s",
"2.5 x108 m/s",
"3.0 x108 m/s",
"5.0 x108 m/s"
]
},
{
"n": 10,
"stem": "Which of the following statement is INCORRECT regarding contact lenses?",
"opts": [
"Soft contact lenses are made of polymethyl methacrylate.",
"RGP lenses can correct astigmatism without cylindrical power.",
"Three-point-touch is the ideal fit for rigid gas permeable lenses.",
"Ortho K lenses are overnight worn contact lenses to correct myopia."
]
},
{
"n": 11,
"stem": "In regard to community ophthalmology, which of the following statement is FALSE?",
"opts": [
"According to the RAAB 2018 survey, the prevalence of blindness in Bhutan is 1%.",
"Bhutan school sight program revealed that the refractive error in children was 24%.",
"74th WHA endorsed targets to increase effective coverage of refractive errors by 40%.",
"RARE and RESC are standard protocols for refractive error surveys."
]
},
{
"n": 12,
"stem": "Distometer is an ophthalmic instrument to measure:",
"opts": [
"Interpupillary distance",
"Vertex distance",
"Pantoscopic tilt",
"Facial wrap"
]
},
{
"n": 13,
"stem": "A 22-year-old girl with a spectacle correction of -6.00/-4.00 x180 in both eyes wants to wear contact lenses. The best contact lens option for her would be",
"opts": [
"Rigid gas permeable lens.",
"Soft toric contact lens.",
"Scleral contact lens.",
"Rose K contact lens."
]
},
{
"n": 14,
"stem": "A 55-year-old bilateral pseudophakic man with a distance correction of +0.75 wants to wear only near correction. What would his glass prescription be for near work at 40 cm?",
"opts": [
"+2.50 DS",
"+3.00 DS",
"+3.25 DS",
"+3.75 DS"
]
},
{
"n": 15,
"stem": "A patient presents with severe eye pain four days following cataract surgery. On examination with a torch, the eye is red and inflamed with ciliary injection and a layer of pus in the anterior chamber. The most likely diagnosis is",
"opts": [
"Normal postoperative inflammation",
"HLA B27 associated uveitis",
"Endophthalmitis",
"Corneal ulcer"
]
},
{
"n": 16,
"stem": "During Humphrey Visual Field (HVF) testing, if an individual presses the button without seeing the light, there could be high:",
"opts": [
"False positive",
"False negative",
"Fixation losses",
"Pattern losses"
]
},
{
"n": 17,
"stem": "The most dangerous differential diagnosis to consider for leukocoria is:",
"opts": [
"Congenital cataract",
"Retinoblastoma",
"Corneal ulcer",
"Sarcoidosis"
]
},
{
"n": 18,
"stem": "The most correct statement regarding ocular chemical injuries is:",
"opts": [
"Acid splashes are more destructive than alkaline splashes.",
"Copious and urgent irrigation is the best emergency treatment.",
"Detailed history should be taken prior to starting the management.",
"It is useful to neutralise acid injuries with an alkaline solution and vice versa."
]
},
{
"n": 19,
"stem": "FDA has classified soft contact lens material as Group I to Group IV. Which of the following classification sequence is CORRECT?",
"opts": [
"Non-ionic low WC, Non-ionic high WC, Ionic low WC, Ionic high WC",
"Non-ionic high WC, Non-ionic low WC, Ionic high WC, Ionic low WC",
"Ionic low WC, Ionic high WC, Non-Ionic low WC, Non-Ionic high WC",
"Ionic high WC, Ionic low WC, Non-Ionic high WC, Non-Ionic low WC"
]
},
{
"n": 20,
"stem": "Which of the following drugs is not used topically for the treatment of open-angle glaucoma?",
"opts": [
"Latanoprost",
"Brimonidine",
"Acetazolamide",
"Dorzolamide"
]
},
{
"n": 21,
"stem": "Pachymetry is a measurement of __________ and is used as a test to determine___________.",
"opts": [
"Corneal thickness; keratoconus",
"Corneal thickness; astigmatism",
"Corneal curvature; RGP fit",
"Corneal curvature; glaucoma"
]
},
{
"n": 22,
"stem": "All of the following tests can be performed using an optical coherence tomography EXCEPT",
"opts": [
"OCT-Radial",
"OCT-Angiography",
"OCT-Ultrasonography",
"OCT-Nerve fibre layer"
]
},
{
"n": 23,
"stem": "Which of the combination of disease and low vision aid is INCORRECT?",
"opts": [
"Oculocutaneous albinism: NoIR Filters",
"Advanced glaucoma: Field expander",
"Nystagmus: Monocular telescope",
"Stargardt’s disease: Fresnel prism"
]
},
{
"n": 24,
"stem": "The ICD 10 code for ‘disorders of refraction and accommodation is:",
"opts": [
"H10",
"H25",
"H52",
"H57"
]
},
{
"n": 25,
"stem": "Which of the following abbreviation is INCORRECT in ophthalmology?",
"opts": [
"PKP: Penetrating keratoplasty",
"VKC: Viral keratoconjuctivitis",
"FTMH: Full thickness macular hole",
"RAF Rule: Royal Air Force Rule"
]
},
{
"n": 26,
"stem": "Which international organization donated 400,000 spectacles to the Ministry of Health, Bhutan?",
"opts": [
"International Agency for Prevention of Blindness",
"Himalayan Cataract Project",
"Essilor International",
"Mission for Vision"
]
},
{
"n": 27,
"stem": "The first stage a person passes through on hearing about his untreatable visual impairment is:",
"opts": [
"Denial",
"Shock",
"Anger",
"Depression"
]
},
{
"n": 28,
"stem": "Atypical of a dull retinoscopy reflex is:",
"opts": [
"High hypermetropia",
"Retinal detachment",
"Viterous opacities",
"Nuclear sclerosis"
]
},
{
"n": 29,
"stem": "A child with oculocutaneous albinism usually complains of",
"opts": [
"Photophobia",
"Night blindness",
"Colour blindness",
"Near vision difficulty"
]
},
{
"n": 30,
"stem": "In dispensing optics, which of the following statement is FALSE?",
"opts": [
"A +3.00 spectacle designed for near should not be given for +3.00 distance correction.",
"If the distance IPD of an individual is 60mm, the near IPD would be 56mm.",
"Polycarbonate lenses are impact and scratch-resistant.",
"Aspheric lenses are prescribed in cases of high powers."
]
}
]
"""

KEY = {
    1: ("b", "High plus (aphakic) lenses magnify more towards the edge, giving pin-cushion distortion."),
    2: ("c", "Prematurity, low birth weight and oxygen therapy are ROP risk factors; a high APGAR score is not."),
    3: ("c", "Under-correcting myopia does not slow progression (it may speed it up); full correction is advised."),
    4: ("b", "Temple types include skull, library, riding bow (curl), spring and convertible; 'saddle' is a bridge type."),
    5: ("d", "A longer eye needs a weaker IOL, so IOL power falls as axial length rises (SRK: P = A - 2.5L - 0.9K)."),
    6: ("c", "Seasonal, bilateral, itchy disease of young boys with cobblestone papillae = vernal keratoconjunctivitis."),
    7: ("c", "Dendritic ulcers are herpes simplex keratitis: treat with antiviral acyclovir ointment."),
    8: ("d", "There is no 'total internal refraction'; a mirage is explained by refraction in air layers (total internal reflection)."),
    9: ("a", "v = c / n = 3.0 x 10^8 / 2.5 = 1.2 x 10^8 m/s."),
    12: ("b", "A distometer measures the back vertex distance of spectacles."),
    14: ("c", "A pseudophake cannot accommodate: +0.75 distance + 2.50 D for 40 cm = +3.25 DS."),
    15: ("c", "Severe pain, ciliary injection and hypopyon days after cataract surgery = acute endophthalmitis."),
    16: ("a", "Pressing without seeing a stimulus is a false-positive response."),
    17: ("b", "Retinoblastoma is the life-threatening cause of leukocoria that must be ruled out."),
    18: ("b", "Immediate, copious irrigation is the first and most important treatment of chemical injury."),
    19: ("a", "FDA groups: I non-ionic low water, II non-ionic high water, III ionic low water, IV ionic high water."),
    20: ("c", "Acetazolamide is a carbonic anhydrase inhibitor given orally or intravenously, not as a drop."),
    21: ("a", "Pachymetry measures corneal thickness; thinning helps diagnose and monitor keratoconus."),
    22: ("c", "OCT uses light, not ultrasound; 'OCT-ultrasonography' is not an OCT test."),
    24: ("c", "ICD-10 H52 = disorders of refraction and accommodation."),
    25: ("b", "VKC is vernal keratoconjunctivitis, not 'viral'."),
    29: ("a", "Lack of iris and fundus pigment lets in excess light, so photophobia is the usual complaint."),
    30: ("c", "Polycarbonate is very impact-resistant but its soft surface scratches easily unless hard-coated."),
}
FIX = {
    9: {"opts": ["1.2 x 10^8 m/s", "2.5 x 10^8 m/s", "3.0 x 10^8 m/s", "5.0 x 10^8 m/s"]},
    24: {"stem": "The ICD-10 code for 'disorders of refraction and accommodation' is:"},
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "Which of the following statements about contact lens materials is INCORRECT?",
            ["Silicone hydrogel lenses have a higher oxygen permeability than conventional hydrogel lenses.", "PMMA rigid lenses have almost no oxygen permeability.", "Conventional soft lenses are made mainly of HEMA-based hydrogel polymers.", "Soft contact lenses are made of polymethyl methacrylate (PMMA)."], "d",
            "PMMA is a hard, rigid material; soft lenses are hydrogel (HEMA-based) or silicone hydrogel."),
    new_mcq(2, T, "Regarding community eye health, which of the following statements is FALSE?",
            ["RAAB is a rapid population survey of blindness and cataract services in people aged 50 years and above.", "Effective refractive error coverage (eREC) counts everyone who owns spectacles, whatever vision they achieve with them.", "Cataract is the leading cause of blindness worldwide.", "RARE is a survey protocol for assessing refractive error in a population."], "b",
            "eREC counts only people whose correction gives good vision (e.g. 6/12 or better); owning spectacles is not enough."),
    new_mcq(3, T, "A rigid gas-permeable lens corrects corneal astigmatism mainly because",
            ["the lens is made of toric material", "the tear lens between the spherical lens and the toric cornea neutralises the corneal toricity", "it reduces the axial length of the eye", "it moulds the crystalline lens"], "b",
            "The tear film fills the space under a spherical rigid lens, so the front of the eye becomes spherical; lenticular astigmatism is not corrected."),
    new_mcq(4, T, "Which of the following combinations of eye condition and low vision aid is INCORRECT?",
            ["Advanced glaucoma with tunnel vision: reverse telescope or field expander", "Albinism with photophobia: absorptive tinted filters", "Retinitis pigmentosa with tunnel vision: a high-power hand magnifier as the main aid for walking outdoors", "Age-related macular degeneration: magnifier with eccentric viewing training"], "c",
            "A magnifier narrows the field further and does not help mobility; tunnel vision needs field awareness aids and orientation and mobility training."),
    new_mcq(5, T, "Which international organisation launched 'VISION 2020: The Right to Sight' together with the World Health Organization in 1999?",
            ["Himalayan Cataract Project", "Essilor International", "Mission for Vision", "International Agency for the Prevention of Blindness (IAPB)"], "d",
            "WHO and IAPB jointly launched VISION 2020: The Right to Sight in 1999."),
    new_mcq(6, T, "A patient has just been told that his vision loss cannot be treated. The most appropriate first step in counselling is to",
            ["tell him that his vision will probably improve with time", "listen, acknowledge his feelings and give information at a pace he can take in", "give him every low vision device at the first visit", "avoid talking about his prognosis"], "b",
            "Empathetic listening and honest, paced information come first; rehabilitation follows when the patient is ready."),
    new_mcq(7, T, "Which of the following does NOT usually cause a dull retinoscopy reflex?",
            ["Dense nuclear cataract", "High refractive error", "Low myopia of -0.50 D", "Vitreous haemorrhage"], "c",
            "A small refractive error gives a bright, fast reflex; high ametropia and media opacities give a dull reflex."),
    saq(2, T, "Tabulate the causes of central and peripheral vision loss.",
        [("Central vision loss causes (at least 4): AMD, macular hole, diabetic macular oedema, central serous chorioretinopathy, macular dystrophies (Stargardt), toxic/ nutritional and optic neuritis (central scotoma), myopic maculopathy, macular scar", 2.5),
         ("Peripheral vision loss causes (at least 4): glaucoma, retinitis pigmentosa, retinal detachment, stroke/ hemianopia, pituitary tumour (bitemporal), panretinal photocoagulation, vascular occlusion of the peripheral retina, papilloedema (enlarged blind spot, constriction)", 2.5)],
        """Central vision loss (affects reading, faces, colour, fine detail) | Peripheral vision loss (affects mobility, night vision, bumping into things)
Age-related macular degeneration (dry and wet) | Glaucoma (arcuate defects, tunnel vision)
Macular hole and epiretinal membrane | Retinitis pigmentosa and other rod-cone dystrophies (ring scotoma, tunnel vision)
Diabetic macular oedema; central serous chorioretinopathy | Retinal detachment (field loss on the opposite side)
Stargardt disease and other macular dystrophies | Stroke and other brain lesions (homonymous hemianopia)
Myopic maculopathy, macular scars (e.g. toxoplasmosis) | Pituitary tumour (bitemporal hemianopia)
Optic neuritis and toxic/ nutritional optic neuropathy (central or centrocaecal scotoma) | Extensive panretinal laser, peripheral retinal vein or artery occlusion, chronic papilloedema
In a table, give the cause in one column and a short note (field defect or typical patient) in the next."""),
    saq(3, T, "Write a short note on monocular telescope.",
        [("Definition/ optics: afocal Galilean (plus objective, minus eyepiece; upright, short, light, low power, small field) or Keplerian (two plus lenses with prism; brighter, larger field, higher power) system; magnification M = -Fe/Fo or by acuity ratio", 2),
         ("Uses and types: distance spotting (board, signs, bus numbers, TV, faces), hand-held, clip-on, spectacle-mounted, bioptic; focusable for intermediate/ near", 1.5),
         ("Limitations and training: reduced field, magnified motion, depth judgement, not for walking; training in localising, focusing, scanning and tracking", 1.5)],
        """A monocular telescope is an afocal optical system used by low vision patients mainly for seeing distant objects. Types: Galilean (plus objective and minus eyepiece; upright image, short and light but low power, up to about 4x, and small field) and Keplerian (two plus lenses with a prism to erect the image; brighter, larger field and higher powers, but longer and heavier). Magnification = -Fe/Fo (eyepiece power over objective power); the power needed is estimated from the acuity ratio (present acuity / target acuity, e.g. 6/36 to 6/6 needs 6x).
Forms: hand-held (most common, cheap, for brief 'spotting' tasks such as reading the board, signs, bus numbers or recognising faces), clip-on, spectacle-mounted or bioptic (mounted high in the spectacle lens so the wearer looks through it briefly). Many are focusable for intermediate or near tasks, and a reading cap can be added for near.
Limitations: the field of view becomes smaller as power increases, movement is magnified, depth judgement is poor, and it must not be used while walking; good illumination and steady hands help. Training is essential: locating the target with the naked eye first, focusing, scanning, tracking and steadying the telescope against the face or a surface."""),
    saq(4, T, "Label the major reference points (A-E) of a progressive addition lens in the diagram shown below.",
        [("A: fitting cross (fitting point, placed in front of the pupil centre)", 1), ("B: prism reference point (where prism is checked; usually 4 mm below the fitting cross, midway between the hidden circles)", 1),
         ("C: near verification (reading) circle - where the near power (distance + add) is checked", 1), ("D: permanent (hidden, engraved) alignment mark/ circle, 34 mm apart, used to re-mark the lens; add power and logo engraved below them", 1),
         ("E: distance verification (reference) circle - where the distance power is checked with the focimeter", 1)],
        """A - fitting cross: the point placed in front of the centre of the pupil (in primary gaze) when fitting; set using the monocular PD and fitting height.
B - prism reference point: the point (usually about 2-4 mm below the fitting cross, midway between the two engraved circles) where the prescribed prism and thinning prism are checked.
C - near verification circle: the area where the near power (distance power plus the addition) is measured with the focimeter.
D - permanent (hidden, engraved) alignment mark: a small circle, one each side 17 mm from the centre (34 mm apart), etched into the lens so the temporary ink markings can be restored; the addition power (ADD) and the manufacturer's logo are engraved beneath them.
E - distance verification (reference) circle: the area above the fitting cross where the distance prescription is checked.
The blue lines mark the edges of the progressive corridor and the peripheral zones of unwanted astigmatism.""", image="/papers/me/tech3-optom-2022-pal.png"),
]
C1 = """Case I
Part A
A four-year-old boy was screened during the school eye health programme and referred to you for a squint evaluation. On examination, the UDVA was 6/18 and near visual acuity was N12 at 40 cm in both eyes, and dry retinoscopy was +6.00 in both eyes. Squint evaluation showed 30 degrees ET on the Hirschberg test at 40 cm, and the AC/A ratio was high.
Part B
A 65-year-old presented with gradual, painless blurring of central vision and difficulty in low illumination in the right eye for the past one year. He lost the vision of his left eye after blunt ocular trauma with a bamboo stick at the age of 35 years. He is a social drinker and has smoked for the past 25 years. His best corrected visual acuity in the right eye was 6/36, and he wears a prosthetic shell on the left eye. Slit lamp examination showed a posterior subcapsular cataract, and fundoscopy showed RPE atrophy and drusen in the right eye."""
C2 = """Case II
Part A
A 3-month-old child was brought to you with constant watering from the eye with occasional discharge. On external examination the conjunctiva, cornea and crystalline lens were clear. However, the FDDT was positive.
Part B
A 35-year-old man was diagnosed with bilateral advanced keratoconus with a large central corneal opacity in the left eye. Uncorrected visual acuity in the right eye was 6/60, improving to 6/24 with -6.00/-9.00 x 180 on a trial frame. In the left eye the unaided visual acuity was HM and the retinal reflex was very dull on retinoscopy; however, visual acuity in the left eye improved to 3/60 with a pinhole. The patient works in a hydropower project and seeks options for treatment."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("optom2022", 1, T, C1, items=[
    it("Part A 1. What is the most probable diagnosis and what additional test would you perform to confirm it?", 5,
       [("Diagnosis: accommodative esotropia - refractive (high hyperopia +6.00) with a non-refractive/ convergence excess component (high AC/A), i.e. mixed (partially) accommodative esotropia; possible bilateral ametropic amblyopia", 2.5),
        ("Confirm: cycloplegic refraction (atropine/ cyclopentolate); prism cover test at distance and near with and without full correction; AC/A by gradient method; ocular motility, fundus, binocular vision tests", 2.5)],
       "The most probable diagnosis is accommodative esotropia: high hyperopia (+6.00 D) forces the child to accommodate, and accommodative convergence makes the eyes turn in (refractive accommodative esotropia); the high AC/A ratio adds a non-refractive (convergence excess) element, so the deviation is likely larger at near - a mixed accommodative esotropia. The reduced acuity (6/18, N12) suggests bilateral ametropic (refractive) amblyopia. To confirm: cycloplegic refraction (atropine or cyclopentolate) to reveal the full hyperopia; prism cover test at distance and near, first without and then with the full cycloplegic correction - if the eyes straighten fully it is fully accommodative, a residual deviation at near confirms a high AC/A component; measure AC/A by the gradient method; check ocular motility, fundus and binocular vision."),
    it("Part A 2. Would you prescribe a bifocal glass for the child? Why?", 3,
       [("First prescribe full cycloplegic hyperopic correction worn full time and review", 1), ("Bifocal (executive/ flat-top, add about +2.50 to +3.00, segment top at the lower pupil margin) only if a significant esotropia remains at near with full correction (high AC/A) - relaxes accommodation and accommodative convergence at near", 2)],
       "Not straight away. First give the full cycloplegic hyperopic correction for constant wear and review after 4-6 weeks. If the eyes are straight for distance but a significant esotropia remains at near (because of the high AC/A ratio), then yes - prescribe bifocals (an executive or flat-top segment, add about +2.50 to +3.00 D, with the segment top at or just below the lower pupil margin so the child reads through it). The add reduces accommodation at near and with it the excess accommodative convergence, helping to keep the eyes aligned and supporting binocular vision."),
    it("Part A 3. Expand the abbreviations ET, AC/A and UDVA.", 3,
       [("ET: esotropia", 1), ("AC/A: accommodative convergence to accommodation ratio", 1), ("UDVA: uncorrected distance visual acuity", 1)],
       "ET = esotropia (a manifest inward deviation of the eye). AC/A = accommodative convergence / accommodation ratio (prism dioptres of convergence produced per dioptre of accommodation). UDVA = uncorrected distance visual acuity."),
    it("Part A 4. Draw a diagram to illustrate the ametropia revealed on dry refraction.", 4,
       [("Hyperopia: parallel rays from a distant object focus behind the retina (short eyeball/ weak power); blur circle on the retina", 2), ("Correction with a convex (plus) lens bringing the focus onto the retina; labels (rays, cornea, lens, retina, focal point)", 2)],
       "Dry retinoscopy +6.00 D shows hyperopia. Diagram: parallel rays from a distant object pass through the cornea and crystalline lens and would focus at a point behind the retina, because the eyeball is short or the refractive power too weak; a blur circle falls on the retina (the child can partly clear it by accommodating). A second diagram shows a convex (plus) lens in front of the eye converging the rays so that they focus on the retina. Label the incident rays, cornea, lens, retina, the focal point behind the retina and the correcting plus lens."),
    it("Part A 5. Explain how you would perform the Hirschberg corneal reflex test and interpret the findings.", 5,
       [("Method: penlight held at about 33-40 cm in front of the child's eyes, child fixates the light, observe the corneal reflex position in each eye relative to the pupil centre", 2),
        ("Interpretation: reflex slightly nasal (angle kappa) normal; displacement temporal = esotropia, nasal = exotropia, inferior = hypertropia; 1 mm about 7 degrees (about 15 PD); pupil margin about 15 degrees, mid-iris about 30 degrees, limbus about 45 degrees", 2),
        ("This child: 30 degrees ET - reflex at mid-iris on the temporal side of the deviating eye, about 60 PD", 1)],
       "Method: in dim light, hold a penlight at about 33-40 cm directly in front of the child at eye level and ask (or attract) the child to look at the light. Observe where the corneal light reflex falls in each eye relative to the centre of the pupil. Interpretation: normally the reflexes are symmetrical and slightly nasal to the pupil centre (positive angle kappa). In the deviating eye, a temporally displaced reflex means esotropia, a nasally displaced reflex exotropia, and an inferior or superior displacement hyper- or hypotropia. Each 1 mm of displacement is about 7 degrees (about 15 prism dioptres): reflex at the pupil margin is about 15 degrees, mid-iris about 30 degrees and at the limbus about 45 degrees. In this child, 30 degrees ET means the reflex lies at the mid-iris on the temporal side of the deviating eye - about 60 prism dioptres. It is a quick, rough test; measure accurately with the prism cover test or Krimsky test."),
    it("Part A 6. 'School eye health programme is an important component of community ophthalmology.' Elaborate.", 5,
       [("Children are a large, reachable group; refractive error, amblyopia and squint are common, often unnoticed and treatable; early detection prevents lifelong visual impairment", 1.5),
        ("Activities: vision screening by trained teachers/ vision technicians, referral pathways, refraction and affordable spectacles, follow-up and spectacle compliance", 1.5),
        ("Wider benefits: education outcomes, health education (myopia prevention, eye injuries, hygiene), data for planning, links to SDGs/ eREC targets, cost-effective", 2)],
       "Children make up a large part of the population and are easily reached in schools. Many eye problems in children - refractive error (especially myopia), amblyopia, squint, allergic eye disease and vitamin A deficiency - are common, often unnoticed by the child or parents, and treatable; untreated, they harm learning and can cause permanent visual loss (amblyopia). School eye health programmes therefore screen children (by trained teachers, nurses or vision technicians), refer those who fail, provide refraction and low-cost spectacles, and follow up to make sure glasses are worn. They also teach eye health (outdoor time and screen use to prevent myopia, avoiding eye injuries, hygiene to prevent conjunctivitis), identify children like this boy with squint and amblyopia early enough for treatment, collect data for planning, and are among the most cost-effective eye care interventions, helping meet national and WHO targets for effective refractive error coverage."),
    it("Part B 1. Write down the most probable diagnosis in the right and left eyes.", 2,
       [("Right eye: posterior subcapsular cataract with dry (non-neovascular, atrophic) age-related macular degeneration", 1), ("Left eye: blind, phthisical/ disorganised eye after old blunt trauma (traumatic loss of vision), fitted with a prosthetic shell", 1)],
       "Right eye: posterior subcapsular cataract together with dry (non-neovascular, atrophic) age-related macular degeneration (drusen and RPE atrophy) - both contributing to the gradual central blur; smoking is a risk factor for both. Left eye: a blind eye from old blunt trauma, probably phthisis bulbi (shrunken, disorganised globe), now covered with a cosmetic prosthetic shell."),
    it("Part B 2. Differentiate between a readymade and a customised prosthetic shell.", 5,
       [("Readymade (stock): mass-produced in standard sizes/ colours, chosen from a set, cheap, immediately available, poor fit (gaps, discomfort, discharge, poor motility), cosmetic match approximate", 2.5),
        ("Customised: made from an impression of the socket/ phthisical eye, iris and sclera painted to match the fellow eye, good fit and comfort, better motility and cosmesis, fewer complications, but costly, needs skilled ocularist and time", 2.5)],
       "Readymade (stock) shell: mass-produced in a range of standard sizes, shapes and iris colours; chosen from a fitting set; cheap and available at once; but the fit is approximate, so it may leave gaps where discharge collects, rub the tissues, move poorly and look less natural. Customised shell: made by an ocularist from an impression (mould) of the patient's socket or phthisical eye, with the iris and sclera hand-painted to match the fellow eye; it fits closely, so it is more comfortable, moves better, distributes pressure evenly, causes less discharge and irritation and looks natural; but it costs more, needs a skilled ocularist and several visits, and takes longer to make. Both need regular cleaning, polishing and review."),
    it("Part B 3. If the patient was referred to your low vision clinic, what management would you advise?", 5,
       [("Assessment: history and goals, best refraction, near acuity, contrast, visual field/ central scotoma, glare", 1), ("Refer for cataract surgery assessment (PSC is treatable) with guarded prognosis due to AMD; monocular patient - counsel", 1),
        ("Aids: magnifiers (illuminated stand/ hand-held), high-add reading glasses, telescope for distance, good lighting, filters for glare, large print, high contrast, electronic aids", 2), ("Advice: stop smoking, AREDS2 supplements, Amsler grid monitoring, protective spectacles for the only eye, rehabilitation and support", 1)],
       "First, take a full history of his visual tasks and goals, refract carefully, and measure distance and near acuity, contrast sensitivity, glare sensitivity and the central field (Amsler grid). Refer to the ophthalmologist for cataract surgery assessment - removing the posterior subcapsular cataract may improve vision, though the AMD limits the result; as he is functionally one-eyed, counsel carefully. Meanwhile and afterwards: illuminated stand or hand-held magnifiers or high-plus reading spectacles for near; a hand-held telescope for distance spotting (TV, signs, faces); strong task lighting and absorptive filters or a cap for glare; large print, high-contrast markings and electronic magnifiers or phone apps; eccentric viewing training if a central scotoma develops. Advise stopping smoking, a diet rich in green vegetables and fish, AREDS2 supplements, home Amsler grid monitoring, polycarbonate safety spectacles to protect his only seeing eye, and refer to rehabilitation and support services."),
    it("Part B 4. Calculate the magnification of the monocular telescope you would advise to obtain 6/6 vision.", 3,
       [("Magnification = present acuity / target acuity (denominators) = 36/6", 1.5), ("= 6x telescope", 1.5)],
       "Magnification needed = denominator of present acuity / denominator of target acuity = 36 / 6 = 6. A 6x monocular telescope should give him about 6/6 for distance spotting tasks (in practice a slightly lower power may be chosen for a wider field)."),
    it("Part B 5. Write down the classification of ocular trauma.", 5,
       [("Mechanical vs non-mechanical (chemical - acid/ alkali, thermal, radiation, electrical)", 1), ("BETT: closed globe - contusion, lamellar laceration (partial thickness), superficial foreign body", 1.5),
        ("Open globe - rupture (blunt) and laceration: penetrating (entry only), perforating (entry and exit), intraocular foreign body", 1.5), ("Grading: type, grade (VA), pupil (RAPD), zone I-III (Ocular Trauma Classification Group); also adnexal/ orbital injuries", 1)],
       "Ocular trauma is classified as mechanical or non-mechanical. Non-mechanical injuries: chemical (alkali, acid), thermal, radiation (UV, infrared, ionising) and electrical. Mechanical injuries follow the Birmingham Eye Trauma Terminology (BETT): (1) closed-globe injury - no full-thickness wound of the eye wall: contusion (blunt injury, e.g. hyphaema, angle recession, commotio retinae, as in this patient's bamboo stick injury) and lamellar laceration (partial-thickness wound), plus superficial foreign body; (2) open-globe injury - full-thickness wound: rupture (from blunt force, inside-out) and laceration (from a sharp object, outside-in), which is subdivided into penetrating injury (entry wound only), perforating injury (entry and exit wounds) and intraocular foreign body. The Ocular Trauma Classification Group also grades injuries by type, grade (visual acuity), pupil (relative afferent pupillary defect) and zone (I-III). Adnexal and orbital injuries (lid lacerations, orbital fractures) are recorded separately."),
    it("Part B 6. Draw a labelled diagram to show the anatomy of a crystalline lens with posterior subcapsular cataract.", 5,
       [("Lens anatomy labelled: anterior capsule, anterior epithelium (single layer under anterior capsule), equator with germinative zone and zonules, cortex, nucleus (embryonic, fetal, adult), posterior capsule (no epithelium), anterior and posterior poles", 3),
        ("Posterior subcapsular opacity drawn as a plaque just in front of the posterior capsule at the posterior pole (axial), with note: aberrant epithelial (Wedl/ bladder) cells; causes glare, near and bright-light blur", 2)],
       "Draw a biconvex lens (anterior surface flatter than posterior). Label: the anterior capsule (thickest basement membrane), the single layer of anterior lens epithelium beneath it, the equator with the germinative zone where new fibres form and the zonules attached, the cortex (younger fibres), the nucleus (embryonic, fetal, infantile and adult layers from the centre outwards), the posterior capsule (thin, with no epithelium), the anterior and posterior poles and the Y-sutures. Show the posterior subcapsular cataract as a granular, plaque-like opacity lying just in front of the posterior capsule at the posterior pole, on the visual axis. Note: it forms from epithelial cells migrating to the posterior pole and swelling (Wedl or bladder cells); it is linked to steroids, diabetes, radiation, trauma, smoking and age, and causes glare and reduced vision in bright light and at near, as the pupil constricts over the central opacity."),
])
Q += case("optom2022", 2, T, C2, items=[
    it("Part A 1. What is the most probable diagnosis? Briefly describe the treatment and management plan for the case.", 5,
       [("Congenital nasolacrimal duct obstruction (CNLDO) - imperforate membrane at the valve of Hasner", 1.5),
        ("Conservative until about 12 months: reassurance, lacrimal sac (Crigler) massage several times a day, lid hygiene, topical antibiotic only for purulent discharge; most resolve spontaneously", 2),
        ("If persisting beyond about 12 months: probing and syringing; repeat probing/ silicone intubation/ balloon dacryoplasty, DCR if still failing; urgent referral for dacryocystitis/ mucocele; rule out congenital glaucoma", 1.5)],
       "The most probable diagnosis is congenital nasolacrimal duct obstruction, usually due to a membrane at the lower end of the duct (valve of Hasner) that has not opened. Management: reassure the parents that most cases (about 90%) clear by 12 months. Teach lacrimal sac (Crigler) massage - firm downward pressure over the sac several times a day - and keep the lids clean with boiled cooled water; give topical antibiotic drops only when the discharge is purulent. Review regularly. If watering persists beyond about 12 months, refer for probing and syringing under anaesthesia; if probing fails, repeat probing, silicone tube intubation or balloon dacryoplasty, and dacryocystorhinostomy later if needed. Refer urgently for acute dacryocystitis, a mucocele, or any signs of congenital glaucoma (large hazy cornea, photophobia), which must always be ruled out in a watery eye."),
    it("Part A 2. What would be the refractive status of a normal child at 3 months of age? Why?", 3,
       [("Mild hyperopia (about +2.00 D), often with some astigmatism", 1.5), ("Because the eye is short (axial length about 17-18 mm at birth); the steep cornea and round lens do not fully compensate; emmetropisation reduces it as the eye grows", 1.5)],
       "A normal 3-month-old is usually mildly hyperopic (on average about +2.00 D on cycloplegic refraction), often with some astigmatism. This is because the infant eye is short (about 17-18 mm at birth compared with about 23-24 mm in adults); although the cornea is steeper and the lens rounder, they do not fully compensate for the short length. As the eye grows during infancy and early childhood, emmetropisation reduces the hyperopia and astigmatism towards emmetropia."),
    it("Part A 3. If you were asked to assess the visual acuity of the child, how would you assess it?", 5,
       [("Behavioural: fixation and following a light/ toy, CSM (central, steady, maintained), fixation preference, blink to light, reaction to covering each eye", 1.5),
        ("Preferential looking: Teller acuity cards, Cardiff cards, Lea gratings - acuity in cycles/degree, converted to Snellen", 2), ("Optokinetic nystagmus drum; visual evoked potential (VEP) for objective acuity; pupillary responses and red reflex", 1.5)],
       "At 3 months, acuity is assessed by objective and behavioural methods: (1) fixation and following - whether the infant fixes on and follows a light or a bright face-like toy, recorded as central, steady and maintained (CSM) for each eye, and whether the infant objects to covering one eye (showing a difference between eyes); blink to a bright light and pupil reactions; (2) preferential looking tests - Teller acuity cards or Lea gratings (or Cardiff cards in older infants): the infant prefers to look at a striped pattern rather than a plain grey area, and the finest grating that draws the gaze gives the acuity in cycles per degree, convertible to Snellen; (3) optokinetic nystagmus (OKN) drum - nystagmus in response to moving stripes shows the pathway is working; (4) visual evoked potentials (VEP) for an objective measure. Also check the red reflex for media opacities."),
    it("Part A 4. If the cornea was hazy and its diameter was 12 mm, what would be the probable diagnosis?", 2,
       [("Primary congenital glaucoma (buphthalmos): raised IOP stretches the infant cornea (diameter above 12 mm in the first year abnormal) with oedema/ Haab's striae; also watering, photophobia, blepharospasm - urgent referral", 2)],
       "Primary congenital glaucoma (buphthalmos). A normal newborn cornea is about 10 mm across; a diameter of 12 mm or more in the first year with a hazy (oedematous) cornea, often with breaks in Descemet's membrane (Haab's striae), watering, photophobia and blepharospasm, indicates raised intraocular pressure stretching the immature eye. It needs urgent referral for examination under anaesthesia and surgery."),
    it("Part A 5. Expand FDDT. Describe the procedure and interpretation of the FDDT.", 5,
       [("FDDT: fluorescein dye disappearance test", 1), ("Procedure: one drop of 2% fluorescein (or strip) into the lower fornix of each eye, no anaesthetic, no wiping; after 5 minutes observe the tear meniscus with a cobalt blue light (slit lamp or torch)", 2),
        ("Interpretation: normal - little or no dye left (cleared through the duct); positive/ abnormal - persistent or more dye in one eye (graded 0-4), asymmetry - indicates obstruction or delayed drainage; useful in infants as it needs no cooperation", 2)],
       "FDDT = fluorescein dye disappearance test. Procedure: without topical anaesthetic, instil one drop of 2% fluorescein (or touch a moistened strip) into the lower conjunctival fornix of both eyes; do not wipe the eyes. After 5 minutes, examine the tear meniscus of each eye with a cobalt blue light (slit lamp, or a blue-filtered torch in infants). Interpretation: normally almost all the dye has drained through the lacrimal system and only a thin faint line remains (grade 0-1). Persistence of a lot of dye (grade 2-4), especially when one eye retains much more than the other, is a positive (abnormal) test, indicating obstruction or delayed drainage of the lacrimal passages - as in this child with congenital nasolacrimal duct obstruction. It is simple, physiological and needs little cooperation, so it is ideal for infants."),
    it("Part A 6. Justify the statement: 'A child's eye is not a small adult eye.'", 5,
       [("Anatomy/ growth: short axial length, steep cornea, large lens power, hyperopia, rapid growth, emmetropisation; thin, elastic sclera (stretches with raised IOP - buphthalmos)", 1.5),
        ("Visual development: critical period, risk of amblyopia from blur/ squint/ occlusion; acuity develops over years; binocular vision develops early", 1.5),
        ("Examination and management differ: cycloplegic refraction (strong accommodation), special acuity tests, different prescribing, drug dosing/ toxicity, different diseases (ROP, retinoblastoma, congenital cataract/ glaucoma, CNLDO), surgery outcomes differ (IOL power shift, inflammation)", 2)],
       "A child's eye differs from an adult's in structure, function and care. Structure: it is short (about 17 mm at birth), with a steeper cornea and a rounder, more powerful lens; it is usually hyperopic and grows rapidly, so refraction changes (emmetropisation, onset of myopia). The sclera is thin and elastic, so raised pressure enlarges the eye (buphthalmos), and the tissues react more to inflammation and surgery. Function: the visual system is still developing; during the critical period blur, squint or a blocked visual axis (cataract, ptosis) causes amblyopia, which becomes permanent if not treated early; acuity and binocular vision mature over the first years. Assessment and treatment: acuity needs age-appropriate tests (preferential looking, picture charts); accommodation is strong, so cycloplegic refraction is needed; prescribing rules differ; drug doses and side effects differ (e.g. atropine toxicity); diseases differ (retinopathy of prematurity, retinoblastoma, congenital cataract and glaucoma, CNLDO); IOL power after cataract surgery must allow for future growth; and treatment depends on parents' cooperation."),
    it("Part B 1. What are the clinical features of keratoconus?", 8,
       [("Definition and symptoms: bilateral, asymmetric, progressive non-inflammatory corneal thinning and conical protrusion; onset at puberty; progressive blurred/ distorted vision, frequent spectacle changes, increasing myopia and irregular astigmatism, glare, haloes, monocular diplopia, photophobia", 2.5),
        ("Signs: scissors reflex and oil-droplet reflex on retinoscopy, irregular mires on keratometry, Munson's sign, Rizzuti's sign, Vogt's striae, Fleischer ring, central/ paracentral stromal thinning, apical scarring, prominent corneal nerves", 3),
        ("Acute hydrops (Descemet break, sudden oedema); topography/ tomography: inferior steepening, thinning on pachymetry; associations - atopy, eye rubbing, Down syndrome, connective tissue disorders", 2.5)],
       "Keratoconus is a bilateral but asymmetric, progressive, non-inflammatory thinning of the cornea that makes it bulge into a cone. It usually begins around puberty and progresses into the 30s. Symptoms: gradually blurred and distorted vision, frequent changes of spectacles, increasing myopia and irregular astigmatism that spectacles cannot correct well, glare and haloes, monocular diplopia (ghost images) and photophobia. Signs: scissors reflex and an 'oil-droplet' reflex on retinoscopy (often a dull reflex in advanced cases, as in this patient's left eye); distorted, irregular keratometry mires and high readings; on slit lamp - central or inferior paracentral stromal thinning, Vogt's striae (fine vertical lines in deep stroma that disappear on pressure), Fleischer ring (iron line at the base of the cone), prominent corneal nerves and apical scarring; external signs - Munson's sign (V-shaped bulge of the lower lid on downgaze) and Rizzuti's sign (conical light reflex on the nasal limbus). Acute hydrops - a break in Descemet's membrane causing sudden corneal oedema and pain - leaves a scar, as in this left eye. Topography or tomography shows inferior steepening and thinning (pachymetry). Associations: atopy and eye rubbing, Down syndrome, connective tissue disorders (Marfan, Ehlers-Danlos)."),
    it("Part B 2. What are the treatment options for keratoconus?", 8,
       [("Optical: spectacles in early cases; contact lenses - RGP (mainstay), piggyback, hybrid, mini-scleral/ scleral, Rose K designs", 2.5), ("Halt progression: corneal collagen cross-linking (riboflavin + UVA); stop eye rubbing, treat allergy", 2),
        ("Surgical: intracorneal ring segments, topography-guided PRK with CXL, deep anterior lamellar keratoplasty (DALK) or penetrating keratoplasty for scarring/ intolerance (left eye with central opacity)", 2.5), ("Acute hydrops management; low vision aids if others fail", 1)],
       "1. Optical correction: spectacles in early stages; contact lenses are the mainstay once astigmatism becomes irregular - rigid gas-permeable lenses (including special keratoconus designs such as Rose K), piggyback (RGP on a soft lens) or hybrid lenses for comfort, and mini-scleral or scleral lenses for advanced cones or RGP intolerance; they can give much better acuity than spectacles. 2. Stopping progression: corneal collagen cross-linking (riboflavin drops activated by UVA light) strengthens the stroma and is used when progression is documented (corneal thickness usually at least 400 microns); stop eye rubbing and treat allergy. 3. Surgery: intracorneal ring segments to flatten the cone; topography-guided PRK combined with cross-linking in selected cases; corneal transplantation - deep anterior lamellar keratoplasty (DALK) or penetrating keratoplasty - for central scarring (such as this patient's left eye) or contact lens failure. 4. Acute hydrops: hypertonic saline, cycloplegics, patching or intracameral gas. 5. Low vision aids if vision remains poor despite the above."),
    it("Part B 3. If the patient refuses any surgical intervention, would you first refer him to a low vision clinic or a contact lens clinic? Why?", 6,
       [("Contact lens clinic first", 2), ("Reason: spectacles give only 6/24 because of irregular astigmatism; RGP/ scleral lenses create a smooth optical surface with a tear lens and can improve vision greatly (often 6/9-6/6) in the right eye; also non-surgical", 2.5),
        ("Low vision clinic later if contact lenses fail or are not tolerated, or for the left eye with central scar; also cross-linking to halt progression; occupational needs (hydropower site: dust - eye protection, lens hygiene)", 1.5)],
       "I would refer him to the contact lens clinic first. His poor vision in the right eye (6/24 with spectacles) is mainly due to irregular astigmatism from the cone, which spectacles cannot correct. A rigid gas-permeable, hybrid or scleral lens replaces the irregular front surface of the cornea with a smooth spherical optical surface (the tear lens fills the irregularities) and often improves acuity to around 6/9 or better - this is non-surgical and matches his wishes. The pinhole improvement in the left eye also suggests some benefit from a rigid or scleral lens, though the central opacity will limit it. Low vision services are for vision that cannot be improved by optical correction; they would come later if contact lenses fail or are not tolerated, or for the scarred left eye. He should also be advised about cross-linking to stop progression, not rubbing his eyes, and lens hygiene and eye protection in the dusty hydropower work environment."),
    it("Part B 4. Calculate the monocular telescope magnification needed to improve visual acuity in the patient's right eye to 6/12.", 3,
       [("Magnification = present acuity denominator / target acuity denominator = 24/12", 1.5), ("= 2x telescope (with best correction in place)", 1.5)],
       "Using the best corrected acuity of the right eye: magnification = 24 / 12 = 2. A 2x monocular telescope (used over his best correction) would be expected to bring the right eye to about 6/12 for distance spotting."),
])
PATTERN = STANDARD
