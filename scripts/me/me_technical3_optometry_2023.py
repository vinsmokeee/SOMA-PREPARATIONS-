"""ME Technical Paper III (Subject Specialisation Paper), Optometry, BCSE 2023 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2025 Optometry paper (the latest), so it is ADDED to the pattern.
Case I's 11 and Case II's 11 small questions are grouped into 5 parts each (marks unchanged). Case II mixes 'male' and
'she' for the child (kept as printed).
Replaced by new MCQs (marked new): 3 (oculomotor palsy - levator and medial rectus both affected), 4 (term for cornea-base
curve relationship - sources differ), 7 (no option clearly improves colour discrimination), 12 (option text garbled -
myopia shown with '+'), 20 (no option names anisometropia/ amblyopia correctly), 27 ('sympathetic ophthalmoplegia' is not a
recognised term), 29 (Bhutan figures could not be confirmed).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Optometry): BCSE 2023, batch 1"
GROUP_TAG = "optom2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "optometry"
ADDS_TO_PAPER = True  # 2025 is the latest Optometry paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Optometry"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]

MCQ = r"""[
{
"n": 1,
"stem": "The term \"modulus of elasticity\" is often used in relation to contact lenses. What does this term refer to?",
"opts": [
"Lens flexibility and how it conforms to the eye",
"Lens permeability to oxygen and moisture",
"Lens resistance to microbial growth",
"Lens ability to correct astigmatism"
]
},
{
"n": 2,
"stem": "Which diagnostic technique is often used to visualize the retina and its detachment, using a colored dye injected into a vein in the arm?",
"opts": [
"Optical coherence tomography (OCT)",
"Fluorescein angiography (FFA)",
"Electroretinography (ERG)",
"B-scan ultrasound (USG)"
]
},
{
"n": 3,
"stem": "A 40-year-old patient presents with diplopia and ptosis in one eye. You suspect an ocular motility disorder involving the oculomotor nerve. Which specific muscle is likely to be affected?",
"opts": [
"Lateral rectus",
"Medial rectus",
"Superior oblique",
"Levator palpebrae superioris"
]
},
{
"n": 4,
"stem": "When fitting a contact lens, the relationship between the curvature of the cornea and the base curve of the lens is crucial. What term describes the difference between these two curvatures?",
"opts": [
"Eccentricity",
"Deviation quotient",
"Sagittal depth",
"Apical clearance"
]
},
{
"n": 5,
"stem": "What optical device used by individuals with low vision combines a telescope for distance viewing in the upper portion with a near-vision magnifier in the lower portion?",
"opts": [
"Fresnel prism",
"Bioptic telescope",
"Monocular telescope",
"Perimeter"
]
},
{
"n": 6,
"stem": "Which retinal disease, often associated with aging, leads to central vision loss while peripheral vision remains intact, resulting in difficulty reading and recognizing faces?",
"opts": [
"Glaucoma",
"Retinitis pigmentosa",
"Diabetic retinopathy",
"Macular degeneration"
]
},
{
"n": 7,
"stem": "A person with low vision is finding it difficult to distinguish between similar colors. Which type of visual aid can enhance color perception and improve color differentiation?",
"opts": [
"Tinted glasses",
"Anti-reflection coated glasses",
"Prism glasses",
"Telescopic glasses"
]
},
{
"n": 8,
"stem": "A patient has a cylindrical prescription for astigmatism correction which reads -1.25 / -2.00 x 180. What do the numbers represent?",
"opts": [
"Sphere, cylinder, axis",
"Cylinder, sphere, axis",
"Axis, sphere, cylinder",
"Cylinder, axis, sphere"
]
},
{
"n": 9,
"stem": "Which of the following statements on ocular physiology is NOT TRUE?",
"opts": [
"The blind spot in the retina is associated with the optic disc",
"The aqueous humor is produced by the ciliary body",
"Rod cells are primarily responsible for scotopic vision",
"The ganglion cell layer contains photoreceptor cells"
]
},
{
"n": 10,
"stem": "Which of the following systemic diseases and ocular manifestations do not match?",
"opts": [
"Uveitis : Sarcoidosis",
"Scleritis : Arthritis",
"Keratitis: Anemia",
"Cataract : Diabetes"
]
},
{
"n": 11,
"stem": "Pemala, 55-year-old male presents to you with sudden, painless vision loss in one eye. Fundus examination reveals a cherry-red spot in the macula. Which condition is most likely?",
"opts": [
"Central retinal artery occlusion",
"Retinitis pigmentosa",
"Retinal detachment",
"Glaucoma"
]
},
{
"n": 12,
"stem": "“With movement” in retinoscopy without the working distance is seen in all EXCEPT",
"opts": [
"Myopia of more than +1.50D",
"Myopia of less than +1.50D.",
"Emmetropia",
"Hypermetropia"
]
},
{
"n": 13,
"stem": "The primary goal of low vision rehabilitation is to",
"opts": [
"Completely restore normal vision",
"Provide optical corrections for refractive errors",
"Maximize functional vision and enhance independence",
"Prevent the progression of visual impairment"
]
},
{
"n": 14,
"stem": "A patient has a visual acuity of 20/100. If the patient can read a letter at a distance of 20 feet that a person with normal vision can read at 100 feet, what is the patient's visual acuity in decimal notation?",
"opts": [
"0.20",
"0.50",
"1.00",
"2.00"
]
},
{
"n": 15,
"stem": "Which type of cataract is characterized by white, wedge-shaped opacities that start from the periphery of the lens and progress toward the center?",
"opts": [
"Zonular cataract",
"Cortical cataract",
"Nuclear cataract",
"Lamellar cataract"
]
},
{
"n": 16,
"stem": "In a Humphrey visual field test report, what does the term \"Mean Deviation\" represent?",
"opts": [
"The average difference between the patient's visual field and a normal visual field.",
"The overall field loss in decibels (dB) across the visual field.",
"The average sensitivity of the central visual field.",
"The mean duration of the visual field test."
]
},
{
"n": 17,
"stem": "Presbyopia is a common age-related vision condition. What is the primary cause of presbyopia?",
"opts": [
"Lens opacification",
"Corneal irregularities",
"Loss of lens flexibility",
"Retinal degeneration"
]
},
{
"n": 18,
"stem": "In ophthalmic dispensing, which of the following abbreviation is INCORRECT?",
"opts": [
"PD: Pupillary distance",
"ARC: Anti-reflective coating",
"HVD: Horizontal visible distance",
"PAL: Progressive addition lenses"
]
},
{
"n": 19,
"stem": "In the SRK formula, which additional constant is used to fine-tune the IOL power calculation based on surgeon-specific outcomes and equipment?",
"opts": [
"A-constant",
"B-constant",
"L-constant",
"K-constant"
]
},
{
"n": 20,
"stem": "In the Snellen chart, if a person reads the line of letters corresponding to \"6/60\" with one eye and \"6/12\" with the other eye, what is the term for this difference in visual acuity between the eyes?",
"opts": [
"Binocular rivalry",
"Aniseikonia",
"Dichoptic imbalance",
"Monocular discordance"
]
},
{
"n": 21,
"stem": "Which assistive technology device is designed to convert printed text into synthesized speech for individuals with low vision?",
"opts": [
"Braille display",
"Screen magnifier",
"Tactile graphics embosser",
"Optical character recognition (OCR) system"
]
},
{
"n": 22,
"stem": "Scleral contact lenses are effective for managing dry eye symptoms due to their ability to:",
"opts": [
"Increase corneal sensitivity",
"Decrease tear production",
"Trap a reservoir of saline against the cornea",
"Cause further irritation to the ocular surface"
]
},
{
"n": 23,
"stem": "Which factor is crucial when fitting progressive addition lenses to ensure optimal comfort and visual performance?",
"opts": [
"Prescription strength only",
"Pupil size only",
"Frame style and size",
"Age of the patient only"
]
},
{
"n": 24,
"stem": "What type of lens aberration can cause blurriness and distortion in the peripheral areas of a progressive addition lens?",
"opts": [
"Coma",
"Spherical aberration",
"Chromatic aberration",
"Oblique astigmatism"
]
},
{
"n": 25,
"stem": "What percentage of congenital nasolacrimal duct obstruction typically resolve without intervention as the infant grows?",
"opts": [
"Less than 10%",
"Approximately 25%",
"Approximately 50%",
"More than 75%"
]
},
{
"n": 26,
"stem": "What is the term for the phenomenon where a prism causes a shift in perceived object position due to the bending of light?",
"opts": [
"Prismatic aberration",
"Prismatic dispersion",
"Prismatic effect",
"Prismatic shift"
]
},
{
"n": 27,
"stem": "Sympathetic ophthalmoplegia is often caused by damage to the sympathetic nerve pathways, usually due to:",
"opts": [
"Excessive UV exposure",
"Infections like conjunctivitis",
"Ocular injury or trauma",
"Nasolacrimal duct obstruction"
]
},
{
"n": 28,
"stem": "Which ophthalmic drug is often used to prevent infection in contact lens wearers and treat bacterial conjunctivitis?",
"opts": [
"Mast cell stabilizers",
"Antiviral agents",
"Antibiotics",
"Steroids"
]
},
{
"n": 29,
"stem": "Which of the following statements is NOT true regarding ophthalmic epidemiology in Bhutan?",
"opts": [
"Bhutan was declared ‘Trachoma Free’ in 2022",
"Cataract is still the leading cause of visual impairment",
"There was a 33% reduction in the prevalence of blindness between 2009 and 2018",
"The most common cause of visual impairment in school children is refractive error"
]
},
{
"n": 30,
"stem": "The Ishihara color blindness test is a widely used test that assesses a person's ability to distinguish:",
"opts": [
"Blue and yellow colors",
"Red and green colors",
"Black and white colors",
"Red and blue color"
]
}
]"""
FIX = {}
KEY = {
    1: ("a", "Modulus = stiffness: how the lens flexes and drapes on the cornea."), 2: ("b", "Fluorescein angiography uses IV fluorescein dye."),
    5: ("b", "Bioptic telescope."), 6: ("d", "Age-related macular degeneration."), 8: ("a", "Sphere / cylinder × axis."), 9: ("d", "Photoreceptors are in the outer retina, not the ganglion cell layer."),
    10: ("c", "Keratitis is not a typical manifestation of anaemia."), 11: ("a", "CRAO: sudden painless loss with a cherry-red spot."), 13: ("c", "Maximise functional vision and independence."),
    14: ("a", "20/100 = 0.20."), 15: ("b", "Cortical cataract (spoke-like/ wedge opacities)."), 16: ("a", "Mean deviation: average departure from age-matched normal sensitivity."),
    17: ("c", "Loss of lens flexibility (accommodation)."), 18: ("c", "HVD is not a standard dispensing abbreviation (horizontal visible iris diameter is HVID)."), 19: ("a", "A-constant."),
    21: ("d", "OCR with speech output."), 22: ("c", "A saline reservoir bathes the cornea."), 23: ("c", "Frame size/ style and fitting height matter."), 24: ("d", "Unwanted peripheral astigmatism."),
    25: ("d", "Over 75% (about 90%) resolve by 1 year."), 26: ("c", "Prismatic effect."), 28: ("c", "Antibiotics."), 30: ("b", "Red-green deficiency."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "A complete third (oculomotor) nerve palsy typically causes", ["ptosis with the eye turned 'down and out'", "inability to abduct the eye only", "inability to depress the adducted eye only", "lid retraction"], "a",
            "Unopposed lateral rectus and superior oblique pull the eye down and out; levator palsy causes ptosis, often with a dilated pupil."),
    new_mcq(2, T, "In rigid gas-permeable lens fitting, a lens fitted steeper than the flattest K produces", ["apical clearance (central fluorescein pooling)", "apical touch (central dark area)", "no tear lens", "a negative tear lens"], "a",
            "Steep fit: central pooling; flat fit: central touch."),
    new_mcq(3, T, "For a low-vision patient troubled by glare outdoors, the most useful simple aid is", ["filter/ tinted absorptive lenses", "a stronger reading addition", "a Fresnel prism", "a hand magnifier"], "a",
            "Absorptive filters reduce glare and can improve contrast."),
    new_mcq(4, T, "In retinoscopy, 'with' movement of the reflex indicates that the far point is", ["behind the examiner (hyperopia, emmetropia or low myopia)", "between the examiner and the patient (higher myopia)", "exactly at the peephole (neutral)", "inside the eye only in astigmatism"], "a",
            "With movement: far point beyond the examiner; against: between examiner and eye."),
    new_mcq(5, T, "A significant difference in refractive error between the two eyes is called", ["anisometropia", "aniseikonia", "presbyopia", "emmetropia"], "a",
            "Anisometropia (e.g. ≥1-2 D) can cause amblyopia; aniseikonia is unequal image size."),
    new_mcq(6, T, "Sympathetic ophthalmia is a bilateral granulomatous uveitis that follows", ["penetrating injury or surgery to one eye", "excessive UV exposure", "bacterial conjunctivitis", "nasolacrimal duct obstruction"], "a",
            "Exposure of uveal antigens after penetrating trauma triggers autoimmune inflammation in both eyes."),
    new_mcq(7, T, "The commonest cause of avoidable blindness worldwide (and in Bhutan) is", ["cataract", "trachoma", "glaucoma", "diabetic retinopathy"], "a",
            "Cataract remains the leading cause of blindness; uncorrected refractive error is the leading cause of visual impairment."),
    saq(1, T, "What are the grades of binocular vision? Briefly describe them. (5 marks)",
        [("Worth's grades: I simultaneous macular perception (seeing two dissimilar images at once)", 1.5), ("II fusion (combining similar images into one; motor and sensory fusion, fusional amplitude)", 1.5), ("III stereopsis (depth perception from retinal disparity); tests (synoptophore, Worth 4 dot, TNO/ Titmus)", 2)],
        "Worth's three grades: Grade I - simultaneous macular perception: the ability to perceive two dissimilar images (e.g. a bird and a cage on the synoptophore) at the same time, one with each eye. Grade II - fusion: the ability to combine two similar images, each seen by one eye, into a single percept (sensory fusion), and to maintain it as the eyes move (motor fusion, measured as fusional range). Grade III - stereopsis: the highest grade, perceiving depth from the slight horizontal disparity of the images in the two eyes; tested with Titmus/ TNO tests (measured in seconds of arc)."),
    saq(2, T, """Perform the following calculations.
