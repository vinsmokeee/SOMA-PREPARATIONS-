"""ME Technical Paper III (Subject Specialisation Paper), Dental Surgery, BCSE 2011 - real paper (PDF from the RCSC site,
sent by the founder; exam held 30 October 2011; headed "Dentistry"). The PDF has a text layer (8 pages, all present).
Printed layout: 30 MCQ x 1, 4 short answers x 5, Case I or Case II x 50 = STANDARD, the same as the 2025 Dental Surgery
paper (the latest), so it is ADDED to the pattern (ADDS_TO_PAPER = True, PATTERN = STANDARD).
Repeats (recorded as appearances, NOT loaded and not padded):
- MCQ 7 (first antibody synthesised by the fetus) = live 2018 MCQ; MCQ 9 (salivary duct of the parotid gland) = live 2022
  MCQ; MCQ 22 (most common odontogenic cyst) = live 2019/2021/2023 MCQ "most common cyst of dental origin".
- The whole of Case I (21-year-old man with RHD, prosthetic mitral valve and recurrent right submandibular swelling; questions
  a-g) = the live Case I of a later paper (8 questions; the same seven asks plus one more). Not loaded.
So this paper loads 27 MCQs (23 real + 4 new), 4 short answers and Case II.
Replaced by new MCQs (marked new):
- 3 (root calcification of the primary teeth "completed in" 1-2 or 3-4 years): primary roots are completed from about 1.5
  years (central incisors) to about 3 years (second molars) - the range straddles both options; no fair key.
- 6 (immunoglobulins are glycoproteins / proteins): both options are true - two right options.
- 21 (most harmful X-ray beam to the operator: secondary vs scattered rays): scatter is a form of secondary radiation and
  the primary beam is the most harmful in itself - ambiguous.
- 30 (TNM of a 3-5 cm tumour with palpable "homolateral nodes"): 3-5 cm crosses the T2/T3 limits (T2 up to 4 cm), the node
  number and size are not given, and the AJCC 8th edition also uses depth of invasion - no fair key.
Kept after checking: MCQ 2 keyed "deficient development of lobes" (a peg lateral forms when the middle labial lobe fails to
develop; source: Wikipedia, Maxillary lateral incisor, https://en.wikipedia.org/wiki/Maxillary_lateral_incisor); MCQ 5
erythromycin static at low and cidal at high concentration (KD Tripathi); MCQ 17 high salivary IgA in caries-free
individuals (the classical textbook view; the research evidence is mixed - FLAGGED); MCQ 26 odontolithiasis = calculus on
the teeth (odontolith = dental calculus).
Fixed from the PDF: MCQ 12 "Impresssin compound" -> Impression compound; MCQ 24 "Tetracyline" -> Tetracycline; MCQ 25 "Le Forte"
-> Le Fort; MCQ 27 "microbial plague" -> microbial plaque; MCQ 4 "in vitro" kept as printed would be wrong - "in utero" (the
option is not the key; corrected).
Re-layout: the short answers printed no part marks - parts and marks set by Claude (1: 2 + 3; 2: 1 + 2 + 2; 3: 2 + 3;
4: 2 + 3). Case II printed "(a, b, c, d, f: 5 marks each; g: 20 marks)" - e is not listed; e is given 5 marks so the case
totals 50 (a-f 6 x 5 + g 20).
Case II passage says a swollen "Left. cheek" but an ulcer of the "right check" - kept as printed ("check" read as cheek) and
the discrepancy is noted in the model answer (FLAGGED).
FLAGGED for the dental expert: Case II TNM (size 3 x 3 cm -> T2 if depth of invasion is 10 mm or less, AJCC 8th edition;
node category depends on node number/size, which the case does not give); MCQ 17.
Figures: none.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Dental Surgery): BCSE 2011, batch 1"
GROUP_TAG = "dental2011"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "dental-surgery"
MIN_WORDS = 0
ADDS_TO_PAPER = True  # 2025 is the latest Dental Surgery paper: its layout stays
SOURCE = {"title": "BCSE 2011 Main Examination, Technical Paper III, Dentistry", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Dental Surgery"

MCQ = r"""[
{"n": 1, "stem": "Within a tooth root, the space occupied by the pulp tissue is called:", "opts": ["Pulp chamber", "Pulp space", "Pulp canal", "Pulp cavity"]},
{"n": 2, "stem": "The peg shaped lateral incisor is formed by:", "opts": ["Deficient calcification in the formation stage.", "Deficient matrix formation.", "Wear and tear of enamel after eruption.", "Deficient development of lobes."]},
{"n": 3, "stem": "Calcification of roots of the primary teeth is normally completed in:", "opts": ["1-2 years", "3-4 years", "5-6 years", "7-8 years"]},
{"n": 4, "stem": "Calcification of Permanent First molar begins:", "opts": ["At 4 months in vitro", "At birth", "3-4 months after birth", "10-12 months after birth."]},
{"n": 5, "stem": "Erythromycin is:", "opts": ["Bacterio-static in action.", "Bacterio-cidal in action.", "Static in low but cidal in high concentration.", "Cidal in high concentration."]},
{"n": 6, "stem": "Immunoglobulins are:", "opts": ["Polysaccharides", "Glycoproteins", "Aminoacids", "Proteins"]},
{"n": 7, "stem": "The first antibodies synthesized by the human foetus are:", "opts": ["IgA", "IgG", "IgM", "IgE"]},
{"n": 8, "stem": "The first sign of human tooth development is seen during:", "opts": ["10th week of embryonic life.", "8th week of embryonic life.", "6th week of embryonic life.", "14th week of embryonic life."]},
{"n": 9, "stem": "The salivary duct of Parotid gland is:", "opts": ["Bartholins’ duct", "Wharton’s duct", "Stenson’s duct", "Lingual duct."]},
{"n": 10, "stem": "The permanent teeth are initiated by:", "opts": ["Dental lamina", "Successional lamina", "Enamel organ", "New tooth buds"]},
{"n": 11, "stem": "Enamel pearls are:", "opts": ["Found in oysters", "Found on the cusps of certain teeth.", "Found in the area of furcation of roots of permanent teeth.", "None of the above."]},
{"n": 12, "stem": "Which of the following impression material is elastic:", "opts": ["Impresssin compound material", "Zinc-oxide eugenol paste", "Alu-wax impression material", "Polysiloxane imp. material"]},
{"n": 13, "stem": "Dental Enamel constitutes Hydroxyapatite crystals and each crystal is made of several thousands of unit cells. Unit cell of Hydroxyapatite crystal is represented as:", "opts": ["Ca3 (PO4)2. Ca (OH)2", "2Ca3 (PO4)2.Ca(OH)2", "3Ca3 (PO4)2.Ca(OH)2", "4Ca3 (PO4)2.Ca(OH)2"]},
{"n": 14, "stem": "Which of the following impression materials has the most dimensional stability:", "opts": ["Polyether imp. material", "Polysulphide imp. material", "Polyvinyl-siloxane imp. material", "Polysiloxane imp. material"]},
{"n": 15, "stem": "The Ag2Hg3 phase in Amalgam mix is represented by:", "opts": ["γ Phase", "β Phase", "γ1 Phase", "γ2 Phase"]},
{"n": 16, "stem": "The main disadvantage of ZnOE impression material is:", "opts": ["Poor flow characteristics", "Inaccuracy in reproducing soft tissue details.", "Stinging sensation.", "Excessive shrinkage on hardening."]},
{"n": 17, "stem": "Caries free individuals show:", "opts": ["High levels of salivary IgA", "Low levels of salivary IgA.", "High levels of salivary IgG", "Low levels of IgM."]},
{"n": 18, "stem": "Young’s formula to calculate dose of a drug for children:", "opts": ["Age/age + 12 x Adult dose.", "Age/20 x Adult dose.", "Age + 12/age x Adult dose.", "Age/12 x Adult dose x 20."]},
{"n": 19, "stem": "Local Anaesthetic agent works by blocking:", "opts": ["Depolarization of nerve.", "Repolarization of nerve.", "Hyper polarization of nerve.", "All of the above."]},
{"n": 20, "stem": "Status epilepticus may be precipitated and can occur in a dental clinic. The first choice of drug in such an emergency is:", "opts": ["Inj. Phenytoin", "Valproic Acid", "Inj. Carbamazepine", "Inj. Diazepam"]},
{"n": 21, "stem": "Most harmful X-ray beam to the operator is:", "opts": ["The primary beam rays", "Secondary beam rays", "Scattered rays", "Tertiary beam rays"]},
{"n": 22, "stem": "The most common Odontogenic cyst in the oral cavity s:", "opts": ["Odontogenic cyst", "Keratocyst", "Perapical cyst", "Dentigerous cyst"]},
{"n": 23, "stem": "Class II division 2 Malocclusion is commonly associated with:", "opts": ["Open bite", "Cross bite", "Deep bite", "Scissor bite"]},
{"n": 24, "stem": "The mechanism of action of Tetracyline and Clindamycin antimicrobial agents is by:", "opts": ["Inhibiting cell-wall synthesis", "Interfering with DNA functions", "Inhibiting protein synthesis", "Altering cell-wall permeability"]},
{"n": 25, "stem": "Which of the following fractures involve the Maxillary antrum?", "opts": ["Le Forte I fracture", "Le Forte II fracture", "Le Forte II & III fractures", "Le Forte I & II fractures"]},
{"n": 26, "stem": "Odontolithiasis is also known as:", "opts": ["Stone in the salivary gland", "Stone in the maxillary gland", "Calculus deposits on teeth", "There is no such term"]},
{"n": 27, "stem": "The role of microbial plague is most obscure in which of the following diseases?", "opts": ["Gingivitis", "Periodontitis", "Juvenile Periodontitis", "Acute Necrotizing ulcerative gingivitis"]},
{"n": 28, "stem": "In Juvenile Periodontitis, the teeth earliest and severely affected are:", "opts": ["Incisors & first premolars", "Incisors & second premolars", "Incisors & first molars", "Incisors & second molars"]},
{"n": 29, "stem": "White gold alloys are :", "opts": ["Alloys with no gold at all", "Predominantly gold containing but whitened by the use of palladium and silver", "Contains only white gold", "Contains Zinc as whitener."]},
{"n": 30, "stem": "A patient presenting with a tumor size of 3-5cm involving the homolateral cervical lymph nodes that are not fixed but clinically palpable with suspected metastasis will be staged according to TNM classification as:", "opts": ["T1N0M0", "T2N1M0", "T2N1M1", "T2N2M0"]}
]"""

KEY = {
    1: ("c", "Within the root the pulp occupies the pulp (root) canal; the pulp chamber is in the crown and both together form the pulp cavity."),
    2: ("d", "A peg-shaped lateral incisor results from failure of development of the lobes (the middle labial lobe), so the mesial and distal lobes converge."),
    4: ("b", "Calcification of the permanent first molar begins at birth."),
    5: ("c", "Erythromycin is bacteriostatic at low concentrations and bactericidal at high concentrations."),
    8: ("c", "The dental lamina, the first sign of tooth development, appears at about the 6th week of embryonic life."),
    10: ("b", "Permanent successors are initiated by the successional lamina, a lingual extension of the dental lamina."),
    11: ("c", "Enamel pearls are small ectopic masses of enamel, usually at the furcation of roots of permanent molars."),
    12: ("d", "Polysiloxane (silicone) is an elastomeric (elastic) impression material; compound, ZOE paste and wax are rigid/ inelastic."),
    13: ("c", "Hydroxyapatite Ca10(PO4)6(OH)2 can be written 3Ca3(PO4)2.Ca(OH)2."),
    14: ("c", "Addition silicone (polyvinyl siloxane) has the best dimensional stability; pours can be delayed and repeated."),
    15: ("c", "In amalgam, gamma = Ag3Sn, gamma-1 = Ag2Hg3 and gamma-2 = Sn7-8Hg."),
    16: ("c", "The eugenol in ZOE impression paste causes a burning/ stinging sensation (and it is sticky); its flow and detail are good."),
    17: ("a", "Caries-free individuals are classically described as having high levels of salivary (secretory) IgA."),
    18: ("a", "Young's rule: child's dose = age / (age + 12) x adult dose."),
    19: ("a", "Local anaesthetics block voltage-gated sodium channels and so prevent depolarisation and impulse conduction."),
    20: ("d", "An intravenous benzodiazepine (diazepam, or lorazepam/ midazolam) is the first-line drug for status epilepticus."),
    23: ("c", "Class II division 2 has retroclined upper central incisors and a deep (increased) overbite."),
    24: ("c", "Tetracyclines (30S) and clindamycin (50S) inhibit bacterial protein synthesis."),
    25: ("d", "Le Fort I and Le Fort II fracture lines pass through the walls of the maxillary sinus (antrum); Le Fort III separates the face at the orbits/ zygomatic arches."),
    26: ("c", "Odontolith is another name for dental calculus; odontolithiasis = calculus deposits on the teeth."),
    27: ("c", "In juvenile (localised aggressive) periodontitis destruction is severe although plaque is scanty - the role of plaque is least clear."),
    28: ("c", "Localised juvenile periodontitis typically affects the first molars and incisors."),
    29: ("b", "White gold alloys contain mainly gold, whitened by palladium (and silver, or nickel in some alloys)."),
}
FIX = {
    4: {"opts": ["At 4 months in utero", "At birth", "3-4 months after birth", "10-12 months after birth."]},
    12: {"opts": ["Impression compound material", "Zinc-oxide eugenol paste", "Alu-wax impression material", "Polysiloxane imp. material"]},
    24: {"stem": "The mechanism of action of Tetracycline and Clindamycin antimicrobial agents is by:"},
    25: {"opts": ["Le Fort I fracture", "Le Fort II fracture", "Le Fort II & III fractures", "Le Fort I & II fractures"]},
    27: {"stem": "The role of microbial plaque is most obscure in which of the following diseases?"},
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "Root formation of the primary second molars is completed at about", ["3 years of age", "1 year of age", "5 years of age", "7 years of age"], "a",
            "Primary roots are completed from about 1.5 years (central incisors) to about 3 years (second molars) (Logan and Kronfeld chronology)."),
    new_mcq(2, T, "The immunoglobulin present in the highest concentration in saliva is", ["secretory IgA", "IgG", "IgM", "IgE"], "a",
            "Secretory IgA (a dimer with J chain and secretory component) is the main immunoglobulin of saliva and other secretions."),
    new_mcq(3, T, "During intraoral radiography, the main source of radiation exposure to the dental operator standing outside the primary beam is", ["scatter radiation from the patient", "radiation from the processing solutions", "the film or sensor after exposure", "the X-ray tube when it is switched off"], "a",
            "The patient's tissues scatter X-rays in all directions; the operator stands at least 2 m away, at 90-135 degrees to the beam, or behind a barrier."),
    new_mcq(4, T, "In the TNM classification of oral cancer, M1 indicates", ["distant metastasis is present", "one ipsilateral lymph node is involved", "the tumour is larger than 4 cm", "the margins are clear of tumour"], "a",
            "M describes distant metastasis: M0 none, M1 present; N describes regional lymph nodes and T the primary tumour."),
    saq(1, T, """Answer the following on caries prevention.
