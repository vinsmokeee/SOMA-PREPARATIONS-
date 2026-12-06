"""ME Technical Paper III (Subject Specialisation Paper), Optometry: NEW questions, batch 2.
Written by Claude (not from a real paper): 10 short answers (5 marks each) and 4 case studies (50 marks each, several sub-questions,
like the BCSE 2023-2025 papers). Every item is marked new, flagged for editors, and records no past-paper appearance (SOURCE year is
None). Topics chosen because earlier papers and batch 1 cover them least: glaucoma, contact lens power by vertex conversion, Prentice's
rule, cover test, colour vision, trachoma grading, chemical injury, magnifier calculations, dry eye, IOL power (SRK), convergence
insufficiency (Sheard), anisometropia dispensing, community eye-health indicators. All numbers were worked out with python3.
Facts checked with web search summaries only (full pages were not opened); sources are recorded in ai_review.issues. No drug doses are
given. Everything is in Claude's own words. Answer keys and models: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, saq_new, case_new = _c["RUBRIC"], _c["STANDARD"], _c["saq_new"], _c["case_new"]

BATCH = "ME Paper III (Technical, Optometry): new questions, batch 2"
GROUP_TAG = "optomnew2"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "optometry"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Optometry"
T = TOPIC

S_TRA = "Source: WHO simplified trachoma grading system (TF, TI, TS, TT, CO) https://www.who.int/teams/control-of-neglected-tropical-diseases/trachoma ; Bulletin of the WHO 2020 'The simplified trachoma grading system, amended' (search summary only)"
S_SRK = "Source: EyeWiki (AAO), Biometry for Intra-Ocular Lens (IOL) Power Calculation, original SRK formula P = A - 2.5L - 0.9K, best for axial length 22.0-24.5 mm https://eyewiki.aao.org/Biometry_for_Intra-Ocular_Lens_(IOL)_Power_Calculation (search summary only)"
S_SHEARD = "Source: Sheard's criterion (fusional reserve opposing a phoria should be at least twice the phoria), as summarised in Is the Aligning Prism Measured with the Mallett Unit Correlated with Fusional Vergence Reserves? https://www.ncbi.nlm.nih.gov/pmc/articles/PMC3414500/ (search summary only). The prism formula (2 x phoria - reserve)/3 is the standard textbook rule and was not confirmed on the web: editor please check."
S_ECSC = "Source: Keel et al., Effective cataract surgical coverage: an indicator for measuring quality-of-care in the context of UHC, https://www.ncbi.nlm.nih.gov/pmc/articles/PMC5382971/ ; LSHTM ICEH https://iceh.lshtm.ac.uk/effective-cataract-surgical-coverage/ (search summaries only; good outcome 6/12 or better is used here)"

Q = []


def kp_ok(kp, m):
    assert abs(sum(x for _, x in kp) - m) < 1e-9, (m, sum(x for _, x in kp), kp[0][0][:40])


def sa(n, stem, kp, model, issues=()):
    kp_ok(kp, 5)
    Q.append(saq_new(n, T, stem, kp, model, marks=5, issues=issues))


# ---------------------------------------------------------------- numbers
def vertex(F, d=0.012):
    return F / (1 - d * F)


def q25(x):
    return round(x * 4) / 4


m1, m2 = 8.00, 6.00  # +8.00 DS / -2.00 DC x 90: power 8.00 along 90 meridian line? (axis 90 -> no cyl power in 90 meridian)
c1, c2 = vertex(m1), vertex(m2)
r1, r2 = q25(c1), q25(c2)
assert (round(c1, 2), round(c2, 2), r1, r2) == (8.85, 6.47, 8.75, 6.5), (c1, c2, r1, r2)
cl_cyl = r2 - r1  # -2.25
pr_each = 0.3 * 6.0  # 3 mm = 0.3 cm
assert abs(pr_each - 1.8) < 1e-9
srk = 118.4 - 2.5 * 23.0 - 0.9 * 44.0
assert abs(srk - 21.3) < 1e-9
srk_long = 118.4 - 2.5 * 24.0 - 0.9 * 44.0  # axial length 1 mm longer
assert abs(srk_long - 18.8) < 1e-9
M = 24 / 8
Fmag = 4 * M
wd = 100 / Fmag

sa(1, """Answer the following on glaucoma.
a) Define primary open-angle glaucoma (POAG). (1 mark)
b) List four risk factors. (1 mark)
c) Describe the optic disc and visual field changes that suggest glaucomatous damage. (3 marks)""",
   [("a) A chronic, progressive optic neuropathy with typical optic disc cupping and visual field loss, with an open anterior chamber angle on gonioscopy (raised IOP is the main risk factor but not part of the definition) (1 mark)", 1),
    ("b) Any four: raised IOP, age, family history, African ancestry, myopia, thin central cornea, diabetes, vascular factors, long steroid use (1 mark)", 1),
    ("c) Disc: large or increasing cup-disc ratio (above 0.6 or asymmetry above 0.2), thinning/notching of the neuroretinal rim (ISNT rule broken), splinter haemorrhage, nasalised vessels, retinal nerve fibre layer defect; field: arcuate/Bjerrum scotoma, nasal step, paracentral scotoma, late tubular field with central island; correlated with OCT (3 marks)", 3)],
   """a) Primary open-angle glaucoma is a chronic, slowly progressive optic neuropathy in which the retinal ganglion cell axons are lost, giving a characteristic cupped disc and matching visual field loss, with an open drainage angle and no other cause. High eye pressure is the most important risk factor, but some patients have damage with normal pressure.
b) Risk factors: raised intraocular pressure, increasing age, a family history (first-degree relative), African ancestry, myopia, a thin central cornea, diabetes and low ocular perfusion, and long-term steroid use.
c) Optic disc: enlargement of the cup (cup-disc ratio above about 0.6, or a difference of 0.2 or more between the two eyes), thinning or notching of the neuroretinal rim (the usual inferior, superior, nasal, temporal order of rim thickness is lost), splinter haemorrhages at the disc margin, bayoneting and nasal shifting of vessels, and nerve fibre layer defects. Field changes: a nasal step, arcuate (Bjerrum) scotoma or paracentral scotoma arching from the blind spot; in late disease only a small central island and a temporal crescent remain. OCT of the nerve fibre layer and rim helps confirm structure-function agreement.""")

sa(2, f"""A patient's spectacle prescription is +8.00 DS / -2.00 DC x 90 in the right eye, worn at a vertex distance of 12 mm. The patient wants contact lenses.
a) Find the power in each principal meridian. (1 mark)
b) Calculate the contact lens power for each meridian using F(c) = F / (1 - dF) and write the lens prescription to the nearest 0.25 D. (3 marks)
c) State why the contact lens power is stronger than the spectacle power in a hyperope. (1 mark)""",
   [("a) Axis 90 means no cylinder power along the 90 degree meridian: it keeps +8.00 D; the 180 degree meridian has +8.00 - 2.00 = +6.00 D (1 mark)", 1),
    (f"b) F(c) = +8.00 / (1 - 0.012 x 8) = +{c1:.2f} D; +6.00 / (1 - 0.012 x 6) = +{c2:.2f} D; rounded +{r1:.2f} D and +{r2:.2f} D; prescription +{r1:.2f} DS / {cl_cyl:.2f} DC x 90 (3 marks)", 3),
    ("c) Moving a plus lens closer to the eye reduces its effective power, so it must be made stronger when it is placed on the cornea (1 mark)", 1)],
   f"""a) With the cylinder axis at 90 degrees the power in the 90 degree meridian is the sphere alone, +8.00 D. The power in the 180 degree meridian is +8.00 + (-2.00) = +6.00 D.