a) Convert the prescription to spherical equivalent: -2.00/-1.00 x 90. (1 mark)
b) Transpose to minus cylinder: +1.50/+1.50 x 80. (1 mark)
c) Calculate the contact lens prescription for -6.00/-3.00 x 180 assuming the vertex distance of 12 mm. (3 marks)""",
        [("a) SE = sphere + cyl/2 = -2.00 + (-0.50) = -2.50 DS", 1), ("b) +3.00/-1.50 x 170", 1),
         ("c) Meridians -6.00 (180) and -9.00 (90); Fc = F/(1 - dF): -6.00 → -5.60, -9.00 → -8.12; CL Rx ≈ -5.50/-2.50 x 180 (or -5.62/-2.50 x 180)", 3)],
        """a) Spherical equivalent = sphere + half the cylinder = -2.00 + (-1.00/2) = -2.50 DS.
b) New sphere = sum of sphere and cylinder = +3.00; change the cylinder sign = -1.50; rotate the axis by 90° = 170. Answer: +3.00/-1.50 x 170.
c) Principal meridians: -6.00 D along 180 and -9.00 D along 90. Effective power at the cornea Fc = F/(1 - dF) with d = 0.012 m: -6.00/(1 + 0.072) = -5.60 D; -9.00/(1 + 0.108) = -8.12 D. Contact lens prescription ≈ -5.60/-2.52 x 180, rounded to -5.50/-2.50 x 180 (a toric lens; a spherical lens of the spherical equivalent may be considered if acuity is acceptable)."""),
    saq(3, T, "With a help of diagram, briefly describe the boxing system in ophthalmic dispensing. (5 marks)",
        [("Lens shape enclosed in a rectangle (box) with horizontal and vertical tangents", 1.5), ("Terms: horizontal box length (A), vertical depth (B), distance between lenses (DBL), boxed centre, frame PD = A + DBL, datum line, effective diameter", 2), ("Labelled diagram; use for centration/ decentration and lens size", 1.5)],
        "In the boxing system each lens shape is enclosed in a rectangle formed by horizontal and vertical tangents to its edges. Measurements: A - horizontal box length (lens width); B - vertical box depth; DBL - distance between lenses (bridge size) at the nasal box lines; the boxed (geometric) centre is where the diagonals of the box meet; the datum (horizontal centre) line passes through the midpoints; frame PD (distance between box centres) = A + DBL; ED - effective diameter, twice the longest radius from the boxed centre. Uses: frame marking (e.g. 52□18), calculating decentration (frame PD - patient's PD)/2 and the minimum blank size. A labelled diagram shows two boxes, A, B, DBL, centres and datum line.", issues=DRAW),
    saq(4, T, "Write a short note on signs and symptoms of anterior uveitis. (5 marks)",
        [("Symptoms: pain (ciliary), redness, photophobia, lacrimation, blurred vision", 2), ("Signs: circumcorneal (ciliary) flush, keratic precipitates, aqueous cells and flare, hypopyon, miosis/ sluggish pupil, posterior synechiae (irregular pupil), iris nodules, low or high IOP", 3)],
        "Anterior uveitis (iritis/ iridocyclitis) is inflammation of the iris and ciliary body. Symptoms: dull aching eye pain (worse on focusing), redness, photophobia, watering and blurred vision. Signs: circumcorneal (ciliary) congestion; keratic precipitates on the corneal endothelium (fine or 'mutton-fat' in granulomatous types); cells and flare in the anterior chamber (graded on slit lamp), hypopyon in severe cases; small, sluggish pupil (miosis) and posterior synechiae giving an irregular pupil; iris nodules (Koeppe, Busacca) in granulomatous disease; intraocular pressure usually low but may rise."),
]
C1 = """CASE I
A 39-year-old man working as a welder in a ferrosilicon industry in Pasakha presented to your eye outpatient department (OPD) for a routine follow-up. The patient had a history of being diagnosed with bilateral corneal dystrophy at the age of 25. He underwent penetrating keratoplasty in the right eye 5 years ago with no procedures done in the left eye.
Ophthalmic examination (OD / OS): uncorrected distance VA 6/60 / 2/60; retinoscopy -1.50/-6.25 x 50 / dull reflex; best corrected VA (pinhole) 6/24 / 5/60; VA at 40 cm N18 / N36; IOP (applanation) 18 mmHg / 16 mmHg; OCT: OD CDR 0.7, rest normal / OS not visible.
The patient wants PKP in the left eye but the eye bank has no cornea due to lack of donors."""
C2 = """CASE II
A 10-year-old male child was brought to you with a complaint of redness and mild pain in the left eye with a small nodular growth on the temporal limbus for 2 weeks. She had no complaint of discharge or itching of her eyes. The child was not using any refractive correction. On examination (OD / OS): uncorrected distance VA 20/30 / 20/200; dry retinoscopy -0.75 DS / -8.50 DS; BCVA 20/20 / 20/80; wet retinoscopy -0.75 DS / -8.00 DS."""
Q += case("optom2023", 1, T, C1, issues=DRAW, items=[
    ("(i) What is corneal dystrophy? What are the different types of corneal dystrophy? (3)\n(ii) What is penetrating keratoplasty? List down three indications of penetrating keratoplasty. (3)", 6,
     [("(i) Inherited, bilateral, usually symmetric, non-inflammatory progressive corneal opacities; types by layer - epithelial/ subepithelial (Meesmann, map-dot-fingerprint), stromal (granular, lattice, macular), endothelial (Fuchs, PPCD, CHED)", 3),
      ("(ii) Full-thickness corneal transplant replacing diseased cornea with donor cornea; indications - corneal opacity/ scar, keratoconus, dystrophies, bullous keratopathy, failed graft, perforation/ non-healing ulcer (therapeutic)", 3)],
     "(i) Corneal dystrophies are inherited, usually bilateral and symmetrical, non-inflammatory conditions in which abnormal material accumulates in the cornea, causing progressive opacity. Types by layer: epithelial and subepithelial (epithelial basement membrane/ map-dot-fingerprint, Meesmann), Bowman layer (Reis-Bücklers), stromal (granular, lattice, macular) and endothelial (Fuchs endothelial dystrophy, posterior polymorphous, congenital hereditary endothelial dystrophy). (ii) Penetrating keratoplasty is a full-thickness corneal transplant in which the patient's diseased central cornea is replaced by a donor cornea. Indications: visually significant corneal scars and opacities (including dystrophies), advanced keratoconus, pseudophakic bullous keratopathy/ endothelial failure, failed previous graft, and therapeutic grafts for perforation or non-healing infective ulcers."),
    ("(iii) Write in detail regarding history taking and ophthalmic examination as follow-up for this patient. (8)", 8,
     [("History: visual symptoms, graft rejection signs (redness, pain, photophobia, decreased vision - RSVP), medication use (steroid drops) and compliance, work/ welding exposure and eye protection, systemic history, family history", 3),
      ("Examination: VA (distance/ near, pinhole), refraction/ keratometry/ topography, slit lamp - graft clarity, sutures, rejection lines, KPs, epithelial defects, neovascularisation; IOP (steroid glaucoma), fundus/ OCT disc (CDR 0.7 - glaucoma suspect), visual fields, left eye assessment/ B-scan", 5)],
     "History: change in vision; symptoms of graft rejection - redness, sensitivity to light, pain and decreased vision (RSVP); use of and compliance with topical steroids and other drops; sutures and previous visits; occupational exposure (welding arc, sparks, metal dust) and use of protective eyewear; systemic diseases and medicines; family history of dystrophy. Examination: distance and near visual acuity with pinhole and best correction; refraction, keratometry and corneal topography (high post-graft astigmatism); slit lamp of the graft - clarity, edges, sutures (loose or broken), epithelial defects, endothelial rejection line, keratic precipitates, stromal oedema, vascularisation, recurrence of dystrophy; anterior chamber; IOP by applanation (steroid-induced or post-PKP glaucoma), optic disc assessment and OCT RNFL - the CDR of 0.7 makes him a glaucoma suspect, so perform visual fields; specular microscopy/ endothelial count if available; left eye: slit lamp grading of opacity and B-scan ultrasound since the fundus is not visible."),
    ("(iv) As an optometrist, what specialized services would you offer to help the patient? Describe in detail. (6)\n(v) What is the type of astigmatism in the right eye? Draw a ray diagram to show the type of astigmatism. (4)", 10,
     [("(iv) Rigid gas-permeable/ scleral contact lenses for irregular post-PKP astigmatism; spectacle correction; low vision aids for near/ distance; protective eyewear for welding; counselling, follow-up, referral/ coordination with eye bank", 6),
      ("(v) -1.50/-6.25 x 50: both meridians myopic (-1.50 and -7.75) → compound myopic astigmatism, oblique; diagram - both focal lines in front of retina", 4)],
     "(iv) Fit rigid gas-permeable or scleral contact lenses to neutralise the high, irregular post-keratoplasty astigmatism and improve vision beyond spectacles; provide the best spectacle correction (including a near addition); low-vision assessment and aids (magnifiers, good lighting) for the poorly seeing left eye and near work; prescribe occupational protective eyewear with welding filters and safety lenses; counsel about graft rejection signs and regular follow-up; coordinate with the ophthalmologist and eye bank for the left eye. (v) -1.50/-6.25 x 50 gives principal meridian powers of -1.50 D and -7.75 D - both myopic, so it is compound myopic astigmatism (oblique axis). Ray diagram: both focal lines (from the two principal meridians) fall in front of the retina, with the circle of least confusion also in front.", ),
    ("(vi) List three causes of dull reflex during retinoscopy and possible ways to troubleshoot it. (6)\n(vii) Does the patient fall under the low vision category? Define low vision. (3)", 9,
     [("(vi) Causes: media opacity (corneal scar/ dystrophy, cataract, vitreous haemorrhage), high refractive error, small pupil; troubleshooting - dilate pupil, use trial lenses to find neutral (high power), move closer/ radical retinoscopy, autorefractor/ keratometry, subjective refraction", 6),
      ("(vii) Low vision (WHO): BCVA in better eye <6/18 to ≥3/60 (or field <10°) despite treatment/ correction; patient's better eye 6/24 → yes, moderate visual impairment/ low vision", 3)],
     "(vi) Causes of a dull reflex: media opacities (corneal scarring or dystrophy, as in his left eye; cataract; vitreous haemorrhage), very high refractive error, and a small pupil. Troubleshooting: dilate the pupil; place high plus or minus trial lenses to find a brighter reflex and the neutral point; work closer to the eye (radical retinoscopy); use keratometry/ autorefractor; rely on subjective refraction, pinhole and potential acuity tests; refer for B-scan if the fundus is not visible. (vii) Low vision (WHO) is visual acuity in the better eye of less than 6/18 but equal to or better than 3/60, or a visual field of less than 10° from fixation, after best treatment and correction, with the potential to use vision for tasks. His better eye's best-corrected acuity is 6/24, so yes, he falls in the low-vision (moderate visual impairment) category."),
    ("(viii) Write down the working principle of applanation tonometry. (5)\n(ix) What is OCT? What are the different types of OCT? (3)\n(x) List the common ocular injuries among construction workers in Bhutan? (4)\n(xi) What are the potential causes of poor harvest of cornea in Bhutan? How can we overcome it? (5)", 17,
     [("(viii) Imbert-Fick law: P = F/A; Goldmann flattens 3.06 mm diameter area where corneal rigidity and tear surface tension cancel; force in grams × 10 = mmHg; fluorescein semicircles aligned (inner edges touch)", 5), ("(ix) Non-invasive cross-sectional imaging using low-coherence interferometry; types: time-domain, spectral/ Fourier-domain, swept-source; anterior segment OCT", 3),
      ("(x) Foreign bodies (corneal/ metal), chemical injuries (cement/ lime), welding arc/ UV keratitis (photokeratitis), blunt trauma, penetrating injuries, lacerations", 4), ("(xi) Causes: cultural/ religious beliefs about the body after death, low awareness, few eye bank facilities/ staff, lack of legal framework/ hospital retrieval programme; solutions - awareness with religious leaders, pledge campaigns, hospital cornea retrieval programme, training, legislation, import/ partnerships", 5)],
     "(viii) Goldmann applanation tonometry is based on the Imbert-Fick law (P = F/A): pressure inside a thin-walled sphere equals the force needed to flatten an area divided by that area. A flat-tipped probe flattens a 3.06 mm diameter area of the cornea, at which the corneal rigidity and the tear-film surface tension cancel each other; with fluorescein and cobalt-blue light two semicircles are seen and the dial is turned until their inner edges just touch; the force in grams × 10 gives IOP in mmHg (thick or thin corneas and post-PKP corneas affect accuracy). (ix) OCT is a non-invasive imaging method that produces high-resolution cross-sections of the retina, optic nerve and anterior segment using low-coherence light interferometry. Types: time-domain OCT, spectral-domain (Fourier-domain) OCT, swept-source OCT; also anterior-segment OCT and OCT angiography. (x) Construction workers: corneal and conjunctival foreign bodies (metal, stone, wood), chemical burns from cement and lime, welding arc eye (UV photokeratitis) and burns from sparks, blunt trauma (hyphaema, orbital fractures) and penetrating injuries/ lacerations. (xi) Poor cornea harvest in Bhutan: cultural and religious beliefs about keeping the body intact after death and the 49-day rites, low public awareness of eye donation, few trained eye bank staff and facilities, no systematic hospital cornea retrieval programme or clear legal framework. Solutions: awareness campaigns with religious leaders and media, pledge drives, hospital-based retrieval programmes with grief counselling, training of eye bank technicians, supportive legislation, and partnerships with foreign eye banks for imported tissue."),
])
Q += case("optom2023", 2, T, C2, issues=DRAW, items=[
    ("(i) What is the most probable diagnosis for the child complaint? (2)\n(ii) What are the differential diagnosis of red eyes? How would you confirm your diagnosis in this case? (8)", 10,
     [("(i) Nodular episcleritis (or phlyctenular keratoconjunctivitis) of the left eye", 2), ("(ii) Differentials: conjunctivitis, scleritis, phlycten, pinguecula (inflamed), keratitis, uveitis, acute glaucoma, subconjunctival haemorrhage, foreign body; confirmation - slit lamp, phenylephrine 2.5-10% blanching test (episcleritis blanches, scleritis does not), mobility of nodule, tenderness, fluorescein, history/ systemic workup, TB/ Mantoux if phlycten", 8)],
     "(i) Most probable: nodular episcleritis of the left eye (a localised, mildly painful red nodule at the temporal limbus without discharge or itching); phlyctenular conjunctivitis is the main alternative in a child. (ii) Differential diagnosis of red eye: conjunctivitis (bacterial, viral, allergic - discharge, itching), episcleritis, scleritis (severe boring pain, deep violaceous redness), phlyctenulosis, inflamed pinguecula, keratitis/ corneal ulcer, anterior uveitis, acute angle-closure glaucoma, subconjunctival haemorrhage and foreign body. Confirmation: slit-lamp examination (nodule is mobile over the sclera in episcleritis; check cornea with fluorescein, anterior chamber for cells); instil 2.5-10% phenylephrine - episcleral vessels blanch in episcleritis but not in scleritis; check tenderness; ask about atopy, systemic illness; for phlycten consider Mantoux test and chest X-ray for tuberculosis."),
    ("(iii) Describe the management and follow-up plan for this child in detail. (10)", 10,
     [("Red eye: lubricants, cold compress, topical mild steroid/ NSAID under ophthalmologist supervision, review in 1-2 weeks, monitor IOP if steroids", 4), ("Refractive: cycloplegic refraction; full/ near-full correction OS (anisometropia -8.00 vs -0.75), consider contact lens for anisometropia, amblyopia therapy (patching OD/ penalisation), regular follow-up (every 1-3 months), fundus exam for myopic changes", 4),
      ("Myopia control and education: atropine 0.01-0.05%, outdoor time, near work breaks; school/ parent counselling, annual review", 2)],
     "Red eye: reassure; lubricating drops and cold compresses; if symptomatic, a short course of a mild topical steroid or NSAID prescribed and monitored by the ophthalmologist (check IOP if steroids are used); review in 1-2 weeks and refer if it worsens or recurs. Refractive error: cycloplegic refraction (done - wet retinoscopy -8.00 DS in OS); because of high anisometropia (-0.75 vs -8.00) prescribe optical correction - ideally a contact lens for the left eye (or balanced spectacles) to reduce aniseikonia; treat anisometropic amblyopia (BCVA 20/80) with full-time correction then occlusion of the better right eye (2-6 hours/day) or atropine penalisation, with follow-up every 1-3 months; dilated fundus examination of the left eye for myopic degeneration and peripheral retinal lesions. Myopia control: low-dose atropine (0.01-0.05%), myopia-control spectacle or contact lenses, more outdoor time and less near work; educate parents and school; review at least every 6 months."),
    ("(iv) With the help of a diagram explain the working principle of a retinoscope. (4)\n(v) Convert the uncorrected visual acuity in meter notation. (2)", 6,
     [("(iv) Light projected into eye, reflected from retina; observer watches reflex movement as streak moves - with/ against/ neutral; neutralise with lenses; far point principle; working distance correction; diagram", 4), ("(v) OD 20/30 = 6/9; OS 20/200 = 6/60", 2)],
     "(iv) The retinoscope projects a beam of light (spot or streak) into the patient's eye through the pupil; light reflected from the retina is seen by the examiner through the peephole as a red reflex. As the streak is moved across the pupil, the reflex moves with the streak if the patient's far point is behind the examiner, against it if the far point lies between the examiner and the eye, and fills the pupil (neutral) when the far point coincides with the peephole. Lenses are added until neutrality; subtracting the working distance (e.g. 1.50 D at 67 cm) gives the refractive error. Diagram: light source, mirror, peephole, patient's eye and reflected rays. (v) OD 20/30 = 6/9; OS 20/200 = 6/60."),
    ("(vi) Draw a labeled diagram to show the potential changes visible in the fundus of the left eye. (5)\n(vii) Would the child be able to wear the spectacle comfortably if you prescribed the full wet retinoscopy prescription? Why? (3)\n(viii) Would you recommend LASIK for this patient? Why? (3)", 11,
     [("(vi) High myopia fundus: tessellated (tigroid) fundus, temporal crescent/ peripapillary atrophy, tilted disc, posterior staphyloma, lacquer cracks, Fuchs spot, chorioretinal atrophy, lattice degeneration", 5), ("(vii) No - anisometropia ~7.25 D causes aniseikonia (image size difference ~1.5-2% per dioptre), diplopia/ discomfort, prismatic imbalance; contact lens preferred", 3),
      ("(viii) No - age 10 (below 18), refraction not stable/ progressing myopia, amblyopia; LASIK for adults with stable refraction ≥1 year", 3)],
     "(vi) Labelled diagram of a highly myopic fundus: tessellated (tigroid) fundus, temporal myopic crescent and peripapillary atrophy, tilted/ oval disc, posterior staphyloma, lacquer cracks, Fuchs spot at the macula, patches of chorioretinal atrophy and peripheral lattice degeneration. (vii) Probably not: the difference between the eyes (about 7.25 D) causes aniseikonia - unequal image sizes of roughly 1-2% per dioptre in spectacles - and unequal prismatic effects when looking away from the optical centres, giving discomfort, headache and possibly diplopia; a contact lens for the left eye (or partial correction) is better tolerated. (viii) No: LASIK is not done in children - the refraction is still changing (progressing myopia), the eye is still growing, there is amblyopia to treat, and LASIK requires age 18 or older with stable refraction for at least a year."),
    ("(ix) What advice would you give to the parents to halt/slow the progression of myopia? (5)\n(x) List down cycloplegic drugs commonly used along with its tonus allowance deduction recommended for post-cycloplegic refraction. (3)\n(xi) Recommend strategies for early detection of refractive error in children. (5)", 13,
     [("(ix) Outdoor time ≥2 h/day, limit screens/ near work with breaks (20-20-20), good lighting and posture, regular eye checks, wear prescribed correction, myopia-control options (low-dose atropine, DIMS/ orthokeratology/ myopia-control contact lenses)", 5),
      ("(x) Atropine 1% - deduct about 1.00 D; cyclopentolate 1% - about 0.50-0.75 D; homatropine 2% - about 0.50 D; tropicamide - minimal (0-0.25 D)", 3), ("(xi) School vision screening, screening at preschool/ immunisation visits, training teachers/ health workers, red reflex testing in infants, awareness campaigns, referral pathways, regular check-ups for children with family history", 5)],
     "(ix) Spend at least 2 hours a day outdoors; limit screen time and continuous near work, with regular breaks (20-20-20 rule) and good lighting and posture; keep reading distance at least 30 cm; wear the prescribed correction; have eye examinations every 6 months; consider myopia-control treatments - low-dose atropine drops, myopia-control spectacle lenses or contact lenses, orthokeratology. (x) Atropine 1% (ointment, longest action) - deduct about 1.00 D; homatropine 2% - about 0.50 D; cyclopentolate 1% - about 0.50-0.75 D; tropicamide 1% - little or no allowance. (xi) Strategies: routine school vision screening (e.g. through school health programmes) with referral pathways; screening at preschool and immunisation/ child health visits; red reflex checks in infants; training teachers and health workers to detect signs (squinting, holding books close, poor performance); awareness campaigns for parents; extra checks for children with a family history of high refractive error, and affordable spectacles for those identified."),
])
PATTERN = STANDARD