a) Write down the various anti-caries agents. (2 marks)
b) Explain the mechanism of action of fluoride as an anti-caries agent. (3 marks)""",
        [("a) Fluorides (water, salt, milk fluoridation; toothpastes, varnish, gels, mouthrinses, SDF); pit and fissure sealants", 1),
         ("a) Others: chlorhexidine (varnish/ gel/ rinse), xylitol and sugar substitutes, CPP-ACP (casein phosphopeptide-amorphous calcium phosphate), calcium phosphate/ arginine pastes, silver diamine fluoride, triclosan, iodine, vaccines (experimental)", 1),
         ("b) Topical (main) action: promotes remineralisation - fluoride in plaque/ saliva helps calcium and phosphate redeposit as fluorapatite/ fluorhydroxyapatite on demineralised enamel", 1),
         ("b) Inhibits demineralisation: fluorapatite is less soluble (critical pH about 4.5 against 5.5 for hydroxyapatite); calcium fluoride-like deposits act as a fluoride reservoir", 1),
         ("b) Antibacterial: inhibits bacterial enzymes (enolase, glycolysis), reduces acid production and polysaccharide storage; pre-eruptive: better crystal, rounder cusps and shallower fissures (minor)", 1)],
        """a) Anti-caries agents: (1) fluorides - systemic/ community (water, salt and milk fluoridation, fluoride supplements) and topical (fluoride toothpaste, fluoride varnish 5% NaF, APF gel, fluoride mouthrinses, silver diamine fluoride); (2) pit and fissure sealants; (3) antimicrobials - chlorhexidine (varnish, gel, rinse), triclosan, povidone-iodine; (4) remineralising agents - CPP-ACP, calcium phosphate and arginine-containing products, bioactive glass; (5) sugar substitutes - xylitol and sorbitol chewing gum; (6) experimental caries vaccines and probiotics.
