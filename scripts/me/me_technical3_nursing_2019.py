"""ME Technical Paper III (Subject Specialisation Paper), Nursing, BCSE 2019 (exam held 13 October 2019) - real paper (PDF
sent by the founder). Standard pattern, same as the 2025 Nursing paper (the latest), so it is ADDED to the pattern. The
2019 layout already matches it (30 MCQ x 1, 4 SAQ x 5 with parts, Case I or II x 50): no marks changed. Case I has five
10-mark questions; Case II has six questions of 5/10/10/10/10/5 marks (= 50, kept as printed). No figures in this paper.
Repeats (already in the bank; recorded as 2019 appearances, not loaded again and not padded, so Part I has 26 MCQs here):
- MCQ 2 (primary prevention EXCEPT, hypertension screening) = Nursing 2020 MCQ 3, same question.
- MCQ 11 (BCG vaccine is a live attenuated vaccine) = the live 'BCG vaccine which is primarily used against tuberculosis
  is', same question.
- MCQ 15 (when the Apgar score is taken) = Nursing 2021 MCQ 6 / 2020 MCQ 9, same question.
- MCQ 20 (WHO hand hygiene with soap and water, 40-60 seconds) = the live 'According to WHO, the whole procedure of
  handwashing with soap and water should take about', same question.
Similar topics only (kept): MCQ 24 (transfusion reaction - stop the transfusion) beside the live 'blood transfusion ...
chills, fever and back pain' MCQ (a different stem); MCQ 29 (child's seizure) beside the 2025 seizure MCQ and the 2020 new
seizure MCQ; MCQ 10 (number of steps in the nursing process) beside the SAQ on the five phases; MCQ 8 (half-life) beside
the SAQ that asks to define half-life.
Replaced by new MCQs (marked new):
- 4 (nursing implementation in depression: 'express angry feelings within limits' is the old bank answer, but 'help to
  improve self-image' is also defensible - no single answer);
- 13 (primigravida, fully dilated, station 0, artificial rupture of membranes: cord prolapse is the bank answer, but with
  the head engaged at station 0 the risk is low and 'risk of infection' is also argued);
- 14 ('single most important monitoring criterion' for nosocomial infection: temperature and '>72 hours in hospital' both
  defended - no single answer);
- 18 (raising and lowering the head of the bed for an unconscious NG-fed patient: the stem does not support one rationale;
  lowering the head of an NG-fed patient increases aspiration risk);
- 22 (gate control theory: options b and c are both partly right wordings - no single answer);
- 28 (P wave: 'the time required for atrial depolarisation' and 'atrial depolarisation' are both correct descriptions);
- 30 (RDS 'caused by all EXCEPT': 'formation of surfactant' is the intended answer, but 'immaturity of the respiratory
  centre' is not a cause of RDS either (it causes apnoea of prematurity) - two answers).
Facts checked on the web (founder rule, 1 Dec 2026):
- MCQ 26 suction time: AARC Clinical Practice Guideline 'Artificial Airway Suctioning' (2022, and 2010) - each suction
  event under 15 seconds. https://www.aarc.org/wp-content/uploads/2022/10/cpg-artificial-airway-suctioning.pdf
- MCQ 12 activated charcoal: cyanide is poorly adsorbed (about 35 mg per gram of charcoal); carbamazepine, beta blockers
  and chloroquine are well adsorbed. Activated charcoal (medication), Wikipedia, and Drugs.com monograph 'Charcoal,
  Activated'. https://www.drugs.com/monograph/charcoal-activated.html - key kept (cyanide), but expert to check: some
  toxicology texts still allow charcoal in large cyanide ingestions, so 'must NOT' is strong wording.
- MCQ 5 newborn total lung capacity: plethysmography and post-mortem studies give about 40-47 ml/kg (roughly 140-170 ml
  for a term baby; e.g. Pediatric Research and JCI newborn lung-volume studies) - 150 ml is the only option in range.
  https://pmc.ncbi.nlm.nih.gov/articles/PMC10356594 - expert to check.
Small fixes to the printed wording: MCQ 1 'administrating Gentamycin' -> 'administering gentamicin', 'mucus membrane' ->
'mucous membranes'; MCQ 8 'means' -> 'mean'; MCQ 9 'Luteneizing' -> 'Luteinizing'; MCQ 10 'constitutes of' -> 'consists
of'; MCQ 16 'are block to' -> 'are blocks to'; MCQ 23 'Abruption placentae' -> 'Abruptio placentae'.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Nursing): BCSE 2019, batch 1"
GROUP_TAG = "nursing2019"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "nursing"
ADDS_TO_PAPER = True  # 2025 is the latest Nursing paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Nursing"

MCQ = r"""[
{
"n": 1,
"stem": "While administrating Gentamycin, the most common side effect patient needs to be aware of is",
"opts": [
"constipation.",
"insomnia.",
"dryness of mucus membrane.",
"nephrotoxicity."
]
},
{
"n": 2,
"stem": "All are examples of primary prevention of diseases, EXCEPT",
"opts": [
"Nutritional counselling.",
"Maintaining weight.",
"Hypertension screening.",
"Regular exercise program."
]
},
{
"n": 3,
"stem": "Heartburn and flatulence, which is common in the second trimester, are most likely the result of which of the following?",
"opts": [
"Increased plasma HCG levels.",
"Decreased gastric acidity.",
"Decreased intestinal motility.",
"Elevated estrogen level."
]
},
{
"n": 4,
"stem": "The nursing implementation for patient with depression is",
"opts": [
"encourage the patient to express angry feelings within appropriate limits.",
"provide information on how to improve the self-image.",
"form intimate relationship to orient the patient to reality.",
"discourage verbalization of feelings."
]
},
{
"n": 5,
"stem": "Total lung capacity in a newborn is",
"opts": [
"100 ml.",
"350 ml.",
"500 ml.",
"150 ml."
]
},
{
"n": 6,
"stem": "The nurse plays a key role by serving as change agent within the healthcare system as mentioned below, EXCEPT as",
"opts": [
"Educator",
"Researcher",
"Consumer",
"Leader"
]
},
{
"n": 7,
"stem": "Kernicterus, which may occur as a complication of jaundice, is a pathological condition of",
"opts": [
"Liver",
"Brain",
"Kidney",
"Heart"
]
},
{
"n": 8,
"stem": "What does half-life of the drug means?",
"opts": [
"The expiry date of the drug is half way.",
"The effect of medicine when taken under dose.",
"The time it takes for a medication to lose half of its pharmacologic effect.",
"None of the above."
]
},
{
"n": 9,
"stem": "Which is the hormone responsible for the development of ovum during the menstrual cycle?",
"opts": [
"Follicle stimulating hormone",
"Estrogen",
"Progesterone",
"Luteneizing hormone"
]
},
{
"n": 10,
"stem": "Nursing process constitutes of",
"opts": [
"3 steps",
"4 steps",
"5 steps",
"6 steps"
]
},
{
"n": 11,
"stem": "BCG vaccine which is primarily used against tuberculosis is",
"opts": [
"killed vaccine.",
"toxoid.",
"immunoglobulin.",
"live attenuated vaccine."
]
},
{
"n": 12,
"stem": "You are posted in emergency unit in a district hospital and a patient is brought in to treat for overdose of oral ingestion of poison and the doctor advised you to prepare activated charcoal. As a clinical nurse, what type of oral ingestion of poison you should be aware of, that must NOT be treated with activated charcoal?",
"opts": [
"Cyanide",
"Carbamazepine",
"Beta Blockers",
"Chloroquine"
]
},
{
"n": 13,
"stem": "Karma, a 32 year old primigravida at 39-40 weeks’ gestation was admitted to the labour room due to hypogastric and lumbo-sacral pains. Internal examination revealed a fully dilated, fully effaced cervix, Station at 0. She was immediately transferred to a delivery table and artificial rupture of membrane was done. Which of the following nursing diagnoses is the priority?",
"opts": [
"Potential for injury related to prolapse cord.",
"High risk for infection related to membrane rupture.",
"Alteration in comfort related to increasing strength of uterine contraction.",
"Anxiety related to unfamiliar procedure."
]
},
{
"n": 14,
"stem": "What is the single most important infection control monitoring criterion for nosocomial infections?",
"opts": [
"Complete Blood Count Parameters.",
"Temperature assessment.",
"Urine analysis.",
"Admission in the hospital for more than 72 hours."
]
},
{
"n": 15,
"stem": "A male baby was delivered spontaneously following a term pregnancy. APGAR scores are 8 and 9 respectively. When is the APGAR score taken?",
"opts": [
"Immediately after birth and at 30 minutes after birth.",
"At 5 minutes after birth and at 30 minutes after birth.",
"At 1 minute after birth and at 5 minutes after birth.",
"Immediately after birth and at 5 minutes after birth."
]
},
{
"n": 16,
"stem": "All of the following components are block to Therapeutic communication techniques EXCEPT",
"opts": [
"Restatement",
"Assumption",
"Social Response",
"Giving Advice"
]
},
{
"n": 17,
"stem": "When talking with a pregnant client who is experiencing aching swollen leg veins, the nurse would explain that this is most probably the result of which of the following?",
"opts": [
"Thrombophlebitis.",
"Pregnancy induced hypertension.",
"Pressure on blood vessels from the enlarging uterus.",
"The force of gravity pulling down the uterus."
]
},
{
"n": 18,
"stem": "Ap Nado was admitted to Medical Ward unconscious and he was on Nasogastric (NG) feeding for the last 15 days. The assigned clinical nurse raises and lowers the head of the bed several times during the shift. What is the rationale behind this nursing care?",
"opts": [
"Minimizing orthostatic hypotension.",
"Preventing aspirate pneumonia.",
"Preventing pressure ulcer.",
"All of the above."
]
},
{
"n": 19,
"stem": "Which of the following is TRUE regarding the fontanels of the newborn?",
"opts": [
"The anterior is triangular shaped; the posterior is diamond shaped.",
"The posterior closes at 18 months; the anterior closes at 8 to 12 weeks.",
"The anterior is large in size when compared to the posterior fontanel.",
"The anterior is bulging; the posterior appears sunken."
]
},
{
"n": 20,
"stem": "According to WHO, the entire procedure for hand hygiene technique with soap and water should take",
"opts": [
"20 to 30 seconds.",
"40 to 60 seconds.",
"30 to 40 seconds.",
"60 to 120 seconds."
]
},
{
"n": 21,
"stem": "Which of the following describes the Babinski reflex in a newborn?",
"opts": [
"The newborn’s toes will hyperextend and fan apart from dorsiflexion of the big toe when one side of foot is stroked upward from the ball of the heel and across the ball of the foot.",
"The newborn abducts and flexes all extremities and may begin to cry when exposed to sudden movement or loud noise.",
"The newborn turns the head in the direction of stimulus, opens the mouth, and begins to suck when cheek, lip, or corner of mouth is touched.",
"The newborn will attempt to crawl forward with both arms and legs when he is placed on his abdomen on a flat surface."
]
},
{
"n": 22,
"stem": "The gate control theory states that the actual existence and intensity of the pain experience depends on",
"opts": [
"certain pain receptors are stimulated by specific type of sensory stimuli.",
"particular transmission of neurological impulses that reach the conscious level.",
"certain pattern of nerve impulses in the dorsal horn of the spinal cord.",
"intense receptor stimulation that is coded in the central nervous system."
]
},
{
"n": 23,
"stem": "Which of the following is described as premature separation of a normally implanted placenta during the second half of pregnancy, usually with severe hemorrhage?",
"opts": [
"Placenta previa",
"Ectopic pregnancy",
"Incompetent cervix",
"Abruption placentae"
]
},
{
"n": 24,
"stem": "During blood transfusion, if a patient shows sign and symptoms of blood reaction, what is the immediate nursing intervention?",
"opts": [
"Stop transfusion.",
"Send the blood bag to the blood bank.",
"Consult the treating doctor.",
"Monitor vital signs and document in the record chart."
]
},
{
"n": 25,
"stem": "A child who has received an immunization for diphtheria, tetanus, and pertussis develops swelling at the injection site, tenderness, low-grade fever, and malaise. The nurse informs the child's parents that",
"opts": [
"they should delay future immunizations until seen by an allergist.",
"this is a mild reaction and teach them how to manage it.",
"this is a severe reaction and that they should bring the child to the emergency room.",
"this is an appropriate reaction and they need not do anything."
]
},
{
"n": 26,
"stem": "To prevent hypoxemic complications induced by suctioning, a patient should not be suctioned more than",
"opts": [
"10 seconds",
"15 seconds",
"30 seconds",
"60 seconds"
]
},
{
"n": 27,
"stem": "The nurse leads an adolescent health information group, which often expands into other areas of discussion. She knows that these youths are trying to find out “who they are,” and discussion often focuses on which directions they want to take in school and life, as well as peer relationships. According to Erikson, this stage is known as",
"opts": [
"adolescent rebellion.",
"career experimentation.",
"relationship testing.",
"identity vs. role confusion."
]
},
{
"n": 28,
"stem": "The electrocardiogram (ECG) is used to detect abnormalities associated with the conduction system of the heart. In the ECG tracing P wave represents",
"opts": [
"the time required for atrial depolarization.",
"ventricles depolarization (contraction of ventricles).",
"atrial depolarization (contraction of both atria).",
"time required for ventricular depolarization."
]
},
{
"n": 29,
"stem": "The nurse answers a call bell and finds a frightened mother whose child is having a seizure. Which of following actions should the nurse take?",
"opts": [
"Insert a padded tongue blade in the patient’s mouth to prevent the child from swallowing or choking on his tongue.",
"The nurse should help the mother restrain the child to prevent him from injuring himself.",
"The nurse should call the operator to page for seizure assistance.",
"The nurse should clear the area and position the client safely."
]
},
{
"n": 30,
"stem": "Respiratory Distress Syndrome is a disease of preterm infant which is caused due to all of the following EXCEPT",
"opts": [
"Atelectasis of alveoli",
"Immaturity of respiratory center",
"Formation of surfactant substances",
"Hypoxia"
]
}
]
"""
FIX = {
    1: {"stem": "While administering gentamicin, the most common side effect the patient needs to be aware of is",
        "opts": ["constipation.", "insomnia.", "dryness of mucous membranes.", "nephrotoxicity."]},
    8: {"stem": "What does half-life of the drug mean?"},
    9: {"opts": ["Follicle stimulating hormone", "Estrogen", "Progesterone", "Luteinizing hormone"]},
    10: {"stem": "Nursing process consists of"},
    16: {"stem": "All of the following components are blocks to therapeutic communication techniques EXCEPT"},
    23: {"opts": ["Placenta previa", "Ectopic pregnancy", "Incompetent cervix", "Abruptio placentae"]},
}
KEY = {
    1: ("d", "Aminoglycosides such as gentamicin are nephrotoxic (and ototoxic): urine output, creatinine and drug levels are monitored and the patient reports less urine, tinnitus or hearing loss."),
    3: ("c", "Progesterone relaxes smooth muscle, so gastric emptying and intestinal motility slow; with the enlarging uterus this causes heartburn (reflux) and flatulence."),
    5: ("d", "A term newborn's total lung capacity is about 150-160 ml (about 40-47 ml/kg); 350-500 ml is far too large."),
    6: ("c", "As change agents nurses act as educators, researchers and leaders; 'consumer' is not a change-agent role of the nurse."),
    7: ("b", "Kernicterus is bilirubin encephalopathy: unconjugated bilirubin crosses the blood-brain barrier and stains and damages the basal ganglia and brainstem nuclei."),
    8: ("c", "Half-life is the time for the plasma concentration (and so the effect) of a drug to fall by half; it decides the dosing interval."),
    9: ("a", "Follicle stimulating hormone (FSH) from the anterior pituitary stimulates the growth and maturation of the ovarian follicle containing the ovum; LH triggers ovulation."),
    10: ("c", "The nursing process has five steps: assessment, nursing diagnosis, planning, implementation and evaluation (ADPIE)."),
    12: ("a", "Cyanide is poorly adsorbed by activated charcoal (like alcohols, iron, lithium, acids and alkalis); carbamazepine, beta blockers and chloroquine are well adsorbed. Cyanide poisoning is treated with oxygen and specific antidotes (hydroxocobalamin)."),
    16: ("a", "Restatement (repeating the main idea) is a therapeutic technique; assumptions, social (superficial) responses and giving advice block therapeutic communication."),
    17: ("c", "The enlarging uterus presses on the pelvic veins and impedes venous return from the legs, causing aching, swollen (varicose) leg veins; progesterone also relaxes vein walls."),
    19: ("c", "The anterior fontanelle (diamond-shaped, closes at 12-18 months) is larger than the posterior (triangular, closes by about 2-3 months); a normal fontanelle is flat, not bulging or sunken."),
    21: ("a", "Babinski reflex: stroking the sole from the heel along the outer side and across the ball of the foot makes the big toe dorsiflex and the other toes fan out; it is normal until about 1-2 years. (b) is the Moro reflex, (c) rooting, (d) crawling."),
    23: ("d", "Abruptio placentae is premature separation of a normally implanted placenta after 20 weeks, often with painful bleeding and a hard, tender uterus; placenta praevia is an abnormally low-lying placenta with painless bleeding."),
    24: ("a", "At the first sign of a reaction the transfusion is stopped at once (keep the IV line open with normal saline), then the doctor is informed, vital signs monitored and the bag and set returned to the blood bank."),
    25: ("b", "Local swelling, tenderness, low-grade fever and malaise after DTP are common mild reactions: parents are taught to give paracetamol, apply a cool compress and watch for severe signs; immunization continues."),
    26: ("b", "Each suction pass should last no more than about 15 seconds (AARC guideline: under 15 s) to limit hypoxaemia; pre-oxygenate and allow recovery between passes."),
    27: ("d", "Erikson's stage of adolescence (about 12-18 years) is identity versus role confusion: young people explore who they are, their goals and relationships."),
    29: ("d", "During a seizure the nurse clears the area, protects the head and places the child safely (on the side when possible); nothing is put in the mouth and the child is not restrained."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "When planning care for a patient admitted with severe depression, which nursing action is the PRIORITY?",
            ["Encourage the patient to join group activities at once", "Assess the patient's risk of suicide and keep the environment safe", "Teach the patient about the side effects of antidepressants", "Allow the patient to stay in bed as long as he wishes"], "b",
            "Safety comes first: a severely depressed patient may harm himself, so suicide risk is asked about directly and assessed, and the environment made safe; other care follows."),
    new_mcq(2, T, "Immediately after the membranes rupture during labour (spontaneously or artificially), the nurse's FIRST action is to",
            ["Check the fetal heart rate", "Give the woman a full bed bath", "Start oxytocin infusion", "Ask the woman to push"], "a",
            "The fetal heart rate is checked at once (and the liquor's colour and amount noted) because cord prolapse or compression can follow rupture of the membranes."),
    new_mcq(3, T, "An infection is usually classified as healthcare-associated (nosocomial) when it",
            ["Was present or incubating at the time of admission", "Appears 48 hours or more after admission and was not incubating on admission", "Occurs only in the intensive care unit", "Is caused only by viruses"], "b",
            "A healthcare-associated infection is one acquired in the facility: not present or incubating on admission and usually appearing 48 hours or more after admission (or soon after discharge)."),
    new_mcq(4, T, "To reduce the risk of aspiration in a patient receiving continuous nasogastric tube feeding, the head of the bed should be kept raised to at least",
            ["0 degrees (flat)", "15 degrees", "30-45 degrees", "Only during the night"], "c",
            "Keeping the head of the bed at 30-45 degrees during feeding (and for about an hour after an intermittent feed) reduces reflux and aspiration pneumonia."),
    new_mcq(5, T, "According to the gate control theory of pain, rubbing or massaging a painful area reduces pain because",
            ["It destroys the pain receptors in the skin", "Stimulation of large-diameter touch fibres closes the 'gate' in the dorsal horn of the spinal cord", "It increases the speed of the pain impulses", "It blocks pain fibres in the cerebral cortex only"], "b",
            "Melzack and Wall: large A-beta (touch, pressure) fibres activate inhibitory interneurons in the substantia gelatinosa of the dorsal horn, closing the gate to impulses from small pain fibres."),
    new_mcq(6, T, "On the electrocardiogram, the QRS complex represents",
            ["Atrial depolarisation", "Ventricular depolarisation", "Ventricular repolarisation", "The resting phase of the heart"], "b",
            "P wave = atrial depolarisation; QRS complex = ventricular depolarisation (atrial repolarisation is hidden in it); T wave = ventricular repolarisation."),
    new_mcq(7, T, "Respiratory distress syndrome (hyaline membrane disease) in a preterm newborn is mainly caused by",
            ["Excess surfactant in the alveoli", "Deficiency of surfactant because of immature lungs", "Aspiration of meconium", "Congenital heart disease"], "b",
            "Immature type II pneumocytes produce too little surfactant, so the alveoli collapse (atelectasis), causing hypoxia; antenatal corticosteroids and surfactant therapy reduce it."),
    saq(1, T, """The global incidence of Dengue has grown dramatically in recent decades and half of the world’s population is now at risk. It is a mosquito-borne viral infection with flu like symptoms and occasionally develops into a potentially lethal complication called severe dengue.
