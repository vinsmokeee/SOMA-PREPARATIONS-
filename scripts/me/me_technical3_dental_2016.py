"""ME Technical Paper III (Subject Specialisation Paper), Dental Surgery, BCSE 2016 - real paper (PDF sent by the founder;
exam held 2 October 2016; headed "Dentistry").
Standard pattern (30 MCQ, 4 short answers x 5, Case 1 or Case 2 x 50), the same as the 2025 Dental Surgery paper (the
latest), so it is ADDED to the paper's pattern.
Repeat (already live, recorded as a 2016 appearance, not loaded and not padded): MCQ 7 (x-ray for interproximal caries of
anterior teeth = live 2022 MCQ 26 "The x- ray of choice to detect the proximal caries of the anterior teeth"). So Part I
loads 29 MCQs. Kept although the topic is live: MCQ 8 (Reye syndrome) and MCQ 15 (sterilising instruments) - the live
questions on these topics are Claude-written new MCQs, not RCSC questions; Part II 1 (caries definition, bacteria, Keyes
diagram) - the live caries short answer asks about etiological theories and sequelae.
Replaced by new MCQs (marked new): 1 ("universal luting cement" - books name zinc phosphate or glass ionomer), 6 (composite
of choice for anterior restorations - microfilled and hybrid both defended), 9 (most effective professionally applied
fluoride - APF and varnish both defended; "2% stannous fluoride" is not a usual strength), 14 (oxygen cylinder colour - the
Indian code (black body, white shoulder) differs from the ISO code (white), so the answer depends on the standard used),
29 (excess carbohydrate stored as glycogen and, once glycogen stores are full, as triglyceride - two defensible options),
30 (test that "confirms" typhoid at day 15 - blood culture vs stool culture depends on the week of illness).
Fixed: MCQ 23 "mucogingigival" spelling.
Re-layout: both cases already total 50 but have 15 and 12 small lettered questions; they are grouped into eight case
questions each, in the printed order, with the printed marks kept (Case 1: a-c 6, d-e 6, f 5, g-h 7, i 7, j-k 8, l-n 6,
o 5; Case 2: a-b 8, c-d 7, e-g 8, h 6, i 6, j 5, k 5, l 5). Teeth are in FDI notation as printed.
FLAGGED for the dental expert: Case 1 Q6 gold content of the Type I-IV casting golds (textbook ranges) and the ADA
classification by noble-metal content; Case 2 provisional diagnosis (squamous cell carcinoma of the maxillary
alveolus/palate; minor salivary gland malignancy also possible) - confirmed only by biopsy.
Source checked: ANSI/ADA Specification No. 5 and the ADA casting-alloy classification (high noble >= 60% noble with >= 40%
gold; noble >= 25% noble; predominantly base metal < 25% noble) - ANSI webstore preview of ANSI/ADA Specification No. 5
(https://webstore.ansi.org/preview-pages/ADA/preview_ANSI+ADA+Specification+No.+5-1997.pdf) and FDA guidance "Dental Noble
Metal Alloys - Class II Special Controls" (https://www.fda.gov/medical-devices/guidance-documents-medical-devices-and-radiation-emitting-products/dental-noble-metal-alloys-class-ii-special-controls-guidance-document-industry-and-fda-staff).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1"
GROUP_TAG = "dental2016"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "dental-surgery"
ADDS_TO_PAPER = True  # 2025 is the latest Dental Surgery paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Dental Surgery"
PATTERN = STANDARD

MCQ = r"""[
{
"n": 1,
"stem": "Which of the following is generally regarded as a universal luting cement?",
"opts": [
"Zinc oxide eugenol",
"glass ionomer and polycarboxylate",
"silicophosphate",
"zinc phosphate"
]
},
{
"n": 2,
"stem": "Vitamin that is useful in treatment of cancer is",
"opts": [
"Vitamin A",
"Vitamin E",
"Vitamin D",
"Vitamin K"
]
},
{
"n": 3,
"stem": "When the adhesive and the adherent are compatible, which means good wetting, the contact angle tends to be",
"opts": [
"High",
"Medium",
"Low",
"Unpredictable"
]
},
{
"n": 4,
"stem": "When plaster or stone (calcium sulphate hemihydrates) is heated to above 130°C to 200°C, it produces a product that maybe represented by a formula:",
"opts": [
"CaSO4.H2O",
"(CaSO4)2.H2O",
"(CaSO4)2",
"CaSO4"
]
},
{
"n": 5,
"stem": "A skin lesion that is fluid filled raised area of more than 5 mm is called",
"opts": [
"Vesicle",
"Bulla",
"Papule",
"Pustule"
]
},
{
"n": 6,
"stem": "The composite of choice for anterior restorations is mainly done using",
"opts": [
"Small particle composites",
"Conventional composites",
"Hybrid composites",
"Microfilled composites"
]
},
{
"n": 7,
"stem": "Interproximal caries of anterior teeth is best detected by",
"opts": [
"Bitewing radiograph",
"Periapical radiograph",
"Occlusal radiograph",
"None of the above"
]
},
{
"n": 8,
"stem": "The drug that might cause Reye Syndrome in children younger than 12 years age is",
"opts": [
"Paracetamol",
"Aspirin",
"Ibuprofen",
"Cisplatin"
]
},
{
"n": 9,
"stem": "The professionally applied topical fluoride that has maximum effect in controlling dental caries",
"opts": [
"1.23% acidulated phosphate fluoride(APF)",
"2% neutral NaF",
"5% NaF Varnish",
"2% stannous fluoride"
]
},
{
"n": 10,
"stem": "Which statement about early dental development is INCORRECT?",
"opts": [
"Cap stage is accomplished by unequal growth in different parts.",
"In the cap stage the inner and outer enamel epithelial cells are completely alike.",
"The transition from cap stage to bell stage is particularly marked by the full differentiation of stellate reticulum.",
"The dental papilla and the dental sac develop in the cap stage."
]
},
{
"n": 11,
"stem": "Which of the following does contribute to the formation of the upper lip?",
"opts": [
"Lateral nasal process.",
"Two maxillary processes & medial nasal process.",
"Medial nasal process.",
"First branchial arch."
]
},
{
"n": 12,
"stem": "Immunoglobulin produced locally and protects mucosa is:",
"opts": [
"Ig G",
"Ig A",
"Ig M",
"Ig E"
]
},
{
"n": 13,
"stem": "All statements regarding dentinal hypersensitivity (DH) is correct EXCEPT",
"opts": [
"Least between 20-30 years of age",
"Most common sites are Cervical and Buccal surfaces of teeth",
"Canines and premolars are mostly affected",
"Incidence more in questionnaire than clinical study"
]
},
{
"n": 14,
"stem": "Colour of the oxygen cylinder is",
"opts": [
"Black with White line",
"White with blue line",
"Blue with white line",
"White with black line"
]
},
{
"n": 15,
"stem": "Which of the following is the recommended method for sterilizing metal dental instruments?",
"opts": [
"Boiling water for 30 minutes",
"Chlorhexidine 5% for 24 hours",
"Steam at 100°C for 5 minutes",
"Steam at 134°C for 3 minutes"
]
},
{
"n": 16,
"stem": "In research, if a sample is unrepresentative, this implies that",
"opts": [
"not enough data were collected",
"the sample should not be used to make inferences about the population",
"the data are not normally distributed",
"none of the above"
]
},
{
"n": 17,
"stem": "Before performing oral surgery on a patient who is taking warfarin, which of the following should be evaluated?",
"opts": [
"Bleeding time",
"Clotting time",
"Prothrombin time",
"Coagulation time"
]
},
{
"n": 18,
"stem": "You notice a lesion on the labial alveolar mucosa of the lower right lateral incisor tooth of one of your patients and decide to take a biopsy to send for oral pathology report. Which nerve would require local anaesthesia in order to carry out a pain-free biopsy?",
"opts": [
"Lingual nerve",
"The incisive nerve",
"The mental nerve",
"The buccal branch of facial nerve"
]
},
{
"n": 19,
"stem": "During the extraction of a wisdom tooth, a pregnant woman in the late stage of second trimester faints. In which of the following positions should she be placed?",
"opts": [
"Supine, head down",
"Supine, head up",
"Supine, horizontal",
"Left lateral"
]
},
{
"n": 20,
"stem": "History of excessive thirst, hunger, micturition during nights and recent loosening of teeth usually indicate that the patient is suffering from",
"opts": [
"Hypothyroidism",
"Glomerulonephritis",
"Diabetes mellitus",
"Hypertension"
]
},
{
"n": 21,
"stem": "Which of the following is the primary cause of periodontal disease?",
"opts": [
"Plaque",
"Vitamin deficiency",
"Occlusal trauma",
"Systemic disease"
]
},
{
"n": 22,
"stem": "A successful infraorbital nerve block will produce anaesthesia of the",
"opts": [
"Maxillary anterior teeth",
"Maxillary anterior teeth and labial gingiva",
"Maxillary anterior teeth , labial gingiva and upper lip",
"Maxillary anterior teeth , labial gingiva, upper lip and anterior hard palate"
]
},
{
"n": 23,
"stem": "In a patient with a normal healthy mouth, you would expect the mucosa covering the alveolar process supporting the mandibular teeth to be",
"opts": [
"light pink in colour on both sides of the mucogingigival junction",
"light pink below the mucogingival junction and red above it",
"red below the mucogingival junction and light pink above it",
"red on both sides of the mucogingival junction"
]
},
{
"n": 24,
"stem": "Skin over the prominence of the cheek is supplied by",
"opts": [
"Zygomaticofacial",
"Zygomaticotemporal",
"Auriculotemporal",
"Infra trochlear"
]
},
{
"n": 25,
"stem": "The most common clinical sign of occlusal trauma is",
"opts": [
"Cracks on enamel",
"Abrasion of teeth",
"Mobility of teeth",
"Wear facets"
]
},
{
"n": 26,
"stem": "The frequency of bacteremia is highest with",
"opts": [
"Root canal therapy",
"Pulpectomy",
"Extractions",
"Scaling"
]
},
{
"n": 27,
"stem": "House and Brackmann test is used to evaluate the function of",
"opts": [
"Facial nerve",
"Hypoglossal nerve",
"Trigeminal nerve",
"Trochlear nerve"
]
},
{
"n": 28,
"stem": "A 4-year-old child has a normal complement of primary teeth, but they are grey and exhibit extensive occlusal and incisal wear. Radiographic examination indicates extensive deposits of secondary dentin in these teeth. Most likely this condition is",
"opts": [
"Neonatal hypoplasia",
"Amelogenesis imperfecta",
"Cleidocranial dysplasia",
"Dentinogenesis imperfecta"
]
},
{
"n": 29,
"stem": "Carbohydrates ingested in excess are stored in the body as",
"opts": [
"Glycogen",
"Triglycerides",
"Glucose",
"Protein"
]
},
{
"n": 30,
"stem": "A patient with fever for the last 15 days is suspected of suffering from typhoid. Which of the following tests will confirm the diagnosis?",
"opts": [
"Blood culture",
"Widal’s test",
"Stool culture",
"Urine culture"
]
}
]"""

FIX = {
    23: {"opts": ["light pink in colour on both sides of the mucogingival junction", "light pink below the mucogingival junction and red above it",
                  "red below the mucogingival junction and light pink above it", "red on both sides of the mucogingival junction"]},
}

KEY = {
    2: ("a", "Vitamin A derivatives (retinoids such as all-trans retinoic acid) are used in cancer treatment, e.g. acute promyelocytic leukaemia."),
    3: ("c", "Good wetting means the adhesive spreads on the surface: a low contact angle."),
    4: ("d", "Above about 130-200 °C the hemihydrate loses its remaining water and becomes anhydrite, CaSO4."),
    5: ("b", "A bulla is a fluid-filled blister larger than about 5 mm; a vesicle is smaller."),
    8: ("b", "Aspirin given to children with viral illness is linked with Reye syndrome."),
    10: ("b", "In the cap stage the inner enamel epithelium (columnar) and outer enamel epithelium (cuboidal) differ - so b is incorrect."),
    11: ("b", "The upper lip forms from the two maxillary processes and the merged medial nasal processes (philtrum)."),
    12: ("b", "Secretory IgA is made locally by plasma cells in mucosa and protects mucosal surfaces."),
    13: ("a", "Dentinal hypersensitivity peaks around 20-40 years, so 'least between 20-30 years' is wrong."),
    15: ("d", "Autoclaving (steam under pressure) at 134 °C for about 3 minutes is the recommended cycle."),
    16: ("b", "An unrepresentative (biased) sample should not be used to generalise to the population."),
    17: ("c", "Warfarin is monitored with the prothrombin time (INR)."),
    18: ("c", "The mental nerve supplies the labial mucosa and gingiva of the lower anterior teeth and the lower lip."),
    19: ("d", "Left lateral position relieves pressure of the uterus on the inferior vena cava (supine hypotension)."),
    20: ("c", "Polydipsia, polyphagia, nocturia and periodontal breakdown suggest diabetes mellitus."),
    21: ("a", "Dental plaque (bacterial biofilm) is the primary cause; the others are modifying factors."),
    22: ("c", "Infraorbital block numbs maxillary incisors and canine, labial gingiva, upper lip and lateral nose - not the palate."),
    23: ("c", "In the mandible the attached gingiva is above the mucogingival junction (pink) and the alveolar mucosa below it (red)."),
    24: ("a", "The zygomaticofacial nerve supplies the skin over the prominence of the cheek."),
    25: ("c", "Increasing tooth mobility is the most common clinical sign of trauma from occlusion."),
    26: ("c", "Tooth extraction gives the highest frequency of bacteraemia among these procedures."),
    27: ("a", "The House-Brackmann scale grades facial nerve function."),
    28: ("d", "Grey-blue, rapidly worn primary teeth with obliterated pulps (excess dentine) = dentinogenesis imperfecta."),
}

T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "The setting reaction of zinc phosphate cement is",
            ["an acid-base reaction", "an addition polymerisation", "a chelation reaction with eugenol", "a free-radical polymerisation"],
            "a", "Phosphoric acid reacts with zinc oxide (acid-base, exothermic) to form a zinc phosphate matrix."),
    new_mcq(2, T, "Compared with microfilled composites, hybrid composites have",
            ["higher filler content and greater strength", "lower filler content and lower strength", "no inorganic filler", "greater polymerisation shrinkage because of less filler"],
            "a", "Hybrids mix fine and microfine fillers, giving high filler loading and strength; microfills polish best but are weaker."),
    new_mcq(3, T, "5% sodium fluoride varnish contains fluoride at about",
            ["1,000 ppm", "5,000 ppm", "12,300 ppm", "22,600 ppm"],
            "d", "5% NaF varnish = 2.26% fluoride = 22,600 ppm (1.23% APF gel is 12,300 ppm)."),
    new_mcq(4, T, "Under the international (ISO 32) colour code for medical gas cylinders, nitrous oxide cylinders are coloured",
            ["blue", "black", "white", "grey"], "a", "Nitrous oxide is blue (oxygen white, medical air white/black, CO2 grey)."),
    new_mcq(5, T, "The storage form of glucose in the liver and skeletal muscle is",
            ["glycogen", "starch", "cellulose", "lactose"], "a", "Animals store glucose as glycogen; starch and cellulose are plant polysaccharides."),
    new_mcq(6, T, "Typhoid (enteric) fever is caused by",
            ["Salmonella Typhi", "Shigella dysenteriae", "Vibrio cholerae", "Escherichia coli"], "a", "Salmonella enterica serovar Typhi causes typhoid fever."),
    saq(1, T, """Answer the following about dental caries and the factors that cause it.
