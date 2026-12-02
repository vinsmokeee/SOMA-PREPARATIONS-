"""ME Technical Paper III (Subject Specialisation Paper), Radiology, BCSE 2018 (exam 7 October 2018) - real paper (PDF
sent by the founder; RCSC title "Subject Specialisation Paper for Radiology & Imaging Sc. Tech."). Standard pattern, the
same as the 2024 Radiology paper (the latest): 30 MCQs, 4 short answers x 5, Case I or II x 50. The 2018 paper has this
layout, so it is ADDED to the pattern. Many later papers (2019-2022) re-used 2018 questions.
Repeats (already in the bank; recorded as 2018 appearances, NOT loaded and not padded):
- MCQs 3 (radiation protection of staff and patients = 2020 'Concerning radiation protection to staff and patients'),
  5 (stochastic effect = 2021/2022 'An example of stochastic effect of ionizing radiation is'), 8 (ionizing radiation =
  2020), 11 (kVp range in mammography = 2020), 14 (AC to DC device = 2020), 16 (barium follow-through = 2020),
  17 (DSA statements = 2021 'In digital subtraction angiography', same options), 21 (T1 images for anatomy = 2024 'In MRI
  patient's anatomy is best given in'), 23 (the CT number = 2021/2022 'The CT number is'), 26 (ultrasound frequency
  range = 2020), 27 (anechoic = 2020).
- Short answer 2 (CT urogram: technique, phases, delayed phases) = 2022 Case II Q5 'Give an account of CT urography'.
- Short answer 4, second half (common ultrasound artefacts) = 2019 short answer 'b) What are the artefacts of USG?'.
- Case I: Q2 parts 'What do you understand by FAST?' (= 2020 Case I Q2) and 'components of the transducer' (= 2019 short
  answer 'Briefly describe the ultrasound transducer'); Q4 CT abdomen protocol (= 2020 Case I Q3 'Describe the contrast
  CT protocol for abdomen') and contraindications for contrast CT (= 2019 Case II 'contraindications of contrast in CT');
  Q5 routine MRI brain sequences, their differences and MRI artefacts (= 2020 Case I Q4 'basic sequences in MRI', as the
  2019 paper's Q6 was).
- Case II (70-year-old man with stroke; the same questions as 2020 Case II, 65-year-old woman with stroke): Q1 provisional
  diagnosis and imaging modalities (= 2020 Case II Q1); Q2 basic MRI brain sequences (= 2020 Case I Q4); Q3 first half
  MR angiography (= 2020 Case II Q2(ii)); Q4 compare CT and MRI brain (= 2020 Case II Q3); Q5 MRI stroke protocol (= 2022
  Case I Q3). Only Q3's second half (normal CSF flow pathway, 5 marks) is new: it is kept as short answer 5 and Case II
  is dropped.
Re-layout:
- Short answer 4 keeps only its new half (advantages and disadvantages of ultrasonography), re-marked 3 -> 5.
- Short answer 5 = Case II Q3 second half (normal CSF flow pathway), 5 marks as printed.
- Case I keeps its new parts and is re-marked to total 50 (deeper key points): Q1 imaging required 3 -> 8 and probable
  findings 2 -> 8 (16); Q2 probable ultrasound findings of the abdomen 4 -> 14; Q3 urgent abdominal X-ray 5 -> 10 and
  disadvantages of portable X-ray 5 -> 10 (20).
So: 19 MCQs (all real), 4 short answers (1, 3, 4, 5), one case (Case I).
No MCQ needed replacing: every kept key is standard textbook radiography/ physics/ anatomy.
Similar topics kept (not the same question): MCQ 9 (shortest wavelength; the bank asks the highest energy with different
options), MCQ 25 (MDCT EXCEPT; the bank's 'Multi-slice CT scanner' asks a true statement with different options), MCQ 28
(why interventional radiology EXCEPT; the bank asks what IR is), short answer 1 (chest PA with the air-gap technique plus
Towne's view; the bank asks a standard chest PA inside cases - an expert may treat the positioning part as overlap),
short answer 3 (sources of medical radiation; part b on protecting patients overlaps the bank's radiation safety
principles).
FLAGGED for a radiographer: Case I model answers (the case mixes an acute abdomen with an MRI brain request; the model
assumes a suspected perforated peptic ulcer with shock).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import json, os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Radiology): BCSE 2018, batch 1"
GROUP_TAG = "radio2018"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "radiology"
ADDS_TO_PAPER = True  # 2024 is the latest Radiology paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2018 Main Examination, Technical Paper III, Radiology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Radiology"

MCQ = json.dumps([
    {"n": 1, "stem": "The atomic number of an atom is", "opts": ["the mass of the atom.", "the number of protons added to the number of neutrons.", "the number of protons.", "negatively charged."]},
    {"n": 2, "stem": "The SI unit of absorbed dose is the", "opts": ["rad", "gray", "roentgen", "rem"]},
    {"n": 4, "stem": "Which one of the following is NOT one of the cardinal principles of radiation protection?", "opts": ["Distance", "Time", "Shielding", "Frequency"]},
    {"n": 6, "stem": "All of the following are key principles of radiation protection and safety EXCEPT", "opts": ["Justification - whether the benefit of the use of radiation outweighs the risk.", "Optimisation - keeping exposure as low as reasonably achievable.", "Dose limits - exposures should be within the prescribed dose limits.", "Occupational exposure - all exposures of workers incurred during the course of their work."]},
    {"n": 7, "stem": "A wave that consists of two perpendicular transverse components, one a vibrating electric field and the other a corresponding magnetic field, is called", "opts": ["an induction wave.", "an electromagnetic wave.", "a radiation wave.", "a sound wave."]},
    {"n": 9, "stem": "Which of the following has the shortest wavelength?", "opts": ["Radio waves", "Light waves", "Microwaves", "Gamma rays"]},
    {"n": 10, "stem": "The target of an X-ray tube is usually made of", "opts": ["tungsten", "cobalt", "wood", "aluminium"]},
    {"n": 12, "stem": "If a radiographic image is over-exposed, which of the following exposure factor changes should be used to correct the problem?", "opts": ["Decrease mAs", "Increase mAs", "Decrease kVp", "Increase kVp"]},
    {"n": 13, "stem": "The SID for the lateral projection of the cervical spine is", "opts": ["100 cm", "180 cm", "130 cm", "110 cm"]},
    {"n": 15, "stem": "In children with recurrent urinary tract infection, a micturating cystourethrogram is done to detect", "opts": ["bladder infection.", "vesico-ureteric reflux.", "posterior urethral valves.", "bladder tumours."]},
    {"n": 18, "stem": "Magnets that retain their magnetic property once they are magnetised are", "opts": ["electromagnets.", "temporary magnets.", "permanent magnets.", "super magnets."]},
    {"n": 19, "stem": "All of the following are true regarding the use of protons in MR imaging EXCEPT", "opts": ["the hydrogen atom has only one proton.", "they are present in abundance in body water.", "they give the best and most intense signal among all nuclei.", "other atoms cannot be used at all."]},
    {"n": 20, "stem": "All of the following are true for a T2-weighted image, EXCEPT", "opts": ["it uses a long TE.", "water is bright.", "contrast is mainly due to the difference in the T2 decay times of tissues.", "tissues with long T1 relaxation times are dark."]},
    {"n": 22, "stem": "Regarding diffusion-weighted imaging, all statements are true EXCEPT", "opts": ["it exploits the random motion of water molecules.", "it has the property of directional independence.", "the ADC map shows the opposite signal to DWI.", "hyper-acute infarcts show bright signal."]},
    {"n": 24, "stem": "The following are common CT artefacts, EXCEPT", "opts": ["reverberation artefact", "motion artefact", "beam-hardening artefact", "partial volume averaging artefact"]},
    {"n": 25, "stem": "Regarding MDCT, all the following are true, EXCEPT", "opts": ["faster acquisition and scanning time.", "larger anatomic coverage.", "use of multiple rows of detectors.", "the gantry is fixed."]},
    {"n": 28, "stem": "All the following statements about why interventional radiology is done are true, EXCEPT", "opts": ["longer hospital stays after the intervention.", "structures are typically accessed through a tiny nick in the skin.", "better quality of life for patients.", "high-intensity localised treatment."]},
    {"n": 29, "stem": "Which artery is NOT part of the circle of Willis?", "opts": ["Anterior cerebral artery", "Middle cerebral artery", "Posterior cerebral artery", "Internal carotid artery"]},
    {"n": 30, "stem": "The superior vena cava drains blood into the", "opts": ["inferior vena cava.", "left atrium.", "right atrium.", "right ventricle."]},
])

KEY = {
    1: ("c", "The atomic number (Z) is the number of protons in the nucleus."),
    2: ("b", "The gray (Gy = 1 J/kg) is the SI unit of absorbed dose; the rad is the old unit."),
    4: ("d", "The three cardinal principles are time, distance and shielding."),
    6: ("d", "The ICRP principles are justification, optimisation (ALARA) and dose limitation; occupational exposure is a category of exposure, not a principle."),
    7: ("b", "An electromagnetic wave has oscillating electric and magnetic fields at right angles to each other and to the direction of travel."),
    9: ("d", "Gamma rays have the highest frequency and energy, so the shortest wavelength."),
    10: ("a", "Tungsten is used for its high atomic number (74) and very high melting point."),
    12: ("a", "Radiographic density is controlled mainly by mAs: halve the mAs to correct an over-exposed image."),
    13: ("b", "The lateral cervical spine is taken at 180 cm (72 in) SID to reduce magnification from the large object-image distance."),
    15: ("b", "MCU is done in children with recurrent UTI mainly to detect and grade vesico-ureteric reflux."),
    18: ("c", "Permanent magnets keep their magnetism once magnetised."),
    19: ("d", "Other nuclei with an odd number of nucleons (e.g. 31P, 23Na, 13C, 19F) can be imaged; hydrogen is used because it is abundant and gives the strongest signal."),
    20: ("d", "'Long T1 tissues are dark' describes T1 weighting; on T2-weighted images tissues with long T2 (e.g. water) are bright."),
    22: ("b", "Diffusion is directionally dependent (anisotropic, e.g. in white matter); DWI is acquired in several directions for this reason."),
    24: ("a", "Reverberation is an ultrasound artefact; motion, beam hardening and partial volume are CT artefacts."),
    25: ("d", "In MDCT the gantry rotates continuously (slip-ring technology) while the table moves."),
    28: ("a", "Interventional procedures are minimally invasive and usually mean SHORTER hospital stays."),
    29: ("b", "The middle cerebral artery is a branch of the internal carotid but is not part of the circle; the circle comprises the anterior communicating, anterior cerebral, internal carotid, posterior communicating and posterior cerebral arteries."),
    30: ("c", "The superior vena cava returns blood from the upper body to the right atrium."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T)

Q += [
    saq(1, T, """Answer the following on radiographic projections.
