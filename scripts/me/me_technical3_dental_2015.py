"""ME Technical Paper III (Subject Specialisation Paper), Dental Surgery, BCSE 2015 - real paper (PDF sent by the founder;
exam held 11 October 2015; headed "Dentistry").
Standard pattern (30 MCQ, 4 short answers x 5, Case 1 or Case 2 x 50), the same as the 2025 Dental Surgery paper (the
latest), so it is ADDED to the paper's pattern.
Repeats (already live, recorded as 2015 appearances, not loaded and not padded): MCQ 13 (DMFT acronym = live 2019 MCQ "If
AIDS stands for ... then, DMFT stands for"); MCQ 12 (hydrodynamic theory of dentinal sensitivity = live 2018/2022 MCQ, same
wording); Part II 2 (define pericoronitis, causes, management = live 2020 short answer 1
"What do you understand by the term Pericoronitis? ... how do you manage it?"). So Part I loads 28 MCQs and Part II 3 short
answers. Kept although the topic is live: Case 1 (facial palsy case; the live Bell's palsy item is a 2019 MCQ, a different
question).
Replaced by new MCQs (marked new): 2 (Class V amalgam vs composite preparation - bevel and retentive grooves both differ),
5 (tungsten carbide burs - "high speed before touching" and "run before entering the mouth" both defensible), 10 (15%
blood loss - "no treatment" and crystalloid/colloid replacement both taught), 17 (apoptosis on light microscopy - nuclear
compaction and cytoplasmic eosinophilia are both textbook features), 20 (plane of general anaesthesia for surgery - plane
II and plane III both given in books), 24 (antibiotic prophylaxis for mitral valve prolapse with regurgitation - out of
date: the American Heart Association no longer advises prophylaxis for MVP; source: AHA scientific statement "Prevention of
Viridans Group Streptococcal Infective Endocarditis" 2021, https://www.ahajournals.org/doi/10.1161/CIR.0000000000000969).
Fixed from the PDF (the parse lost many options): MCQs 10, 14, 15, 16, 17, 18, 21, 22, 24 options retyped; "edema" spelled
oedema.
Re-layout: Part II marks kept as printed (1: ½ + 1½ + 1½ + 1½; 3: 1 + 4; 4: 3 + 2). Both cases already total 50 but have
12 and 10 small lettered questions; they are grouped in the printed order with the printed marks kept (Case 1: a-c 8,
d-e 11, f-g 7, h-i 7, j 7, k-l 10; Case 2: a-b 6, c 7, d-e 10, f 6, g-h 11, i 5, j 5). Teeth are in FDI notation as
printed.
FLAGGED for the dental expert: Case 1 diagnosis (Bell's palsy, right side; Ramsay Hunt syndrome is the main alternative
because of the pain round the ear - no vesicles are described); Case 1 h) the facial nerve is answered as "mixed (mainly
motor)"; Case 2 diagnosis (residual cyst taken as the provisional diagnosis because the region is edentulous; odontogenic
keratocyst and a dentigerous cyst over a buried tooth are alternatives - confirmed only by histology); MCQ 21 (maxillary
eruption sequence 6-1-2-4-3-5-7 is the only maxillary sequence offered; 6-1-2-4-5-3-7 is also common); MCQ 16 (total body
water about 42 L in a 70 kg adult, keyed 40 L).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1"
GROUP_TAG = "dental2015"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "dental-surgery"
ADDS_TO_PAPER = True  # 2025 is the latest Dental Surgery paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Dental Surgery"
PATTERN = STANDARD

MCQ = r"""[
{
"n": 1,
"stem": "Root development in permanent dentition except third molar is completed by age",
"opts": [
"16 year",
"14 year",
"12 year",
"18 year"
]
},
{
"n": 2,
"stem": "Difference in tooth preparation for non-carious Class V amalgam and composites",
"opts": [
"depth of cavity",
"bevel",
"placement of retentive grooves",
"mesial and distal walls of the cavity"
]
},
{
"n": 3,
"stem": "The first sensation to be lost following administration of LA",
"opts": [
"proprioception",
"pain",
"pressure",
"temperature"
]
},
{
"n": 4,
"stem": "Order of setting of GIC",
"opts": [
"gelation , migration, post setting contraction",
"migration gelation , post setting contraction",
"post setting contraction, gelation, migration",
"none of above"
]
},
{
"n": 5,
"stem": "In order to increase the efficiency of tungsten carbide burs, it",
"opts": [
"should run only after touching the tooth",
"run at high speed before touching the tooth",
"run at low speed before touching the tooth",
"run before entering the oral cavity"
]
},
{
"n": 6,
"stem": "The commonest site of oral keratoacanthoma",
"opts": [
"lip",
"palate",
"buccal mucosa",
"tongue"
]
},
{
"n": 7,
"stem": "In a deep wound, width is more than depth. It is a",
"opts": [
"stab wound",
"slash",
"laceration",
"puncture"
]
},
{
"n": 8,
"stem": "When does TMJ start developing in utero",
"opts": [
"2nd week",
"10th week",
"20th week",
"29 week"
]
},
{
"n": 9,
"stem": "When pins are used in amalgam, strength of amalgam",
"opts": [
"increases slightly",
"increases drastically",
"decreases",
"remains same"
]
},
{
"n": 10,
"stem": "A patient with trauma suffers 15% blood loss. The appropriate step is",
"opts": [
"blood and colloidal transfusion",
"blood transfusion only",
"colloidal transfusion only",
"no treatment"
]
},
{
"n": 11,
"stem": "Adams clasp is known by many synonyms EXCEPT",
"opts": [
"Liverpool clasp",
"Jackson’s clasp",
"Universal clasp",
"Modified arrowhead clasp"
]
},
{
"n": 12,
"stem": "The most commonly accepted theory of the mechanisms of dentinal sensitivity is:",
"opts": [
"Direct innervation theory",
"Odontoblast receptor theory",
"Hydrodynamic theory",
"Pulpal pressure theory"
]
},
{
"n": 13,
"stem": "If the acronym for AIDS is acquired immunodeficiency syndrome, the same for DMFT is",
"opts": [
"Dental Missing Fracture Tooth",
"Dentally Missing Filled Tooth",
"Decay Must be Filled Totally",
"Decayed, Missing and Filled Tooth"
]
},
{
"n": 14,
"stem": "In inflammation of periodontal tissue, oedema is most likely responsible for",
"opts": [
"alteration in contour of free gingiva",
"alteration in colour of free gingiva",
"presence of pain",
"bone loss"
]
},
{
"n": 15,
"stem": "The characteristic lesion of herpes virus infections on the skin or mucous membrane in humans is",
"opts": [
"necrosis",
"tumefaction",
"hyperkeratosis",
"vesicles"
]
},
{
"n": 16,
"stem": "The total volume of free water in an average human being is",
"opts": [
"40 L",
"50 L",
"60 L",
"30 L"
]
},
{
"n": 17,
"stem": "The characteristic feature of apoptosis on light microscopy is",
"opts": [
"cellular swelling",
"nuclear compaction",
"intact cell membrane",
"cytoplasmic eosinophilia"
]
},
{
"n": 18,
"stem": "Which one of the following cysts occurs in an extraosseous location?",
"opts": [
"Nasoalveolar",
"Nasopalatine",
"Median palatal",
"Globulomaxillary"
]
},
{
"n": 19,
"stem": "The planned and progressive extraction procedure popularized by Nance during the 1940s in the United States of America involves",
"opts": [
"extraction of some primary teeth",
"extraction of some permanent teeth",
"extraction of some primary and permanent teeth",
"extraction of some canines and molars"
]
},
{
"n": 20,
"stem": "Surgery is carried out in which phase of general anesthesia",
"opts": [
"Plane I",
"Plane II",
"Plane III",
"Plane IV"
]
},
{
"n": 21,
"stem": "The most common sequence of eruption of permanent maxillary teeth is",
"opts": [
"1-6-2-3-4-7-5-8",
"6-1-2-4-3-5-7-8",
"2-3-1-6-7-5-4-8",
"6-1-2-3-4-5-7-8"
]
},
{
"n": 22,
"stem": "Which of the following is the most commonly used fixative in diagnostic pathology?",
"opts": [
"Formaldehyde",
"Ethyl alcohol",
"Mercuric chloride",
"Picric acid"
]
},
{
"n": 23,
"stem": "Severe throbbing tooth pain which increases when the patient bends or lies down is a symptom of",
"opts": [
"a pulp polyp (chronic hyperplastic pulpitis).",
"late stage of acute pulpitis (acute suppurative pulpitis).",
"chronic pulpitis (chronic ulcerative pulpitis).",
"pulp hyperemia"
]
},
{
"n": 24,
"stem": "The most appropriate prophylactic antibiotic for a patient with mitral valve prolapse with regurgitation undergoing a dental surgical procedure is",
"opts": [
"intravenous ampicillin",
"clindamycin per os",
"erythromycin per os",
"amoxicillin per os"
]
},
{
"n": 25,
"stem": "Which of the following is most resistant to antiseptics",
"opts": [
"spore",
"prion",
"cyst",
"fungus"
]
},
{
"n": 26,
"stem": "The most appropriate indication for double gloving is",
"opts": [
"patient-specific",
"for a procedure on a patient with AIDS",
"procedure-specific",
"for a procedure that requires a high degree of tactile sensitivity"
]
},
{
"n": 27,
"stem": "The preconditioning of all ceramic restoration prior to bonding is achieved by",
"opts": [
"sand blasting",
"etching with phosphoric acid and degrease with acetone",
"roughening surface with diamond bur",
"acid etching with hydrofluoric acid"
]
},
{
"n": 28,
"stem": "Endodontic treatment can be mainly divided into three phases EXCEPT",
"opts": [
"biomechanical preparation",
"disinfection",
"periapical surgery",
"obturation"
]
},
{
"n": 29,
"stem": "When 2 teeth have reversed their position, it is",
"opts": [
"interchange",
"transposed",
"imbrications",
"misplaced"
]
},
{
"n": 30,
"stem": "Which one of the following is a possible cause for the low density radiograph (light film)",
"opts": [
"cold developer",
"over exposure",
"improper safety light",
"excessive developing time"
]
}
]"""

KEY = {
    1: ("a", "Roots of all permanent teeth except third molars are complete by about 14-16 years (second molars last), so by 16 years."),
    3: ("b", "Small unmyelinated pain fibres are blocked first; the order is pain, temperature, touch, pressure, proprioception/motor."),
    4: ("b", "GIC sets by acid attack and ion migration (leaching of Ca and Al), then gelation (calcium polyacrylate) and later hardening/maturation."),
    6: ("a", "Oral keratoacanthoma occurs mainly on the lip (lower lip, sun-exposed)."),
    7: ("b", "A slash (cut) is longer and wider than it is deep; a stab wound is deeper than it is wide."),
    8: ("b", "The TMJ starts to develop at about the 10th week in utero (condylar and glenoid blastemas)."),
    9: ("c", "Pins weaken amalgam (lower tensile and compressive strength) and increase microleakage."),
    11: ("b", "Adams clasp is also called the Liverpool, universal or modified arrowhead clasp; the Jackson clasp is a different (crib) clasp."),
    14: ("a", "Oedema (fluid in the connective tissue) swells the gingiva and changes its contour (rolled, enlarged margins); colour change is from vascular changes."),
    15: ("d", "Herpes simplex and zoster produce vesicles that rupture into ulcers."),
    16: ("a", "Total body water is about 60% of body weight: about 42 L in a 70 kg adult (nearest option 40 L)."),
    18: ("a", "The nasoalveolar (nasolabial) cyst lies in the soft tissue of the upper lip/nasal ala, outside bone."),
    19: ("c", "Serial extraction (popularised by Nance) removes selected primary teeth (canines, first molars) and then the first premolars."),
    21: ("b", "Common maxillary sequence: 6-1-2-4-3-5-7-8 (canine erupts after the first premolar in the maxilla); option d is the mandibular sequence."),
    22: ("a", "10% neutral buffered formalin (formaldehyde) is the routine fixative."),
    23: ("b", "Throbbing pain worse on lying down or bending (raised pulpal pressure) is typical of acute suppurative pulpitis."),
    25: ("b", "Prions are the most resistant agents to antiseptics and disinfectants (more than spores)."),
    26: ("c", "Double gloving is indicated by the procedure (long surgical procedures, sharp instruments, bone work), not by the patient."),
    27: ("d", "Glass (silica-based) ceramics are etched with hydrofluoric acid, then silanated, before bonding."),
    28: ("c", "The three phases are biomechanical preparation (cleaning and shaping), disinfection and obturation; periapical surgery is not one of them."),
    29: ("b", "Two teeth that have exchanged positions are transposed (transposition)."),
    30: ("a", "A cold (or exhausted) developer under-develops the film, giving a light (low-density) radiograph."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "The cavosurface angle of a cavity prepared for an amalgam restoration should be about",
            ["90° (butt joint)", "45°", "30°", "135°"],
            "a", "Amalgam has low edge strength, so a 90° cavosurface (butt) margin is used; composites may be bevelled."),
    new_mcq(2, T, "Compared with steel burs, tungsten carbide burs",
            ["cut efficiently at high speed and stay sharp longer", "are designed for use at very low speed only", "are more flexible and less brittle", "cannot be sterilised"],
            "a", "Carbide heads are hard and wear-resistant, suited to high-speed cutting, but are more brittle than steel."),
    new_mcq(3, T, "In a healthy adult, loss of up to 15% of the blood volume (class I haemorrhage) usually causes",
            ["little or no change in pulse rate and blood pressure", "marked hypotension", "a heart rate above 140 per minute", "loss of consciousness"],
            "a", "Class I haemorrhage (≤ 15%, up to about 750 ml) is compensated: vital signs stay near normal."),
    new_mcq(4, T, "Caseous necrosis is characteristic of",
            ["tuberculosis", "myocardial infarction", "acute pancreatitis", "gas gangrene"],
            "a", "Cheese-like caseous necrosis within granulomas is typical of tuberculosis."),
    new_mcq(5, T, "In Guedel's classification of the stages of general anaesthesia, the stage of surgical anaesthesia is",
            ["stage III", "stage I", "stage II", "stage IV"],
            "a", "Stage I analgesia, stage II excitement, stage III surgical anaesthesia (planes 1-4), stage IV medullary paralysis."),
    new_mcq(6, T, "The standard oral regimen for antibiotic prophylaxis against infective endocarditis before a dental procedure, in an adult not allergic to penicillin, is",
            ["amoxicillin 2 g, 30-60 minutes before the procedure", "amoxicillin 500 mg three times a day for 5 days after the procedure",
             "metronidazole 400 mg the night before", "ampicillin 1 g intravenously after the procedure"],
            "a", "AHA: a single dose of amoxicillin 2 g orally 30-60 minutes before the procedure (only for high-risk cardiac conditions)."),
    saq(1, T, """Answer the following on tooth wear.
