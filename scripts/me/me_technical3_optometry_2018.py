"""ME Technical Paper III (Subject Specialisation Paper), Optometry, BCSE 2018 (exam held 7 October 2018) - real paper
(PDF sent by the founder). Standard pattern, same as the 2025 Optometry paper (the latest), so it is ADDED to the
pattern. The 2018 paper already has the 2025 layout (30 MCQs, four 5-mark short answers, Case I or II x 50; both cases
total 50 as printed).
Repeats: none found. Every item was checked against all live Optometry stems (2019-2025). Kept although the topic is
close to a live question (different question, different answer): MCQ 13 (Hofstetter average amplitude at 15 years)
beside 2023 Case I Q6 (minimum, average and maximum amplitude for that patient); MCQ 25 (NOT an indication for ocular
prosthesis) beside the 2020 short answer 'What is ocular prosthesis? Write down the indications'; MCQ 8 (preventing
ophthalmia neonatorum) beside the live short note on ophthalmia neonatorum; short answer 1a (define low vision) beside
the 2021 case part 'Does the patient require referral to low vision clinic? Define low vision'; short answer 2 (FDDT
among ten abbreviations) beside the 2023 case part 'Expand FDDT. Describe the procedure ...'; short answer 4 (allergic
conjunctivitis) beside the live VKC and allergic conjunctivitis MCQs.
Re-layout: short answer 2 has ten half-mark abbreviations (a-j); the builder reads parts a) to e) only, so they are
paired into five 1-mark parts (OU + ROP, OCT + DVD, VKC + ARMD, FDDT + OSSN, RAAB + PERRLA). Marks unchanged.
Replaced by new MCQs (marked new):
- 5 (light reflex absent, near reflex present: both Argyll Robertson and Adie's tonic pupil show light-near dissociation
  - two answers);
- 7 (Erber and Osborn acuity for facial cues at 1 m: the original figure could not be confirmed on the web - searched
  'Perception of facial cues by adults with low vision', J Vis Impair Blind 1994; not found);
- 9 (fluorescein NOT TRUE: the solubility figure in a) cannot be confirmed and b) 'stains dead cells' is disputed
  (classically fluorescein pools in epithelial defects, rose bengal stains devitalised cells) - no single answer);
- 11 (retinoscopy through media opacities: 'radical' (close) retinoscopy, a brighter/ spot source and off-axis viewing
  are all taught - no single answer);
- 15 (ideal consulting-room illumination in lux: no confirmed standard among the options);
- 16 (SRK NOT TRUE: a) is only partly true (SRK II adjusts A by axial length) and textbooks give different accuracy
  ranges - no single answer);
- 17 (silver wiring stage: Keith-Wagener-Barker and Scheie grade arteriolar changes differently (silver wiring is Scheie
  sclerosis grade 4, KWB grade 2-3 in different sources) - no single answer);
- 24 (measure of the risk of a new condition in a period: 'incidence proportion' (cumulative incidence, the risk) and
  'incidence' are both defended - no single answer);
- 26 (cosmetically desirable pantoscopic tilt: sources give 8-12 degrees or about 10 degrees - 9 and 12 both fit);
- 30 (VA falls at very high luminance: 'veiling glare' and 'disability glare' both fit - veiling glare is the cause of
  disability glare).
Notes for the expert: MCQ 2 key is per eye (each eye looks 2 mm inside the optical centre: 0.2 cm x 3 D = 0.6 prism
dioptre base out per eye, 1.2 total). MCQ 8 key is 1% silver nitrate (the classical Crede prophylaxis asked by the
question; erythromycin ointment or povidone-iodine are used now). MCQ 14 key atropine 1% ointment (textbook drug of
choice under 5 years; cyclopentolate is widely used in practice). MCQ 25 key adherent leucoma (treated with keratoplasty
or a cosmetic contact lens, not a prosthesis). Case II: a marginal tear meniscus height of 0.5 mm is at the upper end of
normal, so the model bases the dry eye diagnosis on the symptoms and the surface signs (keratinisation, redness) and asks
for tests. Case II Q6 has no over-refraction: the model gives the trial lens power with the axis compensated by LARS
(rotated 20 degrees left -> add 20: -2.50/-1.25 x 110). Case II Q5 contact lens powers are vertex-corrected at 12 mm.
Text tidy-up: MCQ 6 organism names spelled correctly; MCQ 20 'comotio' -> 'commotio'; MCQ 25 'Microphthlmos' ->
'Microphthalmos', 'Anopthalmic' -> 'Anophthalmic'; MCQ 27 'Bechet's' -> 'Behcet's'; MCQ 28 'Contract' -> 'Contrast';
Case II 'gritiness' -> 'grittiness'. Case I Q9 and Case II Q7 ask for drawings (answers uploaded as photos). No figures
in the paper.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Optometry): BCSE 2018, batch 1"
GROUP_TAG = "optom2018"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "optometry"
ADDS_TO_PAPER = True  # 2025 is the latest Optometry paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Optometry"

MCQ = r"""[
{
"n": 1,
"stem": "Retinal change specific in proliferative diabetic retinopathy is",
"opts": [
"A-V shunt.",
"microaneurysm.",
"neovascularization.",
"soft cotton wool exudates."
]
},
{
"n": 2,
"stem": "A person wears a distance correction of +3.00 DS with IPD of 66mm. What amount of prismatic effect will be induced by the distance correction at the near IPD of 62 mm?",
"opts": [
"0.4 pd BI",
"0.6 pd BI",
"0.4 pd BO",
"0.6 pd BO"
]
},
{
"n": 3,
"stem": "Which of the following chemical substances can penetrate deep into the ocular tissues?",
"opts": [
"Acetic acid",
"Calcium oxide",
"Sulphuric acid",
"Hydrochloric acid"
]
},
{
"n": 4,
"stem": "Ms. Yangdon was diagnosed with progressive keratoconus and was interested to wear scleral lenses. What procedure would you advise before you prescribe scleral lenses?",
"opts": [
"Argon laser",
"Intacs implantation",
"Penetrating keratoplasty",
"Corneal collagen crosslinking"
]
},
{
"n": 5,
"stem": "The light reflex is absent, but the near reflex is present in",
"opts": [
"Argyll Robertson pupil.",
"Adie’s tonic pupil.",
"Marcus-Gunn pupil.",
"Wernicke’s heminopic pupil."
]
},
{
"n": 6,
"stem": "Most common organism isolated from corneal ulcers in patients of chronic dacryocystitis is",
"opts": [
"Escherichia coli.",
"Pseudomona ariginosa.",
"Streptococcal pneumonae.",
"Staphylococcus epididermis."
]
},
{
"n": 7,
"stem": "According to Erber and Osborn, detection of subtle facial cues and eye contact is possible from a distance of one meter if the visual acuity is better than",
"opts": [
"6/18",
"6/24",
"6/36",
"6/60"
]
},
{
"n": 8,
"stem": "Ophthalmia neonatorum can be prevented by the use of",
"opts": [
"Penicillin drops.",
"1% Silver nitrate.",
"normal saline drops.",
"frequent eye washes."
]
},
{
"n": 9,
"stem": "Which of the following statements is NOT TRUE about fluorescein stain in ophthalmology?",
"opts": [
"Solubility of fluorescein water is 50 percent at 15o C.",
"Stains dead epithelial cells bright green with cobalt blue.",
"Promotes growth of Pseudomonas aeruginosa in solution.",
"High molecular fluorescein strip is used for soft contact lens fitting."
]
},
{
"n": 10,
"stem": "Universal Eye Health: a Global Action Plan 2014–2019 mandates the WHO member states to decrease the prevalence of visual impairment by",
"opts": [
"15% from 2010 to 2019.",
"15% from 2014 to 2019.",
"25% from 2010 to 2019.",
"25% from 2014 to 2019."
]
},
{
"n": 11,
"stem": "In presence of media opacities, the best way to perform retinoscopy is",
"opts": [
"to use concave setting.",
"to use spot retinoscopy.",
"to use streak retinoscopy.",
"to perform off axis retinoscopy."
]
},
{
"n": 12,
"stem": "Which of the following statements is true about anti-reflective coatings (ARC)?",
"opts": [
"ARC absorbs ultraviolet light.",
"ARC can only be used on plastic lenses.",
"ARC cause the lenses to grow dark in bright light.",
"ARC is based on the principle of destructive interference."
]
},
{
"n": 13,
"stem": "What is the average amplitude of accommodation as per Hofstetter’s formula for a 15 year old?",
"opts": [
"10 D",
"12 D",
"14 D",
"16 D"
]
},
{
"n": 14,
"stem": "The ideal cycloplegic for children below 5 years for retinoscopy is",
"opts": [
"atropine 1% ointment three times for three days.",
"homatropine 2% every 10 minutes for three times.",
"phenylephrine 10% every 5 minutes for three times.",
"cyclopentolate 1% every 15 minutes for three times ."
]
},
{
"n": 15,
"stem": "The ideal illumination for consultation room of an ophthalmologist or optometrist is",
"opts": [
"100 lux.",
"200 lux.",
"300 lux.",
"400 lux."
]
},
{
"n": 16,
"stem": "Regarding the SRK formula for IOL calculation, which of the following is NOT TRUE?",
"opts": [
"The SRK II uses a higher A constant than SRK.",
"The SRKII is a more accurate formula than SRK.",
"The SRK formula is not accurate for eye shorter than 22 mm.",
"The SRK formula is not accurate for eye longer than 24.5 mm."
]
},
{
"n": 17,
"stem": "Silver wiring of arterioles is seen in which stage of hypertensive retinopathy?",
"opts": [
"1",
"2",
"3",
"4"
]
},
{
"n": 18,
"stem": "Asymmetric Corneal Technology is incorporated by",
"opts": [
"Scleral lenses.",
"Rose K lenses.",
"Ortho-K lenses.",
"Piggy bag lenses."
]
},
{
"n": 19,
"stem": "During accommodation all the following changes occur EXCEPT:",
"opts": [
"Pupil contracts",
"Lens becomes thinner",
"Anterior chamber shallows",
"Anterior and posterior surface of the lens become convex"
]
},
{
"n": 20,
"stem": "A patient was hit by a tennis ball on his eye, which used to have 6/6 vision. External eye examination showed no abnormalities. Vision dropped to hand movement, but red reflex was normal. Possible diagnosis is",
"opts": [
"comotio retinae.",
"traumatic uveitis.",
"traumatic cataract.",
"vitreous hemorrhage."
]
},
{
"n": 21,
"stem": "The impact resistance of a lens material can be determined by",
"opts": [
"Tabor test.",
"Bayer’s test.",
"Drop ball test.",
"Caliber’s test."
]
},
{
"n": 22,
"stem": "A four year old child presents with alternate esotropia dating for one year. The first step management is",
"opts": [
"proper refraction.",
"prism prescription.",
"surgical correction.",
"exercise on synoptophore."
]
},
{
"n": 23,
"stem": "Red-green glasses are used in all of the following tests EXCEPT:",
"opts": [
"TNO test",
"Hess screen",
"Maddox wing",
"Diplopia charting"
]
},
{
"n": 24,
"stem": "The measure of the risk of developing some new condition within a specified period of time:",
"opts": [
"Etiology",
"Incidence",
"Prevalence",
"Incidence proportions"
]
},
{
"n": 25,
"stem": "Which of the following is NOT an indication for ocular prosthesis?",
"opts": [
"Phthisis bulbi",
"Microphthlmos",
"Adherent leucoma",
"Anopthalmic socket"
]
},
{
"n": 26,
"stem": "What degree of pantoscopic tilt is usually considered cosmetically desirable?",
"opts": [
"3",
"6",
"9",
"12"
]
},
{
"n": 27,
"stem": "Granulomatous uveitis occurs in all of the following EXCEPT",
"opts": [
"Tuberculosis.",
"VKH syndrome",
"Bechet’s disease",
"Sarcoidosis"
]
},
{
"n": 28,
"stem": "Which of the following is NOT a stimulus related factor affecting visual acuity?",
"opts": [
"Contract of the stimulus",
"Retinal locus of stimulus",
"Luminance of test object",
"Geometrical configuration of stimulus"
]
},
{
"n": 29,
"stem": "All of the following are reliability indices in Humphrey Visual Field analysis EXCEPT:",
"opts": [
"fixation loss.",
"false positive errors.",
"false negative errors.",
"pattern standard deviation."
]
},
{
"n": 30,
"stem": "If the luminance is increased beyond a level, the visual acuity will suffer because of",
"opts": [
"reflections.",
"veiling glare.",
"disability glare.",
"disconfort glare."
]
}
]
"""
FIX = {
    6: {"opts": ["Escherichia coli.", "Pseudomonas aeruginosa.", "Streptococcus pneumoniae.", "Staphylococcus epidermidis."]},
    14: {"opts": ["atropine 1% ointment three times for three days.", "homatropine 2% every 10 minutes for three times.", "phenylephrine 10% every 5 minutes for three times.", "cyclopentolate 1% every 15 minutes for three times."]},
    20: {"opts": ["commotio retinae.", "traumatic uveitis.", "traumatic cataract.", "vitreous hemorrhage."]},
    25: {"opts": ["Phthisis bulbi", "Microphthalmos", "Adherent leucoma", "Anophthalmic socket"]},
    27: {"opts": ["Tuberculosis.", "VKH syndrome", "Behcet’s disease", "Sarcoidosis"]},
    28: {"opts": ["Contrast of the stimulus", "Retinal locus of stimulus", "Luminance of test object", "Geometrical configuration of stimulus"]},
}
KEY = {
    1: ("c", "New vessels (neovascularisation of the disc or elsewhere) define proliferative diabetic retinopathy; microaneurysms and cotton wool spots occur in non-proliferative disease."),
    2: ("d", "Each eye converges 2 mm inside the optical centre (66 - 62 = 4 mm in all): Prentice's rule P = 0.2 cm x 3.00 D = 0.6 prism dioptre per eye; for a plus lens the base is towards the optical centre, i.e. base out."),
    3: ("b", "Alkalis such as calcium oxide (lime) saponify cell-membrane lipids and penetrate deep into the eye; acids coagulate surface proteins, forming a barrier that limits penetration."),
    4: ("d", "Corneal collagen cross-linking (riboflavin + UVA) stiffens the cornea and halts progression of keratoconus; it is done first, then the eye is fitted with scleral lenses for vision."),
    6: ("c", "Streptococcus pneumoniae (pneumococcus) from an infected lacrimal sac is the classic cause of hypopyon corneal ulcer (ulcus serpens) in chronic dacryocystitis."),
    8: ("b", "Crede's prophylaxis with 1% silver nitrate at birth prevents gonococcal ophthalmia neonatorum (erythromycin ointment or povidone-iodine are used now); penicillin drops, saline and eye washes do not reliably prevent it."),
    10: ("c", "The WHO Global Action Plan 2014-2019 set a global target to reduce the prevalence of avoidable visual impairment by 25% by 2019 from the 2010 baseline."),
    12: ("d", "Anti-reflection coatings are thin layers about a quarter-wavelength thick: light reflected from the two surfaces cancels by destructive interference; they do not absorb UV or darken, and are used on glass and plastic."),
    13: ("c", "Hofstetter's average amplitude = 18.5 - 0.3 x age = 18.5 - 4.5 = 14 D."),
    14: ("a", "Atropine 1% eye ointment (three times a day for three days) is the textbook cycloplegic of choice under 5 years (strong ciliary muscle tone, esotropia); homatropine is weaker and phenylephrine is a mydriatic only."),
    18: ("b", "Asymmetric Corneal Technology (ACT) is a peripheral-curve design feature of Rose K2 lenses (Rose K2 IC/ post-graft) that lets the lens edge follow an asymmetric cornea."),
    19: ("b", "During accommodation the lens becomes thicker and more convex (especially the anterior surface), the pupil constricts and the anterior chamber becomes shallower."),
    20: ("a", "Blunt trauma with sudden loss of vision but a clear media (normal red reflex) and no external injury suggests commotio retinae (Berlin's oedema); vitreous haemorrhage and cataract would dull the red reflex."),
    21: ("c", "The drop ball test (FDA: a 5/8-inch steel ball dropped from 50 inches onto the lens) tests impact resistance of spectacle lenses."),
    22: ("a", "Childhood esotropia is first managed by full cycloplegic refraction and correction of the refractive error (accommodative component), with amblyopia treatment, before considering prisms or surgery."),
    23: ("c", "The Maddox wing uses a septum to dissociate the eyes, not red-green glasses; TNO (red-green anaglyph), Hess/ Lees screen and diplopia charting use red-green or red-free goggles."),
    25: ("c", "Phthisis bulbi, microphthalmos and an anophthalmic socket are indications for an ocular prosthesis or scleral shell; adherent leucoma is managed by keratoplasty, optical iridectomy or a cosmetic contact lens."),
    27: ("c", "Behcet's disease causes non-granulomatous uveitis (with hypopyon and vasculitis); tuberculosis, VKH syndrome and sarcoidosis cause granulomatous uveitis."),
    28: ("b", "Retinal locus (where the image falls - fovea or periphery) is a factor of the observer's eye; contrast, luminance and the configuration of the test object are stimulus factors."),
    29: ("d", "Fixation losses, false positives and false negatives are reliability indices; pattern standard deviation is a global index of field loss."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "A relative afferent pupillary defect (Marcus Gunn pupil) is best detected by",
            ["The swinging flashlight test", "The near reflex test", "Cover-uncover test", "Applanation tonometry"], "a",
            "Swinging a light between the eyes: when the light moves to the eye with optic nerve or extensive retinal disease both pupils dilate, because its afferent input is weaker."),
    new_mcq(2, T, "By Kestenbaum's rule, the starting reading add for a low vision patient with distance visual acuity of 6/60 is about",
            ["+2.50 D", "+6.00 D", "+10.00 D", "+20.00 D"], "c",
            "Kestenbaum's rule: the add (in dioptres) is the reciprocal of the Snellen fraction - 60/6 = +10.00 D (to read about 1M print); it is then adjusted for the print size needed."),
    new_mcq(3, T, "After instilling fluorescein and viewing with the cobalt blue filter, an area of corneal epithelial loss appears",
            ["Bright green", "Red", "Dark blue", "Black"], "a",
            "Fluorescein fills epithelial defects and fluoresces bright green under cobalt blue light; intact epithelium does not take up the dye."),
    new_mcq(4, T, "Retinoscopy at a working distance of 67 cm is neutralised with a +3.00 DS lens. The patient's refractive error is",
            ["+1.50 DS", "+3.00 DS", "+4.50 DS", "-1.50 DS"], "a",
            "Subtract the working-distance lens (1/0.67 m = 1.50 D): +3.00 - 1.50 = +1.50 DS."),
    new_mcq(5, T, "Distance visual acuity is tested at 6 metres mainly because at this distance",
            ["Rays from the chart are practically parallel, so accommodation is relaxed", "The letters look largest", "The pupil dilates fully", "Colour vision is at its best"], "a",
            "Rays from 6 m reach the eye nearly parallel (vergence about 0.17 D), so little or no accommodation is used and the true distance refractive status is measured."),
    new_mcq(6, T, "In the SRK formula (P = A - 2.5L - 0.9K), if the measured axial length is 1 mm longer than the true value, the calculated IOL power will be about",
            ["2.5 D too low", "2.5 D too high", "0.9 D too low", "Unchanged"], "a",
            "Each 1 mm of axial length changes the IOL power by about 2.5 D; an over-long reading gives a lens about 2.5 D too weak, leaving the patient hyperopic."),
    new_mcq(7, T, "In the Keith-Wagener-Barker classification, hypertensive retinopathy with swelling of the optic disc (papilloedema) is grade",
            ["1", "2", "3", "4"], "d",
            "KWB grade 4 = grade 3 changes (haemorrhages, cotton wool spots, exudates) plus papilloedema (malignant hypertension)."),
    new_mcq(8, T, "The sensitivity of a vision screening test is the proportion of",
            ["People with the disease who test positive", "People without the disease who test negative", "Positive tests that are true cases", "All people tested who have the disease"], "a",
            "Sensitivity = true positives / all with the disease; specificity = true negatives / all without the disease; positive predictive value = true positives / all positive tests."),
    new_mcq(9, T, "When a spectacle frame has pantoscopic tilt, the optical centre of the lens should be lowered by about",
            ["0.5 mm for every 2 degrees of tilt", "1 mm for every 2 degrees of tilt", "2 mm for every 1 degree of tilt", "4 mm whatever the tilt"], "b",
            "The optical axis should pass through the eye's centre of rotation: lower the optical centre about 1 mm below the pupil for every 2 degrees of pantoscopic tilt."),
    new_mcq(10, T, "Glare that causes annoyance or discomfort without measurably reducing visual performance is called",
            ["Disability glare", "Discomfort glare", "Veiling glare", "Specular reflection"], "b",
            "Discomfort glare is unpleasant but does not reduce acuity or contrast; disability glare (from scattered, veiling light) reduces retinal image contrast and visual performance."),
    saq(1, T, """Define the following terms.
