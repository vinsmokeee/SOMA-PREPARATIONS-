"""ME Technical Paper III (Subject Specialisation Paper), Dental Surgery (Dentistry), BCSE 2023 - real paper (PDF sent by the founder, 29 Nov 2026).
Standard pattern, same as the 2025 Dental Surgery paper (the latest), so it is ADDED to the pattern.
Figure from the paper: Case I clinical photograph (lower lip).
Fixed: MCQ 15 option d had page text stuck to it; MCQ 23 option d 'Sub-mandibular duct' is another name for Wharton's
duct, so it is now 'Ducts of Rivinus'. Case II's twelve short questions are grouped into six parts (marks unchanged).
Replaced by new MCQs (marked new): 5 (ibuprofen and diclofenac are both NSAIDs in the EDL), 7 (viridans streptococci vs
Staphylococcus aureus - sources differ), 12 (recent EDL addition - could not be confirmed), 14 (surface enamel fluoride
with age - sources differ), 18 (magnesium in blood - sources differ), 19 (memory lymphocytes outlive red cells),
22 (angular cheilitis - several options are common causes).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Dental Surgery): BCSE 2023, batch 1"
GROUP_TAG = "dental2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "dental-surgery"
ADDS_TO_PAPER = True  # 2025 is the latest Dental Surgery paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, Dentistry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Dental Surgery"

MCQ = r"""[
{
"n": 1,
"stem": "The x- ray of choice for detection of a dental abscess is",
"opts": [
"IOPAR",
"Bitewing x-ray",
"Occlusal x-ray",
"None of the above"
]
},
{
"n": 2,
"stem": "If DMFT stands for decayed, missing, filled tooth, what does ‘ADA’stand for",
"opts": [
"Asian Dental Association",
"Australian Dental Association",
"Austrian Dental Association",
"American Dental Association"
]
},
{
"n": 3,
"stem": "One of the following drug is NOT the choice of drug for the management of anaphylaxis",
"opts": [
"Hydrocortisone",
"Promethazine",
"Adrenaline",
"Acetaminophen"
]
},
{
"n": 4,
"stem": "Medicine prescribed to a patient allergic to penicillin for dental infection is:",
"opts": [
"Metronidazole",
"Amoxicillin",
"Macrolides",
"Aminoglycosides"
]
},
{
"n": 5,
"stem": "Which of the following non-steroidal anti-inflammatory drug is available in our hospitals?",
"opts": [
"Naproxen",
"Ibuprofen",
"Paracetamol",
"Diclofenac Sodium,"
]
},
{
"n": 6,
"stem": "An effective medicine in treating Oral Fungal infection is",
"opts": [
"Griseofulvin",
"Acyclovir",
"Miconazole oral gel 2%",
"Amoxicillin"
]
},
{
"n": 7,
"stem": "The microorganism most commonly associated with Infective endocarditis is",
"opts": [
"Streptococcus",
"Staphylococcus",
"Lactobacilli",
"Bacteroids"
]
},
{
"n": 8,
"stem": "Which of the following drug is SAFE to give during pregnancy:",
"opts": [
"Metronidazole",
"Amoxicillin",
"Ibuprofen",
"Carbamazepine"
]
},
{
"n": 9,
"stem": "In patients with acute infections, the associated lymph nodes are",
"opts": [
"Enlarged and tender",
"Enlarged and fixed",
"Enlarged and rubbery",
"Enlarged and matted"
]
},
{
"n": 10,
"stem": "The most common cyst of dental origin in the oral cavity is",
"opts": [
"Lateral cyst",
"Peri-apical cyst",
"Dentigerous cyst",
"Odontogenic kerotocyst."
]
},
{
"n": 11,
"stem": "Tooth tissue loss due to acid foods is properly termed as",
"opts": [
"Attrition",
"Abrasion",
"Caries",
"Erosion"
]
},
{
"n": 12,
"stem": "Which medicine for topical application is recently added in EDL :",
"opts": [
"Fluocinolone Acetonide",
"Clobetasol Propionate",
"Triamcinolone Acetonide",
"Chlorhexidine Gel"
]
},
{
"n": 13,
"stem": "Clinically the earliest evidence of caries is:",
"opts": [
"Sensitivity to sweets",
"Roughness on the surface of tooth",
"Brown area on tooth surface",
"Chalky white appearance on the tooth"
]
},
{
"n": 14,
"stem": "Fluoride-richness of surface enamel:",
"opts": [
"Remains constant",
"Increases with age",
"Increases in increments",
"Decrease with time due to occlusal wear"
]
},
{
"n": 15,
"stem": "A person who has undergone radiotherapy is more likely to have:",
"opts": [
"Cemental caries",
"Decrease in dental caries",
"Cervical caries",
"Enamel caries 1 4 MCQs on Operative Dentistry a n d Endodontics"
]
},
{
"n": 16,
"stem": "The treatment of choice in fluoride toxicity is:",
"opts": [
"Calcium carbonate",
"Calcium gluconate",
"Calcium Oxalate",
"All of the above."
]
},
{
"n": 17,
"stem": "The thinnest epithelium of the oral cavity is found on the",
"opts": [
"Buccal mucosa",
"Oral surface of the lip",
"Soft palate",
"Floor of the mouth"
]
},
{
"n": 18,
"stem": "In blood chemistry, most of the magnesium in the blood is located in",
"opts": [
"The albumins",
"The globulins",
"The red cells",
"The plasma"
]
},
{
"n": 19,
"stem": "Which formed element in the human blood has the longest life span?",
"opts": [
"White blood cells",
"Lymphocytes",
"Eosinophilic neutrophils",
"Red blood cells"
]
},
{
"n": 20,
"stem": "A 5 year old boy has minute white specks on the buccal mucosa opposite to first molars. A bluish red ring surrounds these spots. There is a blotchy reddish rash behind his ears and on his face. This child is suffering from",
"opts": [
"Herpangina",
"Scarlet fever",
"Mumps",
"Measles( koplicks spots)"
]
},
{
"n": 21,
"stem": "Trigeminal neuralgia is characterized by",
"opts": [
"Paralysis of face on the affected side",
"Unilateral pain with twitching of the face on the affected side",
"Extended episodes of excruciating sharp pain",
"Sharp excruciating pain unilaterally for short durations."
]
},
{
"n": 22,
"stem": "Angular cheililitis is MOST commonly seen in",
"opts": [
"Xerostomia",
"HIV/AIDs",
"Vitamin C deficiency",
"Fungal infection"
]
},
{
"n": 23,
"stem": "The salivary duct of mandibular salivary gland is:",
"opts": [
"Stenson’s duct",
"Wharton’s duct",
"Bartholin’s duct",
"Sub-mandibular duct"
]
},
{
"n": 24,
"stem": "Denture stomatitis is seen in:",
"opts": [
"Anemic patients",
"Old people",
"Immune-compromised people.",
"All of the above"
]
},
{
"n": 25,
"stem": "The most common benign tumor of dental origin in the mandible is:",
"opts": [
"Adenocarcinoma",
"Ameloblastoma",
"Mucocele",
"Osteomyelitis"
]
},
{
"n": 26,
"stem": "A fluctuant swelling on the inner buccal mucosa that is yellowish in color and does not often change its size may be likely:",
"opts": [
"Ranula",
"Mucocele",
"Fibroma",
"Lipoma"
]
},
{
"n": 27,
"stem": "Non carious wedge shaped tooth tissue loss along the buccal surface(s) of a tooth/teeth is scientifically termed as:",
"opts": [
"Attrition",
"Abrasion",
"Abfraction",
"Erosion"
]
},
{
"n": 28,
"stem": "Severe form of allergic reaction (Steven Johnson Syndrome (SJS)) to a drug (most common) involving oral mucosa and skin may be due to:",
"opts": [
"Amoxicillin",
"Paracetamol",
"Carbamazepine",
"Ibuprofen"
]
},
{
"n": 29,
"stem": "Which of the following dental cement component accelerates the formation of reparative dentin?",
"opts": [
"Eugenol",
"Calcium hydroxide",
"Zinc Oxide",
"Silica"
]
},
{
"n": 30,
"stem": "1 cartridge of 2% lignocaine that we generally use contains:",
"opts": [
"2 ml and 40 mg of lignocaine",
"1.8 ml and 36 mg of lignocaine",
"1.5 ml and 30 mg of lignocaine",
"1 ml and 20 mg of lignocaine"
]
}
]"""
FIX = {
    10: {"opts": ["Lateral periodontal cyst", "Periapical cyst", "Dentigerous cyst", "Odontogenic keratocyst"]},
    15: {"opts": ["Cemental caries", "Decrease in dental caries", "Cervical caries", "Enamel caries"]},
    20: {"opts": ["Herpangina", "Scarlet fever", "Mumps", "Measles"]},
    22: {},
    23: {"stem": "The duct of the submandibular salivary gland is:", "opts": ["Stenson's duct", "Wharton's duct", "Bartholin's duct", "Ducts of Rivinus"]},
}
KEY = {
    1: ("a", "An intra-oral periapical radiograph (IOPAR) shows the periapical area."), 2: ("d", "American Dental Association."),
    3: ("d", "Acetaminophen (paracetamol) has no role in anaphylaxis; adrenaline is first line, with antihistamine and hydrocortisone."),
    4: ("c", "Macrolides (e.g. azithromycin, clarithromycin) or clindamycin are used in penicillin allergy."),
    6: ("c", "Miconazole oral gel treats oral candidiasis."), 8: ("b", "Amoxicillin is safe in pregnancy."),
    9: ("a", "Nodes in acute infection are enlarged and tender."), 10: ("b", "The periapical (radicular) cyst is the most common odontogenic cyst."),
    11: ("d", "Chemical (acid) loss of tooth tissue is erosion."), 13: ("d", "A chalky white spot is the earliest clinical sign of caries."),
    15: ("c", "Radiation caries typically affects the cervical areas."), 16: ("b", "Calcium gluconate (calcium binds fluoride)."),
    17: ("d", "The floor of the mouth has the thinnest epithelium."), 20: ("d", "Koplik's spots with a rash behind the ears: measles."),
    21: ("d", "Brief, unilateral, sharp, shock-like pain."), 23: ("b", "Wharton's duct drains the submandibular gland."),
    24: ("d", "Denture stomatitis occurs with poor denture hygiene in all these groups."), 25: ("b", "Ameloblastoma is the most common odontogenic tumour of the mandible."),
    26: ("d", "A soft, yellowish, stable swelling suggests lipoma."), 27: ("c", "Wedge-shaped cervical lesions from flexural stress are abfraction."),
    28: ("c", "Carbamazepine is a classic cause of SJS."), 29: ("b", "Calcium hydroxide stimulates reparative (tertiary) dentine."),
    30: ("b", "A 1.8 ml cartridge of 2% lignocaine contains 36 mg."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Which of the following is NOT a non-steroidal anti-inflammatory drug (NSAID)?", ["Ibuprofen", "Diclofenac", "Naproxen", "Paracetamol"], "d",
            "Paracetamol is an analgesic-antipyretic with very weak anti-inflammatory action; it is not classed as an NSAID."),
    new_mcq(2, T, "Before invasive dental procedures, antibiotic prophylaxis against infective endocarditis is recommended for patients with", ["controlled hypertension", "a prosthetic heart valve", "diabetes mellitus", "asthma"], "b",
            "High-risk cardiac conditions (prosthetic valves, previous endocarditis, some congenital heart disease) need prophylaxis."),
    new_mcq(3, T, "Chlorhexidine mouthwash is commonly used at a concentration of", ["0.2%", "2%", "5%", "10%"], "a",
            "Chlorhexidine gluconate mouthwash is 0.12-0.2%."),
    new_mcq(4, T, "The main way topical fluoride prevents caries is by", ["killing all oral bacteria", "promoting remineralisation and forming fluorapatite", "increasing saliva flow", "dissolving plaque"], "b",
            "Fluoride enhances remineralisation, forms less soluble fluorapatite and reduces bacterial acid production."),
    new_mcq(5, T, "Normal adult haemoglobin levels are lower in women mainly because of", ["menstrual blood loss and lower androgen levels", "lower calcium intake", "higher magnesium", "smaller teeth"], "a",
            "Menstrual iron loss and lower testosterone (which stimulates erythropoiesis) give lower haemoglobin."),
    new_mcq(6, T, "The normal life span of a human red blood cell is about", ["7 days", "30 days", "120 days", "1 year"], "c",
            "Red cells live about 120 days before removal by the spleen."),
    new_mcq(7, T, "Angular cheilitis in denture wearers is most often associated with", ["Candida albicans infection and reduced vertical dimension", "measles", "vitamin K excess", "tetanus"], "a",
            "Moist folds at the corners from loss of vertical dimension favour Candida (often with Staphylococcus aureus)."),
    saq(1, T, """a) What do you understand by "Frictional Keratosis"? (1 mark)
