"""ME Technical Paper III (Subject Specialisation Paper), Optometry, BCSE 2021 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2025 Optometry paper (the latest), so it is ADDED to the pattern.
The paper printed 31 MCQs: an extra question numbered "9" ("pie in the sky" field defect) sits between questions 7 and 8.
It is kept and stored as MCQ 31. Part I keeps the latest layout's 30 MCQs (24 real + 6 new).
Repeats (already in the bank; recorded as 2021 appearances, not loaded again and not padded):
- Short answer 1 (advice to a parent on controlling the progression of a 9-year-old's -3.00 D myopia) = 2023 Case II (ix)
  and 2025 Case I Q3 (interventions to slow myopia progression), so Part II has 3 short answers here.
- Case I Q8 (working principle of retinoscopy with a diagram) = 2023 Case II (iv) and 2025 Case I Q12.
- Case II Q10 (optical and non-optical low vision devices for age-related macular disease) = 2025 Case II Q3.
Re-marking to keep each case at 50: Case I (Q8 dropped, 5 marks) Q1 2 -> 3, Q3 3 -> 4, Q6 3 -> 4, Q9 5 -> 6, Q10 5 -> 6;
Case I Q4 a)/b) are shown as (i) 7 and (ii) 8 in one 15-mark question. Case II (Q10 dropped, 7 marks) Q1 2 -> 3,
Q3 3 -> 4, Q4 2 -> 3, Q5 3 -> 4, Q6 5 -> 6, Q7 5 -> 6, Q8 (i) 3 and (ii) 2 -> 3 and 3.
Kept although similar to live questions: Case I Q7 (convert feet to metre notation - different data from 2023), Case I Q9
(cycloplegics, duration and indications - 2023 asked for tonus allowance), Case I Q10 (role of the optometrist in the
school eye health programme - 2022 asked to elaborate on the programme as part of community ophthalmology), MCQ 20
(Prentice's rule, +5 D lens) and MCQ 28 (telescope power) - same skills as 2025 items but different numbers.
Case data read from the PDF: the Case II visual acuities were printed as spreadsheet dates ("Jun-48", "May-60",
"24-Jun"); they are given here as 6/48, 5/60, 6/24 and 6/48 (please check). Case I OS retinoscopy "+1.00.00" is given as
+1.00. Case II left eye refraction printed "-2.50/0.75 x 90" is given as -2.50/-0.75 x 90.
Replaced by new MCQs (marked new): 4 (prosthetic eye materials - none of the options is the usual PMMA; hydroxyapatite is
an orbital implant), 10 (the instrument in the photo, a black paddle marked "25cm" with two discs, could not be
identified with confidence - expert to check; question and figure left out), 14 (residual astigmatism, dimple veiling,
lens flexure and ptosis can all occur with RGP lenses - no right option), 19 (none of the options gives the
Kubler-Ross order denial, anger, bargaining, depression, acceptance), 21 (the stem does not say where the rash is, so
trigeminal and facial nerve are both possible), 24 (fibrin glue reduces discomfort and, in trials, recurrence - two
right options), 25 (the ratio depends on the indirect lens used - about 15x vs 2-5x). Seven left out, six new: the
paper's extra MCQ brings Part I back to 30.
MCQ tidy-ups: 2 (wording), 3 ("Ayclovir"), 13 ("does not depends"), 17 ("mm of HG"), 31 ("Myer's Loop").
No figures. Drawing answers (spectacle parts) are sketched on paper and uploaded as photos.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Optometry): BCSE 2021, batch 1"
GROUP_TAG = "optom2021"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "optometry"
ADDS_TO_PAPER = True  # 2025 is the latest Optometry paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Optometry"

MCQ = r"""[
{
"n": 1,
"stem": "With regard to pin-hole, which one of the following statements is FALSE?",
"opts": [
"Too small a pinhole can affect vision through interference.",
"The vision through the pinhole is usually worse in patients with macular disease.",
"It may allow presbyopic patients to read comfortably without optical correction.",
"Failure of the vision to improve to 6/6 with pinhole indicates the presence of macular disease."
]
},
{
"n": 2,
"stem": "The contact lens seems loose and rides high while blinking on slit lamp examination. With the diameter constant, altering which of the following parameters would we obtain an optimal fit?",
"opts": [
"BOZR decrease",
"Lens thickness increase",
"Peripheral optic zone decrease",
"Oxygen permeability increase"
]
},
{
"n": 3,
"stem": "Which of the following drugs acts by inhibiting protein synthesis of micro-organism?",
"opts": [
"Ciprofloxacin",
"Chloramphenicol",
"Natamycin",
"Acyclovir"
]
},
{
"n": 4,
"stem": "The materials used in making prosthetic eye is",
"opts": [
"Plasters of Paris",
"Hydroxy-appetites",
"Alginates",
"Borro-sillicates"
]
},
{
"n": 5,
"stem": "The prism used in the slit lamp to make the inverted image erect is",
"opts": [
"Internal doubling prism",
"Porro Abbe prism",
"Integrated Fresnel Prism",
"Reflective polyhedral prism"
]
},
{
"n": 6,
"stem": "The most important symptom differentiating orbital cellulitis from panophthalmitis is",
"opts": [
"Vision",
"Pain",
"Redness",
"Swelling"
]
},
{
"n": 7,
"stem": "“Cotton wool spots” as seen in diabetic retinopathy lies in which layer of retina?",
"opts": [
"Internal Limiting Membrane",
"Nerve fiber layer",
"Outer Plexiform Layer",
"Pigment Epithelial layer"
]
},
{
"n": 8,
"stem": "A 7-year-old boy presents to you with a complaint of intense itching and discomfort. On slit lamp examination, conjunctival congestion and mild chemosis was noted. The most probable diagnosis is",
"opts": [
"Adenoviral conjunctivitis",
"Vernal keratoconjunctivitis",
"Bacterial conjunctivitis",
"Chlamydial conjunctivitis"
]
},
{
"n": 9,
"stem": "The clinical presentation of BRVO is most often seen in ___________________ retina.",
"opts": [
"supero-nasal",
"infero-nasal",
"infero-temporal",
"supero-temporal"
]
},
{
"n": 10,
"stem": "The instrument shown below is used to",
"opts": [
"measure IPD.",
"measure HVID.",
"perform objective refraction.",
"perform fundoscopy."
]
},
{
"n": 11,
"stem": "A one month old baby is diagnosed with a unilateral anterior polar cataract that is approximately 1.5 mm in diameter. The most appropriate initial management is",
"opts": [
"Close observation",
"Lensectomy",
"Lensectomy with intraocular implant",
"Lensectomy with aphakic contact lens"
]
},
{
"n": 12,
"stem": "The most common type of astigmatism found in patients with oculocutaneous albinism is",
"opts": [
"with the rule astigmatism.",
"against the rule astigmatism.",
"oblique astigmatism.",
"mixed astigmatism."
]
},
{
"n": 13,
"stem": "The prescription of presbyopia glasses does not depend on",
"opts": [
"age of the patient.",
"occupation of the patient.",
"educational status of the patient.",
"ocular refractive state of the patient."
]
},
{
"n": 14,
"stem": "Which one of the following is NOT a possible complication of the RGP contact lens?",
"opts": [
"Residual refractive error",
"Dimple veiling",
"Lens flexure",
"Ptosis"
]
},
{
"n": 15,
"stem": "In Bruckner test, the affected eye",
"opts": [
"shines with dull, red reflex.",
"shines with bright, red reflex.",
"shines with dim, yellow reflex.",
"shines with bright, yellow reflex."
]
},
{
"n": 16,
"stem": "The new global targets for eye care by 2030 adopted by the 74 th World Health Assembly is to achieve",
"opts": [
"30% increase in effective coverage of refractive errors and a 40% increase in effective coverage of cataract surgery.",
"40 % increase in effective coverage of refractive errors and a 30% increase in effective coverage of cataract surgery.",
"25% increase for both effective coverage of refractive errors and effective coverage of cataract surgery.",
"30% increase for both effective coverage of refractive errors and effective coverage of cataract surgery."
]
},
{
"n": 17,
"stem": "In GAT, 4D of corneal astigmatism bring about the change in IOP error by",
"opts": [
"1 mm of Hg",
"2 mm of Hg",
"3 mm of Hg",
"4 mm of Hg"
]
},
{
"n": 18,
"stem": "Intraocular lens power is increased if",
"opts": [
"corneal curvature increases and axial length increases.",
"corneal curvature increases and axial length decreases.",
"corneal curvature decreases and axial length decreases.",
"corneal curvature decreases and axial length increases."
]
},
{
"n": 19,
"stem": "Due to an acquired retinal disease, a person's visual condition was so worse that he is diagnosed to fall under low vision criteria. He undergoes a sequential psychological process in the order of",
"opts": [
"denial, anger, depression, bargaining, acceptance.",
"denial, bargaining, anger, depression, acceptance.",
"denial, bargaining, anger, acceptance, finding meaning.",
"denial, anger, bargaining, acceptance, depression."
]
},
{
"n": 20,
"stem": "The prismatic effect when a +5Ds lens is decentered by 10mm is __________ prism dioptre.",
"opts": [
"2",
"5",
"10",
"50"
]
},
{
"n": 21,
"stem": "A 65-year-old woman presented with a history of pain, tingling of the skin and erythema. This was followed by a vesicular rash in 18 hours later which became pustules over the next 2 days. The pustules dried out over the next 7 days and by day 12 most had crusted. Most of the crusts had fallen by week 3. Which cranial nerve is involved in this presentation?",
"opts": [
"Oculomotor nerve",
"Trigeminal nerve",
"Facial nerve",
"Optic nerve"
]
},
{
"n": 22,
"stem": "The illuminance of the room while using computer should be",
"opts": [
"50-100 lux",
"100-200 lux",
"300-500 lux",
"500-700 lux"
]
},
{
"n": 23,
"stem": "Age-related macular degeneration (ARMD) is responsible for which type of visual field defect?",
"opts": [
"Central",
"Peripheral",
"Bitemporal hemianopia",
"Binasal hemianopia"
]
},
{
"n": 24,
"stem": "For pterygium surgery, fibrin glue could be preferred over vicryl suture for which of following reasons?",
"opts": [
"Less chance of recurrence",
"Less chance of graft dislocation",
"Less postoperative discomfort to patient",
"Cheaper than vicryl suture surgery"
]
},
{
"n": 25,
"stem": "Direct ophthalmoscopy magnification of the image in comparison to indirect type is _______________ times.",
"opts": [
"2",
"3",
"5",
"6"
]
},
{
"n": 26,
"stem": "Which of the following combinations of extraocular muscles and its function is correct?",
"opts": [
"Superior rectus: adduction",
"Superior oblique: extortion",
"Inferior rectus: abduction",
"Inferior oblique: intortion"
]
},
{
"n": 27,
"stem": "With regard to the contact lens, which of the following statements is NOT TRUE?",
"opts": [
"Prism ballast is the most common stabilization technique used in soft toric lenses.",
"Fluorescein stain is useful in assessing the fitting of soft contact lenses.",
"Piggyback lenses are used to treat keratoconus.",
"ACT technology is used in Rose K lenses."
]
},
{
"n": 28,
"stem": "A low vision child sitting in the front row requires a minimum visual acuity of 6/12 to see the blackboard. The child has a best corrected visual acuity of 6/60. What telescopic magnification is required for the child to be able to read on the blackboard?",
"opts": [
"3x",
"4x",
"5x",
"6x"
]
},
{
"n": 29,
"stem": "All of the following are risk factors for primary open-angle glaucoma, EXCEPT",
"opts": [
"Family history of glaucoma",
"High myopia",
"Hypertension",
"Young age"
]
},
{
"n": 30,
"stem": "The most visually disabling type of cataract is",
"opts": [
"Cortical cataract",
"Nuclear cataract",
"Posterior sub capsular cataract",
"Anterior capsular cataract"
]
},
{
"n": 31,
"stem": "“Pie in the sky defect” in the visual field is seen when a lesion affects",
"opts": [
"medullary optic lamina of optic radiation.",
"visuopsychic peristriate area 18.",
"dorsolateral aspect of optic tract.",
"Meyer's loop."
]
}
]"""

KEY = {
    1: ("d", "Failure to improve with a pinhole can also be due to amblyopia, media opacity or optic nerve disease, not only macular disease."),
    2: ("a", "A loose, high-riding lens is too flat: steepen it by decreasing the back optic zone radius."),
    3: ("b", "Chloramphenicol binds the 50S ribosomal subunit and blocks bacterial protein synthesis."),
    5: ("b", "A Porro (Porro-Abbe) prism system in the slit lamp microscope erects the inverted image."),
    6: ("a", "Vision is lost early in panophthalmitis but is usually preserved in orbital cellulitis."),
    7: ("b", "Cotton wool spots are microinfarcts of the retinal nerve fibre layer."),
    8: ("b", "Intense itching in a young boy with conjunctival congestion and chemosis suggests vernal keratoconjunctivitis."),
    9: ("d", "Branch retinal vein occlusion is most common in the supero-temporal quadrant."),
    11: ("a", "A small (under 3 mm) anterior polar cataract is usually not visually significant: observe and manage refraction/ amblyopia."),
    12: ("a", "High with-the-rule astigmatism is the most common type in albinism."),
    13: ("c", "The near addition depends on age, refractive state and working distance (occupation), not on educational status."),
    15: ("b", "In the Bruckner test the deviated or more ametropic eye shows the brighter red reflex."),
    16: ("b", "WHA74 (2021) targets for 2030: a 40% increase in effective refractive error coverage and a 30% increase in effective cataract surgical coverage."),
    17: ("a", "Goldmann tonometry reading is off by about 1 mmHg for every 4 D of corneal astigmatism."),
    18: ("c", "SRK: P = A - 2.5L - 0.9K, so a flatter cornea (lower K) and a shorter eye need a stronger IOL."),
    20: ("b", "Prentice's rule: P = c (cm) x F = 1 x 5 = 5 prism dioptres."),
    22: ("c", "About 300-500 lux is recommended for computer work - brighter rooms cause glare on the screen."),
    23: ("a", "AMD damages the macula, causing a central scotoma with preserved peripheral vision."),
    26: ("a", "Superior rectus elevates, intorts and adducts; superior oblique intorts and inferior oblique extorts."),
    27: ("b", "Fluorescein is absorbed by soft lenses, so it is not used to assess soft lens fit (it is used for RGP lenses)."),
    28: ("c", "Magnification = 60/12 = 5x."),
    29: ("d", "POAG risk rises with age; young age is not a risk factor."),
    30: ("c", "Posterior subcapsular cataract lies on the visual axis and causes the most glare and near-vision disability."),
    31: ("d", "A lesion of Meyer's loop (temporal lobe) causes a contralateral superior homonymous quadrantanopia ('pie in the sky')."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "Custom-made ocular prostheses (artificial eyes) are most commonly made of",
            ["Polymethyl methacrylate (PMMA)", "Silicone hydrogel", "Hydroxyapatite", "Crown glass"], "a",
            "Modern custom artificial eyes are made of PMMA acrylic; hydroxyapatite is used for the orbital implant, not the prosthesis."),
    new_mcq(2, T, "In an emmetropic eye, the fundus image seen with a direct ophthalmoscope is magnified about",
            ["2 times", "5 times", "15 times", "60 times"], "c",
            "Direct ophthalmoscopy gives about 15x magnification (60 D / 4); indirect ophthalmoscopy gives only about 2-5x."),
    new_mcq(3, T, "3 and 9 o'clock corneal staining is a complication typically associated with",
            ["Rigid gas-permeable contact lenses", "Daily disposable soft lenses", "Spectacles with high-index lenses", "Punctal plugs"], "a",
            "Peripheral 3 and 9 o'clock staining comes from drying at the edge of RGP lenses (poor blinking, edge lift)."),
    new_mcq(4, T, "In the WHO (ICD-11) classification of visual impairment, presenting distance visual acuity worse than 3/60 in the better eye is",
            ["Mild visual impairment", "Moderate visual impairment", "Severe visual impairment", "Blindness"], "d",
            "ICD-11: worse than 6/12 mild, worse than 6/18 moderate, worse than 6/60 severe, worse than 3/60 blindness."),
    new_mcq(5, T, "In herpes zoster ophthalmicus, vesicles on the tip of the nose (Hutchinson's sign) mean a high risk of eye involvement because they show involvement of the",
            ["Nasociliary nerve", "Frontal nerve", "Lacrimal nerve", "Maxillary nerve"], "a",
            "The nasociliary nerve supplies both the tip of the nose and the eye (cornea, uvea)."),
    new_mcq(6, T, "Which technique gives the lowest recurrence rate after excision of a primary pterygium?",
            ["Bare sclera excision alone", "Excision with conjunctival autograft", "Topical steroid drops without surgery", "Lubricant drops only"], "b",
            "Conjunctival autografting markedly reduces recurrence compared with bare sclera excision."),
    saq(2, T, "Describe the parts of a spectacle with the help of a diagram.",
        [("Labelled diagram of a spectacle frame (front and side view)", 1),
         ("Front: rims/ eyewires holding the lenses, bridge (with nose pads and pad arms), end-pieces/ lugs, hinges", 1.5),
         ("Sides/ temples: butt end, shank (body), bend, earpiece/ tip (types: hockey-end, curl/ cable, library)", 1),
         ("Lenses (optical centre, prescription) and frame measurements (boxing system: lens width A, depth B, distance between lenses/ bridge size DBL, temple length)", 1.5)],
        """A spectacle has two main parts: the lenses and the frame that holds them in front of the eyes. (Diagram: front view showing two rims joined by a bridge, with end-pieces and hinges on each side; side view showing a temple with its butt end, shank, bend and earpiece.)