a) How is the virus transmitted to humans? (2 marks)
b) What are the common signs and symptoms of Dengue? (2 marks)
c) How can a hospital nurse assist in the treatment when a patient with dengue infection is admitted? (1 mark)""",
        [("a) Through the bite of an infected female Aedes mosquito (mainly Aedes aegypti, also Aedes albopictus), a day-time biter (1); the mosquito becomes infected by biting a person with dengue virus in the blood (viraemia) and after about 8-12 days can transmit it; not spread person to person (rarely by transfusion, transplant or mother to baby) (1)", 2),
         ("b) Any four (0.5 each): sudden high fever; severe headache and pain behind the eyes; muscle and joint pain ('break-bone fever'); nausea and vomiting; skin rash; swollen glands; mild bleeding (gums, nose, petechiae); warning signs - severe abdominal pain, persistent vomiting, bleeding, lethargy", 2),
         ("c) Any two (0.5 each): monitor vital signs, fluid intake/output and warning signs (falling platelets, rising haematocrit, shock); give fluids as prescribed and encourage oral fluids; paracetamol for fever - avoid aspirin/ NSAIDs; rest, tepid sponging; mosquito net to prevent spread; report bleeding", 1)],
        """a) Dengue virus is transmitted to humans through the bite of an infected female Aedes mosquito, mainly Aedes aegypti (also Aedes albopictus), which bites mostly in the daytime and breeds in clean stored water. A mosquito becomes infected when it bites a person who has the virus in the blood; after an incubation period of about 8-12 days in the mosquito it can pass the virus on for the rest of its life. Dengue does not spread directly from person to person (rare routes are blood transfusion, organ transplant and mother to baby).
