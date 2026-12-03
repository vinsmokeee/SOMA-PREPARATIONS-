"""ME Technical Paper III (Subject Specialisation Paper), MBBS / Medicine, BCSE 2015 - real paper (RCSC PDF; exam held
11 October 2015). Same layout and marks as the 2025 paper (the latest: 30 MCQ x 1, 4 short answers x 5, Case I or Case II
x 50), so it is ADDED to the pattern.
Re-layout: none needed. The four short answers have no printed parts (one 5-mark question each). Case 1 (acute
pancreatitis) has 10 questions totalling 50; Case 2 (iron deficiency anaemia) has 9 questions totalling 50; wording kept.
Repeats: none. Similar topic kept (not the same question): Case 1 as a whole (the live short answer "Describe
etiopathology, clinical features and management of acute pancreatitis" is one 5-mark question; this case asks anatomy,
functions, mechanism, causes, pain, signs, laboratory findings, treatment, prognosis and complications as ten separate
questions); MCQ 27 (normal pH of blood; the live 2016 MCQ asks which substance has a pH closest to 7); MCQ 26 (the
characteristic lesion of scabies; the live MCQ asks what kind of disease scabies is); Case 2 Q6 (signs and symptoms of
IDA; the live MCQ asks which laboratory features are seen in IDA).
Replaced by new MCQs (marked new): 10 (hypertensive man with sudden headache, vomiting and neck stiffness and a
"lateralized convex lesion" on MRI: the history points to subarachnoid haemorrhage but a convex lateral lesion in a
hypertensive suggests a haemorrhage of another kind - the key cannot be fixed) -> N1; 11 (anti-TB combination to avoid in
alcoholic liver damage: isoniazid + rifampicin and rifampicin + pyrazinamide are both hepatotoxic combinations, and
thiacetazone is also hepatotoxic, so more than one option is defensible) -> N2; 16 (exo-erythrocytic phase "absent":
there is no species without a liver stage; if the question means relapsing hypnozoites, both P. falciparum and
P. malariae lack them, so two options are right; the live MCQ "Which species of plasmodium have a dormant phase in the
liver?" already covers hypnozoites) -> N3 (blackwater fever).
Kept with a note: MCQ 6 - folic acid deficiency is the standard answer (classical neurological deficits are typical of
thiamine, niacin and B12 deficiency); folate deficiency is linked to mood and cognitive changes and neural tube defects
in the fetus, which the explanation mentions. MCQ 25 - tetralogy of Fallot is not part of the congenital rubella
pattern (PDA, pulmonary artery stenosis, cataract, deafness).
Fixes: MCQ 5 "Gardenerella" -> Gardnerella; MCQ 9 option labels "A. " to "D. " removed; MCQ 12 "Refampicin",
"Chloropheniramine"; MCQ 13 grammar; MCQ 19 "Casual risk" -> "Causal risk", "Odd ratio" -> "Odds ratio"; MCQ 22
"Crpytococcal"; MCQ 24 grammar. Case 2 text: the printed paper calls the patient "Dolores" in one sentence (left over from
a source case) - written as Nim Dem.
FLAGGED for a clinician: Case 2 Table 1 figures are not internally consistent - with RBC 3.5 million/mm3 and Hct 30% the
calculated MCV is about 86 fL (normal), although the table says low; Hb 7.1 g/dL with Hct 30% gives MCHC about 24 g/dL
(low). The model answer for Q8 shows the calculations and notes this. Short answer 2 model answer gives the Sepsis-3
(2016) definition first and the 2015-era SIRS-based definition second (the paper was set in 2015); prevalence figures in
Case 2 Q4 are WHO global estimates (WHO, Anaemia fact sheet, https://www.who.int/news-room/fact-sheets/detail/anaemia).
Treatment of acute pancreatitis follows current guidance (moderate goal-directed fluids with Ringer's lactate, early
oral feeding, no prophylactic antibiotics - American College of Gastroenterology guideline 2024, Tenner et al.,
https://journals.lww.com/ajg/fulltext/2024/03000/american_college_of_gastroenterology_guidelines_.14.aspx).
Figures: none.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, MBBS / Medicine): BCSE 2015, batch 1"
GROUP_TAG = "mbbs2015"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "mbbs-medicine"
ADDS_TO_PAPER = True  # 2025 is the latest MBBS paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2015 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "MBBS / Medicine"

MCQ = r"""[
{
"n": 1,
"stem": "All of the following muscles have dual nerve supply EXCEPT:",
"opts": [
"Brachialis",
"Pectineus",
"Flexor digitorum superficialis",
"Flexor digitorum profundus"
]
},
{
"n": 2,
"stem": "SAFE Strategy is an innovative public health strategy to treat and prevent trachoma. Which of the following is not included in the SAFE strategy ?",
"opts": [
"Surgery",
"Vitamin A supplementation",
"Facial cleaning",
"Environmental hygiene"
]
},
{
"n": 3,
"stem": "C wave in Jugular Venous Pressure is due to:",
"opts": [
"atrial contraction",
"right atrial filling",
"rapid ventricular filling",
"tricuspid valve bulging into right atrium"
]
},
{
"n": 4,
"stem": "All of the following are complications of supracondylar fracture of humerus in children EXCEPT:",
"opts": [
"Compartment syndrome.",
"Myositis ossificans.",
"Malunion.",
"Non Union."
]
},
{
"n": 5,
"stem": "A creamy and fishy odour vaginal discharge is seen in:",
"opts": [
"Chlamydia trachomatis",
"Gardenerella vaginalis",
"Trichomonas",
"Candida"
]
},
{
"n": 6,
"stem": "Which of the following deficiencies are not associated with neurological manifestations?",
"opts": [
"Thiamine",
"Niacin",
"Vitamin B 12",
"Folic acid"
]
},
{
"n": 7,
"stem": "Which one of the following is true about mechanism of action of Rifampicin?",
"opts": [
"It is bacteriostatic",
"It acts by inhibiting cell wall synthesis",
"It acts by restricting DNA-based RNA polymerase activity",
"It is not useful in conditions other than tuberculosis"
]
},
{
"n": 8,
"stem": "Karma Choden, who is 36 weeks pregnant, feels dizziness in supine position but feels better on lateral position and after getting up. Her symptoms is most likely due to:",
"opts": [
"Inferior Vena Cava Compression",
"Raised intra-abdominal pressure",
"Decreased blood flow to placenta",
"Compression of Sympathetic Chain"
]
},
{
"n": 9,
"stem": "All of the following can be seen in Massive Acute Blood loss EXCEPT",
"opts": [
"A. Increase in Reticulocyte count",
"B. Increase in Packed Cell Volume",
"C. Increase in Mean Corpuscular Volume",
"D. Increase in Neutrophils"
]
},
{
"n": 10,
"stem": "Dorji Thinley, aged 65 year, has been on anti-hypertensive medications for 5 years. He suddenly develops severe unilateral headache and vomiting and neck stiffness. On MRI, a lateralized convex lesion seen. The diagnosis is:",
"opts": [
"Intracerebral Hemorrhage",
"Subarachnoid Hemorrhage",
"Meningitis",
"Meningoencephalites"
]
},
{
"n": 11,
"stem": "Which of the following drug combinations should be avoided in a chronic alcoholic patient with liver damage?",
"opts": [
"INH and Refampicin",
"INH and Thiacetazone",
"Ethambutol and Streptomycin",
"Refampicin and Pyrazinamide"
]
},
{
"n": 12,
"stem": "The effect of oral contraceptives is decreased by all EXCEPT:",
"opts": [
"Phenytoin",
"Phenobarbitone",
"Refampicin",
"Chloropheniramine"
]
},
{
"n": 13,
"stem": "Which of the following vitamins resembles with hormones?",
"opts": [
"Vitamin K",
"Vitamin D",
"Vitamin A",
"Vitamin E"
]
},
{
"n": 14,
"stem": "Extra-dural haemorrhage is usually caused by the rupture of:",
"opts": [
"Middle meningeal artery",
"Middle cerebral artery",
"Anterior cerebral artery",
"Posterior cerebral artery"
]
},
{
"n": 15,
"stem": "In chronic lead poisoning, basophilic stippling is found in one of the following cells in a blood smear:",
"opts": [
"Basophils",
"Neutrophils",
"Red blood cells",
"Lymphocytes"
]
},
{
"n": 16,
"stem": "With regard to the life cycle of anopheles mosquitoes causing malaria, the exo-erythrocytic phase is absent in:",
"opts": [
"Plasmodium vivax infection",
"Plasmodium malariae infection",
"Plasmodium falciparum infection",
"Plasmodium ovale infection"
]
},
{
"n": 17,
"stem": "Mosquito transmits all of the following diseases, EXCEPT:",
"opts": [
"Leishmaniasis",
"Filariasis",
"Malaria",
"Yellow Fever"
]
},
{
"n": 18,
"stem": "Infant mortality rate is defined as:",
"opts": [
"Number of infant deaths per 1000 total births",
"Number of infant deaths per 1000 mid-year infant population",
"Number of infant deaths per 1000 live births",
"Number of infant deaths per 100,000 mid-year population"
]
},
{
"n": 19,
"stem": "The ratio between the incidence among exposed- and among non-exposed person is:",
"opts": [
"Attributable risk",
"Relative risk",
"Casual risk",
"Odd ratio"
]
},
{
"n": 20,
"stem": "All of the following eye signs are found in Thyrotoxicosis EXCEPT:",
"opts": [
"Lid lag",
"Loss of pupillary reflex",
"Proptosis",
"Weakness of convergence"
]
},
{
"n": 21,
"stem": "Ischaemic heart disease (coronary artery disease) may manifest clinically in all of the following ways EXCEPT:",
"opts": [
"Angina pectoris",
"Acute myocardial infarction",
"Congestive heart failure",
"Primary pulmonary hypertension"
]
},
{
"n": 22,
"stem": "The commonest neurological disorder in elderly people is:",
"opts": [
"Brain tumour",
"Cerebral abscess",
"Stroke",
"Crpytococcal meningitis"
]
},
{
"n": 23,
"stem": "Galactorrhoea, amenorrhoea and infertility in a young female may indicate increased secretion of one of the following:",
"opts": [
"Growth hormone",
"Somatomedin",
"Gonadotrophins",
"Prolactin"
]
},
{
"n": 24,
"stem": "Which of these is Not the features of classical Fallot's tetralogy:",
"opts": [
"Pulmonary infundibular stenosis",
"Pulmonary hypertension",
"Right ventricular hypertrophy",
"Ventricular septal defect"
]
},
{
"n": 25,
"stem": "Maternal rubella in the first trimester of pregnancy tends to cause all, EXCEPT:",
"opts": [
"Cataracts",
"Deafness",
"Patent ductus arteriosus",
"Fallot's tetralogy"
]
},
{
"n": 26,
"stem": "The characteristic lesion seen in scabies is:",
"opts": [
"Fissure",
"Papule",
"Burrow",
"Pustule"
]
},
{
"n": 27,
"stem": "The normal PH of the human blood is:",
"opts": [
"6.8",
"7.1",
"7.4",
"7.7"
]
},
{
"n": 28,
"stem": "Immunity developed in response to stimulus by an antigen and usually characterized by the presence of antibodies produced by the host is referred to as:",
"opts": [
"Natural immunity",
"Active immunity",
"Passive immunity",
"Immunologic tolerance"
]
},
{
"n": 29,
"stem": "The nasolacrimal duct extends from the lower part of the lacrimal sac to the:",
"opts": [
"Maxillary sinus",
"Superior meatus of the nose",
"Inferior meatus of the nose",
"Ethmoid sinus"
]
},
{
"n": 30,
"stem": "Rheumatoid arthritis is primarily the disease of the:",
"opts": [
"Intra-articular cartilage",
"Synovial membrane",
"Synovial fluid",
"Sub-chondral bone"
]
}
]
"""

FIX = {
    5: {"opts": ["Chlamydia trachomatis", "Gardnerella vaginalis", "Trichomonas", "Candida"]},
    9: {"opts": ["Increase in reticulocyte count", "Increase in packed cell volume", "Increase in mean corpuscular volume", "Increase in neutrophils"]},
    12: {"opts": ["Phenytoin", "Phenobarbitone", "Rifampicin", "Chlorpheniramine"]},
    13: {"stem": "Which of the following vitamins resembles a hormone?"},
    19: {"opts": ["Attributable risk", "Relative risk", "Causal risk", "Odds ratio"]},
    22: {"opts": ["Brain tumour", "Cerebral abscess", "Stroke", "Cryptococcal meningitis"]},
    24: {"stem": "Which of these is NOT a feature of classical Fallot's tetralogy?"},
}
KEY = {
    1: ("c", "Flexor digitorum superficialis is supplied by the median nerve only. Brachialis (musculocutaneous + radial), pectineus (femoral + obturator) and flexor digitorum profundus (anterior interosseous branch of median + ulnar) each have two nerves."),
    2: ("b", "SAFE = Surgery for trichiasis, Antibiotics (azithromycin/ tetracycline eye ointment), Facial cleanliness and Environmental improvement (water, sanitation). Vitamin A is not part of it."),
    3: ("d", "The c wave is caused by the tricuspid valve bulging back into the right atrium during isovolumetric ventricular contraction (plus the carotid pulse transmitted). The a wave is atrial contraction; the v wave is atrial filling."),
    4: ("d", "Non-union is very rare in supracondylar fractures (good blood supply, cancellous bone in a child). Compartment syndrome (Volkmann's ischaemia), myositis ossificans and malunion (cubitus varus) are known complications."),
    5: ("b", "Bacterial vaginosis (Gardnerella vaginalis with anaerobes) gives a thin, homogeneous grey-white discharge with a fishy smell, worse with KOH (whiff test) and clue cells. Trichomonas gives frothy yellow-green discharge; Candida thick curdy white discharge."),
    6: ("d", "Thiamine (Wernicke-Korsakoff, dry beriberi), niacin (dementia of pellagra) and vitamin B12 (subacute combined degeneration, neuropathy) deficiencies cause classical neurological disease. Folate deficiency causes megaloblastic anaemia without these deficits (at most mood/ cognitive change; neural tube defects in the fetus)."),
    7: ("c", "Rifampicin is bactericidal and inhibits bacterial DNA-dependent RNA polymerase (rpoB gene). It is also used in leprosy, brucellosis and meningococcal prophylaxis."),
    8: ("a", "Supine hypotensive syndrome: the gravid uterus compresses the inferior vena cava in the supine position, reducing venous return and cardiac output; turning to the left lateral position relieves it."),
    9: ("b", "After massive acute haemorrhage the packed cell volume does not rise: it is normal at first and then falls as fluid moves into the circulation (haemodilution). Neutrophilia appears within hours, and reticulocytosis (with a slight rise in MCV) after 3-5 days."),
    12: ("d", "Phenytoin, phenobarbitone and rifampicin induce liver enzymes (CYP3A4) and speed up the breakdown of oestrogen and progestogen, so the pill may fail. Chlorpheniramine (an antihistamine) does not."),
    13: ("b", "Vitamin D is made in the skin, converted in liver and kidney to calcitriol, and acts on nuclear receptors in distant organs (gut, bone, kidney) - it behaves as a steroid hormone."),
    14: ("a", "Extradural haematoma usually follows a temporal bone fracture that tears the middle meningeal artery (lucid interval, biconvex haematoma on CT)."),
    15: ("c", "Basophilic stippling is seen in red cells: lead inhibits pyrimidine 5'-nucleotidase, so ribosomal RNA aggregates remain in the cytoplasm."),
    17: ("a", "Leishmaniasis (kala-azar) is spread by sandflies (Phlebotomus). Mosquitoes transmit filariasis (Culex/ Anopheles), malaria (Anopheles) and yellow fever (Aedes)."),
    18: ("c", "Infant mortality rate = deaths of infants under one year in a year per 1000 live births in the same year."),
    19: ("b", "Relative risk (risk ratio) = incidence among the exposed / incidence among the non-exposed. Attributable risk is the difference between the two incidences; the odds ratio is used in case-control studies."),
    20: ("b", "Thyroid eye signs include lid lag (von Graefe), lid retraction (Dalrymple), proptosis and weakness of convergence (Moebius). The pupillary light reflex is preserved."),
    21: ("d", "Ischaemic heart disease presents as angina, myocardial infarction, heart failure, arrhythmias and sudden death. Primary pulmonary hypertension is a disease of the pulmonary arteries, not of the coronaries."),
    22: ("c", "Stroke (cerebrovascular disease) is the commonest neurological disorder of old age among the options; its incidence roughly doubles with each decade after 55."),
    23: ("d", "Galactorrhoea with amenorrhoea and infertility is the picture of hyperprolactinaemia (e.g. prolactinoma, drugs): prolactin suppresses GnRH and so ovulation."),
    24: ("b", "Tetralogy of Fallot = VSD, pulmonary (infundibular) stenosis, overriding aorta and right ventricular hypertrophy. Pulmonary blood flow is reduced, so there is no pulmonary hypertension (oligaemic lung fields)."),
    25: ("d", "Congenital rubella causes cataract, sensorineural deafness and heart defects - mainly patent ductus arteriosus and pulmonary artery stenosis. Tetralogy of Fallot is not part of the pattern."),
    26: ("c", "The burrow (a thin, grey, wavy line in the skin made by the female Sarcoptes scabiei mite, typically in finger webs and wrists) is the characteristic lesion of scabies."),
    27: ("c", "Normal arterial blood pH is 7.35-7.45, about 7.4."),
    28: ("b", "Active immunity is produced by the host's own immune response (antibodies and memory cells) to an antigen - after infection or vaccination. Passive immunity is ready-made antibody received from outside."),
    29: ("c", "The nasolacrimal duct runs down from the lacrimal sac and opens into the inferior meatus of the nose, guarded by the valve of Hasner."),
    30: ("b", "Rheumatoid arthritis is a chronic inflammatory disease of the synovial membrane (synovitis with pannus), which then erodes cartilage and bone."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "A 50-year-old man has a sudden, severe \"worst-ever\" headache with vomiting and neck stiffness. Subarachnoid haemorrhage is suspected. The first investigation is", [
        "Non-contrast CT scan of the head", "Lumbar puncture before any imaging", "Electroencephalogram (EEG)", "Skull X-ray"], "a",
            "Non-contrast CT of the head is the first test: it shows blood in the subarachnoid space in almost all cases in the first 6 hours. If CT is normal but suspicion remains, a lumbar puncture (after 12 hours) looks for xanthochromia; CT/ catheter angiography then finds the aneurysm."),
    new_mcq(2, T, "A patient with tuberculosis also has advanced liver disease. Which first-line anti-TB drug is NOT hepatotoxic?", [
        "Isoniazid", "Rifampicin", "Pyrazinamide", "Ethambutol"], "d",
            "Isoniazid, rifampicin and pyrazinamide can all cause drug-induced hepatitis (pyrazinamide most). Ethambutol (with streptomycin, a fluoroquinolone or other second-line drugs) is not hepatotoxic and forms the basis of regimens for patients with severe liver disease."),
    new_mcq(3, T, "Blackwater fever (sudden intravascular haemolysis with dark urine and renal failure) is a complication of malaria caused by", [
        "Plasmodium vivax", "Plasmodium malariae", "Plasmodium falciparum", "Plasmodium ovale"], "c",
            "Blackwater fever is a complication of Plasmodium falciparum infection (often with quinine use or repeated infection): massive haemolysis causes haemoglobinuria (dark, 'black' urine) and acute kidney injury. P. malariae is linked instead with nephrotic syndrome."),
    saq(1, T, "Describe the functions of the gastric secretions. (5 marks)",
        [("Hydrochloric acid (parietal cells): kills ingested microbes, converts pepsinogen to pepsin and gives the acid pH for it, denatures proteins, helps absorption of iron (Fe3+ to Fe2+) and calcium, frees vitamin B12 from food", 1.5),
         ("Pepsinogen/ pepsin (chief cells): begins protein digestion; gastric lipase starts fat digestion (important in infants); rennin/ milk curdling in infants", 1),
         ("Intrinsic factor (parietal cells): binds vitamin B12 for absorption in the terminal ileum - lack causes pernicious anaemia", 1),
         ("Mucus and bicarbonate (surface/ neck cells): protective barrier against acid, pepsin and injury; lubrication", 0.75),
         ("Water and hormones/ paracrine agents: liquefies food into chyme; gastrin (G cells) stimulates acid, motility and mucosal growth; somatostatin, histamine, ghrelin (appetite)", 0.75)],
        """The stomach secretes about 2-3 litres of gastric juice a day. Its parts and functions are:
