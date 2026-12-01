"""ME Technical Paper III (Subject Specialisation Paper), Optometry, BCSE 2020 - real paper (exam held 27 February 2021;
PDF sent by the founder). Standard pattern, the same as the 2025 Optometry paper (the latest), so it is ADDED to the
pattern: 30 MCQs, 4 short answers x 5, Case I or II x 50. The 2020 paper already has this layout.
Repeats (already in the bank; recorded as 2020 appearances, not loaded again and not padded):
- Case I Q8 (short note on myopia control) = 2025 Case I Q3 (evidence-based interventions to slow myopia progression),
  2023 Case II (ix) and 2021 short answer 1 (also dropped as a repeat).
- Case II Q9 (how to assess distance visual acuity in a pre-verbal child) = 2022 Case II Part A 3 (assess the visual
  acuity of a 3-month-old child).
- Case II Q10 (causes of dull reflex during retinoscopy) = 2023 Case I (vi) (causes of dull reflex and troubleshooting).
Re-marking to keep each case at 50: Case I (Q8 dropped, 5 marks) Q1 3 -> 4, Q6 3 -> 4, Q7 5 -> 6, Q9 2 -> 3,
Q10 3 -> 4; printed Q9-Q10 are shown as Q8-Q9; parts a)/b) of Q3-Q5 are shown as (i)/(ii) with their printed marks.
Case II (Q9 and Q10 dropped, 8 marks) Q1 2 -> 3, Q2 10 -> 12, Q3 3 -> 4, Q4 3 -> 4, Q6 5 -> 6, Q7 2+3 -> 2+4,
Q8 1+3 -> 1+4; Q5 a)/b)/c) shown as (i)/(ii)/(iii) at 3/3/4.
Kept although similar to live questions (different data or a different question): Case I Q1 and Q2 (same wording as
2021 Case I Q1/Q2, but a different patient - high myopic anisometropia, not astigmatism/ keratoconus); Case I Q4 (i)
(contact lens power at 12 mm vertex - 2023 asked it for -6.00/-3.00 x 180); Case II Q3 (low vision referral and
definition - 2023 Case I (vii) asked it for a corneal dystrophy patient); Case II Q4 (telescope power, 6/48 to 6/12 -
2022 asked it with other acuities); Case II Q8 (type of astigmatism with ray diagram - 2023 asked it for mixed oblique
astigmatism); short answer 1 (diabetic retinopathy: definition, risk factors and pathogenesis - 2021 Case II Q3 asked
only for the risk factors); MCQ 12 (telescope power, 10/120 to 20/40 - 2021 MCQ 28 used 6/60 to 6/12).
Replaced by new MCQs (marked new): 1 (Ishihara: "cannot be used by pre-verbal children" (b) is also true - the tracing
plates still need a child who can trace - so b and d are both defensible), 6 (onset of presbyopia: textbooks list pupil
size, gender and refractive state as factors as well as amplitude - no single right option), 13 (compared with glasses,
contact lenses increase both convergence and accommodation in myopes and decrease them in hypermetropes - a, b and d
are all true), 15 (prisms: dispersion (c) is true, and ophthalmic glass prisms are calibrated in the Prentice position,
so d can also be defended), 26 (silicone oil: b is false - oil causes a hypermetropic shift in a phakic eye - but c is
false too, because ultrasound travels more slowly in silicone oil; two right options), 28 (photoreceptors: b is true,
and d is also true - rod outer segments are renewed in about 10 days), 30 (RAAB 2018 blindness prevalence in Bhutan - a
Bhutan figure that could not be confirmed).
MCQ tidy-ups: 1 ("Fransworth"), 2 ("keratoconous"), 7 ("It's"), 14 ("reason"), 19 ("galucoma"), 25 ("englarged").
MCQ keys to check: 3 (right sixth nerve palsy - the face turns to the right, so c is the untrue statement), 8
(Hirschberg: 2 mm temporal displacement, about 15 degrees = about 30 prism dioptres esotropia), 9 (flare with a
high-riding RGP: steepen the base curve and enlarge the optic zone).
Figure: Case II Q5 visual field printout (Humphrey 30-2 greyscale, "30" on the horizontal axis) cropped from page 8:
public/papers/me/tech3-optom-2020-visual-field.png. It is the paper's low-resolution greyscale; the dense patch about
15 degrees right of fixation is read as the blind spot (right eye) - expert to confirm.
Case I Q3 (ii) (will the spectacles cause diplopia?) has no single textbook answer; the model answer explains Knapp's
law, suppression and induced vertical prism - expert to check. Drawing answers (ray diagrams, reflection laws) are
sketched on paper and uploaded as photos.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Optometry): BCSE 2020, batch 1"
GROUP_TAG = "optom2020"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "optometry"
ADDS_TO_PAPER = True  # 2025 is the latest Optometry paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Optometry"

MCQ = r"""[
{
"n": 1,
"stem": "With regard to colour vision testing, which of the following statement is TRUE?",
"opts": [
"Ishihara test is performed from a distance of 40 cm.",
"Ishihara test plates cannot be used by pre-verbal children.",
"The Farnsworth-Munsell hue 100 test contains 100 colour discs.",
"Ishihara test plates are designed mainly for congenital red-green colour defects."
]
},
{
"n": 2,
"stem": "In keratoconus, dark fine iron deposit at the base of the cone is termed as",
"opts": [
"Fleischer’s ring",
"Munson’s sign",
"Rizzuti’s sign",
"Vogt’s striae"
]
},
{
"n": 3,
"stem": "A 64-year-old man complains of horizontal diplopia which is worse on right gaze. Which of the following is NOT TRUE if he had a sixth nerve palsy?",
"opts": [
"A right esotropia which is worse for distance than near.",
"Improved right eye movement when the left eye is closed.",
"A face turns to the left.",
"V pattern on upgaze."
]
},
{
"n": 4,
"stem": "The generic name of the drug ‘Avastin’ is",
"opts": [
"Atizolizumab",
"Bevacizumab",
"Cetuximab",
"Ranibizumab"
]
},
{
"n": 5,
"stem": "Preservatives found in topical ophthalmic agents include all of the following EXCEPT",
"opts": [
"Benzalkonium chloride",
"Chlorhexidine",
"Chlorbutol",
"Nystatin"
]
},
{
"n": 6,
"stem": "The onset of presbyopia does not depend on",
"opts": [
"The size of the pupil",
"Gender of the patients",
"Amplitude of accommodation",
"The refractive state of the patients"
]
},
{
"n": 7,
"stem": "A recently discovered treatment for retinoblastoma significantly extends the lifespan of the patient, but does not prevent the disease or lead to its cure. Given this scenario, which of the following statements about retinoblastoma is TRUE?",
"opts": [
"Its incidence will increase",
"Its prevalence will increase",
"Its incidence will decrease",
"Its prevalence will decrease"
]
},
{
"n": 8,
"stem": "You are measuring the deviation in a child with strabismus. The corneal light reflex is 2mm temporal to the pupil in the right eye. How much deviation would you estimate?",
"opts": [
"20 diopters esotropia",
"20 diopters exotropia",
"30 diopters esotropia",
"30 diopters exotropia"
]
},
{
"n": 9,
"stem": "A patient complains of flare at night when driving with her RGPs. Her -5.00 lenses are positioned 2.5mm superior temporal in both eyes. Which of the following combinations will best alleviate her symptoms?",
"opts": [
"steepen BC and increase OZD",
"flatten BC and decrease OZD",
"steepen BC and decrease TD",
"flatten BC and increase TD"
]
},
{
"n": 10,
"stem": "Which of the following combination of ocular disease and clinical appearance of retina is NOT correct?",
"opts": [
"Hypertensive retinopathy: ‘Copper wiring’",
"Stargardt’s Disease: Beaten-bronze’ appearance",
"Central Retinal Artery Occlusion: ‘Cherry red spot’",
"Age-related macular degeneration: ‘salt and pepper’ appearance"
]
},
{
"n": 11,
"stem": "In regard to the clinical refraction, which of the following statement is NOT true?",
"opts": [
"Visual acuity should be measured uniocularly for distance and near.",
"Recent wearing of RGP contact lens may give false refractive status.",
"Accommodation during refraction results in a more myopic prescription.",
"Occlusion is recommended for patient with nystagmus to reduce the ocular movement."
]
},
{
"n": 12,
"stem": "What telescopic magnification is required for a patient whose best corrected visual acuity is 10/120 for reading a sign board, where the estimated visual acuity required is 20/40?",
"opts": [
"3x",
"4x",
"6x",
"8x"
]
},
{
"n": 13,
"stem": "Compared with glasses, the contact lenses",
"opts": [
"increases the amount of convergence needed in myopes.",
"increases the amount of accommodation needed in myopes.",
"increases the amount of convergence needed in hypermetropes.",
"decrease the amount of accommodation needed in hypermetropes."
]
},
{
"n": 14,
"stem": "LASIK is superior to photorefractive keratectomy for all of the following reasons EXCEPT",
"opts": [
"LASIK has less complication",
"LASIK is a less painful procedure",
"LASIK can treat a higher myopia",
"LASIK gives a faster visual rehabilitation"
]
},
{
"n": 15,
"stem": "Which of the following statement about prism is TRUE?",
"opts": [
"Light is deviated towards the apex.",
"Orientation of prism is defined by its apex.",
"Light with shorter wavelength is deviated more than the longer wavelength",
"Ophthalmic prisms are calibrated according to the Prentice's position"
]
},
{
"n": 16,
"stem": "For a distance correction of -2.50/-1.00 x 180 and near correction of +0.50/-1.00 x180, what is the near addition power?",
"opts": [
"+2.00",
"+2.50",
"+3.00",
"+3.50"
]
},
{
"n": 17,
"stem": "Which of the following is NOT a function of the superior rectus muscle?",
"opts": [
"Elevation of the globe",
"Abduction of the globe",
"Intortion of the globe",
"Retraction of the globe"
]
},
{
"n": 18,
"stem": "Which of the following is TRUE about a contact lens with the following numbers 8.5/14.0/4.00?",
"opts": [
"The contact lens has a base curve of 8.5 mm.",
"The contact lens has a base curve of 14 mm.",
"The contact lens has a diameter of 8.5 mm.",
"The contact lens has a power of 8.5 D."
]
},
{
"n": 19,
"stem": "In regard to glaucoma medication, which of the following combination is NOT CORRECT?",
"opts": [
"Timolol: Beta blockers",
"Mannitol: Hyperosmotic agent",
"Latanoprost: Prostaglandin analogs",
"Brimonidine: Carbonic anhydrase inhibitors"
]
},
{
"n": 20,
"stem": "After cataract surgery with posterior chamber intraocular lens (PCIOL) implantation, the residual refractive error of a patient was -3.00 DS. What could be the possible cause?",
"opts": [
"Flattening of the cornea",
"Overcorrection of IOL power",
"Undercorrection of IOL power",
"Dislocation of IOL into the vitreous"
]
},
{
"n": 21,
"stem": "With regard to eye donation, which of the following statement is TRUE?",
"opts": [
"Individuals with HIV can donate eyes.",
"Donated eyes are preserved in M-K media.",
"Eye should be removed within four hours of death.",
"The eyeball including crystalline lens can be transplanted."
]
},
{
"n": 22,
"stem": "The frame material which is extremely light weight, can be made thin and will not rust is",
"opts": [
"Monel",
"Titanium",
"Stainless steel",
"German silver"
]
},
{
"n": 23,
"stem": "Which of the following set of investigation is LEAST recommended for patient undergoing cataract surgery?",
"opts": [
"Blood pressure and viral markers",
"PAM and intraocular pressure",
"Fundus photo and lipid profile",
"B-Scan, endothelial cell count"
]
},
{
"n": 24,
"stem": "Chalazion is",
"opts": [
"neoplasm of the Meibomian glands.",
"retention cyst of the Meibomian glands.",
"acute suppurative inflammation of Meibomian glands.",
"chronic granulomatous inflammation of Meibomian glands."
]
},
{
"n": 25,
"stem": "A one-month-old baby is brought with complaints of photophobia and watering. Clinical examination shows an enlarged eyeball with corneal haze. The most likely diagnosis is",
"opts": [
"Keratoconus",
"Buphthalmos",
"Interstitial keratitis",
"Congenital dacryocystitis"
]
},
{
"n": 26,
"stem": "All of the following occurs with silicone oil in the eye EXCEPT",
"opts": [
"Reduces the hypermetropic power of an aphakic eye.",
"Causes a myopic shift in a phakic eye.",
"Increases the speed of ultrasound passing through it.",
"Causes band keratopathy."
]
},
{
"n": 27,
"stem": "The average distance of the fovea from the temporal margin of the optic disc is",
"opts": [
"1 disc diameter",
"2 disc diameter",
"3 disc diameter",
"4 disc diameter"
]
},
{
"n": 28,
"stem": "Which of the following is TRUE about photoreceptors?",
"opts": [
"There are 2 rods for every cone in the human eye.",
"The highest density of rod is found outside the macula.",
"The cones are 100 to 1000 times more sensitive to light than rods.",
"A typical photoreceptor takes 10 days to renew its outer segments."
]
},
{
"n": 29,
"stem": "Which of the following abbreviation used in ophthalmology is NOT CORRECT?",
"opts": [
"PXF:Pseudoexfoliation",
"OCT: Optical Coherence Topography",
"CLARE: Contact lens-induced acute red eye",
"ETDRS: Early Treatment Diabetic Retinopathy Study"
]
},
{
"n": 30,
"stem": "According to the RAAB survey 2018, the prevalence of bilateral blindness in Bhutan is",
"opts": [
"0.5%",
"1.0%",
"1.5%",
"2.0%"
]
}
]"""

KEY = {
    2: ("a", "Fleischer's ring is an iron (haemosiderin) line at the base of the cone in keratoconus."),
    3: ("c", "In a right sixth nerve palsy the face turns to the RIGHT (towards the palsy) to keep the eyes away from the weak lateral rectus."),
    4: ("b", "Avastin is bevacizumab, an anti-VEGF monoclonal antibody (ranibizumab is Lucentis)."),
    5: ("d", "Nystatin is an antifungal drug, not a preservative; benzalkonium chloride, chlorhexidine and chlorbutol are preservatives."),
    7: ("b", "Prevalence = incidence x duration: longer survival without cure raises prevalence; incidence is unchanged."),
    8: ("c", "Hirschberg: about 7-8 degrees (about 15 prism dioptres) per mm; a temporal reflex means the eye is turned in - about 30 PD esotropia."),
    9: ("a", "Flare comes from the optic zone edge over a dilated pupil; steepening the base curve centres the high-riding lens and a larger optic zone covers the pupil."),
    10: ("d", "'Salt and pepper' fundus belongs to rubella/ syphilis/ some dystrophies, not AMD (drusen, geographic atrophy, CNV)."),
    11: ("d", "Occluding one eye makes (latent) nystagmus worse; in nystagmus the other eye is fogged with a plus lens instead."),
    12: ("c", "10/120 = 20/240; magnification = 240/40 = 6x."),
    14: ("a", "LASIK has flap-related complications (flap striae, buttonhole, epithelial ingrowth, ectasia); it is not lower in complications."),
    16: ("c", "Near addition = near Rx - distance Rx = +0.50 - (-2.50) = +3.00 D."),
    17: ("b", "The superior rectus elevates, intorts and adducts the globe; it does not abduct it."),
    18: ("a", "Contact lens notation BOZR/ total diameter/ power: base curve 8.5 mm, diameter 14.0 mm, power 4.00 D."),
    19: ("d", "Brimonidine is an alpha-2 adrenergic agonist; acetazolamide/ dorzolamide/ brinzolamide are carbonic anhydrase inhibitors."),
    20: ("b", "Too strong an IOL (over-corrected power) leaves the eye myopic; a weaker IOL or IOL dislocation leaves it hypermetropic."),
    21: ("b", "Donor corneas are stored in McCarey-Kaufman (M-K) medium (or Optisol); HIV is a contraindication and only the cornea is transplanted."),
    22: ("b", "Titanium frames are very light, strong, thin, corrosion-free and hypoallergenic."),
    23: ("c", "A lipid profile and fundus photograph are not routine pre-cataract tests; BP, viral markers, IOP, PAM, B-scan and endothelial count are."),
    24: ("d", "A chalazion is a chronic lipogranulomatous (granulomatous) inflammation of a Meibomian gland."),
    25: ("b", "Photophobia, watering, an enlarged globe and corneal haze in an infant are the triad of congenital glaucoma (buphthalmos)."),
    27: ("b", "The fovea lies about 2 disc diameters (about 3-4 mm) temporal to the temporal margin of the optic disc."),
    29: ("b", "OCT is optical coherence TOMOGRAPHY, not topography."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "How many movable coloured caps does the Farnsworth-Munsell 100 hue test contain?",
            ["15", "40", "85", "100"], "c",
            "Despite its name, the FM 100 hue test has 85 movable caps in 4 trays; the D-15 test has 15."),
    new_mcq(2, T, "Symptoms of presbyopia usually start at a younger age in",
            ["Uncorrected hypermetropes", "Uncorrected low myopes", "People who mostly do distance work", "People who live in cold climates"], "a",
            "An uncorrected hypermetrope uses part of the amplitude of accommodation for distance, so near symptoms start earlier."),
    new_mcq(3, T, "A myope who changes from spectacles to contact lenses of the correct power will, for near work, need",
            ["More accommodation than with the spectacles", "Less accommodation than with the spectacles", "Exactly the same accommodation", "No accommodation at all"], "a",
            "Minus spectacles reduce the accommodative demand at near; contact lenses remove this effect, so myopes accommodate (and converge) more."),
    new_mcq(4, T, "When white light passes through a prism, which colour is deviated the MOST?",
            ["Red", "Yellow", "Green", "Violet"], "d",
            "Refractive index is higher for shorter wavelengths, so violet is deviated most (dispersion); light is deviated towards the base."),
    new_mcq(5, T, "If A-scan biometry of a silicone-oil-filled eye is done with the normal vitreous sound velocity, the measured axial length will be",
            ["Falsely long", "Falsely short", "Accurate", "Impossible to measure"], "a",
            "Sound travels more slowly in silicone oil (about 980 m/s vs 1532 m/s), so the echo takes longer and the eye seems longer unless the velocity is corrected."),
    new_mcq(6, T, "The human retina contains approximately",
            ["120 million rods and 6 million cones", "6 million rods and 120 million cones", "12 million rods and 12 million cones", "1 million rods and 1 million cones"], "a",
            "There are about 120 million rods and 6-7 million cones, roughly 20 rods for every cone."),
    new_mcq(7, T, "A Rapid Assessment of Avoidable Blindness (RAAB) survey examines people in which age group?",
            ["0-15 years", "15-49 years", "40 years and above", "50 years and above"], "d",
            "RAAB samples people aged 50 years and above, the group in which most blindness (mainly cataract) occurs."),
    saq(1, T, "What is diabetic retinopathy? List down its risk factors and briefly explain its pathogenesis.",
        [("Definition: microvascular complication of diabetes damaging retinal capillaries - microaneurysms, haemorrhages, exudates, ischaemia, new vessels; non-proliferative and proliferative, with or without macular oedema", 1),
         ("Risk factors: duration of diabetes, poor glycaemic control (HbA1c), hypertension, dyslipidaemia, nephropathy, pregnancy, puberty, anaemia, smoking, cataract surgery", 2),
         ("Pathogenesis: hyperglycaemia - polyol (sorbitol) pathway, AGEs, PKC, oxidative stress; pericyte loss and basement membrane thickening - microaneurysms, leakage (oedema, hard exudates); capillary closure - ischaemia - VEGF - neovascularisation, haemorrhage, tractional RD", 2)],
        """Diabetic retinopathy is a chronic, progressive microvascular complication of diabetes mellitus in which damage to the retinal capillaries causes leakage and closure of the vessels. It shows as microaneurysms, dot and blot haemorrhages, hard exudates, cotton wool spots, venous beading and IRMA (non-proliferative DR), and later new vessels, vitreous haemorrhage and tractional detachment (proliferative DR); diabetic macular oedema can occur at any stage. It is a leading cause of preventable blindness in working-age adults.