a) Low vision (1 mark)
b) Keratoconus (1 mark)
c) Sports vision (1 mark)
d) Vision therapy (1 mark)
e) Convergence insufficiency (1 mark)""",
        [("a) Low vision (WHO): impairment of visual function even after treatment and/ or standard refractive correction, with visual acuity less than 6/18 to light perception, or visual field less than 10 degrees from fixation, but who uses or can potentially use vision for planning or executing a task", 1),
         ("b) Keratoconus: a bilateral, asymmetric, non-inflammatory progressive corneal ectasia in which the central/ paracentral cornea thins and protrudes into a cone, causing irregular astigmatism and myopia", 1),
         ("c) Sports vision: the branch of optometry concerned with the visual needs of sport - correcting and protecting vision (eye protection) and assessing and training visual skills (dynamic acuity, depth perception, eye-hand coordination, reaction time, peripheral awareness) to improve performance", 1),
         ("d) Vision therapy: an individualised, supervised programme of eye exercises and activities (lenses, prisms, filters, computer/ instrument procedures) to treat binocular vision, accommodative, eye movement and some perceptual disorders, e.g. convergence insufficiency, amblyopia", 1),
         ("e) Convergence insufficiency: a binocular vision disorder with difficulty converging and keeping the eyes converged at near - exophoria greater at near than distance, remote near point of convergence, reduced positive fusional vergence; symptoms of eyestrain, headache, diplopia and blur on reading", 1)],
        """a) Low vision: a person with low vision has impairment of visual function even after treatment and/ or standard refractive correction, with a visual acuity of less than 6/18 down to light perception, or a visual field of less than 10 degrees from the point of fixation, but who uses, or is potentially able to use, vision for planning or doing a task (WHO).