1. Hydrochloric acid (from parietal/ oxyntic cells, pH 1-2): kills most bacteria and other microbes swallowed with food (a first line of defence); converts inactive pepsinogen into pepsin and provides the acid pH pepsin needs; denatures proteins and loosens connective tissue; helps absorption of iron (reduces ferric to ferrous iron and keeps it soluble) and calcium; releases vitamin B12 from food proteins; its arrival in the duodenum stimulates secretin release.
2. Pepsinogen/ pepsin (from chief cells): pepsin starts protein digestion, breaking proteins into polypeptides; it also curdles milk. Gastric lipase begins digestion of fats (more important in infants).
3. Intrinsic factor (from parietal cells): a glycoprotein that binds vitamin B12 and carries it to the terminal ileum for absorption; it is the only gastric secretion essential for life - its absence (atrophic gastritis, gastrectomy) causes pernicious (megaloblastic) anaemia.
4. Mucus and bicarbonate (from surface epithelial and neck cells): form an alkaline gel layer that protects the mucosa from acid, pepsin and mechanical injury, and lubricates food.
5. Water and electrolytes: dissolve and mix food into semi-liquid chyme for emptying into the duodenum.
6. Hormones and paracrine agents from the gastric mucosa: gastrin (G cells of the antrum) stimulates acid secretion, gastric motility and growth of the mucosa; histamine (ECL cells) stimulates acid; somatostatin (D cells) inhibits acid and gastrin; ghrelin stimulates appetite and growth hormone release."""),
    saq(2, T, "Define sepsis and briefly describe the consequences of sepsis. (5 marks)",
        [("Definition (Sepsis-3, 2016): life-threatening organ dysfunction caused by a dysregulated host response to infection (organ dysfunction = rise in SOFA score of 2 or more; qSOFA for screening); older (2015-era) definition: SIRS plus a suspected or proven infection", 1.5),
         ("Septic shock: sepsis with circulatory and metabolic failure - needs vasopressors to keep MAP at 65 mmHg or more and lactate above 2 mmol/L despite adequate fluids; mortality over 40%", 1),
         ("Organ consequences: hypotension/ shock and myocardial depression, ARDS/ respiratory failure, acute kidney injury, DIC and thrombocytopenia, liver dysfunction/ jaundice, encephalopathy (confusion), ileus/ GI bleeding, hyperglycaemia/ adrenal insufficiency, lactic acidosis", 1.5),
         ("Multiple organ dysfunction syndrome and death; long-term: post-sepsis syndrome (weakness, cognitive problems, recurrent infection), amputations, chronic kidney disease", 1)],
        """Definition: According to the Third International Consensus (Sepsis-3, 2016), sepsis is life-threatening organ dysfunction caused by a dysregulated host response to infection. Organ dysfunction is identified by an acute rise in the SOFA (Sequential Organ Failure Assessment) score of 2 points or more; at the bedside, the quick SOFA (respiratory rate 22/min or more, altered mental state, systolic BP 100 mmHg or less) helps to pick out patients at risk. (At the time of this 2015 paper, sepsis was defined as the systemic inflammatory response syndrome - two or more of temperature >38 or <36 °C, heart rate >90/min, respiratory rate >20/min or PaCO2 <32 mmHg, and WBC >12,000 or <4,000/mm3 - due to a suspected or proven infection; severe sepsis added organ dysfunction.) Septic shock is sepsis with profound circulatory, cellular and metabolic abnormalities: the patient needs vasopressors to keep the mean arterial pressure at 65 mmHg or more and has a serum lactate above 2 mmol/L despite adequate fluid resuscitation.
