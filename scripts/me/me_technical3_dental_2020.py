"""ME Technical Paper III (Subject Specialisation Paper), Dental Surgery, BCSE 2020 - real paper (PDF sent by the founder).
Standard pattern, same as the 2025 Dental Surgery paper (the latest), so it is ADDED to the pattern (no re-layout needed:
30 MCQ, 4 short answers x 5, Case I or Case II x 50; Case I marks 5+10+5+5+5+5+10+5 = 50 as printed).
MUCH OF THIS PAPER IS REPEATED IN THE 2022, 2023 AND 2025 DENTAL PAPERS - recorded as 2020 appearances, not loaded again
and not padded with invented questions:
  MCQ 5 and MCQ 27 (oral antifungal = 2023 MCQ 6), MCQ 6 (trigeminal neuralgia = 2023), MCQ 7 (submandibular duct = 2023
  MCQ 23), MCQ 8 (denture stomatitis = 2023), MCQ 10 (lymph nodes in infection = 2023 MCQ 9), MCQ 11 (benign tumour of
  the mandible = 2023), MCQ 12 (pus from a salivary duct = 2022), MCQ 13 (yellowish fluctuant swelling = 2023), MCQ 15
  (abfraction = 2023), MCQ 17 (SJS drug = 2023), MCQ 18 (calcium hydroxide = 2023), MCQ 21 (lignocaine cartridge = 2023),
  MCQ 23 (avulsed tooth = 2022), MCQ 26 (cancer pain = 2022), MCQ 28 (Streptococcus mutans = 2025 MCQ 1), MCQ 29
  (measles/ Koplik spots = 2023);
  short answer 2 (draining cutaneous sinus = 2025 short answer 3), short answer 3 (dental decay 1+2+2 = 2022 dental caries
  short answer, same parts), short answer 4 (fluoride 1+2+2 = 2023 fluoride short answer, same parts; also 2025 short
  answer 4); Case II (76-year-old woman with oral and skin blisters, the same five questions as 2023 Case I and the same
  case as 2025 Case I).
  So 7 real MCQs (+ 6 new), 1 short answer and Case I are loaded.
Replaced by new MCQs (marked new): 1 (angular cheilitis "most commonly seen in" - HIV, xerostomia and fungal infection all
defensible), 9 (cause of oral submucous fibrosis "in Bhutan" - "betel nut", "betel nut and tobacco" and "betel nut and its
products" overlap; Bhutan data not confirmed), 14 (chronic cheek biting "also known as" - frictional keratosis and
morsicatio buccarum both accepted; the 2023 paper uses the two terms together), 20 (NSAID "available in our hospitals" -
Bhutan stock not confirmed, and two options are paracetamol, which is not an NSAID; same decision as 2021), 22 (deep veins
of the face - maxillary and retromandibular both classed as deep; same decision as 2021), 30 (initial change in caries -
"inter-prismatic substance" is the textbook answer but option a is worded to be accepted too).
Kept although similar (not the same question): MCQ 16 asks what DMFS stands for (the live question with the same opening
asks about ADA); Case I Q2 (antibiotic prophylaxis) - 2025 Case II Q9 asked only the prophylaxis for a mitral valve
prosthesis as part of a post-extraction bleeding question.
Fixed: Case I questions with two parts use (i), (ii). The paper says "NYHA" guidelines for antibiotic prophylaxis; the
guidelines are the American Heart Association's (AHA) - kept as printed, explained in the model answer.
Figures: none.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Dental Surgery): BCSE 2020, batch 1"
GROUP_TAG = "dental2020"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "dental-surgery"
ADDS_TO_PAPER = True  # 2025 is the latest Dental Surgery paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2020 Main Examination, Technical Paper III, Dental Surgery", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Dental Surgery"

MCQ = r"""[
 {
  "n": 1,
  "stem": "Angular cheililitis is most commonly seen in",
  "opts": [
   "Xerostomia",
   "HIV/AIDs",
   "Vitamin C deficiency",
   "Fungal infection"
  ]
 },
 {
  "n": 2,
  "stem": "Covid-19 disease is caused by",
  "opts": [
   "Bacteria",
   "Virus",
   "Protozoa",
   "Fungi"
  ]
 },
 {
  "n": 3,
  "stem": "Studies have confirmed that Covid-19 can be transmitted via",
  "opts": [
   "Direct contact",
   "Aerosols and droplets",
   "Droplets",
   "All of the above"
  ]
 },
 {
  "n": 4,
  "stem": "Covid-19 disease was first confirmed from which place?",
  "opts": [
   "Seoul",
   "Wuhan",
   "Guangzhou",
   "Taipei"
  ]
 },
 {
  "n": 5,
  "stem": "Which one of the following is the most effective medicine in treating oral candidiasis at our set up?",
  "opts": [
   "Griseofulvin",
   "Penicillin",
   "Nystatin",
   "Amoxicillin"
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
  "stem": "The salivary duct of mandibular salivary gland is",
  "opts": [
   "Stenson’s duct",
   "Wharton’s duct",
   "Bartholin’s duct",
   "Sub-mandibular duct"
  ]
 },
 {
  "n": 8,
  "stem": "Denture stomatitis is commonly seen in",
  "opts": [
   "Anemic patients",
   "Old people",
   "Immune-compromised people",
   "All of the above"
  ]
 },
 {
  "n": 9,
  "stem": "The most common cause of oral submucous fibrosis in Bhutan is",
  "opts": [
   "Alcohol",
   "Betel nut",
   "Betel nut and tobacco",
   "Betel nut and its products"
  ]
 },
 {
  "n": 10,
  "stem": "In patients with infected tooth, the associated lymph nodes are",
  "opts": [
   "Enlarged and tender",
   "Enlarged and fixed",
   "Enlarged and rubbery",
   "Enlarged and matted"
  ]
 },
 {
  "n": 11,
  "stem": "What is the most common benign tumor of dental origin in the mandible?",
  "opts": [
   "Adenocarcinoma",
   "Ameloblastoma",
   "Mucocele",
   "Osteomyelitis"
  ]
 },
 {
  "n": 12,
  "stem": "Pain with swelling and oozing of pus from the duct of a submandibular gland is a sign of",
  "opts": [
   "Sialolithiasis",
   "Sialoadenitis",
   "Mumps",
   "Adeno-carcinoma"
  ]
 },
 {
  "n": 13,
  "stem": "A fluctuant swelling on the inner buccal mucosa that is yellowish in color and does not often change its size may be most commonly",
  "opts": [
   "Ranula",
   "Mucocele",
   "Fibroma",
   "Lipoma"
  ]
 },
 {
  "n": 14,
  "stem": "Chronic cheek biting in a patient with the habit of nail biting is also known as",
  "opts": [
   "Frictional Keratosis",
   "Kerato-acanthosis",
   "Irritation fibroma",
   "Morsicatio buccarum"
  ]
 },
 {
  "n": 15,
  "stem": "Non carious wedge shaped tooth tissue loss along the buccal surface(s) of a tooth/teeth is scientifically termed as",
  "opts": [
   "Attrition",
   "Abrasion",
   "Abfraction",
   "Erosion"
  ]
 },
 {
  "n": 16,
  "stem": "If DMFT stands for decayed, missing, filled tooth/teeth, what does ‘DMFS’ stand for?",
  "opts": [
   "Dental, Missing, Filled, Sides.",
   "Decayed, Missing, First, SingleTooth.",
   "Decay, Must, Fill, Somehow.",
   "Decayed, Missing, Filled, Surfaces."
  ]
 },
 {
  "n": 17,
  "stem": "Severe form of allergic reaction (Steven Johnson Syndrome (SJS)) to a drug (most common) involving oral mucosa and skin may be due to",
  "opts": [
   "Amoxicillin",
   "Paracetamol",
   "Carbamazepine",
   "Ibuprofen"
  ]
 },
 {
  "n": 18,
  "stem": "Which of the following dental cement component accelerates the formation of reparative dentin?",
  "opts": [
   "Eugenol",
   "Calcium hydroxide",
   "Zinc Oxide",
   "Silica"
  ]
 },
 {
  "n": 19,
  "stem": "A patient allergic to penicillin may also be allergic to",
  "opts": [
   "Sulphamethaxazole",
   "Cephalosporin",
   "Macrolides",
   "Aminoglycosides"
  ]
 },
 {
  "n": 20,
  "stem": "Which of the following non-steroidal anti-inflammatory drug is available in our hospitals?",
  "opts": [
   "Tab. Indomethacin",
   "Tab. Ibuprofen",
   "Tab. Paracetamol",
   "Tab. Acetaminophen"
  ]
 },
 {
  "n": 21,
  "stem": "1 cartridge of 2% lignocaine that we generally use contains",
  "opts": [
   "2 ml and 40 mg of lignocaine",
   "1.8 ml and 36 mg of lignocaine",
   "1.5 ml and 30 mg of lignocaine",
   "1 ml and 20 mg of lignocaine"
  ]
 },
 {
  "n": 22,
  "stem": "Deep veins of the face include",
  "opts": [
   "Facial",
   "Posterior auricular",
   "Maxillary",
   "Retro-mandibular"
  ]
 },
 {
  "n": 23,
  "stem": "If a patients walks into your chamber with an avulsed tooth in his hands and a bleeding mouth after a fall injury from a bicycle, what will you do?",
  "opts": [
   "Ask him to throw the tooth and start examining him.",
   "Collect the tooth, examine other injuries and send him home with medicines.",
   "Collect the tooth, examine the patient for other problems, fix the avulsed tooth and splint it.",
   "Medicate and send him."
  ]
 },
 {
  "n": 24,
  "stem": "At what intrauterine age does tooth start to develop normally?",
  "opts": [
   "At 6 weeks",
   "4 months",
   "6 months",
   "12 months"
  ]
 },
 {
  "n": 25,
  "stem": "Development of body of mandible involves which one of the following?",
  "opts": [
   "Reichert’s cartilage",
   "Meckel’s cartilage",
   "Intra-membranous bone development",
   "Endo-chondrial ossification of Meckel’s cartilage"
  ]
 },
 {
  "n": 26,
  "stem": "In terminal cancer patients, the most common oral medicine (analgesic) given at our set up is",
  "opts": [
   "Pethidine",
   "Tramadol",
   "Ibuprofen",
   "Morphine"
  ]
 },
 {
  "n": 27,
  "stem": "One of the most effective medicine in treating oral fungal infection is",
  "opts": [
   "Griseofulvin",
   "Penicillin",
   "Miconazole",
   "Amoxicillin"
  ]
 },
 {
  "n": 28,
  "stem": "The microorganism most commonly associated with tooth caries is",
  "opts": [
   "streptococcus salivaris",
   "streptococcus mitis",
   "streptococcus mutans",
   "streptococcus pyogenes"
  ]
 },
 {
  "n": 29,
  "stem": "A 5-year-old boy has minute white specks (koplicks spots) on the buccal mucosa opposite to first molars. A bluish red ring surrounds these spots. There is a blotchy reddish rash behind his ears and on his face. This child is suffering from",
  "opts": [
   "Herpangina",
   "Scarlet fever",
   "Mumps",
   "Measles"
  ]
 },
 {
  "n": 30,
  "stem": "The initial changes in dental caries usually starts with the loss of",
  "opts": [
   "enamel prisms (loss of calcium initially that results in loss of enamel prisms)",
   "organic matrix",
   "inter-prismatic substance",
   "enamel sheath"
  ]
 }
]"""
KEY = {
    2: ("b", "COVID-19 is caused by the SARS-CoV-2 virus."),
    3: ("d", "SARS-CoV-2 spreads by direct contact, droplets and aerosols."),
    4: ("b", "The first cases were confirmed in Wuhan, China (December 2019)."),
    16: ("d", "DMFS = Decayed, Missing, Filled Surfaces."),
    19: ("b", "Cephalosporins share the beta-lactam ring and can cross-react with penicillin."),
    24: ("a", "Tooth development begins at about the 6th week of intrauterine life (dental lamina)."),
    25: ("c", "The body of the mandible forms by intramembranous ossification lateral to Meckel's cartilage, which only acts as a guide."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "Oral hairy leukoplakia on the lateral border of the tongue is caused by",
            ["Epstein-Barr virus", "Herpes simplex virus type 1", "Human papillomavirus", "Candida albicans"], "a",
            "Oral hairy leukoplakia is caused by Epstein-Barr virus, usually in immunosuppressed (e.g. HIV) patients."),
    new_mcq(2, T, "Oral submucous fibrosis is most strongly associated with chewing",
            ["Areca nut", "Chewing gum", "Coffee beans", "Cardamom"], "a",
            "Areca nut (arecoline) stimulates fibroblasts and collagen formation; it is the main cause of oral submucous fibrosis."),
    new_mcq(3, T, "Which analgesic should be avoided in children and adolescents with viral illness because of the risk of Reye's syndrome?",
            ["Aspirin", "Paracetamol", "Ibuprofen", "Codeine-free topical benzocaine"], "a",
            "Aspirin in children with viral infections is linked to Reye's syndrome (liver failure and encephalopathy)."),
    new_mcq(4, T, "The pterygoid venous plexus drains mainly into the",
            ["Maxillary vein", "Lingual vein", "Anterior jugular vein", "Superior thyroid vein"], "a",
            "The pterygoid plexus drains into the maxillary vein (and communicates with the facial vein and cavernous sinus)."),
    new_mcq(5, T, "In a smooth-surface enamel caries lesion, the zone at the advancing front (deepest part) of the lesion is the",
            ["Translucent zone", "Dark zone", "Body of the lesion", "Surface zone"], "a",
            "From the deepest part outwards: translucent zone, dark zone, body of the lesion, surface zone."),
    new_mcq(6, T, "A raised white line on the buccal mucosa along the level of the occlusal plane is called",
            ["Linea alba", "Leukoedema", "Fordyce granules", "Lichen planus"], "a",
            "Linea alba is a normal keratotic line caused by pressure and friction from the teeth."),
    saq(1, T, "What do you understand by the term \"Pericoronitis\"? Can it be managed in the dental OPD, if so how do you manage it? What is the best treatment option for a recurrent Pericoronitis? (5 marks)",
        [("Definition: inflammation/ infection of the soft tissue (operculum) around the crown of a partially erupted tooth, usually the mandibular third molar; food and plaque under the flap; pain, swelling, trismus, bad taste, lymphadenitis", 1.5),
         ("Yes, in the OPD: irrigate under the operculum (saline/ chlorhexidine/ warm water), remove debris, drain if pus, relieve occlusal trauma (grind or extract the opposing upper third molar), analgesics, antibiotics (amoxicillin + metronidazole) only if spreading infection/ fever/ trismus, warm saline/ chlorhexidine rinses, oral hygiene; refer if spreading space infection", 2),
         ("Recurrent: definitive treatment - extraction (surgical removal) of the offending third molar once acute infection settles (operculectomy only if the tooth can erupt into good position)", 1.5)],
        "Pericoronitis is inflammation and infection of the soft tissue (operculum) surrounding the crown of a partially erupted tooth, most often the mandibular third molar, caused by food debris and plaque bacteria trapped under the gum flap and by trauma from the opposing tooth. It presents with pain, swelling of the flap, pus, bad taste, difficulty opening the mouth (trismus), swallowing pain and enlarged tender submandibular nodes; it can spread to fascial spaces. Yes, acute pericoronitis can be managed in the dental OPD: irrigate under the operculum with warm saline or chlorhexidine, remove debris, drain pus if present, relieve trauma from the opposing upper third molar (smooth its cusps or extract it), prescribe analgesics, and antibiotics (e.g. amoxicillin with metronidazole) only if there is fever, spreading swelling, lymphadenitis or trismus; advise warm saline or chlorhexidine mouthwashes and good oral hygiene, and refer urgently if there is spreading space infection or airway risk. For recurrent pericoronitis, the best treatment is removal of the cause - extraction (usually surgical removal) of the impacted or partially erupted third molar once the acute phase has settled; operculectomy is only considered when the tooth has space to erupt into a functional position."),
]
C1 = """CASE I
A young adult male of 21 years of age comes to the Dental clinic with a swollen right submandibular region. He gives the following medical/dental histories.
Histories: H/O RHD (rheumatic heart disease) when young; he has been to a cardiac centre in Kolkata, India, and has had a prosthetic mitral valve replacement for the last 3 years. He is on regular medications. He gives a history of repeated swelling of the right submandibular region for the last two years. He was repeatedly given some medicines (antibiotics and analgesics) and sent back, but the problem persists on and off; he often suffers from trismus and is not able to eat his normal diet. He is desperate to get rid of the dental problem once and for all. Answer the following questions with this history."""
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("1. (i) What is his medical problem? (2 marks) (ii) What could be the medicines that this patient has to take regularly after the mitral valve replacement prosthetic surgery? (3 marks)", 5,
     [("(i) Rheumatic heart disease (rheumatic mitral valve disease) treated by prosthetic mitral valve replacement - a high-risk cardiac patient for infective endocarditis and on anticoagulants", 2),
      ("(ii) Oral anticoagulant (warfarin/ acenocoumarol, INR monitoring) for a mechanical valve; long-term secondary prophylaxis for rheumatic fever (benzathine penicillin G every 3-4 weeks, or oral penicillin); others as needed - diuretics, beta-blockers/ digoxin for heart failure or atrial fibrillation", 3)],
     "(i) He has rheumatic heart disease (chronic rheumatic mitral valve disease) for which the mitral valve was replaced with a prosthetic valve three years ago. He is therefore a high-risk patient for infective endocarditis and, with a mechanical valve, is on lifelong anticoagulation. (ii) Medicines he is likely to take: an oral anticoagulant (warfarin or acenocoumarol) with regular INR checks (target usually about 2.5-3.5 for a mechanical mitral valve); secondary prophylaxis against recurrent rheumatic fever - benzathine penicillin G injection every 3-4 weeks (or oral penicillin V, or erythromycin if allergic), usually continued for many years; and, depending on his heart function, diuretics, beta-blockers or digoxin (for heart failure or atrial fibrillation)."),
    ("2. (i) What are the precautions a dentist has to take for any invasive procedures he has to undergo? (5 marks) (ii) Write down the NYHA (New York Heart Association) guidelines of various antibiotic prophylaxis prior to dental treatment in patients with rheumatic heart disease. (5 marks)", 10,
     [("(i) Consult the cardiologist/ physician; full medical and drug history; check INR (within 24 hours; minor surgery usually safe if INR within the therapeutic range, about 3.5 or below) - do not stop warfarin without the physician's advice", 2),
      ("(i) Antibiotic prophylaxis before procedures that manipulate gingiva or periapical region; good local haemostasis (sutures, oxidised cellulose, tranexamic acid mouthwash); avoid NSAIDs/ aspirin; watch drug interactions with warfarin (metronidazole, azoles, macrolides)", 2),
      ("(i) Short morning appointments, stress reduction, limited adrenaline in LA with aspiration, monitor vital signs, emergency drugs ready; improve oral hygiene", 1),
      ("(ii) The guideline is the American Heart Association's (AHA; NYHA classifies heart failure): prophylaxis is for the highest-risk patients (prosthetic valve, previous endocarditis, certain congenital heart disease, transplant valvulopathy) - this patient qualifies because of his prosthetic valve; RHD without a prosthetic valve is no longer an indication", 1.5),
      ("(ii) Single dose 30-60 minutes before: amoxicillin 2 g orally (children 50 mg/kg); if unable to take orally ampicillin 2 g IM/IV or cefazolin/ ceftriaxone 1 g IM/IV", 2),
      ("(ii) Penicillin allergy: cephalexin 2 g orally (if no anaphylaxis history) or azithromycin/ clarithromycin 500 mg or doxycycline 100 mg orally (clindamycin no longer recommended by AHA 2021); separate from his long-term penicillin prophylaxis - choose a different class", 1.5)],
     "(i) Precautions: consult his cardiologist/ physician and record a full medical and drug history. Check the INR within 24 hours before treatment; most dental extractions and minor surgery can be done without stopping warfarin if the INR is in the therapeutic range (about 3.5 or below) - never stop or change anticoagulation without the physician. Give antibiotic prophylaxis before procedures that involve manipulation of the gingiva, the periapical region or perforation of the oral mucosa. Use atraumatic technique and good local haemostasis (sutures, oxidised cellulose or gelatin sponge, pressure packs, tranexamic acid mouthwash), and give clear post-operative instructions. Avoid aspirin and NSAIDs (use paracetamol) and check interactions that raise INR (metronidazole, fluconazole/ miconazole, erythromycin/ clarithromycin). Book short morning appointments, reduce stress, use local anaesthetic with limited adrenaline and aspiration, monitor pulse and blood pressure, and keep emergency drugs ready. Improve his oral hygiene to reduce the risk of bacteraemia.\n(ii) Note: the paper says NYHA, but the dental antibiotic prophylaxis guideline is the American Heart Association's (AHA 2007, updated 2021); NYHA is a classification of heart failure. Under AHA, prophylaxis is given only to the highest-risk patients - prosthetic heart valves or valve repair material, previous infective endocarditis, certain congenital heart disease and cardiac transplant with valvulopathy. Rheumatic heart disease alone (without a prosthetic valve or previous endocarditis) is no longer an indication in the AHA guideline, but this patient needs prophylaxis because of his prosthetic mitral valve. Regimen - a single dose 30-60 minutes before the procedure: amoxicillin 2 g orally (children 50 mg/kg); if unable to take oral medicine, ampicillin 2 g IM/IV or cefazolin or ceftriaxone 1 g IM/IV. If allergic to penicillin: cephalexin 2 g orally (only if there is no history of anaphylaxis, angioedema or urticaria with penicillin), or azithromycin or clarithromycin 500 mg, or doxycycline 100 mg orally (AHA 2021 no longer recommends clindamycin). As he takes long-term penicillin for rheumatic fever prophylaxis, oral streptococci may be resistant to penicillins, so a drug from a different class (e.g. azithromycin or clarithromycin) is preferred for him."),
    ("3. What are other cardiac diseases that a patient has to take antibiotic prophylaxis prior to any invasive dental therapy?", 5,
     [("Prosthetic heart valves (including transcatheter valves) and prosthetic material used for valve repair (annuloplasty rings, chords)", 1),
      ("Previous infective endocarditis", 1),
      ("Unrepaired cyanotic congenital heart disease, including palliative shunts and conduits", 1),
      ("Completely repaired congenital heart defect with prosthetic material or device, during the first 6 months; repaired CHD with residual defect at or next to a prosthetic patch/ device", 1),
      ("Cardiac transplant recipients who develop valvulopathy (also ventricular assist devices in AHA 2021)", 1)],
     "According to the AHA guideline, antibiotic prophylaxis before invasive dental procedures is recommended only for cardiac conditions with the highest risk of an adverse outcome from infective endocarditis: (1) prosthetic heart valves, including transcatheter-implanted valves, and prosthetic material used for valve repair (annuloplasty rings, chords); (2) previous infective endocarditis; (3) congenital heart disease - unrepaired cyanotic congenital heart disease, including palliative shunts and conduits; completely repaired defects with prosthetic material or device (by surgery or catheter) during the first 6 months after the procedure; repaired congenital heart disease with residual defects at or adjacent to a prosthetic patch or device; (4) cardiac transplant recipients who develop cardiac valvulopathy; (2021 update: also left ventricular assist devices or implantable heart). (Some national guidelines in countries with much rheumatic heart disease also advise prophylaxis for established rheumatic heart disease; follow the local guideline.)"),
    ("4. What other cardiac diseases in a dental patient do not need antibiotic prophylaxis?", 5,
     [("Mitral valve prolapse (with or without regurgitation); functional/ innocent murmurs", 1),
      ("Rheumatic heart disease or other native valve disease without a prosthetic valve or previous endocarditis (AHA); previous rheumatic fever without valve damage", 1),
      ("Isolated secundum ASD; repaired ASD, VSD or PDA more than 6 months after repair with no residual defect", 1),
      ("Coronary artery disease, previous CABG, coronary stents; hypertension; heart failure/ cardiomyopathy (including hypertrophic)", 1),
      ("Cardiac pacemakers and implantable defibrillators; previous Kawasaki disease without valve dysfunction", 1)],
     "Under the AHA guideline these conditions do not need antibiotic prophylaxis for dental procedures: mitral valve prolapse with or without regurgitation; physiological, functional or innocent heart murmurs; rheumatic heart disease and other acquired native valve disease (e.g. bicuspid aortic valve, calcific aortic stenosis) without a prosthetic valve or previous endocarditis; previous rheumatic fever without valvular dysfunction; isolated secundum atrial septal defect; surgically repaired ASD, VSD or patent ductus arteriosus more than 6 months after repair with no residual defect; coronary artery disease, previous coronary artery bypass grafting and coronary stents; hypertension; hypertrophic and other cardiomyopathies; heart failure; cardiac pacemakers and implantable cardioverter-defibrillators; previous Kawasaki disease without valve dysfunction."),
    ("5. Write the differential diagnosis for his recurrent dental problem.", 5,
     [("Most likely: recurrent pericoronitis of a partially erupted/ impacted right mandibular third molar (48) spreading to the submandibular space - recurrent swelling, trismus, difficulty eating", 2),
      ("Chronic periapical abscess/ infected root of a lower right molar with submandibular space infection; infected dentigerous cyst/ odontogenic keratocyst", 1),
      ("Submandibular sialadenitis/ sialolithiasis (swelling at meals, pus from Wharton's duct)", 1),
      ("Submandibular lymphadenitis (including tuberculous), chronic osteomyelitis of the mandible, actinomycosis; less likely neoplasm", 1)],
     "1. Recurrent pericoronitis of a partially erupted or impacted right mandibular third molar (48) with spread to the submandibular space - most likely: a young adult (21 years, the age of third molar eruption), repeated swelling of the right submandibular region for two years, trismus and difficulty eating, improving with antibiotics and returning because the cause remains. 2. Chronic periapical abscess of a non-vital lower right molar with recurrent submandibular space infection. 3. Infected odontogenic cyst (dentigerous cyst around an impacted third molar, odontogenic keratocyst). 4. Chronic submandibular sialadenitis or sialolithiasis (swelling related to meals, pus from Wharton's duct; trismus less typical). 5. Submandibular lymphadenitis - reactive or tuberculous. 6. Chronic osteomyelitis of the mandible or actinomycosis. 7. Less likely: a neoplasm of the submandibular gland or jaw (e.g. ameloblastoma)."),
    ("6. What other investigations should be carried out in such a case prior to any dental invasive procedures?", 5,
     [("Radiographs: OPG (impacted 48, periapical lesions, cysts, bone) and IOPA; occlusal radiograph/ ultrasound if a salivary stone is suspected", 1.5),
      ("PT/ INR (within 24 hours) and bleeding profile - he is on warfarin", 1.5),
      ("Complete blood count (infection, anaemia, platelets), blood glucose; ESR/ CRP", 1),
      ("Cardiology clearance/ recent echocardiography and ECG; pus culture and sensitivity if pus; renal and liver function if indicated", 1)],
     "Radiographs: orthopantomogram to show an impacted or partially erupted 48, periapical lesions, cysts and bone changes, plus intra-oral periapical views of the suspected tooth; an occlusal radiograph or ultrasound of the submandibular region if a salivary stone or gland disease is suspected (CBCT if the third molar is close to the inferior alveolar canal). Blood tests: PT/ INR within 24 hours before surgery (he is on warfarin) and a bleeding profile; complete blood count (infection, anaemia, platelets); random/ fasting blood glucose; ESR or CRP. Cardiac: physician/ cardiology clearance with recent echocardiography and ECG (valve function, rhythm). Pus for culture and sensitivity if there is discharge (useful because of repeated antibiotic courses). Renal and liver function tests if indicated for drug dosing."),
    ("7. Describe the management of his dental problem so that he does not have to suffer again from the same problem.", 10,
     [("Multidisciplinary planning with his cardiologist; confirm the cause (e.g. impacted/ partially erupted 48) with clinical and radiological examination", 1.5),
      ("Control acute infection first: irrigation, incision and drainage if abscess, antibiotics (consider interaction with warfarin), analgesics (paracetamol), trismus exercises, soft diet, hydration", 2),
      ("Definitive treatment of the cause once acute phase settles: surgical removal of the offending tooth (48, and opposing 18 if traumatising) or extraction/ RCT of other source tooth; excision of cyst or gland if that is the cause", 2.5),
      ("Peri-operative care: antibiotic prophylaxis 30-60 min before, INR check and local haemostasis without stopping warfarin, atraumatic surgery, sutures, tranexamic acid, post-op instructions, emergency readiness", 2.5),
      ("Prevention: oral hygiene instruction, scaling, treat all other dental disease, regular 6-monthly reviews (endocarditis risk), early reporting of swelling", 1.5)],
     "1. Plan with his cardiologist and confirm the cause: clinical examination of the right posterior mandible and radiographs (OPG/ IOPA) - most likely a partially erupted or impacted right mandibular third molar with recurrent pericoronitis.\n2. Control the acute infection first: irrigate under the operculum and remove debris; incise and drain any abscess; give antibiotics as needed (amoxicillin with metronidazole, remembering metronidazole raises the INR - check INR and liaise with the physician); paracetamol for pain (avoid NSAIDs); warm saline or chlorhexidine mouthwashes, trismus exercises, soft diet and fluids.\n3. Remove the cause once the acute phase has settled - this is what stops recurrence: surgical removal of the offending tooth (48), and of the upper third molar (18) if it traumatises the operculum; if the source is a non-vital molar, root canal treatment or extraction (extraction is often preferred in high-risk endocarditis patients when the tooth's prognosis is doubtful); enucleation of a cyst or treatment of the salivary gland if that is the cause.\n4. Peri-operative precautions: antibiotic prophylaxis 30-60 minutes before surgery; INR checked within 24 hours and surgery done without stopping warfarin if INR is in range; local anaesthetic with aspiration and limited adrenaline; atraumatic technique, careful bone removal and sectioning, irrigation, sutures, haemostatic agents and tranexamic acid mouthwash; post-operative instructions, review for bleeding, infection and dry socket; consider doing the surgery in a hospital setting with physician support.\n5. Prevent recurrence and protect his heart: oral hygiene instruction, scaling and treatment of all other caries and periodontal disease, fluoride, regular six-monthly dental reviews, and early reporting of any swelling."),
    ("8. What would be the most appropriate treatment for this patient? Describe briefly.", 5,
     [("Surgical removal (disimpaction) of the offending right mandibular third molar under LA after the acute infection is controlled", 2),
      ("With antibiotic prophylaxis, INR check (warfarin continued if in range), cardiologist consultation", 1.5),
      ("Steps briefly: flap, bone removal/ tooth sectioning, delivery, debridement and irrigation, sutures, haemostasis; post-op care and follow-up", 1.5)],
     "The most appropriate treatment is surgical removal (disimpaction) of the offending right mandibular third molar under local anaesthesia, once the acute infection has been controlled, done in liaison with his cardiologist: antibiotic prophylaxis (single dose 30-60 minutes before), INR checked within 24 hours with warfarin continued if in range, and good local haemostasis. Briefly: inferior alveolar, lingual and long buccal nerve block; mucoperiosteal flap; bone removal and sectioning of the tooth as needed; delivery of the tooth; curettage of the follicle, irrigation and smoothing of bone; haemostasis (oxidised cellulose, pressure, tranexamic acid) and sutures. Post-operatively: paracetamol for pain, cold then warm compresses, soft diet, chlorhexidine rinses after 24 hours, instructions about bleeding, and review after about a week; then maintain regular dental check-ups."),
])
PATTERN = STANDARD