a) What is meant by tooth wear (regressive dental changes)? (0.5 marks)
b) Describe attrition. (1.5 marks)
c) Describe abrasion. (1.5 marks)
d) Describe erosion. (1.5 marks)""",
        [("a) Tooth wear: non-carious, progressive loss of tooth hard tissue (regressive changes) by attrition, abrasion, erosion (and abfraction)", 0.5),
         ("b) Attrition: physiological/pathological wear by tooth-to-tooth contact; occlusal and incisal facets, flat shiny surfaces, matching facets; bruxism, age", 1.5),
         ("c) Abrasion: wear by an external mechanical agent; cervical V-shaped notches from horizontal brushing, hard brush/abrasive paste; pipe, hairpin, nut cracking", 1.5),
         ("d) Erosion: chemical dissolution of hard tissue by non-bacterial acids; smooth, shallow, rounded lesions (palatal of upper incisors with reflux/vomiting, labial with dietary acids), restorations standing proud", 1.5)],
        """a) Tooth wear (regressive changes of the teeth) is the gradual, non-carious loss of enamel and dentine by attrition, abrasion and erosion (and abfraction); some wear is physiological with age, excessive wear is pathological.
b) Attrition is wear caused by tooth-to-tooth contact during mastication and parafunction (bruxism). It affects the occlusal and incisal surfaces and proximal contacts, giving flat, polished facets that match on opposing teeth; it increases with age, coarse diet and bruxism.
c) Abrasion is wear caused by an external mechanical agent other than teeth - most often incorrect horizontal tooth brushing with a hard brush and abrasive paste, giving sharp V-shaped notches at the cervical area (canines and premolars); also habits such as pipe smoking, opening hair pins or cracking nuts, and clasps of dentures.
d) Erosion is the chemical loss of tooth substance by acids not produced by bacteria - extrinsic (soft drinks, citrus fruit, wine, industrial acids) or intrinsic (gastric reflux, vomiting in bulimia). Surfaces are smooth, shallow, saucer-shaped and glazed, without facets; palatal surfaces of upper anterior teeth in gastric erosion, labial surfaces with dietary acids; amalgam restorations stand above the surrounding tooth."""),
    saq(3, T, """Answer the following on neoplasia.