b) State the etiologies. (2 marks)
c) Explain the sequelae of untreated morsicatio buccarum. (2 marks)""",
        [("a) White, rough, hyperkeratotic patch from chronic mechanical friction/ irritation; reactive, benign, resolves when cause removed", 1),
         ("b) Cheek/ lip/ tongue biting (habit), sharp teeth/ restorations, ill-fitting dentures, toothbrush trauma, edentulous ridge chewing", 2),
         ("c) Persistent shaggy white patches, ulceration and pain, secondary infection, traumatic fibroma, psychological habit persists; diagnostic confusion with leukoplakia (biopsy if doubt); very low malignant risk", 2)],
        """a) Frictional keratosis is a benign white, rough patch of the oral mucosa caused by thickening of the keratin layer in response to chronic friction or rubbing; it fades when the cause is removed.
b) Causes: chronic cheek, lip or tongue biting (habit or stress), sharp or broken teeth and restorations, ill-fitting dentures or appliances, chewing on edentulous ridges, and over-vigorous toothbrushing.
c) Untreated morsicatio buccarum (chronic cheek biting) leads to persistent shaggy white patches along the occlusal line, recurrent ulceration and pain, secondary infection, traumatic fibroma formation, and confusion with leukoplakia or other white lesions (biopsy needed if doubtful); the habit may continue and reflect stress or anxiety, though malignant change is very rare."""),
    saq(2, T, """a) What is tooth avulsion? (2 marks)
