"""ME Technical Paper III (Subject Specialisation Paper), Radiology: NEW questions, batch 1.
Written by Claude (not from a real paper): 64 MCQs spread over the least-covered radiology topics (digital radiography and
exposure index, mammography, fluoroscopy, CT dose and artefacts, MRI safety and sequences, ultrasound artefacts and Doppler,
nuclear medicine/PET/DEXA, contrast safety, chest and abdominal film signs, positioning). Every item is marked new, flagged for
editors, and records no past-paper appearance (SOURCE year is None). No doses are given except those with a recorded source
(ICRP 118 lens limit, IEC 62494-1 deviation index, ACR group II gadolinium). Sources came from search summaries only (pages not
opened). Everything is in Claude's own words. Answer keys: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, new_mcq = _c["RUBRIC"], _c["STANDARD"], _c["new_mcq"]

BATCH = "ME Paper III (Technical, Radiology): new questions, batch 1"
GROUP_TAG = "radnew1"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "radiology"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Radiology"
T = TOPIC

S_ICRP = "Source: IAEA/ICRP summary of ICRP Publication 118 (lens of the eye limit 20 mSv per year averaged over 5 years, no year above 50 mSv) https://www.iaea.org/sites/default/files/22/06/lensoftheeyeorp.pdf"
S_EI = "Source: IEC 62494-1 exposure index (EI, deviation index DI = 10 log10(EI/EI_T)); PubMed 23169727 'New exposure indicators for digital radiography simplified for radiologists and technologists' https://pubmed.ncbi.nlm.nih.gov/23169727/"
S_GAD = "Source: ACR Manual on Contrast Media (group II gadolinium agents, NSF) https://acr.org/-/media/ACR/Files/Clinical-Resources/Contrast_Media.pdf"
_M = [
 # --- digital radiography / image quality
 ("In a digital radiography system, the exposure index deviation index (DI) is 0. This means the:", ["Detector exposure equals the target exposure set for that examination", "Image contains no noise", "Patient received no dose", "Detector has not been calibrated"], "a",
  "DI = 10 log10(EI / EI target); DI = 0 when EI equals the target value, i.e. the exposure was as intended.", [S_EI]),
 ("A positive deviation index of +3 on a digital radiograph generally indicates that the detector exposure was:", ["Higher than the target (over-exposure)", "Lower than the target (under-exposure)", "Exactly equal to the target", "Measured with no grid"], "a",
  "A positive DI means EI is above the target, so the detector received more exposure than intended; images look fine but dose is wasted (dose creep).", [S_EI]),
 ("Under-exposure of a digital detector mainly produces an image with increased:", ["Quantum mottle (noise)", "Magnification", "Spatial blurring from focal spot", "Foreshortening"], "a",
  "Too few photons reach the detector, so statistical (quantum) noise rises even though post-processing keeps the brightness acceptable.", []),
 ("Which detector type converts X-ray photons directly into electrical charge without a light stage?", ["Amorphous selenium flat-panel detector", "Caesium iodide with photodiode array", "Photostimulable phosphor plate", "Gadolinium oxysulphide screen with film"], "a",
  "Amorphous selenium is a photoconductor: absorbed X-rays free electron-hole pairs directly, which gives sharp images (direct conversion).", []),
 ("In computed radiography, the latent image on the imaging plate is released by:", ["Scanning with a red laser beam", "Heating the plate", "Developing in chemical solution", "Exposing it to a magnetic field"], "a",
  "Laser light stimulates the trapped electrons to emit blue-violet light (photostimulated luminescence), which is collected and digitised.", []),
 ("The modulation transfer function (MTF) of an imaging system describes its:", ["Spatial resolution at different spatial frequencies", "Patient entrance dose", "Contrast-to-noise ratio only", "Heat capacity of the anode"], "a",
  "MTF shows how well contrast is transferred from object to image as a function of spatial frequency; it is the standard resolution measure.", []),
 ("Aliasing in a digitised image occurs when:", ["The sampling rate is too low for the detail present", "The kVp is too high", "The grid ratio is too low", "The focal spot is too large"], "a",
  "If sampling is below twice the highest spatial frequency (Nyquist limit), fine detail is recorded as false coarse patterns.", []),
 ("Increasing the pixel size of a digital detector, with everything else unchanged, will generally:", ["Reduce the limiting spatial resolution", "Improve the limiting spatial resolution", "Increase the kVp needed", "Reduce the field of view"], "a",
  "Larger pixels cannot record fine detail, so the highest resolvable spatial frequency falls.", []),
 ("A 'window level' adjustment on a digital image changes the:", ["Centre grey level of the displayed range (brightness)", "Range of grey levels shown (contrast)", "Exposure given to the patient", "Pixel size"], "a",
  "Window level sets the middle value of the displayed range (brightness); window width sets how wide a range is spread over black to white (contrast).", []),
 ("Which grid error causes grid cut-off across the whole image when the tube is angled across the lead strips of a linear grid?", ["Off-level (tilted) grid or tube angled across the strips", "Using too long an exposure time", "Using too small a field", "Using a lower kVp"], "a",
  "Tilting the tube across the lead strips makes them absorb the primary beam, giving a loss of density across the image; angle only along the strips.", []),
 # --- mammography / fluoroscopy
 ("Which target and filter combination is typical for conventional screen-film mammography?", ["Molybdenum target with molybdenum filter", "Tungsten target with 3 mm copper filter", "Copper target with aluminium filter", "Lead target with tin filter"], "a",
  "Molybdenum characteristic radiation (about 17-20 keV) suits breast imaging; the Mo filter removes unwanted energies, giving good soft-tissue contrast.", []),
 ("Compression is used in mammography mainly because it:", ["Reduces tissue thickness, scatter and dose and separates overlapping tissue", "Increases the kVp needed", "Increases the radiation dose", "Makes the breast radiolucent"], "a",
  "A thinner, even breast needs less exposure, gives less scatter, better contrast and detail, and less motion blur.", []),
 ("The standard two views taken in screening mammography are:", ["Craniocaudal and mediolateral oblique", "Anteroposterior and lateral", "Axial and coronal", "Tangential and Waters"], "a",
  "CC and MLO views of each breast are the routine projections; the MLO includes the most breast tissue including the axillary tail.", []),
 ("In fluoroscopy, automatic brightness control (ABC) works by adjusting:", ["kVp and/or mA to keep the image brightness constant", "The collimator blades only", "The patient's position", "The monitor size"], "a",
  "When thicker tissue enters the field the system raises kV and/or mA to maintain the input signal to the detector, which also raises patient dose.", []),
 ("Last image hold in fluoroscopy is useful because it:", ["Lets the image be reviewed without further radiation", "Increases the resolution", "Reduces scatter", "Replaces the need for collimation"], "a",
  "The last frame stays on the monitor after the exposure stops, so findings can be studied without keeping the beam on, reducing dose.", []),
 ("Which statement about the fluoroscopic geometry is correct for reducing patient skin dose?", ["Keep the image receptor close to the patient and the tube far from the skin", "Place the tube as close to the skin as possible", "Keep a large gap between patient and image receptor", "Use the magnification mode all the time"], "a",
  "Skin dose follows the inverse square law: a longer source-to-skin distance lowers entrance dose; a small patient-to-receptor gap reduces magnification and scatter.", []),
 ("The cumulative air kerma at the interventional reference point is displayed on fluoroscopy units mainly to:", ["Help estimate the risk of skin injury", "Show the heat stored in the tube", "Measure grid ratio", "Check film speed"], "a",
  "Reference-point air kerma is the best readily available indicator of peak skin dose, used to follow up patients after long procedures.", []),
 # --- radiation protection / dose
 ("According to ICRP Publication 118, the occupational dose limit for the lens of the eye was lowered to:", ["20 mSv per year, averaged over 5 years, with no year above 50 mSv", "150 mSv per year", "500 mSv per year", "1 mSv per year"], "a",
  "ICRP 118 (2011) cut the lens limit from 150 to 20 mSv per year averaged over five years because cataract thresholds were found to be lower than believed.", [S_ICRP]),
 ("Lead glasses are most useful for staff who:", ["Work close to the patient during fluoroscopy-guided interventions", "Only operate the console behind the screen", "Work in the darkroom", "Perform only ultrasound"], "a",
  "Interventional staff stand near the scatter source (the patient), so the eye lens receives a notable dose; leaded eyewear or ceiling shields reduce it.", [S_ICRP]),
 ("The personal dosimeter of a worker wearing a lead apron is usually worn:", ["At the collar outside the apron (plus one under it if two are used)", "On the ankle", "Inside a locker", "On the hand only"], "a",
  "A badge outside the apron at collar level represents the unshielded head and neck; a second one under the apron estimates body effective dose.", []),
 ("Which quantity takes account of the different sensitivity of organs and tissues to radiation?", ["Effective dose", "Exposure (C/kg)", "Absorbed dose only", "Air kerma"], "a",
  "Effective dose sums equivalent doses to organs multiplied by tissue weighting factors, allowing comparison of risk from different examinations.", []),
 ("The unit of effective dose is the:", ["sievert", "gray", "becquerel", "coulomb per kilogram"], "a",
  "Effective and equivalent dose are in sieverts (1 Sv = 1 J/kg weighted for radiation and tissue type).", []),
 ("Diagnostic reference levels (DRLs) are:", ["Investigation levels for typical patient doses, not limits for individual patients", "Legal dose limits for individual patients", "Dose limits for staff", "Values for dose constraints in the public"], "a",
  "DRLs help a facility see whether its typical doses are unusually high for a given examination; they are tools for optimisation, not limits.", []),
 ("Time, distance and shielding are the three basic methods of:", ["Reducing occupational exposure", "Increasing image contrast", "Calibrating a CT scanner", "Controlling film fog"], "a",
  "Staying less time, further away and behind shielding reduces dose to workers.", []),
 ("Which is the best approach to pregnancy screening before a radiographic examination of the abdomen in a woman of child-bearing age?", ["Ask about possible pregnancy before the exposure and refer if unsure", "Skip the question to save time", "Always use a higher kVp", "Ask only if she looks pregnant"], "a",
  "Enquiry about last menstrual period and possible pregnancy is part of justification; unsure cases are referred to the radiologist before exposure.", []),
 ("The most effective protection of a fetus when a pregnant patient must have a chest X-ray is:", ["Good collimation and justification, with the exposure kept to the chest", "A lead apron over the head", "Doubling the mAs", "Using the grid with no collimation"], "a",
  "A collimated chest beam is far from the uterus; the fetal dose is very small, so the key is that the examination is justified and well collimated.", []),
 ("Lead equivalence of protective aprons is stated in:", ["mm of lead", "kg of lead", "keV of lead", "cm of aluminium"], "a",
  "Aprons are labelled with their attenuation expressed as thickness of lead giving the same attenuation (for example 0.25 or 0.5 mm Pb).", []),
 # --- CT dose & technique
 ("The CT dose index volume (CTDIvol) is calculated from the weighted CTDI and the:", ["Pitch", "Matrix size", "Window width", "Slice thickness only"], "a",
  "CTDIvol = CTDIw / pitch (for helical scanning), so doubling pitch halves CTDIvol at the same mAs.", []),
 ("The dose-length product (DLP) in CT equals CTDIvol multiplied by the:", ["Scan length", "Pitch", "Field of view", "Tube voltage"], "a",
  "DLP = CTDIvol x scanned length (mGy.cm); it reflects the total radiation output for the scan.", []),
 ("Automatic tube current modulation in CT:", ["Adjusts mA to patient size and attenuation along the scan", "Raises mA for all patients equally", "Lowers kVp only", "Is used only in MRI"], "a",
  "It increases mA through thicker or denser body regions and reduces it through thinner ones, keeping noise constant while saving dose.", []),
 ("In CT, the Hounsfield unit value of air is approximately:", ["-1000", "0", "+1000", "-100"], "a",
  "CT numbers are scaled so that water is 0 HU and air about -1000 HU.", []),
 ("Which tissue would show the highest CT number?", ["Cortical bone", "Fat", "Water", "Lung"], "a",
  "Cortical bone attenuates the most of these and measures roughly +1000 HU or more; fat is negative; water 0; lung strongly negative.", []),
 ("Beam hardening artefact in CT is seen as:", ["Cupping and dark streaks between dense structures", "Ring artefact centred on the isocentre", "Zebra stripes", "Ghost images in phase direction"], "a",
  "Low-energy photons are absorbed preferentially, so the beam becomes harder; the centre appears darker (cupping) and streaks appear near bone.", []),
 ("Streak artefacts from metal implants in CT can be reduced by:", ["Using metal artefact reduction algorithms or a higher kVp", "Lowering the kVp", "Narrowing the window width", "Using a thicker slice and lower mA only"], "a",
  "Dedicated metal artefact reduction software and higher tube voltage lessen photon starvation and beam hardening around metal.", []),
 ("A CT pitch of 1.5 means that, in one rotation, the table moves:", ["1.5 times the total beam collimation", "Half the beam collimation", "Exactly the slice thickness", "1.5 mm"], "a",
  "Pitch is table travel per rotation divided by total beam collimation; above 1 means gaps in sampling but a faster scan and lower dose.", []),
 ("The non-contrast CT of the head is the first test of choice in a patient with sudden severe headache and suspected subarachnoid haemorrhage because it:", ["Shows acute blood as hyperdense material quickly", "Shows acute blood as dark", "Needs lengthy preparation", "Cannot detect blood"], "a",
  "Fresh blood is hyperdense on CT and the scan takes seconds, so it is the standard emergency first test.", []),
 ("In a CT pulmonary angiogram, the bolus-tracking technique is used to:", ["Start scanning when contrast reaches a set enhancement in the target vessel", "Reduce kVp", "Replace the need for contrast", "Increase the slice thickness"], "a",
  "A region of interest in a vessel is monitored and scanning begins automatically when the HU threshold is reached, giving a well-timed arterial phase.", []),
]
_M += [
 # --- MRI
 ("On a T2-weighted MRI image, simple fluid such as CSF appears:", ["Bright (high signal)", "Dark (low signal)", "Isointense to bone", "Signal void always"], "a",
  "Free water has a long T2, so it stays bright on T2-weighted images; it is dark on T1-weighted images.", []),
 ("Which MRI sequence shows acute cerebral infarction earliest, within minutes of onset?", ["Diffusion-weighted imaging", "T1-weighted spin echo", "Proton density", "Time-of-flight angiography"], "a",
  "Restricted water diffusion in cytotoxic oedema gives bright signal on DWI within minutes, long before CT or T2 changes.", []),
 ("The 'projectile effect' in MRI refers to:", ["Ferromagnetic objects being pulled rapidly towards the magnet", "Heating of the patient's skin", "Noise from the gradients", "Image ghosting"], "a",
  "The static field attracts ferromagnetic items such as oxygen cylinders or scissors, making screening of objects essential.", []),
 ("A quench in a superconducting MRI magnet is:", ["Rapid loss of superconductivity with boil-off of helium", "A planned shut-down of the gradients", "A software restart", "A change of RF coil"], "a",
  "In a quench the coil warms, resistance appears and the stored energy boils off liquid helium; helium venting must be safe.", []),
 ("The Larmor frequency of hydrogen is proportional to the:", ["Strength of the main magnetic field", "Patient's weight", "Slice thickness", "TR"], "a",
  "f = gamma x B0; for hydrogen gamma is about 42.58 MHz per tesla, so frequency rises linearly with field strength.", []),
 ("Chemical shift artefact in MRI occurs at interfaces between:", ["Fat and water containing tissues", "Air and lung only", "Bone and muscle only", "CSF and brain only"], "a",
  "Fat and water protons resonate at slightly different frequencies and are misregistered along the frequency-encoding direction.", []),
 ("Gradient echo sequences are especially sensitive to:", ["Susceptibility effects such as haemorrhage and metal", "Fat suppression only", "CT numbers", "Flow of X-ray photons"], "a",
  "Without a 180 degree refocusing pulse, local field inhomogeneity causes signal loss, which makes blood products and metal conspicuous (blooming).", []),
 ("Group II gadolinium-based contrast agents are considered to have:", ["Very low risk of nephrogenic systemic fibrosis", "The highest risk of NSF", "No relation with kidney function", "No use in MRI"], "a",
  "ACR classes group II agents as those with few if any unconfounded NSF cases, so they are preferred in patients with severely reduced kidney function.", [S_GAD]),
 ("Nephrogenic systemic fibrosis is mainly associated with the use of gadolinium agents in patients who have:", ["Severe renal impairment", "Iron deficiency", "Asthma", "Diabetes insipidus"], "a",
  "NSF almost only occurs in patients with eGFR below about 30 mL/min or on dialysis after less stable (linear) gadolinium agents.", [S_GAD]),
 ("In MR angiography without contrast (time-of-flight), the vessel signal is bright mainly because of:", ["Inflow of fresh unsaturated blood into the slice", "Gadolinium", "Fat suppression", "Increased TE"], "a",
  "Stationary tissue is saturated by repeated pulses, while fresh inflowing blood gives high signal.", []),
 # --- Ultrasound
 ("The Doppler shift depends on the angle between beam and flow; the best angle for velocity measurement is:", ["As close to 0 degrees as practical (below 60 degrees)", "Exactly 90 degrees", "Exactly 180 degrees to the vessel wall", "Any angle gives the same result"], "a",
  "Doppler shift is proportional to cos(theta); at 90 degrees it is zero, and errors grow quickly above 60 degrees.", []),
 ("Posterior acoustic enhancement is seen behind:", ["A fluid-filled structure such as a simple cyst", "A gallstone", "Bowel gas", "A calcified plaque"], "a",
  "Fluid attenuates less than the surrounding tissue, so echoes behind it appear brighter; stones and gas produce shadows instead.", []),
 ("Reverberation artefact in ultrasound appears as:", ["Multiple equally spaced parallel echoes deep to a strong reflector", "A single bright line at the skin", "A dark shadow only", "Colour aliasing"], "a",
  "Sound bounces repeatedly between the transducer and a strongly reflecting surface and is displayed as repeated lines deeper in the image.", []),
 ("The axial resolution of an ultrasound system is mainly improved by using:", ["A shorter pulse length (higher frequency, more damping)", "A lower frequency transducer", "A longer pulse", "A wider beam"], "a",
  "Axial resolution is half the spatial pulse length; short pulses from higher frequency and heavy damping give better resolution.", []),
 ("In ultrasound, the mechanical index (MI) is mainly related to the risk of:", ["Cavitation", "Ionisation", "Radioactive decay", "Chromatic aberration"], "a",
  "MI is a measure of the likelihood of non-thermal (cavitation) effects; thermal index relates to heating.", []),
 ("The best transducer for scanning the superficial thyroid gland is a:", ["High-frequency linear array", "Low-frequency phased array", "Low-frequency curvilinear array", "Continuous-wave pencil probe"], "a",
  "Superficial structures need high frequency for resolution, and penetration is not an issue; a linear array gives a wide rectangular field.", []),
 ("The Doppler technique that uses red and blue colours to show direction of flow superimposed on a grey-scale image is:", ["Colour flow Doppler", "A-mode", "M-mode", "Continuous-wave Doppler"], "a",
  "Colour Doppler maps the mean velocity and direction of flow relative to the transducer onto the B-mode picture.", []),
 # --- Nuclear medicine / PET / DEXA
 ("The radionuclide most commonly used for diagnostic gamma imaging is:", ["Technetium-99m", "Cobalt-60", "Iodine-131 only", "Radium-226"], "a",
  "Tc-99m emits a 140 keV gamma ray with a 6-hour half-life, ideal for gamma cameras, and is available from a generator.", []),
 ("A Mo-99/Tc-99m generator provides technetium by:", ["Elution with saline", "Heating", "Neutron bombardment in the room", "Filtration of blood"], "a",
  "Tc-99m (daughter) decays from Mo-99 held on an alumina column and is washed off (eluted) with sterile saline.", []),
 ("Positron emission tomography detects:", ["Two 511 keV annihilation photons in coincidence", "A single 140 keV photon", "Beta particles directly", "Alpha particles"], "a",
  "A positron annihilates with an electron to produce two 511 keV photons at 180 degrees, detected in coincidence.", []),
 ("The most common radiopharmaceutical in oncologic PET imaging is:", ["18F-fluorodeoxyglucose (FDG)", "99mTc-MDP", "131I", "67Ga-citrate only"], "a",
  "FDG is a glucose analogue taken up by cells with high glucose metabolism, such as many tumours.", []),
 ("Dual-energy X-ray absorptiometry (DEXA) is mainly used to measure:", ["Bone mineral density", "Lung perfusion", "Cardiac output", "Renal function"], "a",
  "DEXA uses two X-ray energies to separate bone from soft tissue and calculate bone density, for diagnosing osteoporosis.", []),
 ("In bone mineral density reporting, the T-score compares the patient with:", ["A healthy young adult reference population", "Others of the same age and sex", "The patient's earlier scan only", "A phantom of water"], "a",
  "The T-score is the number of standard deviations from the young adult mean; the Z-score compares with age-matched people.", []),
 ("Technetium-99m MDP is used in nuclear medicine to image the:", ["Skeleton", "Thyroid only", "Lung ventilation", "Bile ducts"], "a",
  "The phosphonate MDP localises in areas of bone turnover and is the standard bone scan agent.", []),
 # --- contrast / emergencies
 ("The first step when a patient develops a severe anaphylactic reaction to intravenous contrast is to:", ["Stop the injection, call for help and manage airway and breathing with intramuscular adrenaline per protocol", "Continue the scan quickly", "Give oral fluids", "Sit the patient up and wait"], "a",
  "Severe reactions need immediate stop of contrast, call for the emergency team, airway support and adrenaline according to the local protocol.", []),
 ("Contrast-induced nephropathy risk is increased by pre-existing:", ["Renal impairment and dehydration", "Short stature", "Anaemia only", "Left-handedness"], "a",
  "Reduced renal function and volume depletion are the main risk factors; hydration is the main preventive step.", []),
 ("Extravasation of contrast during a power injection should be recognised by:", ["Pain, swelling or tightness at the injection site", "A lower heart rate", "Cough", "Blurred vision only"], "a",
  "Local pain, swelling or redness suggests contrast leaking into soft tissue; stop injection, elevate the limb and report.", []),
 ("Barium sulphate must NOT be used in a patient with suspected:", ["Perforation of the gastrointestinal tract", "Dysphagia", "Hiatus hernia", "Gastro-oesophageal reflux"], "a",
  "Barium leaking into the peritoneum or mediastinum causes severe inflammation; a water-soluble iodinated agent is used instead.", []),
 ("Iodinated contrast media acts by:", ["Absorbing X-rays strongly because of the high atomic number of iodine", "Emitting light", "Reflecting sound", "Changing the magnetic field"], "a",
  "Iodine (Z = 53) has a K-edge near the energies used in diagnostic radiology, so it attenuates the beam more than soft tissue.", []),
 # --- positioning & anatomy
 ("In a PA chest radiograph, the scapulae are rotated out of the lung fields by:", ["Placing the backs of the hands on the hips and rolling the shoulders forward", "Raising the arms above the head", "Turning the head to the side", "Leaning backwards"], "a",
  "Rolling the shoulders forward with hands on hips moves the scapulae laterally away from the lungs.", []),
 ("A PA chest radiograph is normally taken at full inspiration; adequate inspiration is shown when:", ["About 5-6 anterior ribs (or 9-10 posterior ribs) are seen above the diaphragm", "Only 3 ribs are seen", "The diaphragm is at the level of the clavicles", "The heart is not visible"], "a",
  "Counting ribs above the right hemidiaphragm is the standard check of inspiration adequacy.", []),
 ("In the standard lateral view of the chest, the arms are raised so that:", ["They do not project over the lungs and mediastinum", "The heart is magnified", "The patient is more comfortable only", "Scatter is increased"], "a",
  "Arms above the head keep the soft tissue of the arms and humeri off the chest.", []),
 ("Which projection best shows a small pneumothorax in a patient who can stand?", ["Erect PA chest in expiration (or full inspiration with careful review)", "Supine AP abdomen", "Lateral skull", "Water's view"], "a",
  "In an erect view air rises to the apex; an expiratory view makes the pneumothorax relatively more visible.", []),
 ("The Waters (occipitomental) view is used mainly to show the:", ["Maxillary sinuses", "Cervical spine", "Hip joint", "Elbow joint"], "a",
  "The Waters view tilts the head so the petrous ridges project below the maxillary sinuses, which are shown clearly.", []),
 ("A fracture of the distal radius with dorsal displacement of the distal fragment is called:", ["Colles' fracture", "Smith's fracture", "Monteggia fracture", "Jones fracture"], "a",
  "Colles' fracture = dorsal angulation (dinner-fork deformity); Smith's = volar displacement.", []),
 ("Free intraperitoneal air from a perforated viscus is best demonstrated on:", ["An erect chest radiograph under the diaphragm", "A supine skull film", "An AP knee", "A lateral foot"], "a",
  "Air rises under the diaphragm in the erect position; at least 5-10 minutes upright improves sensitivity.", []),
 ("The 'double bubble' sign on a neonatal abdominal radiograph suggests:", ["Duodenal atresia", "Pyloric stenosis", "Hirschsprung disease", "Meckel's diverticulum"], "a",
  "Gas in the stomach and the proximal duodenum with little distal gas is the classic sign of duodenal obstruction.", []),
 ("On a chest radiograph, the 'silhouette sign' means:", ["Loss of the border of a structure where an adjacent opacity touches it", "A sharp cardiac border", "A ring opacity", "A cavity with an air-fluid level"], "a",
  "Two structures of the same density touching each other lose their separate outlines, which helps to localise lesions (such as right middle lobe pneumonia blurring the right heart border).", []),
 ("Kerley B lines on chest radiographs are a sign of:", ["Interstitial pulmonary oedema", "Pneumothorax", "Rib fracture", "Emphysema"], "a",
  "Short horizontal lines at the lung periphery represent thickened interlobular septa, as in raised left atrial pressure.", []),
 ("An air bronchogram on a chest radiograph indicates:", ["Air-filled bronchi within consolidated airless lung", "Collapsed bronchi", "Pleural effusion", "Pneumothorax"], "a",
  "Consolidation fills the alveoli but the bronchi stay air-filled, so they become visible as dark branching tubes.", []),
 ("The cardiothoracic ratio on an adult PA chest radiograph is considered raised when the heart is more than about:", ["50% of the internal thoracic width", "30%", "40%", "20%"], "a",
  "A ratio above 0.5 on a good PA film suggests cardiomegaly; it is unreliable on AP films.", []),
 ("Which imaging test is the most suitable first-line examination for suspected acute cholecystitis?", ["Ultrasound of the right upper quadrant", "Plain skull radiograph", "MR spectroscopy", "Barium swallow"], "a",
  "Ultrasound is quick, has no radiation and shows gallstones, wall thickening and the sonographic Murphy sign.", []),
]

DROP = ("Time, distance", "Lead equivalence", "Iodinated contrast media acts", "Barium sulphate must", "The unit of effective dose", "Gradient echo sequences", "Technetium-99m MDP", "The most effective protection of a fetus", "The Doppler technique that uses red", "The non-contrast CT of the head", "In bone mineral density", "Under-exposure of a digital", "The Waters", "Posterior acoustic", "Contrast-induced nephropathy")
_M = [m for m in _M if not m[0].startswith(DROP)]
assert len(_M) == 64, len(_M)

def _rot(i, o):
    k = (i * 3 + i // 4) % 4
    ok = o[0]; rest = o[1:]
    return rest[:k] + [ok] + rest[k:], "abcd"[k]

Q = []
for i, (s, o, l, e, iss) in enumerate(_M):
    o2, l2 = _rot(i, list(o))
    Q.append(new_mcq(i + 1, T, s, o2, l2, e, issues=iss))
PATTERN = STANDARD
