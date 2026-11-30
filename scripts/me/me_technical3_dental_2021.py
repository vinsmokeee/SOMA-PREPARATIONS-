"""ME Technical Paper III (Subject Specialisation Paper), Dental Surgery (Dentistry), BCSE 2021 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2025 Dental Surgery paper (the latest), so it is ADDED to the pattern (no re-layout needed:
30 MCQ, 4 short answers x 5, Case I or Case II x 50).
MUCH OF THIS PAPER IS REPEATED IN THE 2022, 2023 AND 2025 DENTAL PAPERS - recorded as 2021 appearances, not loaded again
and not padded with invented questions:
  MCQ 2 (compomers = 2022 MCQ 27), MCQ 3 (sialolith x-ray = 2022 MCQ 28, options reordered), MCQ 4 (ADA = 2023 MCQ 2),
  MCQ 6 (anaphylaxis drugs = 2023 MCQ 3), MCQ 7 (penicillin allergy = 2023 MCQ 4), MCQ 12 (drug safe in pregnancy =
  2023 MCQ 8), MCQ 13 (parotid duct = 2022 MCQ 10; same question, 2021 options include Stenson's duct), MCQ 15 (commonest
  odontogenic cyst = 2023 MCQ 10), MCQ 21 (earliest evidence of caries = 2023 MCQ 13), MCQ 27 (thinnest oral epithelium
  = 2023 MCQ 17); short answer 1 (morsicatio buccarum, 1+2+2 = 2025 short answer 1, also 2023 short answer 1 c));
  short answer 4 (removable orthodontics, 2+1+1+1 = 2023 short answer 3, same parts and marks); Case I (69-year-old man,
  lip blisters after a topical cream = 2023 Case I, the same five questions) and Case II (fainting after LA before
  extracting 47 = 2023 Case II, the same twelve questions).
  So only 20 MCQs and 2 short answers are loaded; Section B has nothing new.
Kept as new material (similar topics only): short answer 2 is tooth concussion (2023 asked avulsion); MCQ 9 asks for a
herpes drug (2023 asked an oral antifungal); MCQ 14 asks about TB nodes (2022 lymphoma, 2023 acute infection); MCQ 16
asks about abrasion (2023 erosion).
Fixed: MCQs 20 and 24 had page text stuck to option d; short answer 2 given a lead-in line and parts a), b).
Figure: short answer 3 clinical photograph of the tongue, public/papers/me/tech3-dent-2021-tongue.png (extracted from the
paper). The paper does not name the condition; the model answer reads it as a fissured tongue with red depapillated
areas - an expert should confirm.
Replaced by new MCQs (marked new): 1 (latest COVID-19 variant - out of date), 8 (NSAID not available "in our hospitals" -
Bhutan stock could not be confirmed), 10 (infective endocarditis organism - streptococci vs staphylococci, sources differ;
same decision as 2022/2023), 11 (serial extraction timing - two options defensible, as in 2022), 20 (deep veins of the
face - maxillary and retromandibular both classed as deep by different sources), 22 (surface enamel fluoride with age -
sources differ, as in 2023), 25 (treatment of fluorosis - "all of the above" includes root canal treatment, so no single
right answer), 28 (magnesium in blood - sources differ, as in 2023), 30 (longest-lived blood element - memory lymphocytes
outlive red cells, as in 2023).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Dental Surgery): BCSE 2021, batch 1"
GROUP_TAG = "dental2021"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "dental-surgery"
ADDS_TO_PAPER = True  # 2025 is the latest Dental Surgery paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2021 Main Examination, Technical Paper III, Dentistry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Dental Surgery"

MCQ = r"""[
 {
  "n": 1,
  "stem": "The latest strain of covid virus in the world now is:",
  "opts": [
   "SARs nCoV",
   "Delta",
   "Lamda",
   "Mu"
  ]
 },
 {
  "n": 2,
  "stem": "Compomer restorative materials are",
  "opts": [
   "glass ionomer with polymer components.",
   "composite resin for cervical restorations only.",
   "miracle mix and glass ionomer cements.",
   "resin systems with fluoride containing glasses."
  ]
 },
 {
  "n": 3,
  "stem": "The x- ray of choice for detection of sialolith in the submandibular salivary gland duct is",
  "opts": [
   "IOPAR",
   "Bitewing x-ray",
   "Occlusal x-ray",
   "None of the above"
  ]
 },
 {
  "n": 4,
  "stem": "If DMFT stands for decayed, missing, filled tooth/teeth, what does ‘ADA’ stand for?",
  "opts": [
   "Asian Dental Association",
   "Australian Dental Association",
   "Austrian Dental Association",
   "American Dental Association"
  ]
 },
 {
  "n": 5,
  "stem": "Allergic reaction (Steven Johnson Syndrome (SJS)) to a drug can occur due to any of the following, EXCEPT",
  "opts": [
   "Amoxicillin",
   "Paracetamol",
   "Carbamazepine",
   "Corticosteroids"
  ]
 },
 {
  "n": 6,
  "stem": "Which one of the following drug is NOT the choice of drug for the management of anaphylaxis?",
  "opts": [
   "Hydrocortisone",
   "Promethazine",
   "Adrenaline",
   "Acetaminophen"
  ]
 },
 {
  "n": 7,
  "stem": "Medicine prescribed to a patient allergic to penicillin for dental infection is",
  "opts": [
   "Metronidazole",
   "Amoxicillin",
   "Macrolides",
   "Aminoglycosides"
  ]
 },
 {
  "n": 8,
  "stem": "Which of the following non-steroidal anti-inflammatory drug is NOT available in our hospitals?",
  "opts": [
   "Indomethacin",
   "Celecoxib",
   "Paracetamol",
   "Diclofenac Sodium,"
  ]
 },
 {
  "n": 9,
  "stem": "An effective medicine in treating Herpes infection is",
  "opts": [
   "Griseofulvin",
   "Acyclovir",
   "Nystatin",
   "Amoxicillin"
  ]
 },
 {
  "n": 10,
  "stem": "The microorganism most commonly associated with Infective endocarditis is",
  "opts": [
   "Streptococcus",
   "Staphylococcus",
   "Lactobacilli",
   "Bacteroids"
  ]
 },
 {
  "n": 11,
  "stem": "In serial extraction procedure the first premolars are extracted",
  "opts": [
   "after the permanent canines have erupted fully.",
   "before the second premolars erupt.",
   "before permanent canines erupt.",
   "as soon as they erupt into the oral cavity."
  ]
 },
 {
  "n": 12,
  "stem": "Which one of the following drugs is safe to give during the pregnancy?",
  "opts": [
   "Metronidazole",
   "Amoxicillin",
   "Ibuprofen",
   "Carbamazepine"
  ]
 },
 {
  "n": 13,
  "stem": "The salivary duct of Parotid gland is",
  "opts": [
   "Stenson’s duct",
   "Wharton’s duct",
   "Bartholin’s duct",
   "Sub-mandibular duct"
  ]
 },
 {
  "n": 14,
  "stem": "In patients with tuberculosis (TB) infection, the associated lymph nodes are",
  "opts": [
   "Enlarged and tender",
   "Enlarged and fixed",
   "Enlarged and rubbery",
   "Enlarged and matted"
  ]
 },
 {
  "n": 15,
  "stem": "The most common cyst of dental origin in the oral cavity is",
  "opts": [
   "Lateral cyst",
   "Peri-apical cyst",
   "Dentigerous cyst",
   "Odontogenic kerotocyst."
  ]
 },
 {
  "n": 16,
  "stem": "Tooth tissue loss due to hard brushing is properly termed as",
  "opts": [
   "Attrition",
   "Abrasion",
   "Caries",
   "Erosion"
  ]
 },
 {
  "n": 17,
  "stem": "The term \"aciduric\" refers to",
  "opts": [
   "bacteria producing great amount of acids.",
   "bacteria capable of tolerating acidic environment.",
   "bacteria unable to tolerate acidic environment.",
   "None of the above."
  ]
 },
 {
  "n": 18,
  "stem": "The microorganisms most strongly associated with \"onset of dental caries” and active progression of cavitated lesions are",
  "opts": [
   "Staphylococcus aureus and Streptococcus mutans.",
   "Staphylococcus aureus and lactobacilli.",
   "Streptococcus mutans and lactobacilli.",
   "Viridans and Actinobacillus group."
  ]
 },
 {
  "n": 19,
  "stem": "Nonspecific plaque hypothesis assumes that",
  "opts": [
   "all plaques are pathogenic.",
   "plaque is pathogenic only when signs of disease are present.",
   "Both a) and b)",
   "None of the above."
  ]
 },
 {
  "n": 20,
  "stem": "Deep veins of the face include",
  "opts": [
   "Facial",
   "Posterior auricular",
   "Maxillary",
   "Retro-mandibular 4 MCQs on Operative Dentistry a d Endodontics"
  ]
 },
 {
  "n": 21,
  "stem": "Clinically the earliest evidence of caries is",
  "opts": [
   "sensitivity to sweets.",
   "roughness on the surface of tooth.",
   "brown area on tooth surface.",
   "chalky white area on the tooth."
  ]
 },
 {
  "n": 22,
  "stem": "Fluoride-richness of surface enamel",
  "opts": [
   "remains constant.",
   "increases with age.",
   "increases in increments.",
   "decreases with time due to occlusal wear."
  ]
 },
 {
  "n": 23,
  "stem": "A person suffering from xerostomia is more likely to have",
  "opts": [
   "Cemental caries",
   "Decrease in dental caries",
   "Increase in lesions of dental caries",
   "Arrested caries"
  ]
 },
 {
  "n": 24,
  "stem": "The most reliable index for dentinal caries is",
  "opts": [
   "Color difference",
   "Depth of cavity",
   "Tactile stimuli",
   "Pain perception 1 4 MCQs on Operative Dentistry a n d Endodontics"
  ]
 },
 {
  "n": 25,
  "stem": "The treatment of choice in fluorosis of teeth is",
  "opts": [
   "Treatment of the cause",
   "Composite or veneering",
   "RCT and crowning",
   "All of the above."
  ]
 },
 {
  "n": 26,
  "stem": "Pit and fissure sealants are generally not used in",
  "opts": [
   "Molars",
   "Teeth showing signs of opacity in pit or fissure",
   "Patients receiving fluoride therapy",
   "Cavitated lesion"
  ]
 },
 {
  "n": 27,
  "stem": "The thinnest epithelium of the oral cavity is found on the",
  "opts": [
   "Buccal mucosa",
   "Oral surface of the lip",
   "Soft palate",
   "Floor of the mouth"
  ]
 },
 {
  "n": 28,
  "stem": "In blood chemistry, most of the magnesium in the blood is located in the",
  "opts": [
   "Albumins",
   "Globulins",
   "Red cells",
   "Plasma"
  ]
 },
 {
  "n": 29,
  "stem": "The primary function of the cerebellum is",
  "opts": [
   "regulation of the internal environment of the body.",
   "co-ordination of spinal reflexes.",
   "co-ordination of autonomic activity.",
   "co-ordination of voluntary movements."
  ]
 },
 {
  "n": 30,
  "stem": "Which formed element in the human blood has the longest life span?",
  "opts": [
   "White blood cells",
   "Lymphocytes",
   "Eosinophillic neutrophils",
   "Red blood cells"
  ]
 }
]"""
FIX = {
    24: {"opts": ["Color difference", "Depth of cavity", "Tactile stimuli", "Pain perception"]},
}
KEY = {
    5: ("d", "Carbamazepine, aminopenicillins (amoxicillin) and, rarely, paracetamol can cause SJS; corticosteroids are not a recognised cause."),
    9: ("b", "Acyclovir is the antiviral used for herpes simplex infections; griseofulvin and nystatin are antifungals, amoxicillin an antibacterial."),
    14: ("d", "Tuberculous lymph nodes are typically enlarged and matted together (caseation, periadenitis)."),
    16: ("b", "Abrasion is wear by an external mechanical agent such as hard tooth brushing."),
    17: ("b", "Aciduric bacteria can survive and grow in an acidic environment (acidogenic = produce acid)."),
    18: ("c", "Streptococcus mutans initiates caries; lactobacilli drive progression of cavitated lesions."),
    19: ("a", "The nonspecific plaque hypothesis holds that all plaque is pathogenic and disease depends on its amount."),
    23: ("c", "Reduced saliva (less buffering, clearance and remineralisation) increases caries."),
    24: ("c", "Hardness (tactile feel with an explorer or excavator) is the most reliable guide to carious dentine; colour is not reliable."),
    26: ("d", "Sealants are for sound or early non-cavitated pits and fissures; cavitated lesions need restoration."),
    29: ("d", "The cerebellum co-ordinates voluntary movement, posture and balance."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "The most reliable method of sterilising reusable dental hand instruments is",
            ["Autoclaving (moist heat under pressure)", "Boiling in water", "Wiping with 70% alcohol", "Keeping in an ultraviolet cabinet"], "a",
            "Steam under pressure (autoclave, e.g. 121 °C or 134 °C) kills spores; boiling, alcohol and UV only disinfect."),
    new_mcq(2, T, "Which of the following is a selective COX-2 inhibitor?", ["Celecoxib", "Ibuprofen", "Diclofenac sodium", "Aspirin"], "a",
            "Celecoxib selectively inhibits cyclo-oxygenase-2; ibuprofen, diclofenac and aspirin are non-selective NSAIDs."),
    new_mcq(3, T, "Creamy white plaques on the oral mucosa that can be wiped off, leaving a red base, are typical of",
            ["Pseudomembranous candidiasis (oral thrush)", "Leukoplakia", "Lichen planus", "Linea alba"], "a",
            "Thrush (Candida albicans) forms wipeable white pseudomembranes; leukoplakia, lichen planus and linea alba cannot be wiped off."),
    new_mcq(4, T, "Angle's classification of malocclusion is based on the relationship of the",
            ["permanent first molars", "permanent canines", "upper and lower incisors (overjet)", "primary second molars"], "a",
            "Angle classified malocclusion by the mesiodistal relation of the permanent first molars."),
    new_mcq(5, T, "Infection from the 'danger area' of the face (upper lip and nose) can spread to the cavernous sinus mainly through",
            ["the facial vein's connections with the ophthalmic veins and pterygoid plexus", "the external jugular vein", "the anterior jugular vein", "the subclavian vein"], "a",
            "The valveless facial vein communicates with the cavernous sinus through the ophthalmic veins and the deep facial vein-pterygoid plexus."),
    new_mcq(6, T, "The WHO guideline value (upper limit) for fluoride in drinking water is",
            ["1.5 mg/L", "0.05 mg/L", "5 mg/L", "15 mg/L"], "a",
            "WHO's guideline value for fluoride in drinking water is 1.5 mg/L; higher levels cause dental and skeletal fluorosis."),
    new_mcq(7, T, "The first, most conservative treatment usually tried for mild dental fluorosis (white or light brown surface stains) is",
            ["Enamel microabrasion and/or bleaching", "Root canal treatment", "Extraction", "Full-coverage crowns"], "a",
            "Mild fluorosis is superficial: microabrasion, bleaching or resin infiltration come first; veneers or crowns only for severe cases."),
    new_mcq(8, T, "About 99% of the body's calcium is found in", ["bones and teeth", "blood plasma", "skeletal muscle", "the liver"], "a",
            "About 99% of body calcium is in bones and teeth as hydroxyapatite; less than 1% is in blood and soft tissues."),
    new_mcq(9, T, "Platelets normally survive in the circulation for about", ["7-10 days", "120 days", "24 hours", "one year"], "a",
            "Platelets live about 7-10 days (red cells about 120 days); this is why aspirin's antiplatelet effect lasts about a week."),
    saq(2, T, """Answer the following on tooth concussion.