Risk factors: duration of diabetes (the most important); poor glycaemic control (high HbA1c); hypertension; dyslipidaemia; diabetic nephropathy (proteinuria); pregnancy and puberty; anaemia; smoking; obesity; type 1 diabetes; rapid tightening of glucose control and cataract surgery can worsen existing retinopathy.
Pathogenesis: long-term hyperglycaemia damages the capillary wall through the polyol (aldose reductase - sorbitol) pathway, advanced glycation end-products, protein kinase C activation and oxidative stress. This causes loss of pericytes, thickening of the basement membrane and endothelial damage. (1) Weakened capillary walls bulge as microaneurysms and break down the blood-retinal barrier, so plasma leaks into the retina - retinal oedema, hard exudates (lipid) and haemorrhages. (2) Platelet and red cell clumping and leucocyte adhesion close the capillaries - retinal ischaemia, seen as cotton wool spots, venous beading and IRMA. (3) The ischaemic retina releases vascular endothelial growth factor (VEGF), which drives new vessels on the disc and elsewhere; these fragile vessels bleed (vitreous haemorrhage) and grow fibrous tissue that contracts (tractional retinal detachment), and VEGF also increases leakage at the macula."""),
    saq(2, T, "Write a short note on accommodative esotropia.",
        [("Definition: convergent squint caused by accommodative convergence; onset usually 1-4 years (average 2.5), often intermittent at first, family history; risk of amblyopia and loss of binocularity", 1),
         ("Types: refractive (fully accommodative) - uncorrected hypermetropia (+2 to +6 D), normal AC/A, same deviation for distance and near; non-refractive (high AC/A) - near deviation larger than distance; partially accommodative/ mixed - residual ET with full correction", 1.5),
         ("Assessment: cycloplegic refraction (atropine/ cyclopentolate), cover test/ PCT at distance and near, AC/A ratio, amblyopia check, fundus", 1),
         ("Management: full cycloplegic hypermetropic correction worn full time; executive bifocals (+2.50 to +3.00 add) for high AC/A; amblyopia treatment (occlusion); surgery only for the non-accommodative residual deviation; regular review and gradual reduction of plus as the child grows", 1.5)],
        """Accommodative esotropia is a convergent squint caused by excessive accommodative convergence. It usually starts between 1 and 4 years of age (average about 2.5 years), often intermittent at first and noticed when the child looks at near objects or is tired; there may be a family history. It can cause amblyopia and loss of binocular vision if not treated early.