Front: rims (eyewires) - hold the lenses (full-rim, semi-rimless/ supra with a nylon cord, or rimless with screws/ drilled lenses); bridge - joins the two rims and rests on the nose (keyhole, saddle or pad bridge); nose pads and pad arms - adjustable pads that spread the weight on the sides of the nose; end-pieces (lugs) - the outer parts of the front where the temples attach; hinges - joints that let the temples fold (screw or spring hinges).
Sides (temples): butt end (joined to the hinge), shank (body), bend (over the ear), and earpiece or tip; types - hockey-end (straight back), curl/ cable (wraps round the ear, for children and sports), library (straight).
Lenses: carry the prescription; the optical centre must sit in front of the pupil (centration with the PD and fitting height).
Measurements (boxing system): lens width (A), lens depth (B), distance between lenses (DBL, bridge size), and temple length - printed on the frame, e.g. 52□18-140."""),
    saq(3, T, "Write a short note on ophthalmia neonatorum and its management.",
        [("Definition: conjunctivitis in the first 28 days (month) of life; notifiable/ blinding (corneal ulcer, perforation)", 1),
         ("Causes and onset: chemical (silver nitrate, first 24-48 h); Neisseria gonorrhoeae (2-5 days, hyperacute purulent, corneal perforation risk); Chlamydia trachomatis (5-14 days, commonest); HSV (1-2 weeks); other bacteria", 1.5),
         ("Diagnosis: conjunctival swab - Gram stain, culture, PCR/ immunofluorescence for chlamydia", 0.5),
         ("Treatment: frequent saline irrigation; gonococcal - single dose ceftriaxone 25-50 mg/kg IV/IM (max 125 mg); chlamydial - oral erythromycin 50 mg/kg/day in 4 doses for 14 days; HSV - IV acyclovir; treat mother and partner", 1.5),
         ("Prevention: antenatal screening and treatment of STIs, clean delivery, prophylaxis at birth (povidone-iodine 2.5%, erythromycin 0.5% or tetracycline 1% ointment)", 0.5)],
        """Ophthalmia neonatorum is conjunctivitis occurring in the first 28 days (first month) of life, usually acquired from the mother's birth canal. It can cause corneal ulceration, perforation and blindness.
