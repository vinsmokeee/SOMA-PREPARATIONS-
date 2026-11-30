"""ME Technical Paper III (Subject Specialisation Paper), Dental Surgery (Dentistry), BCSE 2022 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2025 Dental Surgery paper (the latest), so it is ADDED to the pattern. No figures in this paper.
MUCH OF THIS PAPER IS REPEATED IN THE 2023 AND 2025 DENTAL PAPERS - recorded as 2022 appearances, not loaded again and
not padded with invented questions:
  MCQ 4 (Koplik's spots = 2023 MCQ 20), MCQ 8 (trigeminal neuralgia = 2023 MCQ 21), MCQ 11 (denture stomatitis = 2023
  MCQ 24), MCQ 17 (non-carious cervical tooth loss, same options = 2023 MCQ 27), MCQ 24 (calcium hydroxide = 2023 MCQ 29),
  MCQ 30 (drug safe in pregnancy = 2023 MCQ 8); short answer 2 (removable orthodontics = 2023 short answer 3, same parts
  and marks); short answer 4 (tooth avulsion = 2023 short answer 2; the 1-mark storage-medium part is in its model answer);
  Case I (blistering mouth and skin lesions = 2025 Case I, the same seven questions) and Case II (fainting before
  extraction of 47 = 2023 Case II, the same twelve questions).
  So only 24 MCQs and 2 short answers are loaded; Section B has nothing new.
Kept as new material (similar topics only): short answer 1 is about the tongue (morsicatio linguarum), not the cheek
(2023/2025 morsicatio buccarum); MCQ 10 asks for the parotid duct (2023 asked the submandibular duct).
Fixed: MCQ 22 'endo. file' written out.
Replaced by new MCQs (marked new): 2 (angular cheilitis - vitamin C deficiency is not a usual cause, so 'all of the above'
is doubtful), 5 (serial extraction - 'before permanent canines erupt' and 'as soon as they erupt' both defensible),
6 (cause of root canal failure - sources differ between persistent infection and poor obturation), 12 (commonest cause
of oral cancer in Bhutan - could not be confirmed), 14 (local anaesthesia - no option is correct: LA blocks
depolarisation), 16 (yellowish fluctuant lower-lip swelling - mucocele is bluish, lipoma is not fluctuant),
29 (infective endocarditis organism - streptococci vs Staphylococcus aureus, sources differ).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Dental Surgery): BCSE 2022, batch 1"
GROUP_TAG = "dental2022"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "dental-surgery"
ADDS_TO_PAPER = True  # 2025 is the latest Dental Surgery paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2022 Main Examination, Technical Paper III, Dentistry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Dental Surgery"

MCQ = r"""[
{
"n": 1,
"stem": "If a patient walks into your chamber with an avulsed tooth in his hands and a bleeding mouth after RTA, what will you do?",
"opts": [
"Ask him to throw the tooth and start examining him.",
"Collect the tooth, examine other injuries and send him home with medicines.",
"Collect the tooth, examine the patient for other problems, fix the avulsed tooth and splint it.",
"Medicate and send him."
]
},
{
"n": 2,
"stem": "Angular cheililitis is most commonly seen in",
"opts": [
"riboflavin deficiency.",
"iron deficiency.",
"vitamin c deficiency.",
"All of the above"
]
},
{
"n": 3,
"stem": "One of the most effective medicines in treating oral infection is",
"opts": [
"Griseofulvin",
"Ganciclovir",
"Acyclovir",
"Amoxicillin"
]
},
{
"n": 4,
"stem": "A 5-year-old boy has minute white specks on the buccal mucosa opposite to first molars. A bluish red ring surrounds these spots. There is a blotchy reddish rash behind his ears and on his face. This child is suffering from",
"opts": [
"Herpangina",
"Scarlet fever",
"Mumps",
"Measles (koplicks spots)"
]
},
{
"n": 5,
"stem": "In serial extraction procedure the first premolars are extracted",
"opts": [
"after the permanent canines have erupted fully.",
"before the second premolars erupt.",
"before permanent canines erupt.",
"as soon as they erupt into the oral cavity."
]
},
{
"n": 6,
"stem": "The most common cause of Root canal treatment failure and persisting pain is",
"opts": [
"irritating irrigants & antiseptics passed beyond apical foramen.",
"failure to sterilize the canals.",
"poor condensation and improper filling of the canals.",
"None of the above"
]
},
{
"n": 7,
"stem": "One of the following is given to pregnant mothers to prevent neural tube defects and other congenital anomalies:",
"opts": [
"Vitamin D3.",
"Iron Tablets",
"Folic acid",
"B-12"
]
},
{
"n": 8,
"stem": "Trigeminal Neuralgia is characterized by",
"opts": [
"paralysis of face on the affected side.",
"unilateral pain with twitching of the face on the affected side.",
"extended episodes of excruciating sharp pain.",
"sharp excruciating pain unilaterally for short durations."
]
},
{
"n": 9,
"stem": "The most abundant immunoglobulin present in human saliva is:",
"opts": [
"IgG",
"IgM",
"IgA",
"IgE"
]
},
{
"n": 10,
"stem": "The salivary duct of the Parotid gland is",
"opts": [
"Wharton’s duct",
"Bartholin’s duct",
"Sub-mandibular duct",
"None of the above"
]
},
{
"n": 11,
"stem": "Denture stomatitis is commonly seen in",
"opts": [
"Old people with dentures",
"People with neglected oral hygiene",
"Immuno-compromised people with poor oral hygiene",
"All of the above"
]
},
{
"n": 12,
"stem": "The most common cause of oral cancer in Bhutan is",
"opts": [
"Alcohol",
"Doma and alcohol",
"Doma, tobacco and alcohol",
"Doma/Betel and its products"
]
},
{
"n": 13,
"stem": "In patients with Lymphoma, the associated lymph nodes are",
"opts": [
"Enlarged and tender",
"Enlarged and fixed",
"Enlarged and rubbery",
"Enlarged and matted"
]
},
{
"n": 14,
"stem": "Local anesthesia works by",
"opts": [
"Depolarization of the nerves",
"Hyper polarization of the nerves",
"Non polarization of the nerves",
"Repolarization of the nerve"
]
},
{
"n": 15,
"stem": "Oozing of pus from the duct of a salivary gland is a sign of",
"opts": [
"Sialolithiasis",
"Sialoadenitis",
"Mumps",
"All of the above"
]
},
{
"n": 16,
"stem": "A fluctuant swelling on the lower lip that is yellowish in color can be",
"opts": [
"Ranula",
"Mucocele",
"Fibroma",
"Lipoma"
]
},
{
"n": 17,
"stem": "Non carious tooth tissue loss along the gingival margin is properly termed as",
"opts": [
"Attrition",
"Abrasion",
"Abfraction",
"Erosion"
]
},
{
"n": 18,
"stem": "The most commonly accepted theory of the mechanisms of dentinal sensitivity is",
"opts": [
"Direct innervation theory",
"Pulpal pressure theory",
"Odontoblastic receptor theory",
"Hydrodynamic theory"
]
},
{
"n": 19,
"stem": "Medicine frequently used to manage cancer pain is",
"opts": [
"Paracetamol",
"Morphine",
"NSAIDs",
"Carbamazepine"
]
},
{
"n": 20,
"stem": "More severe form of allergic reaction to a drug involving oral mucosa and skin is presented as",
"opts": [
"Erythema Multiforme",
"Excoriation",
"Mouth ulcers and neck swelling.",
"SJS/TENs"
]
},
{
"n": 21,
"stem": "The most common indication for RCT is:",
"opts": [
"Fractured tooth",
"Carious tooth with pulp exposure",
"Tooth with root fracture",
"All of the above"
]
},
{
"n": 22,
"stem": "The color of the smallest sized endo. file is:",
"opts": [
"White",
"Grey",
"Pink",
"Purple"
]
},
{
"n": 23,
"stem": "To decide the treatment plan for root canal treatment, which of the following radiograph is most useful?",
"opts": [
"OPG",
"IOPA",
"CBCT",
"Bitewing"
]
},
{
"n": 24,
"stem": "Which of the following dental cement component accelerates the formation of reparative dentin?",
"opts": [
"Eugenol",
"Zinc Oxide",
"Silica",
"Calcium hydroxide"
]
},
{
"n": 25,
"stem": "One of the following restorative cement chemically bonds to the tooth:",
"opts": [
"Composite resin.",
"Glass ionomer cement",
"Dental sealants.",
"All of the above."
]
},
{
"n": 26,
"stem": "The x- ray of choice to detect the proximal caries of the anterior teeth is:",
"opts": [
"Periapical x-ray",
"Bitewing x-ray",
"Occlusal x-ray",
"None of the above"
]
},
{
"n": 27,
"stem": "Compomer restorative materials are",
"opts": [
"glass ionomer with polymer components.",
"composite resin for cervical restorations only.",
"miracle mix and glass ionomer cements.",
"resin systems with fluoride containing glasses."
]
},
{
"n": 28,
"stem": "The x- ray of choice for detection of sialolith in the submandibular salivary gland duct is:",
"opts": [
"Occlusal x-ray",
"IOPAR",
"Bitewing x-ray",
"None of the above"
]
},
{
"n": 29,
"stem": "The microorganism most commonly associated with Infective endocarditis is",
"opts": [
"Streptococcus",
"Staphylococcus",
"Lactobacilli",
"Bacteroids"
]
},
{
"n": 30,
"stem": "Which one of the following drug is SAFE to give during pregnancy?",
"opts": [
"Metronidazole",
"Amoxicillin",
"Ibuprofen",
"Carbamazepine"
]
}
]
"""
FIX = {
    22: {"stem": "The colour of the smallest-sized endodontic file is:"},
}
KEY = {
    1: ("c", "Collect the tooth, check for other injuries (head, airway, bleeding), replant the avulsed permanent tooth as soon as possible and apply a flexible splint."),
    3: ("d", "Amoxicillin is the usual first-line antibiotic for bacterial odontogenic infection; griseofulvin is antifungal, ganciclovir and acyclovir are antiviral."),
    7: ("c", "Folic acid before conception and in early pregnancy prevents neural tube defects."),
    9: ("c", "Secretory IgA is the main immunoglobulin in saliva."),
    10: ("d", "The parotid duct is Stensen's (Stenson's) duct; Wharton's duct is the submandibular duct, Bartholin's the sublingual."),
    13: ("c", "Lymphoma nodes are typically enlarged, painless and rubbery; hard fixed nodes suggest metastatic carcinoma, tender nodes infection."),
    15: ("b", "Pus from a salivary duct is a sign of (acute suppurative) sialadenitis; mumps gives clear saliva."),
    18: ("d", "Brännström's hydrodynamic theory: fluid movement in dentinal tubules stimulates pulpal nerves."),
    19: ("b", "Morphine (strong opioid) is the mainstay for moderate to severe cancer pain on the WHO analgesic ladder."),
    20: ("d", "Stevens-Johnson syndrome/ toxic epidermal necrolysis is the severe drug reaction involving mucosa and skin."),
    21: ("b", "Caries reaching the pulp (pulp exposure, irreversible pulpitis/ necrosis) is the commonest indication for RCT."),
    22: ("c", "ISO size 06 file (the smallest) has a pink handle; 08 grey, 10 purple, 15 white."),
    23: ("b", "An intra-oral periapical radiograph (IOPA) shows the whole root, canals and periapical area for planning RCT."),
    25: ("b", "Glass ionomer cement bonds chemically (ionic bond with calcium of enamel and dentine)."),
    26: ("a", "Bitewings are for posterior proximal caries; anterior proximal caries is seen on periapical films."),
    27: ("d", "Compomers (polyacid-modified composite resins) are resin systems containing fluoride-releasing ion-leachable glass."),
    28: ("a", "A mandibular occlusal radiograph shows stones in the submandibular (Wharton's) duct."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Angular cheilitis together with glossitis and seborrhoeic dermatitis is a classic sign of deficiency of", ["vitamin A", "riboflavin (vitamin B2)", "vitamin D", "vitamin K"], "b",
            "Riboflavin deficiency (ariboflavinosis) causes angular cheilitis, cheilosis, magenta glossitis and seborrhoeic dermatitis."),
    new_mcq(2, T, "Serial extraction is a planned sequence of extractions in the mixed dentition used mainly to treat", ["generalised spacing", "severe crowding from tooth size-arch length discrepancy", "skeletal class III malocclusion", "anterior open bite"], "b",
            "Serial extraction (primary canines, primary first molars, then first premolars) relieves severe crowding due to arch length deficiency."),
    new_mcq(3, T, "The main cause of persistent apical periodontitis after root canal treatment is", ["persistent microbial infection in the root canal system", "use of a rubber dam", "an intracanal calcium hydroxide dressing", "a well-condensed gutta-percha filling"], "a",
            "Bacteria that survive in, or re-enter, the canal system (missed canals, poor cleaning, leakage) are the main cause of endodontic failure."),
    new_mcq(4, T, "Which of the following is a major risk factor for oral squamous cell carcinoma?", ["Chewing tobacco and areca nut", "Using fluoride toothpaste", "High vitamin C intake", "Chlorhexidine mouthwash"], "a",
            "Tobacco (smoked or chewed), areca (betel) nut and alcohol are the main risk factors for oral cancer."),
    new_mcq(5, T, "Local anaesthetics block nerve conduction by", ["blocking voltage-gated sodium channels and preventing depolarisation", "opening potassium channels and causing hyperpolarisation", "increasing acetylcholine release", "blocking calcium entry into muscle cells"], "a",
            "Local anaesthetics bind inside voltage-gated Na+ channels, so the membrane cannot depolarise and no action potential is conducted."),
    new_mcq(6, T, "The most common site of a mucocele (mucous extravasation cyst) is the", ["lower lip", "upper lip", "hard palate", "attached gingiva"], "a",
            "Mucoceles follow trauma to minor salivary gland ducts, most often on the lower lip; they look bluish and translucent."),
    new_mcq(7, T, "Infective endocarditis following dental procedures is most often caused by", ["viridans group streptococci", "Lactobacillus species", "Candida albicans", "Clostridium tetani"], "a",
            "Oral viridans streptococci entering the blood during dental procedures are the classic cause of endocarditis of dental origin."),
    saq(1, T, """Answer the following on morsicatio linguarum.