a) What do you mean by dental caries? (1 mark)
b) Name the main bacterial species most commonly associated with the initiation and progression of caries. (2 marks)
c) Draw a labelled Keyes diagram to show how different factors interplay to form dental caries. (2 marks)""",
        [("a) Definition: microbial disease of the calcified tissues of teeth - demineralisation of the inorganic part and breakdown of the organic part by acids from bacterial fermentation of carbohydrates", 1),
         ("b) Streptococcus mutans (and S. sobrinus) - initiation; Lactobacilli - progression into dentine/cavitated lesions; Actinomyces - root caries", 2),
         ("c) Three overlapping circles: host (tooth, saliva), microflora (plaque bacteria), substrate (diet, sugars); caries in the common overlap; time added (Newbrun)", 2)],
        """a) Dental caries is a multifactorial, microbial disease of the calcified tissues of the teeth in which acids produced by plaque bacteria fermenting dietary carbohydrates demineralise the inorganic part and then break down the organic part of the tooth, leading to cavitation.
b) Mutans streptococci (Streptococcus mutans, S. sobrinus) are linked with the initiation of caries on enamel; lactobacilli are linked with progression and deep dentinal (cavitated) caries; Actinomyces species are associated with root-surface caries.
c) Keyes diagram: three overlapping circles labelled HOST (tooth and saliva), MICROFLORA (cariogenic plaque bacteria) and SUBSTRATE (fermentable carbohydrates in the diet); the shaded central area where all three overlap is labelled CARIES. Newbrun added a fourth factor, TIME, often drawn as a fourth circle or an arrow around the three. Caries occurs only when all factors act together over time."""),
    saq(2, T, """Define or explain the following terms.