b) Keratoconus: a bilateral but usually asymmetric, non-inflammatory, progressive thinning (ectasia) of the cornea in which the central or paracentral cornea protrudes forward into a cone shape, causing progressive myopia and irregular astigmatism; it usually starts at puberty.
c) Sports vision: the area of optometry that deals with vision in sport - correcting refractive errors for sport, prescribing protective eyewear, and assessing and training visual skills such as dynamic visual acuity, depth perception, eye-hand coordination, visual reaction time and peripheral awareness to improve performance and safety.
d) Vision therapy: a supervised, individually planned programme of eye and visual exercises using lenses, prisms, filters, instruments and computer procedures to improve binocular, accommodative and eye-movement skills - used for convergence insufficiency, accommodative problems and amblyopia.
e) Convergence insufficiency: a common binocular vision disorder in which the eyes cannot converge well enough or keep converged for near work; there is exophoria greater at near than at distance, a receded near point of convergence and reduced positive fusional vergence, causing eyestrain, headaches, blur and double vision when reading."""),
    saq(2, T, """Elaborate the following abbreviations used in ophthalmology and optometry.
a) OU and ROP (1 mark)
b) OCT and DVD (1 mark)
c) VKC and ARMD (1 mark)
d) FDDT and OSSN (1 mark)
e) RAAB and PERRLA (1 mark)""",
        [("a) OU - oculus uterque (both eyes); ROP - retinopathy of prematurity (0.5 each)", 1),
         ("b) OCT - optical coherence tomography; DVD - dissociated vertical deviation (0.5 each)", 1),
         ("c) VKC - vernal keratoconjunctivitis; ARMD - age-related macular degeneration (0.5 each)", 1),
         ("d) FDDT - fluorescein dye disappearance test; OSSN - ocular surface squamous neoplasia (0.5 each)", 1),
         ("e) RAAB - rapid assessment of avoidable blindness; PERRLA - pupils equal, round, reactive to light and accommodation (0.5 each)", 1)],
        """a) OU - oculus uterque (both eyes); ROP - retinopathy of prematurity.