b) F(c) = F / (1 - dF) with d = 0.012 m. For +8.00 D: 8 / (1 - 0.096) = +{c1:.2f} D, rounded to +{r1:.2f} D. For +6.00 D: 6 / (1 - 0.072) = +{c2:.2f} D, rounded to +{r2:.2f} D. The cylinder is therefore {r2:.2f} - {r1:.2f} = {cl_cyl:.2f} D. The contact lens prescription is +{r1:.2f} DS / {cl_cyl:.2f} DC x 90 (a toric lens is needed; a small cylinder would often be left uncorrected with a spherical soft lens).
c) A plus lens loses effective power when moved towards the eye, so the contact lens, which sits on the cornea 12 mm closer than the spectacle plane, must be stronger to give the same vergence at the eye.""")

sa(3, f"""A patient has a spectacle prescription of -6.00 DS in each eye and a distance PD of 62 mm. The glasses are made in a frame whose lens centres are 68 mm apart and the optical centres are left at the geometric centres.
a) State Prentice's rule. (1 mark)
b) Calculate the prism at each eye and the total prism, with the direction of the base. (3 marks)
c) State one way to remove the unwanted prism. (1 mark)""",
   [("a) Prism (prism dioptres) = decentration in cm x lens power in dioptres (1 mark)", 1),
    (f"b) Each eye's optical centre is (68 - 62)/2 = 3 mm = 0.3 cm temporal to the visual axis, so prism = 0.3 x 6 = {pr_each:.1f} prism dioptres per eye, base out for a minus lens (base towards the optical centre); total {2 * pr_each:.1f} prism dioptres base out (3 marks)", 3),
    ("c) Decentre the lenses in the edging to put the optical centres at 62 mm (3 mm in each), choose a smaller frame, or order the lenses surfaced with the optical centre decentred (1 mark)", 1)],
   f"""a) Prentice's rule: the prismatic effect P (in prism dioptres) equals the distance of the visual axis from the optical centre h (in centimetres) multiplied by the lens power F (in dioptres): P = hF.
b) The eyes are 62 mm apart but the optical centres are 68 mm apart, so each optical centre is 3 mm (0.3 cm) outside the visual axis, on the temporal side. P = 0.3 x 6.00 = {pr_each:.1f} prism dioptres in each eye. For a minus lens the prism base lies towards the optical centre, so the base is out (temporal) in each eye, giving a total of {2 * pr_each:.1f} prism dioptres base out. The patient would need to diverge to fuse, which may cause asthenopia.
c) Have the lenses decentred in edging so the optical centres lie at 62 mm (3 mm nasal in each lens, which needs larger uncut lens blanks), or choose a frame with a smaller distance between the lens centres.""")

sa(4, """Describe how the cover-uncover test and the alternate cover test are performed and interpreted. (5 marks)""",
   [("Preparation: patient fixates an accommodative target (6 m and 33 cm), good light, correct glasses worn (1 mark)", 1),
    ("Cover-uncover: cover one eye and watch the other; movement shows a manifest deviation (tropia): inward movement = exotropia, outward = esotropia; then watch the covered eye as uncovered: recovery movement = phoria (1.5 marks)", 1.5),
    ("Alternate cover: cover each eye in turn without allowing binocular viewing; breaks fusion and shows the total deviation (tropia plus phoria) by the refixation movement (1.5 marks)", 1.5),
    ("Measurement: prism bar until movement stops; record distance and near, and direction (eso/exo/hyper); speed and recovery grade it (1 mark)", 1)],
   """Set-up: the patient wears the usual glasses and fixates a small detailed target at distance (6 m) and then near (33 cm), with good lighting.
Cover-uncover test (finds a tropia): cover one eye and watch the uncovered eye. If it moves to take up fixation the eye had a manifest squint: an eye moving outwards had been turned in (esotropia), an eye moving inwards had been turned out (exotropia), and up or down movement shows a vertical tropia. If no movement occurs, uncover the covered eye and watch it: a movement back to take up fixation (recovery) shows a phoria (latent deviation), the eyes having been kept straight only by fusion.
Alternate cover test (total deviation): move the cover from one eye to the other without letting both eyes see together, so fusion is fully broken. The refixation movement shows the total deviation (tropia plus phoria) and its direction.
Measurement and recording: place prism of increasing strength (base opposite to the deviation) in front of one eye until the movement is neutralised; record the size in prism dioptres, direction, distance and near, and whether the deviation is constant or intermittent and how quickly it recovers.""")

sa(5, """Answer the following on colour vision.
a) Name the three types of cone and their approximate peak sensitivity. (1.5 marks)
b) Classify congenital colour vision defects with one example of each. (2 marks)
c) Name two tests used to detect colour vision defects and one occupation where it matters. (1.5 marks)""",
   [("a) S (blue, about 420-440 nm), M (green, about 530-540 nm), L (red, about 560-570 nm) (1.5 marks)", 1.5),
    ("b) Anomalous trichromacy (protanomaly, deuteranomaly, tritanomaly), dichromacy (protanopia, deuteranopia, tritanopia), monochromacy (rod or cone); red-green defects are X-linked recessive, so far more common in males (2 marks)", 2),
    ("c) Ishihara plates (screening), Farnsworth D-15 or Farnsworth-Munsell 100 hue, anomaloscope (Nagel) for diagnosis; occupations: pilot, electrician, railway or road signal worker, fashion/ textile (1.5 marks)", 1.5)],
   """a) The three cone types are S cones (short wavelength, peak about 420-440 nm, blue), M cones (medium, about 530-540 nm, green) and L cones (long, about 560-570 nm, red-yellow).