a) Ductility (1 mark)
b) Malleability (1 mark)
c) Anchorage (1 mark)
d) Major connector (1 mark)
e) Anaphylactic reaction (1 mark)""",
        [("a) Ductility: ability of a material to be drawn into a wire under tensile stress without fracture (permanent deformation in tension)", 1),
         ("b) Malleability: ability to be hammered or rolled into thin sheets under compressive stress without fracture", 1),
         ("c) Anchorage (orthodontics): resistance to unwanted tooth movement - the source of resistance to the reaction force of an appliance", 1),
         ("d) Major connector: rigid part of a removable partial denture joining the components on one side of the arch to the other (e.g. palatal strap, lingual bar)", 1),
         ("e) Anaphylactic reaction: acute, life-threatening type I (IgE-mediated) hypersensitivity reaction with mast-cell release causing bronchospasm, hypotension, urticaria, angioedema", 1)],
        """a) Ductility: the ability of a material to undergo large permanent deformation under tensile load, i.e. to be drawn into a wire, before it fractures (gold is the most ductile metal).
b) Malleability: the ability of a material to undergo permanent deformation under compression, i.e. to be hammered or rolled into thin sheets, without rupture (gold, then silver).
c) Anchorage: in orthodontics, the resistance to unwanted tooth movement; the teeth, palate, head or implants that provide the reaction force so that only the planned teeth move (simple, reciprocal, intra-oral, extra-oral, absolute anchorage with mini-implants).
d) Major connector: the rigid unit of a removable partial denture that joins the parts of the denture on one side of the arch to those on the other side, to which all other parts are attached directly or indirectly (e.g. palatal plate or strap, lingual bar, lingual plate).
e) Anaphylactic reaction: a sudden, severe, potentially fatal systemic type I hypersensitivity reaction in which an allergen (e.g. penicillin, latex) cross-links IgE on mast cells and basophils, releasing histamine and other mediators; it causes urticaria, angioedema, bronchospasm and hypotension, and is treated with intramuscular adrenaline 0.5 mg (1:1,000) in adults, oxygen and airway support."""),
    saq(3, T, """Answer the following on fractures.