b) Mechanism of action of fluoride (mainly topical, after eruption):
1. Promotes remineralisation: fluoride present in saliva and plaque fluid at low levels adsorbs onto partly dissolved enamel crystals and attracts calcium and phosphate ions, so that early (white spot) lesions remineralise; the new mineral is fluorapatite/ fluorhydroxyapatite.
2. Inhibits demineralisation: fluorapatite is less soluble in acid than hydroxyapatite (critical pH about 4.5 against about 5.5), so the enamel resists acid attack; after topical applications, calcium fluoride-like globules deposit on the enamel and act as a reservoir that releases fluoride when the pH falls.
3. Antibacterial action: fluoride (as HF) enters bacteria in acidic plaque and inhibits enzymes such as enolase, reducing glycolysis, acid production and intracellular polysaccharide storage by Streptococcus mutans.
4. Pre-eruptive (minor) effects: fluoride incorporated during development gives larger, more stable crystals and possibly rounder cusps and shallower fissures."""),
    saq(2, T, """Answer the following on pit and fissure sealants.
a) What is a dental sealant? (1 mark)
b) Give the classification and the indications of sealants. (2 marks)
c) Write down the step-wise clinical procedure of applying a sealant in a child patient. (2 marks)""",
        [("a) A sealant is a material (resin or glass ionomer) applied to the pits and fissures of occlusal surfaces to seal them physically from bacteria and food and prevent caries", 1),
         ("b) Classification: by material - resin-based (Bis-GMA/ urethane dimethacrylate) and glass ionomer/ resin-modified GIC; by polymerisation - first generation (UV light), second (self-cure/ chemical), third (visible light), fourth (fluoride-releasing); filled/ unfilled; clear/ tinted/ opaque", 1),
         ("b) Indications: deep, narrow, retentive pits and fissures; recently erupted permanent molars/ premolars (and primary molars) in caries-risk children; incipient non-cavitated enamel lesions; patients at high caries risk or with special needs", 1),
         ("c) Steps: tooth selection, clean (pumice, prophylaxis brush), wash, isolate (rubber dam/ cotton rolls), dry, etch 37% phosphoric acid 15-30 s, rinse, dry - chalky white surface, apply sealant into fissures without bubbles, light-cure (20-40 s), check retention with explorer, check occlusion and adjust, fluoride application, recall to check", 2)],
        """a) A dental (pit and fissure) sealant is a flowable material - usually a resin, or a glass ionomer cement - applied to the pits and fissures of the occlusal (and buccal/ lingual) surfaces of posterior teeth, where it bonds to the enamel and forms a physical barrier that keeps bacteria and food out of the fissures, preventing caries.