b) Congenital defects are classified as: anomalous trichromacy (all three cones present but one has shifted sensitivity: protanomaly, deuteranomaly or tritanomaly), dichromacy (one cone type missing: protanopia, deuteranopia, tritanopia) and monochromacy (rod monochromacy or blue-cone monochromacy). Red-green defects are inherited as X-linked recessive traits, so they are much more common in males (about 8 in 100) than in females (under 1 in 100). Acquired defects arise from disease of the retina or optic nerve.
c) Ishihara pseudo-isochromatic plates are the usual screening test; the Farnsworth D-15 or Farnsworth-Munsell 100-hue arrangement tests grade severity, and the Nagel anomaloscope gives the definitive diagnosis. Colour vision matters for pilots, drivers, electricians and workers who read colour-coded wires or signals.""")

sa(6, """Describe the WHO simplified grading of trachoma and explain how each component of the SAFE strategy works. (5 marks)""",
   [("TF: five or more follicles of at least 0.5 mm in the central upper tarsal conjunctiva; TI: marked thickening hiding more than half the deep tarsal vessels (1.5 marks)", 1.5),
    ("TS: easily visible scarring (white bands/lines); TT: at least one eyelash touching the globe (or recent epilation); CO: corneal opacity blurring part of the pupil margin (1.5 marks)", 1.5),
    ("SAFE: Surgery for trichiasis (stops lashes abrading the cornea); Antibiotics (mass azithromycin treatment to clear Chlamydia trachomatis); Facial cleanliness (reduces eye-seeking flies and transmission); Environmental improvement (water, sanitation, fly control) (2 marks)", 2)],
   """WHO simplified grading: TF (trachomatous inflammation - follicular): five or more follicles, each at least 0.5 mm, in the central part of the upper tarsal conjunctiva. TI (trachomatous inflammation - intense): thickening of the upper tarsal conjunctiva so marked that more than half of the normal deep tarsal vessels are hidden. TS (trachomatous scarring): easily visible white scars (lines, bands or sheets) on the tarsal conjunctiva. TT (trachomatous trichiasis): at least one eyelash rubs the eyeball, or there is evidence of recent removal of in-turned lashes. CO (corneal opacity): easily visible corneal opacity over the pupil margin dense enough to blur at least part of it.
SAFE strategy: S, surgery, corrects in-turned eyelids and trichiasis to protect the cornea from the lashes; A, antibiotics, mass treatment with azithromycin lowers the community load of Chlamydia trachomatis; F, facial cleanliness, face washing removes discharge and the flies that spread infection from child to child; E, environmental improvement, supplying water and sanitation and controlling flies breaks transmission and supports the other three.""",
   [S_TRA])

sa(7, """A factory worker comes to the clinic 5 minutes after a splash of lime (calcium hydroxide) plaster into the left eye.
a) State the immediate first aid. (2 marks)
b) Describe the examination to be done after irrigation. (2 marks)
c) State why alkali injuries are more dangerous than acid injuries. (1 mark)""",
   [("a) Start irrigation at once with plenty of clean water or saline (do not wait for tests), hold the lids open, remove particles, continue for at least 15-30 minutes, check pH of the conjunctival sac until neutral (6.5-7.5)", 2),
    ("b) Visual acuity (if possible), lid eversion to find and remove particles, fluorescein staining of cornea/conjunctiva, limbal blanching (ischaemia), anterior chamber and IOP; photograph; refer to the ophthalmologist urgently", 2),
    ("c) Alkali dissolves fats and penetrates quickly into the anterior chamber, causing deep damage, limbal stem cell loss, glaucoma and cataract; acids coagulate proteins and form a barrier", 1)],
   """a) Irrigate immediately with large volumes of clean water, normal saline or any available clean fluid, holding the lids apart and asking the patient to roll the eye; do not delay for a visual acuity test. Continue for at least 15-30 minutes, then wait a few minutes and check the pH of the conjunctival sac with indicator paper; continue until it is neutral (about 7). Remove any solid particles (lime) from the fornices by sweeping with a moist swab after everting the lids.
b) After irrigation record the visual acuity, evert the upper lid to look for retained particles, stain with fluorescein to map corneal and conjunctival epithelial loss, look at the limbus for blanching (a sign of ischaemia and a bad outlook), examine the anterior chamber for cells and flare, and measure the IOP. Then refer urgently to the ophthalmologist; severe cases need medical treatment and sometimes surgery.
c) Alkalis dissolve cell membranes and penetrate rapidly through the cornea into the anterior chamber, causing damage to the limbal stem cells, the angle and the lens (glaucoma, cataract, corneal melting). Acids coagulate proteins at the surface, which limits their depth of penetration.""")

sa(8, f"""A low vision patient can read N24 print at 25 cm but wants to read N8 newspaper print.
a) Calculate the magnification required. (1 mark)
b) Calculate the dioptric power of the magnifier needed (use M = F / 4) and the working distance. (2 marks)
c) State two other aids or adaptations that help reading. (2 marks)""",
   [(f"a) M = present print size / desired print size = 24 / 8 = {M:.0f} times (1 mark)", 1),
    (f"b) F = 4 x M = {Fmag:.0f} D (an equivalent viewing power); working distance = 1/F = 100 / {Fmag:.0f} = {wd:.1f} cm (2 marks)", 2),
    ("c) Any two: large print, stand magnifier or CCTV/ electronic magnifier, good task lighting, high-contrast bold-line paper, reading stand, tablet with zoom (2 marks)", 2)],
   f"""a) Magnification needed = (size now read) / (size wanted) = N24 / N8 = {M:.0f} times.
b) A magnifier's magnification is about F/4 (with 25 cm as the reference distance), so the power needed is F = 4 x {M:.0f} = {Fmag:.0f} D. The working distance of a {Fmag:.0f} D lens is 1/{Fmag:.0f} m = {wd:.1f} cm, so the page is held very close and the field of view is small; a stand magnifier or electronic magnifier is easier to hold steady.
c) Large-print books, a stand magnifier or video (CCTV) magnifier, a tablet or phone with zoom and contrast settings, good lighting directed on the page, bold-lined paper and a reading stand to reduce fatigue.""")

sa(9, """Answer the following on dry eye disease.
a) Name the two main types and one cause of each. (2 marks)
b) List three clinical tests used in an optometry clinic and the abnormal value of each. (2 marks)
c) State two management options. (1 mark)""",
   [("a) Aqueous-deficient (e.g. Sjogren syndrome, lacrimal gland ageing) and evaporative (meibomian gland dysfunction, reduced blinking in screen use) (2 marks)", 2),
    ("b) Tear break-up time under about 10 seconds; Schirmer test under 5 mm in 5 minutes (without anaesthesia 10 mm is the usual cut-off for normal); corneal/conjunctival staining with fluorescein or lissamine green; tear meniscus height low (2 marks)", 2),
    ("c) Artificial tears, lid hygiene and warm compresses, blinking exercises/ screen breaks, punctal plugs, treat the underlying cause or inflammation (1 mark)", 1)],
   """a) Aqueous-deficient dry eye, in which the lacrimal gland makes too little tear fluid (for example Sjogren syndrome or age-related gland atrophy), and evaporative dry eye, in which the tears evaporate too quickly because of a poor lipid layer (meibomian gland dysfunction) or incomplete or infrequent blinking (long screen use). Many patients have a mixture.