Types: (1) Refractive (fully accommodative) - due to uncorrected hypermetropia (usually +2.00 to +6.00 D) with a normal AC/A ratio; the deviation is about the same for distance and near and is fully corrected by glasses. (2) Non-refractive (high AC/A ratio, convergence excess) - refraction may be low; the eyes are straight or nearly straight for distance but esotropic at near. (3) Partially accommodative (mixed) - glasses reduce but do not eliminate the deviation.
Assessment: visual acuity and amblyopia check; cycloplegic refraction (atropine or cyclopentolate) to find the full hypermetropia; cover and prism cover tests at distance and near with and without glasses; AC/A ratio (heterophoria or gradient method); binocular single vision and stereopsis; fundus examination.
Management: (1) Prescribe the full cycloplegic hypermetropic correction to be worn all the time. (2) For high AC/A, executive bifocals with a near add of about +2.50 to +3.00 D (segment top at the lower pupil margin). (3) Treat amblyopia with occlusion or atropine penalisation. (4) Orthoptic exercises are of limited use. (5) Surgery is done only for the non-accommodative part of a partially accommodative esotropia. (6) Review every 3-6 months; recheck the refraction and reduce the plus or bifocal gradually as the deviation is controlled, and explain to parents that the eyes will turn in again without the glasses."""),
    saq(3, T, "What is ocular prosthesis? Write down the indications of ocular prosthesis.",
        [("Definition: an artificial eye/ shell (usually PMMA acrylic, custom-made or stock/ readymade) worn in the socket or over a blind eye to restore cosmetic appearance; may be a full prosthesis or a scleral/ cosmetic shell", 1.5),
         ("Indications: after enucleation (trauma, retinoblastoma/ melanoma, painful blind eye) or evisceration (endophthalmitis, panophthalmitis); anophthalmia/ microphthalmia (also stimulates orbit growth); phthisis bulbi/ disfigured blind eye (cosmetic shell)", 2.5),
         ("Also: to maintain the socket/ fornices and lid position, support the lids, prevent contracture, and give psychological and social rehabilitation", 1)],
        """An ocular prosthesis (artificial eye) is a thin, curved shell, usually made of polymethyl methacrylate (PMMA) acrylic, painted to match the fellow eye (iris, pupil, sclera and vessels), that is worn in the eye socket or over a blind, shrunken eye to restore a natural appearance. It may be stock (readymade) or custom-made from an impression of the socket; a scleral (cosmetic) shell is a thinner shell worn over a disfigured eye.