b) Classification: (1) by material - resin-based sealants (Bis-GMA or urethane dimethacrylate), glass ionomer and resin-modified glass ionomer sealants, polyacid-modified (compomer) sealants; (2) by method of polymerisation (generations) - first generation cured with ultraviolet light, second generation self-cured (chemically activated), third generation visible-light cured, fourth generation fluoride-releasing; (3) filled or unfilled; (4) clear, tinted or opaque (white).
Indications: deep, narrow, retentive pits and fissures; recently erupted permanent first and second molars (and premolars) in children and adolescents at caries risk; primary molars in high-risk young children; non-cavitated (incipient) enamel lesions in fissures; patients with high caries risk, poor hygiene or special needs; glass ionomer sealants where isolation is difficult (partly erupted teeth).
c) Clinical procedure (resin sealant): (1) select the tooth and explain the procedure to the child (tell-show-do); (2) clean the occlusal surface with a prophylaxis brush and pumice (no fluoride/ oil paste), wash; (3) isolate with rubber dam or cotton rolls and saliva ejector (with the help of an assistant); (4) dry; (5) etch with 37% phosphoric acid gel for 15-30 seconds (longer for primary teeth); (6) rinse thoroughly for 15-20 seconds and dry with oil-free air until the enamel looks frosty/ chalky white - if it is contaminated by saliva, re-etch; (7) apply the sealant with an applicator into the pits and fissures, avoiding air bubbles and overfilling; (8) light-cure for 20-40 seconds; (9) check with an explorer that it is retained and covers the fissures; (10) remove the isolation and check the occlusion with articulating paper, adjust high spots; (11) apply topical fluoride; (12) review at recall visits (every 6 months) and repair or replace lost sealant."""),
    saq(3, T, """Answer the following on dental trauma.