a) Define fracture. (1 mark)
b) Briefly describe the various Le Fort maxillofacial fractures. (4 marks)""",
        [("a) Fracture: a break in the continuity of a bone (or tooth), complete or incomplete", 1),
         ("b) Le Fort I: horizontal, above the apices through the floor of nose, maxillary sinus and pterygoid plates - floating palate", 1.5),
         ("b) Le Fort II: pyramidal, through nasal bones, medial orbital wall, orbital floor, infraorbital rim, zygomaticomaxillary suture, pterygoid plates", 1.5),
         ("b) Le Fort III: craniofacial dysjunction through nasofrontal suture, orbits and zygomatic arches; signs (mobility, dish face, CSF rhinorrhoea, circumorbital bruising)", 1)],
        """a) A fracture is a break in the continuity of a bone (or of a tooth), which may be complete or incomplete, simple or compound, caused by trauma or by pathology.
b) Le Fort fractures are the classical patterns of midface (maxillary) fracture, all passing through the pterygoid plates:
Le Fort I (low level, horizontal, Guérin): runs above the root apices, through the lower nasal septum, the lateral and medial walls of the maxillary sinus and the pterygoid plates, separating the tooth-bearing maxilla and palate ("floating palate"); signs - mobile upper dentition, malocclusion, haematoma in the buccal sulcus (Guérin sign).
Le Fort II (pyramidal): runs through the nasal bones, frontal process of the maxilla, medial orbital wall, orbital floor, infraorbital rim near the zygomaticomaxillary suture, lateral maxillary wall and pterygoid plates; the central midface moves as a pyramid ("floating maxilla"); signs - circumorbital bruising, step at the infraorbital margin, paraesthesia of the infraorbital nerve, anterior open bite, possible CSF rhinorrhoea.
Le Fort III (high level, craniofacial dysjunction): runs through the nasofrontal suture, medial orbital wall, orbital floor, lateral orbital wall (frontozygomatic suture) and zygomatic arch, separating the whole facial skeleton from the cranial base ("floating face"); signs - elongated "dish face", gross oedema, bilateral black eyes, CSF rhinorrhoea, mobility of the whole midface.
Fractures may be unilateral, bilateral or mixed levels; management is airway first, then reduction and fixation (mini-plates, IMF)."""),
    saq(4, T, """You frequently see green stains on children's teeth.
a) What causes these stains? (1 mark)
b) What is their significance in relation to caries, and how can you differentiate between extrinsic and intrinsic stains? (4 marks)""",
        [("a) Chromogenic (fluorescent) bacteria and fungi (e.g. Penicillium, Aspergillus) in plaque/remnants of Nasmyth's membrane, with poor oral hygiene; also blood pigment breakdown", 1),
         ("b) Significance: usually on the cervical third of labial surfaces of maxillary anterior teeth; enamel under the stain is often decalcified/rough - higher caries risk, a sign of poor oral hygiene", 2),
         ("b) Extrinsic: on the surface, removable by scaling/polishing, from external sources; intrinsic: within the tooth structure, not removed by polishing (fluorosis, tetracycline, pulp necrosis, dentinogenesis imperfecta) - needs bleaching/veneers", 2)],
        """a) Green stain is an extrinsic stain seen mostly in children with poor oral hygiene. It is caused by chromogenic (fluorescent) bacteria and fungi such as Penicillium and Aspergillus species in the plaque, often retained on remnants of the primary enamel cuticle (Nasmyth's membrane); breakdown of haemoglobin from bleeding gingiva may add to it.
b) Significance: it usually lies on the cervical third of the labial surfaces of the maxillary anterior teeth; the enamel beneath it is often demineralised and rough, so it marks a higher caries risk and poor plaque control; it should be removed carefully (without damaging the softened enamel), followed by fluoride application and oral hygiene instruction.
Extrinsic stains lie on the tooth surface or in the pellicle, come from outside sources (bacteria, tea, coffee, tobacco, chlorhexidine, iron), and are removed by scaling and polishing. Intrinsic stains lie within the enamel or dentine, come from developmental or systemic causes (fluorosis, tetracycline, amelogenesis or dentinogenesis imperfecta) or from inside the tooth (pulp necrosis, haemorrhage, root canal materials); they are not removed by polishing and need bleaching (external or internal), microabrasion, veneers or crowns. Examination after prophylaxis, the site and pattern, and the history help to tell them apart."""),
]

C1 = """Case 1
A patient comes to the dental clinic wanting the aesthetics and function of his mouth restored; his mouth is badly deteriorated because of a long history of careless oral hygiene. He has consulted many dentists but refused their treatment plans, insisting on replacing his missing teeth with fixed partial dentures (FPD) and crowning the deteriorated teeth. On examination (FDI notation): 18, 28, 46 and 45 are missing; wear facets on 23, 24, 34, 35; deep pockets around 16, 26, 36, 47; 21 and 23 are discoloured; 11, 13 and 22 are endodontically treated."""
Q += case("dental2016", 1, T, C1, items=[
    ("(i) State the chief complaint(s) of this patient. (1)\n(ii) What is the recommended method to brush periodontally diseased teeth? (1)\n(iii) What other brushing methods could be recommended to patients? (4)", 6,
     [("(i) Wants aesthetics and function restored: replacement of missing teeth with FPD and crowns for deteriorated teeth", 1),
      ("(ii) Modified Bass (sulcular) technique with a soft brush", 1),
      ("(iii) Any four with indications: Stillman / modified Stillman, Charters, roll (rolling stroke), Fones (circular - children), horizontal scrub, vertical (Leonard), plus interdental aids", 4)],
     """(i) Chief complaint: poor appearance and difficulty in chewing - he wants his missing teeth replaced with fixed bridges (FPD) and his damaged teeth crowned.