Indications: (1) After enucleation - removal of the eye for severe trauma, intraocular tumours (retinoblastoma, choroidal melanoma) or a painful blind eye. (2) After evisceration - for endophthalmitis or panophthalmitis, or a painful blind eye. (3) Congenital anophthalmia or microphthalmia - conformers and prostheses also stimulate the growth of the orbit and lids in children. (4) Phthisis bulbi, a disfigured blind eye, or a cosmetically unacceptable scar - a scleral/ cosmetic shell over the eye. (5) After exenteration (orbital prosthesis). Other purposes: keeps the shape of the socket and fornices, supports the lids and prevents socket contracture, protects the socket, and helps psychological and social rehabilitation and confidence."""),
    saq(4, T, "What is reflection? Explain the laws of reflection with the help of a diagram.",
        [("Definition: the return (bouncing back) of light into the same medium when it strikes a surface/ interface; regular (specular) from smooth surfaces and diffuse from rough surfaces", 1),
         ("Law 1: the incident ray, the reflected ray and the normal at the point of incidence all lie in the same plane", 1.5),
         ("Law 2: the angle of incidence equals the angle of reflection (i = r), measured from the normal", 1.5),
         ("Diagram: plane mirror, normal at point of incidence, incident and reflected rays with angles i and r marked; ophthalmic examples (Purkinje images, keratometry, mirror in VA testing)", 1)],
        """Reflection is the phenomenon in which light falling on a surface (an interface between two media) is turned back into the same medium from which it came. Smooth, polished surfaces give regular (specular) reflection, forming images, e.g. mirrors and the cornea; rough surfaces give diffuse reflection, which lets us see objects.
Laws of reflection: (1) The incident ray, the reflected ray and the normal to the surface at the point of incidence all lie in the same plane. (2) The angle of incidence (i, between the incident ray and the normal) is equal to the angle of reflection (r, between the reflected ray and the normal): i = r.
Diagram: a plane mirror drawn as a line; a normal (dotted, perpendicular) at the point of incidence O; the incident ray AO and the reflected ray OB on opposite sides of the normal, with the equal angles i and r marked.
Uses in optometry: the corneal reflex (Hirschberg test), Purkinje-Sanson images, keratometry (the anterior cornea acting as a convex mirror), mirrors to double the test distance in small rooms, and reflections from spectacle lenses (reduced by anti-reflection coatings)."""),
]
C1 = """Case I
A 20-year-old girl presents to you for a routine follow up. On examination, the following was noted (OD / OS):
- PVA: 6/12 / 6/18
- Previous glass prescription: -5.00/-2.00 x 180 / -9.00/-3.00 x 180
- Subjective refraction: -6.00/-2.00 x 180 / -9.50/-3.00 x 180
- BCVA: 6/6 / 6/18"""
C2 = """Case II
An 18-year-old boy studying in class XI presents to the Department of Ophthalmology, JDW National Referral Hospital with gradual painless loss of vision and difficulty to see in relatively low light. Ophthalmic examination revealed the following (right eye / left eye):
- UDVA (on LogMAR): 1.0 (6/60) / 0.9 (6/48)
- Subjective refraction: -2.50 DS / -1.00 DS/-1.00 DC x 180
- BCVA (on LogMAR): 0.9 (6/48) / 0.9 (6/48)
- Near vision at 40 cm: N24 / N18
- Anterior segment: normal / normal
- Posterior segment: waxy disc pallor, arteriolar attenuation, retinal pigmentary changes (both eyes)
The visual field analysis showed the following (see the figure)."""
FIG = "/papers/me/tech3-optom-2020-visual-field.png"
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("optom2020", 1, T, C1, items=[
    it("1. What are the probable causes of decreased vision in the left eye even after refractive correction?", 4,
       [("Anisometropic (refractive) amblyopia of the more myopic left eye (about 3.5-4.5 D more myopia; uncorrected or under-corrected in childhood)", 1.5),
        ("Pathological (degenerative) myopia: myopic maculopathy - chorioretinal atrophy, lacquer cracks, myopic CNV/ Foster-Fuchs spot, posterior staphyloma, macular hole/ schisis", 1.5),
        ("Others: keratoconus/ irregular astigmatism, early cataract, retinal detachment, glaucoma/ optic nerve disease, minification by high minus lenses, inaccurate refraction", 1)],
       "1. Anisometropic (refractive) amblyopia of the left eye - it is about 3.50 D more myopic (and 1 D more astigmatic) than the right eye, so in childhood the left eye probably had a blurred image and did not develop normal acuity. 2. Pathological (degenerative) myopia - a high myope with a long eye may have myopic maculopathy: chorioretinal atrophy, lacquer cracks, a myopic choroidal neovascular membrane (Foster-Fuchs spot), posterior staphyloma, macular hole or foveoschisis. 3. Other causes: keratoconus or irregular astigmatism (her myopia is progressing), early cataract, retinal detachment, glaucoma or other optic nerve disease (more common in high myopia), image minification by a high minus spectacle lens, and an inaccurate refraction."),
    it("2. What other ophthalmic investigations would you perform for the patient and why? Describe in detail.", 10,
       [("Cycloplegic refraction and careful subjective refinement/ pinhole; refraction is still changing (OD -1.00 D more) - progression", 1.5),
        ("Keratometry and corneal topography/ tomography, pachymetry - exclude keratoconus/ irregular astigmatism, corneal vs lenticular astigmatism, needed for CL/ refractive surgery", 1.5),
        ("Axial length (optical biometry/ A-scan) - axial vs refractive myopia, monitor progression, anisometropia", 1.5),
        ("Dilated fundus examination (indirect ophthalmoscopy with indentation, +90 D) - myopic fundus changes, peripheral degenerations (lattice), holes, RD; OCT macula - CNV, schisis, macular hole, atrophy; FFA/ OCT-A if CNV", 2),
        ("IOP, disc assessment, OCT RNFL and visual fields - glaucoma risk in high myopia", 1),
        ("Amblyopia/ binocular work-up: crowded acuity, cover test, stereopsis, Worth 4-dot; pupils (RAPD), colour vision, contrast sensitivity, Amsler grid; slit lamp (lens)", 2.5)],
       """1. Cycloplegic refraction and careful subjective refinement with a pinhole test - to confirm the true refraction (avoid over-minus from accommodation) and to see whether the poor acuity of the left eye is optical or not. Her myopia has increased by 1.00 D in the right eye and 0.50 D in the left, so it is still progressing.