a) Write down the Ellis classification of tooth fractures. (2 marks)
b) How do you manage an Ellis class IV fracture? (3 marks)""",
        [("a) Ellis (and Davey): class I enamel only; II enamel and dentine, no pulp exposure; III with pulp exposure; IV traumatised tooth that becomes non-vital, with or without loss of crown structure", 1),
         ("a) Class V tooth lost (avulsion); VI root fracture with or without crown loss; VII displacement without fracture; VIII fracture of the crown en masse; IX injuries to primary teeth", 1),
         ("b) Diagnosis and emergency care: history, vitality tests, radiographs; relieve pain/ drain if infected; antibiotics if spreading infection; restore lost crown temporarily", 1),
         ("b) Mature apex: root canal treatment (access, cleaning and shaping, obturation) then restoration - composite/ crown (post and core if crown loss), bleaching for discolouration", 1),
         ("b) Immature apex: apexification (calcium hydroxide or MTA apical plug) or regenerative endodontic procedure; primary teeth: pulpectomy or extraction (protect the permanent successor); follow-up", 1)],
        """a) Ellis classification of fractures of anterior teeth (Ellis and Davey):
Class I - simple fracture of the crown involving little or no dentine (enamel only).
Class II - extensive fracture of the crown involving considerable dentine but not the pulp.
Class III - extensive fracture of the crown involving considerable dentine and exposing the pulp.
Class IV - the traumatised tooth becomes non-vital, with or without loss of crown structure.
Class V - teeth lost as a result of trauma (avulsion).
Class VI - fracture of the root, with or without loss of crown structure.
Class VII - displacement of a tooth without fracture of the crown or root.
Class VIII - fracture of the crown en masse and its replacement.
Class IX - traumatic injuries to primary teeth.
b) Management of an Ellis class IV injury (non-vital traumatised tooth):
1. Assessment - history of injury, symptoms, discolouration, sinus or swelling, mobility; sensibility tests (cold, electric pulp test - remember that a recently traumatised tooth may give a false negative, so confirm over time), percussion; periapical radiographs for root development, periapical radiolucency, root fracture and resorption.
2. Emergency care - if there is acute pain or an abscess, open the pulp chamber, extirpate the pulp, irrigate and dress with calcium hydroxide; drain any swelling; antibiotics only for spreading infection or systemic signs.
3. Definitive treatment - tooth with a mature (closed) apex: root canal treatment (cleaning, shaping, disinfection, obturation with gutta-percha and sealer) followed by restoration - composite build-up, or post and core and crown if much of the crown is lost; internal (walking) bleaching for a discoloured tooth. Tooth with an immature (open) apex: apexification with calcium hydroxide or an MTA apical plug, or a regenerative endodontic procedure to allow continued root development, then obturation and restoration.
4. Primary teeth: pulpectomy with a resorbable paste (zinc oxide-eugenol/ iodoform) if restorable, or extraction if infection threatens the permanent successor.
5. Follow-up clinically and radiographically at 3, 6 and 12 months and then yearly for healing, resorption and the permanent successor."""),
    saq(4, T, """In an OPG X-ray you find a large, distinct, multilocular, non-corticated radiolucent area associated with an impacted lower third molar.
a) Give your differential diagnosis. (2 marks)
b) Briefly describe the management of the first lesion you mention. (3 marks)""",
        [("a) Ameloblastoma (most likely: multilocular 'soap bubble/ honeycomb' radiolucency in the third molar-ramus region, often with an impacted tooth)", 1),
         ("a) Others: odontogenic keratocyst (keratocystic odontogenic tumour), dentigerous cyst (multilocular appearance) / unicystic ameloblastoma, odontogenic myxoma, central giant cell granuloma, ameloblastic fibroma, aneurysmal bone cyst, (malignancy if margins ill-defined)", 1),
         ("b) Confirm: clinical examination, CBCT/ CT for extent and cortical perforation, incisional biopsy for histopathology (follicular/ plexiform type)", 1),
         ("b) Treatment: solid/ multicystic ameloblastoma is locally aggressive - surgical resection with 1-1.5 cm margin of normal bone (marginal or segmental mandibulectomy) with removal of the impacted tooth; reconstruction (reconstruction plate, bone graft/ free fibula flap)", 1),
         ("b) Unicystic type may be treated by enucleation with peripheral ostectomy/ Carnoy's solution; long-term follow-up (recurrence for many years); rehabilitation (prosthesis/ implants)", 1)],
        """a) Differential diagnosis of a large multilocular radiolucency associated with an impacted mandibular third molar:
1. Ameloblastoma (solid/ multicystic) - the most likely: commonest in the mandibular molar-ramus region of young and middle-aged adults, multilocular "soap bubble" or "honeycomb" radiolucency, often associated with an unerupted third molar, root resorption and buccolingual expansion.
2. Odontogenic keratocyst - often in the ramus, may be multilocular, expands along the bone with little expansion, may surround an unerupted tooth.
3. Dentigerous cyst (large, with a multilocular appearance) or unicystic ameloblastoma arising in it.
4. Odontogenic myxoma ("tennis racket" or "stepladder" septa).
5. Central giant cell granuloma (usually anterior to the first molar, younger patients).
6. Others - ameloblastic fibroma (young patients), aneurysmal bone cyst, and malignancy (e.g. intraosseous carcinoma) if the margins are ill-defined and non-corticated.
b) Management of ameloblastoma:
1. Investigations - clinical examination (expansion, paraesthesia, mobility of teeth), CT or CBCT to define the extent, cortical perforation and soft-tissue spread, and an incisional biopsy for histopathological confirmation and subtype (follicular, plexiform, unicystic, desmoplastic).
2. Treatment - the solid/ multicystic ameloblastoma is benign but locally aggressive and infiltrates the marrow beyond the visible margin, so simple enucleation and curettage give a high recurrence rate. It is treated by surgical resection with a margin of about 1-1.5 cm of normal bone: marginal (rim) resection if the lower border can be preserved, or segmental mandibulectomy for large lesions, together with the impacted third molar and involved teeth; involved soft tissue is excised.
3. Reconstruction - a reconstruction plate, non-vascularised iliac crest bone graft or a vascularised free fibula flap, followed by dental rehabilitation with prostheses or implants.
4. Unicystic ameloblastoma (luminal/ intraluminal types) may be treated more conservatively by enucleation with peripheral ostectomy or Carnoy's solution, or marsupialisation followed by enucleation.
5. Long-term follow-up with clinical and radiographic review for at least 10 years, because recurrence can occur late."""),
]

C2 = """CASE II
An old man of 65 years comes to you with a history of a progressively swollen left cheek for the last one year. He gives the following medical/dental histories:
H/O: hypertension for the past four years on regular treatment; diabetes for the last two years on dietary control.
Personal habit of only social drinking of alcohol.
Non-smoker, but has had a tobacco chewing habit for 30 years.
Doma eating habit for the last 25-30 years.
The extra-oral swelling is ill-defined; the intra-oral examination reveals a huge fungating ulcer of the right cheek of 3 cm x 3 cm in size with everted margins. It is bleeding on palpation and probing. Only the local draining lymph nodes are palpable but not fixed."""
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("What is this patient suffering from?", 5,
     [("Provisional diagnosis: squamous cell carcinoma of the buccal mucosa (oral cancer)", 2),
      ("Reasons: elderly man, long tobacco chewing and doma (areca nut, betel leaf and lime) habit, progressive swelling, fungating ulcer with everted margins bleeding on touch, palpable draining nodes (possible metastasis)", 2),
      ("Notes the left/ right discrepancy in the case or other conditions to exclude (verrucous carcinoma, minor salivary gland malignancy, lymphoma, chronic traumatic/ TB ulcer) - confirm by biopsy", 1)],
     """He is most likely suffering from squamous cell carcinoma of the buccal mucosa (cheek) - oral cancer. Reasons: an elderly man with a 30-year tobacco-chewing habit and 25-30 years of doma (areca nut with betel leaf and slaked lime) chewing, plus alcohol, which are strong risk factors; a progressive swelling of the cheek over a year; an intra-oral fungating (proliferative) ulcer of 3 cm x 3 cm with everted, rolled margins that bleeds on palpation - the classic appearance of a malignant ulcer; and palpable (mobile) regional lymph nodes suggesting lymph node metastasis. The case describes the swelling on the left cheek but the ulcer on the right cheek - the side must be confirmed on examination. Other lesions to exclude include verrucous carcinoma, a minor salivary gland malignancy, lymphoma and chronic infective or traumatic ulcers; the final diagnosis rests on biopsy."""),
    ("What are the investigations that you would like to carry out to confirm your diagnosis?", 5,
     [("Incisional biopsy from the margin of the ulcer (including normal tissue, avoiding necrotic centre) for histopathology - the confirmatory test; grading", 2),
      ("Nodes: FNAC (ultrasound-guided) of palpable nodes", 1),
      ("Imaging for staging: OPG, CT/ MRI of face and neck (bone invasion, depth, nodes), chest X-ray/ CT; PET-CT where available", 1),
      ("Pre-treatment/ systemic: blood counts, blood sugar/ HbA1c, renal and liver function, ECG (hypertension, diabetes), viral markers; endoscopy for second primaries (panendoscopy)", 1)],
     """1. Incisional biopsy - a wedge from the active margin of the ulcer including some adjacent normal-looking tissue, avoiding the necrotic centre, sent for histopathology; this confirms squamous cell carcinoma and gives the grade (well, moderately or poorly differentiated). Toluidine blue staining may guide the site.
2. Lymph nodes - fine-needle aspiration cytology of the palpable nodes, preferably ultrasound-guided.
3. Imaging for staging - OPG for bone involvement of the mandible/ maxilla; contrast CT or MRI of the face and neck to show the depth of invasion, bone and soft-tissue spread and cervical nodes; chest X-ray or CT chest for lung metastases; PET-CT where available for distant spread.
4. Panendoscopy (or at least careful examination of the upper aerodigestive tract) for synchronous second primary tumours, common in tobacco users.
5. Pre-treatment fitness tests - complete blood count, blood sugar and HbA1c (diabetes), renal and liver function, electrolytes, ECG and blood pressure control (hypertension), coagulation profile, viral markers (HIV, hepatitis B and C) before surgery."""),
    ("Write down the various causes of oral cancer.", 5,
     [("Tobacco: smoked (cigarettes, bidi, reverse smoking) and smokeless (chewing tobacco, khaini, gutka, snuff); areca (betel) nut/ betel quid/ doma", 2),
      ("Alcohol (synergistic with tobacco); HPV (especially oropharynx); UV light (lip)", 1),
      ("Others: potentially malignant disorders (leukoplakia, erythroplakia, oral submucous fibrosis, lichen planus), chronic trauma/ sharp teeth/ ill-fitting dentures, poor oral hygiene, nutritional deficiency (iron, vitamins A/C), immunosuppression, syphilis, candidiasis, genetic factors, age/ male sex", 2)],
     """Oral cancer is multifactorial. Causes and risk factors:
1. Tobacco - smoked (cigarettes, bidis, pipes, cigars, reverse smoking) and smokeless (chewing tobacco, khaini, gutka, zarda, snuff, tobacco in betel quid); smokeless tobacco is the main cause of cheek and gingivobuccal cancer in South Asia.
2. Areca (betel) nut and betel quid - including doma/ pan (areca nut, betel leaf and slaked lime) with or without tobacco; areca nut is a Group 1 carcinogen (IARC) and causes oral submucous fibrosis.
3. Alcohol - an independent risk factor that acts synergistically with tobacco.
4. Viruses - human papillomavirus (HPV-16, especially oropharyngeal cancer); possibly Epstein-Barr virus.
5. Sunlight (ultraviolet radiation) - lip cancer.
6. Oral potentially malignant disorders - leukoplakia, erythroplakia, oral submucous fibrosis, oral lichen planus, actinic cheilitis.
7. Chronic irritation - sharp or broken teeth, ill-fitting dentures, poor oral hygiene (suggested).
8. Nutritional deficiencies - iron deficiency (Plummer-Vinson syndrome), low intake of fruits and vegetables (vitamins A, C, E).
9. Immunosuppression (HIV, transplant patients), chronic candidiasis, tertiary syphilis (historical).
10. Genetic and other factors - family history, genetic syndromes (Fanconi anaemia, dyskeratosis congenita), increasing age and male sex."""),
    ("What are the most common oral cancers seen in the South-East Asia region?", 5,
     [("Oral squamous cell carcinoma (over 90% of oral cancers)", 2),
      ("Commonest sites in the region: buccal mucosa/ gingivobuccal sulcus and tongue (linked to betel quid, areca nut and smokeless tobacco); also lower alveolus/ gingiva, floor of mouth, lip", 2),
      ("Variants/ others: verrucous carcinoma (smokeless tobacco), carcinoma arising in oral submucous fibrosis; less common minor salivary gland tumours, lymphoma, melanoma", 1)],
     """More than 90% of oral cancers are squamous cell carcinomas. In the South-East Asia region (India, Bangladesh, Sri Lanka, Nepal, Bhutan, Myanmar, Thailand and others), where betel quid, areca nut and smokeless tobacco are widely chewed, the commonest are: squamous cell carcinoma of the buccal mucosa (cheek) and the gingivobuccal complex (gingivobuccal sulcus, lower alveolus/ gingiva), where the quid is held; and carcinoma of the tongue (lateral border), which is also common. Other sites are the floor of the mouth, the retromolar region, the palate (reverse smoking) and the lip. Verrucous carcinoma - a slow-growing, warty, well-differentiated variant - is linked to chewing tobacco, and carcinoma arising in oral submucous fibrosis is typical of areca nut users. Less common oral cancers include minor salivary gland malignancies (mucoepidermoid and adenoid cystic carcinoma), lymphomas, sarcomas and melanoma."""),
    ("Write down the TNM classification for this patient.", 5,
     [("TNM explained: T primary tumour size/ depth of invasion; N regional nodes; M distant metastasis", 1),
      ("T: 3 x 3 cm (more than 2 cm, not more than 4 cm) = T2 (AJCC 8th: if depth of invasion is 10 mm or less; more than 10 mm = T3)", 2),
      ("N: palpable mobile ipsilateral nodes - N1 if single 3 cm or less (no extranodal extension); N2b if multiple ipsilateral 6 cm or less; confirmed by imaging/ FNAC", 1),
      ("M0 if no distant metastasis on work-up; stage: T2N1M0 = stage III (T2N2bM0 = stage IVA)", 1)],
     """TNM (AJCC/UICC, 8th edition) for oral cavity cancer: T describes the primary tumour (size and depth of invasion, DOI), N the regional lymph nodes and M distant metastasis.
T: the ulcer measures 3 cm x 3 cm, i.e. more than 2 cm but not more than 4 cm in greatest dimension, so it is T2 if the depth of invasion is 10 mm or less (if the DOI is more than 10 mm it becomes T3; T4a if it invades bone, skin of the face or deep structures - to be checked by imaging).
N: the local draining (ipsilateral) nodes are palpable but mobile. If there is a single ipsilateral node of 3 cm or less without extranodal extension, it is N1; if several ipsilateral nodes are involved, none more than 6 cm, it is N2b. The case gives neither number nor size, so N is confirmed by CT/ultrasound and FNAC.
M: no distant metastasis is mentioned - M0 (after chest imaging).
Likely classification: T2 N1 M0 (stage III); if multiple nodes, T2 N2b M0 (stage IVA)."""),
    ("Write down the dental precautions one has to take prior to and after subjecting the patient to radiation therapy.", 5,
     [("Before: full oral and radiographic assessment; oral hygiene instruction and scaling; extract teeth with poor prognosis (and those in the radiation field) at least 10-14 (ideally 14-21) days before radiotherapy with primary closure; restore carious teeth; remove sharp edges; fluoride trays/ custom carriers; remove/ adjust prostheses", 2.5),
      ("After: daily topical fluoride (gel in trays, 5000 ppm toothpaste), chlorhexidine rinses; manage mucositis, xerostomia (saliva substitutes, sialogogues), candidiasis, trismus (jaw exercises); avoid extractions in irradiated bone - if unavoidable, atraumatic with antibiotics and/ or hyperbaric oxygen (osteoradionecrosis); dentures only after healing; regular recall", 2.5)],
     """Before radiotherapy (ideally 2-3 weeks before it starts):