b) Can it be managed in dental OPD, how do you manage it? (3 marks)""",
        [("a) Complete displacement of a tooth out of its socket due to trauma; most often maxillary central incisors in children/ young people", 2),
         ("b) Yes - emergency: handle by crown, rinse, replant as soon as possible (within 60 min dry time ideal) or store in milk/ saline/ saliva; splint flexible 2 weeks; tetanus, antibiotics (doxycycline/ amoxicillin), chlorhexidine; RCT in 7-10 days for closed apex; follow-up radiographs; do not replant primary teeth", 3)],
        """a) Tooth avulsion is the complete displacement of a tooth out of its socket after trauma, most often an upper central incisor in children and young adults.
b) Yes, it can be managed in the dental OPD as an emergency. Advise the patient to hold the tooth by the crown, rinse gently and replant at once, or keep it in milk, saline or saliva. In the clinic: rinse the root with saline without scrubbing, irrigate the socket, replant with gentle pressure, check the bite, apply a flexible splint for about 2 weeks, check tetanus status, give systemic antibiotics and chlorhexidine rinse, and advise a soft diet. For a mature tooth, start root canal treatment in 7-10 days; follow up clinically and radiographically for resorption. Avulsed primary teeth are not replanted."""),
    saq(3, T, """a) What is removable orthodontics? (2 marks)