2. Keratometry and corneal topography/ tomography (e.g. Pentacam) with pachymetry - to tell corneal from lenticular astigmatism, to exclude keratoconus or other irregular astigmatism (progressive myopia and astigmatism in a young person), and because these values are needed to fit contact lenses or plan refractive surgery.
3. Axial length measurement (optical biometry or A-scan) - to confirm that the myopia is axial, to quantify the anisometropia, and as a baseline for monitoring progression.
4. Dilated fundus examination with indirect ophthalmoscopy (with scleral indentation) and slit lamp biomicroscopy with a +90 D lens - to look for myopic fundus changes (tessellation, temporal crescent, tilted disc, staphyloma, lacquer cracks, chorioretinal atrophy) and peripheral degenerations (lattice, holes, tears) that may need prophylactic laser.
5. Optical coherence tomography of the macula - myopic CNV, foveoschisis, macular hole, atrophy; fundus fluorescein angiography or OCT angiography if a CNV is suspected.
6. IOP, optic disc assessment, OCT of the retinal nerve fibre layer and visual fields - high myopia increases the risk of glaucoma, and myopic discs are hard to judge.
7. Amblyopia and binocular vision assessment - crowded acuity, cover test, stereopsis, Worth four-dot test, to see whether anisometropic amblyopia explains the 6/18.
8. Pupil reactions (RAPD), colour vision, contrast sensitivity and Amsler grid - to detect macular or optic nerve disease.
9. Slit lamp examination of the cornea and lens - corneal signs of keratoconus, early (posterior subcapsular or nuclear) cataract."""),
    it("3. If the axial length was 26.0 mm and 28.5 mm in the OD and OS, respectively:\n(i) List down five possible findings in the retina. (2.5 marks)\n(ii) Will the spectacle cause diplopia? Why? (2.5 marks)", 5,
       [("(i) Any five (0.5 each): tessellated/ tigroid fundus, temporal crescent/ peripapillary atrophy, tilted disc, posterior staphyloma, lacquer cracks, Foster-Fuchs spot/ myopic CNV, chorioretinal atrophy, lattice degeneration, retinal holes/ tears/ detachment, macular hole/ foveoschisis", 2.5),
        ("(ii) Usually no diplopia in the primary position: the anisometropia is axial, so by Knapp's law spectacles at the anterior focal point give nearly equal retinal image sizes; the amblyopic left eye may also suppress", 1.5),
        ("(ii) But looking away from the optical centres (e.g. reading, about 1 cm below) the different powers induce unequal (vertical) prism - about 4.5 prism dioptres - which can cause diplopia/ asthenopia; managed with contact lenses, slab-off prism, or lowering the optical centres", 1)],
       """(i) Five possible retinal findings in high axial myopia: tessellated (tigroid) fundus; temporal crescent or peripapillary atrophy with a tilted disc; posterior staphyloma; lacquer cracks; Foster-Fuchs spot or myopic choroidal neovascularisation; patchy or diffuse chorioretinal atrophy; lattice degeneration, retinal holes, tears and rhegmatogenous retinal detachment; macular hole or myopic foveoschisis.
(ii) In the primary position the spectacles are not likely to cause diplopia. The anisometropia is axial (the left eye is 2.5 mm longer), and by Knapp's law a correcting lens placed at the anterior focal point of the eye (about the usual spectacle position) gives nearly equal retinal image sizes, so aniseikonia is small; also the amblyopic left eye (6/18) may suppress. However, when she looks through points away from the optical centres - especially down to read, about 1 cm below the centres - the two lenses produce unequal prism (Prentice's rule: vertical meridians -8.00 D and -12.50 D, a difference of about 4.5 prism dioptres at 1 cm), which can cause vertical diplopia or eye strain. This is reduced with contact lenses, a slab-off prism, or by lowering the optical centres and asking her to lower her head rather than her eyes."""),
    it("4. If the patient wants to wear contact lens in her new prescription:\n(i) Calculate the contact lens power you would prescribe (vertex distance 12 mm). (5 marks)\n(ii) What type of contact lens would you prescribe? (2 marks)", 7,
       [("(i) Formula Fc = F / (1 - dF), d = 0.012 m; work each principal meridian separately", 1),
        ("(i) OD: -6.00 gives -5.60 (-5.50); -8.00 gives -7.30 (-7.25); CL Rx about -5.50/-1.75 x 180", 2),
        ("(i) OS: -9.50 gives -8.53 (-8.50); -12.50 gives -10.87 (-10.75/-11.00); CL Rx about -8.50/-2.25 x 180", 2),
        ("(ii) Toric soft (silicone hydrogel) lenses or, for high myopia and astigmatism with better optics, toric/ spherical RGP lenses (RGP corrects corneal astigmatism and gives the sharpest vision); choice depends on topography, comfort and lifestyle", 2)],
       """(i) Contact lens power at the cornea Fc = F / (1 - dF), with the vertex distance d = 12 mm = 0.012 m. Each principal meridian is converted separately.