b) OCT - optical coherence tomography; DVD - dissociated vertical deviation.
c) VKC - vernal keratoconjunctivitis; ARMD - age-related macular degeneration.
d) FDDT - fluorescein dye disappearance test; OSSN - ocular surface squamous neoplasia.
e) RAAB - rapid assessment of avoidable blindness; PERRLA - pupils equal, round, reactive to light and accommodation."""),
    saq(3, T, "Write a short note on management of anisometropic amblyopia.",
        [("Definition/ diagnosis: unilateral reduced BCVA due to unequal refractive error (e.g. ≥1 D hyperopic, ≥1.5 D astigmatic, ≥3 D myopic anisometropia) with no organic cause; cycloplegic refraction, fundus check to exclude pathology (1)", 1),
         ("Full optical correction of both eyes from cycloplegic refraction worn full time (refractive adaptation), 12-18 weeks - alone improves many cases; contact lenses for high anisometropia/ aniseikonia (1.5)", 1.5),
         ("Occlusion (patching the better eye 2-6 h/day by severity, PEDIG) or atropine penalisation of the better eye; binocular/ dichoptic therapy and near activities as adjunct (1.5)", 1.5),
         ("Follow-up every 4-8 weeks (VA, compliance, reverse amblyopia), taper therapy to prevent recurrence; best results before 7-8 years but older children can respond; education of parents/ school; refractive surgery rarely (1)", 1)],
        """Anisometropic amblyopia is reduced best-corrected vision in one eye caused by a difference in refractive error between the eyes (for example 1 D or more of hyperopia, 1.5 D of astigmatism or 3 D of myopia), with no structural cause. Management:
1. Diagnosis: accurate visual acuity for age, cycloplegic refraction, and examination of the media and fundus to exclude organic disease; check binocular status and fixation.
2. Optical correction: prescribe the full cycloplegic correction for both eyes, worn full time. Refractive correction alone (refractive adaptation over about 12-18 weeks) improves vision substantially in many children. Contact lenses are useful when the anisometropia is high and causes aniseikonia, or in unilateral aphakia.
3. If vision is still reduced: occlude the better eye (patching 2 hours a day for moderate and about 6 hours a day for severe amblyopia, per PEDIG trials) or use atropine 1% penalisation of the better eye; binocular (dichoptic) games and near activities during patching can be added.
4. Follow-up every 4-8 weeks to check acuity, compliance and the better eye (reverse amblyopia); when vision stabilises, taper treatment gradually to reduce recurrence and keep the glasses.
5. Results are best when treatment starts early (before about 7-8 years), but older children and teenagers may still improve. Explain the treatment to parents and teachers to improve compliance."""),
    saq(4, T, "What is allergic conjunctivitis? Briefly describe its clinical features and management.",
        [("Definition: inflammation of the conjunctiva due to a hypersensitivity (mainly IgE-mediated type I) reaction to allergens (pollen, dust mite, animal dander); types - seasonal and perennial allergic, VKC, AKC, GPC (1)", 1),
         ("Clinical features: bilateral itching (hallmark), redness, watery/ stringy mucoid discharge, chemosis, lid swelling, papillae on the tarsal conjunctiva, associated rhinitis/ atopy; VKC - cobblestone papillae, Horner-Trantas dots, shield ulcer (2)", 2),
         ("Management: avoid allergen, cold compresses, preservative-free lubricants; topical antihistamine/ mast-cell stabiliser (olopatadine, ketotifen, sodium cromoglycate); short course of mild topical steroid under supervision (IOP monitoring) for severe cases; cyclosporine/ tacrolimus for VKC/ AKC; oral antihistamine; stop contact lenses during flare (2)", 2)],
        """Allergic conjunctivitis is inflammation of the conjunctiva caused by a hypersensitivity reaction - mainly an IgE-mediated (type I) reaction with mast-cell degranulation and histamine release - to allergens such as pollen, house dust mite and animal dander. Forms include seasonal and perennial allergic conjunctivitis, vernal keratoconjunctivitis, atopic keratoconjunctivitis and giant papillary conjunctivitis.
Clinical features: bilateral itching (the key symptom), redness, watering with a stringy mucoid discharge, burning and mild photophobia; on examination conjunctival hyperaemia, chemosis, lid swelling and papillae on the tarsal conjunctiva, often with allergic rhinitis or other atopy. In VKC there are giant cobblestone papillae, Horner-Trantas dots at the limbus and sometimes a shield ulcer.
Management: identify and avoid the allergen; cold compresses and preservative-free artificial tears to dilute allergens; topical dual-action antihistamine/ mast-cell stabilisers (olopatadine, ketotifen) or mast-cell stabilisers (sodium cromoglycate) for prevention; oral antihistamines for associated symptoms; a short course of a mild topical steroid for severe flares only under supervision with IOP monitoring; topical cyclosporine or tacrolimus for VKC and AKC; avoid rubbing the eyes and stop contact lens wear during flares."""),
]

C1 = """Case I
A 55 years old male teacher presented to the eye out-patient department (OPD) of the Phuentsholing General Hospital with a history of headache and difficulty in near vision. Distance visual acuity was 6/6 and near visual acuity was N12 at 40 cm.
On slit lamp examination, anterior segment was normal. Intraocular pressure with iCare tonometer was 25mmHg and 27mmHg on the right and left eye, respectively. On fundoscopy with direct ophthalmoscopy, the cup to disc ratio was 0.5:1 in the right eye and 0.7:1 in the left eye. The patient was corrected for presbyopia and referred on OPD basis to JDW National Referral Hospital (JDWNRH) for further investigations and management.
Based on the above information, answer the following questions."""
C2 = """Case II
Miss Eden, 32 years old accountant working in a private firm presents to Ophthalmology Department, JDW National Referral Hospital with complaint of dryness, grittiness and burning sensation of both eyes for past 6 months. Her best corrected visual acuity was 6/6 in both the eyes with -3.00/-0.50 x 90 in the right eye and -3.00/-1.50 x 90 in the left eye. On slit lamp examination, mild conjunctival keratinization and redness was noted. The marginal tear meniscus height was 0.5mm.
Based on the above information, answer the following questions:"""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("optom2018", 1, T, C1, items=[
    it("1. What could be the most probable reason for referral of the patient to JDWNRH?", 2,
       [("Suspected primary open-angle glaucoma (glaucoma suspect/ ocular hypertension): raised IOP 25 and 27 mmHg (> 21), enlarged and asymmetric cup-disc ratio (0.5 v 0.7, asymmetry ≥ 0.2), age 55, open angle/ normal anterior segment (1.5)", 1.5),
        ("Needs confirmation with specialist tests (Goldmann tonometry, gonioscopy, perimetry, OCT) and glaucoma management by an ophthalmologist (0.5)", 0.5)],
       "The patient is a glaucoma suspect - most probably primary open-angle glaucoma: the IOP is raised in both eyes (25 and 27 mmHg, above 21 mmHg), the cup-disc ratio is large in the left eye (0.7) with an asymmetry of 0.2 between the eyes, he is over 40 and the anterior segment is normal (suggesting an open angle). He was referred so that the diagnosis can be confirmed with specialist tests (applanation tonometry, gonioscopy, visual fields, OCT) and treatment started by an ophthalmologist."),
    it("2. What further investigations would you advise to confirm your diagnosis? Describe all the available diagnostic procedures briefly.", 10,
       [("Tonometry: Goldmann applanation (gold standard), repeat/ diurnal IOP phasing; central corneal thickness by pachymetry to interpret IOP (2)", 2),
        ("Gonioscopy (Goldmann/ Zeiss lens; Shaffer grading) to confirm an open angle and exclude angle closure/ secondary causes (2)", 2),
        ("Optic disc evaluation: dilated stereoscopic slit lamp biomicroscopy (78/90 D), ISNT rule, rim notching, disc haemorrhage, peripapillary atrophy, RNFL defects; disc photographs for record (2)", 2),
        ("Perimetry: standard automated perimetry (Humphrey 24-2/ 30-2 SITA) - nasal step, paracentral, arcuate (Bjerrum) defects; reliability and global indices (MD, PSD); repeat to confirm (2)", 2),
        ("Imaging: OCT of RNFL and ganglion cell complex (or HRT/ GDx); plus best-corrected VA, pupils/ RAPD, family and systemic history (2)", 2)],
       """1. Tonometry: repeat IOP with the Goldmann applanation tonometer (gold standard) and, if possible, diurnal IOP phasing to see the peak and fluctuation; central corneal thickness by ultrasound or optical pachymetry, because a thick or thin cornea makes the reading falsely high or low.