a) What do you mean by neoplasia? (1 mark)
b) Differentiate between malignant and benign neoplasms with a minimum of five points. (4 marks)""",
        [("a) Neoplasia: abnormal, uncoordinated, excessive and autonomous growth of tissue that persists after the stimulus stops (Willis)", 1),
         ("b) At least five differences: rate of growth, encapsulation/borders, invasion, metastasis, differentiation and anaplasia (pleomorphism, mitoses), recurrence, effect on host/prognosis, necrosis and haemorrhage", 4)],
        """a) Neoplasia means "new growth": an abnormal mass of tissue whose growth exceeds and is uncoordinated with that of normal tissue and persists in the same excessive manner after the stimulus that caused it has stopped (Willis). The cells have lost normal growth control and are autonomous.
b) Benign vs malignant: (1) Growth - benign slow, may stop; malignant rapid, progressive. (2) Borders - benign usually encapsulated, well circumscribed and expansile; malignant not encapsulated, poorly defined. (3) Invasion - benign does not invade surrounding tissue; malignant infiltrates and destroys it (bone, nerves, vessels). (4) Metastasis - benign never; malignant spreads by lymphatics, blood and seeding. (5) Differentiation - benign well differentiated, resembles the parent tissue, few normal mitoses; malignant shows anaplasia: pleomorphism, hyperchromatic large nuclei, high N:C ratio, abnormal mitoses. (6) Recurrence after excision - rare in benign, common in malignant. (7) Effect on the host - benign usually harmless unless pressing on a vital structure; malignant causes ulceration, haemorrhage, necrosis, cachexia and death if untreated. Examples: pleomorphic adenoma, fibroma (benign); squamous cell carcinoma, osteosarcoma (malignant)."""),
    saq(4, T, """Answer the following on dental radiography.