(ii) For periodontally diseased teeth the modified Bass (sulcular) technique with a soft multitufted brush is recommended: bristles at 45° to the long axis, directed into the gingival sulcus, short vibratory strokes, then a sweep towards the occlusal surface.
(iii) Other methods: Stillman and modified Stillman (gingival massage, recession areas); Charters (bristles towards the occlusal surface - for interdental spaces, bridges and after periodontal surgery); roll (rolling stroke) technique for healthy gingiva; Fones (circular) technique for young children; vertical (Leonard) and horizontal scrub methods for simple use; with interdental brushes, floss and single-tufted brushes for bridges and furcations."""),
    ("(iv) How can you assess the effectiveness of oral hygiene in patients? (2)\n(v) Mention some adverse effects of adopting improper brushing methods. (4)", 6,
     [("(iv) Disclosing agents and plaque indices (O'Leary plaque control record, Silness-Löe plaque index, OHI-S), gingival and bleeding indices at recall", 2),
      ("(v) Gingival recession and clefts/festoons, cervical abrasion (V-shaped notches), dentine hypersensitivity, gingival laceration/ulceration, plaque left behind (caries, gingivitis)", 4)],
     """(iv) Use disclosing solution or tablets to show plaque and record it with an index - O'Leary plaque control record (aim below 10-20%), Silness and Löe plaque index, Greene and Vermillion OHI-S - together with gingival and bleeding-on-probing indices; compare scores at each recall visit and watch the patient brush.
(v) Adverse effects: gingival recession, Stillman's clefts and McCall's festoons; traumatic gingival ulcers and lacerations; cervical toothbrush abrasion (V-shaped notches, especially on canines and premolars); dentine hypersensitivity; wear of restorations; and, with ineffective brushing, persistent plaque causing caries, gingivitis and periodontitis."""),
    ("(vi) Enumerate the functions of the different types of permanent teeth. (5)", 5,
     [("Incisors: cutting/incising food, aesthetics, phonetics (f, v, th), lip support, guidance", 1.5), ("Canines: tearing, canine guidance (protects posterior teeth in lateral movements), facial contour, anchorage", 1.5),
      ("Premolars: holding/tearing and assisting molars in crushing, support of facial height, cheek support", 1), ("Molars: grinding/chewing, main support of the vertical dimension of occlusion", 1)],
     """Incisors: cut (incise) food; give aesthetics and support to the lips; help speech (f, v, th sounds); provide anterior (incisal) guidance in protrusion.
Canines: grasp and tear food; the longest roots give strong anchorage; provide canine guidance that disoccludes the posterior teeth in lateral movements; support the corner of the mouth and facial contour (canine eminence).
Premolars: hold and tear food and help the molars crush it; maintain the vertical dimension and support the cheeks; aesthetics in the smile line.
Molars: main grinding and chewing teeth; maintain the vertical dimension of occlusion and support the face; keep the arch stable (first molar is the key to occlusion)."""),
    ("(vii) Define attachment loss. What are the risk factors for tooth loss in adults? (1+3)\n(viii) Mention the normal pocket (sulcus) depth and the pocket depths for the diseased periodontium. (3)", 7,
     [("(vii) Attachment loss: loss of periodontal connective tissue attachment measured from the cemento-enamel junction to the base of the pocket", 1),
      ("(vii) Risk factors: caries, periodontitis, smoking/tobacco, diabetes, poor oral hygiene, age, low income/education and access to care, trauma, prosthetic and restorative failures", 3),
      ("(viii) Normal sulcus 1-3 mm (histologic ~0.5-2 mm); pocket > 3 mm is pathological: 4-5 mm moderate, ≥ 6 mm deep; pseudo vs true pockets", 3)],
     """(vii) Clinical attachment loss is the loss of the periodontal ligament and connective tissue attachment from the root surface, measured with a probe as the distance from the cemento-enamel junction to the base of the pocket (pocket depth + recession).
Risk factors for tooth loss in adults: dental caries and its sequelae; periodontitis; tobacco smoking and chewing; diabetes mellitus and other systemic disease; poor oral hygiene and irregular dental visits; increasing age; low socio-economic status and poor access to care; trauma; failed restorations, root fractures and failed root canal treatment.
(viii) Normal gingival sulcus: about 1-3 mm on probing (histologically about 0.5-2 mm). A probing depth above 3 mm with apical migration of the junctional epithelium is a periodontal pocket: about 4-5 mm moderate (early/moderate periodontitis) and 6 mm or more deep (advanced periodontitis). A gingival (pseudo) pocket is deepened by gingival enlargement without attachment loss."""),
    ("(ix) What are the possible causes of tooth discolouration? How would you treat discolouration arising from within the tooth? (4+3)", 7,
     [("Extrinsic causes: tea, coffee, tobacco, chlorhexidine, chromogenic bacteria, iron", 1),
      ("Intrinsic causes: pulp necrosis/haemorrhage, root canal materials and restorations (amalgam), fluorosis, tetracycline, amelogenesis/dentinogenesis imperfecta, ageing, trauma, internal resorption", 3),
      ("Treatment of intrinsic discolouration: internal (walking) bleaching of root-filled teeth (sodium perborate/hydrogen peroxide with a cervical seal), external/vital bleaching, microabrasion/ resin infiltration, composite or porcelain veneers, crowns", 3)],
     """Causes - Extrinsic: tea, coffee, red wine, tobacco and doma (areca nut) use, chlorhexidine, chromogenic bacteria (green, black, orange stains), metallic salts such as iron.
Intrinsic: pulp necrosis or pulp haemorrhage after trauma; materials left in the pulp chamber (sealer, gutta-percha, silver points) and amalgam restorations; calcific metamorphosis; internal resorption (pink spot); fluorosis; tetracycline staining; amelogenesis and dentinogenesis imperfecta; ageing (secondary dentine) and systemic conditions (e.g. neonatal jaundice).
Treatment of discolouration from within the tooth: for root-treated teeth such as 11, 13 and 22, check the root filling, then internal (walking) bleaching - remove the pulp-chamber contents, place a 2 mm cervical barrier (GIC) over the root filling, seal sodium perborate (with water or hydrogen peroxide) in the chamber and renew every few days, then restore with composite; for vital teeth, external (at-home or in-office) bleaching with carbamide or hydrogen peroxide; microabrasion or resin infiltration for superficial defects; composite or porcelain veneers or full crowns when bleaching fails."""),
    ("(x) Classify dental alloys and mention the gold composition (%) in each class. How does this differ from the revised classification of alloys for fixed prosthodontics by the American Dental Association Council on Scientific Affairs? (5)\n(xi) Enumerate the composition of dental ceramic. (3)", 8,
     [("(x) Old ADA Specification No. 5 by hardness: Type I soft (about 83-87% gold), Type II medium (about 77-80%), Type III hard (about 75-78%), Type IV extra-hard (about 65-75%); gold content falls and hardness rises from I to IV", 3),
      ("(x) Revised ADA classification by noble-metal content: high noble (≥ 60% noble, ≥ 40% gold), noble (≥ 25% noble, no gold minimum), predominantly base metal (< 25% noble); titanium separate", 2),
      ("(xi) Feldspar (75-85%), quartz/silica (12-22%), kaolin (0-5%), glass modifiers/fluxes (Na2O, K2O, borax), opacifiers (ZrO2, SnO2, TiO2), pigments (metal oxides)", 3)],
     """(x) Classical classification of gold casting alloys (ADA Specification No. 5, by hardness and use), with approximate gold content (textbook values differ slightly):