2. Gonioscopy: with a Goldmann or Zeiss four-mirror lens to grade the angle (Shaffer) and confirm that it is open, excluding angle closure and secondary causes (pigment dispersion, pseudoexfoliation, angle recession).
3. Optic disc and RNFL examination: dilated stereoscopic examination with the slit lamp and a 78 D or 90 D lens - vertical cup-disc ratio, neuroretinal rim (ISNT rule), notching, disc haemorrhages, peripapillary atrophy, nerve fibre layer defects - and disc photographs as a baseline.
4. Perimetry: standard automated perimetry (Humphrey 24-2 or 30-2 SITA) to look for glaucomatous defects (nasal step, paracentral scotoma, arcuate/ Bjerrum defect), checking reliability indices and global indices (MD, PSD, GHT); a defect is confirmed on repeat testing.
5. Imaging: optical coherence tomography of the retinal nerve fibre layer, optic nerve head and macular ganglion cell complex (or HRT/ GDx) to detect and monitor structural loss.
Also: best-corrected visual acuity, pupil examination for RAPD, family history of glaucoma and systemic history (diabetes, hypertension, steroid use, migraine)."""),
    it("3. How would you manage the condition if the suspected diagnosis is confirmed?", 6,
       [("Set a target IOP (about 20-30% or more below baseline, by severity) and monitor (1)", 1),
        ("Medical: topical first line - prostaglandin analogue (latanoprost) once at night; or beta blocker (timolol), alpha-2 agonist, CAI; add/ combine if target not met; check contraindications (1.5)", 1.5),
        ("Laser: selective laser trabeculoplasty (first-line or adjunct); surgery - trabeculectomy with antimetabolites, drainage devices, MIGS if uncontrolled/ progressing (1.5)", 1.5),
        ("Follow-up: IOP, disc/ OCT and fields every 3-6 months, adjust; education on adherence and eye-drop technique, lifelong nature; screen first-degree relatives; correct presbyopia (2)", 2)],
       """1. Set a target IOP - usually at least 20-30% below the untreated level (lower for more advanced damage) - and record baseline discs, OCT and fields.