a) Draw a well-labelled schematic diagram to show how radiation is produced in a dental x-ray machine. (3 marks)
b) What are the various ways to prevent or minimise radiation hazards to both the patient and the operator? (2 marks)""",
        [("a) Diagram of the x-ray tube: glass envelope with vacuum, cathode (tungsten filament heated by low-voltage circuit, molybdenum focusing cup), anode (tungsten target in copper stem, focal spot), high-voltage (kVp) circuit, electrons accelerated to the target, x-rays (bremsstrahlung and characteristic) through the window, oil/ tube housing, aluminium filter, collimator, PID/cone", 3),
         ("b) Patient: justification (selection criteria), fast film/digital receptors, rectangular collimation, filtration, long PID, correct kVp/mA/time, lead apron and thyroid collar, avoid retakes, good technique; operator: distance (≥ 2 m) and position (90-135° to the beam), shielding/barrier, never hold the film or tube, dosimetry badges, equipment checks (ALARA)", 2)],
        """a) Schematic of the dental x-ray tube: an evacuated glass tube inside a lead-lined, oil-filled tube head. Cathode (negative): a tungsten filament heated by the low-voltage (filament, mA) circuit gives off electrons by thermionic emission; a molybdenum focusing cup directs them. A high potential difference (60-70 kVp, step-up transformer) accelerates the electrons across the tube to the anode (positive): a tungsten target set in a copper stem (to conduct heat), where the electrons strike the focal spot. Over 99% of their energy becomes heat; under 1% becomes x-rays - bremsstrahlung (braking) radiation and characteristic radiation. The beam leaves through an unleaded glass window, passes the aluminium filter (removes soft rays) and the lead collimator, and exits through the position-indicating device (cone) to the patient. Labels: filament, focusing cup, cathode, target, anode, copper stem, vacuum, electron stream, x-ray beam, window, filter, collimator, PID, oil, transformers.
b) Protection (ALARA - as low as reasonably achievable). Patient: take radiographs only when clinically justified (selection criteria, history of previous films); use fast (E/F-speed) film or digital sensors; rectangular collimation and a long PID; proper filtration (≥ 1.5-2.5 mm Al); correct exposure factors; film holders and good technique to avoid retakes; lead apron and thyroid collar (especially children and pregnant women); proper processing. Operator: never hold the film or the tube head; stand at least 2 m (6 ft) from the tube, at 90-135° to the primary beam, or behind a protective barrier/lead screen; wear personal dosimeters; regular checks of equipment for leakage; follow the national radiation regulations."""),
]

C1 = """Case 1
A middle-aged woman, after seeing a doctor and a dental hygienist, comes to your clinic for a second opinion about her right-sided facial pain, which also involves the area around the ear. She has been to an ophthalmologist for a "funny eye feeling" on the same side, but he gave her a clean chit. The present condition also gives her jaw pain, a sagging corner of the mouth and tongue numbness on the same side. Orally, she also complains of frequent halitosis. The hygienist prescribed some medications two days ago, to no avail. Apart from a cough 10 days ago, her medical history is non-contributory. On dental examination, plaque was minimal; tooth 36 was carious with a buccal sinus tract. All soft tissues in the oral cavity were within normal limits."""
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("(i) In your assessment of the case, what is her chief complaint and why? (1+1)\n(ii) What is your differential diagnosis? (4)\n(iii) How would you reach a definite diagnosis in this case? (2)", 8,
     [("(i) Chief complaint: right-sided facial pain (around the ear) with drooping of the mouth corner - it is what brought her and has not responded to treatment; the carious 36 and halitosis are secondary findings", 2),
      ("(ii) Bell's palsy (idiopathic facial nerve palsy); Ramsay Hunt syndrome (herpes zoster oticus); stroke/ upper motor neurone lesion; tumour (parotid, acoustic neuroma/cerebellopontine angle); otitis media/mastoiditis; Lyme disease, GBS; trigeminal neuralgia/ TMD and odontogenic pain from 36", 4),
      ("(iii) Clinical examination of facial nerve function (forehead involved = LMN, House-Brackmann grade), ear and eye examination for vesicles, taste, hearing, other cranial nerves; exclusion: imaging (MRI/CT) if atypical, blood tests (sugar, serology), EMG/nerve conduction; dental cause excluded by radiograph of 36", 2)],
     """(i) Her chief complaint is pain on the right side of the face around the ear together with weakness (sagging corner of the mouth) of the same side - this is what made her seek several opinions and it has not improved with the hygienist's medicines. The halitosis and the carious 36 with a sinus are additional findings rather than the reason for this visit.