b) Common signs and symptoms appear 4-10 days after the bite: sudden high fever (about 40 °C); severe headache and pain behind the eyes; severe muscle and joint pain ('break-bone fever'); nausea and vomiting; a skin rash; swollen glands; and mild bleeding such as gum or nose bleeding and petechiae. Warning signs of severe dengue (usually when the fever falls) are severe abdominal pain, persistent vomiting, rapid breathing, bleeding gums, fatigue and restlessness, and blood in vomit.
c) The nurse monitors temperature, pulse, blood pressure, fluid intake and output and watches for warning signs (falling platelet count, rising haematocrit, signs of shock or bleeding) and reports them at once; gives intravenous fluids as prescribed and encourages oral fluids; gives paracetamol for fever and avoids aspirin and other NSAIDs; encourages rest and tepid sponging; and nurses the patient under a mosquito net to prevent further spread."""),
    saq(2, T, "Discuss the values of play to the preschoolers. (5 marks)",
        [("Physical/ motor development: running, climbing, ball games build gross motor skills; drawing, puzzles, building blocks build fine motor skills and coordination", 1),
         ("Intellectual/ cognitive development: learns colours, shapes, sizes, numbers; problem-solving, imagination and creativity; language and vocabulary grow through talking in play", 1),
         ("Social development: cooperative/ associative play teaches sharing, taking turns, rules, making friends; learns roles (pretend play of parents, doctor, teacher)", 1),
         ("Emotional development: expresses feelings, fears and tension; builds self-confidence and sense of achievement (initiative vs guilt); creativity and self-expression", 1),
         ("Moral and therapeutic value: learns right and wrong, honesty, fair play; in hospital, therapeutic play reduces fear and helps the child understand procedures; nurse uses play to assess and prepare the child", 1)],
        """Play is the 'work' of the preschool child (3-6 years) and has many values.