2. Medical treatment: start a topical prostaglandin analogue (e.g. latanoprost 0.005% once at night) as first line; alternatives or additions are a beta blocker (timolol 0.5% twice daily, if no asthma or heart block), an alpha-2 agonist (brimonidine) or a carbonic anhydrase inhibitor (dorzolamide); fixed combinations improve adherence.
3. Laser: selective laser trabeculoplasty as first-line or added treatment.
4. Surgery if the target is not reached or the disease progresses: trabeculectomy with mitomycin C, glaucoma drainage devices or minimally invasive glaucoma surgery.
5. Follow-up every 3-6 months (IOP, disc, OCT and visual fields), adjusting treatment to keep IOP at target.
6. Counselling: glaucoma is lifelong and painless; teach correct drop instillation and punctal occlusion, stress adherence and regular follow-up, warn about side effects, and advise screening of first-degree relatives. His presbyopia is corrected with near glasses."""),
    it("4. List all the ocular structures in the anterior segment sequentially.", 5,
       [("From front to back (any ten in order, 0.5 each): tear film; cornea (epithelium, Bowman's layer, stroma, Descemet's membrane, endothelium); conjunctiva/ limbus and anterior sclera; anterior chamber with aqueous humour; anterior chamber angle (trabecular meshwork, Schlemm's canal, scleral spur); iris and pupil; posterior chamber; ciliary body (with processes); zonules; crystalline lens (capsule, cortex, nucleus) up to the anterior vitreous face", 5)],
       """From front to back: tear film → cornea (epithelium, Bowman's layer, stroma, Descemet's membrane, endothelium), surrounded by the limbus, conjunctiva and anterior sclera → anterior chamber filled with aqueous humour → anterior chamber angle (Schwalbe's line, trabecular meshwork, Schlemm's canal, scleral spur, ciliary body band) → iris with the pupil → posterior chamber (aqueous) → ciliary body and ciliary processes → zonules (suspensory ligaments) → crystalline lens (capsule, epithelium, cortex, nucleus), which marks the back of the anterior segment (in front of the anterior vitreous face)."""),
    it("5. What is presbyopia? What would be the approximate near correction for the patient?", 3,
       [("Presbyopia: age-related, physiological gradual loss of accommodation (lens hardening/ loss of elasticity, ciliary changes) so that near vision becomes difficult, usually from about 40 years (1.5)", 1.5),
        ("Near correction: he is emmetropic (6/6 unaided), age 55 - add about +2.00 to +2.50 DS (e.g. +2.00 to +2.25 for 40 cm), confirmed by subjective near testing and working distance (1.5)", 1.5)],
       "Presbyopia is the age-related, physiological loss of accommodation - the crystalline lens hardens and loses elasticity and the ciliary muscle becomes less effective - so the near point recedes and near work becomes difficult, usually from about 40 years. This 55-year-old sees 6/6 at distance without glasses (emmetropic), so his near correction would be a reading add of about +2.00 to +2.50 DS (typically +2.00 to +2.25 for 40 cm), refined by testing at his preferred working distance and leaving some accommodation in reserve."),
    it("6. If the patient wanted to wear progressive addition lenses (PAL), what additional measurements would you perform?", 3,
       [("Monocular PD (pupillometer/ corneal reflex) for distance (and near) (1)", 1),
        ("Fitting height - pupil centre to the lowest point of the lens in the chosen, adjusted frame (minimum B depth for the corridor) (1)", 1),
        ("Frame/ position of wear measurements: vertex distance, pantoscopic tilt, face-form (wrap) angle; frame selection and adjustment before measuring (1)", 1)],
       "For progressive lenses I would first choose and adjust the frame (with enough vertical depth for the progression corridor), then measure: the monocular interpupillary distance for each eye (with a pupillometer or the corneal reflex), because faces are often asymmetric; the fitting height - from the centre of each pupil to the lowest point of the lens aperture in the adjusted frame; and the position-of-wear parameters - vertex distance, pantoscopic tilt and face-form (wrap) angle - for personalised designs. Near working distance and the patient's tasks help select the design."),
    it("7. What is intraocular pressure (IOP)? Which is the gold standard instrument for measurement of IOP? What is the normal range of IOP?", 3,
       [("IOP: the pressure exerted by the intraocular contents (mainly aqueous humour) on the coats of the eye, set by the balance between aqueous production and outflow (1)", 1),
        ("Gold standard: Goldmann applanation tonometer (1)", 1),
        ("Normal range about 10-21 mmHg (mean about 15-16 mmHg), with diurnal variation of 2-6 mmHg (1)", 1)],
       "Intraocular pressure is the pressure exerted by the contents of the eye - mainly the aqueous humour - on the coats of the eyeball; it depends on the balance between aqueous production by the ciliary body and its outflow through the trabecular meshwork and uveoscleral routes. The gold standard instrument is the Goldmann applanation tonometer. The normal range is about 10-21 mmHg (mean about 15-16 mmHg), with a diurnal variation of a few mmHg."),
    it("8. What does vision of 6/6 mean in ophthalmology?", 2,
       [("Snellen fraction: numerator = testing distance (6 m), denominator = distance at which a normal eye can read that line (the letter subtends 5 minutes of arc, each detail 1 minute) (1)", 1),
        ("6/6 = the patient reads at 6 m the line a normal eye reads at 6 m - normal visual acuity (minimum angle of resolution 1 minute; equivalent 20/20, decimal 1.0, logMAR 0.0) (1)", 1)],
       "Visual acuity is written as a Snellen fraction: the numerator is the testing distance (6 metres) and the denominator is the distance at which a person with normal vision can read that line (where each letter subtends 5 minutes of arc and each of its details 1 minute). 6/6 means the patient reads at 6 metres the letters that a normal eye reads at 6 metres - normal visual acuity (minimum angle of resolution 1 minute of arc; 20/20 in feet, decimal 1.0, logMAR 0.0)."),
    it("9. Draw a diagram of the left fundus showing the cup disc ratio of 0.7:1, normal foveal reflex and normal retinal vessels.", 5,
       [("Optic disc drawn on the nasal side (left of the picture for a left eye), round/ vertically oval, pinkish-orange rim (1)", 1),
        ("Cup about 0.7 of the disc diameter vertically, thin neuroretinal rim, labelled cup and disc (1.5)", 1.5),
        ("Normal vessels: superior and inferior temporal and nasal arcades from the centre of the disc, arteries thinner and brighter than veins (A:V about 2:3), arching round the macula (1.5)", 1.5),
        ("Macula about 2.5 disc diameters temporal to the disc, avascular, with a bright foveal reflex; labels (1)", 1)],
       """The drawing shows a circular fundus field of the left eye. The optic disc lies on the nasal side - on the left of the picture for a left eye. The disc is round or slightly vertically oval with an orange-pink neuroretinal rim and a large pale central cup whose vertical diameter is about 0.7 of the disc diameter, so the rim is thin. Retinal vessels emerge from the centre of the cup and divide into superior and inferior temporal and nasal branches; arteries are narrower and brighter red than the veins (ratio about 2:3), with no nipping or haemorrhages; the temporal arcades curve around the macula. The macula lies about 2.5 disc diameters temporal to the disc (on the right of the picture), slightly below the disc level, as a darker avascular area with a small bright foveal reflex at its centre. Labels: optic disc, cup (CDR 0.7), neuroretinal rim, arteries, veins, macula, fovea/ foveal reflex."""),
    it("10. Briefly describe the procedure to perform direct ophthalmoscopy.", 5,
       [("Preparation: explain, darkened room, patient seated, fixes a distant target; dilate if needed (check angle, consent); examiner removes own glasses or sets lens; check instrument light (1)", 1),
        ("Technique: right eye with examiner's right hand and right eye, left with left; start at about 30-50 cm with +ve lens to see red reflex and media opacities (distant direct) (1)", 1),
        ("Move close (2-3 cm), about 15° temporally to the patient's line of sight to find the disc; adjust lens wheel to focus (1)", 1),
        ("Systematic examination: disc (colour, margins, CDR), follow vessels in four quadrants, periphery as far as possible, macula last (ask patient to look at the light); use red-free filter if needed (1.5)", 1.5),
        ("Record findings with a drawing; magnification about 15x, field about 6.5°, image erect; note limitations (0.5)", 0.5)],
       """1. Explain the procedure; darken the room; the patient sits and looks at a distant target (dilate the pupils with a short-acting mydriatic if needed, after checking the angle). Check the ophthalmoscope light and set the lens wheel to zero (or to correct the examiner's and patient's refractive error).
2. Examine the patient's right eye with your right hand and right eye, and the left eye with your left hand and left eye.
3. From about 30-50 cm, with a +ve lens, look at the red reflex to detect media opacities (distant direct ophthalmoscopy).
4. Move in along a line about 15 degrees temporal to the patient's line of sight until you are 2-3 cm from the eye, resting a hand on the patient's forehead; focus on a retinal vessel by turning the lens wheel.
5. Follow the vessel to the optic disc and assess its colour, margins, cup-disc ratio and rim; then follow the vessels outwards in all four quadrants, asking the patient to look in different directions to see the periphery; examine the macula last by asking the patient to look at the light (it is bright and uncomfortable), noting the foveal reflex. A red-free filter helps to see vessels and haemorrhages.
6. Record the findings with a labelled drawing. The view is erect, magnified about 15 times with a small field (about 6-7 degrees)."""),
    it("11. Name any three drugs used to reduce intraocular pressure and explain how it works.", 6,
       [("Any three drugs, each named with its mechanism (2 each): prostaglandin analogues (latanoprost, travoprost, bimatoprost) - increase uveoscleral outflow; beta blockers (timolol) - reduce aqueous production by the ciliary epithelium; alpha-2 agonists (brimonidine) - reduce production and increase uveoscleral outflow; carbonic anhydrase inhibitors (dorzolamide topical, acetazolamide oral) - reduce aqueous production; miotics (pilocarpine) - contract ciliary muscle and open trabecular meshwork, increasing conventional outflow; hyperosmotic agents (mannitol, glycerol) - draw fluid from the vitreous in acute attacks; rho-kinase inhibitors (netarsudil) - increase trabecular outflow", 6)],
       """1. Prostaglandin analogues - latanoprost 0.005% (also travoprost, bimatoprost), once at night: they relax the ciliary muscle and remodel its extracellular matrix, increasing uveoscleral (unconventional) outflow of aqueous; they are the most effective first-line drops.