Consequences: the infection triggers widespread release of inflammatory mediators, endothelial injury, capillary leak, vasodilatation and microvascular clotting, leading to poor tissue perfusion and oxygen use:
- Cardiovascular: hypotension, septic shock, myocardial depression, arrhythmias.
- Respiratory: acute lung injury/ ARDS and respiratory failure.
- Renal: acute kidney injury with oliguria.
- Blood: disseminated intravascular coagulation, thrombocytopenia, bleeding or thrombosis.
- Liver: cholestatic jaundice, raised enzymes, hypoglycaemia in severe cases.
- Brain: septic encephalopathy (confusion, delirium, coma).
- Gut: ileus, stress ulcer bleeding, bacterial translocation.
- Metabolic/ endocrine: lactic acidosis, hyperglycaemia, relative adrenal insufficiency.
These can progress to multiple organ dysfunction syndrome and death (septic shock mortality is over 40%). Survivors may have long-term effects - post-sepsis syndrome (fatigue, muscle weakness, memory and concentration problems, anxiety), limb loss from gangrene, chronic kidney disease and recurrent infections."""),
    saq(3, T, "What do you understand by massive blood transfusion? Outline the complications of massive blood transfusion. (5 marks)",
        [("Definition: replacement of one total blood volume (or more than 10 units of red cells) within 24 hours; or 50% of blood volume in 3 hours; or more than 4 units in 1 hour with ongoing bleeding", 1),
         ("Hypothermia (cold blood) and dilutional coagulopathy/ thrombocytopenia (stored blood lacks platelets and labile factors V, VIII) - the 'lethal triad' with acidosis", 1),
         ("Citrate toxicity: hypocalcaemia (and hypomagnesaemia) - tetany, arrhythmia, hypotension; later metabolic alkalosis from citrate metabolism", 1),
         ("Hyperkalaemia (potassium leaks from stored red cells; later hypokalaemia); acidosis; low 2,3-DPG shifts the oxygen curve to the left (poor oxygen release)", 1),
         ("Others: circulatory overload (TACO), TRALI, haemolytic and febrile/ allergic reactions, air or micro-aggregate embolism, transfusion-transmitted infection, immunomodulation", 1)],
        """Massive blood transfusion is transfusion of blood equal to or greater than the patient's total blood volume (about 70 mL/kg in an adult; roughly 10 units of red cells) within 24 hours. Other working definitions: replacement of 50% of the blood volume within 3 hours, or more than 4 units of red cells within 1 hour with continuing bleeding. Hospitals use a massive transfusion protocol (red cells, plasma and platelets in about 1:1:1 ratio, tranexamic acid, calcium) for such patients, e.g. after major trauma, obstetric haemorrhage or ruptured aneurysm.