Type I - soft (small inlays, low-stress areas): about 83-87% gold.
Type II - medium (inlays and onlays): about 77-80% gold.
Type III - hard (crowns, onlays, bridge pontics): about 75-78% gold.
Type IV - extra hard (partial denture frameworks, long-span bridges, clasps): about 65-75% gold.
Gold content falls, and copper, silver, palladium and platinum rise, from Type I to IV, so hardness and strength increase.
The revised ADA (Council on Scientific Affairs) classification for fixed prosthodontics is based on noble-metal content instead of hardness: high noble alloys - at least 60% noble metal (gold + platinum group) with at least 40% gold; noble alloys - at least 25% noble metal with no gold requirement; predominantly base-metal alloys - less than 25% noble metal (Ni-Cr, Co-Cr); titanium and its alloys form a separate group. So the new system is about composition and cost, while the old one was about hardness and use.
(xi) Dental (feldspathic) porcelain: feldspar (potash and soda feldspar, about 75-85%) - forms the glassy matrix and leucite; quartz/silica (about 12-22%) - strengthening filler; kaolin (0-5%) - binder (little in modern porcelain); glass modifiers and fluxes (Na2O, K2O, CaO, borax) - lower the firing temperature; opacifiers (zirconium, tin or titanium oxides); colour pigments (metal oxides: iron, chromium, cobalt, titanium); alumina in aluminous porcelain for strength.""",
     ),
    ("(xii) What is the most advanced method to replace a lost tooth? (2)\n(xiii) How can you prevent the formation of ledges in endodontic practice? (1)\n(xiv) Name some main causes of root canal treatment (RCT) failure. (3)", 6,
     [("(xii) Osseointegrated dental implant with an implant-supported crown (with indications/benefits)", 2),
      ("(xiii) Straight-line access, pre-curved small files, patency, sequential sizes, irrigation/lubrication, no forcing, crown-down/NiTi rotary", 1),
      ("(xiv) Missed canals, poor cleaning/shaping, inadequate obturation, coronal leakage, procedural errors (ledges, perforation, separated instruments), persistent infection (E. faecalis), vertical root fracture, periodontal involvement", 3)],
     """(xii) The most advanced method is a root-form titanium (or zirconia) dental implant that osseointegrates in the jaw and carries an implant-supported crown or bridge; it replaces the root as well as the crown, preserves bone and does not need preparation of neighbouring teeth - suitable here (e.g. for 45, 46) once the periodontal disease is controlled.
(xiii) Ledges are prevented by straight-line access, an accurate working length, pre-curving small stainless-steel files, keeping patency, using files in sequence without skipping sizes, copious irrigation and lubrication, never forcing a file, and crown-down shaping with flexible NiTi instruments.
(xiv) Causes of RCT failure: persistent or new intraradicular infection (e.g. Enterococcus faecalis); missed or untreated canals; inadequate cleaning and shaping; poor obturation (short, overextended, voids); coronal leakage from a poor or delayed coronal restoration; procedural errors - ledges, perforations, separated instruments, zips; vertical root fracture; extraradicular infection or cysts; combined endodontic-periodontal lesions."""),
    ("(xv) Outline your treatment plan for this patient in sequential order. (5)", 5,
     [("Systemic/urgent phase: history, investigations (OPG, IOPAs, vitality tests, periodontal charting), relief of pain, counselling about why FPD alone is not advisable yet", 1),
      ("Hygienic (disease control) phase: OHI and motivation, scaling and root planing (16, 26, 36, 47), caries control, extraction of hopeless teeth; re-evaluation after 4-6 weeks", 1.5),
      ("Corrective phase: periodontal surgery if pockets persist; re-evaluate RCT of 11, 13, 22 (retreat if needed); bleaching of discoloured 21, 23; occlusal analysis and night guard for wear facets", 1.5),
      ("Prosthetic phase: implants or FPD for 45, 46 (44-47 bridge only if abutments are sound), crowns/posts on root-filled teeth; 18, 28 not replaced; maintenance recall every 3 months", 1)],
     """1) Preliminary/systemic phase: full medical and dental history, clinical charting, periodontal chart, OPG and periapical radiographs, vitality tests, study models; relieve any pain; explain to the patient (informed consent) that crowns and bridges on teeth with active periodontal disease will fail, so disease control must come first.
2) Hygienic (phase I) therapy: oral hygiene instruction with modified Bass brushing and interdental aids, motivation; full-mouth scaling and root planing, especially 16, 26, 36 and 47 with deep pockets; treat caries; extract any hopeless teeth; diet and tobacco counselling. Re-evaluate after 4-6 weeks.
3) Corrective (surgical and endodontic) phase: periodontal flap surgery or regenerative procedures where pockets persist; check the root fillings of 11, 13 and 22 and retreat if periapical disease is present; internal bleaching of root-filled discoloured teeth and vital bleaching of 21 and 23 (after checking vitality); occlusal analysis of the wear facets on 23, 24, 34, 35 and an occlusal splint/night guard if bruxism.
4) Restorative/prosthetic phase: post-and-core and crowns for the weakened root-filled anterior teeth; replace 45 and 46 with implant-supported crowns (preferred) or an FPD if the abutments are periodontally sound; 18 and 28 need no replacement.
5) Maintenance phase: supportive periodontal therapy and recall every 3 months, reinforcement of oral hygiene, check restorations and occlusion."""),
])

C2 = """Case 2
A 74-year-old woman has been directed by the receptionist to the oral surgery clinic for the diagnosis and treatment of an ulcerated, irregularly shaped fungating mass on the left palate and alveolar ridge involving the upper vestibule. The lesion has been mostly painless, has been present for the past several months and has been expanding slowly. Your oral surgeon is on leave and you must manage this case."""
Q += case("dental2016", 2, T, C2, items=[
    ("(i) How would you proceed to examine this patient before reaching a diagnosis? (3)\n(ii) What is the differential diagnosis of such a case? (5)", 8,
     [("(i) History (onset, duration, habits - tobacco, doma/betel quid, alcohol, dentures, weight loss, systemic), extra-oral exam (face, lymph nodes, cranial nerves), intra-oral exam (site, size, margins, base, induration, bleeding, teeth mobility), investigations (biopsy, OPG/CT, blood tests)", 3),
      ("(ii) Squamous cell carcinoma; minor salivary gland malignancy (adenoid cystic, mucoepidermoid, polymorphous adenocarcinoma); verrucous carcinoma; lymphoma; malignant melanoma; maxillary sinus carcinoma; deep fungal infection (mucormycosis); granulomatosis with polyangiitis; necrotising sialometaplasia; tuberculous ulcer", 5)],
     """(i) Examination: take a full history - onset, duration and growth of the swelling, pain, bleeding, numbness, loose teeth, ill-fitting denture, nasal blockage or discharge, weight loss; habits (tobacco smoking or chewing, doma/betel quid, alcohol); medical history. Extra-oral examination: facial asymmetry, skin, eyes, cranial nerves (infraorbital paraesthesia) and palpation of the submandibular and cervical lymph nodes (size, consistency, fixity). Intra-oral examination: site, size, shape, colour, surface, margins (everted, rolled), base (indurated), fixity, bleeding on touch, mobility of adjacent teeth and extension to the vestibule and sinus. Investigations: incisional biopsy for histopathology; OPG, CT or MRI of the maxilla and neck; chest radiograph; blood tests (haemogram, sugar, viral markers before surgery).
