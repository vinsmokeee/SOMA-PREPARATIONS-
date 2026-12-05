"""ME Technical Paper III (Subject Specialisation Paper), Dental Surgery, BCSE 2010 - real paper (RCSC PDF; exam held 24
November 2010; headed 'Dentistry'). The PDF has a text layer; the cover states 11 pages and all 11 are present
(instructions, MCQs on pages 2-8, short answers on page 9, cases on pages 10-11). No figures or tables.
Printed layout: 30 MCQ x 1, 4 short answers x 5, Case 1 or Case 2 x 50 = STANDARD, the same as the 2025 Dental Surgery
paper (the latest), so it is ADDED to the pattern (ADDS_TO_PAPER = True, PATTERN = STANDARD).
Repeats (recorded as 2010 appearances, NOT loaded and not padded) - the 2019 paper reused many 2010 items:
- MCQ 18 (cement component that accelerates reparative dentin = live 2019/2020/2023 MCQ), 19 (not a host factor for
  caries = live 2019), 22 (primate spaces = live 2019), 24 (common in all forms of shock = live 2019), 26 (trigeminal
  neuralgia is characterised by = live 2018/2019/2023), 30 (primary dentition period = live 2019).
- Short answer 4 (role of fluoride in caries prevention and its action) = the live 2011 short answer part 'Explain the
  mechanism of action of fluoride as an anti-caries agent' (and the live 'dentifrice ... fluoride ... role in caries
  prevention, and how?'). Not loaded.
So this paper loads 24 MCQs (20 real + 4 new), 3 short answers and both cases.
Kept although similar: MCQ 13 (organism of infective endocarditis after dental manipulation) - the only live MCQ asking
this is a NEW question written by Claude (2022 N7), so the real 2010 item is kept; MCQ 17 (best bone graft) was replaced
for its own reason (below), not as a repeat; MCQ 28 (mandibular eruption sequence) beside the live maxillary sequence MCQ;
short answer 1 (signs and symptoms of anaphylaxis) beside the live 1-mark 'define anaphylactic reaction' part; Case 2
(cracked tooth) beside the live MCQ 'The pain from a cracked tooth is usually'; Case 1 (xerostomia) beside the live MCQ
'A person suffering from xerostomia is more likely to have'.
Replaced by new MCQs (marked new):
- 1 (fibrous maxillary frenum with a midline diastema in a child): textbooks differ - observe until the permanent canines
  erupt, or close the space orthodontically and then do a frenectomy; 'treated by frenectomy' and 'observe' both
  defended -> N1 (blanch test).
- 8 (most common method to alter the setting of ZOE impression paste): adding a drop of water ACCELERATES setting (the
  option says it prolongs), and temperature, inert oils and paste ratio are all used - no single right option -> N2.
- 17 ('the best bone graft which can be utilized for reconstruction'): no site or defect given - iliac crest, rib
  (costochondral for the TMJ), calvarium and fibula are each 'best' for different defects -> N3.
- 20 (features of the naso-alveolar cyst): the naso-alveolar (nasolabial) cyst is a soft-tissue cyst that usually shows
  no radiographic change (as MCQ 23 of the same paper keys), and the options describe radiolucencies of other cysts (the
  inverted-pear radiolucency is the old 'globulomaxillary' picture) - no right option -> N4.
Kept after checking: MCQ 3 keyed loss of blood clot (dry socket, the most common complication after extraction of
mandibular teeth); MCQ 7 'all of the above' (blood solubility, cerebral blood flow and inspired partial pressure all
govern the speed of induction); MCQ 15 keyed Actinobacillus actinomycetemcomitans (now Aggregatibacter
actinomycetemcomitans - noted in the option); MCQ 21 incomplete obturation (Ingle's Washington study); MCQ 25 indomethacin
(blood dyscrasias such as agranulocytosis and aplastic anaemia); MCQ 29 ramus of the mandible (Enlow's V principle).
Fixed from the PDF: MCQ 6 'Aluminiasilicate' -> 'Aluminosilicate', 'poly carboxylic' -> 'polycarboxylic'; MCQ 9 'With
gingivectomy' -> 'Gingivectomy'; MCQ 13 'Viridians streptococcus' -> 'Viridans streptococci', 'Staph. Aureus' ->
'Staph. aureus'; MCQ 15 'Eikanella' -> 'Eikenella', 'Actino mycetens comitans' -> 'Actinobacillus actinomycetemcomitans',
'Eubactirium bacilli' -> 'Eubacterium species'; MCQ 16 'inter proximal' -> 'interproximal'; MCQ 25 'dyscriasis' ->
'dyscrasia'.
Case 2 i referred to 'the methods described in (f)': written out as the tests of that question, since each part is shown on its own.
Re-layout: the short answers printed no parts or part marks - each is one 5-mark question with key points set by Claude.
Both cases printed nine questions (a-i) with no marks; marks set by Claude so each case totals 50 (Case 1: 6, 5, 6, 5, 4,
8, 4, 8, 4; Case 2: 6, 5, 6, 6, 4, 6, 8, 5, 4).
FLAGGED for the dental expert: Case 1 Sjogren's classification (2016 ACR/EULAR criteria used), salivary flow cut-offs;
Case 2 restorations for cracked teeth.
Figures: none.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy, json as _json
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Dental Surgery): BCSE 2010, batch 1"
GROUP_TAG = "dental2010"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "dental-surgery"
MIN_WORDS = 0
ADDS_TO_PAPER = True  # 2025 is the latest Dental Surgery paper: its layout stays
SOURCE = {"title": "BCSE 2010 Main Examination, Technical Paper III, Dentistry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Dental Surgery"

_M = [  # repeats 18, 19, 22, 24, 26, 30 are not listed
    (1, "In a child, a fibrous maxillary frenum associated with a diastema between central incisors should be", ["Treated by frenectomy", "Observed until permanent canines erupt", "Surgically removed before initiating orthodontic treatment", "Left alone because the condition will self-correct"]),
    (2, "Dental wax pattern should be invested as soon as possible because of danger of", ["Distortion due to relaxation of internal stresses", "Drying of wax pattern", "Continued expansion of wax", "Reduction in flow of wax"]),
    (3, "Of the following the most common complication after surgical removal of mandibular tooth is", ["Loss of blood clot", "Difficulty in swallowing", "Paraesthesia of lingual nerve", "Post operative haemorrhage"]),
    (4, "Classification of bony defects that is most helpful in determining the likelihood of repair after periodontal treatment is based on", ["Depth of bone defect", "Number of bone walls involved", "Distance between the facial – lingual walls", "Distance from the crest of defect to cemento-enamel junction (CEJ)"]),
    (5, "A major criterion to differentiate between true Class III and pseudo Class III malocclusion", ["Forward shift of the mandible during closure", "Degree of anterior cross bite", "Presence of bilateral cross bite", "Occlusal relationship between upper and lower molars"]),
    (6, "Glass ionomer cement is composed of", ["Zinc oxide powder and polycarboxylic liquid", "Zinc oxide powder and phosphoric acid liquid", "Aluminosilicate powder and polycarboxylic liquid", "Aluminosilicate powder and phosphoric acid"]),
    (7, "Rapid onset of inhalational general anaesthesia depends on", ["Blood solubility", "Cerebral blood flow", "Partial pressure of general anaesthesia", "All of the above"]),
    (8, "The most common method to alter the setting of impression paste is", ["Alter the temperature of glass slab and spatula", "Vigorous mixing helps in sharp reduction of setting time", "Addition of inert oils is most successful way of prolonging setting time", "Addition of a drop of water helps prolong working time and setting time"]),
    (9, "Dilantin hyperplasia is treated with", ["Gingivectomy", "Gingivoplasty", "Apically repositioned flap", "Curettage"]),
    (10, "A child who had a congenital defect of cleft lip and cleft palate is most likely to suffer from which kind of malocclusion", ["Bilateral posterior cross bite", "A collapsed anterior mandibular arch", "Protrusion and spacing of maxillary anterior teeth", "Class II Division 1 malocclusion"]),
    (11, "A reliable guide for positioning maxillary anterior teeth in complete denture is", ["Fovea palatinae", "Incisive papillae", "Maxillary ridge", "Rugae"]),
    (12, "Which of the following respiratory conditions is most alarming during patient sedation in dental clinic?", ["Apnea", "Dyspnea", "Hyperpnea", "Tachypnea"]),
    (13, "The most common organism causing infective endocarditis following dental manipulation is", ["Viridans streptococci", "Staph. aureus", "Group A streptococci", "Gram-negative rod"]),
    (14, "The major reason for replacement of prematurely lost maxillary primary incisors via a fixed or removable appliance in primary dentition is", ["Speech, aesthetics and psychological reasons", "Form and function", "Arch perimeter requirements in the transitional dentition", "Incising and mastication"]),
    (15, "The predominant bacterial species associated with localized juvenile periodontitis is:", ["Eikenella corrodens", "Fusobacterium nucleatum", "Actinobacillus actinomycetemcomitans (now Aggregatibacter actinomycetemcomitans)", "Eubacterium species"]),
    (16, "An incipient carious lesion on an interproximal surface is usually located", ["At the contact point", "Facial to the contact point", "Gingival to the contact point", "Lingual to the contact point"]),
    (17, "The best bone graft which can be utilized for reconstruction is:", ["Costo chondral graft", "Calvarial graft", "Iliac crest graft", "Metatarsal bone graft"]),
    (20, "Which of the following features are of naso-alveolar cyst?", ["An ovoid shaped radiolucency above the lateral incisor and canine teeth", "Erosion of base above lateral incisor and canine teeth", "An inverted funnel shaped radiolucent lesion above the roots of lateral incisor and canine teeth", "A pear-shaped radiolucent lesion between roots of lateral incisor and canine teeth"]),
    (21, "The most common cause of endodontic failure is", ["Overfilled canal", "Broken instruments", "Incomplete obturation", "None of the above"]),
    (23, "Which of the following is a soft tissue cyst which does not produce radiographic changes?", ["Nasolabial cyst", "Nasopalatine cyst", "Mid alveolar cyst", "Palatine cyst"]),
    (25, "Which of the following is a nonsteroidal anti-inflammatory agent with a tendency to produce a blood dyscrasia?", ["Indomethacin", "Ibuprofen", "Ketorolac", "Acetaminophen"]),
    (27, "The proximal portion of a Class II cavity preparation in a primary molar extends rather deep gingivally. A satisfactory gingival seat may not be obtained because of which of the following?", ["The primary teeth have a marked cervical constriction", "The proximal contact of primary molar is broad and flat", "The facial-lingual surface of primary first molar converge occlusally", "The enamel rods in the gingival third of the primary first molar extend occlusally"]),
    (28, "Generally, in majority of children the sequence of eruption of permanent teeth in mandible is", ["1-6-2-3-5-4-7-8", "6-1-2-4-5-3-7-8", "6-1-2-3-4-5-7-8", "6-1-2-4-3-5-7-8"]),
    (29, "The “V” principle of growth is best illustrated by the", ["Nasal septum", "Ramus of mandible", "Mandibular symphysis", "Spheno- occipital synchondrosis"]),
]
MCQ = _json.dumps([{"n": n, "stem": s, "opts": o} for n, s, o in _M], ensure_ascii=False)

KEY = {
    2: ("a", "Wax has a high coefficient of thermal expansion and stresses are locked in while it is shaped; on standing these stresses relax and the pattern distorts, so it is invested at once."),
    3: ("a", "Loss or breakdown of the blood clot (dry socket, alveolar osteitis) is the commonest complication after extraction, especially of mandibular molars."),
    4: ("b", "Goldman and Cohen classified intrabony defects by the number of remaining bony walls (one, two, three); three-walled defects have the best chance of regeneration."),
    5: ("a", "In pseudo Class III the patient can bring the incisors edge to edge in centric relation and the mandible shifts forward on closure because of an incisal interference; a true skeletal Class III shows no such shift."),
    6: ("c", "Glass ionomer cement is a fluoro-aluminosilicate glass powder mixed with a polyalkenoic (polyacrylic, polycarboxylic) acid liquid."),
    7: ("d", "Speed of induction depends on the inspired concentration (partial pressure), the agent's blood/ gas solubility (low solubility = fast), alveolar ventilation, cardiac output and cerebral blood flow."),
    9: ("a", "Phenytoin (Dilantin)-induced gingival overgrowth is removed by gingivectomy (with gingivoplasty to recontour), plus plaque control and, where possible, a change of drug."),
    10: ("a", "Clefts and their surgical repair restrict maxillary growth; the narrow, collapsed maxillary arch gives posterior cross bites (often bilateral) and a tendency to Class III."),
    11: ("b", "The incisive papilla is a stable landmark: the labial surfaces of the maxillary central incisors are usually placed about 8-10 mm in front of its centre."),
    12: ("a", "Apnoea - cessation of breathing - is the most dangerous sign during sedation and needs immediate airway support and oxygen."),
    13: ("a", "Viridans group streptococci from the mouth enter the blood during dental procedures and are the classic cause of endocarditis of dental origin."),
    14: ("a", "After primary incisors are lost early, the arch length of the anterior segment is rarely lost once the primary canines have erupted, so replacement is mainly for speech, appearance and the child's confidence."),
    15: ("c", "Localised juvenile (now localised aggressive, Stage III/IV Grade C molar-incisor pattern) periodontitis is strongly associated with Actinobacillus (Aggregatibacter) actinomycetemcomitans."),
    16: ("c", "Plaque collects just below the contact point, so the earliest proximal caries starts gingival to the contact area."),
    21: ("c", "In Ingle's classic study incomplete obturation (poor seal, leakage) caused more than half of endodontic failures."),
    23: ("a", "The nasolabial (naso-alveolar) cyst lies in the soft tissue of the upper lip below the ala of the nose and usually causes no bony radiographic change."),
    25: ("a", "Indomethacin can cause blood dyscrasias (agranulocytosis, aplastic anaemia, thrombocytopenia); acetaminophen is not an NSAID in the strict sense."),
    27: ("a", "Primary molars have a marked cervical constriction, so a deep proximal box quickly narrows and a proper gingival seat cannot be formed."),
    28: ("c", "In the mandible the usual sequence is first molar, central incisor, lateral incisor, canine, first premolar, second premolar, second molar, third molar (6-1-2-3-4-5-7-8)."),
    29: ("b", "Enlow's V principle: many facial bones grow in a V shape, adding bone on the inner side and removing it from the outer side so that the V moves towards its wide end - best shown by the mandibular ramus/ condyle."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "The 'blanch test', in which the upper lip is pulled outwards to see if the palatal papilla turns white, is used to assess", ["an abnormal (aberrant) maxillary labial frenum", "the vitality of the maxillary central incisors", "the depth of gingival pockets", "the presence of a mucocele"], "a",
            "Lifting the lip stretches the frenum; if the incisive papilla behind the central incisors blanches, the frenum is attached abnormally low (papillary type) and may maintain a midline diastema."),
    new_mcq(2, T, "Which dental cement was the first to bond chemically to tooth structure, by chelation with calcium?", ["Zinc polycarboxylate cement", "Zinc phosphate cement", "Zinc oxide eugenol cement", "Silicate cement"], "a",
            "Zinc polycarboxylate cement (Smith, 1968) was the first adhesive cement: its polyacrylic acid chelates calcium in enamel and dentine; glass ionomers later used the same chemistry."),
    new_mcq(3, T, "The nasopalatine duct (incisive canal) cyst typically appears on a radiograph as", ["a well-defined midline radiolucency between the roots of the maxillary central incisors, often heart-shaped", "a radiolucency at the apex of a non-vital lateral incisor", "a multilocular radiolucency at the angle of the mandible", "a radiopaque mass attached to the root of a molar"], "a",
            "The nasopalatine duct cyst is the commonest non-odontogenic cyst; it lies in the incisive canal in the anterior midline of the maxilla and the central incisors remain vital."),
    new_mcq(4, T, "A primary molar that stays below the occlusal plane while the neighbouring teeth continue to erupt ('submerged' or infra-occluded molar) is most often", ["ankylosed", "abscessed", "affected by dentinogenesis imperfecta", "affected by fluorosis"], "a",
            "Ankylosis (fusion of root to bone) stops eruption while the alveolar process grows around the neighbouring teeth, so the molar appears submerged; percussion gives a dull, solid note."),
    saq(1, T, "What are the signs and symptoms of anaphylaxis?",
        [("Sudden onset within minutes of exposure (drug e.g. penicillin, latex, local anaesthetic rarely, food, sting); feeling of doom, anxiety", 1),
         ("Skin/ mucosa: flushing, itching, urticaria (hives), angio-oedema of lips, tongue, eyelids, throat", 1),
         ("Airway/ breathing: hoarseness, stridor, throat tightness, wheeze, bronchospasm, dyspnoea, cyanosis", 1),
         ("Circulation: hypotension, tachycardia (weak pulse), pallor, dizziness, collapse, loss of consciousness, cardiac arrest", 1),
         ("GI: nausea, vomiting, abdominal cramps, diarrhoea; (management note - adrenaline 0.5 mg IM 1:1000 adult)", 1)],
        """Anaphylaxis is a severe, life-threatening, generalised allergic (IgE-mediated) or non-allergic hypersensitivity reaction that begins suddenly - usually within minutes - after exposure to a trigger such as penicillin, NSAIDs, latex, chlorhexidine, foods or insect stings.