a) Write the part position, centring and FFD for a chest X-ray PA view with the air-gap technique. (4 marks)
b) What is Towne's view (projection)? (1 mark)""",
        [("a) Patient erect facing the detector, chin raised, shoulders rotated forward (scapulae out of lung fields), hands on hips/ back of hands, arms forward; MSP perpendicular, no rotation; full inspiration", 1.5), ("a) Centring: horizontal central ray at T7 (about 18-20 cm below vertebra prominens / inferior angle of scapula), collimated to lung fields", 1), ("a) Air gap: patient placed about 10-15 cm away from the detector, no grid; FFD increased (about 300 cm/ 10 ft) to offset magnification; high kVp; scatter falls off across the gap", 1.5), ("b) Towne's: AP axial projection of the skull/ occiput, central ray 30 degrees caudal to OML (37 degrees to IOML) through about 6 cm above the glabella to the foramen magnum; shows occipital bone, foramen magnum, dorsum sellae, petrous ridges", 1)],
        """a) Chest PA with the air-gap technique:
Patient position: erect, facing the image receptor, chin raised and resting so it is out of the lung fields; the median sagittal plane is perpendicular to the receptor with no rotation (sternoclavicular joints equidistant); the backs of the hands are placed on the hips (or arms around the stand) and the shoulders rolled forward to move the scapulae clear of the lung fields; exposure on full arrested inspiration (second breath).
Air gap: instead of using a grid, the patient stands about 10-15 cm away from the image receptor. Scattered radiation leaving the patient at an angle mostly misses the receptor across this gap, so image contrast is improved without a grid. Because the larger object-image distance increases magnification and unsharpness, the FFD is increased to about 300 cm (10 ft) compared with the usual 180 cm; a high kVp technique is used.
Centring: horizontal central ray, perpendicular to the receptor, to the level of T7 (about the inferior angles of the scapulae, roughly 18-20 cm below the vertebra prominens); collimate to include both lung apices, costophrenic angles and lateral rib margins. Apply markers and protect the patient (collimation, lead where appropriate).
b) Towne's view is the AP axial (fronto-occipital) projection of the skull: with the patient supine and the orbito-meatal line perpendicular to the receptor, the central ray is angled 30 degrees caudally (37 degrees to the infra-orbito-meatal line), entering about 6 cm above the glabella and passing through the foramen magnum. It shows the occipital bone, the foramen magnum with the dorsum sellae and posterior clinoids within it, and the petrous ridges symmetrically."""),
    saq(3, T, """Answer the following on medical radiation.
a) What are the sources of medical radiation? (3 marks)
b) Write briefly how you would practise radiation protection for patients. (2 marks)""",
        [("a) Diagnostic radiology: radiography, fluoroscopy, CT, mammography, dental, interventional/ angiography, DEXA (X-ray tubes)", 1.5), ("a) Nuclear medicine (radiopharmaceuticals, gamma camera/ SPECT/ PET) and radiotherapy (linear accelerators, cobalt-60, brachytherapy sources)", 1.5), ("b) Justification of each request; optimisation (ALARA): correct technique, collimation, filtration, high kVp/ low mAs, fast detectors, avoid repeats, gonad/ thyroid shielding where useful, pregnancy check (10-day rule/ LMP), immobilisation, dose records/ DRLs; use non-ionising alternatives (US, MRI)", 2)],
        """a) Sources of medical radiation:
1. Diagnostic radiology - X-ray tubes used for plain radiography, fluoroscopy, mobile radiography, CT, mammography, dental radiography, angiography and interventional radiology, and bone densitometry (DEXA).
2. Nuclear medicine - radioactive substances (radiopharmaceuticals such as technetium-99m, iodine-131, fluorine-18) given to patients for imaging (gamma camera, SPECT, PET) and therapy; the patient becomes a source too.
3. Radiotherapy - linear accelerators, cobalt-60 units, and sealed sources used in brachytherapy.
(Sealed calibration sources and radioactive waste are minor sources in hospitals.)
b) Radiation protection for patients:
- Justification: do the examination only when the referral is clinically justified; consider ultrasound or MRI instead; avoid repeat examinations by checking previous images.
- Optimisation (ALARA): correct patient identification and positioning to avoid repeats; tight collimation; proper filtration; high kVp and low mAs where suitable; fast image receptors and correct exposure charts/ automatic exposure control; low-dose and paediatric CT protocols.
- Shielding of the gonads, thyroid or breasts where it does not hide the area of interest.
- Pregnancy: ask women of reproductive age about pregnancy (10-day rule/ last menstrual period) before abdominal and pelvic examinations.
- Immobilisation for children; record doses and compare with diagnostic reference levels; regular quality control of equipment."""),
    saq(4, T, "What are the advantages and disadvantages of ultrasonography?",
        [("Advantages: no ionising radiation - safe in pregnancy/ children, repeatable; real-time/ dynamic imaging and guidance for procedures; portable/ bedside; cheap, widely available; Doppler for blood flow; good soft tissue/ fluid-solid distinction; no contrast or preparation usually", 3), ("Disadvantages: operator dependent; poor penetration of bone and gas (bowel gas, lungs), limited in obesity; limited field of view; artefacts; poorer for deep structures and overall anatomy; images harder to review later", 2)],
        """Advantages:
1. No ionising radiation - safe in pregnancy and for children, and can be repeated as often as needed.
2. Real-time, dynamic imaging: movement of the heart, fetus and bowel can be seen; it guides biopsies, aspirations and drainage.
3. Portable - can be done at the bedside, in the emergency room, ICU or theatre.
4. Relatively cheap, widely available and quick; usually needs no contrast and little preparation.
5. Doppler shows blood flow and its direction and velocity.
6. Very good at telling cystic from solid lesions and at showing soft tissue organs such as the liver, gallbladder, kidneys, thyroid, uterus and ovaries.
Disadvantages:
1. Highly operator dependent - quality depends on the skill of the person scanning, and static images are hard to review later.
2. Cannot pass through bone or gas, so the brain in adults, lungs, bowel behind gas and bone interiors are poorly seen.
3. Limited penetration in obese patients and for deep structures.
4. Small field of view, so overall anatomy is less clear than on CT or MRI.
5. Prone to artefacts (reverberation, shadowing, mirror image), which can mislead."""),
    saq(5, T, "Write the normal CSF flow pathway of the brain.",
        [("Production: choroid plexus of the lateral ventricles (mainly), also third and fourth ventricles; about 500 ml/day, volume about 150 ml", 1), ("Lateral ventricles -> interventricular foramina (of Monro) -> third ventricle -> cerebral aqueduct (of Sylvius) -> fourth ventricle", 2), ("Fourth ventricle -> median aperture (foramen of Magendie) and two lateral apertures (foramina of Luschka) -> subarachnoid space/ cisterns (cisterna magna), around brain and spinal cord (central canal)", 1), ("Absorption: arachnoid villi/ granulations into the dural venous sinuses (superior sagittal sinus) -> venous blood", 1)],
        """Cerebrospinal fluid is produced mainly by the choroid plexus in the lateral ventricles (also in the third and fourth ventricles) - about 500 ml a day, with about 150 ml present at any time.
Pathway:
Lateral ventricles -> interventricular foramina (foramina of Monro) -> third ventricle -> cerebral aqueduct (aqueduct of Sylvius) -> fourth ventricle -> out through the median aperture (foramen of Magendie) and the two lateral apertures (foramina of Luschka) -> subarachnoid space, via the cisterns (cisterna magna, pontine and other basal cisterns) -> around the brain and spinal cord (a small amount enters the central canal of the cord) -> up over the cerebral convexities -> absorbed through the arachnoid villi and granulations into the dural venous sinuses, mainly the superior sagittal sinus, and so into the venous blood.
A block anywhere along this path (e.g. aqueduct stenosis) causes obstructive hydrocephalus; poor absorption causes communicating hydrocephalus."""),
]