(ii) Differential diagnosis of an acute unilateral facial weakness with pain: Bell's palsy (idiopathic lower motor neurone facial palsy, often after a viral illness - here the cough 10 days earlier); Ramsay Hunt syndrome (herpes zoster oticus: ear pain, vesicles in the ear or palate); stroke or other upper motor neurone lesion (forehead spared); tumours - parotid malignancy, acoustic neuroma or other cerebellopontine-angle lesion; otitis media/mastoiditis or cholesteatoma; Lyme disease, Guillain-Barré syndrome, sarcoidosis; and, for the pain alone, trigeminal neuralgia, TMJ disorder or referred odontogenic pain from the infected 36.
(iii) Definite diagnosis is clinical and by exclusion: test the facial muscles (raise eyebrows, close eyes, smile, puff cheeks) - involvement of the forehead means a lower motor neurone lesion; grade it (House-Brackmann); examine the ear canal, palate and tongue for vesicles; test taste, hearing (stapedius - hyperacusis), tear secretion and the other cranial nerves; check blood pressure and blood sugar; MRI/CT if there are atypical signs, other nerve palsies or no recovery in 3-4 months; electroneurography/EMG for prognosis; a radiograph of 36 to deal with the dental source."""),
    ("(iv) Having reached a diagnosis, list some clinical features of this case. (5)\n(v) What are the extracranial and intracranial causes of such a disease? (6)", 11,
     [("(iv) Bell's palsy features: sudden onset (within 48-72 h) unilateral facial weakness including the forehead, loss of forehead wrinkles, inability to close the eye (Bell's phenomenon - eye rolls up), epiphora/ dry eye, flattened nasolabial fold, drooping mouth corner, drooling, food collecting in the vestibule, loss of taste in the anterior two-thirds of the tongue, hyperacusis, pain behind the ear", 5),
      ("(v) Intracranial: stroke/ cerebrovascular accident, tumours (acoustic neuroma, CPA, brainstem), multiple sclerosis, meningitis, skull base fracture, Guillain-Barré", 3),
      ("(v) Extracranial: Bell's palsy, herpes zoster (Ramsay Hunt), otitis media/mastoiditis, parotid tumours and parotid surgery, trauma to face/ temporal bone, iatrogenic (inferior alveolar block into the parotid), Lyme disease, sarcoidosis (Heerfordt), diabetes, pregnancy", 3)],
     """(iv) Clinical features of Bell's palsy (right side): sudden onset over hours to 2-3 days, often after a viral illness; weakness of the whole of one side of the face including the forehead (lower motor neurone) - no wrinkling of the forehead, the eye cannot close (Bell's phenomenon: the eyeball rolls up), watering or dryness of the eye ("funny eye feeling"); flattened nasolabial fold, drooping corner of the mouth, drooling of saliva, food collecting between cheek and teeth, difficulty whistling and puffing the cheeks; loss or change of taste on the anterior two-thirds of the tongue (felt as numbness); hyperacusis; pain or ache behind the ear and in the jaw.