Causes (with usual onset): chemical - silver nitrate prophylaxis, first 24-48 hours, mild and self-limiting; Neisseria gonorrhoeae - 2-5 days, hyperacute, copious purulent discharge, lid swelling, high risk of corneal ulcer and perforation; Chlamydia trachomatis - 5-14 days, the most common cause, mucopurulent discharge, may be associated with pneumonia; herpes simplex - 1-2 weeks, may cause keratitis and systemic infection; other bacteria (Staphylococcus, Streptococcus, Haemophilus).
Diagnosis: conjunctival swabs for Gram stain (Gram-negative intracellular diplococci in gonorrhoea), culture and sensitivity, and PCR or immunofluorescence for chlamydia.
Management: frequent irrigation with sterile saline to remove discharge; gonococcal - ceftriaxone 25-50 mg/kg IV or IM as a single dose (maximum 125 mg), with admission and corneal monitoring; chlamydial - oral erythromycin 50 mg/kg/day in 4 divided doses for 14 days (topical alone is not enough because of systemic spread); herpetic - IV acyclovir; non-specific bacterial - broad-spectrum topical antibiotic. Treat the mother and her partner, and refer to an ophthalmologist urgently.
Prevention: antenatal screening and treatment of sexually transmitted infections, clean delivery, and prophylaxis at birth - povidone-iodine 2.5%, erythromycin 0.5% or tetracycline 1% eye ointment."""),
    saq(4, T, "Define the following terms in relation to visual science.\na) Avoidable blindness (2.5 marks)\nb) Interference (2.5 marks)",
        [("a) Blindness that could have been prevented or treated with known, affordable interventions (treatable: cataract, uncorrected refractive error; preventable: trachoma, vitamin A deficiency, onchocerciasis, glaucoma, diabetic retinopathy, ROP); about 75-80% of blindness", 2.5),
         ("b) Interference: superposition of two or more coherent light waves giving a resultant intensity; in phase - constructive (bright), out of phase by half a wavelength - destructive (dark); examples - anti-reflection coatings, Young's fringes, colours of thin films, interferometry/ OCT", 2.5)],
        """a) Avoidable blindness is blindness that could have been prevented or cured with known, cost-effective interventions. It is either treatable (curable) - e.g. cataract and uncorrected refractive error - or preventable - e.g. trachoma, vitamin A deficiency (xerophthalmia), onchocerciasis, glaucoma, diabetic retinopathy and retinopathy of prematurity detected early. About three-quarters (75-80%) of the world's blindness is avoidable, which is the basis of VISION 2020 and WHO eye health programmes.