C1 = """Case I
A 55-year-old man, a known case of hypertension, diabetes mellitus and peptic ulcer disease, presented to the emergency department with shortness of breath, generalised abdominal pain with distension, and generalised weakness. His vital signs show a high pulse rate and hypotension. The emergency physician advised urgent bedside ultrasonography, an urgent X-ray of the abdomen, CT abdomen and MRI brain. In this case scenario, answer the following."""
ISSUE = ["Case re-marked to total 50 after repeat parts were dropped; model answers assume a suspected perforated peptic ulcer with shock - a radiographer/ radiologist should check."]
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("""Q1. Answer the following.
(i) What radiological imaging is required for this patient? (8 marks)
(ii) What are the probable findings? (8 marks)""", 16,
       [("(i) Bedside ultrasound/ eFAST first (unstable patient): free fluid, aorta, gallbladder, kidneys, pleura", 2), ("(i) Erect chest X-ray (free gas under diaphragm; lungs for SOB) and abdominal X-ray (supine; left lateral decubitus if cannot stand)", 2.5), ("(i) CT abdomen and pelvis with IV contrast when stable and renal function allows (oral water-soluble contrast if needed) - best to show perforation site, peritonitis, other causes", 2.5), ("(i) MRI brain not first-line for an acute abdomen in shock; CT brain if focal neurology; ECG/ echo for SOB (non-radiological note)", 1), ("(ii) Perforated peptic ulcer: pneumoperitoneum (air under diaphragm, Rigler's sign, football sign), free fluid, thickened duodenum/ antrum, extraluminal gas/ contrast leak", 4), ("(ii) Other possible findings/ differentials: dilated bowel loops/ ileus or obstruction, pancreatitis, mesenteric ischaemia, ruptured AAA, pleural effusion/ basal consolidation", 4)],
       """(i) The likely problem is an acute abdomen with shock in a patient with peptic ulcer disease - most probably a perforated peptic ulcer with peritonitis (other causes such as acute pancreatitis, mesenteric ischaemia or a leaking aortic aneurysm must be excluded). Imaging in order:
1. Bedside ultrasound (eFAST) - quick, no transfer of an unstable patient: free fluid, aorta, gallbladder, pancreas, kidneys, pleural effusion.
2. Erect chest X-ray - the best plain film for free intraperitoneal gas under the diaphragm; also shows the lungs (cause of breathlessness, aspiration, effusion).
3. Abdominal X-ray - supine; if the patient cannot sit or stand, a left lateral decubitus view with a horizontal beam to show free gas.
4. CT abdomen and pelvis with IV contrast (after resuscitation, checking renal function and metformin use; water-soluble oral contrast if needed) - the most accurate test for perforation, its site and complications, and for other causes.
5. MRI brain is not a first-line test in an acute abdomen with hypotension; generalised weakness is more likely due to shock, sepsis or hypo-/hyperglycaemia. If there are focal neurological signs, a CT brain is quicker and safer; MRI can follow when the patient is stable.
(ii) Probable findings:
- Pneumoperitoneum: crescent of air under the right hemidiaphragm on the erect chest X-ray; on supine films Rigler's (double wall) sign, falciform ligament sign or the 'football' sign; on CT, free gas anterior to the liver and around the stomach/ duodenum.
- Free fluid in the peritoneal cavity (Morison's pouch, paracolic gutters, pelvis), possibly with fat stranding and peritoneal enhancement (peritonitis).
- At the ulcer site: thickened gastric antrum or duodenal wall, a focal wall defect, extraluminal gas bubbles or leak of oral contrast.
- Paralytic ileus: dilated small and large bowel loops with air-fluid levels.
- Chest: basal atelectasis or pleural effusion.
- Findings of alternative diagnoses if present: swollen pancreas with peripancreatic fluid; bowel wall thickening and poor enhancement in ischaemia; aortic aneurysm with retroperitoneal haematoma."""),
    it("Q2. What are the probable ultrasound findings of the abdomen in this case? Describe what you would look for and the significance of each finding.", 14,
       [("Free fluid: anechoic/ echogenic (complex, debris) fluid in Morison's pouch, splenorenal recess, paracolic gutters, pelvis - peritonitis/ blood", 3), ("Free intraperitoneal gas: bright echogenic line with reverberation/ dirty shadowing anterior to the liver, enhanced peritoneal stripe sign, obscures liver - suggests perforation", 3), ("Bowel: dilated fluid-filled loops, reduced/ absent peristalsis (ileus); thickened gastric antrum/ duodenal wall; collections/ abscess", 3), ("Exclude other causes: aorta (AAA/ rupture), gallbladder (cholecystitis, stones), pancreas (pancreatitis), kidneys/ obstruction, IVC (collapsed = hypovolaemia)", 3), ("Chest/ others: pleural effusion, limitations (gas, pain, obesity) and need for CT", 2)],
       """Bedside ultrasound in this patient would look for:
1. Free fluid - anechoic or, with infection or food debris, echogenic fluid with septations in Morison's pouch, the splenorenal recess, the paracolic gutters and the pelvis (pouch of Douglas/ rectovesical pouch). It indicates peritonitis from a perforation (or blood if there is bleeding).
2. Free intraperitoneal gas - a bright echogenic line with reverberation ('dirty' shadowing) between the anterior abdominal wall and the liver that moves with patient position, an enhanced peritoneal stripe, and a liver that cannot be seen clearly from the front. This strongly suggests a hollow viscus perforation.
3. Bowel changes - dilated, fluid-filled small bowel loops with reduced or absent peristalsis (paralytic ileus); thickening of the gastric antrum or duodenal wall near the ulcer; localised collections or abscess near the stomach/ duodenum or under the diaphragm.
4. Other causes of an acute abdomen with shock - the abdominal aorta (aneurysm, rupture with retroperitoneal haematoma); gallbladder (stones, wall thickening, pericholecystic fluid); pancreas (enlargement, peripancreatic fluid in pancreatitis); kidneys (hydronephrosis).
5. Volume status - a small, collapsing IVC suggests hypovolaemia.
6. Chest - pleural effusion or lung consolidation at the bases (may explain breathlessness).
Limits: gas, pain, distension and obesity limit the scan, and ultrasound cannot reliably show the site of perforation, so CT is needed once the patient is stable."""),
    it("""Q3. Answer the following on the X-ray examination.
(i) Explain how you would perform the urgent abdominal X-ray in this case. (10 marks)
(ii) What are the disadvantages of portable (mobile) X-ray? (10 marks)""", 20,
       [("(i) Preparation: check request and identity, explain, remove metal; pregnancy not relevant (male); monitor unstable patient, staff help, infection control; keep patient in position for 5-10 min before horizontal beam view so free gas rises", 2.5), ("(i) Erect chest X-ray PA/ AP (best for free gas) and supine AP abdomen: patient supine, MSP centred, receptor from diaphragm to symphysis pubis, central ray to iliac crests (L3-L4), exposure on expiration", 3), ("(i) If patient cannot sit/ stand: left lateral decubitus (right side up) with horizontal beam centred to include right flank/ liver edge; or erect AP abdomen including diaphragm", 2.5), ("(i) Exposure factors (about 70-80 kVp, grid), collimation, markers incl. erect/ decubitus marker, radiation protection of staff and others, image check", 2), ("(ii) Image quality: lower output generators, limited kV/ mAs, no/ misaligned grid, poor positioning, difficult SID and alignment (horizontal beam), more scatter/ grid cut-off, artefacts from lines and bed", 4), ("(ii) Radiation safety: scatter to staff, other patients and visitors in the ward; need for 2 m distance/ aprons", 2.5), ("(ii) Practical: limited views, heavy machine/ space, battery and power, infection control, patient discomfort, more repeats, cost/ maintenance", 3.5)],
       """(i) Performing the urgent abdominal X-ray:
Preparation: check the request and the patient's identity; explain the procedure; remove metal objects and clothing over the area; since the patient is unstable (tachycardia, hypotension), keep monitoring and resuscitation in place, work with the nursing staff, and do the examination at the bedside or with a doctor accompanying the patient; follow infection control.
Views:
1. Erect chest X-ray (PA if he can stand, otherwise AP sitting) - the most sensitive plain film for free gas under the diaphragm. Keep the patient upright for 5-10 minutes before the exposure so that free gas rises.
2. Supine AP abdomen - patient supine, median sagittal plane centred to the midline of the table/ receptor, no rotation; receptor to include from the diaphragm to the symphysis pubis; central ray vertical to the level of the iliac crests (L3-L4); exposure on arrested expiration; about 70-80 kVp with a grid.
3. If he cannot sit or stand: left lateral decubitus abdomen - lying on the left side for 5-10 minutes, right side up, horizontal beam, centred so that the right flank and the edge of the liver (where free gas collects) are included; or an erect AP abdomen including the diaphragm.
Use correct markers (including 'erect' or 'decubitus' and the side), collimate, protect staff and other people (aprons, 2 m distance), check the image quality before the patient leaves and report urgently to the radiologist/ physician.
(ii) Disadvantages of portable X-ray:
Image quality - lower-output generators limit kVp and mAs, so long exposure times and motion blur; grids are hard to align, causing grid cut-off, or are not used, so more scatter; difficult positioning and alignment of the beam and receptor in bed (rotation, angulation, incorrect SID); artefacts from the bed, monitoring leads, tubes and clothing; horizontal beam views are difficult. Overall diagnostic quality is lower than in the department, with more repeats.
Radiation safety - scatter is produced in an open ward, exposing staff, other patients and visitors who cannot be fully shielded; staff must wear aprons and keep 2 m away.
Practical - the machines are heavy and hard to move in small rooms and lifts; battery charge and power supply problems; limited range of views and projections; infection control risk when the machine moves between wards; discomfort and risk for the patient when lifting onto the receptor; higher maintenance cost."""),
], issues=ISSUE)

PATTERN = STANDARD