(v) Causes of facial nerve palsy - Intracranial: cerebrovascular accident (stroke - usually upper motor neurone, forehead spared), brainstem lesions, tumours (acoustic neuroma, meningioma of the cerebellopontine angle), multiple sclerosis, meningitis, fracture of the base of the skull/ temporal bone, Guillain-Barré syndrome. Extracranial: idiopathic (Bell's palsy, probably herpes simplex reactivation), herpes zoster oticus (Ramsay Hunt), otitis media, mastoiditis, cholesteatoma, parotid tumours and parotid or ear surgery, facial trauma and lacerations, iatrogenic - local anaesthetic deposited in the parotid during an inferior alveolar nerve block (transient), Lyme disease, sarcoidosis (Heerfordt syndrome), HIV, diabetes mellitus, pregnancy, hypertension."""),
    ("(vi) What would be your treatment for this case? (4)\n(vii) What are its prognosis and some possible residual effects? (1+2)", 7,
     [("(vi) Oral corticosteroid within 72 h (e.g. prednisolone 50-60 mg/day for 5-10 days, tapering or about 1 mg/kg), antiviral (aciclovir/valaciclovir) with the steroid in severe cases; eye care - lubricating drops, ointment and taping/eye patch at night, protective glasses; facial exercises/ physiotherapy, analgesics; refer to a physician/ENT/neurologist; treat 36 (root canal treatment or extraction) separately", 4),
      ("(vii) Prognosis good: about 70-85% recover completely (most within 3 weeks to 3 months), better with incomplete palsy and early steroids", 1),
      ("(vii) Residual effects: persistent weakness/ asymmetry, synkinesis (eye closes when smiling), crocodile tears (gustatory lacrimation), contracture, hemifacial spasm, taste change, exposure keratitis", 2)],
     """(vi) Refer and manage jointly with a physician/ENT or neurologist. Start oral corticosteroid as early as possible, ideally within 72 hours of onset - e.g. prednisolone about 1 mg/kg (50-60 mg) daily for 5-10 days, tapering; an antiviral (aciclovir or valaciclovir) may be added with the steroid in severe or complete palsy and is essential if Ramsay Hunt syndrome is suspected. Protect the eye: artificial tears by day, lubricating ointment and taping or an eye pad at night, glasses outdoors (prevents corneal ulcer). Analgesics for the ear and jaw pain; facial muscle exercises, massage and physiotherapy; reassurance. Review regularly; refer for imaging if there is no recovery by 3-4 months. Treat the carious 36 with the buccal sinus (root canal treatment or extraction) and the halitosis separately.
(vii) Prognosis: good - about 70-85% of patients recover fully, most within 3 weeks to 3 months; recovery is better with incomplete palsy, younger age and early steroid treatment, poorer with complete palsy, age over 60, hypertension, diabetes or Ramsay Hunt. Residual effects: persistent facial weakness and asymmetry; synkinesis (e.g. eye closing when smiling) from aberrant regeneration; "crocodile tears" (tearing while eating - gustatory lacrimation); muscle contracture and hemifacial spasm; altered taste; exposure keratitis if the eye was not protected."""),
    ("(viii) Name the VIIth cranial nerve. Is it a motor or a sensory nerve? (1+1)\n(ix) List the nerves that supply the tongue. (5)", 7,
     [("(viii) Facial nerve; a mixed nerve - mainly motor (muscles of facial expression) with sensory (taste - chorda tympani) and parasympathetic (secretomotor) fibres", 2),
      ("(ix) Motor: hypoglossal (all muscles except palatoglossus); palatoglossus by vagus (pharyngeal plexus)", 1.5),
      ("(ix) Anterior two-thirds: general sensation - lingual nerve (V3); taste - chorda tympani (VII)", 2),
      ("(ix) Posterior third: glossopharyngeal (general sensation and taste, including circumvallate papillae); root near epiglottis: internal laryngeal branch of vagus", 1.5)],
     """(viii) The VIIth cranial nerve is the facial nerve. It is a mixed nerve: mainly motor (muscles of facial expression, stapedius, posterior belly of digastric, stylohyoid), with sensory fibres for taste from the anterior two-thirds of the tongue (chorda tympani) and parasympathetic secretomotor fibres to the lacrimal, submandibular and sublingual glands.
(ix) Nerve supply of the tongue - Motor: hypoglossal nerve (XII) to all intrinsic and extrinsic muscles except palatoglossus, which is supplied by the vagus through the pharyngeal plexus. Anterior two-thirds: general sensation by the lingual nerve (branch of the mandibular division of the trigeminal, V3); taste by the chorda tympani (facial nerve, VII), which travels with the lingual nerve. Posterior one-third (including the circumvallate papillae): general sensation and taste by the glossopharyngeal nerve (IX). The posterior-most part near the epiglottis: internal laryngeal branch of the vagus (X). Sympathetic (vasomotor) fibres come from the plexus around the lingual artery."""),
    ("(x) Define halitosis. How many types are there, and how would you treat this common condition? (1+6)", 7,
     [("Definition: an unpleasant or offensive odour of the exhaled breath (from the mouth), mostly from volatile sulphur compounds", 1),
      ("Types (Miyazaki): genuine halitosis - physiological and pathological (oral and extra-oral); pseudo-halitosis; halitophobia", 3),
      ("Treatment: find and treat the cause - oral hygiene instruction, tongue cleaning, scaling/periodontal treatment, treat caries (e.g. 36 with a sinus), dentures; chlorhexidine/zinc/CPC mouthwashes; fluids, sugar-free gum; refer for ENT, respiratory, GI, diabetic, renal or liver causes; counselling for pseudo-halitosis and halitophobia (treatment needs TN 1-5)", 3)],
     """Halitosis is an unpleasant, offensive odour of the breath exhaled through the mouth; in about 80-90% of cases it comes from the mouth, mainly volatile sulphur compounds (hydrogen sulphide, methyl mercaptan) made by anaerobic bacteria on the tongue and in periodontal pockets.
Types (Miyazaki and Yaegaki classification): (1) Genuine halitosis - (a) physiological (morning breath, from the back of the tongue, foods such as garlic and onion, smoking, fasting) and (b) pathological - oral (tongue coating, periodontitis, caries and infected teeth like 36 with a sinus, food impaction, dentures, dry mouth, ulcers) and extra-oral (sinusitis, tonsillitis, respiratory infection - her recent cough, gastro-oesophageal reflux, diabetes (acetone), kidney (ammonia) or liver failure). (2) Pseudo-halitosis - no odour is detected by others but the patient believes it exists. (3) Halitophobia - the patient still believes he or she has bad breath after successful treatment.
Treatment (treatment needs TN-1 to TN-5): explain and give oral hygiene instruction - brushing, flossing and tongue scraping/cleaning; professional scaling and root planing; treat caries and infected teeth (36), remove food traps, clean dentures; antimicrobial and odour-neutralising mouthwashes (chlorhexidine 0.12-0.2%, cetylpyridinium chloride, zinc-containing rinses); treat dry mouth (water, sugar-free gum, saliva substitutes); stop smoking; refer to a physician/ENT for extra-oral causes; reassurance and, for pseudo-halitosis and halitophobia, counselling and referral to a psychologist."""),
    ("(xi) What are the possible ways to control dental plaque? (4)\n(xii) When does tooth 36 erupt, and is it an accessional tooth? Enumerate the treatment options for this diseased tooth. (2+4)", 10,
     [("(xi) Mechanical: tooth brushing, flossing, interdental brushes, tongue cleaning, professional prophylaxis/scaling; chemical: chlorhexidine, essential oils, triclosan, CPC, fluoride/ stannous fluoride; disclosing agents, diet (less sugar), regular recall, health education", 4),
      ("(xii) Tooth 36 (mandibular left first permanent molar) erupts at about 6-7 years; yes - it is an accessional tooth (erupts behind the primary teeth, no primary predecessor)", 2),
      ("(xii) Treatment options: root canal treatment then restoration/crown (sinus heals); retreatment or periapical surgery if it fails; root resection/ hemisection if one root is hopeless; extraction followed by replacement (implant, bridge, partial denture) if non-restorable; antibiotics only if spreading infection", 4)],
     """(xi) Plaque control: Mechanical - tooth brushing twice daily with fluoride toothpaste using a correct technique (modified Bass), dental floss, interdental brushes and wood sticks, tongue cleaning, oral irrigators; professional removal (scaling, polishing) at regular recalls. Chemical - antiplaque mouthwashes: chlorhexidine (gold standard, short-term), essential oils, cetylpyridinium chloride, triclosan, stannous fluoride and other fluorides. Supportive - disclosing agents to show plaque, plaque indices, diet control (less frequent sugar), chewing sugar-free gum, health education and motivation.
(xii) Tooth 36 is the mandibular left first permanent molar; it erupts at about 6-7 years. Yes, it is an accessional tooth: it erupts distal to the primary dentition and has no primary predecessor (successional teeth replace primary teeth).
Treatment options for the carious 36 with a buccal sinus (chronic apical periodontitis/abscess with a sinus): (1) take a periapical radiograph and trace the sinus with gutta-percha; (2) root canal treatment, then a definitive restoration (crown or onlay to protect the root-filled molar) - the sinus heals once the canal is disinfected; (3) if the root canal treatment fails, non-surgical retreatment or periapical surgery (apicectomy); (4) root resection or hemisection if only one root is involved; (5) if the tooth cannot be restored, extraction followed by replacement with an implant, a fixed bridge or a removable partial denture. Antibiotics are not needed unless the infection is spreading or the patient is systemically unwell."""),
])