(ii) Differential diagnosis: squamous cell carcinoma of the maxillary alveolus/palate (most likely); minor salivary gland malignancy (adenoid cystic carcinoma, mucoepidermoid carcinoma, polymorphous adenocarcinoma); verrucous carcinoma; non-Hodgkin lymphoma; mucosal malignant melanoma; carcinoma of the maxillary sinus extending into the mouth; deep fungal infection such as mucormycosis or aspergillosis; granulomatosis with polyangiitis; necrotising sialometaplasia; tuberculous ulcer."""),
    ("(iii) What is the clinical presentation of such a lesion? (5)\n(iv) What is your final diagnosis of this lesion? (2)", 7,
     [("(iii) Painless at first, non-healing ulcer or exophytic fungating/cauliflower mass, red-white areas, rolled everted margins, indurated base, bleeds on touch, fixed; loose teeth, ill-fitting denture, paraesthesia, nasal signs; enlarged hard fixed nodes; late pain, trismus, weight loss", 5),
      ("(iv) Squamous cell carcinoma of the left maxillary alveolus and palate (provisional, to be confirmed by biopsy)", 2)],
     """(iii) Oral squamous cell carcinoma usually presents in an older person as a painless (early) non-healing ulcer or an exophytic fungating, cauliflower-like or verrucous mass with red and white areas; the ulcer has raised, rolled and everted margins and an indurated base, bleeds easily and is fixed to the underlying bone. On the alveolus it causes loosening of teeth, non-healing sockets and an ill-fitting denture; spread to the maxilla and sinus causes nasal obstruction, bleeding or infraorbital numbness. Regional lymph nodes become hard, painless and later fixed. Late features are pain, trismus, difficulty in eating, foul smell and weight loss.
(iv) Final (provisional) diagnosis: squamous cell carcinoma of the left maxillary alveolus and palate - to be confirmed by incisional biopsy and histopathology (a minor salivary gland malignancy is the main alternative)."""),
    ("(v) Which lymphatic drainage is affected by such a lesion? (2)\n(vi) What are the implicated causative factors for such a fungating growth? (4)\n(vii) Name the possible virus that could be linked to such a lesion. (2)", 8,
     [("(v) Submandibular nodes (and buccal/facial), upper deep cervical (jugulodigastric) nodes; retropharyngeal nodes from the posterior palate", 2),
      ("(vi) Tobacco (smoking and chewing), areca nut/betel quid (doma), alcohol (synergy), chronic irritation (sharp teeth, dentures), poor oral hygiene, nutritional deficiency (iron, vitamins A, C), immunosuppression, potentially malignant disorders (leukoplakia, erythroplakia, OSMF), HPV, ageing", 4),
      ("(vii) Human papillomavirus (HPV 16, 18); also Epstein-Barr virus (lymphoma, nasopharyngeal carcinoma)", 2)],
     """(v) The upper alveolus and palate drain mainly to the submandibular lymph nodes (via facial/buccal nodes) and on to the upper deep cervical nodes (jugulodigastric); the posterior palate also drains to the retropharyngeal nodes. Bilateral spread is possible from midline palatal lesions.
(vi) Causative and risk factors: tobacco in any form (smoking, chewing, khaini); areca nut and betel quid (doma) chewing, especially with tobacco; alcohol (acts with tobacco); chronic mechanical irritation from sharp teeth or ill-fitting dentures; poor oral hygiene; nutritional deficiencies (iron, vitamins A, C, E); immunosuppression; human papillomavirus infection; potentially malignant disorders such as leukoplakia, erythroplakia and oral submucous fibrosis; advancing age.
(vii) Human papillomavirus, especially high-risk types HPV 16 and 18 (strongest link with oropharyngeal cancer); Epstein-Barr virus is linked with lymphomas and nasopharyngeal carcinoma that can present in the palate."""),
    ("(viii) Define biopsy. What are its types? (1+5)", 6,
     [("Biopsy: removal of living tissue from the body for microscopic (histopathological) diagnosis", 1),
      ("Types: incisional, excisional, punch, aspiration (FNAC), core needle (Tru-cut), brush/exfoliative cytology, frozen section, open/surgical; with indications", 5)],
     """Biopsy is the removal of a piece of living tissue from the body for microscopic (histopathological) examination to establish a diagnosis.