b) Tear break-up time (TBUT) with fluorescein: a break-up time under about 10 seconds is abnormal. Schirmer test: wetting of under 5 mm in 5 minutes is abnormal (a 10 mm cut-off is also used in some centres). Ocular surface staining with fluorescein or lissamine green: punctate staining of the cornea or interpalpebral conjunctiva shows surface damage. A low tear meniscus height on slit lamp also supports the diagnosis.
c) Treatment is stepped: artificial tear drops, warm compresses and lid hygiene for meibomian gland disease, regular blinking and screen breaks, humidifying the air; if still symptomatic, punctal plugs and treatment of any inflammation or underlying disease by the ophthalmologist.""")

sa(10, f"""A patient is planned for cataract surgery. Biometry gives: axial length 23.0 mm, average keratometry 44.00 D and the lens A-constant is 118.4.
a) Write the SRK formula. (1 mark)
b) Calculate the IOL power. (2 marks)
c) If the axial length had been measured 1 mm longer by mistake, find the new power and comment. (2 marks)""",
   [("a) P = A - 2.5 L - 0.9 K (P implant power, A lens constant, L axial length in mm, K average keratometry in D) (1 mark)", 1),
    (f"b) P = 118.4 - 2.5 x 23.0 - 0.9 x 44.0 = 118.4 - 57.5 - 39.6 = +{srk:.1f} D (about +21.5 D with a 0.5 D step) (2 marks)", 2),
    (f"c) L = 24.0: P = 118.4 - 60.0 - 39.6 = +{srk_long:.1f} D; a 1 mm error changes power by 2.5 D, so the patient would be left hyperopic by about 2 to 2.5 D (the eye is too short for the lens); axial length accuracy is the main source of error (2 marks)", 2)],
   f"""a) The original SRK formula is P = A - 2.5L - 0.9K, where P is the power of the intraocular lens in dioptres that gives emmetropia, A is a constant for the lens design and manufacturer, L is the axial length in millimetres and K is the average keratometry in dioptres.