C2 = """Case 2
You are doing your internship in a dental college when a 38-year-old male patient presents with a prominence of the left side of the lower jaw. Intra-oral examination revealed a large swelling of the mandible extending from about the canine to the molar region. The jaw was edentulous in that region. Digital pressure on the enlarged part of the mandible produced a crackling sound like that of crackling parchment. IOPA and occlusal radiographs revealed a large cyst causing buccal expansion and thinning of the cortical plate. Luckily for this patient, a spontaneous fracture of the jaw had not occurred."""
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("(i) What are the cardinal signs of inflammation/swelling? (5)\n(ii) From which branchial arch is the lower jaw derived? (1)", 6,
     [("(i) Rubor (redness), tumor (swelling), calor (heat), dolor (pain), functio laesa (loss of function)", 5), ("(ii) First (mandibular) branchial arch", 1)],
     """(i) The five cardinal signs of inflammation are: rubor - redness (vasodilatation, increased blood flow); tumor - swelling (exudate from increased vascular permeability); calor - heat (increased blood flow); dolor - pain (chemical mediators such as bradykinin and prostaglandins, and tissue tension); and functio laesa - loss of function (added by Virchow).
(ii) The mandible develops from the first (mandibular) branchial (pharyngeal) arch, by intramembranous ossification lateral to Meckel's cartilage."""),
    ("(iii) Define a cyst. What are dentigerous and non-dentigerous cysts? (1+6)", 7,
     [("Definition (Kramer): a pathological cavity with fluid, semi-fluid or gaseous contents, not created by the accumulation of pus, frequently but not always lined by epithelium", 1),
      ("Dentigerous (follicular) cyst: encloses the crown of an unerupted/impacted tooth, attached at the cemento-enamel junction; from the reduced enamel epithelium; mandibular third molars, maxillary canines; well-defined radiolucency round the crown", 3),
      ("Non-dentigerous cysts: cysts not associated with the crown of an unerupted tooth - radicular (periapical), residual, lateral periodontal, odontogenic keratocyst (primordial), and non-odontogenic/fissural cysts (nasopalatine etc.)", 3)],
     """A cyst is a pathological cavity having fluid, semi-fluid or gaseous contents which are not created by the accumulation of pus; it is frequently, but not always, lined by epithelium (Kramer, 1974).
Dentigerous (follicular) cyst: a developmental odontogenic cyst that encloses the crown of an unerupted or impacted tooth and is attached to the tooth at the cemento-enamel junction; it arises from fluid accumulation between the reduced enamel epithelium and the enamel. It is commonest round mandibular third molars and maxillary canines, in the 2nd-4th decades; radiographically a well-defined unilocular radiolucency around the crown; it may become large, displace the tooth and expand the jaw; variants are central, lateral and circumferential.
Non-dentigerous cysts: all jaw cysts not related to the crown of an unerupted tooth - inflammatory radicular (periapical) and residual cysts (left after extraction), lateral periodontal cyst, odontogenic keratocyst (primordial cyst, in place of a missing tooth), gingival cysts, and non-odontogenic (fissural) cysts such as nasopalatine, median palatal, globulomaxillary and nasolabial cysts, plus pseudocysts (solitary bone cyst, aneurysmal bone cyst)."""),
    ("(iv) Give the differential diagnosis of this cystic swelling. (5)\n(v) What are the investigations for jaw cysts? (5)", 10,
     [("(iv) Residual cyst; odontogenic keratocyst; dentigerous cyst (buried tooth); ameloblastoma (unicystic/multicystic); central giant cell granuloma; solitary (traumatic) bone cyst/aneurysmal bone cyst; odontogenic myxoma; malignancy/ metastasis", 5),
      ("(v) History and clinical examination (eggshell crackling, fluctuation, tooth vitality, paraesthesia); radiographs - IOPA, occlusal, OPG, PA mandible; CT/CBCT for extent; aspiration (straw fluid, cholesterol crystals; keratin and protein < 4 g/dl in keratocyst; blood in vascular lesions); biopsy (incisional/ excisional) and histopathology; blood tests (calcium, PTH for brown tumour) where indicated", 5)],
     """(iv) Differential diagnosis of a large expansile cystic lesion of the edentulous premolar-molar region of the mandible in a 38-year-old man: residual cyst (radicular cyst left after extraction); odontogenic keratocyst (commonest in the body/ramus, can be large, recurs); dentigerous cyst if a buried tooth is present; unicystic or multicystic ameloblastoma; central giant cell granuloma; solitary (traumatic) bone cyst and aneurysmal bone cyst; odontogenic myxoma; glandular odontogenic cyst; less likely a central malignancy or metastasis (ill-defined margins, pain, paraesthesia).
(v) Investigations: (1) history and examination - duration, pain, paraesthesia of the lip (mental nerve), eggshell crackling, fluctuation, vitality of adjacent teeth; (2) radiographs - IOPA and occlusal (buccal/lingual expansion), OPG for the whole lesion and other cysts, PA mandible; CT or CBCT to show size, cortical perforation, relation to the inferior alveolar canal; (3) aspiration with a wide-bore needle - straw-coloured fluid with cholesterol crystals (radicular/dentigerous), thick creamy keratin with low protein (< 4 g/100 ml) in a keratocyst, blood in vascular lesions, nothing in solid tumours; (4) biopsy (incisional for large lesions, excisional with enucleation for small ones) and histopathology - the definitive test; (5) blood tests (serum calcium, phosphate, alkaline phosphatase, PTH) if a brown tumour of hyperparathyroidism is possible; marsupialisation specimens also sent for histology."""),
    ("(vi) Name the cyst in this patient and justify your diagnosis. (1+5)", 6,
     [("Provisional diagnosis: residual cyst of the left mandible (accept odontogenic keratocyst with justification)", 1),
      ("Justification: edentulous region (teeth extracted earlier - a periapical cyst left behind), adult, slow painless expansion, eggshell crackling (thinned buccal cortex), well-defined unilocular radiolucency with buccal expansion, no unerupted tooth; confirmed by aspiration and histopathology", 5)],
     """Provisional diagnosis: a residual cyst of the left body of the mandible (an inflammatory radicular cyst that persisted after the causative teeth were extracted).
Justification: the swelling lies in an edentulous region from the canine to the molar area, so teeth were lost there earlier; the patient is an adult (38 years) - residual cysts are found in adults; the swelling is slow-growing and painless, causing a prominence of the jaw; eggshell crackling on palpation shows a thinned, expanded buccal cortex over a fluid-filled cavity; IOPA and occlusal films show a large, well-defined (usually unilocular, corticated) radiolucency with buccal expansion; no unerupted tooth is described, which argues against a dentigerous cyst. An odontogenic keratocyst is the main alternative (it typically spreads along the bone with less expansion); the diagnosis is confirmed by aspiration and histopathology (stratified squamous epithelium with inflammatory cells in a residual cyst; thin parakeratinised corrugated lining with a palisaded basal layer in a keratocyst)."""),
    ("(vii) How would you manage this type of cyst surgically? (9)\n(viii) What are the complications of jaw cysts? (2)", 11,
     [("(vii) Pre-operative: diagnosis confirmed (aspiration/biopsy), imaging, consent, LA or GA; principles - complete removal, preserve vital structures (inferior alveolar nerve), prevent fracture", 2),
      ("(vii) Enucleation (Partsch II): mucoperiosteal flap, bony window, shell out the lining intact, smooth bone, irrigate, primary closure; for small and medium cysts; specimen to histopathology", 3),
      ("(vii) Marsupialisation (Partsch I)/ decompression: window, lining sutured to oral mucosa, pack/ obturator, cavity shrinks - for very large cysts near the nerve or with fracture risk; later enucleation (staged); keratocyst - enucleation with peripheral ostectomy/Carnoy's", 3),
      ("(vii) Protection against fracture (soft diet, IMF or bone plate/graft if very thin), post-operative care and follow-up radiographs", 1),
      ("(viii) Pathological fracture, infection, recurrence, nerve damage/ paraesthesia, displacement or resorption of teeth, rarely ameloblastic or carcinomatous change", 2)],
     """(vii) Preparation: confirm the diagnosis (aspiration, biopsy), assess the extent and the inferior alveolar canal with OPG/CT, obtain consent; local anaesthesia with sedation for smaller cysts, general anaesthesia for a large one. Principles: remove the whole lining, preserve vital structures (inferior alveolar and mental nerves, adjacent teeth), avoid fracturing the thinned mandible.
Enucleation with primary closure (Partsch II) - the treatment of choice when feasible: raise a crestal/ envelope mucoperiosteal flap with releasing incisions placed over sound bone; remove the thin buccal bone to make a window; separate the cyst lining from the bone with curettes and shell it out in one piece; inspect and smooth the cavity, irrigate with saline, achieve haemostasis; close the flap with sutures over sound bone (a large cavity may be packed or grafted). Send the lining for histopathology.
Marsupialisation (Partsch I) or decompression - for very large cysts where enucleation risks fracture or nerve injury, or in poor-risk patients: open a window into the cyst, suture the lining to the oral mucosa, keep the cavity open with a pack, obturator or drainage tube; the cavity shrinks and bone fills in over months; a staged enucleation follows (Waldron). Disadvantage: the lining is not all examined and treatment is prolonged. For an odontogenic keratocyst: enucleation with peripheral ostectomy and/or Carnoy's solution, long-term review because of recurrence.
Fracture prevention: soft diet, avoid trauma, intermaxillary fixation or a reconstruction plate/ bone graft if the cortex is very thin. Post-operative: antibiotics if needed, analgesics, mouthwash, suture removal at 7 days, radiographs at 6 and 12 months and yearly to see bone fill and any recurrence.
(viii) Complications of jaw cysts: pathological fracture of the weakened jaw; secondary infection (abscess, sinus); displacement, mobility or resorption of adjacent teeth; pressure on the inferior alveolar nerve (paraesthesia); recurrence after treatment (especially keratocyst); rarely ameloblastoma or squamous cell carcinoma arising from the lining; and, after surgery, oro-antral or oro-nasal communication in the maxilla."""),
    ("(ix) Differentiate between an ameloblastoma and a cyst. (5)", 5,
     [("Nature: ameloblastoma a benign but locally aggressive odontogenic tumour (solid/multicystic) vs cyst an epithelium-lined fluid cavity", 1),
      ("Radiograph: multilocular soap-bubble/honeycomb with scalloped margins, root resorption common vs unilocular well-defined corticated radiolucency, roots displaced rather than resorbed", 1.5),
      ("Behaviour: invasive, expands in all directions, perforates cortex, high recurrence vs slow expansion, low recurrence (except keratocyst)", 1),
      ("Aspiration and histology: no fluid or little fluid vs straw-coloured fluid with cholesterol crystals; follicular/plexiform islands with palisaded ameloblast-like cells vs cyst lining", 1),
      ("Treatment: resection with a margin of normal bone vs enucleation/ marsupialisation", 0.5)],
     """Ameloblastoma vs jaw cyst: (1) Nature - ameloblastoma is a benign but locally aggressive odontogenic epithelial tumour (solid/multicystic, unicystic, peripheral); a cyst is a pathological cavity with fluid contents lined by epithelium. (2) Age and site - ameloblastoma mostly 3rd-5th decades, 80% in the mandibular molar-ramus region; cysts at all ages, site depends on type. (3) Clinical - ameloblastoma is a slow, painless, hard swelling that may become very large and perforate the cortex; a cyst gives smooth expansion, eggshell crackling and fluctuation. (4) Radiograph - ameloblastoma multilocular "soap-bubble" or "honeycomb" radiolucency with scalloped margins and knife-edge root resorption; a cyst is usually a unilocular, well-defined corticated radiolucency that displaces roots. (5) Aspiration - little or no fluid (solid) in ameloblastoma vs straw-coloured fluid with cholesterol crystals in a cyst. (6) Histology - follicular or plexiform islands of odontogenic epithelium with palisaded columnar cells showing reverse polarity and stellate reticulum-like centres vs a lining of stratified squamous epithelium with a fibrous wall. (7) Treatment and recurrence - ameloblastoma needs resection with a 1-1.5 cm margin of normal bone (high recurrence after curettage); cysts are enucleated or marsupialised with low recurrence (except keratocyst)."""),
    ("(x) Draw the mandible and indicate the weak spots where a fracture is likely to take place. (5)", 5,
     [("Labelled drawing of the mandible (condyle, coronoid, ramus, angle, body, symphysis, mental foramen)", 2),
      ("Weak areas marked: condylar neck, angle (especially with an unerupted third molar), canine/mental foramen region (long canine root, foramen), body with a large cyst or atrophy, parasymphysis/symphysis", 3)],
     """Draw a lateral view of the mandible showing the condyle, condylar neck, sigmoid notch, coronoid process, ramus, angle, body, alveolar process with teeth, mental foramen and symphysis. Mark the weak areas where fractures commonly occur: (1) the condylar neck - the commonest site, thin bone and indirect violence from a blow on the chin; (2) the angle - thin bone, change in direction, weakened further by an unerupted or impacted third molar; (3) the canine region/ parasymphysis - the long canine root and the mental foramen weaken the body; (4) the body at the mental foramen and wherever the bone is thinned by a cyst (as in this patient), atrophy of an edentulous jaw or a tumour; (5) the symphysis (less often). The coronoid process is rarely fractured, being protected by the zygomatic arch."""),
])
