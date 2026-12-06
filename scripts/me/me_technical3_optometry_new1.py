"""ME Technical Paper III (Subject Specialisation Paper), Optometry: NEW questions, batch 1.
Written by Claude (not from a real paper) to give the optometry bank more fresh questions. 60 MCQs (1 mark each, same style as
the BCSE 2018-2025 papers). Every item is marked new, flagged for editors, and records no past-paper appearance (SOURCE year is
None). Topics are spread over the syllabus (geometrical optics and lens calculations, refraction, ocular anatomy and physiology,
binocular vision, contact lenses, pharmacology, ocular disease and emergencies, visual fields, instruments, low vision, community
eye health). Calculations were worked out with python3. Only standard textbook facts are used; the few WHO figures are
recorded in the questions' ai_review.issues. Everything is in Claude's own words. Answer keys: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, new_mcq = _c["RUBRIC"], _c["STANDARD"], _c["new_mcq"]

BATCH = "ME Paper III (Technical, Optometry): new questions, batch 1"
GROUP_TAG = "optomnew1"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "optometry"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Optometry"
T = TOPIC

S_WHO = "Source: WHO, World report on vision (2019) https://www.who.int/publications/i/item/9789241516570 ; WHO ICD-11 categories of vision impairment"
S_TRA = "Source: WHO, Trachoma fact sheet (SAFE strategy, simplified grading) https://www.who.int/news-room/fact-sheets/detail/trachoma"

# (stem, options [correct first], explanation, issues)
_M = [
 ("A convex lens has a focal length of 25 cm in air. Its power is:", ["+4.00 D", "+2.50 D", "+0.25 D", "+25.00 D"],
  "Power in dioptres is 1 divided by the focal length in metres: 1/0.25 = +4.00 D.", []),
 ("A +4.00 D lens is decentred by 5 mm. According to Prentice's rule the prismatic effect produced is:", ["2.0 prism dioptres", "0.8 prism dioptres", "20 prism dioptres", "4.0 prism dioptres"],
  "Prism (in prism dioptres) = decentration in cm x power = 0.5 x 4 = 2.0.", []),
 ("The prescription -2.00 DS / -1.00 DC x 180 has a spherical equivalent of:", ["-2.50 D", "-3.00 D", "-1.50 D", "-2.00 D"],
  "Spherical equivalent = sphere + half the cylinder = -2.00 + (-0.50) = -2.50 D.", []),
 ("The prescription +1.00 DS / -2.00 DC x 90 written in plus-cylinder form is:", ["-1.00 DS / +2.00 DC x 180", "+3.00 DS / +2.00 DC x 90", "-1.00 DS / +2.00 DC x 90", "+1.00 DS / +2.00 DC x 180"],
  "Transposition: new sphere = +1.00 + (-2.00) = -1.00, cylinder sign reversed to +2.00, axis turned by 90 degrees to 180.", []),
 ("A patient's spectacle lens of +10.00 D is worn 12 mm from the eye. The power of the contact lens that gives the same effect is about:", ["+11.25 D", "+8.75 D", "+10.00 D", "+12.50 D"],
  "F(c) = F/(1 - dF) = 10/(1 - 0.012 x 10) = 11.36 D, which rounds to +11.25 D; a plus lens must be made stronger when moved closer to the eye.", []),
 ("A spectacle lens of -10.00 D is worn at a vertex distance of 12 mm. The equivalent contact lens power is closest to:", ["-9.00 D", "-11.25 D", "-10.00 D", "-8.00 D"],
  "F(c) = F/(1 - dF) = -10/(1 + 0.12) = -8.93 D, rounded to -9.00 D; a minus lens becomes weaker when moved closer to the eye.", []),
 ("A keratometer reading shows a corneal radius of 7.80 mm. Using the keratometric index 1.3375, the corneal power is about:", ["43.25 D", "40.50 D", "46.25 D", "48.20 D"],
  "K = 337.5 / r(mm) = 337.5 / 7.8 = 43.27 D, i.e. about 43.25 D.", []),
 ("Keratometry gives 42.00 D at 180 degrees and 44.50 D at 90 degrees. The corneal astigmatism is:", ["2.50 D with-the-rule", "2.50 D against-the-rule", "1.25 D with-the-rule", "6.50 D oblique"],
  "The difference between the meridians is 2.50 D. The steeper meridian (44.50 D) is vertical, so the astigmatism is with-the-rule.", []),
 ("The critical angle for total internal reflection at a glass-air boundary (refractive index of glass 1.5) is about:", ["42 degrees", "30 degrees", "60 degrees", "48 degrees"],
  "sin(c) = 1/1.5 = 0.667, so c = 41.8 degrees.", []),
 ("The smallest top letter normally used for 6/6 (20/20) vision has detail that subtends an angle of:", ["1 minute of arc", "5 minutes of arc", "1 degree", "10 seconds of arc"],
  "A 6/6 optotype is built so its strokes and gaps are each 1 minute of arc, the whole letter being 5 minutes.", []),
 ("The 6/60 letter on a Snellen chart is designed to subtend 5 minutes of arc at 60 m. Its height is about:", ["87 mm", "8.7 mm", "870 mm", "17 mm"],
  "Height = 60 m x tan(5 minutes) = 60 x 0.001454 = 0.087 m = 87 mm.", []),
 ("The Hofstetter minimum amplitude of accommodation (15 - 0.25 x age) for a 44-year-old is:", ["4.0 D", "6.5 D", "3.0 D", "11.0 D"],
  "15 - 0.25 x 44 = 15 - 11 = 4.0 D.", []),
 ("A presbyope needs to read at 40 cm (2.50 D demand) and has an amplitude of 0.50 D. If one half of the amplitude is kept in reserve, the near addition needed is:", ["+2.25 D", "+2.00 D", "+2.50 D", "+1.75 D"],
  "Usable accommodation = 0.25 D, so add = 2.50 - 0.25 = +2.25 D.", []),
 ("In retinoscopy at a working distance of 66 cm, neutrality is reached with +3.50 DS. The refractive error (ignoring the working distance error of 1.50 D) is:", ["+2.00 D", "+5.00 D", "+3.50 D", "-2.00 D"],
  "Subtract the working distance lens: +3.50 - 1.50 = +2.00 D.", []),
 ("During the duochrome (red-green) test the patient says the letters on the red side are clearer. The next step is to:", ["add minus power (or reduce plus)", "add plus power (or reduce minus)", "change the cylinder axis", "stop, as this is the end point"],
  "Red focuses behind green; red clearer means the eye is over-plussed, so the lens power is moved towards minus.", []),
 ("The purpose of fogging in subjective refraction is to:", ["relax accommodation", "increase pupil size", "measure astigmatism axis directly", "test colour vision"],
  "Adding plus power until the vision blurs makes accommodation inactive so the true refractive error is found.", []),
 ("A one-millimetre decrease in the axial length of an otherwise normal eye changes the refraction by about:", ["+3.00 D (hyperopia)", "-3.00 D (myopia)", "+1.00 D", "-0.50 D"],
  "A shorter eye brings the focus behind the retina: roughly 1 mm of axial length equals 3 D of refractive error.", []),
 ("Knapp's law states that in axial ametropia the retinal image size is the same as in an emmetropic eye when the correcting lens is placed at:", ["the anterior focal point of the eye", "the posterior focal point of the eye", "the corneal plane", "the nodal point of the lens"],
  "With the lens at the anterior focal point (about 15 mm in front of the cornea) magnification is unchanged for pure axial ametropia.", []),
 ("The approximate dioptric power of the whole relaxed human eye is:", ["60 D", "20 D", "43 D", "100 D"],
  "The cornea provides about 43 D and the crystalline lens about 17-20 D, giving a total close to 60 D.", []),
 ("Which structure contributes most of the refractive power of the eye?", ["Anterior corneal surface", "Crystalline lens", "Vitreous humour", "Aqueous humour"],
  "The air-cornea interface has the biggest change in refractive index, so the cornea gives about two-thirds of the eye's power.", []),
 ("The Gullstrand gradient-index property of the crystalline lens means that:", ["its centre has a higher refractive index than its periphery", "its periphery has a higher refractive index than its centre", "its refractive index is the same throughout", "it has no refractive power"],
  "The nucleus has a higher index than the cortex, which reduces spherical aberration and raises the lens power above that of a uniform lens.", []),
 ("An AC/A ratio is calculated by the heterophoria method using: IPD 6.0 cm, distance deviation 2 prism dioptres eso, near deviation (at 40 cm) 10 prism dioptres eso. The AC/A ratio is:", ["9.2 : 1", "6.0 : 1", "3.2 : 1", "4.0 : 1"],
  "AC/A = IPD(cm) + (near - distance deviation)/accommodative demand = 6.0 + (10 - 2)/2.5 = 9.2 : 1.", []),
 ("On the Hirschberg test, a corneal light reflex displaced 2 mm from the pupil centre indicates a deviation of roughly:", ["30 prism dioptres", "7 prism dioptres", "15 degrees", "2 prism dioptres"],
  "Each millimetre of displacement is about 15 prism dioptres (about 7 degrees), so 2 mm is about 30 prism dioptres.", []),
 ("On the Worth four-dot test (two green, one red, one white light) a patient with normal binocular fusion reports seeing:", ["four dots", "two dots", "three dots", "five dots"],
  "Normal fusion gives four lights; two means suppression of the left eye, three means suppression of the right eye, and five means diplopia.", []),
 ("The Maddox rod converts a spot of light into:", ["a line of light", "a ring of light", "a coloured disc", "a row of dots"],
  "The cylinders of the Maddox rod stretch the light into a streak at right angles to the rod axis, dissociating the eyes to measure phoria.", []),
 ("The sensory adaptation in a child with early-onset squint that avoids diplopia by cortical inhibition of the deviating eye's image is called:", ["suppression", "Panum's fusion", "diplopia", "retinal rivalry in normal vision"],
  "Suppression of the image of the squinting eye removes confusion and double vision but can lead to amblyopia.", []),
 ("Which cranial nerve supplies the superior oblique muscle, and what is its primary action?", ["Trochlear (IV); intorsion", "Oculomotor (III); elevation", "Abducens (VI); abduction", "Trochlear (IV); extorsion"],
  "The trochlear nerve supplies the superior oblique, whose main action is intorsion, with depression in adduction and abduction as secondary actions.", []),
 ("A patient has a third cranial nerve palsy. The eye is most likely to be:", ["down and out, with ptosis and a dilated pupil", "up and in, with a small pupil", "turned in only", "straight, with only a droopy lid"],
  "Loss of the medial, superior and inferior recti and the inferior oblique leaves the lateral rectus and superior oblique unopposed; the levator and pupil sphincter are also affected.", []),
 ("The rods and cones of the retina are located in the:", ["outermost neurosensory layer next to the retinal pigment epithelium", "innermost layer next to the vitreous", "nerve fibre layer", "inner plexiform layer"],
  "Light has to pass through the inner retina before it reaches the photoreceptor outer segments lying against the pigment epithelium.", []),
 ("The region of the retina with the highest cone density and no rods is the:", ["foveola", "optic disc", "ora serrata", "peripheral retina"],
  "The foveola (about 0.35 mm) is the centre of the fovea and gives the sharpest vision.", []),
]

_M += [
 ("A 55-year-old man has sudden painless loss of vision in one eye with a pale retina and a cherry-red spot at the macula. The most likely diagnosis is:", ["central retinal artery occlusion", "central retinal vein occlusion", "retinal detachment", "vitreous haemorrhage"],
  "Arterial blockage makes the inner retina white and ischaemic while the thin foveola shows the red choroid, giving the cherry-red spot.", []),
 ("Acute primary angle-closure glaucoma classically presents with:", ["a painful red eye, halos, a hazy cornea and a mid-dilated fixed pupil", "a painless gradual loss of peripheral vision", "a white quiet eye with a sudden curtain-like shadow", "flashes and floaters only"],
  "A sudden rise of IOP by pupil block causes pain, corneal oedema (halos), headache and a fixed, semi-dilated oval pupil.", []),
 ("A patient reports flashes of light, a shower of new floaters and then a curtain-like shadow in one part of the field. The most likely diagnosis is:", ["retinal detachment", "acute conjunctivitis", "optic neuritis", "keratoconus"],
  "Vitreous traction causes flashes and floaters; fluid under the retina causes a progressive curtain-like field defect.", []),
 ("The first emergency step for a patient who has splashed an alkali chemical into the eye is:", ["immediate and copious irrigation with water or saline", "send the patient for a visual field test", "apply a pressure patch", "wait for the pH paper to arrive"],
  "Alkali penetrates quickly; the damage is limited by irrigating at once for many minutes until the pH is neutral.", []),
 ("The term papilloedema is used for optic disc swelling that is caused by:", ["raised intracranial pressure", "inflammation of the optic nerve", "glaucoma", "a retinal tear"],
  "True papilloedema means bilateral disc swelling from raised intracranial pressure; inflammatory swelling is called papillitis.", []),
 ("Argyll Robertson pupils are characterised by:", ["small irregular pupils that accommodate but do not react to light", "large pupils that react to light but not to near", "a dilated pupil with ptosis", "unequal pupils with ptosis and anhidrosis"],
  "This 'light-near dissociation' is a classic sign of neurosyphilis.", []),
 ("Horner's syndrome consists of:", ["ptosis, miosis and anhidrosis", "ptosis, mydriasis and diplopia", "proptosis, lid retraction and mydriasis", "miosis, exotropia and photophobia"],
  "Interruption of the sympathetic pathway to the eye causes a mildly drooping lid, a small pupil and reduced sweating on the same side.", []),
 ("A bitemporal hemianopia suggests a lesion at the:", ["optic chiasma", "left optic tract", "right occipital lobe", "optic disc"],
  "Crossing nasal retinal fibres are compressed at the chiasma, for example by a pituitary adenoma.", []),
 ("A right homonymous hemianopia is caused by a lesion of the:", ["left optic tract or radiation", "right optic tract", "optic chiasma", "right optic nerve"],
  "A lesion behind the chiasma on one side loses the opposite half of the field in both eyes; the left side lesion loses the right field.", []),
 ("The normal physiological blind spot is found in the visual field:", ["about 15 degrees temporal to fixation", "about 15 degrees nasal to fixation", "at fixation", "30 degrees above fixation"],
  "The optic disc lies nasal to the fovea, so its field representation is temporal.", []),
 ("A Bjerrum (arcuate) scotoma is characteristic of:", ["glaucoma", "age-related macular degeneration", "migraine", "retinitis pigmentosa"],
  "Damage to arcuate nerve fibre bundles produces an arc-shaped defect that arches from the blind spot around fixation.", []),
 ("The Amsler grid, held at 30 cm, is mainly used to detect:", ["distortion and scotomas in the central 20 degrees of the field", "colour vision defects", "squint angle", "intraocular pressure"],
  "A 10 cm grid at 30 cm tests the central 20 degrees; wavy or missing lines suggest macular disease.", []),
 ("Which of the following IOP ranges is considered statistical normal for the general population?", ["10 - 21 mmHg", "25 - 35 mmHg", "2 - 8 mmHg", "40 - 50 mmHg"],
  "The mean is about 15.5 mmHg with 21 mmHg as the usual upper limit (mean + 2 standard deviations).", []),
 ("A patient with a very thick central cornea is measured with Goldmann applanation tonometry. The reading will tend to:", ["over-estimate the true IOP", "under-estimate the true IOP", "be exactly correct", "show a falsely low reading only at night"],
  "A thicker cornea resists applanation and gives a falsely high value; thin corneas under-read.", []),
 ("Which of these is a prostaglandin analogue used to lower IOP by increasing uveoscleral outflow?", ["Latanoprost", "Timolol", "Dorzolamide", "Brimonidine"],
  "Latanoprost is a prostaglandin F2-alpha analogue; timolol is a beta-blocker, dorzolamide a carbonic anhydrase inhibitor and brimonidine an alpha-2 agonist.", []),
 ("Which mydriatic drug dilates the pupil without causing cycloplegia?", ["Phenylephrine", "Atropine", "Cyclopentolate", "Homatropine"],
  "Phenylephrine stimulates the dilator muscle (alpha-1 effect) and has no effect on the ciliary muscle; the others are antimuscarinics that also paralyse accommodation.", []),
 ("Which cycloplegic has the longest duration of action (up to 2 weeks)?", ["Atropine", "Tropicamide", "Cyclopentolate", "Phenylephrine"],
  "Atropine binds strongly to muscarinic receptors; tropicamide acts for only a few hours.", []),
 ("Fluorescein dye is best viewed with which light on the slit lamp?", ["Cobalt blue", "Red-free green", "Yellow", "Infrared"],
  "Fluorescein absorbs blue light and emits green, so a corneal defect glows bright green under cobalt blue.", []),
 ("A Schirmer test without anaesthesia shows wetting of 3 mm in 5 minutes. This suggests:", ["aqueous-deficient dry eye", "normal tear production", "excess tear production", "blocked nasolacrimal duct"],
  "Less than 5 mm wetting in 5 minutes is considered abnormal and shows reduced aqueous secretion.", []),
 ("Tear break-up time (TBUT) is considered abnormal when it is shorter than about:", ["10 seconds", "30 seconds", "60 seconds", "2 minutes"],
  "A tear film that breaks up in under 10 seconds after a blink indicates an unstable film.", []),
 ("Which of the following signs is characteristic of keratoconus?", ["Munson's sign", "Kayser-Fleischer ring", "Arcus senilis", "Koeppe nodules"],
  "Munson's sign is the V-shaped conical indentation of the lower lid on downgaze; Fleischer's ring and Vogt's striae also occur.", []),
 ("Which of the following is the most common cause of vision loss in non-proliferative diabetic retinopathy?", ["Diabetic macular oedema", "Vitreous haemorrhage", "Tractional retinal detachment", "Neovascular glaucoma"],
  "Leakage at the macula is the main cause of reduced vision in the non-proliferative stages; the others belong to proliferative disease.", []),
 ("Which type of cataract is most strongly linked to long-term systemic or topical corticosteroid use?", ["Posterior subcapsular", "Nuclear sclerosis", "Anterior polar", "Coronary"],
  "Steroids typically cause plaque-like opacity beneath the posterior capsule, which affects reading and bright-light vision early.", []),
 ("Bitot's spots are a feature of deficiency of:", ["vitamin A", "vitamin C", "vitamin D", "vitamin B12"],
  "They are foamy patches of keratinised conjunctiva in xerophthalmia, along with night blindness.", []),
 ("The WHO-recommended SAFE strategy to eliminate blinding trachoma stands for:", ["Surgery, Antibiotics, Facial cleanliness, Environmental improvement", "Screening, Antibiotics, Fluoroscopy, Education", "Surgery, Awareness, Fluids, Eye drops", "Spectacles, Antibiotics, Follow-up, Exercise"],
  "S for trichiasis surgery, A for azithromycin, F for face washing and E for water and sanitation.", [S_TRA]),
 ("In the WHO classification of visual impairment (ICD-11) the term 'blindness' refers to presenting distance visual acuity of:", ["worse than 3/60 in the better eye", "worse than 6/18 in the better eye", "worse than 6/12 in the worse eye", "6/60 in either eye"],
  "Blindness is presenting acuity worse than 3/60; moderate to severe impairment is worse than 6/18 up to 3/60.", [S_WHO]),
 ("A patient with a visual acuity of 6/24 needs a near addition for reading (Kestenbaum's rule, add = reciprocal of the decimal acuity). The add is about:", ["+4.00 D", "+2.50 D", "+6.00 D", "+1.50 D"],
  "The decimal acuity is 6/24 = 0.25; its reciprocal is 4, so +4.00 D.", []),
 ("A low vision patient with 6/60 acuity wants to read 6/12-size print. The magnification required is:", ["5 times", "10 times", "2 times", "12 times"],
  "Required magnification = present acuity denominator / desired acuity denominator = 60/12 = 5x.", []),
 ("With a rigid gas permeable lens, fluorescein pooling under the centre of the lens with touch at the edge suggests a fit that is:", ["too steep", "too flat", "ideal", "too small in power"],
  "A base curve steeper than the cornea leaves a central tear pool and bearing at the periphery; a flat fit shows central touch and edge lift.", []),
 ("The microbe most associated with contact lens-related ulcers when lenses are rinsed or stored in tap water is:", ["Acanthamoeba", "Chlamydia trachomatis", "Staphylococcus epidermidis", "Herpes simplex virus"],
  "Acanthamoeba keratitis causes severe pain and ring infiltrates and is linked to tap water, swimming and poor lens hygiene.", []),
]

Q = [new_mcq(i + 1, T, s, o, "a", e, iss) for i, (s, o, e, iss) in enumerate(_M)]
PATTERN = STANDARD