Complications:
1. Hypothermia - from rapid infusion of refrigerated blood (4 °C); worsens coagulopathy and causes arrhythmias; prevented with blood warmers.
2. Coagulopathy and thrombocytopenia - stored red cells contain no working platelets and little factor V and VIII; dilution of the patient's own clotting factors causes bleeding (DIC may also develop). Hypothermia, acidosis and coagulopathy form the 'lethal triad'.
3. Citrate toxicity - the anticoagulant citrate binds calcium (and magnesium): hypocalcaemia causes tingling, tetany, hypotension, prolonged QT and arrhythmias; worse in liver failure and hypothermia. Later, citrate is metabolised to bicarbonate, causing metabolic alkalosis.
4. Potassium disturbance - stored red cells leak potassium, so hyperkalaemia (arrhythmia, cardiac arrest) can occur; later hypokalaemia as cells take potassium back up.
5. Acid-base change - stored blood is acidic (lactate), adding to the acidosis of shock.
6. Reduced oxygen delivery - stored blood has low 2,3-DPG, shifting the oxygen dissociation curve to the left.
7. Immune and other transfusion reactions - acute haemolytic reaction (ABO mismatch in an emergency), febrile non-haemolytic and allergic reactions, transfusion-related acute lung injury (TRALI), transfusion-associated circulatory overload (TACO).
8. Others - air embolism and micro-aggregate (microembolism) with lung injury, transfusion-transmitted infections (HIV, hepatitis B and C, syphilis, malaria, bacterial contamination), immunosuppression, and later iron overload in repeated transfusion."""),
    saq(4, T, "Describe the non-respiratory functions of the lung. (5 marks)",
        [("Defence: filters inhaled particles (nasal hairs, mucociliary escalator), alveolar macrophages, IgA, surfactant proteins; cough reflex", 1),
         ("Filter for venous blood: traps small clots, fat, air and cell aggregates before they reach the systemic circulation (and has fibrinolytic activity; heparin from mast cells)", 1),
         ("Metabolic/ endocrine: ACE converts angiotensin I to angiotensin II and inactivates bradykinin; removes serotonin, noradrenaline, prostaglandins; makes surfactant, prostaglandins, histamine", 1.5),
         ("Blood reservoir (about 500 mL, shifts with posture/ haemorrhage); acid-base balance through CO2; water and heat loss", 1),
         ("Others: excretion of volatile substances (alcohol, anaesthetic gases); phonation (air flow for speech); drug uptake (inhaled drugs)", 0.5)],
        """Besides gas exchange, the lungs have many other functions:
1. Defence against infection and particles: inhaled air is filtered, warmed and humidified; particles are trapped in mucus and moved up by cilia (mucociliary escalator) and removed by coughing; alveolar macrophages ingest bacteria and dust; secretory IgA, lysozyme, defensins and surfactant proteins A and D help kill microbes.
2. Filter for the circulation: all venous blood passes through the pulmonary capillaries, which trap small blood clots, fat droplets, air bubbles and clumps of cells before they can reach the brain or heart; the lung has fibrinolytic activity to dissolve small clots, and its mast cells contain heparin.
3. Metabolic and endocrine functions: angiotensin-converting enzyme on the capillary endothelium converts angiotensin I into angiotensin II and inactivates bradykinin; the lung removes or inactivates serotonin, noradrenaline, some prostaglandins and leukotrienes; it synthesises surfactant (type II pneumocytes), prostaglandins, nitric oxide and histamine.
4. Blood reservoir: the pulmonary circulation holds about 500 mL of blood (10% of blood volume), which can move into the systemic circulation (e.g. after haemorrhage or on standing) and helps keep left ventricular filling steady.
5. Acid-base balance: by adjusting the excretion of carbon dioxide the lungs rapidly correct changes in blood pH (respiratory compensation).
6. Water and heat balance: about 400 mL of water and some heat are lost daily in expired air.
7. Excretion of volatile substances: alcohol, ketones and inhaled anaesthetic gases are excreted in breath (the basis of the breath alcohol test).
8. Phonation: air flow from the lungs is needed for speech; the lungs also allow uptake of inhaled drugs (bronchodilators, anaesthetics)."""),
]

C1 = """Case 1: A case of acute pancreatitis
Karma is a 58-year-old man who has abused alcohol his entire adult life. Recently, following an episode of binge drinking, Karma experienced a gradual onset of pain in his upper abdomen that radiated to his back. The pain persisted for several hours and worsened each time that he ate. He also felt nauseous and experienced repeated episodes of vomiting. The pain grew more intense and Karma was taken to the emergency room of JDWNR hospital.
The physician who examined Karma in the ER noted the following findings when she performed a physical examination: intense pain on palpation of the upper left quadrant of the abdominal cavity, gaseous distension of the intestinal tract, and tachycardia. The physical examination findings, together with the history of alcohol abuse and the results of a CBC, serum chemistry panel and abdominal ultrasound, led the physician to conclude that Karma was suffering from acute pancreatitis. The doctor immediately started the appropriate medical therapy."""
C2 = """Case 2: A case of iron deficiency anaemia
Nim Dem is a 28-year-old housewife living in a remote village in Zhemgang. She is in the second trimester of pregnancy with her third child, and though her pregnancy had been progressing normally, recently she has noticed that she tires very easily and is short of breath from even the slightest exertion. She has also experienced periods of light-headedness, though not to the point of fainting. Other changes she has noticed are cramping in her legs, a desire to crunch on ice, and that her tongue is sore. She doubts that all of these symptoms are related to one another, but she is concerned and visits the local health facility, where she is given iron tablets. As her condition is not good, the local BHU staff refer her to the Central Regional Referral Hospital in Gelephu.
On examining Nim Dem, the attending doctor in Gelephu finds that she has tachycardia, pale gums and nail beds, and a swollen tongue. Given her history and the findings on physical examination, the doctor suspects that Nim Dem is anaemic and orders a blood test. The results are shown in Table 1.
Table 1: Blood sample results
- Red blood cell count: 3.5 million/mm3
- Haemoglobin (Hb): 7.1 g/dL
- Haematocrit (Hct): 30%
- Serum iron: low
- Mean corpuscular volume (MCV): low
- Mean corpuscular haemoglobin concentration (MCHC): low
- Total iron binding capacity (TIBC): high
A diagnosis of anaemia due to iron deficiency is made and oral iron supplements are prescribed. Nim Dem's symptoms disappear within a couple of weeks and the rest of her pregnancy progresses without difficulty."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. Describe the anatomical location of the pancreas relative to the other organs in the upper part of the abdominal cavity.", 3,
       [("Retroperitoneal, lying across the posterior abdominal wall at about L1-L2, behind the stomach (lesser sac between them) and transverse mesocolon", 1),
        ("Head in the C-shaped curve of the duodenum, uncinate process behind the superior mesenteric vessels; neck in front of the portal vein (SMV-splenic confluence); bile duct runs behind/ through the head", 1),
        ("Body crosses the aorta, left kidney and left adrenal (splenic vein behind it, splenic artery along its upper border); tail reaches the hilum of the spleen in the splenorenal ligament", 1)],
       "The pancreas is a retroperitoneal organ lying transversely across the posterior abdominal wall at the level of L1-L2 vertebrae, behind the stomach, from which it is separated by the lesser sac; the transverse mesocolon is attached along its anterior surface. Its head lies within the C-shaped curve of the duodenum, in front of the inferior vena cava and left renal vein, with the common bile duct running behind or through it to the ampulla; the uncinate process hooks behind the superior mesenteric vessels. The neck lies in front of the portal vein, formed here by the superior mesenteric and splenic veins. The body passes to the left over the aorta, the origin of the superior mesenteric artery, the left adrenal gland and left kidney, with the splenic vein behind it and the splenic artery along its upper border. The tail runs in the splenorenal ligament to reach the hilum of the spleen, near the left colic (splenic) flexure. Its relations explain why pancreatic pain is felt in the epigastrium and goes through to the back."),
    it("2. Briefly outline the endocrine and exocrine functions of the pancreas.", 5,
       [("Exocrine (acini, about 98% of the gland): 1.5-2 L/day of juice; enzymes - trypsinogen/ chymotrypsinogen/ procarboxypeptidase (protein), amylase (starch), lipase/ colipase/ phospholipase (fat), nucleases", 1.5),
        ("Ductal bicarbonate-rich fluid neutralises gastric acid in the duodenum; controlled by secretin (bicarbonate) and CCK/ vagus (enzymes); trypsinogen activated by enterokinase", 1),
        ("Endocrine (islets of Langerhans, 1-2%): beta cells - insulin (lowers glucose, anabolic)", 1),
        ("Alpha cells - glucagon (raises glucose: glycogenolysis, gluconeogenesis); delta cells - somatostatin (inhibits insulin, glucagon, GI secretion)", 1),
        ("PP cells - pancreatic polypeptide (inhibits exocrine secretion, gall bladder); epsilon cells - ghrelin", 0.5)],
       """Exocrine functions (acinar and duct cells, about 98% of the gland): the pancreas secretes 1.5-2 litres of alkaline juice a day into the duodenum through the pancreatic duct (with the bile duct at the ampulla of Vater). Acinar cells secrete digestive enzymes - proteases as inactive precursors (trypsinogen, chymotrypsinogen, procarboxypeptidase, proelastase; trypsinogen is activated by duodenal enterokinase and then activates the others), pancreatic amylase (starch to maltose), lipase with colipase, phospholipase A2 and cholesterol esterase (fats), and ribonuclease/ deoxyribonuclease. Duct cells secrete water and bicarbonate, which neutralises acid chyme and gives the optimum pH for the enzymes. Secretion is controlled by secretin (bicarbonate-rich fluid) and cholecystokinin and the vagus nerve (enzyme-rich juice).
Endocrine functions (islets of Langerhans, about 1-2% of the gland): beta cells (about 70%) secrete insulin, which lowers blood glucose by promoting uptake and storage of glucose, fat and protein synthesis; alpha cells secrete glucagon, which raises blood glucose by glycogenolysis, gluconeogenesis and lipolysis; delta cells secrete somatostatin, which inhibits insulin, glucagon and gut secretion and motility; PP (F) cells secrete pancreatic polypeptide, which inhibits exocrine pancreatic secretion and gall bladder contraction; epsilon cells secrete ghrelin."""),
    it("3. What is pancreatitis, and what is the basic mechanism that underlies the condition?", 2,
       [("Inflammation of the pancreas - acute (sudden, usually reversible, from mild oedema to necrosis) or chronic (progressive fibrosis, permanent loss of function)", 1),
        ("Mechanism: premature activation of trypsinogen to trypsin inside the acinar cells, which activates other enzymes - autodigestion of the gland, release of inflammatory mediators, local and systemic inflammation", 1)],
       "Pancreatitis is inflammation of the pancreas. Acute pancreatitis is a sudden inflammation that ranges from mild interstitial oedema to severe haemorrhagic necrosis and usually leaves the gland normal after recovery; chronic pancreatitis is continuing inflammation with irreversible fibrosis and loss of exocrine and endocrine function. Basic mechanism: injury (e.g. alcohol, duct obstruction by a gallstone) causes premature activation of trypsinogen to trypsin inside the acinar cells and ducts instead of in the duodenum; trypsin activates other enzymes (phospholipase A2, elastase, lipase), which digest the pancreas and surrounding fat (autodigestion, fat necrosis, vessel damage). Damaged cells release cytokines and attract neutrophils, causing local inflammation and, in severe cases, a systemic inflammatory response with organ failure."),
    it("4. Outline the most common causes of pancreatitis.", 5,
       [("Gallstones (commonest worldwide, about 40%) and alcohol (about 30%; commonest cause of chronic pancreatitis) - together about 70-80%", 2),
        ("Post-ERCP, abdominal trauma/ surgery", 1),
        ("Metabolic: hypertriglyceridaemia (>1000 mg/dL), hypercalcaemia (hyperparathyroidism); drugs (azathioprine, valproate, thiazides, oestrogens, didanosine, steroids)", 1),
        ("Others: infection (mumps, CMV, Coxsackie, Ascaris), scorpion venom, autoimmune, hereditary (PRSS1, CFTR), tumours/ pancreas divisum, idiopathic (10-20%) - 'I GET SMASHED'", 1)],
       "The common causes are remembered by 'I GET SMASHED': Idiopathic (10-20%); Gallstones (commonest cause worldwide, about 40% - a stone blocking the ampulla); Ethanol/ alcohol (about 30%, as in Karma - also the commonest cause of chronic pancreatitis); Trauma (blunt abdominal injury, surgery); Steroids and other drugs (azathioprine, valproate, thiazides, furosemide, oestrogens, didanosine, tetracycline); Mumps and other infections (Coxsackie B, CMV, HIV, Ascaris worms in the duct); Autoimmune pancreatitis (IgG4); Scorpion venom; Hypertriglyceridaemia (above 1000 mg/dL) and Hypercalcaemia (hyperparathyroidism), hypothermia; ERCP (post-procedure pancreatitis); and Drugs. Others: pancreatic or ampullary tumours, pancreas divisum, sphincter of Oddi dysfunction, hereditary pancreatitis (PRSS1, SPINK1, CFTR mutations). Gallstones and alcohol together cause about 70-80% of cases."),
    it("5. What is the cardinal symptom of acute pancreatitis? Describe the pain of acute pancreatitis.", 5,
       [("Cardinal symptom: abdominal pain (present in almost all patients)", 1),
        ("Site/ onset: epigastric (or upper abdomen, may be left upper quadrant), sudden or gradual onset reaching a peak within 30-60 minutes", 1),
        ("Character/ radiation: severe, constant, boring/ penetrating; radiates straight through to the back (band-like) in about half", 1),
        ("Duration: persists for hours to days (not colicky); often after a heavy meal or binge drinking", 1),
        ("Aggravated by eating and lying supine; partly relieved by sitting up and leaning forward; with nausea and vomiting that do not relieve the pain", 1)],
       "The cardinal symptom of acute pancreatitis is abdominal pain, present in about 95% of patients. The pain is typically in the epigastrium or upper abdomen (it may be most marked in the left upper quadrant, as in Karma, or right upper quadrant in gallstone disease). It starts suddenly or builds up over a short time, reaching maximum intensity within 30-60 minutes, often after a heavy meal or a bout of heavy drinking. It is severe, constant (not colicky) and deep, boring or penetrating, and radiates straight through to the back in about half of patients (sometimes like a band around the upper abdomen). It lasts for many hours to several days. It is made worse by eating and by lying flat on the back and is partly relieved by sitting up and leaning forward (the 'pancreatic position'). It is accompanied by nausea and repeated vomiting, which do not relieve the pain, and the patient is often restless."),
    it("6. List the symptoms and signs associated with pancreatitis, and state which of these Karma presents with.", 5,
       [("Symptoms: epigastric pain radiating to back, nausea and vomiting, anorexia, abdominal distension; fever; breathlessness", 1.5),
        ("Signs: tachycardia, fever, hypotension/ shock, epigastric tenderness and guarding, distension with reduced bowel sounds (ileus), jaundice, tachypnoea/ pleural effusion", 1.5),
        ("Severe disease: Grey Turner's (flank) and Cullen's (periumbilical) bruising, Fox's sign, tetany (hypocalcaemia), confusion, oliguria", 1),
        ("Karma: upper abdominal pain radiating to the back worse with eating, nausea and repeated vomiting, tenderness in the left upper quadrant, gaseous distension (ileus), tachycardia", 1)],
       "Symptoms: severe upper abdominal (epigastric) pain radiating to the back; nausea and repeated vomiting; loss of appetite; abdominal distension/ bloating; fever; breathlessness in severe cases.\nSigns: tachycardia; low-grade fever; tachypnoea; hypotension and shock (sweating, cold extremities) in severe disease; epigastric or upper abdominal tenderness with guarding (rigidity is less marked than the pain suggests); abdominal distension with reduced or absent bowel sounds (paralytic ileus); jaundice (gallstone or oedema of the head); signs of pleural effusion (usually left); in severe necrotising pancreatitis, bluish discolouration of the flanks (Grey Turner's sign), around the umbilicus (Cullen's sign) or below the inguinal ligament (Fox's sign) from retroperitoneal bleeding; tetany from hypocalcaemia; confusion; oliguria; a palpable epigastric mass later (pseudocyst).\nKarma has: pain in the upper abdomen radiating to the back, worse on eating; nausea and repeated vomiting; intense tenderness in the left upper quadrant; gaseous distension of the intestine (paralytic ileus); and tachycardia."),
    it("7. List the laboratory findings associated with pancreatitis.", 5,
       [("Serum lipase and/ or amylase raised at least 3 times the upper limit of normal (lipase more specific, stays high longer); urinary amylase raised", 2),
        ("CBC: leucocytosis; raised haematocrit (haemoconcentration - poor sign if >44%); later anaemia/ low platelets (DIC)", 1),
        ("Biochemistry: raised urea/ creatinine, hyperglycaemia, hypocalcaemia, low albumin, raised LDH, AST, bilirubin/ ALP (ALT >150 suggests gallstones), raised triglycerides", 1),
        ("CRP >150 mg/L at 48 h (severe); ABG - hypoxaemia, metabolic acidosis; raised lactate", 1)],
       "1. Pancreatic enzymes: serum lipase and/ or amylase raised to at least three times the upper limit of normal (diagnostic with typical pain). Amylase rises within hours and returns to normal in 3-5 days; lipase is more specific and stays raised longer (useful in late presenters and in alcoholic pancreatitis). Urinary amylase is also raised. The level does not show severity.\n2. Full blood count: leucocytosis (neutrophilia); raised haematocrit from haemoconcentration (above 44% is a poor sign); later anaemia and thrombocytopenia if DIC develops.\n3. Renal function: raised blood urea (BUN above 20 mg/dL is a poor sign) and creatinine from fluid loss.\n4. Glucose: hyperglycaemia.\n5. Calcium: hypocalcaemia (calcium binds to necrotic fat - saponification); low albumin.\n6. Liver tests: raised bilirubin, alkaline phosphatase and transaminases - an ALT above 150 U/L suggests gallstone pancreatitis; raised AST and GGT with alcohol.\n7. Raised LDH; raised serum triglycerides (cause or effect).\n8. Inflammatory markers: C-reactive protein above 150 mg/L at 48 hours predicts severe disease; raised procalcitonin in infected necrosis.\n9. Arterial blood gas: hypoxaemia (ARDS, pleural effusion) and metabolic acidosis; raised lactate."),
    it("8. Describe the treatment of acute pancreatitis.", 10,
       [("Admit, assess severity (Atlanta classification, BISAP/ Ranson/ Glasgow, CRP); severe cases to HDU/ ICU; monitor pulse, BP, SpO2, urine output (catheter), glucose, calcium", 2),
        ("Goal-directed IV fluids, preferably Ringer's lactate (moderate rate, e.g. 1.5 mL/kg/h after a bolus if hypovolaemic), adjusted to urine output, heart rate and BUN; oxygen", 2),
        ("Analgesia: adequate pain relief with opioids (pethidine/ morphine/ tramadol) and paracetamol; antiemetics; NG tube only for ileus/ persistent vomiting", 2),
        ("Nutrition: early oral feeding within 24-72 h as tolerated (low-fat); enteral (nasogastric/ nasojejunal) feeding if not possible - not TPN routinely; no prophylactic antibiotics (only for proven infection/ cholangitis)", 2),
        ("Treat cause and complications: ERCP within 24 h for cholangitis; cholecystectomy in the same admission for gallstone pancreatitis; alcohol cessation/ thiamine; insulin, calcium; step-up approach (drainage/ necrosectomy) for infected necrosis; manage organ failure", 2)],
       """Acute pancreatitis is treated mainly with supportive care; most mild cases settle in 3-7 days.
1. Admission and assessment: admit, confirm the diagnosis, and assess severity using clinical signs of organ failure (revised Atlanta classification: mild, moderately severe, severe), scoring systems (BISAP, Ranson, Glasgow-Imrie, APACHE II) and CRP. Severe or predicted-severe cases go to the HDU/ ICU. Monitor pulse, BP, respiratory rate, SpO2, temperature, urine output (urinary catheter), blood glucose, calcium, urea and haematocrit.
2. Fluid resuscitation: early, goal-directed intravenous fluids, preferably Ringer's lactate; current guidance favours moderate rates (e.g. a 10 mL/kg bolus if hypovolaemic, then about 1.5 mL/kg/hour) rather than very aggressive fluids, adjusted to heart rate, BP, urine output (above 0.5 mL/kg/hour), haematocrit and urea, to avoid fluid overload. Give oxygen to keep SpO2 above 95%.
3. Pain relief: adequate analgesia - paracetamol and opioids (morphine, pethidine, tramadol) as needed; antiemetics (ondansetron, metoclopramide). A nasogastric tube is needed only for paralytic ileus or persistent vomiting.
4. Nutrition: early oral feeding (low-fat diet) within 24-72 hours as soon as pain and vomiting allow; if oral feeding is not possible (severe disease), enteral feeding by nasogastric or nasojejunal tube is preferred to parenteral nutrition, as it protects the gut barrier.
5. Antibiotics: not given routinely or as prophylaxis, even in necrotising pancreatitis; they are used for proven infection - infected necrosis (e.g. carbapenems), cholangitis, pneumonia or urinary infection.
6. Treat the cause: for gallstone pancreatitis with cholangitis, urgent ERCP and sphincterotomy within 24 hours; cholecystectomy during the same admission in mild gallstone pancreatitis (delayed in severe disease); for alcohol - stop alcohol, give thiamine and watch for withdrawal (alcohol withdrawal syndrome; benzodiazepines), counselling; treat hypertriglyceridaemia (insulin infusion, plasmapheresis) and hypercalcaemia; stop causative drugs.
7. Correct metabolic problems: insulin for hyperglycaemia, calcium for symptomatic hypocalcaemia, electrolytes and acid-base; DVT prophylaxis (heparin).
8. Manage complications: organ support in ICU (ventilation for ARDS, vasopressors, dialysis for kidney failure); infected necrosis by a step-up approach - antibiotics, then percutaneous or endoscopic drainage, then minimally invasive necrosectomy if needed (ideally after 4 weeks when walled-off); drainage of symptomatic pseudocysts; treat bleeding (embolisation).
9. On discharge: complete abstinence from alcohol, follow-up for diabetes, exocrine insufficiency and chronic pancreatitis."""),
    it("9. Describe the prognosis of acute pancreatitis.", 5,
       [("About 80% have mild (interstitial oedematous) disease that settles within a week with low mortality (<1-3%)", 1.5),
        ("About 20% develop severe/ necrotising pancreatitis; mortality about 15-30%, higher (up to 30-40%) with infected necrosis or persistent (>48 h) multi-organ failure; overall mortality about 2-5%", 1.5),
        ("Deaths: early (first 1-2 weeks) from SIRS and multi-organ failure; late from infected necrosis and sepsis", 1),
        ("Predictors: Ranson/ Glasgow score 3 or more, APACHE II 8 or more, BISAP 3 or more, CRP >150 at 48 h, haematocrit >44%, raised urea, age >55-60, obesity, persistent organ failure; recurrence and chronic pancreatitis if alcohol continues", 1)],
       "Most patients (about 80%) have mild, interstitial oedematous pancreatitis, which settles with supportive care within about a week; mortality is below 1-3%. About 15-20% develop severe pancreatitis with necrosis and/ or persistent organ failure; their mortality is about 15-30%, rising to 30-40% when necrosis becomes infected or multi-organ failure persists beyond 48 hours. Overall mortality is about 2-5%. Deaths occur in two peaks: early (first 1-2 weeks) from the systemic inflammatory response and multi-organ failure, and late (after 2 weeks) from infected necrosis and sepsis. Poor prognostic features: persistent organ failure (revised Atlanta), Ranson score 3 or more, Glasgow-Imrie score 3 or more, APACHE II 8 or more, BISAP 3 or more, CRP above 150 mg/L at 48 hours, haematocrit above 44%, rising urea, age above 55-60, obesity and pleural effusion. After recovery, recurrence is common if the cause continues (alcohol, gallstones left in place), and repeated attacks lead to chronic pancreatitis with diabetes and malabsorption. Karma's prognosis depends on the severity of this attack and on whether he stops drinking."),
    it("10. List the complications of acute pancreatitis.", 5,
       [("Local: acute peripancreatic fluid collection, pseudocyst, acute necrotic collection/ walled-off necrosis, infected necrosis/ abscess", 2),
        ("Vascular/ GI: splenic/ portal vein thrombosis, pseudoaneurysm and bleeding, ileus, duodenal/ biliary obstruction, ascites, fistula", 1),
        ("Systemic: SIRS, shock, ARDS/ pleural effusion, acute kidney injury, DIC, multi-organ failure; hypocalcaemia, hyperglycaemia; encephalopathy", 1.5),
        ("Long-term: chronic pancreatitis, diabetes, exocrine insufficiency (steatorrhoea), recurrence", 0.5)],
       "Local complications: acute peripancreatic fluid collection; pancreatic pseudocyst (after 4 weeks; may become infected, rupture, bleed or press on the stomach/ duodenum/ bile duct); acute necrotic collection and walled-off necrosis; infected pancreatic necrosis/ pancreatic abscess; splenic and portal vein thrombosis; pseudoaneurysm (splenic artery) with haemorrhage; paralytic ileus; gastric outlet or bile duct obstruction (jaundice); pancreatic ascites and pleural effusion; pancreatic fistula; colonic necrosis.\nSystemic complications: systemic inflammatory response syndrome and shock; acute respiratory distress syndrome; acute kidney injury; disseminated intravascular coagulation; multi-organ failure; hypocalcaemia (tetany), hyperglycaemia; metabolic acidosis; pancreatic encephalopathy; fat necrosis of skin and bone; Purtscher retinopathy (sudden blindness); alcohol withdrawal in alcoholics; death.\nLong-term: recurrent acute pancreatitis, chronic pancreatitis, diabetes mellitus and exocrine insufficiency (steatorrhoea)."),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. Describe the structure of a molecule of haemoglobin.", 5,
       [("A globular protein (molecular weight about 64,500 Da) made of four subunits - a tetramer", 1),
        ("Globin: two pairs of polypeptide chains - adult HbA is alpha2 beta2 (alpha 141, beta 146 amino acids); HbA2 alpha2 delta2 (2-3%), HbF alpha2 gamma2 (<1% in adults)", 1.5),
        ("Each chain carries one haem group in a hydrophobic pocket: protoporphyrin IX ring with one ferrous (Fe2+) iron at the centre, attached to the proximal histidine", 1.5),
        ("Each molecule binds 4 O2 (1 g Hb carries 1.34 mL O2); quaternary structure changes between T (deoxy) and R (oxy) states - cooperative binding; 2,3-DPG binds between beta chains", 1)],
       "Haemoglobin is a globular, roughly spherical protein with a molecular weight of about 64,500 daltons, found in red cells. It is a tetramer of four subunits, each made of a globin polypeptide chain and a haem group. Globin: adult haemoglobin (HbA, about 97%) has two alpha chains (141 amino acids each) and two beta chains (146 amino acids each) - alpha2 beta2; minor forms are HbA2 (alpha2 delta2, 2-3%) and fetal haemoglobin HbF (alpha2 gamma2, under 1% in adults, the main type in the fetus). Each chain is folded into helices that make a hydrophobic pocket holding one haem. Haem: a protoporphyrin IX ring (four pyrrole rings joined by methene bridges) with one iron atom in the ferrous (Fe2+) state at its centre; the iron makes four bonds to the pyrrole nitrogens, a fifth to a histidine of the globin (proximal histidine), and the sixth position binds oxygen reversibly. So each haemoglobin molecule contains four iron atoms and carries up to four oxygen molecules (1 g of Hb carries about 1.34 mL O2). The four subunits are held by weak bonds, mainly between alpha and beta chains; the molecule switches between a tense (T, deoxy) state, stabilised by 2,3-DPG binding between the beta chains, and a relaxed (R, oxy) state, which explains cooperative oxygen binding and the sigmoid dissociation curve."),
    it("2. Explain the role played by iron in the transport of oxygen.", 5,
       [("Iron (Fe2+) at the centre of each haem is the actual oxygen-binding site; each Hb has 4 Fe = 4 O2; about two-thirds of body iron (about 2.5 g) is in haemoglobin", 1.5),
        ("Binding is reversible oxygenation (iron stays ferrous), not oxidation; oxidised Fe3+ (methaemoglobin) cannot carry O2", 1),
        ("Cooperative binding (T to R change) gives the sigmoid dissociation curve: loading in lungs (high PO2), unloading in tissues (Bohr effect, CO2, H+, 2,3-DPG, temperature)", 1.5),
        ("Iron in myoglobin stores/ moves O2 in muscle; in cytochromes for oxygen use; lack of iron - less Hb - reduced oxygen-carrying capacity (anaemia)", 1)],
       "Iron is the part of haemoglobin that actually binds oxygen. Each haem group contains one ferrous (Fe2+) iron atom at its centre; its sixth bond binds one oxygen molecule, so one haemoglobin molecule (four haems) carries four O2 molecules. About two-thirds of the body's iron (about 2.5 g of 3-4 g) is in haemoglobin. The binding is reversible 'oxygenation' - the iron stays in the ferrous form; if it is oxidised to ferric (Fe3+) iron (methaemoglobin), it cannot carry oxygen. When one haem binds oxygen, the iron moves into the plane of the porphyrin ring, pulling the histidine and changing the shape of the molecule (T to R state), which makes the other haems bind oxygen more easily (cooperative binding). This gives the sigmoid oxygen dissociation curve: in the lungs (high PO2, about 100 mmHg) haemoglobin is about 97% saturated; in the tissues (low PO2, more CO2, H+, 2,3-DPG and higher temperature - the Bohr effect) the curve shifts right and oxygen is released. Each gram of haemoglobin carries about 1.34 mL of oxygen, so arterial blood carries about 20 mL O2/100 mL, nearly all bound to haemoglobin iron. Iron is also in myoglobin, which stores oxygen in muscle, and in cytochromes and other enzymes that use oxygen in the cells. In iron deficiency less haemoglobin is made, so the oxygen-carrying capacity of blood falls - causing the tiredness, breathlessness and tachycardia seen in Nim Dem."),
    it("3. How is iron stored and transported in the body?", 5,
       [("Body iron 3-4 g: about 2.5 g in Hb; about 1 g stored; some in myoglobin and enzymes; daily absorption only 1-2 mg (duodenum and upper jejunum)", 1),
        ("Absorption: Fe3+ reduced to Fe2+ (duodenal cytochrome b, vitamin C), taken up by DMT1; haem iron by a separate carrier; leaves the cell via ferroportin, oxidised by hephaestin; hepcidin from the liver controls it", 1.5),
        ("Transport: bound to transferrin in plasma (2 Fe3+ per molecule; normally about 30% saturated); taken up by transferrin receptors, mainly in bone marrow erythroblasts", 1.5),
        ("Storage: as ferritin (soluble, readily available; serum ferritin reflects stores) and haemosiderin (insoluble) in liver, spleen and bone-marrow macrophages; macrophages recycle iron from old red cells", 1)],
       "The body contains 3-4 g of iron: about 2.5 g in haemoglobin, about 1 g in stores (more in men), and small amounts in myoglobin and enzymes (cytochromes). Only about 1-2 mg is absorbed and lost each day, so iron is carefully conserved and recycled.\nAbsorption: mainly in the duodenum and upper jejunum. Dietary non-haem ferric iron (Fe3+) is reduced to ferrous iron (Fe2+) by duodenal cytochrome b (helped by gastric acid and vitamin C) and taken into the enterocyte by divalent metal transporter 1 (DMT1); haem iron from meat is taken up separately and freed by haem oxygenase. Iron leaves the enterocyte through ferroportin and is oxidised back to Fe3+ by hephaestin (and ceruloplasmin). The liver hormone hepcidin controls absorption and release by blocking ferroportin (high in inflammation and iron overload, low in iron deficiency and pregnancy). Iron not needed stays in the enterocyte as ferritin and is lost when the cell is shed.\nTransport: in plasma, iron travels bound to transferrin (a glycoprotein made in the liver; each molecule carries two Fe3+ atoms). Transferrin is normally about 30% saturated; the total iron-binding capacity (TIBC) measures transferrin. Cells, mainly developing red cells in the bone marrow, take up iron through transferrin receptors (endocytosis).\nStorage: iron is stored as ferritin (a water-soluble protein shell holding up to 4500 iron atoms; readily released) and haemosiderin (insoluble aggregates of partly digested ferritin), mainly in the liver (hepatocytes), spleen and bone marrow macrophages. A small amount of ferritin in serum reflects body stores. Macrophages of the spleen and liver break down old red cells and return their iron to transferrin for reuse - this recycling provides most (about 20-25 mg) of the iron used daily for new red cells."),
    it("4. What is iron deficiency anaemia (IDA), and how frequently does it occur?", 2,
       [("Definition: anaemia (Hb below normal for age, sex and pregnancy - e.g. below 11 g/dL in pregnancy, 12 in women, 13 in men) caused by too little iron for haemoglobin synthesis; microcytic hypochromic, with depleted stores", 1),
        ("Frequency: the commonest nutritional deficiency and commonest cause of anaemia worldwide - about half of all anaemia; WHO estimates about 37-40% of pregnant women and 30% of non-pregnant women of reproductive age are anaemic; common in Bhutan in women and children", 1)],
       "Iron deficiency anaemia is anaemia - a haemoglobin concentration below the normal level for age, sex and physiological state (WHO: below 13 g/dL in men, 12 g/dL in non-pregnant women and 11 g/dL in pregnancy) - caused by a lack of iron for haemoglobin synthesis, after the body's iron stores are used up. The red cells are small (microcytic) and pale (hypochromic). It is the commonest nutritional deficiency and the commonest cause of anaemia in the world, accounting for about half of all anaemia. WHO estimates that about 37-40% of pregnant women, about 30% of non-pregnant women of reproductive age and about 40% of children under five are anaemic worldwide, with the highest burden in South Asia and Africa. Anaemia in women and young children is also a public health problem in Bhutan, which is why iron-folic acid is given in pregnancy and to adolescents."),
    it("5. What are the most common causes of IDA?", 5,
       [("Increased demand: pregnancy (especially multiple/ closely spaced, as Nim Dem's third pregnancy), lactation, infancy and adolescent growth spurt", 1.5),
        ("Blood loss: menorrhagia; GI bleeding - hookworm infestation, peptic ulcer, NSAIDs/ aspirin, haemorrhoids, GI cancer (main cause in men and post-menopausal women); haematuria, frequent blood donation", 1.5),
        ("Poor intake: vegetarian/ low-meat diet, poverty, tea with meals (tannins), phytates in cereals; prolonged milk feeding in infants", 1),
        ("Poor absorption: gastrectomy, achlorhydria/ PPIs, coeliac disease, H. pylori, chronic diarrhoea", 1)],
       "1. Increased demand: pregnancy (about 1000 mg of extra iron is needed over a pregnancy; repeated, closely spaced and multiple pregnancies, as in Nim Dem's third pregnancy), lactation, rapid growth in infancy and adolescence, and premature birth.\n2. Chronic blood loss (the most important cause in adults): heavy menstrual bleeding; gastrointestinal bleeding - hookworm and other worm infestations (common in rural areas), peptic ulcer, NSAID or aspirin use, oesophagitis, haemorrhoids, colorectal or gastric cancer (always look for this in men and post-menopausal women); haematuria; frequent blood donation; postpartum haemorrhage.\n3. Poor dietary intake: diets low in haem iron (little meat, fish or poultry - vegetarian diets), poverty and food insecurity, drinking tea or coffee with meals (tannins), phytates in cereals and calcium reducing absorption; prolonged exclusive milk feeding in infants.\n4. Poor absorption: after gastrectomy or bariatric surgery, achlorhydria (atrophic gastritis, long-term proton pump inhibitors), coeliac disease, Helicobacter pylori infection, inflammatory bowel disease and chronic diarrhoea."),
    it("6. What are the signs and symptoms of IDA?", 5,
       [("General symptoms of anaemia: fatigue, weakness, breathlessness on exertion, palpitations, light-headedness/ dizziness, headache, poor concentration, leg cramps, cold intolerance", 1.5),
        ("Specific symptoms: pica/ pagophagia (craving ice, earth, starch), sore tongue, dysphagia (Plummer-Vinson syndrome), restless legs, brittle hair, hair loss", 1.5),
        ("Signs: pallor of conjunctiva, palms, nail beds and gums; tachycardia, flow murmur, wide pulse pressure; heart failure/ oedema in severe cases", 1),
        ("Specific signs: koilonychia (spoon nails), angular stomatitis/ cheilitis, atrophic glossitis (smooth, sore, swollen tongue), brittle nails; Nim Dem shows tiredness, breathlessness, light-headedness, cramps, ice craving, sore swollen tongue, tachycardia, pallor", 1)],
       "Symptoms: due to anaemia - tiredness, weakness and easy fatigue, breathlessness on exertion, palpitations, light-headedness or dizziness, fainting, headache, poor concentration and work capacity, leg cramps, cold hands and feet, angina in older people; more specific to iron deficiency - pica (craving to eat non-food items such as earth or starch) and pagophagia (craving to crunch ice), sore or burning tongue, difficulty in swallowing from post-cricoid webs (Plummer-Vinson syndrome), restless legs, hair loss, irritability; in children - poor growth, poor school performance.\nSigns: pallor of the conjunctivae, tongue, gums, palms and nail beds; tachycardia, a soft systolic flow murmur and wide pulse pressure; in severe anaemia - oedema and signs of heart failure; specific signs - koilonychia (spoon-shaped, brittle nails), angular stomatitis/ cheilitis, atrophic glossitis (smooth, red, sore, swollen tongue), dry skin and thin brittle hair; rarely a palpable spleen.\nNim Dem shows easy fatigue, breathlessness on slight exertion, light-headedness, leg cramps, a craving for ice (pagophagia) and a sore, swollen tongue (glossitis), with tachycardia and pallor of gums and nail beds."),
    it("7. Why are women more prone to IDA than men?", 3,
       [("Monthly menstrual blood loss (about 15-20 mg iron per period; more with menorrhagia, IUCD)", 1),
        ("Pregnancy (about 1000 mg extra iron), childbirth/ postpartum bleeding and lactation; repeated, closely spaced pregnancies", 1),
        ("Smaller iron stores (about 300 mg vs 1000 mg in men) and often lower dietary iron intake (smaller meals, social/ cultural factors, poverty)", 1)],
       "1. Menstruation: each period loses about 30-40 mL of blood (about 15-20 mg of iron), so women of reproductive age need about 1.5-2 mg of absorbed iron a day against about 1 mg in men; heavy menstrual bleeding (fibroids, IUCD) increases the loss. 2. Pregnancy, childbirth and lactation: a pregnancy needs about 1000 mg of extra iron (fetus and placenta, increased red cell mass, blood loss at delivery), and lactation adds more; repeated and closely spaced pregnancies (like Nim Dem's third) give no time to rebuild stores. 3. Lower iron stores and intake: women have much smaller iron stores (about 300 mg against about 1000 mg in men) and often eat less food and less meat - because of smaller meals, dieting, poverty, or social customs where women eat last and least."),
    it("8. What are the red blood cell indices, and what tests are diagnostic for IDA?", 10,
       [("MCV = Hct (%) x 10 / RBC (millions/mm3) - normal 80-100 fL; low in IDA (microcytosis)", 1.5),
        ("MCH = Hb (g/dL) x 10 / RBC - normal 27-32 pg; low in IDA", 1.5),
        ("MCHC = Hb (g/dL) x 100 / Hct (%) - normal 32-36 g/dL; low in IDA (hypochromia); RDW raised (anisocytosis); Nim Dem: MCH about 20 pg and MCHC about 24 g/dL (low)", 2),
        ("Diagnostic tests: serum ferritin low (<15 µg/L; <30 in pregnancy) - the single best test; serum iron low, TIBC/ transferrin high, transferrin saturation <16%", 3),
        ("Blood smear microcytic hypochromic cells, pencil cells, target cells; reticulocyte count low; raised free erythrocyte protoporphyrin, raised soluble transferrin receptor; bone marrow absent stainable iron (gold standard, rarely needed); response to iron therapy; stool for occult blood/ ova", 2)],
       """Red blood cell indices describe the size and haemoglobin content of red cells:
- Mean corpuscular volume (MCV) - the average volume of a red cell = haematocrit (%) x 10 / RBC count (millions/mm3); normal 80-100 fL. Low (below 80 fL, microcytosis) in IDA.
- Mean corpuscular haemoglobin (MCH) - the average amount of Hb in a red cell = Hb (g/dL) x 10 / RBC count; normal 27-32 pg. Low in IDA.
- Mean corpuscular haemoglobin concentration (MCHC) - the Hb concentration in a given volume of red cells = Hb (g/dL) x 100 / haematocrit (%); normal 32-36 g/dL. Low (hypochromia) in IDA.
- Red cell distribution width (RDW) - variation in red cell size; raised in IDA (anisocytosis), normal in thalassaemia trait.
For Nim Dem: MCH = 7.1 x 10 / 3.5 = about 20 pg (low); MCHC = 7.1 x 100 / 30 = about 24 g/dL (low). (Note for the marker: the MCV calculated from the printed RBC count and haematocrit is about 86 fL, which is in the normal range although the table reports it as low; the printed haematocrit is also high for an Hb of 7.1 g/dL - accept answers that use the table's 'low' values.)
Tests diagnostic for IDA:
1. Serum ferritin - low (below 15 µg/L; below 30 µg/L is used in pregnancy and in many guidelines) is the single most useful test, showing depleted stores (it can be falsely normal in inflammation).
2. Serum iron low, total iron-binding capacity (transferrin) high, and transferrin saturation low (below 16%) - as in Nim Dem.
3. Peripheral blood smear: microcytic, hypochromic red cells with anisocytosis and poikilocytosis (pencil cells, target cells); platelets may be raised; reticulocyte count low for the degree of anaemia.
4. Raised free erythrocyte protoporphyrin/ zinc protoporphyrin and raised soluble transferrin receptor (helpful when inflammation is present).
5. Bone marrow aspirate stained with Perls' Prussian blue showing absent stainable iron - the gold standard, but rarely needed.
6. Therapeutic trial: a rise in reticulocytes within 7-10 days and in haemoglobin of about 1-2 g/dL in 3-4 weeks on iron confirms the diagnosis.
Tests for the cause: stool examination for hookworm ova and occult blood, and endoscopy where indicated; haemoglobin electrophoresis to exclude thalassaemia trait (a common differential for microcytosis)."""),
    it("9. How is IDA treated and prevented?", 10,
       [("Treat the cause: deworming (albendazole 400 mg single dose after the first trimester), treat bleeding/ menorrhagia, investigate GI loss", 1.5),
        ("Oral iron: ferrous sulphate 200 mg (65 mg elemental iron) once daily (or 100-200 mg elemental iron a day; WHO pregnancy 120 mg elemental + 0.4 mg folic acid), on an empty stomach/ with vitamin C, not with tea/ milk/ antacids; side effects - nausea, constipation, black stools", 2),
        ("Monitor: reticulocytes rise in 7-10 days, Hb about 1-2 g/dL per 3-4 weeks; continue for about 3 months after Hb normal to refill stores (check ferritin)", 1.5),
        ("Parenteral iron (iron sucrose, ferric carboxymaltose) if intolerant, poor absorption, non-adherent or late pregnancy with severe anaemia; blood transfusion for very severe anaemia (Hb <7 near term) or heart failure", 1.5),
        ("Prevention: iron-rich diet (meat, liver, fish, pulses, green leafy vegetables) with vitamin C, avoid tea with meals; routine iron-folic acid in pregnancy (WHO 30-60 mg elemental iron + 400 µg folic acid daily) and weekly IFA for adolescents; deworming; birth spacing/ family planning; delayed cord clamping; food fortification; malaria control; health education and screening of Hb in ANC", 3.5)],
       """Treatment:
1. Treat the underlying cause: deworming with albendazole 400 mg single dose (in pregnancy, after the first trimester); treat heavy menstrual bleeding, peptic ulcer, haemorrhoids; investigate GI blood loss in men and post-menopausal women.
2. Oral iron (first line): ferrous sulphate 200 mg tablet (65 mg elemental iron) once daily or on alternate days (alternate-day dosing may improve absorption), or ferrous fumarate/ gluconate; total 100-200 mg elemental iron a day in adults. WHO recommends, for anaemia in pregnancy, 120 mg elemental iron with 0.4 mg folic acid daily until Hb is normal, then the preventive dose. Take on an empty stomach or with orange juice/ vitamin C; avoid taking with tea, coffee, milk, calcium or antacids. Explain side effects - nausea, epigastric pain, constipation or diarrhoea, black stools - and that taking it with food can help tolerance.
3. Monitoring: reticulocytes rise within 7-10 days; Hb should rise by about 1-2 g/dL every 3-4 weeks (check Hb after 2-4 weeks); continue iron for about 3 months after Hb is normal to refill the stores (ferritin). Failure to respond suggests poor adherence, continuing blood loss, malabsorption or a wrong diagnosis.
4. Parenteral iron: iron sucrose or ferric carboxymaltose IV (or iron dextran with a test dose) when oral iron is not tolerated or not absorbed, adherence is poor, or in the late second/ third trimester with significant anaemia when a quick rise is needed.
5. Blood transfusion (packed red cells): only for very severe anaemia (e.g. Hb below 7 g/dL near term or in labour), heart failure, or ongoing bleeding.
6. In pregnancy also: plan delivery in a facility with blood available, active management of the third stage of labour to prevent PPH, and continue iron after delivery.
Prevention:
1. Diet: eat iron-rich foods - meat, liver, fish, eggs, pulses (lentils, beans), dark green leafy vegetables - with foods rich in vitamin C to improve absorption; avoid tea or coffee with meals.
2. Supplementation: daily iron-folic acid for all pregnant women (WHO: 30-60 mg elemental iron and 400 µg folic acid throughout pregnancy) and for 3 months after delivery; weekly iron-folic acid supplements for adolescent girls and women of reproductive age (school and community programmes); iron for low-birth-weight infants.
3. Deworming of school children and pregnant women (after the first trimester); improved sanitation, toilets and wearing shoes to prevent hookworm.
4. Birth spacing and family planning to allow stores to recover; delayed cord clamping (1-3 minutes) at birth to improve infant iron stores; exclusive breastfeeding then iron-rich complementary foods.
5. Fortification of staple foods (e.g. rice, flour, salt) with iron.
6. Screening for anaemia (Hb) at antenatal visits and in schools; health education through BHUs and village health workers; malaria control where relevant."""),
])
PATTERN = STANDARD