a) What is tooth concussion? (2 marks)
b) Can it be managed in dental OPD? If so, how do you manage it? (3 marks)""",
        [("a) Injury to the tooth-supporting structures (periodontal ligament) without abnormal loosening or displacement; tooth tender to touch/ percussion, normal mobility, no bleeding from the sulcus, no radiographic change", 2),
         ("b) Yes - managed in the dental OPD: history and examination, pulp sensibility tests and baseline periapical radiograph; usually no active treatment", 1),
         ("b) Relieve occlusion if needed (selective grinding), soft diet 1-2 weeks, analgesics, good oral hygiene (soft brush, chlorhexidine); review with pulp tests and radiographs at about 4 weeks and 1 year; root canal treatment if pulp necrosis/ infection develops", 2)],
        """a) Tooth concussion is an injury to the supporting structures of the tooth (periodontal ligament) without abnormal loosening (mobility) or displacement. The tooth is tender to touch or percussion, has normal mobility, there is no bleeding from the gingival sulcus, and the radiograph shows no change; the pulp usually responds to sensibility tests (IADT guidelines). It differs from subluxation, where the tooth is loose but not displaced.
b) Yes, concussion is a minor injury that can be fully managed in the dental OPD. Take a history (how, when, where the injury happened; other injuries; tetanus status) and examine the tooth and neighbours; record pulp sensibility tests and take a baseline periapical radiograph. No splinting or active treatment is usually needed. If the tooth is tender in occlusion, relieve the occlusion slightly. Advise a soft diet for one to two weeks, analgesics if needed, and careful oral hygiene with a soft brush and chlorhexidine mouthwash. Review clinically and radiographically at about 4 weeks and 1 year to detect pulp necrosis, infection or root resorption; start root canal treatment if signs of pulp necrosis with infection appear (a temporary negative pulp test alone is not enough). In a child, reassure the parents and follow up the developing tooth."""),
    saq(3, T, """If a patient with his mouth condition (as shown in the picture) walks into your chamber, how will you approach for management? (5 marks)""",
        [("Clinical impression: deeply fissured tongue (lingua plicata/ scrotal tongue) with red, smooth (depapillated) areas - benign; consider geographic tongue/ glossitis", 1),
         ("History: duration, symptoms (burning with hot/ spicy food, pain, bad breath), habits (tobacco, doma, alcohol), diet, systemic conditions (Down syndrome, Melkersson-Rosenthal - facial palsy, lip swelling; psoriasis; diabetes; anaemia/ vitamin deficiency; dry mouth), drugs, family history", 1),
         ("Examination: tongue (depth of fissures, debris, inflammation, white patches of candida), rest of oral mucosa, lips, face, lymph nodes; differential diagnosis - geographic tongue, nutritional glossitis, candidiasis, median rhomboid glossitis, Sjogren's syndrome", 1),
         ("Investigations only if needed: complete blood count, iron/ B12/ folate, blood sugar, smear/ swab for candida; biopsy only for a suspicious (non-healing, indurated) lesion", 1),
         ("Management: reassure (benign, often hereditary, no treatment needed); tongue hygiene - gently brush/ clean the fissures to remove debris; avoid spicy, hot, acidic food and irritants; stop tobacco/ alcohol; treat candidiasis (antifungal) or burning (topical anaesthetic/ steroid); correct deficiencies, refer systemic conditions; review", 1)],
        """The photograph shows an enlarged-looking tongue with many deep grooves (fissures) on the dorsum and red, smooth areas where the papillae are lost - most likely a fissured tongue (lingua plicata, scrotal tongue), possibly with geographic tongue or glossitis. It is usually a benign developmental or hereditary condition, so the approach is mainly to confirm the diagnosis, rule out associated or secondary problems and reassure.