Symptoms (what the patient feels): a sense of impending doom, anxiety, itching, warmth, tingling of the lips or tongue, tightness in the throat or chest, difficulty breathing or swallowing, dizziness or faintness, nausea and abdominal cramps.
Signs (what the dentist sees):
1. Skin and mucosa (in most cases): flushing, urticaria (wheals), angio-oedema of the lips, tongue, eyelids and face.
2. Airway: hoarse voice, stridor, swelling of the tongue and throat.
3. Breathing: wheeze, bronchospasm, rapid laboured breathing, cyanosis, falling oxygen saturation.
4. Circulation: hypotension, rapid weak pulse, pallor, clammy skin, collapse, loss of consciousness, cardiac arrest.
5. Gastrointestinal: vomiting, diarrhoea.
Anaphylaxis is recognised by sudden airway, breathing or circulation problems, usually with skin changes; the dentist stops the procedure, calls for help, lays the patient flat (or sitting if breathing is difficult), gives adrenaline 0.5 mg (0.5 ml of 1:1000) intramuscularly into the outer thigh (repeat after 5 minutes if needed) and oxygen, and starts CPR if required."""),
    saq(2, T, "What is the role of a lactating mother's oral hygiene in the development of early childhood caries?",
        [("ECC: caries in a child under 6 years (any decayed, missing or filled primary tooth surface); infectious, transmissible, diet-dependent", 1),
         ("Vertical transmission: mother is the main source of mutans streptococci; high maternal levels (poor oral hygiene, untreated caries) -> earlier and heavier colonisation of the infant (window of infectivity about 19-31 months)", 1.5),
         ("Routes: saliva sharing - tasting food, sharing spoons, cleaning the pacifier in her mouth, kissing on the mouth", 1),
         ("Mother's habits model the child's: night-time bottle/ on-demand breastfeeding with sugar, no cleaning of infant's gums/ teeth; prevention - mother's oral hygiene, fluoride toothpaste, treatment of her caries, xylitol/ chlorhexidine, no saliva sharing, cleaning baby's teeth from first eruption", 1.5)],
        """Early childhood caries (ECC) is caries of one or more primary tooth surfaces in a child under six years of age. It is a bacterial, diet-related disease, and the mother's oral health plays a central role:
1. Transmission of cariogenic bacteria: infants are born without mutans streptococci; they acquire them mainly from their mothers (vertical transmission) through saliva, mostly during the 'window of infectivity' (about 19-31 months, and earlier as teeth erupt). A mother with poor oral hygiene, active untreated caries and high salivary levels of mutans streptococci passes on more bacteria and earlier, so her child develops caries earlier and more severely.
2. Saliva-sharing habits: tasting the baby's food, sharing spoons and cups, cleaning a dropped pacifier in her own mouth, pre-chewing food and kissing on the mouth carry bacteria to the child.
3. Behaviour and knowledge: a mother who neglects her own oral hygiene is less likely to clean her baby's gums and teeth, and more likely to allow prolonged night-time or on-demand bottle or breast feeding and sugary snacks, which together with the bacteria produce ECC.
Prevention: during pregnancy and lactation the mother should brush twice daily with fluoride toothpaste, floss, limit sugar, have her own caries treated, and may use xylitol gum or chlorhexidine to lower her bacterial levels; avoid sharing saliva with the child; wipe the baby's gums after feeds and brush the child's teeth with a smear of fluoride toothpaste from the first tooth; avoid putting the child to sleep with a bottle; take the child for a dental visit by the first birthday."""),
    saq(3, T, "Briefly explain the link between oral diseases and systemic diseases, giving examples.",
        [("Two-way link through shared risk factors (sugar, tobacco, alcohol, poor diet) and inflammation/ bacteraemia", 1),
         ("Oral -> systemic: periodontitis linked with poorer diabetes control, cardiovascular disease (atherosclerosis), adverse pregnancy outcomes (preterm low birth weight), aspiration pneumonia in elderly; bacteraemia -> infective endocarditis; odontogenic infections spread (Ludwig's angina)", 2),
         ("Systemic -> oral: diabetes (periodontitis, candidiasis, dry mouth), HIV (candidiasis, hairy leukoplakia, Kaposi sarcoma, NUG), leukaemia (gingival enlargement, bleeding), drugs (gingival overgrowth, xerostomia), Sjogren's, deficiencies (scurvy), GERD (erosion), osteoporosis drugs (MRONJ)", 2)],
        """Oral and systemic health are closely linked in both directions, through shared risk factors (sugar, tobacco, alcohol, poor diet, stress) and through chronic inflammation and the entry of oral bacteria into the blood.