b) Can it be practiced at our settings, if so how? (1 mark)
c) What are the basic requirements? (1 mark)
d) Name some removable orthodontic appliances. (1 mark)""",
        [("a) Orthodontic treatment with appliances the patient can remove, using springs, screws, bows to give simple tipping tooth movements, or functional appliances to modify growth", 2),
         ("b) Yes - for simple cases (crossbite, spacing, habits, retention) after proper case selection, with impressions and a lab or trained technician, referral of complex cases", 1),
         ("c) Diagnosis and records, impressions/ models, orthodontic wire, acrylic, pliers, lab technician, patient cooperation and regular review", 1),
         ("d) Hawley retainer, Adams clasp plate with springs (Z-spring, finger spring), expansion screw plate, habit-breaking appliance, twin block/ activator, Essix retainer", 1)],
        """a) Removable orthodontics uses appliances that the patient can take out, made of an acrylic base plate with clasps and active parts (springs, screws, bows) to tip teeth, or functional appliances to guide jaw growth.
b) Yes, in Bhutan's dental units it can be used for simple cases - anterior crossbite, mild spacing, oral habits and retention after treatment - with careful case selection and referral of complex cases to the orthodontist.
c) Requirements: proper diagnosis and records, alginate impressions and study models, orthodontic wire and pliers, cold-cure acrylic, a laboratory or trained technician, a cooperative patient and regular reviews.
d) Hawley retainer, plates with Adams clasps and Z-springs or finger springs, expansion (screw) plates, habit-breaking appliances (tongue crib), functional appliances such as the twin block or activator, and vacuum-formed (Essix) retainers."""),
    saq(4, T, """a) What is fluoride? (1 mark)
b) Does it have any role in caries prevention? (2 marks)
c) What are the sources of fluoride in Bhutan? (2 marks)""",
        [("a) Ionic form of the element fluorine, found naturally in water, soil, foods", 1),
         ("b) Yes - promotes remineralisation, forms fluorapatite (less acid soluble), inhibits bacterial enzymes/ acid production; topical effect most important", 2),
         ("c) Fluoridated toothpaste, topical fluoride varnish/ gel in dental clinics and school programmes, drinking water (natural, generally low), tea (suja/ black tea), some foods/ salt", 2)],
        """a) Fluoride is the ion of the element fluorine; it occurs naturally in water, soil, rocks and some foods.