b) P = 118.4 - (2.5 x 23.0) - (0.9 x 44.0) = 118.4 - 57.5 - 39.6 = +{srk:.1f} D, so a lens of about +21.5 D would be chosen (lenses come in 0.5 D steps).
c) With L = 24.0 mm, P = 118.4 - 60.0 - 39.6 = +{srk_long:.1f} D. Each millimetre of axial length changes the calculated power by 2.5 D, so an error of 1 mm would give a wrong lens by about 2.5 D (the patient would be left with a refractive surprise). Axial length is the largest source of error, so it should be measured carefully (and repeated if the two eyes differ by more than 0.3 mm). The simple SRK formula works best for average eyes (about 22-24.5 mm); modern formulas are used for short and long eyes.""",
   [S_SRK])

# ---------------------------------------------------------------- cases
CASEL = []


def cs(intro, items, issues=()):
    assert sum(it[1] for it in items) == 50, sum(it[1] for it in items)
    for it in items:
        kp_ok(it[2], it[1])
    CASEL.append((intro, items, list(issues)))


# ===== Case 1: glaucoma
cs("""Case I: Raised eye pressure in a 58-year-old teacher
A 58-year-old teacher comes for new reading glasses. His father went blind from glaucoma. He has had no eye drops and has mild myopia.
Findings (right eye / left eye): best corrected VA 6/9 / 6/9. Goldmann applanation IOP 26 / 24 mmHg. Central corneal thickness 485 / 490 micrometres. Anterior chamber deep, open angle on gonioscopy (grade 4 all around). Cup-disc ratio 0.8 / 0.6 with a thin inferior rim in the right eye. Humphrey 24-2 field: right eye an upper arcuate scotoma joined to the blind spot, left eye normal; reliability indices good.""",
   [("1. State your provisional diagnosis for each eye and the clinical evidence that supports it.", 5,
     [("Primary open-angle glaucoma (right eye established, left eye suspect/ early)", 2), ("Justification: IOP above 21, large asymmetric cup with inferior rim thinning, matching superior arcuate field defect, open angle, family history, thin cornea", 3)],
     "The most probable diagnosis is primary open-angle glaucoma, established in the right eye and suspected (ocular hypertension with a large cup) in the left. Evidence: IOP above the usual limit of 21 mmHg in both eyes; a cup-disc ratio of 0.8 with thinning of the inferior rim in the right eye; a superior arcuate scotoma that matches the inferior rim damage (structure-function agreement); an open angle on gonioscopy, which excludes angle-closure; and a positive family history. The thin cornea also means the true IOP may be higher than measured."),
    ("2. List the risk factors for glaucoma present or to be asked about in this patient.", 4,
     [("Present: raised IOP, family history, thin central cornea, myopia, age", 2), ("To ask: diabetes, hypertension/ low blood pressure at night, steroid use, migraine, past eye injury, ethnicity", 2)],
     "Present: raised IOP, a first-degree relative with glaucoma, thin central cornea (under about 500 micrometres), myopia and age near 60. To ask or check: diabetes, hypertension or low night-time blood pressure, long-term steroid use (tablets, drops or inhalers), past eye injury or inflammation, migraine and vasospasm, sleep apnoea and, in the risk assessment, ethnic background."),
    ("3. Why was the central corneal thickness measured, and how does it change the interpretation of the IOP?", 4,
     [("Goldmann tonometry assumes a thickness of about 520-550 micrometres", 1.5), ("Thin cornea under-reads the true IOP, so the real IOP may be higher; thick cornea over-reads; CCT is also an independent risk factor", 2.5)],
     "Goldmann applanation assumes an average central corneal thickness (about 520-550 micrometres). A thin cornea is easier to flatten, so the reading is lower than the true pressure; a thick cornea gives a falsely high reading. This patient's corneas (485 and 490 micrometres) are thin, so the true pressures are probably higher than 26 and 24 mmHg, and thin corneas are also an independent risk factor for developing glaucoma."),
    ("4. What does gonioscopy show and why was it done?", 4,
     [("Views the angle with a goniolens: structures (Schwalbe's line, trabecular meshwork, scleral spur, ciliary body band)", 2), ("Needed to separate open-angle from angle-closure glaucoma, because treatment differs", 2)],
     "Gonioscopy uses a mirrored contact lens (goniolens) to see the anterior chamber angle: Schwalbe's line, the trabecular meshwork, the scleral spur and the ciliary body band. It was done to decide between open-angle and angle-closure glaucoma, because their treatment and urgency differ. Here the angle is open (Shaffer grade 4) so primary open-angle glaucoma is confirmed and laser iridotomy is not needed."),
    ("5. Explain the reliability indices of the visual field and the value of repeating it.", 5,
     [("Fixation losses, false positives, false negatives (explained)", 3), ("Repeat field to confirm a defect and give a baseline; test-retest variability; learning effect", 2)],
     "Reliability indices show whether the patient performed the test well: fixation losses (the patient responded to a stimulus in the blind spot, so the eye was not steady), false positives (the patient pressed without a stimulus, trigger-happy) and false negatives (the patient missed a stimulus that is brighter than one seen earlier, which suggests inattention or advanced damage). Good indices (as here) mean the field is trustworthy. A first abnormal field should be repeated, because of the learning effect and test-retest variability, and later fields are compared with the baseline to detect progression."),
    ("6. Set a target IOP for the right eye if the aim is a 30 per cent reduction and explain the first-line medical options.", 6,
     [("Target = 26 x 0.7 = 18.2, about 18 mmHg or lower", 2), ("First-line: prostaglandin analogue (increases uveoscleral outflow); alternatives beta-blocker, alpha-agonist, carbonic anhydrase inhibitor (one line each)", 3), ("Review IOP, field and disc periodically; change if target not met or progression", 1)],
     "A 30 per cent fall from 26 mmHg gives 26 x 0.7 = 18.2, so the target is about 18 mmHg, and lower (low to mid teens) for advanced damage. The usual first-line drug is a prostaglandin analogue (such as latanoprost), taken once a day, which increases uveoscleral outflow. Other classes are beta-blockers (reduce aqueous production), carbonic anhydrase inhibitors (reduce production) and alpha-2 agonists (reduce production and increase outflow), used if the first drug fails or is not tolerated. Laser trabeculoplasty or surgery is considered if drugs fail. The doctor decides the drugs and doses; the target is revised when the field or disc progresses."),
    ("7. How would you counsel the patient about the condition and adherence to treatment?", 5,
     [("Chronic, painless, lost vision cannot be restored; lifelong treatment and follow-up", 2), ("Correct drop instillation (punctal occlusion, spacing), side effects, reminders, cost", 2), ("Screen first-degree relatives", 1)],
     "Explain in simple words that glaucoma is a chronic, painless disease, that lost vision cannot be restored but treatment stops it getting worse, and that lifelong follow-up is needed even if he feels well. Teach how to put in drops (wash hands, one drop, close the eye and press the inner corner for a minute, wait 5 minutes between drops), discuss side effects, use reminders linked to daily routines and discuss cost and supply. Advise that his brothers, sisters and children aged over 40 should have an eye check."),
    ("8. What is the role of an optometrist in a primary eye care setting for glaucoma?", 6,
     [("Case finding: IOP, disc examination, field and referral of suspects", 2), ("Co-management: monitoring, adherence checks, low vision rehabilitation", 2), ("Community: education, screening high-risk groups, avoiding delayed presentation", 2)],
     "The optometrist can find cases early by measuring IOP, examining the disc with a slit lamp and fundus lens, doing visual fields and referring suspects with the findings. The optometrist can also share monitoring with the ophthalmologist (IOP, field and disc follow-up as agreed), check adherence and drop technique, and provide low vision services and counselling when damage is advanced. At community level the optometrist teaches that glaucoma is silent, targets screening to those over 40 with a family history, diabetes or high myopia, and works to reduce late presentation."),
    ("9. Describe how Goldmann applanation tonometry is performed and the sources of error.", 6,
     [("Anaesthetic and fluorescein, cobalt blue light, prism contacts the cornea, adjust dial until the two semicircles' inner edges touch (mires), read the dial x 10", 3), ("Errors: corneal thickness, astigmatism (rotate prism to red line), tight lids/ breath holding, too much fluorescein, unsteady mires", 3)],
     "After topical anaesthetic and fluorescein, the patient sits at the slit lamp with the forehead against the rest. With the cobalt blue light and the tonometer head gently touching the central cornea, two green semicircles appear; the dial is turned until the inner edges of the two semicircles just touch, and the reading on the dial multiplied by 10 is the IOP in mmHg. Sources of error: thick or thin cornea, corneal astigmatism over about 3 D (set the prism axis at the red mark), tight lids or breath-holding, pressure on the globe, too much or too little fluorescein, and unsteady fixation."),
    ("10. Give your assessment and plan for the left eye.", 5,
     [("Left eye: ocular hypertension/ glaucoma suspect (IOP 24, thin cornea, CDR 0.6, normal field)", 2), ("Plan: baseline OCT and photos, repeat IOP/ field, review in 3-6 months, ophthalmologist decides on treatment given risk (thin cornea, family history)", 3)],
     "The left eye is a glaucoma suspect (ocular hypertension with normal field and a smaller cup). With a raised IOP, thin cornea and family history, the risk of conversion is high, so take baseline disc photographs and OCT, repeat IOP and fields and review in three to six months; the ophthalmologist decides about starting treatment. Treat both eyes in the same plan if the right eye is treated, since the left may be started on the same drop depending on risk.")
   ])
# fix: item 6 carried a stray 5th element; handled below by slicing in the build loop.

# ===== Case 2: convergence insufficiency
a2 = round(6.0 + (-12 - (-2)) / 3.0, 2)
sheard_need = 2 * 12
prism_c = (2 * 12 - 14) / 3
assert abs(prism_c - 3.3333) < 1e-3 and abs(a2 - 2.67) < 1e-9
cs(f"""Case II: Headaches when reading in a 19-year-old student
A 19-year-old university student complains of headaches, eye strain, print that "swims" and double vision after 20 minutes of reading or computer work. Distance vision is comfortable.
Findings: VA 6/6 both eyes, cycloplegic refraction +0.25 DS both eyes. Near point of convergence (NPC) break at 14 cm with recovery at 18 cm. Cover test: distance 2 prism dioptres exophoria; near (33 cm) 12 prism dioptres exophoria. IPD 60 mm. Near positive fusional vergence (base out) blur 8, break 14, recovery 9 prism dioptres. Amplitude of accommodation normal. No other ocular disease.""",
   [("1. What is the most probable diagnosis? Give the features that support it.", 5,
     [("Convergence insufficiency (near exophoria greater than distance)", 2), ("Symptoms with near work, remote NPC (break 14 cm; normal is under about 6-10 cm), reduced positive fusional reserve, normal accommodation and refraction", 3)],
     "The most probable diagnosis is convergence insufficiency: exophoria that is larger at near (12 prism dioptres) than at distance (2), a receded near point of convergence (break at 14 cm; a normal break is about 6 to 10 cm or closer), and reduced positive (convergent) fusional reserves, with symptoms that appear during sustained near work and no distance complaint. Refractive error and accommodation are normal, which excludes accommodative causes."),
    ("2. Calculate the stimulus AC/A ratio by the heterophoria method and comment.", 6,
     [("Accommodative demand at 33 cm = 3 D", 1), (f"AC/A = IPD(cm) + (near - distance deviation)/demand = 6.0 + (-12 - (-2))/3 = {a2:.2f} : 1", 3), ("Low AC/A (normal about 4:1), so exophoria is not increased by accommodation; consistent with convergence insufficiency", 2)],
     f"The accommodative demand at 33 cm is 1/0.33 = 3 D. Taking exodeviations as negative: AC/A = IPD (cm) + (near deviation - distance deviation)/demand = 6.0 + (-12 - (-2))/3 = 6.0 - 3.33 = {a2:.2f} prism dioptres per dioptre. This is lower than the normal value of about 4:1, so the near exophoria is mainly due to poor convergence (low convergence response for a given accommodation) rather than high convergence need."),
    ("3. Apply Sheard's criterion to decide whether the patient needs treatment, and calculate the prism that would be prescribed.", 7,
     [(f"Sheard: the opposing reserve (positive fusional, break) should be at least twice the phoria: needed {sheard_need} prism dioptres, available 14", 3), ("Reserve is insufficient, so treatment is required", 1), (f"Prism = (2 x phoria - reserve)/3 = (24 - 14)/3 = {prism_c:.1f}, about 3 prism dioptres base-in total (1.5 per eye), used as a short-term aid", 3)],
     f"Sheard's criterion says the fusional reserve opposing a phoria should be at least twice the size of the phoria. The near exophoria is 12 prism dioptres, so a reserve of at least {sheard_need} prism dioptres is needed, but the patient has only 14, so the criterion is not met and he is symptomatic. The standard textbook rule for the base-in prism needed is one third of the shortfall: (2 x 12 - 14)/3 = {prism_c:.1f}, so about 3 prism dioptres base-in for near, split as 1.5 prism dioptres in each eye. Prism is a short-term help; exercises give the lasting cure.",
     [S_SHEARD]),
    ("4. Describe a vision therapy (orthoptic exercise) programme.", 8,
     [("Pencil push-ups (move target in to near point, hold single, 10-15 minutes daily)", 2), ("Dot card/ Brock string, base-out prism and computer convergence programmes", 2), ("Office-based therapy with supervision weekly for 12 weeks plus home exercises; evidence (supervised therapy more effective than placebo)", 2), ("Review NPC, fusional reserve, symptom score; stop when criteria met", 2)],
     "Home exercises: pencil push-ups (fix on a small letter on a pencil and move it slowly towards the nose until it doubles, then pull back to single, for 10-15 minutes a day), the Brock string or dot card to practise convergence with feedback, and computer convergence programs. Office-based therapy supervised by the optometrist or orthoptist, weekly for about 12 weeks, uses base-out prism flippers, vectograms and the aperture rule trainer to increase positive fusional amplitude and facility, combined with home exercises. Progress is checked with symptom scores, NPC and fusional reserves; therapy stops when the NPC is close, the reserve meets Sheard's criterion and symptoms are gone. Reading glasses are not needed because refraction is normal."),
    ("5. Differentiate convergence insufficiency from convergence excess and from accommodative insufficiency.", 6,
     [("CI: exo at near > distance, remote NPC, low AC/A; CE: eso at near > distance, high AC/A, treat with plus add/ prism/ therapy", 3), ("AI: low amplitude of accommodation for age, blur at near, NPC normal or may be remote with effort; treat with plus add", 3)],
     "Convergence insufficiency: near exophoria larger than distance, remote NPC, low AC/A, reduced positive fusional reserve, treated with exercises or base-in prism. Convergence excess: esophoria larger at near than at distance, high AC/A, near-point blur and headaches, treated with plus add for near (bifocal) or vision therapy. Accommodative insufficiency: the amplitude of accommodation is lower than the age norm, near vision blurs, and the NPC may be normal; it is treated with plus lenses for near and accommodative therapy. The tests that separate them are the cover test at both distances, NPC, amplitude and facility of accommodation and fusional reserves."),
    ("6. Describe how the near point of convergence is measured.", 5,
     [("Target (accommodative) moved slowly towards the nose at the midline", 2), ("Break (one eye turns out or diplopia) and recovery points measured in cm from the bridge of the nose/ canthus; repeat 3 times", 2), ("Normal: break under 6-10 cm", 1)],
     "Hold a small accommodative target (a letter on a stick) at arm's length on the midline, and move it slowly towards the bridge of the nose while the patient keeps it single and tells you if it doubles. The break point is where one eye turns away or the patient sees double; then move the target back to find the recovery point where fusion returns. Measure both distances in centimetres from the bridge of the nose with a ruler and repeat three times to reduce fatigue effect. A break farther than about 6 to 10 cm is abnormal."),
    ("7. Give advice to the student on working habits.", 5,
     [("Breaks every 20-30 minutes (20-20-20 rule), good lighting and reading distance", 2), ("Do exercises regularly and follow up; sleep, avoid reading when tired; explain that it is treatable", 3)],
     "Take short breaks every 20 to 30 minutes and look at distance (20-20-20 rule), use good lighting and an upright posture, avoid small print and glare, do the exercises regularly and attend follow-up, and sleep well. Explain that the condition is common and responds well to treatment, and that symptoms are not a sign of damage to the eyes."),
    ("8. Define heterophoria and heterotropia and state how they differ.", 4,
     [("Heterophoria: latent deviation kept straight by fusion, appears when fusion is broken (cover test)", 2), ("Heterotropia: manifest deviation present with both eyes open; may be constant or intermittent and may cause suppression/ amblyopia", 2)],
     "Heterophoria is a latent tendency of the eyes to deviate, controlled by fusion and seen only when fusion is broken (for example under a cover); most people have a small one. Heterotropia (squint) is a manifest deviation present with both eyes open; it may be constant or intermittent and in children may cause suppression and amblyopia, while in adults it causes diplopia."),
    ("9. State the other causes or associations of symptoms of reading difficulty that must be excluded in this student.", 4,
     [("Uncorrected small hyperopia/ astigmatism, accommodative insufficiency or infacility", 2), ("Dry eye, poor lighting/ posture, binocular problems of neurological origin (head injury, concussion), systemic or drug causes, learning difficulties", 2)],
     "Exclude uncorrected hyperopia or astigmatism, accommodative insufficiency or infacility, dry eye and digital eye strain, poor lighting and posture, neurological causes such as head injury (concussion) or a cranial nerve palsy, drug or systemic causes (for example tiredness, thyroid eye disease), and specific learning difficulties.")
   ])

# ===== Case 3: anisometropia dispensing
sm_r = 1 / (1 - 0.012 * -2.0)
sm_l = 1 / (1 - 0.012 * -5.0)
dif_pct = (sm_r - sm_l) / sm_l * 100
pr_r, pr_l = 0.8 * 2.0, 0.8 * 5.0
sg15 = 5 * 2500 / (2000 * 0.50)
sg167 = 5 * 2500 / (2000 * 0.67)
assert round(pr_r, 1) == 1.6 and round(pr_l, 1) == 4.0
cs(f"""Case III: Spectacles for a young adult with unequal vision
A 24-year-old clerk has the following subjective refraction: right eye -2.00 DS, left eye -5.00 DS, VA 6/6 in each eye. She wore full-time glasses as a child but stopped as they made her dizzy and she has headaches when reading. She has good binocular fusion. She asks for lightweight, good-looking glasses and is interested in contact lenses. Her reading position is about 8 mm below the optical centres of the lenses. Frame: small round metal frame; PD 60 mm.""",
   [("1. Classify the type of anisometropia and state the clinical problems of uncorrected and corrected anisometropia.", 6,
     [("Simple myopic anisometropia (3.00 D difference), both eyes myopic", 1.5), ("Uncorrected: blur in the left eye, suppression/ amblyopia risk in children; with spectacles: aniseikonia, anisophoria/ vertical prism in down gaze, asthenopia, dizziness", 4.5)],
     "This is myopic anisometropia (both eyes myopic, with a difference of 3.00 D). With glasses the problems are aniseikonia (image size difference), and prismatic imbalance when looking away from the optical centres, particularly vertical imbalance in reading position, causing diplopia, asthenopia, headache and dizziness. If it is uncorrected in a child there is a risk of suppression and amblyopia of the more myopic eye (usually the more hyperopic eye is the one that becomes amblyopic). She has equal 6/6 vision, so the main problems are comfort and binocular function."),
    ("2. Calculate the vertical prismatic effect at the reading position and the differential prism. State the base direction in each eye.", 8,
     [(f"Prentice: right P = 0.8 cm x 2.00 = {pr_r:.1f}; left P = 0.8 x 5.00 = {pr_l:.1f} prism dioptres", 3), ("Minus lens: base towards optical centre; reading below the centre, so base up in each eye", 2), (f"Differential = {pr_l:.1f} - {pr_r:.1f} = {pr_l - pr_r:.1f} prism dioptres base up in the left eye relative to the right; more than 1.0-1.5 prism dioptres vertical imbalance is poorly tolerated", 3)],
     f"Prentice's rule: P = h x F with h = 0.8 cm. Right eye: 0.8 x 2.00 = {pr_r:.1f} prism dioptres. Left eye: 0.8 x 5.00 = {pr_l:.1f} prism dioptres. For a minus lens the base points towards the optical centre, and the optical centre is above the reading point, so the base is up in both eyes. The differential vertical prism is {pr_l:.1f} - {pr_r:.1f} = {pr_l - pr_r:.1f} prism dioptres with a stronger base-up effect in the left eye. Vertical differences over about 1 prism dioptre are poorly tolerated in reading, which explains her headaches and dizziness."),
    ("3. How can the vertical imbalance be corrected or reduced?", 6,
     [("Slab-off (bicentric grinding) prism on the more minus lens (base up in the lens with the more minus power) or reverse slab-off", 2), ("Contact lenses (the optical centre moves with the eye); reduce vertical decentration; raise the optical centres/ lower the reading position", 2), ("Separate reading glasses, or compensating prism in the reading segment; tell her to move head rather than eyes", 2)],
     "Options: (1) fit contact lenses, which move with the eye so there is no differential prism; (2) slab-off (bicentric grinding) of the more minus lens, or a reverse slab-off on the plus-power lens, which adds 2.4 prism dioptres of vertical prism at the reading level in the opposite direction; (3) use lower-set optical centres or separate reading spectacles for near with optical centres at the reading level so the prism is small; (4) teach her to lower the head when reading instead of the eyes, so she looks through the optical centres."),
    ("4. Compare the spectacle magnification of the two lenses and state the effect.", 7,
     [("Spectacle magnification factor for vertex 12 mm: 1/(1 - dF)", 2), (f"Right: 1/(1 + 0.024) = {sm_r:.4f}; left: 1/(1 + 0.06) = {sm_l:.4f}", 2), (f"Left image is {abs(dif_pct):.1f} per cent smaller than the right: aniseikonia; contact lenses reduce it", 3)],
     f"For thin lenses the power factor of spectacle magnification is 1/(1 - dF). Right (-2.00 D, d = 0.012 m): 1/(1 + 0.024) = {sm_r:.4f}. Left (-5.00 D): 1/(1 + 0.060) = {sm_l:.4f}. The left image is smaller than the right by about {abs(dif_pct):.1f} per cent, a degree of aniseikonia that some people tolerate poorly. Contact lenses (smaller vertex distance), or lenses of slightly different design, reduce the difference."),
    ("5. Advise on lens material, design and frame for the left lens to keep the spectacles thin and light.", 8,
     [("High-index (1.60-1.67) or polycarbonate lens; aspheric/ atoric design", 2), ("Small frame with a short eye size, rimless/ semi-rimless; centre the optical centre accurately; ensure thin edges", 3), ("Anti-reflection coating, UV filter; thickness estimate and edge bevel; fit nose pads and vertex distance", 3)],
     "Choose a high-index material (refractive index 1.60 to 1.67) or polycarbonate to reduce edge thickness and weight, with an aspheric front surface to flatten the lens. Choose a small frame (short eye size and short distance between lenses) so the lens is thinner at the edge and centre the lens precisely, because less decentration means less thickness and prism. A rimless or semi-rimless mount or a thin-edge metal frame improves appearance. Add an anti-reflection coat to reduce reflections (higher index lenses reflect more) and a UV filter, and fit the frame to keep the vertex distance short."),
    ("6. Explain how you would advise on contact lenses and the aftercare.", 5,
     [("Soft or silicone hydrogel daily disposable suitable for -2.00/-5.00; fewer problems with aniseikonia", 2), ("Hygiene, wearing schedule, solutions, review at 1 week, 1 month, 6 months and annually", 3)],
     "A daily disposable soft lens is suitable for both powers (if the lens power is recalculated from the spectacle power for 12 mm vertex distance) and it largely removes the aniseikonia and prism problems. Teach hand washing, handling, no sleeping or swimming in the lenses, replacement schedule and using fresh solution or disposing of daily lenses. Give review visits after about one week, one month, six months and then every year, and reduce the risk of microbial keratitis by checking fit, comfort and compliance."),
    ("7. Explain how the pupillary distance and the fitting height are measured and why accuracy matters.", 5,
     [("Distant PD with pupillometer or ruler (corneal reflex method), near PD; monocular PDs", 2), ("Fitting height with frame on the face (centre of pupil to lower rim); errors cause prism and poor vision, more critical with higher powers and progressive lenses", 3)],
     "Distance PD is measured with a pupillometer or by a ruler held at the bridge of the nose while the patient looks at the examiner's eye (corneal reflex method), and monocular PDs are taken from the bridge centre to each pupil. The fitting height is measured with the chosen frame on the patient's face, from the pupil centre to the bottom of the lens aperture. Errors cause unwanted prism (by Prentice's rule), distortion and poor vision, and matter more with stronger lenses and progressive lenses."),
    ("8. Estimate the edge thickness of the -5.00 D left lens in a 50 mm diameter circular shape, for index 1.50 and 1.67 (take the centre thickness as 1.5 mm and use sag = F x d^2 / (2000 (n - 1))).", 5,
     [(f"Index 1.50: sag = 5 x 2500/(2000 x 0.50) = {sg15:.1f} mm, edge = {sg15 + 1.5:.1f} mm", 2), (f"Index 1.67: sag = 5 x 2500/(2000 x 0.67) = {sg167:.1f} mm, edge = {sg167 + 1.5:.1f} mm", 2), ("Higher index reduces edge thickness; a smaller frame reduces it further (thickness grows with the square of the diameter)", 1)],
     f"Using the approximate sag formula s = F d^2 / (2000 (n - 1)), with d in mm: for n = 1.50 the sag is 5 x 2500 / 1000 = {sg15:.1f} mm, so the edge is about {sg15 + 1.5:.1f} mm thick. For n = 1.67: 12500 / 1340 = {sg167:.1f} mm, so the edge is about {sg167 + 1.5:.1f} mm. The high-index lens is therefore about {sg15 - sg167:.1f} mm thinner at the edge. Since sag grows with the square of the diameter, a smaller lens shape (or a smaller frame) gives a large further reduction.")
   ])

# ===== Case 4: community eye health
n_pop, n_bl = 1200, 36
prev = n_bl / n_pop * 100
op, unop = 90, 60
csc = op / (op + unop) * 100
good = 63
ecsc = good / (op + unop) * 100
qgap = csc - ecsc
sch, fail, conf, gl = 2400, 144, 120, 96
yield_ = conf / sch * 100
assert (round(prev, 1), round(csc, 1), round(ecsc, 1), round(qgap, 1), round(yield_, 1)) == (3.0, 60.0, 42.0, 18.0, 5.0)
cs(f"""Case IV: Planning eye care for a remote sub-district
A health district plans an eye health programme for a remote, mountainous sub-district. A rapid survey of {n_pop:,} people aged 50 years and older found {n_bl} people with bilateral blindness (presenting VA worse than 3/60). Among those with cataract, {op} people had already had surgery and {unop} people had operable cataract that was not operated. Of the {op} people operated, {good} had a presenting VA of 6/12 or better after surgery. The district also screened {sch:,} schoolchildren: {fail} failed the vision screening, {conf} were confirmed to have refractive error and {gl} of them collected spectacles. The nearest eye unit is 6 hours away by road.""",
   [("1. Calculate the prevalence of bilateral blindness and state the WHO definition used.", 5,
     [(f"Prevalence = {n_bl}/{n_pop:,} x 100 = {prev:.1f} per cent", 2), ("WHO/ICD-11: blindness = presenting distance VA worse than 3/60 in the better eye (severe vision impairment 6/60-3/60 is separate)", 3)],
     f"Prevalence = {n_bl} / {n_pop:,} x 100 = {prev:.1f} per cent of people aged 50 and over. By the WHO classification, blindness means a presenting distance visual acuity worse than 3/60 in the better eye, while severe visual impairment is worse than 6/60 but better than or equal to 3/60. Presenting acuity (with the patient's usual glasses) is used for population surveys."),
    ("2. Calculate the cataract surgical coverage (CSC) and the effective CSC (eCSC) and interpret the quality gap.", 10,
     [(f"CSC = operated/(operated + operable unoperated) = {op}/{op + unop} = {csc:.0f} per cent", 3), (f"eCSC = operated with good outcome / same denominator = {good}/{op + unop} = {ecsc:.0f} per cent", 3), (f"Quality gap = {csc:.0f} - {ecsc:.0f} = {qgap:.0f} percentage points: a third of surgeries ({op - good} of {op}) did not reach 6/12; need better surgical quality, biometry, post-operative refraction and follow-up", 4)],
     f"CSC (people) = {op} / ({op} + {unop}) = {csc:.0f} per cent. eCSC counts only the operated people with a good outcome (6/12 or better) in the same denominator: {good} / {op + unop} = {ecsc:.0f} per cent. The quality gap is {csc:.0f} - {ecsc:.0f} = {qgap:.0f} percentage points: {op - good} of the {op} operated people (30 per cent) did not reach 6/12. Causes include poor biometry or refractive surprise, uncorrected astigmatism, complications, other eye disease and missing follow-up. The programme should improve surgical outcomes, offer post-operative refraction and glasses and audit the visual results, not only the number of operations.",
     [S_ECSC]),
    ("3. Calculate the school screening indicators and suggest what the figures show.", 8,
     [(f"Failed = {fail}/{sch:,} = {fail / sch * 100:.0f} per cent; confirmed refractive error {conf}/{sch:,} = {yield_:.0f} per cent", 3), (f"Spectacle collection = {gl}/{conf} = {gl / conf * 100:.0f} per cent; positive predictive value of screening = {conf}/{fail} = {conf / fail * 100:.0f} per cent", 3), ("Interpretation: good screening accuracy; 20 per cent of children with refractive error did not receive spectacles: improve supply, follow-up, parent and teacher involvement", 2)],
     f"Failed screening: {fail} / {sch:,} = {fail / sch * 100:.0f} per cent. Confirmed refractive error: {conf} / {sch:,} = {yield_:.0f} per cent of children screened. Spectacle uptake: {gl} / {conf} = {gl / conf * 100:.0f} per cent. Positive predictive value of the screening: {conf} / {fail} = {conf / fail * 100:.0f} per cent, so most children who failed truly needed an examination. About one in five children with confirmed refractive error did not collect spectacles, so the programme should check the reasons (delay in supply, cost, parental attitudes, school staff) and use follow-up visits and teacher reminders."),
    ("4. Describe a system to bring cataract surgery to people in this sub-district.", 9,
     [("Case finding by village health workers and outreach camps; transport and referral pathway", 3), ("Pre-operative assessment (VA, biometry, IOP, BP, sugar), surgery in a nearby facility with standard operating procedure and sterilisation, follow-up with refraction at 1 and 4-6 weeks", 3), ("Quality monitoring (outcome audit), cost support, community education to change fear of surgery", 3)],
     "Village health workers and school teachers identify people with poor vision and refer them to an outreach screening camp or the nearest basic health unit. At the camp the optometrist measures acuity, checks refraction, pressure, blood pressure and blood sugar and arranges biometry. A surgical team goes to the district hospital or a temporary theatre, and surgery follows a standard protocol with proper sterilisation and measures against endophthalmitis. Patients are examined the next day, at one week and at four to six weeks, with refraction and spectacles after surgery. Transport and costs are supported by the programme, results are audited (proportion reaching 6/12) and community education is used to lessen the fear of surgery."),
    ("5. State the role of the optometrist and the vision centre model in this programme.", 8,
     [("Primary eye care at village-level vision centre: refraction, spectacles, screening, referral", 3), ("Training of village health workers and teachers; supervision; tele-ophthalmology/ digital referral", 3), ("Data and monitoring (coverage, quality, outcomes), integration with primary health care", 2)],
     "A vision centre in the sub-district, run by an optometrist, offers refraction, spectacle supply, screening for cataract, glaucoma and diabetic retinopathy, and treats minor eye conditions, referring complicated cases to the eye unit through a clear pathway (with telephone or image transfer to the specialist). The optometrist trains village health workers and teachers to screen, supervises school eye health, keeps records of coverage and quality indicators, and works with primary health care so eye care becomes part of the existing services."),
    ("6. List the main causes of avoidable blindness in older people and the first action for each.", 5,
     [("Cataract: surgery; uncorrected refractive error/ presbyopia: glasses", 2), ("Glaucoma: early detection, drops/ referral; diabetic retinopathy: control and laser referral; trachoma where present: SAFE", 3)],
     "Cataract is treated by surgery and presbyopia and refractive error by spectacles (the simplest and cheapest ways to restore vision). Glaucoma needs early detection with lifelong treatment and follow-up. Diabetic retinopathy needs blood sugar and blood pressure control, annual screening and laser or injection referral when sight-threatening. Trachoma, where present, is managed with the SAFE strategy.", [S_TRA]),
    ("7. Which indicators would you use to monitor the programme, and what targets would you set?", 5,
     [("Prevalence of blindness (RAAB-type survey), CSC and eCSC (cataract), effective refractive error coverage (eREC)", 2), ("Process: outreach camps held, surgeries per 1000 population, spectacle uptake, follow-up rate, waiting time", 2), ("Targets set locally and reviewed yearly; WHO global targets for eCSC and eREC used for guidance", 1)],
     "Outcome indicators: prevalence of blindness and visual impairment from repeat population surveys (for example RAAB), effective cataract surgical coverage and effective refractive error coverage. Process indicators: number of camps and screenings, cataract operations per million population, proportion of operated patients with 6/12 or better, spectacle uptake and follow-up rates, and waiting time for surgery. Targets are set with the district, reviewed every year, and compared with the WHO global targets for effective coverage.")
   ])

# Build case questions
for c, (intro, items, iss) in enumerate(CASEL, 1):
    extra = [x for it in items if len(it) > 4 and isinstance(it[4], list) for x in it[4]]
    iss = list(dict.fromkeys(list(iss) + extra))
    Q += case_new(GROUP_TAG, c, T, intro, [it[:4] for it in items], issues=iss)
assert len([q for q in Q if q["type"] == "short_answer"]) == 10 and len(CASEL) == 4
PATTERN = STANDARD