Physical value: active play such as running, jumping, climbing and ball games develops the large muscles, balance and coordination, while drawing, colouring, puzzles and building blocks develop fine motor skills and hand-eye coordination; play also uses energy and promotes sleep and appetite.
Intellectual value: through play the child explores and learns colours, shapes, sizes, textures and numbers, develops problem-solving, memory, imagination and creativity, and builds language as he talks and sings with others.
Social value: preschoolers enjoy associative and cooperative play, through which they learn to share, take turns, follow rules, make friends and cooperate; in pretend play they act out adult roles (mother, doctor, teacher) and learn about the society around them.
Emotional value: play lets the child express feelings, release tension and work through fears; success in play builds self-confidence and a sense of initiative (Erikson's initiative versus guilt).
Moral and therapeutic value: in games the child learns right and wrong, honesty and fair play. In hospital, therapeutic play (doll play, medical play kits) reduces fear and anxiety, helps the child understand and cope with procedures and lets the nurse assess the child's feelings and development."""),
    saq(3, T, """Loss is part of the experience of dying, both for the individual as well as for the family members and significant others. In relation to end of life care answer the following questions.
a) What are the stages of grief? (2 marks)
b) State one nursing diagnosis which is appropriate in a care plan when a patient is in the process of dying. (1 mark)
c) What are the core principles of end of life care? (2 marks)""",
        [("a) Kubler-Ross's five stages (0.4 each): denial, anger, bargaining, depression, acceptance", 2),
         ("b) Any one appropriate diagnosis, e.g. anticipatory grieving related to impending death; death anxiety related to the unknown; acute/ chronic pain related to disease; ineffective breathing pattern; risk of impaired skin integrity related to immobility; spiritual distress", 1),
         ("c) Any four (0.5 each): relief of pain and other symptoms (comfort); respect for dignity, values, culture and religious wishes; patient's autonomy and choices (advance wishes, place of death); honest, sensitive communication; holistic care - physical, psychological, social, spiritual; support for the family including bereavement; team approach and continuity of care; neither hastening nor postponing death", 2)],
        """a) Elisabeth Kubler-Ross described five stages of grief: denial ('this cannot be happening to me'), anger ('why me?'), bargaining (trying to make a deal for more time), depression (sadness and withdrawal as the loss is felt) and acceptance (coming to terms with the loss). People do not always pass through them in order and may move back and forth.
b) Anticipatory grieving related to the expected loss of life, as shown by expressions of sadness and distress (other suitable diagnoses: death anxiety, acute pain, ineffective breathing pattern, spiritual distress).
c) The core principles of end-of-life (palliative) care are: relief of pain and other distressing symptoms so the patient is comfortable; respect for the patient's dignity, values, culture and religious and spiritual wishes; respect for the patient's autonomy and choices, including advance wishes and where to die; honest, sensitive and timely communication with the patient and family; holistic care that meets physical, psychological, social and spiritual needs; support for the family during the illness and in bereavement; a coordinated team approach; and care that neither hastens nor postpones death."""),
    saq(4, T, """Define the following:
a) Tetralogy of fallot. (2 marks)
b) Infantile autism. (3 marks)""",
        [("a) A congenital (cyanotic) heart defect with four features (0.5 each): ventricular septal defect; pulmonary (right ventricular outflow) stenosis; overriding aorta; right ventricular hypertrophy", 2),
         ("b) A neurodevelopmental disorder appearing in early childhood, usually before 3 years (autism spectrum disorder) (1); persistent problems in social interaction and communication - poor eye contact, delayed or absent speech, does not respond to name (1); restricted, repetitive behaviour and interests - rocking, hand-flapping, insistence on sameness, unusual reactions to sounds/ touch (1)", 3)],
        """a) Tetralogy of Fallot is a congenital cyanotic heart disease made up of four defects: a ventricular septal defect, pulmonary stenosis (obstruction of the right ventricular outflow), an overriding aorta (the aorta sits over the VSD and receives blood from both ventricles) and right ventricular hypertrophy. Deoxygenated blood is shunted from right to left, causing cyanosis, 'tet spells' and squatting in children.
b) Infantile autism (now part of autism spectrum disorder) is a lifelong neurodevelopmental disorder that begins in early childhood, usually noticed before 3 years of age. It is marked by persistent difficulties in social interaction and communication (poor eye contact, little interest in people, not responding to their name, delayed or absent or unusual speech such as echolalia) and by restricted, repetitive patterns of behaviour and interests (rocking, hand-flapping, strict routines and distress at change, intense interest in particular objects, unusual responses to sound, light or touch). Intellectual ability varies."""),
]
C1 = """Case I
Ms. Peldon (22 years) was referred to the hospital from BHU with severe lower abdomen pain, nausea and vomiting since a night ago. The treating doctor diagnosed acute appendicitis after ultrasound report and planned for appendectomy the next day. The patient was admitted to surgical ward. The admitting nurse observed Ms. Peldon was restless and asked lots of questions. Her vital signs were in normal range with slightly raised temperature. Since the patient was unmarried she was accompanied by her aunt who stays at Thimphu.
After surgery the patient was treated with:
- Tab Paracetamol 500 mg 3 times a day for three days
- Tab Ibuprofen 400 mg 3 times a day for three days
- Inj. Ampicillin 1 gm 4 times a day for 7 days
- Inj. Ranitidine 50 mg 2 times a day
- Removal of suture after 7 days
Doctor planned to discharge patient after 3 days if there are no post-surgery complications."""
C2 = """Case II
An 11-year-old boy presents to the emergency department with a 3-day history of nausea, anorexia, weakness, abdominal pain, diarrhea, and an episode of vomiting. He has no history of fever, respiratory or urinary symptoms, or use of laxatives or diuretics or any other illness.
Physical examination reveals a thinly built boy with signs of dehydration and generalized skin hyperpigmentation, especially noticed on the extensor surfaces of the fingers of both hands. He is afebrile, with capillary refill time of 2.5 seconds, blood pressure of 94/68 mm Hg, and a heart rate of 116 beats/min. His weight is 32 kg (weight loss of 6% in the previous 3 days). Findings on the rest of the physical examination are normal."""
Q += case("nursing2019", 1, T, C1, items=[
    ("1. If you are the assigned nurse, how are you going to provide health education in relation to indication, contra-indications, cautions, side effects and how to take Ibuprofen to Ms. Peldon? Prepare one expected outcome/goal and nursing diagnosis with independent nursing implementations.", 10,
     [("Health education on ibuprofen: indication (NSAID - post-operative pain, inflammation, fever); contraindications (peptic ulcer/ GI bleeding, allergy to aspirin/ NSAIDs or asthma triggered by them, severe kidney/ liver/ heart failure, late pregnancy); cautions (asthma, kidney disease, hypertension, other NSAIDs/ anticoagulants, alcohol); side effects (dyspepsia, nausea, gastric pain, GI bleeding - black stools, rash, fluid retention); how to take (400 mg three times a day with or after food and a full glass of water, do not crush/ exceed dose, report side effects)", 5),
      ("Nursing diagnosis, e.g. acute pain related to surgical incision / deficient knowledge about medicines, with a measurable goal (e.g. pain score below 3/10 within 24 h; patient states correct use of ibuprofen before discharge)", 2),
      ("Independent nursing implementations (any three): assess pain with a scale regularly; position of comfort, splint the wound when coughing; relaxation, diversion, deep breathing; give drugs on time and check effect; teach-back of drug knowledge; calm environment, rest; evaluate", 3)],
     """Health education on ibuprofen (in simple language, with her aunt present, checking her understanding by teach-back):
Indication: ibuprofen is a non-steroidal anti-inflammatory drug (NSAID) given to relieve pain and inflammation after her operation (it also lowers fever); it works with the paracetamol.
Contraindications: it must not be taken by people with a stomach or duodenal ulcer or bleeding from the gut, allergy to ibuprofen, aspirin or other NSAIDs (including asthma triggered by them), severe kidney, liver or heart failure, or in late pregnancy - so she should tell us if any of these apply.
Cautions: care in asthma, kidney disease, high blood pressure, and when taking other NSAIDs, steroids or blood thinners; avoid alcohol.
Side effects: indigestion, nausea, heartburn or stomach pain; rarely bleeding from the stomach (black stools or vomiting blood), rash, swelling or wheeze - she should report these at once.
How to take it: one 400 mg tablet three times a day for three days, taken with or just after food and a full glass of water, at regular times; not to take extra doses or other pain killers containing NSAIDs; finish the course as prescribed.
Nursing diagnosis: acute pain related to the surgical incision, as shown by facial grimacing and a pain score of 6/10.
Expected outcome/goal: Ms. Peldon will report a pain score of 3/10 or less within 24 hours and will be able to move, cough and walk with little discomfort; she will also correctly state how to take ibuprofen before discharge.
Independent nursing implementations: assess pain (site, type, score 0-10) every 4 hours and after giving analgesics; place her in a comfortable position (semi-Fowler's) and teach her to support the wound with a pillow when coughing or moving; teach relaxation, deep breathing and diversion (music, talking); give the prescribed analgesics on time and record their effect; keep a calm, quiet environment and plan rest; encourage early, gradual mobilisation; evaluate pain relief and the goal and record."""),
    ("2. What are the components of pre-operative nursing assessment? Prepare two nursing care process for Ms. Peldon as pre-operative intervention in surgical ward.", 10,
     [("Components of pre-operative assessment (any eight, 0.5 each): health history - present illness, past medical/ surgical/ anaesthetic history; allergies; current medicines; physical examination and vital signs, height/ weight; nutritional and hydration status (vomiting, NPO); cardiovascular and respiratory status; renal/ elimination; investigations (CBC, blood group and crossmatch, urine, ultrasound, pregnancy test in women); psychological status - anxiety, knowledge; social support/ family; consent; risk assessment (bleeding, DVT, infection)", 4),
      ("Care plan 1 (e.g. anxiety related to surgery and unfamiliar environment, shown by restlessness and many questions): goal, interventions (explain procedure, answer questions, involve aunt, relaxation), rationale, evaluation", 3),
      ("Care plan 2 (e.g. acute pain related to inflamed appendix / risk of fluid volume deficit related to vomiting and NPO / hyperthermia): goal, interventions (assess pain, position, analgesia as ordered - no heat pad, no enema; IV fluids, intake-output; NPO; vital signs to detect perforation), rationale, evaluation", 3)],
     """Components of the pre-operative nursing assessment: a health history (present complaint, past medical and surgical history, previous anaesthesia and reactions); allergies (drugs, latex, food); current medicines; vital signs, weight and height; nutritional and hydration status (vomiting, intake, time of last meal - nil by mouth); cardiovascular, respiratory, renal and neurological status; elimination; skin condition; the results of investigations (complete blood count, blood grouping and cross-match, urine, ultrasound, urine pregnancy test in a woman of child-bearing age); the patient's psychological state, fears and knowledge of the operation; family and social support; informed consent; and risks such as infection, bleeding and venous thrombosis.
Nursing care process 1
Assessment: Ms. Peldon is restless and asks many questions about the operation.
Nursing diagnosis: anxiety related to the planned surgery and unfamiliar hospital surroundings, as shown by restlessness and frequent questions.
Goal: she will say she feels less anxious and appear calm before going to theatre.
Interventions with rationale: establish rapport and listen to her worries (builds trust); explain in simple words what will happen before, during and after surgery and answer her questions honestly (knowledge reduces fear of the unknown); allow her aunt to stay with her (family support); teach deep breathing and relaxation (reduces tension); keep the environment calm; inform the doctor or anaesthetist of unresolved fears.
Evaluation: she is calm, can describe what will happen and goes to theatre without distress.
Nursing care process 2
Assessment: severe lower abdominal pain, nausea, vomiting, slight fever.
Nursing diagnosis: acute pain related to inflammation of the appendix, as shown by her complaint of severe pain.
Goal: her pain will be reduced to a tolerable level (3/10 or less) before surgery.
Interventions with rationale: assess pain with a pain scale and watch for sudden relief followed by worsening, rigidity or high fever (signs of perforation); position her in semi-Fowler's or with knees flexed (reduces tension on the abdomen); keep her nil by mouth as ordered and give intravenous fluids, recording intake and output (vomiting and NPO risk dehydration); give prescribed analgesics, antiemetics and antibiotics; do not apply heat or give enemas or laxatives (may cause rupture); monitor vital signs.
Evaluation: pain score falls, vital signs are stable and there are no signs of perforation."""),
    ("3. State three pre-operative teachings with rationale to prevent post-operative complications.", 10,
     [("Teaching 1: deep breathing, coughing (with wound splinting) and incentive spirometry - rationale: expands the lungs, clears secretions, prevents atelectasis and pneumonia", 3.5),
      ("Teaching 2: leg and foot exercises (ankle pumps, circles, knee bending) and early ambulation/ turning in bed - rationale: improves venous return, prevents DVT and pulmonary embolism, prevents pressure injury, helps bowel function", 3.5),
      ("Teaching 3: pain control - report pain early, use of pain scale, analgesia, splinting (or other valid teaching: wound care and hand hygiene to prevent infection; nil by mouth before surgery to prevent aspiration) - rationale: controlled pain allows breathing, moving and coughing; reduces complications", 3)],
     """1. Deep breathing, coughing and use of an incentive spirometer: before surgery Ms. Peldon is taught to breathe in slowly and deeply through the nose, hold for a few seconds and breathe out through the mouth, 5-10 times every hour while awake, and then to cough while supporting the wound with a pillow or her hands. Rationale: anaesthesia, pain and lying in bed cause shallow breathing and retained secretions; deep breathing and coughing expand the alveoli and clear secretions, preventing atelectasis and pneumonia, and splinting reduces pain on coughing.
2. Leg exercises, turning and early ambulation: she is taught ankle pumping, foot circles and knee bending every hour, turning from side to side, and to sit up and walk with help as soon as allowed (usually the same day or the next morning). Rationale: movement keeps blood flowing in the leg veins and prevents venous stasis, deep vein thrombosis and pulmonary embolism; it also prevents pressure injury, improves lung expansion and helps bowel movement return, preventing paralytic ileus and constipation.
3. Pain management: she is taught to use a 0-10 pain scale, to report pain early rather than waiting until it is severe, how her pain medicines will be given, and non-drug methods (splinting the wound, positioning, relaxation). Rationale: well-controlled pain lets her breathe deeply, cough and walk, which prevents respiratory and circulatory complications and speeds recovery.
(Other valid teachings: wound care and hand hygiene, not touching the dressing, to prevent wound infection; fasting before surgery to prevent aspiration.)"""),
    ("4. Prepare three nursing care process for Ms. Peldon as post-operative nursing interventions in surgical ward.", 10,
     [("Care plan 1: acute pain related to surgical incision - goal, interventions (pain assessment, positioning, splinting, prescribed analgesics paracetamol/ ibuprofen, relaxation), evaluation", 3.5),
      ("Care plan 2: risk for infection related to surgical wound/ invasive lines - goal, interventions (aseptic dressing, hand hygiene, observe wound for redness/ discharge, temperature, IV ampicillin on time, nutrition, suture removal day 7), evaluation", 3.5),
      ("Care plan 3 (any valid): risk of ineffective airway clearance/ breathing pattern after anaesthesia; risk of fluid volume deficit; impaired physical mobility; risk of constipation/ ileus; deficient knowledge - goal, interventions, evaluation", 3)],
     """Nursing care process 1
Nursing diagnosis: acute pain related to the surgical incision, as shown by the patient's report of pain 6/10 and guarding of the wound.
Goal: the pain will be reduced to 3/10 or less within 24 hours and she will move and cough with little discomfort.
Interventions: assess pain regularly with a pain scale; place her in a comfortable semi-Fowler's position; teach her to splint the wound when coughing or moving; give paracetamol and ibuprofen (with food) on time as prescribed and record their effect; use relaxation and diversion; plan care to allow rest.
Evaluation: she reports pain 2-3/10 and walks and coughs comfortably.
Nursing care process 2
Nursing diagnosis: risk for infection related to the surgical wound and intravenous line.
Goal: she will remain free from infection - afebrile, wound clean and healing, until suture removal on day 7.
Interventions: wash hands before and after care; inspect the wound and IV site daily for redness, swelling, heat, pain or discharge; change dressings with aseptic technique; check temperature 4-hourly; give injection ampicillin 1 g six-hourly on time and complete the course; encourage a protein-rich diet and fluids once allowed; teach her not to touch the wound; remove the sutures on day 7 as ordered.
Evaluation: temperature normal, wound clean and dry, no signs of infection.
Nursing care process 3
Nursing diagnosis: risk of ineffective breathing pattern and airway clearance related to anaesthesia, pain and reduced mobility.
Goal: she will keep clear lungs, a normal respiratory rate and SpO2 of 95% or more.
Interventions: monitor respiratory rate, breath sounds and SpO2; encourage deep breathing, coughing with wound support and incentive spirometry every hour; position in semi-Fowler's; help her to turn and walk early; give adequate pain relief so she can breathe deeply; encourage fluids to loosen secretions.
Evaluation: chest clear, SpO2 normal, no fever or cough with sputum.
(Other suitable care plans: risk of fluid volume deficit, risk of constipation or paralytic ileus, impaired physical mobility.)"""),
    ("5. What are the components you should include in the discharge plan when you prepare Ms. Peldon for discharge? State why discharge teaching is very important.", 10,
     [("Components (any seven, 1 each, max 7): medicines - names, dose, times, side effects, completing antibiotics (METHOD: medication); wound care - keep clean and dry, dressing, signs of infection; suture removal on day 7 / follow-up date and place (nearest BHU/ hospital); activity - gradual increase, walking, no heavy lifting about 4-6 weeks; diet - balanced, high protein and fibre, fluids; hygiene and bathing; danger signs to report - fever, wound redness/ pus, severe pain, vomiting, no stools; when to return to work/ school; family support (aunt) and contact numbers; referral back to BHU", 7),
      ("Why discharge teaching is important (any three, 1 each): continuity of care at home; prevents complications and readmission; patient and family know medicines and warning signs - safe self-care; adherence to treatment and follow-up; reduces anxiety, promotes independence and recovery; saves cost", 3)],
     """Components of the discharge plan (the METHOD approach - medications, environment, treatment, health teaching, outpatient referral, diet):
- Medications: the names, doses, times and purpose of the medicines she goes home with, how to take ibuprofen with food, possible side effects, and to complete any antibiotic course.
- Wound care: keep the wound clean and dry, how to bathe without wetting the dressing, not to touch or scratch it, and to change the dressing as advised.
- Suture removal and follow-up: sutures to be removed on day 7 - the date and place (the hospital or her nearest BHU, as she may stay with her aunt in Thimphu), and the follow-up appointment.
- Activity: walk daily and increase activity gradually; avoid heavy lifting and strenuous work for about 4-6 weeks; when she can return to study or work.
- Diet and elimination: a balanced diet rich in protein, fruits, vegetables and fibre, and plenty of fluids to promote healing and prevent constipation.
- Danger signs to report at once: fever, increasing pain, redness, swelling or pus from the wound, persistent vomiting, abdominal distension or no bowel movement.
- Environment and support: her aunt's support at home, contact numbers of the ward, and referral back to the BHU if needed.
Why discharge teaching is very important: it ensures continuity of care after she leaves the hospital; it gives the patient and family the knowledge and skills for safe self-care at home; it helps them recognise complications early and seek help, which prevents serious complications and readmission; it improves adherence to medicines and follow-up; and it reduces anxiety and promotes independence and faster recovery, saving cost for the family and the health system."""),
])
Q += case("nursing2019", 2, T, C2, items=[
    ("1. Explain dehydration.", 5,
     [("Definition: a state in which the body loses more water (and electrolytes) than it takes in, so total body water - especially extracellular fluid - falls below normal", 2),
      ("Causes (any two): diarrhoea, vomiting, poor intake, fever/ sweating, burns, polyuria (diabetes, adrenal insufficiency, diuretics)", 1),
      ("Effects/ why children are at risk (any two): reduced circulating volume -> tachycardia, low BP, poor perfusion, shock; electrolyte and acid-base imbalance; children have higher body water, surface area and turnover and depend on others for fluids", 1),
      ("Graded by weight loss/ severity (mild, moderate, severe or no/ some/ severe dehydration) and by type (isotonic, hypotonic, hypertonic)", 1)],
     """Dehydration is a condition in which the body loses more water than it takes in, usually together with electrolytes such as sodium and potassium, so that the total body water - mainly the extracellular fluid - is reduced. In children the commonest causes are diarrhoea and vomiting; others are poor intake, fever and sweating, burns and excessive urine output (diabetes mellitus or insipidus, adrenal insufficiency, diuretics). Children are at greater risk than adults because water makes up a larger part of their body weight, they have a larger surface area and higher metabolic rate, their kidneys concentrate urine less well and they depend on others to give them fluids. Loss of fluid reduces the circulating blood volume, so the heart rate rises, capillary refill slows, blood pressure falls and, if untreated, shock, kidney failure, electrolyte and acid-base disturbance and death can follow. Dehydration is graded by severity (percentage weight loss - mild, moderate, severe; or WHO 'no', 'some', 'severe' dehydration) and by type of fluid lost (isotonic, hypotonic, hypertonic). This boy has lost 6% of his body weight, with tachycardia and capillary refill of 2.5 seconds - moderate ('some') dehydration."""),
    ("2. List the clinical signs and symptoms based on the severity of dehydration.", 10,
     [("Mild (about 3-5% weight loss in children / WHO 'no dehydration'): alert, thirsty, slightly dry mucous membranes, normal pulse and BP, normal or slightly reduced urine, normal skin turgor and capillary refill", 3),
      ("Moderate (about 6-9% / 'some dehydration'): restless, irritable, thirsty - drinks eagerly; dry mouth, sunken eyes, reduced tears; skin pinch goes back slowly; tachycardia; capillary refill 2-3 s; reduced urine output; sunken fontanelle in infants; normal or slightly low BP", 3.5),
      ("Severe (10% or more / 'severe dehydration'): lethargic or unconscious; drinks poorly or unable; very sunken eyes, no tears, very dry mouth; skin pinch goes back very slowly (>2 s); rapid weak pulse, low BP, cold mottled extremities, capillary refill >3 s; deep rapid breathing; little or no urine; signs of shock", 3.5)],
     """Mild dehydration (about 3-5% loss of body weight in children; WHO 'no dehydration'): the child is alert and thirsty; mucous membranes are slightly dry; pulse, blood pressure and breathing are normal; eyes and fontanelle are normal; tears are present; skin turgor and capillary refill (under 2 seconds) are normal; urine output is normal or slightly reduced.
Moderate dehydration (about 6-9%; WHO 'some dehydration'): the child is restless and irritable, thirsty and drinks eagerly; mouth and tongue are dry; eyes are sunken and tears reduced; the anterior fontanelle is sunken in infants; skin pinch goes back slowly; the pulse is rapid; capillary refill is about 2-3 seconds; blood pressure is normal or slightly low; urine output is reduced and dark.
Severe dehydration (10% or more; WHO 'severe dehydration'): the child is lethargic, floppy or unconscious and drinks poorly or not at all; eyes are very sunken with no tears; mouth is very dry; skin pinch goes back very slowly (more than 2 seconds); the pulse is rapid and weak or impalpable; blood pressure is low; extremities are cold and mottled with capillary refill over 3 seconds; breathing is deep and rapid (acidosis); there is little or no urine - the child is in or near hypovolaemic shock."""),
    ("3. Classify dehydration based on type of fluid loss and explain them.", 10,
     [("Isotonic (isonatraemic) dehydration: water and sodium lost in equal proportion; serum sodium normal (about 130/135-145/150 mmol/L); commonest type (most diarrhoea); loss mainly from extracellular fluid -> hypovolaemia and shock if severe", 3.5),
      ("Hypotonic (hyponatraemic) dehydration: more sodium than water lost; serum sodium below about 130-135 mmol/L; water moves from ECF into cells -> greater fall in circulating volume, shock occurs early; cerebral oedema, lethargy, seizures; seen in diarrhoea replaced with plain water, adrenal insufficiency, diuretics", 3.5),
      ("Hypertonic (hypernatraemic) dehydration: more water than sodium lost; serum sodium above about 145-150 mmol/L; water moves out of cells -> circulation relatively preserved so dehydration underestimated; doughy skin, thirst, irritability, high-pitched cry, seizures; correct slowly (over 48 h) to avoid cerebral oedema", 3)],
     """By the type of fluid lost (the relation between water and sodium loss), dehydration is classified into three types:
1. Isotonic (isonatraemic) dehydration: water and sodium are lost in roughly equal proportion, so serum sodium stays normal (about 135-145 mmol/L). It is the commonest type, seen in most cases of diarrhoea and vomiting. The loss is mainly from the extracellular fluid, so the signs are those of reduced circulating volume and, if severe, hypovolaemic shock.
2. Hypotonic (hyponatraemic) dehydration: proportionally more sodium than water is lost (serum sodium below about 130-135 mmol/L). It occurs when losses are replaced with plain water or low-salt fluids, and in adrenal insufficiency, salt-losing conditions or diuretic use. Because the extracellular fluid is hypotonic, water moves into the cells; the circulating volume falls more for the same loss, so shock appears early, and water entering brain cells can cause lethargy, headache and seizures.
3. Hypertonic (hypernatraemic) dehydration: proportionally more water than sodium is lost (serum sodium above about 145-150 mmol/L), for example with high fever, high-solute feeds or diabetes insipidus. Water moves out of the cells into the extracellular fluid, so circulation is relatively maintained and the degree of dehydration is often underestimated; the child is very thirsty and irritable, the skin feels doughy, and there may be a high-pitched cry, muscle twitching and seizures. Rehydration must be slow (over about 48 hours) because rapid correction causes cerebral oedema.
(In this boy the generalised hyperpigmentation with dehydration and low blood pressure suggests possible adrenal insufficiency (Addison's disease), which typically causes hyponatraemic dehydration with high potassium - serum electrolytes are needed.)"""),
    ("4. Explain the medical management of dehydration in children.", 10,
     [("Assess degree and type: history, signs, weight loss; investigations - serum electrolytes (Na, K), glucose, urea/ creatinine, acid-base; look for and treat the cause (here consider adrenal insufficiency - cortisol, ACTH)", 2),
      ("Mild/ moderate (Plan A/ B): oral rehydration with low-osmolarity ORS - about 75 ml/kg over 4 hours for some dehydration (Plan B), then replace ongoing losses (about 10 ml/kg per loose stool); continue feeding; zinc for 10-14 days in diarrhoea", 3),
      ("Severe (Plan C): IV Ringer's lactate or normal saline 100 ml/kg (older child: 30 ml/kg in 30 min then 70 ml/kg in 2.5 h; infant over 6 h); bolus 20 ml/kg for shock, repeat as needed; reassess often; switch to ORS when able to drink", 3),
      ("Correct electrolyte/ type-specific problems (hypernatraemia slowly over 48 h; hyponatraemia, hypokalaemia/ hyperkalaemia), glucose; treat cause (e.g. hydrocortisone if adrenal crisis; antibiotics only if indicated); monitor weight, intake-output, vital signs; antiemetic if needed; no antidiarrhoeals", 2)],
     """1. Assessment: assess the degree of dehydration (signs, percentage weight loss) and its type; check serum sodium, potassium, glucose, urea and creatinine and acid-base status; find and treat the cause. In this boy the hyperpigmentation, low blood pressure and gastrointestinal symptoms suggest adrenal insufficiency, so serum cortisol and ACTH should be checked and, if confirmed, hydrocortisone is life-saving.
2. Mild or no dehydration (WHO Plan A): give extra fluids and ORS at home after each loose stool (about 10 ml/kg, or 100-200 ml for a child over 2 years), continue normal feeding, give zinc for 10-14 days in diarrhoea, and teach danger signs.
3. Moderate or 'some' dehydration (Plan B): oral rehydration with low-osmolarity ORS, about 75 ml/kg over 4 hours (for this 32 kg boy roughly 2.4 litres), given in small frequent sips; reassess after 4 hours; replace continuing losses; resume feeding; nasogastric ORS if he cannot drink but is not in shock.
4. Severe dehydration (Plan C): intravenous Ringer's lactate (or normal saline) 100 ml/kg - in a child over 12 months 30 ml/kg in 30 minutes then 70 ml/kg over 2.5 hours (infants over 6 hours); in shock give 20 ml/kg boluses and repeat as needed; reassess every 1-2 hours and give ORS (about 5 ml/kg/hour) as soon as the child can drink.
5. Correct electrolyte and sugar problems: hypernatraemic dehydration is corrected slowly over 48 hours; hyponatraemia and potassium abnormalities are corrected as indicated; treat hypoglycaemia.
6. Other drugs: antiemetic only if prescribed; antibiotics only for dysentery or cholera; no antidiarrhoeal drugs in children.
7. Monitoring: vital signs, weight, intake and output, urine output, level of consciousness and electrolytes until rehydrated."""),
    ("5. Prepare three nursing care process for care of this child.", 10,
     [("Care plan 1: deficient fluid volume related to diarrhoea, vomiting and poor intake (6% weight loss, tachycardia, CRT 2.5 s) - goal (normal pulse, CRT <2 s, urine >1 ml/kg/h, moist mucosa); interventions (ORS/ IV fluids as ordered, intake-output, daily weight, vital signs, signs of worsening, electrolytes); evaluation", 4),
      ("Care plan 2: imbalanced nutrition less than body requirements related to anorexia, nausea and losses - goal; interventions (small frequent feeds, continue feeding, appealing diet, antiemetic as ordered, weight); evaluation", 3),
      ("Care plan 3 (any valid): risk of impaired skin integrity (perianal) related to diarrhoea; activity intolerance/ weakness - risk of falls; anxiety of child/ parents; deficient knowledge of parents; risk of infection spread - goal, interventions, evaluation", 3)],
     """Nursing care process 1
Assessment: diarrhoea, vomiting, 6% weight loss, heart rate 116/min, capillary refill 2.5 s, BP 94/68 mmHg.
Nursing diagnosis: deficient fluid volume related to diarrhoea, vomiting and reduced intake.
Goal: within 24 hours the child's heart rate and capillary refill (under 2 seconds) will be normal, mucous membranes moist and urine output at least 1 ml/kg/hour.
Interventions: give ORS in small frequent sips or intravenous fluids as prescribed and monitor the drip rate; record intake and output (including stools and vomit) and weigh daily; check vital signs, capillary refill and level of consciousness every 1-2 hours; watch for signs of shock and report them; send and follow serum electrolytes and glucose.
Evaluation: vital signs normal, passing adequate urine, weight rising.
Nursing care process 2
Nursing diagnosis: imbalanced nutrition, less than body requirements, related to anorexia, nausea and losses, as shown by thin build and weight loss.
Goal: he will take at least three-quarters of his meals and stop losing weight.
Interventions: continue feeding; offer small, frequent, easily digested meals he likes (rice porridge, banana, eggs, soups); oral care before meals; give antiemetics as ordered; avoid sugary drinks and fizzy drinks; monitor intake and weight.
Evaluation: he eats well and his weight is stable or rising.
Nursing care process 3
Nursing diagnosis: risk of impaired skin integrity (perianal area) related to frequent loose stools.
Goal: the perianal skin will stay intact.
Interventions: wash the area gently with water after each stool and pat dry; apply a barrier cream; keep clothes and bedding clean and dry; inspect the skin daily.
Evaluation: skin intact without redness.
(Other suitable care plans: activity intolerance and risk of falls related to weakness; anxiety of the child and parents; deficient knowledge of the parents about ORS and hygiene; risk of spread of infection.)"""),
    ("6. What public awareness can you advocate to prevent diarrheal disease in children which can result in severe dehydration?", 5,
     [("Safe drinking water - boil or treat water, store safely", 1),
      ("Hand washing with soap at critical times (after toilet, before preparing food and eating, after cleaning a child)", 1),
      ("Sanitation - use of latrines/ toilets, safe disposal of faeces including children's; no open defecation", 1),
      ("Food hygiene and nutrition - exclusive breastfeeding to 6 months, safe complementary food, cook and store food well, wash fruits and vegetables; vitamin A", 1),
      ("Rotavirus and measles vaccination; early home management - ORS and zinc, continue feeding, seek care for danger signs", 1)],
     """I would advocate the following through health talks, the media, schools and community health workers:
- Safe drinking water: boil or treat drinking water and store it in clean, covered containers.
- Hand washing with soap and water at critical times - after using the toilet, after cleaning a child's bottom, before preparing food and before eating or feeding a child.
- Sanitation: use and keep clean toilets/ latrines, dispose of children's faeces safely and stop open defecation.
- Food hygiene and nutrition: exclusive breastfeeding for the first 6 months and continued breastfeeding with safe complementary food; cook food well, eat it fresh, keep it covered and wash fruits and vegetables; good nutrition (and vitamin A supplementation) to build resistance.
- Immunisation: rotavirus and measles vaccines as per the national schedule.
- Early home management: give ORS and zinc as soon as diarrhoea starts, continue feeding, and take the child to the health centre at once if there are danger signs (unable to drink, repeated vomiting, blood in stool, sunken eyes, lethargy)."""),
])

PATTERN = STANDARD