b) Yes. Fluoride prevents caries mainly by its topical action: it enhances remineralisation of early lesions, forms fluorapatite that resists acid, and reduces acid production by plaque bacteria.
c) In Bhutan the main sources are fluoridated toothpaste, professionally applied fluoride varnish and gels (including school oral health programmes), natural fluoride in drinking water (generally low), and tea and some foods."""),
]
C1 = """CASE I
A 70-year-old man comes to your clinic with following mouth (lip) conditions that started some 1 year ago but flared up in last 3 months after using some topical cream prescribed by his treating doctor. He states that it started as blisters on the lower lips only with pain and burning sensation. No intact blisters were found in the mouth/lip as it had already ruptured leaving behind only ulceration and crusting. He feels that he has oral cancer and he will not be able to live a normal life again. He does not have any significant medical history. He is a former army personnel with history of chewing tobacco and smoking occasionally. He is allergic to penicillin. Look at the image carefully and answer the questions that follow."""
C2 = """CASE II
A 25-year-old woman, a corporate employee visits your clinic with a severe toothache. After taking her medical and dental history, you examined her tooth condition and advised that she should extract her tooth as it might give her repeated problems. You gave a pain killer injection (Diclofenac sodium 75mg IM stat) and recalled the patient in half an hour. The patient comes back bit relieved but wants extraction of the tooth as she does not want to go through the same experience. You try to convince the patient to come back later but she insists on extracting the tooth. The tooth troubling her is 38. Now, you are prepared for extraction but somehow, after little over a minute or two of giving her the required LAN block, your patient complains of feeling dizzy and faints. How will you proceed further? Answer the questions that follow."""
Q += case("dental2023", 1, T, C1, image="/papers/me/tech3-dent-2023-lip.jpg", items=[
    ("1. What is this lesion/disease? Give a detailed history relevant to this disease. (3, 7)", 10,
     [("Probable immunobullous disease - pemphigus vulgaris (erosions/ crusting after ruptured blisters on lower lip); actinic cheilitis/ SCC to exclude", 3),
      ("History: onset, first site, blisters vs ulcers, other oral/ skin/ eye/ genital lesions, pain, bleeding, triggers (drugs, sun), the topical cream used, tobacco/ alcohol, weight loss, systemic disease, medications, allergies, family history of autoimmunity, previous biopsies/ treatment", 7)],
     "The picture shows extensive erosions with blood-stained crusting of the lower lip after ruptured blisters in an elderly man - most consistent with an autoimmune vesiculobullous disease, probably pemphigus vulgaris, while erosive actinic cheilitis and squamous cell carcinoma must be ruled out because of his age, tobacco use and sun exposure (army service). History: when and where it began, how blisters formed and burst, whether lesions occur elsewhere in the mouth, skin, eyes or genitals; pain, burning, bleeding, difficulty eating; triggers - new drugs, sun exposure; what the topical cream was (e.g. steroid or antibiotic) and how the lesion changed; tobacco chewing, smoking and alcohol details; weight loss, fever, lymph nodes; medical and drug history (penicillin allergy), autoimmune disease in the family, previous biopsy or treatment, and his anxiety about cancer."),
    ("2. What are your differential diagnosis? Justify. (5, 5)", 10,
     [("Differentials: pemphigus vulgaris, mucous membrane/ bullous pemphigoid, erythema multiforme, actinic cheilitis/ SCC, herpes labialis (recurrent), drug reaction/ contact allergy (cream), erosive lichen planus", 5),
      ("Justification for each from features: age, blisters rupturing, crusting, lip only, chronicity, tobacco/ sun, flare after cream", 5)],
     "Pemphigus vulgaris - fragile intraepithelial blisters that rupture quickly leaving painful erosions, usually middle-aged to elderly, chronic. Mucous membrane or bullous pemphigoid - subepithelial, more tense blisters in the elderly. Erythema multiforme - haemorrhagic crusting of lips, often drug- or herpes-triggered, but usually acute. Actinic cheilitis or squamous cell carcinoma of the lip - elderly man, tobacco and sun exposure, chronic ulceration of the lower lip. Recurrent herpes labialis - vesicles and crusting, but self-limiting within 1-2 weeks. Contact allergy or drug reaction - flare after the topical cream. Erosive lichen planus - chronic erosions, usually with white striae elsewhere."),
    ("3. What investigations and diagnostic tests will you do for this patient? Justify your answers. (5, 5)", 10,
     [("Incisional biopsy of perilesional tissue for histopathology (acantholysis, Tzanck cells; dysplasia/ SCC); perilesional biopsy in Michel's medium for DIF; serum IIF/ ELISA for desmoglein 1 and 3 antibodies", 5),
      ("Others: Tzanck smear, Nikolsky sign, swab for culture/ HSV PCR, CBC, blood sugar (before steroids), LFT/ RFT, chest X-ray/ bone health, HIV/ hepatitis as baseline; justification", 5)],
     "Incisional biopsy from the edge of a lesion with perilesional tissue for routine histopathology - shows suprabasal acantholysis and Tzanck cells in pemphigus and excludes dysplasia or carcinoma. A second perilesional biopsy in Michel's medium for direct immunofluorescence - the key test. Serum indirect immunofluorescence or ELISA for anti-desmoglein 3 and 1 antibodies - confirms diagnosis and monitors activity. Nikolsky sign and a Tzanck smear at chairside. Swab for bacterial/fungal culture or HSV PCR to exclude infection. Baseline blood tests before systemic steroids or immunosuppressants: full blood count, blood glucose, kidney and liver function, blood pressure, and bone health."),
    ("4. What is Nikolsky's sign? How do you do it? What is the Gold standard investigation to establish proper diagnosis in such a case? Have you heard of immunofluorescent studies, what can you see in this study? How is DIF done? (2,2,2,2,2)", 10,
     [("(i) Nikolsky's sign: separation of epithelium/ new blister on apparently normal mucosa or skin with lateral pressure - positive in pemphigus (also SJS/ TEN)", 2),
      ("(ii) Method: firm lateral rubbing/ sliding pressure with finger or instrument on normal-looking mucosa near lesion", 2),
      ("(iii) Gold standard: perilesional biopsy with direct immunofluorescence (DIF) (plus histopathology)", 2),
      ("(iv) IF findings: pemphigus - intercellular IgG/ C3 'fishnet/ chicken-wire' pattern in epithelium; pemphigoid - linear IgG/ C3 along basement membrane", 2),
      ("(v) DIF technique: perilesional biopsy in Michel's medium/ fresh frozen, cryostat sections, fluorescein-labelled anti-human IgG/ IgA/ IgM/ C3 applied, viewed under fluorescence microscope", 2)],
     "(i) Nikolsky's sign is the separation of the surface epithelium, or formation of a new blister, when firm sliding pressure is applied to apparently normal mucosa or skin; it shows weak intercellular adhesion, as in pemphigus (also SJS/TEN). (ii) It is done by pressing and rubbing a finger or blunt instrument sideways on normal-looking tissue next to a lesion and watching for the epithelium to slide or peel. (iii) The gold standard is a perilesional biopsy for direct immunofluorescence together with routine histopathology. (iv) Immunofluorescence shows antibodies bound in the tissue: in pemphigus, IgG and C3 between epithelial cells in a 'fishnet' (intercellular) pattern; in pemphigoid, a linear band along the basement membrane. (v) DIF: take a perilesional biopsy, place it in Michel's transport medium or freeze it, cut cryostat sections, apply fluorescein-labelled antibodies against human IgG, IgA, IgM and C3, and examine under a fluorescence microscope."),
    ("5. How will you manage this patient? (10)", 10,
     [("Reassure and counsel (not cancer until biopsy proves; chronic but controllable), stop offending cream, tobacco cessation; referral/ team with dermatologist/ physician", 3),
      ("Pemphigus: topical potent steroid (clobetasol) for lip, systemic prednisolone ± steroid-sparing agents (azathioprine, mycophenolate, rituximab) by specialist; pain relief, chlorhexidine, antifungal cover", 5),
      ("Avoid penicillin (allergy) - use alternatives for infection; monitor steroid side effects (sugar, BP, bone), oral hygiene, soft diet, follow-up and biopsy if malignancy suspected", 2)],
     "Explain the findings, reassure him that this is probably not cancer (confirmed only by biopsy) and that the condition is chronic but controllable; stop the topical cream that caused the flare; advise stopping tobacco. Manage jointly with a dermatologist or physician. Once pemphigus is confirmed: potent topical steroid (e.g. clobetasol) for the lip, systemic prednisolone (about 0.5-1 mg/kg/day) with steroid-sparing drugs such as azathioprine or mycophenolate, or rituximab in severe cases, tapered as healing occurs; chlorhexidine mouthwash, topical anaesthetic for pain, antifungal cover with steroids; treat secondary infection with non-penicillin antibiotics because of his allergy. Monitor blood sugar, blood pressure, bone health and side effects; soft, bland diet and good oral hygiene; regular follow-up and repeat biopsy if any area does not heal (to exclude carcinoma)."),
])
Q += case("dental2023", 2, T, C2, items=[
    ("(i) What is this condition commonly called? (2)\n(ii) What is the percentage of Lignocaine used for Dental LA and what is the maximum dose you can administer to your patient? (2)\n(iii) What is the ratio of Adrenaline: Lignocaine commonly used in dental LA? (2)\n(iv) What do you understand by \"exodontia\", explain. (2)\n(v) Was history taking complete? If not what else should have been taken additionally? (2)", 10,
     [("(i) Vasovagal syncope (simple faint)", 2), ("(ii) 2% lignocaine; max 4.4 mg/kg plain (300 mg) or 7 mg/kg with adrenaline (max 500 mg)", 2), ("(iii) 1:80 000 (or 1:100 000/ 1:200 000) adrenaline", 2),
      ("(iv) Exodontia: the branch of dentistry dealing with extraction of teeth - painless removal of whole tooth/ root with minimal trauma", 2), ("(v) Not complete: last meal/ fasting, anxiety/ previous faints, pregnancy/ menstruation, drug allergies (NSAIDs), cardiac/ diabetes/ epilepsy, medications, bleeding disorders, previous LA reactions; vital signs", 2)],
     "(i) Vasovagal syncope - a simple faint. (ii) Dental LA uses 2% lignocaine; maximum dose about 4.4 mg/kg (up to 300 mg) without adrenaline, or about 7 mg/kg (up to 500 mg) with adrenaline - for a 55 kg woman about 385 mg with adrenaline (about 10 cartridges). (iii) Usually 1:80 000 adrenaline (also 1:100 000 or 1:200 000). (iv) Exodontia is the branch of dentistry concerned with the extraction of teeth - painless removal of the whole tooth or root with minimal trauma to the surrounding tissues. (v) No - it should have included her last meal (fasting), anxiety and previous fainting, possibility of pregnancy, menstrual history, allergies (including NSAIDs), cardiac, diabetic, epileptic and bleeding history, current medicines, previous reactions to LA, and recording of vital signs."),
    ("(vi) How do you manage the above case of fainting? (5)\n(vii) Will you extract the tooth? (2)\n(viii) What sort of complications do you need to rule out in this patient immediately? (3)", 10,
     [("(vi) Stop procedure, remove instruments, supine with legs raised, loosen clothing, airway, oxygen, monitor pulse/ BP, reassure; ammonia; if not recovering → BLS, glucose if hypoglycaemic, call help", 5),
      ("(vii) Not today/ postpone if anxious, unfit or recovery incomplete; proceed only when fully recovered and stable, with consent (fasting, premedication, supine position)", 2),
      ("(viii) Rule out: LA toxicity, intravascular injection, anaphylaxis/ allergy (diclofenac, LA), hypoglycaemia, cardiac event/ arrhythmia, seizure, hyperventilation", 3)],
     "(vi) Stop the procedure and remove anything from the mouth; lay her flat with legs raised (Trendelenburg); loosen tight clothing; keep the airway open; give oxygen; monitor pulse, blood pressure and breathing; reassure her; she should recover within a minute or two. If she does not recover, call for help, check blood glucose (give glucose if low), and start basic life support if there is no pulse or breathing. (vii) Usually postpone the extraction until she has fully recovered, eaten and is calm; if she recovers completely and insists, it can be done later the same day lying supine with good reassurance and consent - patient safety comes first. (viii) Rule out other causes of collapse: local anaesthetic toxicity or intravascular injection, anaphylaxis to LA or diclofenac, hypoglycaemia, cardiac events (arrhythmia, angina), seizure, hyperventilation, and adrenaline reaction."),
    ("(ix) What are the complications of extraction? (10)", 10,
     [("Intra-operative: failure of anaesthesia, fracture of tooth/ root, adjacent tooth damage, alveolar/ tuberosity fracture, mandible fracture, soft tissue injury, displacement of root (into sinus, lingual space), oro-antral communication, nerve injury (IAN, lingual), haemorrhage, TMJ dislocation, swallowing/ aspiration", 5),
      ("Post-operative: pain, swelling, trismus, bleeding, dry socket, infection, paraesthesia, sinusitis/ OAF, osteomyelitis/ osteonecrosis (bisphosphonates/ radiation)", 5)],
     "During extraction: failure of anaesthesia; fracture of the crown or root; damage to adjacent teeth or restorations; fracture of the alveolar bone, maxillary tuberosity or (rarely) mandible; soft tissue tears; displacement of a root into the maxillary sinus or lingual/submandibular space; oro-antral communication; injury to the inferior alveolar or lingual nerve; haemorrhage; dislocation of the TMJ; swallowing or inhaling a tooth or instrument. After extraction: pain, swelling, trismus, post-operative bleeding, dry socket (alveolar osteitis), infection, paraesthesia, oro-antral fistula or sinusitis, osteomyelitis, and osteonecrosis in patients on bisphosphonates or after radiotherapy."),
    ("(x) How do you go about managing a post extraction bleeding case that comes to you after about one/two hours of extraction? What prophylaxis would you give if your patient has mitral valve prosthesis? (5)", 5,
     [("Assess: history (drugs/ anticoagulants, bleeding disorder), vitals, clean mouth, locate source; pressure with gauze 15-30 min; LA with adrenaline, haemostatic agents (Surgicel, gelfoam), suture; tranexamic acid; investigate (CBC, coagulation) if persists, refer", 3),
      ("Prosthetic mitral valve: high risk - amoxicillin 2 g orally 1 h before (penicillin allergy: azithromycin 500 mg/ clindamycin), coordinate INR with physician", 2)],
     "Calm and seat the patient, take a quick history (anticoagulants, aspirin, bleeding disorders, liver disease), check vital signs, clean clots and find the bleeding point. Apply firm pressure with a damp gauze pack for 15-30 minutes; if bleeding continues, give LA with adrenaline, place a haemostatic agent (oxidised cellulose, gelatin sponge) and suture the socket; tranexamic acid mouthwash or local application; check blood counts and coagulation and refer if bleeding persists; give post-operative instructions. With a prosthetic mitral valve (high risk of infective endocarditis): antibiotic prophylaxis - amoxicillin 2 g orally 30-60 minutes before the procedure (if allergic, azithromycin 500 mg or clindamycin); and check INR with the physician because such patients are usually on warfarin."),
    ("(xi) Classify different types of Mandibular 3rd molar impactions. (10)", 10,
     [("Winter's (angulation): mesioangular, distoangular, vertical, horizontal, buccoangular, linguoangular, inverted", 4),
      ("Pell and Gregory: ramus relation class I, II, III; depth position A, B, C relative to occlusal plane/ cervical line of second molar", 4),
      ("Others: soft tissue vs bony (partial/ complete) impaction; WHARFE assessment; difficulty", 2)],
     "Winter's classification (angulation of the long axis relative to the second molar): mesioangular (most common), vertical, distoangular, horizontal, buccoangular, linguoangular and inverted. Pell and Gregory: relation to the ramus - class I (enough space between ramus and second molar for the crown), class II (space less than the crown width), class III (tooth mostly within the ramus); depth - position A (occlusal surface at or above the occlusal plane of the second molar), B (between the occlusal plane and cervical line), C (below the cervical line). By tissue: soft-tissue impaction, partial bony and complete bony impaction. Difficulty can also be scored (e.g. WHARFE)."),
    ("(xii) What is alveolar osteitis? Is it manageable at our set up? Explain how do you manage a case of post extraction dry socket. (5)", 5,
     [("Dry socket: loss/ breakdown of blood clot (fibrinolysis) 2-4 days after extraction, severe throbbing pain radiating to ear, bare bone, foul smell; risk factors (smoking, mandibular molars, OCP, trauma)", 2),
      ("Yes manageable: LA, gentle saline/ chlorhexidine irrigation, no curettage, obtundent dressing (zinc oxide eugenol/ Alvogyl) changed every 2-3 days, analgesics (NSAIDs), warm saline rinses, follow-up; antibiotics only if infection", 3)],
     "Alveolar osteitis (dry socket) is breakdown or loss of the blood clot in an extraction socket, usually 2-4 days after extraction - especially of lower molars, in smokers and women on oral contraceptives - causing severe throbbing pain radiating to the ear, exposed bone and bad taste or smell. Yes, it is manageable in our dental units: give local anaesthesia if needed, gently irrigate the socket with warm saline or chlorhexidine (no vigorous curettage), place an obtundent dressing such as zinc oxide eugenol or Alvogyl, change it every 2-3 days until pain settles, prescribe analgesics (NSAIDs), advise warm saline rinses and no smoking, and review; antibiotics only if there is infection."),
])
PATTERN = STANDARD