Oral disease affecting general health:
1. Periodontitis and diabetes - a two-way relationship: periodontal inflammation raises insulin resistance and HbA1c; treating periodontitis improves glycaemic control slightly, and poorly controlled diabetes worsens periodontitis.
2. Periodontitis and cardiovascular disease - associated with atherosclerosis, heart attack and stroke (inflammatory mediators, bacteria found in plaques).
3. Pregnancy - periodontitis is associated with preterm birth and low birth weight.
4. Respiratory - aspiration of dental plaque bacteria causes aspiration pneumonia in elderly and hospitalised patients.
5. Bacteraemia after dental procedures can cause infective endocarditis in patients with heart valve disease; dental infections can spread to fascial spaces (Ludwig's angina), sinuses or the brain.
Systemic disease showing in the mouth: diabetes (periodontitis, candidiasis, dry mouth, delayed healing); HIV (oral candidiasis, hairy leukoplakia, Kaposi sarcoma, necrotising gingivitis); leukaemia (gingival swelling and bleeding); anaemia (glossitis, angular cheilitis); vitamin C deficiency (bleeding gums); Sjogren's syndrome and many drugs (dry mouth and caries); phenytoin, nifedipine and ciclosporin (gingival overgrowth); bisphosphonates (osteonecrosis of the jaw); gastro-oesophageal reflux and bulimia (dental erosion). The mouth is therefore a 'mirror' of general health, and dentists and doctors should work together."""),
]
X = """CASE 1: Dry mouth in a 50-year-old woman
A 50-year-old woman presents to you complaining of dry mouth. Extra-orally she appears well, with no detectable cervical lymphadenopathy. There is no facial asymmetry or enlargement of the parotid glands, and the submandibular glands appear normal on bimanual palpation.
Intra-orally, her alveolar mucosa appears glazed or translucent or thin (atrophic), suggesting long-standing xerostomia. There are carious lesions at the cervical margins of the lower anterior teeth and her tongue is lobulated and fissured."""
C = """CASE 2: Pain on biting in a 33-year-old man
A 33-year-old man presents with a complaint of pain on biting which is unpredictable, extremely painful and sharp but poorly localised. It originates in the lower right quadrant and lasts a very short time, only as long as the teeth are in contact, and is so painful that he has become accustomed to eating on the left. The pain only arises on biting hard foods or deliberately clenching his teeth. Apart from these sharp electric-like pains he has no other symptoms."""
Q += case(GROUP_TAG, 1, T, X, items=[
    ("What are the common and important causes of xerostomia and how are they subdivided?", 6,
     [("Subdivided into true xerostomia (reduced salivary flow - salivary gland hypofunction) and false/ subjective xerostomia (feeling of dryness with normal flow)", 1.5),
      ("Iatrogenic (commonest): drugs - antidepressants, antihistamines, antihypertensives (diuretics, beta-blockers), antipsychotics, anticholinergics, opioids, polypharmacy; radiotherapy to head and neck; chemotherapy; graft-versus-host disease", 2),
      ("Salivary gland disease: Sjogren's syndrome, sarcoidosis, HIV/ HCV, amyloidosis, IgG4 disease, salivary aplasia; systemic: dehydration, uncontrolled diabetes, renal failure, mouth breathing, anxiety/ depression (false), age-related", 2.5)],
     """Xerostomia is the symptom of a dry mouth. It is subdivided into:
1. True xerostomia - reduced salivary secretion (salivary gland hypofunction), and
2. False (subjective) xerostomia - the patient feels dry, but the salivary flow is normal (anxiety, depression, mouth breathing, burning mouth).
Causes of true xerostomia, grouped:
- Iatrogenic (the most common): drugs with anticholinergic or sympathomimetic action - tricyclic antidepressants and SSRIs, antihistamines, antipsychotics, antihypertensives and diuretics, opioids, anticholinergics, many drugs together (polypharmacy); radiotherapy to the head and neck; radioactive iodine; chemotherapy; graft-versus-host disease.
- Salivary gland disease: Sjogren's syndrome; sarcoidosis; infections (HIV, hepatitis C, mumps); amyloidosis; IgG4-related disease; salivary gland aplasia.
- Systemic and other: dehydration (fever, diarrhoea, poor intake), uncontrolled diabetes mellitus and diabetes insipidus, renal failure, endocrine disorders, ageing (reduced reserve), mouth breathing."""),
    ("On the basis of the history and examination, which cause is the most likely? Why?", 5,
     [("Most likely Sjogren's syndrome (primary): middle-aged woman (peak 40-60, F:M about 9:1), long-standing true xerostomia", 2),
      ("Signs of true hyposalivation - glazed atrophic mucosa, cervical caries of lower incisors (normally protected by saliva), lobulated/ fissured tongue; no gland swelling, no lymphadenopathy, otherwise well", 2),
      ("Drug-induced xerostomia must be excluded by the drug history; other causes (radiotherapy, diabetes) by history", 1)],
     """The most likely cause is Sjogren's syndrome (probably primary). Reasons: she is a middle-aged woman (Sjogren's mostly affects women aged 40-60, about nine women to one man); the dryness is long-standing and true - the mucosa is glazed and atrophic, the tongue is lobulated and fissured (depapillated), and she has cervical caries of the lower anterior teeth, which are normally the best protected by saliva from the submandibular/ sublingual glands; she looks well, with no gland swelling or lymph nodes, which fits early or established Sjogren's without lymphoma. Drug-induced dry mouth (the commonest cause overall) must be excluded by a careful drug history, as must head and neck radiotherapy and diabetes."""),
    ("What is Sjogren's syndrome and how may the condition be subclassified?", 6,
     [("Chronic autoimmune exocrinopathy: lymphocytic (CD4 T-cell, B-cell) infiltration and destruction of salivary and lacrimal glands -> dry mouth and dry eyes (sicca); systemic features (arthralgia, fatigue, vasculitis, renal, lung, neuropathy); anti-Ro/SSA, anti-La/SSB, RF, ANA; raised lymphoma risk (MALT)", 3),
      ("Subclassified: primary Sjogren's (sicca alone, no other connective tissue disease) and secondary (associated Sjogren's) - with rheumatoid arthritis (commonest), SLE, systemic sclerosis, primary biliary cholangitis etc.; (older term: sicca syndrome = dry eyes and mouth without CTD)", 3)],
     """Sjogren's syndrome is a chronic, systemic autoimmune disease in which the exocrine glands - mainly the salivary and lacrimal glands - are infiltrated by lymphocytes (focal lymphocytic sialadenitis) and progressively destroyed, giving dry mouth (xerostomia) and dry eyes (keratoconjunctivitis sicca). It can also cause fatigue, arthralgia, Raynaud's phenomenon, skin vasculitis, lung, kidney and nerve involvement, and carries a greatly increased risk of B-cell (MALT) lymphoma. Autoantibodies are common - anti-Ro (SSA), anti-La (SSB), rheumatoid factor and antinuclear antibodies.
Subclassification:
1. Primary Sjogren's syndrome - dry mouth and dry eyes without another connective tissue disease.
2. Secondary (associated) Sjogren's syndrome - the sicca features occur with another autoimmune connective tissue disease, most often rheumatoid arthritis, or SLE, systemic sclerosis, polymyositis or primary biliary cholangitis.
(Older texts used 'sicca syndrome' for dry eyes and dry mouth alone and 'Sjogren's syndrome' when a connective tissue disease was present; the 2016 ACR/EULAR criteria are used for classification.)"""),
    ("What simple test differentiates false and true xerostomia?", 5,
     [("Measurement of whole salivary flow rate (sialometry): unstimulated whole saliva collected by spitting/ draining into a graduated tube for 5-15 min (and stimulated - chewing paraffin wax)", 2.5),
      ("Normal flow = false (subjective) xerostomia; reduced flow = true; chairside aids: mirror sticks to mucosa (Challacombe scale), no pooling of saliva in floor of mouth, Schirmer test for eyes", 2.5)],
     """The simple test is to measure the salivary flow rate (sialometry). The patient sits quietly, does not eat, drink or smoke for an hour before, swallows once and then lets saliva drain or spits into a graduated tube or pre-weighed cup for 5-15 minutes (unstimulated whole saliva); stimulated flow can be measured by chewing paraffin wax for 5 minutes. If the flow is normal the dryness is false (subjective) xerostomia; if it is reduced, the patient has true xerostomia (salivary hypofunction). Simple chairside signs support it: a dental mirror sticks to the buccal mucosa or tongue, there is no pool of saliva in the floor of the mouth, and the saliva is frothy or ropey (Challacombe clinical oral dryness score)."""),
    ("What salivary flow rate would you consider to indicate xerostomia?", 4,
     [("Unstimulated whole saliva 0.1 ml/min or less (normal about 0.3-0.4 ml/min) = hyposalivation; (Sjogren's criteria: 0.1 ml/min or less - 1.5 ml in 15 min)", 2.5),
      ("Stimulated whole saliva less than about 0.5-0.7 ml/min (normal about 1-2 ml/min)", 1.5)],
     """Normal unstimulated whole salivary flow is about 0.3-0.4 ml per minute and stimulated flow about 1-2 ml per minute. Salivary hypofunction (true xerostomia) is indicated by an unstimulated whole salivary flow of 0.1 ml per minute or less (1.5 ml or less in 15 minutes - the cut-off used in the Sjogren's classification criteria), or a stimulated whole flow below about 0.5-0.7 ml per minute."""),
    ("What further investigations are required and why is each performed?", 8,
     [("Blood: autoantibodies anti-Ro/SSA, anti-La/SSB, ANA, RF (autoimmunity, classification); ESR/ CRP, immunoglobulins (hypergammaglobulinaemia), FBC; blood glucose/ HbA1c (diabetes), thyroid, renal function; serum protein electrophoresis/ cryoglobulins (lymphoma risk)", 3),
      ("Labial (minor) salivary gland biopsy - focal lymphocytic sialadenitis, focus score 1 or more (key classification criterion)", 2),
      ("Eye: Schirmer test (5 mm or less in 5 min), ocular staining score - dry eyes; refer ophthalmologist", 1.5),
      ("Imaging of glands: ultrasound (or sialography, scintigraphy, MRI) - parenchymal changes, exclude masses/ lymphoma; rheumatology referral", 1.5)],
     """Further investigations:
1. Blood tests: anti-Ro (SSA) and anti-La (SSB) antibodies, antinuclear antibodies and rheumatoid factor - to show autoimmunity (anti-Ro is part of the classification criteria); ESR/ CRP and serum immunoglobulins (raised IgG in Sjogren's); full blood count (anaemia, low white cells); blood glucose/ HbA1c, thyroid and renal function - to exclude other causes of dryness; complement levels, cryoglobulins and serum protein electrophoresis - markers of lymphoma risk.
2. Labial salivary gland biopsy (minor glands of the lower lip) - shows focal lymphocytic sialadenitis with a focus score of 1 or more per 4 mm2, which confirms the diagnosis.
3. Eye tests (with an ophthalmologist): Schirmer test (5 mm or less wetting in 5 minutes) and ocular surface staining - to confirm dry eyes.
4. Salivary gland imaging: ultrasound (or sialography, scintigraphy or MRI) - shows the typical parenchymal changes, assesses gland function and excludes masses or lymphoma.
5. Referral to a rheumatologist to assess systemic involvement."""),
    ("What is your final diagnosis?", 4,
     [("Primary Sjogren's syndrome (if tests positive - anti-Ro, focus score 1 or more, low flow, positive Schirmer; no other connective tissue disease) with xerostomia-related cervical caries and atrophic mucosa", 3),
      ("Secondary Sjogren's if RA/ SLE found; exclude drug-induced dryness", 1)],
     """If the investigations show low salivary flow, positive anti-Ro/SSA antibodies, a positive labial gland biopsy (focus score 1 or more) and dry eyes, and no other connective tissue disease is found, the final diagnosis is primary Sjogren's syndrome, complicated by xerostomia-related (cervical) caries and atrophic, fissured oral mucosa. If rheumatoid arthritis or SLE is present it is secondary Sjogren's syndrome."""),
    ("How could you contribute to the management of this patient?", 8,
     [("Explain the condition; refer/ work with rheumatologist and ophthalmologist; review drugs with her doctor", 1),
      ("Symptomatic relief: frequent sips of water, saliva substitutes (carboxymethylcellulose, gels), sugar-free gum/ xylitol lozenges to stimulate flow; humidifier; avoid alcohol mouthwashes, caffeine, smoking; lip balm", 2),
      ("Sialogogues if glands still function: pilocarpine 5 mg three to four times a day or cevimeline (contraindications - asthma, glaucoma, heart disease)", 1.5),
      ("Caries prevention: high-fluoride toothpaste (5000 ppm), fluoride varnish 3-monthly, CPP-ACP, chlorhexidine, low-sugar diet; restore cervical lesions with glass ionomer; frequent recalls", 2),
      ("Treat candidiasis (antifungals), denture care; watch for lymphoma (gland swelling); dental care before any systemic treatment", 1.5)],
     """The dentist contributes as part of a team (rheumatologist, ophthalmologist, general practitioner):
1. Explanation and referral: explain the condition; refer to a rheumatologist for diagnosis and systemic care; ask the doctor to review any drugs that dry the mouth.
2. Relief of dryness: frequent sips of water, saliva substitutes (carboxymethylcellulose or mucin sprays, gels at night), sugar-free chewing gum or xylitol lozenges to stimulate flow; avoid alcohol, caffeine, smoking, spicy and dry foods and alcohol-containing mouthwashes; lip balm; room humidifier.
3. Sialogogues if the glands still function: pilocarpine 5 mg three or four times a day (or cevimeline), checking for asthma, glaucoma and heart disease.
4. Caries prevention and treatment: high-fluoride toothpaste (5000 ppm) twice daily, professional fluoride varnish every 3 months, CPP-ACP cream, chlorhexidine; diet advice to cut sugar frequency; restore the cervical lesions with glass ionomer or resin-modified glass ionomer (fluoride release); 3-monthly recall.
5. Soft tissues: treat oral candidiasis (nystatin, miconazole or fluconazole), angular cheilitis; care of dentures.
6. Follow-up: examine the major salivary glands at each visit and refer early if a swelling appears (lymphoma)."""),
    ("What is the significance of the development of salivary gland swelling?", 4,
     [("Sjogren's patients have about 15-20 times (some studies more) higher risk of non-Hodgkin B-cell lymphoma, usually MALT lymphoma of the parotid", 2),
      ("Persistent, firm or unilateral swelling (with lymph nodes, purpura, low C4, cryoglobulins) needs urgent investigation - ultrasound, biopsy; recurrent bilateral swelling may also be sialadenitis (infection)", 2)],
     """In Sjogren's syndrome the development of salivary (especially parotid) gland swelling is important because these patients have a much higher risk (about 15-20 times or more) of developing non-Hodgkin B-cell lymphoma, most often a MALT (marginal zone) lymphoma of the parotid gland. A persistent, firm or one-sided swelling, especially with lymphadenopathy, purpura, low complement C4 or cryoglobulins, must be investigated urgently (ultrasound, biopsy, haematology referral). Swelling may also come from recurrent bacterial sialadenitis because of the low flow, which settles with treatment."""),
], issues=["Classification criteria and flow cut-offs follow the 2016 ACR/EULAR criteria: the dental expert should check them."])
Q += case(GROUP_TAG, 2, T, C, items=[
    ("Based on what you know from the history, what are the likely causes? Explain why.", 6,
     [("Cracked tooth syndrome (incomplete fracture of a vital posterior tooth) most likely: sharp, short, unpredictable pain on biting hard food/ clenching, poorly localised, relieved when pressure released (rebound pain), no other symptoms", 3),
      ("Other possible causes: fractured cusp/ restoration, reversible pulpitis/ dentine hypersensitivity of a lower right tooth, high or leaking restoration, early periodontal/ periapical problem - less likely as pain is only on biting and very brief", 3)],
     """The most likely cause is cracked tooth syndrome - an incomplete fracture through enamel and dentine of a vital posterior tooth, often extending into the pulp-dentine complex. The history is typical: sharp, unpredictable, electric-like pain on biting hard foods or clenching, lasting only as long as the teeth are in contact (or felt on release of biting pressure), poorly localised (the pulp has no proprioception) and so severe that he chews on the other side, with no other symptoms such as spontaneous or lingering pain. When the cusp is loaded, the crack opens and fluid in the dentinal tubules moves, stimulating the pulp. Other possible causes are a fractured cusp or restoration, a high or leaking filling, reversible pulpitis or dentine hypersensitivity, but these are less likely because the pain occurs only on biting and is very short."""),
    ("What additional questions would you ask and why?", 5,
     [("Pain on release of biting (rebound - typical of cracks); with cold/ sweet (pulpal involvement); spontaneous, night or lingering pain (irreversible pulpitis/ necrosis)", 2),
      ("History of recent dental treatment/ large fillings, trauma, biting on hard objects (bones, stones, ice), clenching/ bruxism, chewing betel nut/ doma", 2),
      ("Duration, frequency, any swelling, medical history", 1)],
     """Additional questions:
1. Does it hurt when you release the bite (rebound pain)? - typical of a cracked cusp.
2. Is the tooth sensitive to cold or sweet, and does the pain linger, come on by itself or wake you at night? - to judge whether the pulp is still healthy (reversible) or irreversibly inflamed or necrotic.
3. Have you had recent fillings or other dental treatment on that side? - large restorations weaken cusps; a new high filling can cause similar pain.
4. Do you clench or grind your teeth, chew hard things (bones, ice, nuts, betel nut/ doma, pens) or have you had a blow to the face? - causes of cracks.
5. How long has it been going on, and any swelling, gum boil or bad taste? - signs of advanced involvement.
6. Medical history - for safe treatment planning."""),
    ("What extra-oral and intra-oral features will you look for? What features of restorations would you note particularly?", 6,
     [("Extra-oral: hypertrophied masseters (bruxism), facial swelling, lymph nodes, TMJ", 1),
      ("Intra-oral: wear facets/ attrition (bruxism), visible crack lines (with transillumination/ magnification), cusp fracture lines, steep cusps, plunger cusps, gingival swelling/ sinus, deep isolated periodontal pocket (crack along root), occlusion and interferences", 2.5),
      ("Restorations: large MOD amalgams/ deep restorations (weakened cusps), cracks around margins, high/ overcontoured filling (occlusal contact marks), fractured or leaking restorations, recent restorations", 2.5)],
     """Extra-oral: enlarged (hypertrophied) masseter muscles suggesting clenching or bruxism, facial asymmetry or swelling, cervical lymph nodes and the temporomandibular joints.
Intra-oral: tooth wear facets (attrition) suggesting parafunction; crack lines on the lower right molars and premolars (seen better with magnification, transillumination, drying or staining); steep cusps and plunging opposing cusps; any fractured cusp; gingival swelling, a sinus or an isolated deep narrow periodontal pocket (a crack extending down the root); caries; mobility; the occlusion and any interferences on lateral movements.
Restorations: the size and type of restorations on the right side - large mesio-occluso-distal (MOD) amalgams or deep restorations that undermine cusps, cracks running from restoration margins, high or recently placed restorations (shiny contact areas, articulating paper marks), fractured, leaking or loose restorations and the condition of their margins."""),
    ("What is your differential diagnosis and why?", 6,
     [("Cracked tooth syndrome (first choice - history)", 1.5),
      ("Reversible pulpitis/ dentine hypersensitivity (exposed dentine, caries, leaking filling - but pain with cold/ sweet)", 1),
      ("Fractured restoration or cusp; high restoration/ occlusal trauma (tender to percussion, mobility)", 1.5),
      ("Apical periodontitis/ periodontal abscess (tender to percussion, lingering ache, swelling); vertical root fracture (endodontically treated tooth, deep pocket); trigeminal neuralgia/ referred pain (trigger zones, no dental cause)", 2)],
     """Differential diagnosis:
1. Cracked tooth syndrome - the most likely because of the short, sharp, poorly localised pain on biting hard foods and the absence of other symptoms.
2. Reversible pulpitis or dentine hypersensitivity from caries, exposed dentine or a leaking restoration - pain is usually with cold or sweet stimuli as well.
3. A fractured restoration or cusp, or a high restoration causing occlusal trauma - the tooth may be tender to percussion and the problem visible.
4. Apical periodontitis or a periodontal abscess - pain is usually a dull, lingering, well-localised ache with tenderness to percussion and sometimes swelling.
5. Vertical root fracture - mostly in root-filled teeth, with a narrow deep pocket and a 'halo' radiolucency.
6. Trigeminal neuralgia - electric-shock pain from light touch of trigger zones, not only on biting, with no dental cause (considered if no tooth is found)."""),
    ("Which tooth would you suspect and why?", 4,
     [("Lower right first (or second) molar - most commonly cracked teeth (then upper premolars/ molars)", 2),
      ("Reasons: highest chewing forces, plunger effect of opposing upper palatal (mesiopalatal) cusp in the central fossa, large restorations; side he avoids = lower right", 2)],
     """I would suspect a lower right molar, most likely the mandibular first molar (or second molar). Mandibular molars are the teeth most often cracked because they take the greatest chewing forces and the prominent mesiopalatal cusp of the upper molar acts like a wedge (plunger cusp) in their central fossa; they also often carry large restorations that weaken the cusps. The pain is in the lower right quadrant, the side he now avoids when chewing."""),
    ("What tests and further examinations would you perform to identify the causative tooth?", 6,
     [("Bite test with a Tooth Slooth/ FracFinder or cotton roll/ rubber wheel on each cusp - pain on biting or release localises the cracked cusp", 2),
      ("Transillumination (fibre-optic light stops at the crack), magnification/ microscope, staining (methylene blue), drying", 1.5),
      ("Pulp sensibility tests (cold, EPT), percussion, periodontal probing around each tooth (isolated deep pocket), check restorations; removal of restoration to inspect", 1.5),
      ("Radiographs (periapical, bitewing) - usually do not show cracks but exclude caries, periapical lesions, root fracture; CBCT in some cases", 1)],
     """Tests to find the cracked tooth:
1. Bite test: the patient bites on a Tooth Slooth or FracFinder (or a cotton roll or rubber polishing wheel) placed on each cusp of each suspect tooth in turn; sharp pain on biting or on release identifies the tooth and the cracked cusp.
2. Transillumination with a fibre-optic light: light passes through sound tooth but stops at a crack, so one side looks dark.
3. Magnification (loupes or microscope), drying the tooth and staining with methylene blue or iodine to show the crack line.
4. Pulp sensibility tests (cold, electric pulp test) and percussion to assess the pulp and periapical tissues.
5. Periodontal probing around each tooth - an isolated narrow deep pocket suggests a crack extending down the root.
6. Radiographs (periapical and bitewing) - cracks are rarely visible, but they exclude caries, periapical disease and root fractures; CBCT may help in some cases.
7. Removing an existing restoration to inspect the floor and walls of the cavity for the crack."""),
    ("What are the treatment options for restoring cracked teeth? What are the advantages and disadvantages of each treatment option?", 8,
     [("Immediate: relieve occlusion, orthodontic band/ temporary crown to splint and confirm diagnosis (advantage - simple, diagnostic; disadvantage - temporary)", 1.5),
      ("Bonded restorations (composite, adhesive) - conservative, tooth-coloured, bonds cusps; but may not hold cusps against wedging long-term, technique-sensitive", 2),
      ("Cuspal coverage: onlay (gold, ceramic, composite) - protects cusps, conservative than crown; cost, laboratory stages", 2),
      ("Full coverage crown (metal, metal-ceramic, all-ceramic) - best splinting of cracked cusps, long-term; but removes much tooth, risk of pulp damage, cost; root canal treatment if irreversible pulpitis/ necrosis; extraction if crack extends into root/ split tooth", 2.5)],
     """Treatment options:
1. Initial stabilisation - adjust the occlusion and place an orthodontic band or a provisional (temporary) crown. Advantages: quick and cheap, splints the cusps and confirms the diagnosis (pain stops); disadvantages: only temporary, and a band can irritate the gingiva.
2. Direct bonded restorations (composite resin with adhesive, or bonded amalgam) - Advantages: conservative, tooth-coloured, done in one visit and cheaper; the bonding holds the segments together. Disadvantages: may not protect against cusp flexing long-term, polymerisation shrinkage may open the crack, technique-sensitive.
3. Indirect cuspal-coverage onlays (gold, ceramic or composite) - Advantages: cover and protect the cusps and keep more tooth than a crown; gold is strong and kind to opposing teeth. Disadvantages: two visits, laboratory cost, ceramic may fracture.
4. Full-coverage crowns (full gold, metal-ceramic or all-ceramic) - Advantages: best long-term splinting of the cracked tooth against further spread. Disadvantages: removes the most tooth, risk of pulp damage (about 10-20% of cracked teeth later need root canal treatment), expensive.
5. Root canal treatment followed by a crown, when the pulp is irreversibly inflamed or necrotic. Advantages: removes pain while keeping the tooth; disadvantages: cost and a poorer prognosis if the crack extends.
6. Extraction (and replacement by implant or bridge) when the crack runs deep into the root or the tooth has split - hopeless prognosis."""),
    ("If the cracked portion had already broken off at presentation and the pulp is not involved, what restoration options would have been open to you?", 5,
     [("Assess remaining tooth, margin position (supra-/ subgingival), pulp vitality; smooth sharp edges, temporise", 1),
      ("Small fracture: direct composite/ bonded amalgam restoration; GIC if subgingival margin", 1.5),
      ("Large cusp loss: pin- or slot-retained amalgam/ composite with cusp coverage, or indirect onlay/ overlay (gold, ceramic, composite)", 1.5),
      ("Full crown if much tooth lost; crown lengthening if margin subgingival", 1)],
     """When the cracked cusp has already broken off and the pulp is vital and not exposed, the symptoms often stop (the 'crack' is gone). After checking vitality and the level of the fracture margin, options are: (1) a direct restoration - bonded composite resin or bonded/ pin-retained amalgam replacing the lost cusp, or glass ionomer where the margin is below the gum; (2) an indirect cuspal-coverage onlay or overlay in gold, ceramic or composite, which protects the remaining cusps; (3) a full-coverage crown when much tooth structure is lost or other cusps are weakened; crown lengthening surgery may be needed first if the fracture goes below the gingiva. Sharp edges are smoothed and a temporary restoration placed at the first visit."""),
    ("Suppose you had not been able to identify the causative tooth using the tests for identifying the causative tooth (bite test, transillumination, sensibility tests, probing, radiographs), what would you try next?", 4,
     [("Review again later/ repeat tests; selective removal of suspect restorations to inspect for cracks; orthodontic band or temporary crown on the suspected tooth as a diagnostic trial", 2),
      ("Selective local anaesthesia (anaesthetise teeth/ quadrants to localise); CBCT; consider non-dental pain (trigeminal neuralgia, TMD, referred pain) and refer to an oral medicine specialist/ neurologist", 2)],
     """If the tooth still cannot be found: (1) repeat the bite and other tests on another day, as cracks are intermittent; (2) remove the existing restoration of the most likely tooth and inspect the cavity under magnification and staining; (3) place an orthodontic band or a provisional crown on the suspected tooth as a diagnostic trial - if the pain stops, the tooth is confirmed; (4) use selective local anaesthesia (anaesthetise one tooth or area at a time) to localise the pain; (5) consider cone-beam CT; (6) if no dental cause is found, reconsider non-dental causes such as trigeminal neuralgia, temporomandibular disorder or referred pain, and refer the patient to an oral medicine specialist or neurologist."""),
], issues=["Treatment options follow standard restorative texts: the dental expert should check them."])

PATTERN = STANDARD