2. Beta blockers - timolol 0.5% twice daily: they block beta receptors on the ciliary epithelium and reduce aqueous humour production (avoid in asthma, COPD, bradycardia and heart block).
3. Carbonic anhydrase inhibitors - dorzolamide 2% eye drops or oral acetazolamide: they inhibit carbonic anhydrase in the ciliary epithelium, reducing bicarbonate formation and so aqueous production.
Other groups: alpha-2 agonists (brimonidine) reduce aqueous production and increase uveoscleral outflow; miotics (pilocarpine) contract the ciliary muscle, pulling on the scleral spur and opening the trabecular meshwork to increase conventional outflow; hyperosmotic agents (mannitol, glycerol) draw fluid out of the vitreous in acute high IOP; rho-kinase inhibitors (netarsudil) increase trabecular outflow."""),
])
Q += case("optom2018", 2, T, C2, items=[
    it("1. What is the most probable diagnosis for her complaint?", 2,
       [("Dry eye disease (keratoconjunctivitis sicca/ ocular surface disease) - bilateral, chronic (6 months) (1)", 1),
        ("Supported by symptoms (dryness, grittiness, burning) and signs (conjunctival redness, keratinisation); likely evaporative/ mixed type linked to prolonged computer work (reduced blinking), possibly contact lens/ environment; tear tests needed (meniscus 0.5 mm is not low) (1)", 1)],
       "The most probable diagnosis is dry eye disease (keratoconjunctivitis sicca) of both eyes: six months of dryness, grittiness and burning with conjunctival redness and early keratinisation of the conjunctiva. As an accountant she probably spends long hours at a computer, with reduced and incomplete blinking, which favours an evaporative or mixed type. The recorded tear meniscus height (0.5 mm) is not reduced, so tear film tests are needed to confirm and grade it."),
    it("2. What investigations would you advise to confirm and quantify the diagnosis?", 8,
       [("Symptom questionnaire - OSDI or DEQ-5 (1)", 1),
        ("Tear break-up time with fluorescein (< 10 s abnormal) and/ or non-invasive TBUT (1)", 1),
        ("Schirmer test - I without anaesthesia (< 10 mm/ 5 min, < 5 severe) or basal with anaesthesia; or phenol red thread (1)", 1),
        ("Tear meniscus height (slit lamp/ OCT) (1)", 1),
        ("Ocular surface staining - fluorescein (cornea), lissamine green/ rose bengal (conjunctiva), graded (Oxford/ NEI) (1)", 1),
        ("Tear osmolarity (> 308 mOsm/L or inter-eye difference > 8) (1)", 1),
        ("Lid margin and meibomian gland assessment - expression, meibography, blink rate/ completeness (1)", 1),
        ("Others: conjunctival impression cytology (goblet cells, keratinisation), MMP-9 test, serology for Sjogren's (anti-Ro/ La), lysozyme/ tear lactoferrin (1)", 1)],
       """1. Symptom score: the Ocular Surface Disease Index (OSDI) or DEQ-5 questionnaire.