OD -6.00/-2.00 x 180: 180 meridian -6.00 D gives -6.00 / (1 + 0.072) = -5.60 D; 90 meridian -8.00 D gives -8.00 / (1 + 0.096) = -7.30 D. Contact lens prescription about -5.60/-1.70 x 180, i.e. -5.50/-1.75 x 180 in 0.25 D steps.
OS -9.50/-3.00 x 180: 180 meridian -9.50 D gives -9.50 / (1 + 0.114) = -8.53 D; 90 meridian -12.50 D gives -12.50 / (1 + 0.150) = -10.87 D. Contact lens prescription about -8.53/-2.34 x 180, i.e. -8.50/-2.25 x 180 (or -2.50 depending on rounding).
(ii) Type: she has moderate to high myopia with 2-3 D of with-the-rule astigmatism, so toric lenses are needed - toric soft lenses in a silicone hydrogel material (high oxygen permeability for high minus lenses) for comfort, or rigid gas-permeable lenses (spherical RGP if the astigmatism is mainly corneal, otherwise toric RGP), which give the sharpest vision and correct corneal astigmatism. The final choice depends on keratometry/ topography (exclude keratoconus), comfort, lifestyle and handling."""),
    it("5. If the patient wants to undergo refractive surgery:\n(i) What additional ophthalmic test will you perform before you advise refractive surgery? (5 marks)\n(ii) If indicated, what type of refractive surgery would you advise? (2 marks)", 7,
       [("(i) Stability of refraction (change under 0.50 D in 12 months - hers is still changing), cycloplegic refraction, age 18+ - she must wait", 1),
        ("(i) Corneal topography/ tomography (exclude keratoconus/ forme fruste) and pachymetry (residual stromal bed at least 250-300 microns)", 1.5),
        ("(i) Scotopic pupil size, wavefront aberrometry, tear film (TBUT, Schirmer), ocular dominance", 1),
        ("(i) Dilated peripheral retina (treat lattice/ holes), IOP, endothelial cell count and anterior chamber depth (for phakic IOL), white-to-white", 1.5),
        ("(ii) Only when stable: OD (-6/-2) LASIK/ SMILE if the cornea is thick and regular; OS (about -11 D SE) better a phakic IOL (ICL) - too much tissue to ablate; PRK for thin corneas; refer to the refractive surgeon", 2)],
       """(i) Additional tests: (1) Stability of refraction - the prescription should not have changed by more than 0.50 D over 12 months; hers is still changing, so surgery should be deferred. Cycloplegic refraction to confirm the full correction. (2) Corneal topography/ tomography - to exclude keratoconus or forme fruste keratoconus (a contraindication to LASIK). (3) Pachymetry - central corneal thickness, to make sure a residual stromal bed of at least 250-300 microns remains after ablation. (4) Scotopic pupil size (large pupils - haloes and glare at night) and wavefront aberrometry. (5) Tear film tests - tear break-up time and Schirmer test (dry eye worsens after LASIK). (6) Dilated fundus examination of the peripheral retina - lattice degeneration, holes and tears must be treated first in a high myope. (7) IOP and optic disc. (8) Specular microscopy (endothelial cell count), anterior chamber depth and white-to-white diameter if a phakic IOL is considered. (9) Ocular dominance and general health (autoimmune disease, pregnancy).
(ii) Only once the refraction has been stable for at least a year and the cornea is normal: for the right eye (-6.00/-2.00, spherical equivalent -7.00 D), LASIK or SMILE if the cornea is thick enough (PRK if it is thin); for the left eye (-9.50/-3.00, spherical equivalent -11.00 D), a phakic intraocular lens (implantable collamer lens, ICL) is safer, because excimer laser for this much myopia removes too much tissue and gives poorer quality of vision. Refer to the refractive surgeon and explain that the amblyopic left eye will not see better than its best-corrected 6/18."""),
    it("6. Using Hofstetter's formula, calculate the minimum, average and maximum amplitude of accommodation of the patient.", 4,
       [("Minimum = 15 - 0.25 x age = 15 - 5 = 10.0 D", 1.5),
        ("Average = 18.5 - 0.3 x age = 18.5 - 6 = 12.5 D", 1.5),
        ("Maximum = 25 - 0.4 x age = 25 - 8 = 17.0 D", 1)],
       "Age 20 years. Hofstetter's formulas: minimum amplitude = 15 - 0.25 x age = 15 - 5 = 10.0 D; average amplitude = 18.5 - 0.3 x age = 18.5 - 6 = 12.5 D; maximum amplitude = 25 - 0.4 x age = 25 - 8 = 17.0 D."),
    it("7. How is previous glass prescription checked? Briefly describe any one of the procedures.", 6,
       [("Methods: focimetry/ lensometry (manual or automated focimeter) and hand (manual) neutralisation with trial lenses; also check optical centres, PD, prism, add, lens type", 2),
        ("Focimeter procedure: focus eyepiece; set power wheel to zero; place lens back surface against the lens stop, centre it; turn wheel until one set of lines is sharp - read sphere and axis; turn until the perpendicular lines are sharp - the difference is the cylinder; mark optical centre; read prism from the target position", 3),
        ("Record for each lens; for bifocals/ PALs read the add (front vertex) and compare with the new refraction", 1)],
       """Previous glasses are checked by focimetry (lensometry) with a manual or automated focimeter, or by hand (manual) neutralisation with trial lenses. Besides the power, the optical centres (and so the PD), any prism, the near addition, the lens type and the lens condition are checked.
Procedure with a manual focimeter: 1. Focus the eyepiece for your own eye (turn it fully anticlockwise, then clockwise until the graticule is just sharp). 2. Set the power wheel to zero and check the target is sharp. 3. Place the spectacles with the back surface of the right lens against the lens stop, the frame resting level on the table. 4. Centre the lens so the target lies in the centre of the graticule. 5. Turn the power wheel until one set of lines (the sphere lines) is sharp and unbroken; rotate the axis wheel until they are continuous; note this power (sphere) and axis. 6. Turn the power wheel further until the perpendicular set of lines (the cylinder lines) is sharp; the difference between the two readings is the cylinder power, with the axis read in step 5 (minus cylinder form if you turned in the minus direction). 7. Mark the optical centre with the inking device; any displacement of the target from the centre shows prism (read in prism dioptres and base direction). 8. Repeat for the left lens and measure the distance between the optical centres. 9. For bifocals or progressives, read the near addition (front vertex power of the segment minus distance power). Record the result and compare it with the new refraction."""),
    it("8. Expand the abbreviations OD, OS, PVA and BCVA used in ophthalmology.", 3,
       [("OD - oculus dexter (right eye); OS - oculus sinister (left eye)", 1.5),
        ("PVA - presenting visual acuity; BCVA - best corrected visual acuity", 1.5)],
       "OD - oculus dexter (right eye). OS - oculus sinister (left eye). PVA - presenting visual acuity (vision with the person's current correction, if any). BCVA - best corrected visual acuity (vision with the best refractive correction)."),
    it("9. List down the uses of prism in ophthalmology.", 4,
       [("Diagnostic: measure deviation (prism cover test, Krimsky, prism bar), fusional vergence reserves, 4 prism dioptre base-out test (microtropia), detection of malingering, Maddox rod/ wing with prism", 1.5),
        ("Therapeutic: relieve diplopia (Fresnel press-on prisms in nerve palsies, decompensated phorias), convergence insufficiency (base-in for near), nystagmus (yoked prisms to null point), field expansion in hemianopia (Peli prisms), prism adaptation before squint surgery", 1.5),
        ("In instruments and lenses: slit lamp, keratometer and applanation tonometer (doubling prisms), gonioscope, indirect ophthalmoscope, binocular instruments; decentration-induced prism, slab-off", 1)],
       """Diagnostic uses: measuring the angle of strabismus (prism cover test, Krimsky test, prism bars); measuring fusional vergence reserves; the 4 prism dioptre base-out test for microtropia; tests for malingering (base-out prism, vertical prism to cause diplopia); with the Maddox rod or wing to measure phorias.