1. Complete oral examination with OPG and periapical radiographs; plan with the radiation oncologist (fields and dose).
2. Oral hygiene instruction, scaling and polishing; motivation about lifelong care.
3. Extract teeth with poor prognosis - grossly carious, periodontally hopeless, non-restorable or partly erupted teeth in the radiation field - atraumatically, with smoothing of bone and primary closure, at least 10-14 days (ideally 2-3 weeks) before radiotherapy so the sockets heal.
4. Restore carious teeth, treat endodontically teeth that can be saved, smooth sharp cusps and restorations; remove orthodontic bands and metallic restorations that cause scatter if needed.
5. Make custom fluoride trays and start daily fluoride; check and adjust dentures (often left out during treatment).
After (and during) radiotherapy:
1. Daily topical fluoride - 1.1% neutral sodium fluoride gel in custom trays or high-fluoride (5000 ppm) toothpaste - for life, against radiation caries; chlorhexidine rinses; strict oral hygiene with a soft brush.
2. Mucositis care - bland mouthwashes (saline-soda), topical anaesthetics, analgesics, nutrition support; treat candidiasis with antifungals.
3. Xerostomia - frequent sips of water, saliva substitutes, sugar-free gum, pilocarpine where suitable; avoid sugary foods, alcohol and tobacco.
4. Trismus - jaw-opening exercises (tongue blades, devices).
5. Avoid extractions and surgery in irradiated bone because of the risk of osteoradionecrosis; prefer endodontic treatment and decoronation. If extraction is unavoidable, do it atraumatically with antibiotic cover and consider hyperbaric oxygen or pentoxifylline-tocopherol protocols.
6. New dentures only after the mucosa has healed (about 6 months or more); review every 3 months, watching for recurrence."""),
    ("How would you manage such a case? What are the treatment options for him?", 20,
     [("Multidisciplinary team (oral and maxillofacial/ head and neck surgeon, radiation and medical oncologist, dentist/ prosthodontist, nutritionist, counsellor); counselling and consent; stop tobacco, doma and alcohol", 3),
      ("Pre-operative optimisation of hypertension and diabetes (insulin around surgery), anaesthesia fitness; pre-radiation dental care", 3),
      ("Surgery (main treatment for resectable buccal mucosa cancer): wide local excision with 1-1.5 cm margins (with marginal/ segmental mandibulectomy or maxillectomy if bone involved) + neck dissection (selective/ modified radical depending on N stage) ; tracheostomy if needed", 5),
      ("Reconstruction: local/ regional flaps (buccal fat pad, nasolabial, pectoralis major myocutaneous) or free flaps (radial forearm, anterolateral thigh, fibula for bone)", 3),
      ("Adjuvant: post-operative radiotherapy (T3/T4, N+, close margins, perineural/ lymphovascular invasion), concurrent chemoradiation with cisplatin for positive margins or extranodal extension; radical chemoradiation or palliative care if unresectable/ unfit", 4),
      ("Follow-up and rehabilitation: regular review (every 1-3 months first year), speech and swallowing therapy, prosthetic rehabilitation (obturator/ implants), nutrition, psychosocial support, screening for second primary", 2)],
     """Management follows confirmation by biopsy and full staging, and is planned by a multidisciplinary tumour board.
1. Team and counselling - oral and maxillofacial/ head and neck surgeon, radiation oncologist, medical oncologist, dental surgeon and prosthodontist, anaesthetist, nutritionist, speech and swallowing therapist, nurse and counsellor. Explain the diagnosis, options, results and risks to the patient and family and obtain informed consent. Stop tobacco chewing, doma and alcohol completely (counselling, nicotine replacement), as continuing them worsens healing and raises the risk of recurrence and second cancers.
2. Medical optimisation - control blood pressure (continue antihypertensives) and diabetes (blood sugar and HbA1c; switch from diet control to insulin around major surgery), assess cardiac and renal function and fitness for general anaesthesia; nutritional support (nasogastric feeding if intake is poor); pre-radiation dental assessment and extractions.
3. Treatment options:
a) Surgery - the main treatment for resectable buccal mucosa carcinoma (T2 with nodes): wide local excision of the tumour with 1-1.5 cm margins of normal tissue (through-and-through cheek excision if skin is involved), with marginal mandibulectomy or segmental mandibulectomy/ partial maxillectomy if the bone is close or involved; frozen-section checks of the margins. Neck dissection on the same side - modified radical neck dissection for clinically positive nodes (selective neck dissection, levels I-III/ IV, for a node-negative neck). Temporary tracheostomy may be needed to protect the airway.
b) Reconstruction - buccal fat pad or nasolabial flap for small defects; pectoralis major myocutaneous flap (widely used, reliable); free flaps such as the radial forearm or anterolateral thigh flap for the cheek lining, and the free fibula flap if a segment of mandible is removed.
c) Adjuvant therapy - post-operative radiotherapy (about 60 Gy in 30 fractions over 6 weeks) for advanced T stage, positive nodes, close margins, perineural or lymphovascular invasion; concurrent chemoradiotherapy with cisplatin for positive margins or extranodal extension.
d) Non-surgical options - radical radiotherapy or chemoradiotherapy if he is unfit for or refuses surgery; brachytherapy for selected small lesions; targeted therapy (cetuximab) or immunotherapy in recurrent/ metastatic disease.
e) Palliative care if the disease is incurable - pain control, palliative radiotherapy or chemotherapy, nutrition and wound care, psychosocial and family support.
4. Rehabilitation and follow-up - speech and swallowing therapy, jaw exercises for trismus, prosthetic rehabilitation (dentures, obturators, implants in reconstructed bone), nutrition; review every 1-3 months in the first year, every 2-4 months in the second year and less often later, with clinical examination and imaging for recurrence and second primaries; lifelong tobacco and areca-nut abstinence and fluoride care after radiotherapy."""),
])
PATTERN = STANDARD