Types: incisional biopsy - a representative wedge from the edge of a large lesion including normal tissue (the choice for this suspected malignancy); excisional biopsy - removal of the whole small lesion with a margin; punch biopsy - a circular core with a punch; fine-needle aspiration cytology (FNAC) - for lymph nodes and deep swellings; core-needle (Tru-cut) biopsy - a cylinder of tissue from deep masses; brush (exfoliative) cytology - screening of surface cells; frozen section - rapid diagnosis during surgery to check margins; open (surgical) biopsy of deep lesions or nodes."""),
    ("(ix) What is the difference between a lump and neoplasia? (6)", 6,
     [("Lump: a clinical, descriptive term for any localised swelling - inflammatory, cystic, hyperplastic, traumatic or neoplastic", 2),
      ("Neoplasia: abnormal mass of tissue whose growth is excessive, uncoordinated and persists after the stimulus stops (autonomous, monoclonal), benign or malignant", 2),
      ("Differences: cause, growth pattern, persistence, histology, behaviour (invasion/metastasis); every neoplasm is a lump but not every lump is a neoplasm; examples", 2)],
     """A lump is a clinical, descriptive term for any localised swelling or mass found on examination. It does not imply a cause: it may be inflammatory (abscess, granuloma), cystic (mucocele, odontogenic cyst), hyperplastic or reactive (fibrous epulis, pyogenic granuloma, denture hyperplasia), traumatic (haematoma), developmental (torus) or neoplastic. Many lumps regress when the cause is removed.
Neoplasia (a neoplasm, tumour) is a pathological term for an abnormal mass of tissue whose growth exceeds and is not coordinated with that of normal tissue and continues in the same excessive manner after the stimulus that caused it has stopped (Willis). It is autonomous and usually monoclonal, arising from genetic changes; it may be benign (slow, encapsulated, no spread - e.g. pleomorphic adenoma) or malignant (invasive, may metastasise - e.g. squamous cell carcinoma).
So every neoplasm presents as a lump, but not every lump is a neoplasm; the distinction is made by history, behaviour and, finally, histopathology (biopsy)."""),
    ("(x) What are the common sites for oral malignancy? (5)", 5,
     [("Lateral border and ventral surface of the tongue (most common in the West), floor of the mouth", 2),
      ("Buccal mucosa and gingivobuccal sulcus (commonest where tobacco/areca quid is chewed), lower lip vermilion, alveolar ridge/gingiva, retromolar trigone, soft palate", 3)],
     """Common sites of oral cancer: lateral border and ventral surface of the tongue (the commonest site in Western countries); floor of the mouth; buccal mucosa and gingivobuccal sulcus (the commonest site in South Asian populations who keep a tobacco or areca-nut quid in the cheek); lower lip vermilion (sun exposure, pipe smoking); gingiva and alveolar ridge (upper and lower); retromolar trigone; soft palate and the oropharynx (HPV-related). The dorsum of the tongue and hard palate are less common sites."""),
    ("(xi) Define ulcer. What are the common recurrent ulcers of the mouth? (5)", 5,
     [("Ulcer: a break in the continuity of the epithelium exposing the underlying connective tissue", 1),
      ("Recurrent aphthous stomatitis - minor, major, herpetiform (features)", 2),
      ("Recurrent herpes simplex (herpes labialis, intra-oral on keratinised mucosa), Behçet's disease, erythema multiforme, recurrent traumatic ulcers, ulcers with systemic disease (Crohn's, coeliac, haematinic deficiency)", 2)],
     """An ulcer is a breach in the continuity of the epithelium (covering or lining) that exposes the underlying connective tissue, usually with inflammation; an erosion is a partial-thickness loss.
Common recurrent oral ulcers: recurrent aphthous stomatitis - minor aphthae (under 10 mm, heal in 1-2 weeks without scarring, non-keratinised mucosa), major aphthae (over 10 mm, deep, last weeks and scar) and herpetiform ulceration (crops of many 1-2 mm ulcers); recurrent herpes simplex infection (herpes labialis on the lip, intra-oral recurrent herpes on keratinised mucosa such as the palate and attached gingiva); Behçet's disease (oral, genital and eye lesions); erythema multiforme; recurrent traumatic ulcers; and aphthous-like ulcers with systemic disease (iron, folate or B12 deficiency, coeliac disease, Crohn's disease, HIV)."""),
    ("(xii) How would you manage/treat this case? (5)", 5,
     [("Explain and counsel; urgent incisional biopsy under LA; refer to oral and maxillofacial/head-and-neck oncology team (multidisciplinary)", 1.5),
      ("Staging: CT/MRI of maxilla and neck, chest imaging; TNM staging; fitness for surgery", 1),
      ("Treatment: surgical resection (partial/subtotal maxillectomy with clear margins) with neck dissection as indicated; obturator or reconstruction; adjuvant radiotherapy or chemoradiotherapy for advanced disease", 1.5),
      ("Supportive and follow-up: pre-radiotherapy dental care, stop tobacco/areca, nutrition, pain control, palliative care if inoperable, regular review for recurrence", 1)],
     """1) Explain the findings sensitively to the patient and family and obtain consent; do not delay.
2) Take an incisional biopsy under local anaesthesia from the margin of the lesion (avoiding the necrotic centre) and send it for histopathology; arrange FNAC of any palpable neck node.
3) Refer urgently to the oral and maxillofacial / head-and-neck oncology team; plan in a multidisciplinary meeting (surgeon, oncologist, radiologist, pathologist, prosthodontist).
4) Staging: CT or MRI of the maxilla, sinuses and neck, chest imaging, blood tests; TNM staging and assessment of fitness for surgery at age 74.
5) Treatment for squamous cell carcinoma: surgical resection with clear margins (partial or subtotal maxillectomy) with neck dissection when nodes are involved or at risk; rehabilitation with a surgical obturator or flap reconstruction; post-operative radiotherapy or chemoradiotherapy for advanced or high-risk disease. Before radiotherapy, extract teeth with poor prognosis and start fluoride care to prevent osteoradionecrosis and radiation caries.
6) Supportive care: stop tobacco, areca nut and alcohol; nutrition support; pain control; palliative care if the disease is not curable.
7) Follow-up: regular review (every 1-3 months in the first two years) for recurrence and new primary tumours."""),
])

for q in Q:
    if q.get("key") == "C1Q6":
        q["issues"] = list(q.get("issues", [])) + ["FLAGGED: gold content of Type I-IV casting golds given as textbook ranges (sources differ) - dental expert to confirm. ADA noble-metal classification checked: ANSI/ADA Specification No. 5 preview (https://webstore.ansi.org/preview-pages/ADA/preview_ANSI+ADA+Specification+No.+5-1997.pdf)."]
    if q.get("key") == "C2Q2":
        q["issues"] = list(q.get("issues", [])) + ["FLAGGED: provisional diagnosis (squamous cell carcinoma; minor salivary gland malignancy also possible) - dental expert to confirm the expected answer."]
    if q["type"] != "mcq":
        q["issues"] = list(q.get("issues", [])) + ["Model answers written by Claude: please check before publishing."]