2. Tear film stability: fluorescein tear break-up time (abnormal below 10 seconds) or non-invasive break-up time.
3. Tear volume: Schirmer I test without anaesthesia (less than 10 mm in 5 minutes is abnormal, less than 5 mm severe), Schirmer with anaesthesia for basal secretion, or the phenol red thread test.
4. Tear meniscus height measured at the slit lamp or with anterior segment OCT.
5. Ocular surface staining: fluorescein for the cornea and lissamine green (or rose bengal) for the conjunctiva, graded with the Oxford or NEI scale.
6. Tear osmolarity (above about 308 mOsm/L or a difference of more than 8 between the eyes suggests dry eye).
7. Lid margin and meibomian gland examination: gland expression, meibography, blink rate and completeness, lid position.
8. Further tests where indicated: conjunctival impression cytology (goblet cell loss, keratinisation), MMP-9 point-of-care test, and blood tests for Sjogren's syndrome (anti-Ro/ La antibodies) or other systemic disease. These confirm the diagnosis (TFOS DEWS II criteria) and grade its severity and type (aqueous-deficient or evaporative)."""),
    it("3. How would you manage and treat the condition? Describe in detail.", 8,
       [("Education and environment: chronic nature; screen habits - 20-20-20 rule, conscious full blinking, screen below eye level, reduce air flow/ air conditioning, humidifier, adequate hydration, stop smoking (2)", 2),
        ("Tear supplements: preservative-free lubricants (carboxymethylcellulose, hyaluronate) frequently, gels/ ointment at night; lipid-containing drops if evaporative (1.5)", 1.5),
        ("Lid therapy: warm compresses, lid massage and lid hygiene for meibomian gland dysfunction; omega-3 supplements; oral doxycycline/ azithromycin for MGD; IPL/ thermal pulsation (1.5)", 1.5),
        ("Anti-inflammatory: topical cyclosporine (or lifitegrast), short course of soft steroid with IOP monitoring (1.5)", 1.5),
        ("Advanced/ step-up: punctal plugs, moisture chamber goggles, autologous serum, therapeutic/ scleral contact lenses, treat systemic cause (Sjogren's); follow-up and review; stepwise TFOS DEWS II approach (1.5)", 1.5)],
       """Management follows a stepwise approach (TFOS DEWS II):
1. Education and environment: explain that dry eye is chronic and can be controlled; for computer work follow the 20-20-20 rule, blink fully and often, place the screen slightly below eye level, avoid fans or air conditioning blowing on the face, use a humidifier, drink enough water, avoid smoke and review drugs that dry the eyes (antihistamines, isotretinoin).
2. Tear supplements: preservative-free artificial tears (carboxymethylcellulose, hyaluronic acid) four or more times a day, lipid-containing drops for evaporative dry eye, and a gel or ointment at night.
3. Lid treatment: warm compresses and lid massage with lid hygiene for meibomian gland dysfunction; omega-3 fatty acid supplements; in-office options such as thermal pulsation or intense pulsed light; oral doxycycline or azithromycin for persistent MGD.
4. Anti-inflammatory treatment if signs persist: topical cyclosporine (or lifitegrast), and a short course of a soft topical steroid (e.g. loteprednol or fluorometholone) with IOP monitoring.
5. Further steps for severe disease: punctal plugs or cautery, moisture chamber spectacles, autologous serum drops, bandage or scleral contact lenses; investigate and treat a systemic cause such as Sjogren's syndrome together with a physician.
6. Review after 4-6 weeks and adjust treatment according to symptoms and test results."""),
    it("4. Would you use fluorescein stain for the diagnosis of the case? List five uses of fluorescein in ophthalmology.", 6,
       [("Yes - to measure tear break-up time and to grade corneal (and conjunctival) epithelial staining in dry eye (1)", 1),
        ("Five uses (1 each): TBUT/ tear film assessment; detecting corneal abrasions, ulcers and epithelial defects; Goldmann applanation tonometry; Seidel test for wound leak/ perforation; fluorescein dye disappearance test/ Jones test for lacrimal drainage; RGP contact lens fitting assessment; fundus fluorescein angiography (intravenous)", 5)],
       """Yes. Fluorescein is used to measure the tear break-up time and to show and grade punctate staining of the cornea (and conjunctiva) in dry eye; lissamine green is added for the conjunctiva.
Uses of fluorescein: (1) tear film assessment - tear break-up time and tear meniscus; (2) detecting corneal abrasions, ulcers, foreign body tracks and epithelial defects; (3) Goldmann applanation tonometry (to see the mires); (4) the Seidel test for a wound leak or corneal perforation; (5) lacrimal drainage tests - the fluorescein dye disappearance test and Jones dye tests; (6) assessing the fit of rigid gas-permeable contact lenses; (7) fundus fluorescein angiography (given intravenously) to study the retinal and choroidal circulation."""),
    it("5. If the patient wants to wear contact lens as professional demand, what contact lens power, design, material and wearing modality would you advise in each eye?", 8,
       [("Power (vertex-corrected at 12 mm): RE -3.00/-0.50 x 90 - spherical equivalent -3.25, vertex -3.13 - about -3.00 DS (or -3.25); LE -3.00/-1.50 x 90 - meridians -2.90 and -4.27 - about -3.00/-1.25 x 90 (2)", 2),
        ("Design: RE spherical soft lens (low cylinder masked/ acceptable); LE soft toric lens with stabilisation (prism ballast or dynamic/ accelerated stabilisation), check rotation (2)", 2),
        ("Material: for dry eye - silicone hydrogel (high Dk, less dehydration) or low-water/ biomimetic daily lens with wetting agents; avoid high-water ionic (group IV) materials (2)", 2),
        ("Modality: daily disposable, daily wear (not extended/ overnight wear); limited wearing time, preservative-free rewetting drops, treat dry eye first, regular follow-up (2)", 2)],
       """Power: at a vertex distance of 12 mm, right eye -3.00/-0.50 x 90 has a spherical equivalent of -3.25 D, which becomes about -3.13 D at the cornea, so a -3.00 DS (or -3.25 DS) spherical lens; left eye -3.00/-1.50 x 90 has principal meridians of -3.00 and -4.50 D, which become about -2.90 and -4.27 D at the cornea, so a toric lens of about -3.00/-1.25 x 90 (a cylinder step that is available).
Design: right eye - spherical soft lens (the 0.50 D cylinder is small and can be left uncorrected); left eye - soft toric lens with prism-ballast or dynamic (accelerated) stabilisation, checking the rotation marks at fitting.
Material: because she has dry eye, a silicone hydrogel (high oxygen permeability, lower water content and less dehydration) or a daily lens with wetting/ moisture agents; avoid high-water ionic (FDA group IV) materials, which dehydrate and deposit more.
Wearing modality: daily disposable, daily wear only (no overnight or extended wear), with limited wearing time, preservative-free rewetting drops, treatment of the dry eye before and during lens wear, and regular follow-up."""),
    it("6. She was fitted with a lens -2.50/-1.25 x 90 in the left eye and the lens rotated 20 degrees to the left. What is her final prescription?", 3,
       [("LARS rule (Left Add, Right Subtract) - rotation to the left (clockwise as seen by the examiner): add 20 degrees to the axis (1.5)", 1.5),
        ("Final lens: -2.50/-1.25 x 110 (sphere and cylinder unchanged unless an over-refraction shows otherwise) (1.5)", 1.5)],
       "Using the LARS rule (Left Add, Right Subtract): the lens rotates 20 degrees to the left (clockwise as the examiner views it), so 20 degrees is added to the axis of the trial lens: 90 + 20 = 110. The final contact lens order for the left eye is -2.50/-1.25 x 110 (sphere and cylinder unchanged, assuming a sphero-cylindrical over-refraction does not show further error)."),
    it("7. What type of astigmatism is present in the left eye? Draw a ray diagram to illustrate it.", 3,
       [("Compound myopic astigmatism (both meridians myopic: -3.00 at 90 and -4.50 at 180); regular, against-the-rule (minus cylinder axis 90 - horizontal meridian more powerful) (1)", 1),
        ("Ray diagram: parallel rays, two focal lines both in front of the retina - horizontal meridian (more myopic) focuses further forward, vertical meridian nearer the retina; circle of least confusion between them; labels (2)", 2)],
       "The left eye (-3.00/-1.50 x 90) has compound myopic astigmatism: both principal meridians are myopic (-3.00 D in the vertical meridian and -4.50 D in the horizontal meridian). It is regular astigmatism, and against-the-rule, because with a minus cylinder at axis 90 the horizontal meridian is the more powerful one. Ray diagram: parallel rays from a distant object enter the eye; rays in the horizontal meridian (more powerful) come to a focal line furthest in front of the retina, rays in the vertical meridian come to a second focal line closer to, but still in front of, the retina; the circle of least confusion lies between the two focal lines, and the retina receives a blurred image. Labels: cornea, lens, the two focal lines, circle of least confusion (conoid of Sturm), retina."),
    it("8. She wants to know if she could undergo LASIK for her refractive error. What would you recommend?", 2,
       [("Not now: active dry eye is a relative contraindication - LASIK cuts corneal nerves and worsens dry eye; treat and stabilise the ocular surface first (1)", 1),
        ("Then full refractive surgery work-up (stable refraction 1-2 years, topography/ tomography, pachymetry, pupil size, tear tests); age and power suitable; surface ablation (PRK) or SMILE may be preferred; refer to refractive surgeon with realistic counselling (1)", 1)],
       "Her refractive error (about -3 D with moderate astigmatism) and age are within the range for laser refractive surgery, but I would not recommend LASIK now: she has symptomatic dry eye, and LASIK cuts the corneal nerves and often makes dry eye worse. Her ocular surface should first be treated and stabilised. She can then be referred for a full assessment - refraction stable for at least a year, corneal topography/ tomography to exclude keratoconus, pachymetry, pupil size and tear tests - and, if suitable, surface ablation (PRK) or SMILE, which cause less dry eye than LASIK, may be preferred."),
    it("9. Write a short note on Lasers in Ophthalmology.", 5,
       [("LASER = light amplification by stimulated emission of radiation - monochromatic, coherent, collimated; tissue effects: photocoagulation, photodisruption, photoablation, photodynamic (1)", 1),
        ("Photocoagulation: argon/ frequency-doubled Nd:YAG 532 nm, diode - panretinal photocoagulation (PDR), focal/ grid macular laser, retinal tears, laser trabeculoplasty (ALT/ SLT) (1)", 1),
        ("Photodisruption: Nd:YAG 1064 nm - posterior capsulotomy, peripheral iridotomy; femtosecond laser - LASIK flaps, SMILE, laser-assisted cataract surgery (1)", 1),
        ("Photoablation: excimer 193 nm - PRK, LASIK, PTK (1)", 1),
        ("Others: diode cyclophotocoagulation, photodynamic therapy (verteporfin), micropulse; safety - eye protection, classes, complications (IOP spike, inflammation) (1)", 1)],
       """LASER stands for Light Amplification by Stimulated Emission of Radiation; laser light is monochromatic, coherent and collimated, so it can be focused precisely on eye tissues. Its effects depend on wavelength and pulse:
1. Photocoagulation (heat): argon, frequency-doubled Nd:YAG (532 nm) and diode lasers - panretinal photocoagulation for proliferative diabetic retinopathy, focal/ grid laser for macular oedema, sealing retinal tears, and laser trabeculoplasty (argon or selective - SLT) for open-angle glaucoma.
2. Photodisruption (plasma formation): Nd:YAG 1064 nm - posterior capsulotomy for posterior capsule opacification and peripheral iridotomy for angle closure; femtosecond lasers - LASIK flaps, SMILE, laser-assisted cataract surgery and keratoplasty incisions.
3. Photoablation: excimer laser (193 nm, argon fluoride) - removes corneal tissue precisely in PRK, LASIK and phototherapeutic keratectomy.
4. Others: diode cyclophotocoagulation for refractory glaucoma, photodynamic therapy with verteporfin for some choroidal neovascularisation, and micropulse lasers.
Precautions: laser safety (protective eyewear, warning signs), and complications such as IOP spikes, inflammation, accidental foveal burns and visual field loss after PRP."""),
    it("10. List down all the slit lamp illumination techniques.", 5,
       [("Diffuse illumination (0.5)", 0.5),
        ("Direct focal illumination - optic section, parallelepiped, conical beam (1)", 1),
        ("Specular reflection (0.5)", 0.5),
        ("Retro-illumination - direct and indirect (from iris or fundus) (1)", 1),
        ("Indirect (proximal) illumination (0.5)", 0.5),
        ("Sclerotic scatter (0.5)", 0.5),
        ("Tangential (oblique) illumination; filters - cobalt blue, red-free (green), diffuser; transillumination (1)", 1)],
       """1. Diffuse illumination (with a diffuser, wide beam, low magnification) - general view of lids, conjunctiva, cornea and iris.
2. Direct focal illumination - optic section (very thin beam), parallelepiped (1-2 mm beam) and conical beam (small circular beam, for cells and flare in the anterior chamber).
3. Specular reflection - for the corneal endothelium and tear film.
4. Retro-illumination - direct and indirect, using light reflected from the iris or fundus (red reflex) to show corneal oedema, vessels, iris transillumination defects and lens opacities.
5. Indirect (proximal) illumination - viewing tissue next to the lit area.
6. Sclerotic scatter - light at the limbus spreads through the cornea to show subtle corneal opacities and oedema.
7. Tangential (oblique) illumination - for surface elevations of the iris and lens.
Filters are also used: cobalt blue (with fluorescein), red-free (green) for vessels and nerve fibres, and transillumination of the iris."""),
])

PATTERN = STANDARD
