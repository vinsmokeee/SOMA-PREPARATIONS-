"""ME Technical Paper III (Subject Specialisation Paper), Dental Surgery, BCSE 2019 - real paper (PDF sent by the founder; exam held 13 Oct 2019).
Standard pattern, same as the 2025 Dental Surgery paper (the latest), so it is ADDED to the pattern (no re-layout needed:
30 MCQ, 4 short answers x 5, Case I or Case II x 50).
NEARLY THE WHOLE PAPER IS ALREADY LIVE FROM LATER PAPERS (2020-2025 repeated the 2019 questions) - recorded as 2019
appearances, not loaded again and not padded with invented questions:
  MCQ 1 (avulsed tooth = 2022), 3 (oral candidiasis medicine = 2023), 4 (Streptococcus mutans = 2025), 5 (folic acid = 2023),
  6 (trigeminal neuralgia = 2023), 8 (parotid duct = 2022), 9 (denture stomatitis = 2023), 13 (most common dental cyst =
  2023), 14 (pus from a salivary duct = 2022), 18 (dentinal sensitivity theory = 2022), 21 (SJS drug = 2023), 23 (calcium
  hydroxide and reparative dentine = 2023), 30 (lignocaine cartridge = 2023);
  Part II 1 (dental caries, theories and consequences = 2022 dental caries short answer), 2 (pericoronitis = 2020 short
  answer 1), 3 (draining sinus on the cheek from an infected tooth = 2025 short answer 3), 4 (dentifrice and fluoride = 2023
  and 2025);
  Case I (elderly man with oral and skin blisters, the same seven questions as the 2023 and 2025 Case I);
  Case II (21-year-old with rheumatic heart disease and a prosthetic mitral valve, the same eight questions as the 2020
  Case I).
  So only 10 real MCQs (+ 7 new) are loaded: no short answers and no case.
Replaced by new MCQs (marked new): 2 (angular cheilitis "most commonly seen in" - HIV, xerostomia and fungal infection all
defensible; same decision as 2020), 10 (cause of oral submucous fibrosis "in Bhutan" - the options overlap and Bhutan data
are not confirmed; same decision as 2020), 12 (local anaesthesia works by - none of the printed options is right: it
blocks depolarisation), 20 (NSAID "most frequently used at our setting" - Bhutan stock not confirmed, and the 2020 and
2021 modules made the same decision), 22 ("best" bone graft for reconstruction - depends on the defect), 27 (NSAID with a
tendency to blood dyscrasias - indomethacin and ketorolac both arguable), 29 (NSAID for acute gout - indomethacin,
naproxen and others all used).
Kept although similar to a live question (not the same question): MCQ 19 (DMFT abbreviation - the live questions give the
expansion and ask for ADA or DMFS); MCQ 16 (cheek biting = morsicatio buccarum; here the options have no 'frictional
keratosis', so one answer only); MCQ 15 (bluish lip mucocele - the live questions ask about a yellow buccal swelling and
the site of a mucocele); MCQ 17 (attrition - the live questions ask erosion, abrasion and abfraction).
Fixed: spelling in options of MCQ 16 ("Kerato-acanthosis") and MCQ 26 ("Hypovolumia", "Vaso constriction").
Figures: none.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Dental Surgery): BCSE 2019, batch 1"
GROUP_TAG = "dental2019"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "dental-surgery"
ADDS_TO_PAPER = True  # 2025 is the latest Dental Surgery paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Technical Paper III, Dental Surgery", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Dental Surgery"

MCQ = r"""[
 {
  "n": 1,
  "stem": "If a patients walks into your chamber with an avulsed tooth in his hands and a bleeding mouth after RTA, what will you do?",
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
   "Xerostomia",
   "HIV/AIDs",
   "Vitamin C deficiency",
   "Fungal infection"
  ]
 },
 {
  "n": 3,
  "stem": "One of the most effective medicine in treating oral candidiasis at our set up is",
  "opts": [
   "Griseofulvin",
   "Penicillin",
   "Nystatin",
   "Amoxicillin"
  ]
 },
 {
  "n": 4,
  "stem": "The microorganism most commonly associated with tooth caries is",
  "opts": [
   "Streptococcus salivaris",
   "Streptococcus mitis",
   "Streptococcus mutans",
   "Lactobacilli"
  ]
 },
 {
  "n": 5,
  "stem": "Which one of the following is given to expecting mothers to prevent neural tube defects and other congenital anomalies?",
  "opts": [
   "Calcium",
   "Iron Tablets",
   "Folic acid",
   "B-12"
  ]
 },
 {
  "n": 6,
  "stem": "Trigeminal neuralgia is characterized by",
  "opts": [
   "paralysis of face on the affected side.",
   "unilateral pain with twitching of the face on the affected side.",
   "extended episodes of excruciating sharp pain.",
   "sharp excruciating pain unilaterally for short durations."
  ]
 },
 {
  "n": 7,
  "stem": "Bell’s Palsy is characterized by:",
  "opts": [
   "paralysis of facial muscles on the affected side.",
   "unilateral pain with twitching of the face on the affected side.",
   "extended episodes of excruciating sharp pain.",
   "sharp excruciating pain unilaterally for short durations."
  ]
 },
 {
  "n": 8,
  "stem": "The salivary duct of Parotid salivary gland is",
  "opts": [
   "Stenson’s duct",
   "Wharton’s duct",
   "Bartholin’s duct",
   "Sub-mandibular duct"
  ]
 },
 {
  "n": 9,
  "stem": "Denture stomatitis is commonly seen in",
  "opts": [
   "old patients.",
   "old people with neglected oral hygiene.",
   "immune-compromised people with poor oral and denture hygiene.",
   "All of the above."
  ]
 },
 {
  "n": 10,
  "stem": "The most common cause of oral submucous fibrosis in Bhutan is",
  "opts": [
   "alcohol.",
   "betel nut and alcohol.",
   "betel nut and tobacco.",
   "betel nut and its products."
  ]
 },
 {
  "n": 11,
  "stem": "In cancer patients, the associated lymph nodes are",
  "opts": [
   "enlarged and tender.",
   "enlarged and fixed.",
   "enlarged and rubbery.",
   "enlarged and matted."
  ]
 },
 {
  "n": 12,
  "stem": "Local anesthesia works by",
  "opts": [
   "repolarization of the nerves.",
   "depolarization of the nerves.",
   "hyper polarization of the nerves",
   "non polarization of the nerves."
  ]
 },
 {
  "n": 13,
  "stem": "The most common cyst of dental origin in the oral cavity is",
  "opts": [
   "lateral cyst.",
   "peri-apical cyst.",
   "dentigerous cyst.",
   "All of the above."
  ]
 },
 {
  "n": 14,
  "stem": "Pain with swelling and oozing of pus from the duct of a sublingual gland is a sign of",
  "opts": [
   "Sialolithiasis",
   "Sialoadenitis",
   "Mumps",
   "Parotitis"
  ]
 },
 {
  "n": 15,
  "stem": "A fluctuant swelling on the lower lip that is bluish in colour and often changes in size can be",
  "opts": [
   "Ranula",
   "Mucocele",
   "Fibroma",
   "Lipoma"
  ]
 },
 {
  "n": 16,
  "stem": "Chronic cheek biting in a patient with the habit of nail biting is also termed as",
  "opts": [
   "Morsicatio linguarum",
   "Keratoacanthosis",
   "Irritation fibroma",
   "Morsicatio buccarum"
  ]
 },
 {
  "n": 17,
  "stem": "Non carious tooth tissue loss along the cusps and incisal edges of a tooth/teeth is scientifically termed as",
  "opts": [
   "Attrition",
   "Abrasion",
   "Abfraction",
   "Erosion"
  ]
 },
 {
  "n": 18,
  "stem": "The most commonly accepted dentinal hyper-sensitivity theory is",
  "opts": [
   "Hydrodynamic theory",
   "Direct innervation theory",
   "Pulpal pressure theory",
   "Dentinal sensitivity theory"
  ]
 },
 {
  "n": 19,
  "stem": "If AIDS stands for “ acquired immune deficiency syndrome” then, DMFT stands for",
  "opts": [
   "Dental, Missing, Filled, Tooth",
   "Decayed, Missing, First, Tooth",
   "Decay Must Fill Today",
   "Decayed, Missing, Filled, Tooth"
  ]
 },
 {
  "n": 20,
  "stem": "Most frequently used anti-inflammatory analgesic to manage dental pain at our setting is",
  "opts": [
   "Paracetamol",
   "Amoxicillin",
   "Ibuprofen",
   "Carbamazepine"
  ]
 },
 {
  "n": 21,
  "stem": "More severe form of allergic reaction Steven Johnson Syndrome (SJS) to a drug involving oral mucosa and skin may be due to",
  "opts": [
   "Amoxicillin",
   "Paracetamol",
   "Carbamazepine",
   "Ibuprofen"
  ]
 },
 {
  "n": 22,
  "stem": "The best bone graft that can be utilized for reconstruction is",
  "opts": [
   "Costo chondral graft",
   "Calvarial graft",
   "Iliac crest graft",
   "Metatarsal bone graft"
  ]
 },
 {
  "n": 23,
  "stem": "Which of the following dental cement components accelerates the formation of reparative dentin?",
  "opts": [
   "Eugenol",
   "Calcium hydroxide",
   "Zinc Oxide",
   "Silica"
  ]
 },
 {
  "n": 24,
  "stem": "Which of the following is not considered a host factor for dental caries?",
  "opts": [
   "Age",
   "Bacteria",
   "Immunity",
   "Race"
  ]
 },
 {
  "n": 25,
  "stem": "The primate spaces are related to the position of the diastema that are",
  "opts": [
   "distal to the maxillary primary canines and mesial to the mandibular primary canines.",
   "mesial to the maxillary primary canines and distal to the mandibular primary canines.",
   "distal to both maxillary and mandibular primary canines.",
   "mesial to both maxillary and mandibular primary canines."
  ]
 },
 {
  "n": 26,
  "stem": "Which of the following is common in all forms of shock?",
  "opts": [
   "Sepsis",
   "Hypovolaemia",
   "Vasoconstriction",
   "Impaired tissue perfusion"
  ]
 },
 {
  "n": 27,
  "stem": "Which of the following is a non-steroidal anti-inflammatory drug with a tendency to produce a blood dyscrasias?",
  "opts": [
   "Indomethacin",
   "Ibuprofen",
   "Ketorolac",
   "Acetaminop"
  ]
 },
 {
  "n": 28,
  "stem": "Primary dentition period is",
  "opts": [
   "from birth to 11 years of age.",
   "from 6 months to 11 years of age.",
   "from 6 months to 6 years of age.",
   "from 6 years to 11 years of age."
  ]
 },
 {
  "n": 29,
  "stem": "Which of the following NSAID is commonly used to treat acute gout?",
  "opts": [
   "Aspirin",
   "Ibuprofen",
   "Indomethacin",
   "Diclofenac sodium"
  ]
 },
 {
  "n": 30,
  "stem": "1 cartridge of 2% lignocaine contains",
  "opts": [
   "2 ml and 40 mg of lignocaine",
   "1.8 ml and 36 mg of lignocaine",
   "1.5 ml and 30 mg of lignocaine",
   "1 ml and 20 mg of lignocaine"
  ]
 }
]"""
KEY = {
    7: ("a", "Bell's palsy is a lower-motor-neurone paralysis of the facial muscles on one side; pain with twitching is not its feature."),
    11: ("b", "Metastatic nodes from cancer are enlarged, hard, painless and fixed to surrounding tissue; tender nodes suggest infection."),
    15: ("b", "A bluish fluctuant lower-lip swelling that changes in size is a mucocele (mucous extravasation cyst); a ranula lies in the floor of the mouth."),
    16: ("d", "Chronic cheek biting is morsicatio buccarum (morsicatio linguarum is tongue biting)."),
    17: ("a", "Wear of cusps and incisal edges by tooth-to-tooth contact is attrition."),
    19: ("d", "DMFT = Decayed, Missing, Filled Teeth."),
    24: ("b", "Bacteria are the agent of caries; age, immunity and race are host factors."),
    25: ("b", "Primate spaces: mesial to the upper primary canines and distal to the lower primary canines."),
    26: ("d", "Whatever the cause (hypovolaemic, cardiogenic, septic), shock means impaired tissue perfusion."),
    28: ("c", "The primary dentition period runs from about 6 months (first tooth) to 6 years (first permanent molar)."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "Ludwig's angina is a cellulitis of the",
            ["Submandibular, sublingual and submental spaces on both sides", "Parotid space only", "Temporal space only", "Pterygomandibular space only"], "a",
            "Ludwig's angina involves the bilateral submandibular, sublingual and submental spaces; it can obstruct the airway."),
    new_mcq(2, T, "Leukoplakia of the oral mucosa is best defined as",
            ["A white patch that cannot be rubbed off and cannot be characterised clinically or pathologically as any other disease", "A white patch that can be wiped off", "A red velvety patch", "A white patch caused only by candida"], "a",
            "WHO definition: a white patch or plaque that cannot be characterised clinically or pathologically as any other disease; it is potentially malignant."),
    new_mcq(3, T, "Adrenaline (epinephrine) is added to local anaesthetic solutions mainly to",
            ["Increase pain", "Prolong anaesthesia and reduce bleeding and systemic toxicity", "Make the solution acidic", "Kill bacteria"], "b",
            "The vasoconstrictor slows absorption, giving a longer and deeper block, less bleeding and lower plasma levels."),
    new_mcq(4, T, "Which of the following analgesics is usually preferred for dental pain in a patient with a peptic ulcer?",
            ["Aspirin", "Paracetamol", "Diclofenac", "Ibuprofen"], "b",
            "Paracetamol does not irritate the gastric mucosa; NSAIDs and aspirin can cause bleeding and ulcer."),
    new_mcq(5, T, "The most commonly used donor site for an autogenous cancellous bone graft is the",
            ["Iliac crest", "Femoral shaft", "Metatarsal", "Skull vault"], "a",
            "The anterior iliac crest gives plenty of cancellous bone with osteogenic cells and is the commonest donor site."),
    new_mcq(6, T, "Which of the following drugs can cause gingival overgrowth?",
            ["Phenytoin", "Amoxicillin", "Paracetamol", "Lignocaine"], "a",
            "Phenytoin, nifedipine (calcium-channel blockers) and ciclosporin cause drug-induced gingival overgrowth."),
    new_mcq(7, T, "Which drug is used for long-term prevention of attacks of gout by lowering the blood uric acid?",
            ["Allopurinol", "Indomethacin", "Aspirin", "Paracetamol"], "a",
            "Allopurinol (a xanthine-oxidase inhibitor) lowers uric acid; NSAIDs and colchicine treat the acute attack."),
]
PATTERN = STANDARD