Therapeutic uses: relieving diplopia in nerve palsies or decompensated phorias (incorporated in spectacles or Fresnel press-on prisms); base-in prisms for near in convergence insufficiency; yoked prisms to move the null point in nystagmus or for abnormal head posture; field expansion in hemianopia (Peli prisms); prism adaptation before squint surgery; base-in prism in reading glasses for low vision patients using high adds.
In instruments and dispensing: doubling prisms in the keratometer and Goldmann applanation tonometer, prisms in the slit lamp and indirect ophthalmoscope, gonioscopy mirrors/ prisms, synoptophore and binocular instruments; prism by decentration of lenses and slab-off prism for anisometropia."""),
])
Q += case("optom2020", 2, T, C2, image=FIG, items=[
    it("1. What is the most probable diagnosis for the condition?", 3,
       [("Retinitis pigmentosa (rod-cone dystrophy), bilateral", 1.5),
        ("Justification: night blindness, gradual painless loss, classic triad - waxy disc pallor, arteriolar attenuation, bone-spicule pigmentation; constricted/ ring scotoma field; myopia, young age", 1.5)],
       "Bilateral retinitis pigmentosa (a rod-cone dystrophy). It fits because of the night blindness (difficulty seeing in low light), gradual painless bilateral loss of vision in a young person, the classic fundus triad - waxy pallor of the optic disc, attenuated arterioles and retinal (bone-spicule) pigmentation - the constricted visual field with peripheral (ring) loss, and the associated myopia."),
    it("2. How would you manage the condition? Describe in detail.", 12,
       [("Confirm and document: detailed history and pedigree (inheritance AD/ AR/ X-linked), ERG (reduced/ extinguished rod then cone responses), visual fields (Goldmann/ HFA), OCT (CME, EZ loss), fundus autofluorescence, colour vision, dark adaptation; genetic testing", 2.5),
        ("Look for systemic/ syndromic and treatable forms: Usher (hearing), Bardet-Biedl, Refsum (phytanic acid - diet), abetalipoproteinaemia (vitamin A/ E), Kearns-Sayre; refer to physician/ ENT", 1.5),
        ("Treat ocular complications: refraction and best correction; cystoid macular oedema (oral acetazolamide/ topical dorzolamide); posterior subcapsular cataract (surgery); glaucoma/ keratoconus if present", 2),
        ("Low vision rehabilitation: magnifiers, telescopes, field expansion (reverse telescope, prisms), filter/ tinted lenses (glare, photophobia), night vision devices, lighting, large print, assistive technology; orientation and mobility training (long cane)", 2.5),
        ("Education/ career and counselling: inform school (seating, large print, exam support), career guidance, avoid night driving; genetic counselling; psychological support; UV protection, healthy diet, no smoking; avoid high-dose vitamin E", 2),
        ("Newer options and follow-up: gene therapy (voretigene neparvovec for RPE65), retinal prosthesis, trials; review 6-12 monthly (VA, fields, OCT)", 1.5)],
       """1. Confirm the diagnosis and its type: detailed history (night blindness onset, progression, hearing loss, systemic symptoms) and family pedigree to find the inheritance (autosomal dominant, recessive or X-linked); electroretinography (reduced or extinguished rod, then cone responses - the key test); visual fields (Goldmann or automated) to document constriction/ ring scotoma; OCT of the macula (cystoid macular oedema, loss of the ellipsoid zone); fundus autofluorescence; colour vision and dark adaptometry; genetic testing where available.
2. Look for syndromic and treatable forms with the physician/ ENT: Usher syndrome (deafness), Bardet-Biedl syndrome (obesity, polydactyly, renal disease), Refsum disease (high phytanic acid - dietary restriction), abetalipoproteinaemia (vitamin A and E supplements), Kearns-Sayre syndrome (heart block).
3. Treat ocular complications: best refractive correction; cystoid macular oedema with oral acetazolamide or topical dorzolamide; posterior subcapsular cataract (common in RP) with cataract surgery when it limits vision; watch for glaucoma and keratoconus.
4. Low vision rehabilitation: assessment of functional needs; magnifiers and telescopes for distance and near (as a student he needs the blackboard and books); field expansion (reverse telescope, prisms) for the constricted field; filter/ tinted lenses (amber, yellow, CPF filters) for glare and photophobia and slow dark adaptation; good, even lighting, high contrast and large print; assistive technology (screen magnifiers, text-to-speech); night vision devices; orientation and mobility training with a long cane if fields are very narrow.
5. Education, career and counselling: inform the school (front seating, large print, extra time in exams, support for studies); career guidance towards jobs that do not need good fields or night vision; avoid night driving and driving with constricted fields; genetic counselling for the family; psychological support and counselling - a progressive, so far incurable disease; link with support groups.
6. General measures: UV-protective sunglasses, a balanced diet rich in vegetables and fish (omega-3), no smoking; vitamin A palmitate supplementation is controversial and needs liver monitoring; avoid high-dose vitamin E.
7. Newer treatments: gene therapy (voretigene neparvovec for RPE65 mutations), retinal prostheses and clinical trials in selected patients.
8. Follow-up every 6-12 months: visual acuity, refraction, fields and OCT to monitor progression and complications, and update low vision aids."""),
    it("3. Does the patient require referral to low vision clinic? Define low vision.", 4,
       [("Yes: best corrected VA 6/48 in the better eye (worse than 6/18) and a constricted field; progressive disease; needs aids for school", 2),
        ("WHO definition: impairment of visual functioning even after treatment and/ or standard refractive correction, with VA less than 6/18 to light perception, or a visual field less than 10 degrees from fixation, but who uses or is potentially able to use vision for planning/ executing a task", 2)],
       "Yes. His best corrected visual acuity is 6/48 in each eye, so the better eye is worse than 6/18, and he has a constricted visual field from a progressive disease; as a class XI student he needs help with distance (blackboard) and near (N18-N24) tasks, glare and night vision. Low vision (WHO): a person with low vision has impairment of visual functioning even after treatment and/ or standard refractive correction, and has a visual acuity of less than 6/18 to light perception, or a visual field of less than 10 degrees from the point of fixation, but who uses, or is potentially able to use, vision for the planning and/ or execution of a task."),
    it("4. If the target distance visual acuity for the student in the right eye is 6/12, calculate the telescopic magnification power required.", 4,
       [("Magnification = present (best corrected) acuity / target acuity = (6/12) / (6/48) = 48/12", 2),
        ("= 4x telescope (Galilean/ Keplerian; e.g. 4x monocular telescope for the board)", 2)],
       "Telescopic magnification = target acuity / present best corrected acuity = (6/12) / (6/48) = 48/12 = 4x. A 4x telescope (for example a hand-held or spectacle-mounted monocular telescope for the right eye) is needed for the student to read the blackboard at 6/12."),
    it("5. In regard to the visual field (see the figure):\n(i) What type of visual field test was performed? (3 marks)\n(ii) Is it the visual field analysis of the right eye or left eye? Justify your answer. (3 marks)\n(iii) What indicators would you check to see if the test results are reliable or not? (4 marks)", 10,
       [("(i) Automated static threshold perimetry - Humphrey field analyser, central 30-2 programme (30 degrees marked on the axis), greyscale printout (darker = less sensitive)", 3),
        ("(ii) Right eye: the blind spot (dense dark patch) lies about 15 degrees to the right of fixation, i.e. in the temporal field; fields are plotted as the patient sees them", 3),
        ("(iii) Fixation losses (blind spot monitoring, acceptable under 20%), false positives (under 15%, trigger-happy), false negatives (under 33%), gaze tracking; also test duration, correct near lens/ pupil size, ptosis/ lens rim artefact, learning effect", 4)],
       """(i) Automated static threshold perimetry - a Humphrey field analyser central 30-2 test (the horizontal axis is marked to 30 degrees), shown as a greyscale printout in which darker areas mean lower sensitivity. It shows marked peripheral constriction with dense peripheral loss, sparing the central field - typical of retinitis pigmentosa.