a) What do you understand by "morsicatio linguarum"? (1 mark)
b) State the etiologies of morsicatio linguarum. (2 marks)
c) Explain the consequences of untreated morsicatio linguarum. (2 marks)""",
        [("a) Chronic tongue chewing/ biting: shaggy, frayed white hyperkeratotic patches, usually on the lateral borders of the tongue, caused by repeated self-inflicted biting", 1),
         ("b) Habitual/ parafunctional biting from stress or anxiety; sharp or broken teeth and restorations, malocclusion, crowding; tongue thrust or enlarged tongue; ill-fitting dentures/ appliances; involuntary biting (seizures, neurological disorders), biting while numb after LA", 2),
         ("c) Persistent white patches, recurrent ulceration and pain, secondary infection (e.g. candida), traumatic fibroma/ traumatic ulcer, altered taste and difficulty eating; confusion with leukoplakia or hairy leukoplakia (biopsy if doubtful); habit and its psychological cause continue", 2)],
        """a) Morsicatio linguarum is chronic tongue chewing: repeated, usually habitual biting of the tongue that produces rough, shaggy, frayed white patches of thickened keratin, mostly on the lateral borders of the tongue. It is benign and fades when the biting stops.
b) Causes: a nervous or parafunctional habit linked to stress or anxiety; sharp or broken teeth, rough restorations, crowding or malocclusion that trap the tongue; tongue thrust or an enlarged tongue; ill-fitting dentures or orthodontic appliances; involuntary biting during seizures or in some neurological disorders; and accidental biting while the tongue is numb after local anaesthesia.
c) If untreated, the white patches persist and may ulcerate, causing pain, burning, difficulty eating and altered taste; ulcers can become secondarily infected (for example with Candida); chronic trauma can produce a traumatic fibroma or a non-healing traumatic ulcer. The lesion can be confused with leukoplakia, hairy leukoplakia or other white lesions, so a biopsy is needed if the diagnosis is doubtful or the patch does not resolve after the cause is removed. The habit and its underlying stress also continue unless addressed (sharp teeth smoothed, appliance or night guard, counselling)."""),
    saq(3, T, """Answer the following on dental caries.