History: how long it has been present and whether it is changing; symptoms such as burning or pain with hot, spicy or acidic food, bad breath or bad taste; habits (tobacco, doma/ areca nut, alcohol); diet; systemic conditions associated with fissured tongue - Down syndrome, Melkersson-Rosenthal syndrome (facial palsy, lip swelling), psoriasis, diabetes, anaemia or vitamin B deficiency, dry mouth (Sjogren's syndrome); medicines and family history.
Examination: the tongue (depth of fissures, trapped debris, redness, white patches that wipe off - candida), the rest of the oral mucosa, teeth and dentures, lips and face, and the neck lymph nodes. Differential diagnosis: geographic tongue (benign migratory glossitis), nutritional (atrophic) glossitis, candidiasis, median rhomboid glossitis.
Investigations only if indicated: complete blood count, iron, vitamin B12 and folate, blood sugar, a smear or swab for candida; biopsy only if a lesion is non-healing, indurated or suspicious.
Management: explain and reassure that the condition is harmless and not cancer; teach tongue hygiene - gently brushing or cleaning the fissures to remove food debris and bacteria and prevent bad breath and infection; avoid spicy, hot and acidic foods and other irritants; stop tobacco, doma and alcohol; treat secondary candidiasis with a topical antifungal, and burning with a bland mouthwash, topical anaesthetic or, if inflamed, a topical steroid; correct any deficiency and refer for systemic conditions (diabetes, Melkersson-Rosenthal syndrome); review periodically.""",
        image="/papers/me/tech3-dent-2021-tongue.png"),
]
PATTERN = STANDARD
