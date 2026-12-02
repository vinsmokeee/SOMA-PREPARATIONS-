"""ME Technical Paper III (Subject Specialisation Paper), Dental Surgery, BCSE 2018 - real paper (PDF sent by the founder; exam held 7 October 2018; headed "Dentistry").
Standard pattern, same as the 2025 Dental Surgery paper (the latest), so it is ADDED to the pattern (no re-layout needed:
30 MCQ, 4 short answers x 5, Case I or Case II x 50).
MOST OF THE PAPER IS ALREADY LIVE FROM LATER PAPERS (2019-2025 repeated the 2018 questions) - recorded as 2018 appearances,
not loaded again and not padded with invented questions:
  MCQ 2 (avulsed tooth = 2022), 3 (intrauterine age = 2020), 4 (body of mandible = 2020), 6 (oral candidiasis medicine = 2020/2023),
  7 (Streptococcus mutans = 2025), 8 (measles, 5-year-old = 2020), 11 (cause of persistent pain/failure after root canal treatment =
  2021 persistent apical periodontitis), 12 (folic acid = 2023), 13 (trigeminal neuralgia = 2023), 15 (submandibular duct = 2020),
  16 (denture stomatitis = 2020/2023), 18 (lymph nodes in cancer = 2019), 20 (local anaesthetic action = 2021), 21 (commonest
  odontogenic cyst = 2020/2023), 22 (pus from a salivary duct = 2022), 24 (cheek biting = 2019), 25 (non-carious loss along the gingival
  margin = 2020/2021 abfraction), 26 (dentinal sensitivity theory = 2022), 27 (DMFT = 2019/2020), 30 (SJS = 2023);
  Part II 1 (dental caries: etiology and sequelae = 2022 dental caries short answer), 2 (tooth avulsion = 2022),
  4 (fluoride: what, role, sources in Bhutan = 2020 and 2025);
  Case I (elderly man with oral and skin blisters: the same five questions as the 2019/2023/2025 Case I);
  Case II (wisdom tooth extraction and fainting: the same eleven questions as the 2025 Case II).
  So only 3 real MCQs (10, 14, 28) and 1 short answer (Part II 3) are loaded, plus 7 new MCQs; no case.
Replaced by new MCQs (marked new): 1 (deep veins of the face - classification of the retromandibular vein differs between
books), 5 (angular cheilitis "most commonly seen in" - riboflavin, iron and fungal infection all defensible; same decision as
2019 and 2020), 9 (initial change in caries - enamel prisms vs inter-prismatic substance depends on the textbook), 17 (cause of oral
submucous fibrosis "in Bhutan" - options overlap and Bhutan data are not confirmed; same decision as 2019 and 2020), 19 (permanent teeth
"initiated by" - successional lamina covers only the successors, not the permanent molars; dental lamina also defensible),
23 (yellowish fluctuant swelling of the lower lip - mucocele is bluish, lipoma is yellowish: the key is doubtful),
29 (blood volume as a percentage of body weight - 7% or 8% depending on the source).
Kept: MCQ 10 (serial extraction: first premolars are removed before the permanent canines erupt, so the canine can move into the
space; the live serial-extraction question asks about the purpose, not the timing), 14 (IgM is the first antibody made by the fetus,
from about 20 weeks; the live question is about salivary IgA), 28 (carbamazepine for neuralgic pain; the live question asks about
cancer pain).
Part II 3 (picture of the mouth) is kept: the 2021 picture shows a fissured tongue, this one shows white lacy lines on the cheek.
Figure: public/papers/me/tech3-dental-2018-mouth.png (cropped from page 6 of the paper). Reading of the picture (white reticular
striae on the buccal mucosa with surrounding redness, an amalgam filling nearby): oral lichen planus (reticular), possibly a lichenoid
reaction. FLAGGED FOR THE DENTAL EXPERT to confirm the diagnosis from the picture.
Sources (facts checked, written in own words): Oral lichen planus - British Association of Oral Medicine / Cochrane and standard oral
medicine textbooks (Scully, Oral and Maxillofacial Medicine); IgM as first fetal antibody - standard immunology texts.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Dental Surgery): BCSE 2018, batch 1"
GROUP_TAG = "dental2018"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "dental-surgery"
ADDS_TO_PAPER = True  # 2025 is the latest Dental Surgery paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2018 Main Examination, Technical Paper III, Dental Surgery", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Dental Surgery"

MCQ = r"""[
{
"n": 1,
"stem": "Deep veins of the face include",
"opts": [
"Facial",
"Posterior auricular",
"Maxillary",
"Retro-mandibular"
]
},
{
"n": 2,
"stem": "If a patients walks into your chamber with an avulsed tooth in his hands and a bleeding mouth after RTA, what will you do?",
"opts": [
"Ask him to throw the tooth and start examining him.",
"Collect the tooth, examine other injuries and send him home with medicines.",
"Collect the tooth, examine the patient for other problems, fix the avulsed tooth and splint it.",
"Medicate and send him."
]
},
{
"n": 3,
"stem": "At what intrauterine age does tooth start to develop normally?",
"opts": [
"6 weeks",
"4 months",
"6 months",
"12 months"
]
},
{
"n": 4,
"stem": "Development of body of mandible involves which of the following?",
"opts": [
"Reichert’s cartilage",
"Meckel’s cartilage",
"Intra-membranous bone development",
"Endochondrial ossification of Meckel’s cartilage"
]
},
{
"n": 5,
"stem": "Angular cheililitis is most commonly seen in",
"opts": [
"Riboflavin deficiency",
"Iron deficiency",
"Vitamin C deficiency",
"Fungal infection"
]
},
{
"n": 6,
"stem": "One of the most effective medicine in treating oral candidiasis is",
"opts": [
"Griseofulvin",
"Penicillin",
"Nystatin",
"Amoxicillin"
]
},
{
"n": 7,
"stem": "The microorganism most commonly associated with tooth caries is",
"opts": [
"Streptococcus salivaris",
"Streptococcus mitis",
"Streptococcus mutans",
"Streptococcus pyogenes"
]
},
{
"n": 8,
"stem": "A 5 year old boy has minute white specks on the buccal mucosa opposite to first molars. A bluish red ring surrounds these spots. There is a blotchy reddish rash behind his ears and on his face. This child is suffering from...",
"opts": [
"Herpangina",
"Scarlet fever",
"Mumps",
"Measles"
]
},
{
"n": 9,
"stem": "The initial changes in dental caries usually starts with the loss of",
"opts": [
"Enamel prisms",
"Organic matrix",
"Inter-prismatic substance",
"Enamel sheath"
]
},
{
"n": 10,
"stem": "In serial extraction procedure the first premolars are extracted",
"opts": [
"after the permanent canines have erupted fully.",
"before the second premolars erupt.",
"before permanent canines erupt.",
"as soon as they erupt into the oral cavity."
]
},
{
"n": 11,
"stem": "The most common cause of Root Canal treatment failure and persisting pain is",
"opts": [
"irritating irrigants & antiseptics passed beyond apical foramen.",
"failure to sterilize the canals.",
"poor condensation and improper filling of the canals.",
"None of the above."
]
},
{
"n": 12,
"stem": "Which one of the following is given to pregnant mothers to prevent neural tube defects and other congenital anomalies?",
"opts": [
"Calcium",
"Iron Tablets",
"Folic acid",
"B-12"
]
},
{
"n": 13,
"stem": "Trigeminal neuralgia is characterized by",
"opts": [
"paralysis of face on the affected side.",
"unilateral pain with twitching of the face on the affected side.",
"extended episodes of excruciating sharp pain.",
"sharp excruciating pain unilaterally for short durations."
]
},
{
"n": 14,
"stem": "The first antibody synthesized by the human fetus is",
"opts": [
"IgG",
"IgM",
"IgA",
"IgE"
]
},
{
"n": 15,
"stem": "The salivary duct of submandibular salivary gland is",
"opts": [
"Stenson’s duct",
"Wharton’s duct",
"Bartholin’s duct",
"Sub-mandibular duct"
]
},
{
"n": 16,
"stem": "Denture stomatitis is commonly seen in",
"opts": [
"old people.",
"old people with neglected oral hygiene.",
"immuno-compromised people with poor oral and denture hygiene.",
"All of the above"
]
},
{
"n": 17,
"stem": "The most common cause of oral submucous fibrosis in Bhutan is",
"opts": [
"Alcohol",
"Doma and Alcohol",
"Doma and Tobacco",
"Betel and its products"
]
},
{
"n": 18,
"stem": "In oral cancer patients, the associated lymph nodes are",
"opts": [
"Enlarged and tender",
"Enlarged and fixed",
"Enlarged and rubbery",
"Enlarged and matted"
]
},
{
"n": 19,
"stem": "The permanent teeth are initiated by",
"opts": [
"Successional lamina",
"Dental lamina",
"Enamel organ",
"Elongated tooth buds"
]
},
{
"n": 20,
"stem": "Local anesthesia works by",
"opts": [
"Repolarization of the nerve",
"Depolarization of the nerves",
"Hyper polarization of the nerves",
"Non polarization of the nerves"
]
},
{
"n": 21,
"stem": "The most common odontogenic cyst in the oral cavity is",
"opts": [
"Lateral cyst",
"Peri-apical cyst",
"Dentigerous cyst",
"Odontogenic kerotocyst"
]
},
{
"n": 22,
"stem": "Oozing of pus from the duct of a parotid gland is a sign of",
"opts": [
"Sialolithiasis",
"Sialoadenitis",
"Mumps",
"All of the above"
]
},
{
"n": 23,
"stem": "A fluctuant swelling on the lower lip that is mildly yellowish in colour can be",
"opts": [
"Ranula",
"Mucocele",
"Fibroma",
"Lipoma"
]
},
{
"n": 24,
"stem": "Chronic cheek biting is also termed as",
"opts": [
"Morsicatio linguarum",
"Kerato-acanthosis",
"Irritation fibroma",
"Morsicatio buccarum"
]
},
{
"n": 25,
"stem": "Non carious tooth tissue loss along the gingival margin is properly termed as",
"opts": [
"Attrition",
"Abrasion",
"Abfraction",
"Erosion"
]
},
{
"n": 26,
"stem": "The most commonly accepted theory of the mechanisms of dentinal sensitivity is",
"opts": [
"Hydrodynamic theory",
"Direct innervation theory",
"Pulpal pressure theory",
"Odontoblastic receptor theory"
]
},
{
"n": 27,
"stem": "If the acronym for HIV is human immune-deficiency virus, DMFT stands for",
"opts": [
"Dental, Missing, Filled, Tooth",
"Decayed, Missing, First, Tooth",
"Decay Must Fill Today",
"Decayed, Missing, Filled, Tooth"
]
},
{
"n": 28,
"stem": "Medicine frequently used to manage neuralgic pain is",
"opts": [
"Paracetamol",
"Morphine",
"NSAIDs",
"Carbamazepine"
]
},
{
"n": 29,
"stem": "An average human being has ______ of blood volume of the body weight.",
"opts": [
"5%",
"6%",
"8%",
"7%"
]
},
{
"n": 30,
"stem": "More severe form of allergic reaction to a drug involving oral mucosa and skin is presented as",
"opts": [
"Erythema multiforme",
"Steven Johnson Syndrome",
"Excoriation",
"Mouth ulcers and neck swelling"
]
}
]"""

KEY = {
    10: ("c", "In serial extraction the first premolars are removed before the permanent canines erupt, so the canines can drop into the space."),
    14: ("b", "IgM is the first immunoglobulin made by the fetus (from about 20 weeks); IgG comes from the mother across the placenta."),
    28: ("d", "Carbamazepine is the drug of choice for trigeminal and other neuralgic pain; ordinary analgesics work poorly."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "Taste sensation from the anterior two-thirds of the tongue is carried by the",
            ["Chorda tympani branch of the facial nerve", "Glossopharyngeal nerve", "Hypoglossal nerve", "Superior laryngeal nerve"], "a",
            "The chorda tympani (facial nerve, joining the lingual nerve) carries taste from the anterior two-thirds; the glossopharyngeal nerve serves the posterior third."),
    new_mcq(2, T, "The critical pH below which enamel starts to demineralise is about",
            ["7.0", "6.5", "5.5", "3.5"], "c",
            "Enamel (hydroxyapatite) begins to dissolve at about pH 5.5; fluoridated enamel at about 4.5."),
    new_mcq(3, T, "The temporomandibular joint is classified as a",
            ["Synovial ginglymoarthrodial (hinge and gliding) joint", "Fibrous suture", "Primary cartilaginous joint", "Simple ball-and-socket joint"], "a",
            "The TMJ is a synovial joint that allows both hinge (ginglymoid) and gliding (arthrodial) movements."),
    new_mcq(4, T, "Notched, screwdriver-shaped upper central incisors (Hutchinson's incisors) are a sign of",
            ["Congenital syphilis", "Rickets", "Amelogenesis imperfecta", "Fluorosis"], "a",
            "Hutchinson's incisors, with mulberry molars and eighth-nerve deafness, belong to Hutchinson's triad of congenital syphilis."),
    new_mcq(5, T, "The most common site of oral squamous cell carcinoma in the mouth is the",
            ["Lateral border of the tongue", "Hard palate", "Dorsum of the tongue", "Attached gingiva of the upper jaw"], "a",
            "In most series the lateral and ventral borders of the tongue are the commonest intra-oral sites, followed by the floor of the mouth."),
    new_mcq(6, T, "Tetracycline taken during tooth development can cause",
            ["Yellow-brown intrinsic staining of teeth", "White lacy lines on the cheek", "Delayed eruption of teeth only", "Fused teeth"], "a",
            "Tetracycline is incorporated into developing dentine and enamel and causes permanent yellow-brown to grey intrinsic discolouration."),
    new_mcq(7, T, "Dentine is formed by the",
            ["Odontoblasts", "Ameloblasts", "Cementoblasts", "Osteoclasts"], "a",
            "Odontoblasts (from the dental papilla) form dentine; ameloblasts form enamel and cementoblasts form cementum."),
    saq(3, T, """If a patient with his mouth condition as shown in the picture below walks into your chamber, how will you approach for management? (5 marks)""",
        [("Clinical impression: white lacy (reticular) striae with red areas on the buccal mucosa, an amalgam filling nearby - oral lichen planus (reticular type), or a lichenoid reaction; usually bilateral", 1),
         ("History: duration, burning or pain with spicy food, medicines (antihypertensives, NSAIDs, antimalarials), amalgam fillings, tobacco/ doma/ alcohol, stress, skin, nail or genital lesions, hepatitis C risk, family history", 1),
         ("Examination and differential diagnosis: both cheeks, tongue, gums, skin, nails; leukoplakia, candidiasis, lichenoid drug or amalgam reaction, morsicatio (cheek biting), lupus, white sponge naevus", 1),
         ("Investigations: incisional biopsy (band-like lymphocytic infiltrate, saw-tooth rete ridges, basal cell damage) especially if red, ulcerated or doubtful; swab for candida; blood sugar, hepatitis C serology where indicated", 1),
         ("Management: reassure (chronic, relapsing, small malignant potential), remove triggers and sharp edges, stop tobacco/ doma/ alcohol, good oral hygiene; symptomatic cases topical corticosteroid (triamcinolone in adhesive base or clobetasol), antifungal cover; severe cases refer for systemic steroid; review every 6-12 months", 1)],
        """The picture shows fine white lacy lines (Wickham's striae) with surrounding redness on the buccal mucosa, near a tooth with an amalgam filling. The most likely diagnosis is oral lichen planus (reticular type); a lichenoid reaction to a drug or to amalgam must also be considered.
History: how long the lesion has been present, burning or soreness with spicy or hot food, any medicines (antihypertensives, NSAIDs, antimalarials, oral hypoglycaemics), contact with amalgam, tobacco, doma and alcohol use, stress, skin, scalp, nail or genital lesions, risk of hepatitis C, and family history.
Examination: check both cheeks, tongue, gums, palate and lips, the skin and nails; note the type (reticular, plaque, atrophic, erosive) and any ulcer or red area. Differential diagnosis: leukoplakia, candidiasis, lichenoid drug or amalgam reaction, frictional keratosis or cheek biting, lupus erythematosus, white sponge naevus.
Investigations: an incisional biopsy confirms the diagnosis (band-like lymphocytic infiltrate under the epithelium, saw-tooth rete ridges, damage to basal cells) and excludes dysplasia - essential for red, erosive or doubtful areas; a swab for candida; blood sugar and, where indicated, hepatitis C serology.
Management: explain that it is a chronic, relapsing, non-infectious condition with a small risk (about 1%) of malignant change, so regular review is needed. Remove local irritants (sharp teeth, rough restorations), replace an amalgam filling only if clearly related to the lesion, stop tobacco, doma and alcohol, keep good oral hygiene, avoid spicy food, and review any suspect drug with the physician. Symptom-free reticular lesions need no drug treatment. Painful lesions: topical corticosteroid (triamcinolone in adhesive base or clobetasol 0.05%) with antifungal cover, benzydamine or chlorhexidine rinse; severe or widespread disease: refer for a short systemic steroid course. Review every 6 to 12 months; re-biopsy any lesion that changes, ulcerates or becomes thickened or red.""",
        issues=["Diagnosis read from the picture (oral lichen planus) - dental expert to confirm."],
        image="/papers/me/tech3-dental-2018-mouth.png"),
]
PATTERN = STANDARD