b) Interference is the phenomenon in which two or more coherent light waves (same wavelength, constant phase difference) overlap and combine, so that the resulting intensity depends on their phase difference. When the crests coincide (path difference a whole number of wavelengths) they reinforce each other - constructive interference (bright); when a crest meets a trough (path difference half a wavelength) they cancel - destructive interference (dark). Examples in visual science: anti-reflection lens coatings (a quarter-wavelength film), colours of soap films and oil, Young's double-slit fringes, interferometric acuity testing, and optical coherence tomography (OCT)."""),
]
C1 = """Case I
You are appointed as an optometrist at one of the regional referral hospitals. During your clinical practice, a 17-year-old girl studying in class 12 is referred to you from a district hospital with complaints of blurred vision not improving with refraction. Her class teacher had told the father that his daughter was having difficulty in copying words from the blackboard. On examination, the following was noted (OD / OS):
- PVA: 20/200 / 20/80
- Dry retinoscopy: +1.75/-5.50 x 180 / +1.00/-1.50 x 180
- BCVA at PMT: 6/18 / 6/9"""
C2 = """Case II
During your clinical practice, a 64-year-old retired teacher visits you with a complaint of blurring of distance vision. He has been under medication for type II diabetes for the past 16 years, and his present HbA1c is 7.6%. He had cataract surgery in the right eye 8 years ago. An ophthalmologist had treated the left eye with an ophthalmic laser and told him that the visual prognosis in the left eye is poor. Ophthalmic examination revealed the following (right eye / left eye):
- UDVA: 6/48 / 5/60
- Objective refraction: -2.50/-0.75 x 90 (dull reflex) / -2.50/-0.75 x 90
- BCVA: 6/24 / 6/48
- Posterior segment (dilated): not visible clearly, grade II diabetic retinopathy noted / proliferative diabetic retinopathy noted"""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("optom2021", 1, T, C1, items=[
    it("1. What are the probable causes of vision not improving even after refractive correction?", 3,
       [("Amblyopia: meridional (astigmatic) and anisometropic amblyopia in the right eye from uncorrected high astigmatism", 1),
        ("Corneal causes: keratoconus/ irregular astigmatism (irregular cylinder that spectacles cannot fully correct), corneal scar", 1),
        ("Others: inaccurate refraction (needs cycloplegic/ subjective refinement), media opacity, macular/ optic nerve disease, malingering", 1)],
       "1. Amblyopia - meridional (astigmatic) amblyopia from long-standing uncorrected high astigmatism (-5.50 D) in the right eye, and anisometropic amblyopia because the right eye has much more astigmatism than the left. 2. Corneal causes - keratoconus or other irregular astigmatism, which spectacles cannot fully correct; corneal scarring. 3. Other causes - an inaccurate or incomplete refraction (needs subjective refinement and cycloplegic refraction), media opacity (cataract), macular or optic nerve disease, or non-organic visual loss (malingering)."),
    it("2. What other ophthalmic investigations would you perform for the patient and why?", 5,
       [("Keratometry and corneal topography/ tomography (Pentacam): regular vs irregular astigmatism, inferior steepening, keratoconus indices", 1.5),
        ("Slit lamp: Vogt's striae, Fleischer ring, corneal thinning/ scarring; retinoscopy reflex (scissors reflex, oil-droplet); pachymetry", 1),
        ("Cycloplegic and subjective refraction with pinhole; RGP over-refraction to see if vision improves", 1),
        ("Amblyopia/ binocular work-up: crowded acuity, cover test, stereopsis, Worth 4-dot; fundus examination/ OCT macula; pupils (RAPD), colour vision, visual fields if indicated", 1.5)],
       "1. Keratometry and corneal topography or tomography (e.g. Pentacam) - to show whether the astigmatism is regular (with-the-rule) or irregular, and to detect keratoconus (inferior steepening, asymmetric bow-tie, thinning, posterior elevation). 2. Slit lamp examination and pachymetry - Vogt's striae, Fleischer ring, corneal thinning or scarring, Munson's sign. 3. Careful retinoscopy (scissors or oil-droplet reflex suggests keratoconus), cycloplegic refraction to remove accommodation, and subjective refinement with a pinhole test; a trial RGP lens over-refraction - if vision improves greatly with an RGP lens, the cause is corneal irregularity. 4. Amblyopia and binocular vision assessment - crowded acuity, cover test, stereopsis, Worth four-dot test. 5. Fundus examination and OCT of the macula and optic disc, pupil reactions (RAPD), colour vision, and visual fields if a posterior cause is suspected - to rule out retinal or optic nerve disease."),
    it("3. How would you check whether the patient is malingering?", 4,
       [("Look for inconsistencies: acuity at different distances (moving chart closer, mirror), behaviour/ navigation vs claimed vision", 1),
        ("Fogging test: plus lens/ high cylinder before the 'good' eye or both - if she still reads lines, vision is better than claimed", 1),
        ("Binocular tests that need good vision: stereopsis (Titmus/ TNO), prism dissociation/ base-out prism test, duochrome with polarised/ red-green glasses, Worth 4-dot", 1),
        ("Objective tests: optokinetic drum/ OKN, mirror test, pupils (no RAPD), VEP/ electrophysiology, OCT normal", 1)],
       "Look for inconsistency between her claimed vision and her behaviour (moving about, reading signs), and test with methods that do not rely on her honesty: 1. Vary the test distance - halve the distance to the chart (vision should double) or use a mirror; malingerers often give the same line at all distances. 2. Fogging test - put a high plus lens or a high cylinder in front of the better eye while the trial frame appears to correct both; if she reads well, the reading came from the 'poor' eye. 3. Binocular tests - stereoacuity (fine stereopsis needs good vision in both eyes), red-green duochrome or polarised charts (each eye sees different letters), base-out prism test, Worth four-dot. 4. Plano lens test - 'strong' lenses that are actually plano improve her reading. 5. Objective tests - optokinetic nystagmus drum, mirror tracking, normal pupils and fundus, OCT, and visual evoked potentials. Results that are normal or inconsistent suggest non-organic visual loss; counsel gently, as there may be stress or a reason behind it."),
    it("4. What would be your diagnosis, management and follow-up if:\n(i) the keratometric reading was between 43 D and 45 D in both eyes? (7 marks)\n(ii) the keratometric reading was between 52 D and 57 D in both eyes? (8 marks)", 15,
       [("(i) K normal (corneal astigmatism ~2 D OD): diagnosis - high with-the-rule (compound hyperopic) astigmatism OD with meridional/ anisometropic amblyopia; lenticular/ residual astigmatism contributes", 2),
        ("(i) Management: full cylindrical correction in spectacles (or toric soft/ RGP lenses - reduce aniseikonia), adaptation advice; amblyopia therapy even at 17 (occlusion/ patching 2-6 h, near tasks, perceptual learning/ dichoptic therapy); counselling on prognosis; seat in front of class", 3.5),
        ("(i) Follow-up: 4-6 weekly acuity checks during therapy, then 6-12 monthly refraction", 1.5),
        ("(ii) K 52-57 D: diagnosis - bilateral keratoconus (moderate/ severe, Amsler-Krumeich stage 2-3), asymmetric, worse OD; confirm with topography and pachymetry", 2),
        ("(ii) Management: stop eye rubbing, treat allergy; corneal collagen cross-linking to halt progression (young, progressive); visual rehabilitation with RGP/ Rose K/ hybrid/ scleral lenses; ICRS; keratoplasty (DALK/ PK) if CL intolerance or scarring", 4),
        ("(ii) Follow-up: topography/ pachymetry every 3-6 months to detect progression; CL fit reviews; watch for hydrops", 2)],
       """(i) K readings 43-45 D are normal, showing about 2 D of regular corneal astigmatism. Diagnosis: high regular with-the-rule astigmatism (compound hyperopic astigmatism) in the right eye, with the rest of the cylinder from the lens (lenticular), causing meridional and anisometropic amblyopia; the left eye has mild astigmatism. Management: give the full cylindrical correction after cycloplegic and subjective refinement, worn full time; explain that the new glasses may feel strange at first (adaptation); consider toric soft or RGP contact lenses if anisometropia causes discomfort or aniseikonia; start amblyopia treatment even at 17 years (some improvement is still possible) - part-time occlusion of the left eye for 2-6 hours a day with near tasks, or perceptual learning/ dichoptic (binocular) therapy; advise her to sit in the front of the class and inform the teacher. Follow-up: every 4-6 weeks while treating amblyopia (acuity and compliance), then every 6-12 months for refraction.
(ii) K readings 52-57 D are very steep. Diagnosis: bilateral keratoconus (moderate to advanced, Amsler-Krumeich stage 2-3), asymmetric and worse in the right eye; confirm with corneal topography or tomography, pachymetry (thinning) and slit lamp signs. Management: stop eye rubbing and treat any allergic eye disease; refer to a cornea specialist for corneal collagen cross-linking (riboflavin + UVA) to stop progression, because she is young and the disease is likely to progress; give visual rehabilitation with rigid gas-permeable lenses (keratoconic designs such as Rose K), piggyback, hybrid or scleral lenses, since spectacles cannot correct irregular astigmatism; intracorneal ring segments in selected cases; keratoplasty (DALK or penetrating keratoplasty) if she cannot tolerate contact lenses or has central scarring. Screen family members. Follow-up: topography and pachymetry every 3-6 months to detect progression (more often after cross-linking), regular contact lens checks, and urgent review for sudden pain and loss of vision (acute hydrops)."""),
    it("5. List the pre-fitting assessment required for rigid gas-permeable contact lenses.", 5,
       [("History: reason/ motivation, occupation, hobbies, previous CL wear, allergies, systemic disease (diabetes, thyroid, pregnancy), medicines, hygiene", 1),
        ("Refraction and VA; keratometry/ topography (corneal shape, astigmatism, keratoconus)", 1),
        ("Measurements: HVID, pupil size in bright and dim light, palpebral aperture, lid position and tension", 1),
        ("Tear film: TBUT, Schirmer, tear meniscus; blink rate and completeness", 1),
        ("Slit lamp: lids/ lashes (blepharitis), conjunctiva (papillae), cornea (staining, scars, neovascularisation), corneal sensitivity; exclude contraindications", 1)],
       """1. History - reason for wanting lenses and motivation, occupation and environment (dust, screens), hobbies/ sports, previous contact lens experience, ocular and systemic history (allergy, dry eye, diabetes, thyroid disease, pregnancy), medications (antihistamines, contraceptives, isotretinoin) and ability to handle lenses and maintain hygiene.
2. Refraction and visual acuity (spectacle prescription, vertex distance for powers above 4 D).
3. Keratometry and corneal topography - corneal curvature, amount and type of astigmatism, keratoconus or other irregularity.
4. Measurements - horizontal visible iris diameter (HVID), pupil size in normal and dim light, palpebral aperture height, lid position relative to the limbus and lid tension.
5. Tear film assessment - tear break-up time, Schirmer test, tear meniscus height; blink rate and completeness.
6. Slit lamp examination - lids and lashes (blepharitis, meibomian gland dysfunction), conjunctiva (papillae, pinguecula), cornea (staining, scars, vascularisation), and corneal sensitivity.
7. Exclude contraindications - active infection or inflammation, severe dry eye, poor hygiene or compliance."""),
    it("6. What is dry retinoscopy? How is it different from wet retinoscopy?", 4,
       [("Dry (static) retinoscopy: objective refraction without cycloplegic drugs, accommodation relaxed by distance fixation/ fogging", 1),
        ("Wet (cycloplegic) retinoscopy: after cycloplegic drops (cyclopentolate, atropine) paralyse accommodation", 1),
        ("Differences: wet reveals latent hyperopia and true refraction in children/ accommodative esotropia; needs tonus allowance; pupil dilated (aberrations), blur and photophobia for hours/ days, takes longer; dry is quick, no drug side-effects, prescription closer to what the patient accepts", 2)],
       """Dry retinoscopy (static retinoscopy without drugs) is objective refraction done without cycloplegic drops; the patient looks at a distant target (often with fogging) to relax accommodation.
Wet retinoscopy (cycloplegic retinoscopy) is done after instilling cycloplegic drops (cyclopentolate 1%, atropine 1%, homatropine) that paralyse accommodation.
Differences: (1) Accommodation - active (may be controlled only partly) in dry; paralysed in wet, so wet reveals latent hyperopia and the full refractive error; essential in children, accommodative esotropia, pseudomyopia and inconsistent results. (2) Allowance - after wet retinoscopy a tonus allowance is deducted (about 0.5-1 D for atropine) and a post-mydriatic test (PMT) is done before prescribing; dry needs only the working-distance allowance. (3) Pupil - normal size in dry; dilated in wet, which allows a view of the fundus but adds peripheral aberrations. (4) Practicality - dry is quick, with no side-effects; wet takes longer and causes blurred near vision and glare for hours (cyclopentolate) or days (atropine), with possible drug reactions."""),
    it("7. Convert the presenting visual acuity of the patient from feet to metre notation.", 2,
       [("OD 20/200 = 6/60", 1), ("OS 20/80 = 6/24", 1)],
       "Metre notation = 6/(6 x denominator / 20). OD: 20/200 = 6/60. OS: 20/80 = 6/24."),
    it("8. Describe the different types of cycloplegics, their duration of action and their indications.", 6,
       [("Atropine 1% (ointment/ drops): action up to 7-14 days; young children (under 5-6 years), accommodative esotropia, amblyopia penalisation, uveitis", 1.5),
        ("Cyclopentolate 0.5-1%: 12-24 hours; drug of choice for routine cycloplegic refraction in children and young adults", 1.5),
        ("Homatropine 2%: 1-3 days; uveitis/ iritis, refraction if atropine not tolerated", 1),
        ("Tropicamide 0.5-1%: 4-6 hours; mainly mydriasis for fundus examination, weak cycloplegia in adults", 1),
        ("Scopolamine (hyoscine) 0.25%: 3-7 days; when allergic to atropine, uveitis", 1)],
       """Cycloplegics are antimuscarinic drugs that paralyse the ciliary muscle (and dilate the pupil):
1. Atropine 1% (drops or ointment) - the strongest; maximum effect in 2-3 days of use; action lasts 7-14 days. Indications: cycloplegic refraction in young children (under about 5-6 years) and in accommodative esotropia/ high hyperopia; penalisation therapy for amblyopia; uveitis (relieves pain, prevents synechiae); low-dose atropine (0.01-0.05%) for myopia control.
2. Cyclopentolate 0.5-1% - onset 30-60 minutes, lasts 12-24 hours. Indication: routine cycloplegic refraction in children and young adults (the drug of choice).
3. Homatropine 2% - lasts 1-3 days. Indications: uveitis and iritis; refraction when atropine is not tolerated.
4. Tropicamide 0.5-1% - onset 20-30 minutes, lasts 4-6 hours; weak cycloplegia. Indications: dilating the pupil for fundus examination; cycloplegic refraction in adults.
5. Scopolamine (hyoscine) 0.25% - lasts 3-7 days. Indications: alternative when allergic to atropine; uveitis."""),
    it("9. What is the role of an optometrist in the school eye health programme?", 6,
       [("Planning and training: work with Ministry of Health/ Education; train teachers and health coordinators to screen vision (Snellen/ E chart, 6/9 or 6/12 referral)", 1.5),
        ("Screening and examination: vision screening, refraction (cycloplegic where needed), detection of squint, amblyopia, colour vision defects, allergic/ infective eye disease, vitamin A deficiency", 1.5),
        ("Correction and referral: prescribe and dispense affordable spectacles, low vision aids; refer to ophthalmologist for pathology; follow-up and spectacle compliance", 1.5),
        ("Education and records: eye health education (outdoor time for myopia, screen time, injuries, hygiene), classroom lighting/ seating advice, data and reporting", 1.5)],
       """1. Planning and coordination - work with the health and education ministries, school health coordinators and the district hospital to plan screening every year (priority ages, e.g. new entrants and grade-wise rounds).
2. Training - train teachers and school health coordinators to do basic vision screening with a Snellen or E chart and to refer children with acuity worse than 6/9-6/12, squint, or other complaints.
3. Screening and examination - check visual acuity, do objective and subjective (cycloplegic where needed) refraction, binocular vision and squint tests, colour vision, and a basic anterior segment examination to detect conjunctivitis, allergy, trachoma, vitamin A deficiency and injuries.
4. Correction - prescribe and dispense affordable, well-fitted spectacles (polycarbonate), encourage wearing and check compliance; low vision assessment and aids for visually impaired children.
5. Referral - refer children with pathology, amblyopia or squint needing surgery, cataract or retinal disease to the ophthalmologist, and follow them up.
6. Health education - teach children, teachers and parents about eye care: outdoor time and limited screen time to slow myopia, proper reading distance and lighting, eye safety and prevention of injuries, hygiene, and diet.
7. School environment - advise on classroom lighting, board contrast and seating of children with low vision.
8. Records and research - keep data on screening, spectacle compliance and referrals for planning and reporting."""),
])
Q += case("optom2021", 2, T, C2, items=[
    it("1. What is the most probable reason for blurred vision in the right eye?", 3,
       [("Posterior capsular opacification (after-cataract) in the pseudophakic right eye: dull retinoscopy reflex and hazy fundus view 8 years after surgery", 2),
        ("Contributing: diabetic retinopathy/ diabetic macular oedema and refractive change (myopic shift)", 1)],
       "The most probable reason is posterior capsular opacification (PCO, 'after-cataract') in the right eye: it had cataract surgery 8 years ago, and now the retinoscopy reflex is dull and the fundus cannot be seen clearly, which points to opacity of the posterior capsule behind the IOL. Diabetic retinopathy (possible diabetic macular oedema) and the uncorrected refractive error also contribute, which is why vision improves only to 6/24."),
    it("2. Briefly describe the grades and management of diabetic retinopathy.", 10,
       [("No apparent DR: annual screening; control blood sugar (HbA1c < 7%), BP, lipids", 1),
        ("Mild NPDR (microaneurysms only): 9-12 monthly review; systemic control", 1.5),
        ("Moderate NPDR (more than microaneurysms - dot/ blot haemorrhages, hard exudates, cotton wool spots, less than severe): review 3-6 monthly", 1.5),
        ("Severe NPDR (4-2-1 rule: haemorrhages in 4 quadrants, venous beading in 2, IRMA in 1): 2-4 monthly review, consider early PRP", 2),
        ("PDR (NVD/ NVE, vitreous/ preretinal haemorrhage, tractional RD): PRP laser, anti-VEGF, vitrectomy for non-clearing haemorrhage/ tractional detachment", 2),
        ("Diabetic macular oedema (any stage): anti-VEGF injections (first line for centre-involving), focal/ grid laser, intravitreal steroids; low vision care", 2)],
       """Grades (International Clinical DR Severity Scale/ ETDRS) and management:
1. No apparent retinopathy - annual dilated fundus screening; good control of blood glucose (HbA1c below about 7%), blood pressure and lipids, stop smoking.
2. Mild non-proliferative DR (NPDR) - microaneurysms only; review every 9-12 months; systemic control.
3. Moderate NPDR - more than microaneurysms (dot and blot haemorrhages, hard exudates, cotton wool spots) but less than severe; review every 3-6 months.
4. Severe NPDR - the 4-2-1 rule: intraretinal haemorrhages in all 4 quadrants, venous beading in 2 or more quadrants, or IRMA in 1 or more quadrant; review every 2-4 months, consider early panretinal photocoagulation (PRP), especially if follow-up is uncertain or the patient has type 2 diabetes.
5. Proliferative DR (PDR) - new vessels on the disc (NVD) or elsewhere (NVE), preretinal or vitreous haemorrhage, fibrovascular proliferation and tractional retinal detachment; treat with PRP laser and/or anti-VEGF injections; vitrectomy for non-clearing vitreous haemorrhage or tractional detachment involving the macula.
6. Diabetic macular oedema (can occur at any stage) - centre-involving oedema: intravitreal anti-VEGF (bevacizumab, ranibizumab, aflibercept) first line, intravitreal steroids in selected cases; non-centre-involving clinically significant oedema: focal/ grid laser.
For all grades: patient education, systemic control with the physician, regular screening, and refraction and low vision rehabilitation for residual visual loss."""),
    it("3. List the risk factors for diabetic retinopathy.", 4,
       [("Long duration of diabetes (most important - he has 16 years) and poor glycaemic control (high HbA1c - 7.6%)", 1.5),
        ("Hypertension, dyslipidaemia, diabetic nephropathy/ proteinuria", 1.5),
        ("Others: pregnancy, puberty, anaemia, smoking, obesity, rapid tightening of glucose control, cataract surgery (can worsen DR/ DMO)", 1)],
       "1. Duration of diabetes - the most important factor (he has had diabetes for 16 years). 2. Poor glycaemic control - high HbA1c (his is 7.6%). 3. Hypertension. 4. Dyslipidaemia (high cholesterol and triglycerides - linked with hard exudates and macular oedema). 5. Diabetic nephropathy/ proteinuria. 6. Pregnancy and puberty. 7. Anaemia, smoking and obesity. 8. Cataract surgery and rapid tightening of glucose control can worsen existing retinopathy or macular oedema. 9. Type 1 diabetes and genetic factors."),
    it("4. Does the patient need laser treatment in the right eye? If yes, name the type of laser.", 3,
       [("Yes - for posterior capsular opacification", 1), ("Nd:YAG laser posterior capsulotomy (1064 nm, photodisruption); PRP is not needed for grade II (non-proliferative) DR unless it progresses or macular oedema develops", 2)],
       "Yes. The right eye most probably has posterior capsular opacification, which is treated with a neodymium:YAG (Nd:YAG, 1064 nm) laser posterior capsulotomy - the laser makes an opening in the opacified capsule, which should improve vision and the view of the fundus. After capsulotomy, a dilated fundus examination is done to grade the retinopathy properly; panretinal (argon/ PASCAL) laser is not needed for grade II non-proliferative retinopathy unless it progresses to severe NPDR/ PDR, and macular oedema would be treated with anti-VEGF or focal laser."),
    it("5. What kind of cataract surgery would the patient have had in the right eye? What are the types of cataract surgery?", 4,
       [("An extracapsular procedure with a posterior chamber IOL - MSICS or phacoemulsification (or ECCE) - because PCO can only form when the posterior capsule is left", 1.5),
        ("Types: ICCE (whole lens with capsule removed; aphakia), ECCE (large incision, nucleus expressed), MSICS (manual small incision, sutureless tunnel), phacoemulsification (ultrasound, 2-3 mm incision, foldable IOL), femtosecond laser-assisted (FLACS)", 2.5)],
       "He would have had an extracapsular type of surgery with a posterior chamber intraocular lens - most probably manual small incision cataract surgery (MSICS) or phacoemulsification (or conventional ECCE) - because posterior capsular opacification can only develop when the posterior capsule is left in the eye. Types of cataract surgery: 1. Intracapsular cataract extraction (ICCE) - the whole lens with its capsule is removed (cryoextraction), leaving the eye aphakic (thick glasses or anterior chamber IOL); now rarely done. 2. Extracapsular cataract extraction (ECCE) - a large (10-12 mm) incision, the nucleus is expressed and the cortex aspirated, leaving the posterior capsule; sutures needed. 3. Manual small incision cataract surgery (MSICS) - a 6-7 mm self-sealing scleral tunnel, sutureless; widely used in Bhutan and South Asia. 4. Phacoemulsification - the nucleus is broken up with ultrasound through a 2-3 mm corneal incision and a foldable IOL inserted. 5. Femtosecond laser-assisted cataract surgery (FLACS)."),
    it("6. 'The patient is a potential referral to the low vision clinic.' Give justifications to support this statement.", 6,
       [("Best corrected VA in the better eye is 6/24 (worse than 6/18) - meets the WHO definition of low vision/ moderate visual impairment (worse than 6/18 to 3/60 in the better eye)", 2),
        ("Irreversible/ progressive disease: PDR in the left eye with poor prognosis after laser; DR in the right eye; vision not improved to normal with refraction", 2),
        ("Functional needs: difficulty with distance tasks (and reading, mobility), retired teacher's daily activities; can benefit from magnifiers, telescopes, lighting, contrast, training and counselling", 2)],
       "1. Visual acuity: his best corrected acuity is 6/24 in the right eye and 6/48 in the left. The better eye is worse than 6/18, which meets the WHO definition of low vision (moderate visual impairment: best corrected VA in the better eye worse than 6/18 down to 3/60, or a field of less than 10 degrees, after standard treatment). 2. Irreversible and progressive disease: the left eye has proliferative diabetic retinopathy already treated with laser, and the ophthalmologist says its prognosis is poor; the right eye also has diabetic retinopathy, which may progress (and laser itself can reduce fields and night vision). Refraction does not restore normal vision. 3. Function: his blurred distance vision (and probably reading and mobility in dim light) affects daily activities, reading, recognising faces and independence. A low vision clinic can assess his functional needs and give optical aids (magnifiers, telescopes, high adds), non-optical aids (lighting, contrast, large print), training and counselling, so he can make the best use of his remaining vision."),
    it("7. Name the methods of objective refraction. Tabulate the differences between objective and subjective refraction.", 6,
       [("Methods: retinoscopy (streak/ spot; static, dynamic, cycloplegic), autorefractometry, photorefraction/ photoscreening, keratometry (corneal), wavefront aberrometry", 2),
        ("Table: objective - done by the examiner without patient's responses; subjective - based on patient's responses", 1),
        ("Objective - useful for children, non-verbal, malingerers, starting point; subjective - refines sphere/ cylinder/ axis, binocular balance, final prescription", 1.5),
        ("Objective - quick, does not measure acuity or comfort; affected by media/ reflex; subjective - needs cooperation, time, gives VA and patient acceptance", 1.5)],
       """Methods of objective refraction: retinoscopy (streak or spot; static, dynamic and cycloplegic retinoscopy), automated refraction (autorefractometer), photorefraction/ photoscreening, keratometry (corneal astigmatism only), and wavefront aberrometry.
Differences (objective | subjective):
Basis: examiner measures the eye's refractive state from reflected light, no response needed | based on the patient's responses to lenses ("which is clearer?")
Patients: suitable for infants, children, non-verbal, cognitively impaired or malingering patients | needs a cooperative, literate/ verbal patient
Role: gives the starting point | refines sphere, cylinder axis and power (Jackson cross cylinder), binocular balance; gives the final prescription
Information: refractive error only; no measure of acuity or comfort | measures visual acuity and what the patient accepts
Limits: affected by media opacity (dull reflex), small pupil, accommodation and alignment | affected by fatigue, attention and patient reliability; takes longer
Instruments: retinoscope, autorefractor, aberrometer | trial frame/ phoropter, charts, cross cylinder, duochrome"""),
    it("8. What would be your advice to the patient if:\n(i) the patient wants glasses for distance vision? (3 marks)\n(ii) the patient wants cataract surgery for the left eye? (3 marks)", 6,
       [("(i) Treat PCO first (Nd:YAG capsulotomy), then refract again and prescribe; glasses will improve vision only partly because of DR; may give current correction meanwhile; review after blood sugar is stable", 3),
        ("(ii) Left eye prognosis is guarded/ poor because of PDR; surgery only if the cataract is significant; first stabilise DR (complete PRP, treat DMO/ anti-VEGF before surgery), good glycaemic control; realistic expectations; close post-operative follow-up (risk of DMO, progression)", 3)],
       """(i) Glasses for distance: explain that the main cause of blur in the right eye is probably the opacified capsule, so he should first have a Nd:YAG capsulotomy; then a fresh refraction is done and glasses prescribed. A new prescription now may help only a little (right eye best 6/24) because of the capsule and the diabetic retinopathy. Vision should be stable before prescribing - glasses are best prescribed when blood sugar is well controlled, since swings in glucose change the refraction. He should know that glasses cannot fully restore vision; low vision aids can help further.
(ii) Cataract surgery for the left eye: explain honestly that the visual prognosis is guarded to poor because the left eye has proliferative diabetic retinopathy; surgery is worthwhile only if a significant cataract is limiting vision or the view of the retina needed for treatment. Before surgery the retinopathy should be stable (laser completed, any macular oedema treated - often anti-VEGF before or at the time of surgery), and diabetes, blood pressure and lipids well controlled. He must understand the risks (worsening of macular oedema and retinopathy, inflammation, vitreous haemorrhage) and attend close post-operative follow-up."""),
    it("9. What are the pre-operative investigations for cataract surgery?", 8,
       [("Ocular: VA (UDVA, BCVA, pinhole), refraction, slit lamp (cornea, AC depth, type/ grade of cataract, pupil dilation, pseudoexfoliation), IOP, fundus/ B-scan if no view, macular function (PL/ PR, Maddox rod, OCT)", 3),
        ("Biometry: keratometry and axial length (A-scan/ optical biometry) for IOL power; specular microscopy/ endothelial count", 2),
        ("Adnexa: sac syringing/ ROPLAS (exclude dacryocystitis), lids, conjunctival infection", 1),
        ("Systemic: blood pressure, blood sugar/ HbA1c, urine, ECG/ cardiac fitness, bleeding status/ anticoagulants, HIV/ HBsAg/ HCV as per protocol, allergies", 2)],
       """Ocular: 1. Visual acuity (UDVA, BCVA, pinhole) and refraction of both eyes. 2. Slit lamp examination - cornea (clarity, guttata), anterior chamber depth, type and grade of cataract, pupil size and dilation, pseudoexfoliation, phacodonesis. 3. IOP measurement (glaucoma). 4. Fundus examination; B-scan ultrasound if the fundus cannot be seen; tests of macular and retinal function in dense cataract - light perception and projection, Maddox rod, two-point discrimination; OCT of the macula when possible (diabetic patients). 5. Biometry - keratometry and axial length (A-scan or optical biometry) to calculate IOL power. 6. Specular microscopy (endothelial cell count) where available. 7. Lacrimal sac syringing or regurgitation test to exclude dacryocystitis; examination of lids and conjunctiva for infection.
Systemic: blood pressure; blood sugar/ HbA1c (diabetes control); urine examination; ECG and physician fitness for patients with heart disease; bleeding and clotting status and anticoagulant medicines; screening for HIV, hepatitis B and C as per hospital protocol; history of allergies and drugs such as tamsulosin (floppy iris)."""),
])
PATTERN = STANDARD