a) What do you understand by "dental decay"? (1 mark)
b) State the etiologies of dental caries (common theories). (2 marks)
c) Explain the sequelae of untreated dental caries. (2 marks)""",
        [("a) Dental caries: a microbial (biofilm) disease of the hard tissues of teeth - acids from bacterial fermentation of dietary carbohydrates demineralise the inorganic part, then the organic part is destroyed", 1),
         ("b) Multifactorial: host/ tooth, plaque bacteria (Streptococcus mutans, lactobacilli), sugars (substrate) and time (Keyes/ Newbrun); theories - Miller's acidogenic (chemoparasitic) theory (most accepted), proteolytic theory (Gottlieb), proteolysis-chelation theory (Schatz and Martin)", 2),
         ("c) Enamel then dentine caries, pulpitis (reversible then irreversible), pulp necrosis, apical periodontitis, abscess/ granuloma/ cyst, cellulitis and fascial space infection (e.g. Ludwig's angina), osteomyelitis, sinus tract; pain, tooth loss, poor eating and nutrition, missed school/ work; in children early loss of primary teeth, space loss and malocclusion", 2)],
        """a) Dental decay (dental caries) is a microbial disease of the calcified tissues of the teeth: bacteria in dental plaque ferment dietary carbohydrates to acids, which dissolve (demineralise) the enamel and dentine, after which the organic matrix is broken down, forming a cavity.
b) Caries is multifactorial. Keyes' triad needs a susceptible tooth (host), cariogenic bacteria (mainly Streptococcus mutans, also lactobacilli) and fermentable sugars (substrate); Newbrun added time. Common theories: Miller's acidogenic (chemoparasitic) theory - bacterial acids decalcify the tooth and the organic remnant is then destroyed - the most widely accepted; the proteolytic theory (Gottlieb) - the organic part is attacked first by proteolytic enzymes; and the proteolysis-chelation theory (Schatz and Martin) - organic breakdown products chelate and remove calcium.
c) Untreated caries progresses from enamel to dentine and reaches the pulp, causing reversible then irreversible pulpitis and pulp necrosis; infection spreads beyond the apex to cause apical periodontitis, periapical abscess, granuloma or cyst, and may spread further to cellulitis, fascial space infections such as Ludwig's angina, osteomyelitis or a draining sinus, and rarely septicaemia or cavernous sinus thrombosis. The person suffers pain, sleeplessness, difficulty eating and poor nutrition, missed school or work, and eventually tooth loss; in children, early loss of primary teeth leads to space loss and malocclusion of the permanent teeth."""),
]
PATTERN = STANDARD