(ii) Right eye. Visual fields are plotted as the patient sees them, and the physiological blind spot lies about 15 degrees temporal to fixation, just below the horizontal meridian. In this printout the dense dark patch at about 15 degrees lies to the right of fixation, which is the temporal field of the right eye.
(iii) Reliability indices: fixation losses (checked by presenting stimuli in the blind spot or by a gaze tracker - acceptable under about 20%); false positive errors (pressing the button when no stimulus is shown - a 'trigger-happy' patient; acceptable under about 15%); false negative errors (not responding to a brighter stimulus at a point already seen - inattention or fatigue; acceptable under about 33%); the gaze-tracking record. Also check the test duration, the correct near correction and pupil size, artefacts from the lens rim or ptosis, and the learning effect (repeat the test if unreliable)."""),
    it("6. Tabulate the differences between LogMAR and Snellen visual acuity charts.", 6,
       [("LogMAR: 5 letters per row on every line (equal task); Snellen: fewer letters at the top, more at the bottom", 1),
        ("LogMAR: letter size progresses geometrically (0.1 log unit, 1.2589x per line); Snellen: irregular steps", 1),
        ("LogMAR: spacing between letters and rows proportional to letter size (crowding equal); Snellen: not proportional", 1),
        ("LogMAR: letter-by-letter scoring (0.02 per letter), more accurate, repeatable - research/ trials (ETDRS); Snellen: line scoring, fraction notation", 1.5),
        ("LogMAR: test at 4 m (or 3 m), notation 0.0 = 6/6, 1.0 = 6/60; Snellen: 6 m (20 ft), quick, cheap, familiar - routine clinics", 1.5)],
       """LogMAR chart | Snellen chart
Letters per line: 5 letters on every line, so each line is an equal task | 1 letter at the top, more letters on lower lines
Size progression: regular geometric steps of 0.1 log unit (each line 1.26 times larger) | irregular steps between lines
Spacing: letter and row spacing proportional to letter size (equal crowding on every line) | spacing not proportional; crowding differs
Scoring: letter by letter (each letter 0.02 log units) - precise and repeatable | by the last line read (fraction such as 6/12, sometimes with +/-)
Notation: logarithm of the minimum angle of resolution - 0.0 = 6/6, 0.3 = 6/12, 1.0 = 6/60 | fraction: test distance / distance at which the letter subtends 5 minutes of arc
Distance: usually 4 m (ETDRS) or 3 m, easy to change with correction | 6 m (20 feet)
Use: research, clinical trials, low vision and monitoring small changes; better for statistics | quick routine clinical and screening use; cheap and familiar
Low acuity: can measure below 6/60 by moving closer and scoring letters | few large letters, poor measurement of low vision"""),
    it("7. List down four causes of gradual painless decrease of vision. Explain any one of them briefly. (2+4 marks)", 6,
       [("Any four: refractive error/ presbyopia, cataract, primary open-angle glaucoma, dry AMD, diabetic retinopathy/ maculopathy, retinitis pigmentosa, optic atrophy, corneal dystrophy, keratoconus", 2),
        ("One explained (e.g. senile cataract): definition (opacity of the lens), types (nuclear, cortical, PSC), symptoms (glare, myopic shift, monocular diplopia), signs, management (refraction, MSICS/ phaco with IOL) - or similar depth for another cause", 4)],
       """Causes: refractive error and presbyopia; cataract; primary open-angle glaucoma; dry age-related macular degeneration; diabetic retinopathy and maculopathy; retinitis pigmentosa and other retinal dystrophies; optic atrophy; corneal dystrophies and keratoconus.
Cataract (explained): a cataract is any opacity of the crystalline lens. Age-related (senile) cataract is the commonest cause of blindness in the world; other causes are diabetes, steroids, trauma, uveitis, radiation and congenital causes. Types: nuclear (sclerosis - brown lens, myopic shift and 'second sight' for near), cortical (spokes from the periphery - glare) and posterior subcapsular (on the visual axis - glare and poor near vision, early disability). Symptoms: gradual painless blurring of vision, glare and haloes in bright light, reduced contrast and colour, frequent change of glasses, monocular diplopia. Signs: reduced acuity not improving fully with pinhole, a dull or black-against-red reflex on distant direct ophthalmoscopy/ retinoscopy, lens opacity on slit lamp. Management: early - updated glasses, good lighting, anti-glare; when vision limits daily life - surgery (MSICS or phacoemulsification with a posterior chamber IOL), with biometry beforehand and refraction after surgery."""),
    it("8. What is the type of refractive error present in the left eye? With the help of a ray diagram, explain how the image is formed on the retina in the left eye. (1+4 marks)", 5,
       [("Compound myopic astigmatism, with-the-rule (left eye -1.00 DS/-1.00 DC x 180: horizontal meridian -1.00 D, vertical meridian -2.00 D)", 1),
        ("Diagram: parallel rays, Sturm's conoid; both focal lines in front of the retina", 1.5),
        ("Vertical meridian (more powerful, -2.00) focuses first as a horizontal line; horizontal meridian (-1.00) focuses next as a vertical line; circle of least confusion between them", 1.5),
        ("Retina lies behind both focal lines - a blurred, distorted (elliptical) image; corrected by -1.00 DS/-1.00 DC x 180", 1)],
       """The left eye has compound myopic astigmatism, with-the-rule: -1.00 DS/-1.00 DC x 180 means the horizontal meridian needs -1.00 D and the vertical meridian -2.00 D, so both meridians are myopic and the vertical meridian is the stronger.
Image formation (ray diagram - Sturm's conoid): parallel rays from a distant point enter the eye. The vertical meridian (2 D more myopic than emmetropia) brings its rays to a focus first, well in front of the retina, forming a horizontal focal line. The horizontal meridian (1 D myopic) focuses later, but still in front of the retina, forming a vertical focal line. Between the two lines lies the circle of least confusion. Because the retina lies behind both focal lines, the image on it is a blurred, elliptical patch rather than a point, so vision is blurred and distorted at all distances. A -1.00 DS/-1.00 DC x 180 lens moves both focal lines back onto the retina."""),
])
PATTERN = STANDARD
