"""ME Technical Paper III (Subject Specialisation Paper), Veterinary Science, BCSE 2012 - real paper (RCSC PDF; exam held 14 October
2012; the cover prints 'VETINERARY SCIENCE'). The PDF is a scanned image with no text layer: every question and option was typed
from the page images. All 10 pages are present (instructions, MCQs on pages 2-7, short answers on pages 8-9, cases on page 10).
Re-laid to the 2025 layout (the latest): 30 MCQs; Part II any 5 of 6 short answers x 6; Section B any 2 of 4 long questions x 20.
The 2012 paper had 30 MCQs, four short answers x 5 and two 50-mark cases (Case 1: FMD at Pasakha; Case 2: a rabid cow at
Samdrupjongkhar).
MCQ repeats of questions already live for Veterinary Science (recorded as 2012 appearances, NOT loaded and NOT padded): 4 (first
H5N1 outbreak in Bhutan = 2022 MCQ 13), 6 (World Rabies Day = 2021/2022 MCQ), 8 (raw milk zoonoses = 2022 MCQ 15 'It is important to
pasteurize milk...'), 10 (migratory waterfowl and avian influenza = 2020 MCQ 17), 11 (One Health = 2015 MCQ 15), 21 (circular skin
spot - ringworm = 2018 MCQ 12), 23 (strangles = 2020 MCQ 18), 25 (recumbent cow with head on flank after calving - milk fever =
2021 MCQ), 26 (apex body for animal health - NCAH = 2020 MCQ 15), 27 (rabies endemic areas in Bhutan = 2020 MCQ 19), 29 (drug of
choice for mange in dog = 2022 MCQ 16).
Kept although similar: MCQ 3 (notifiable diseases) and 28 (anthrax) - the only similar live items are NEW short answers Claude
wrote (2022 SAQ 1, 2021 SAQ 5), so the real RCSC items are kept; MCQ 7 (common parasites of yaks: gid and warble fly) - live items
ask the nervous parasite of yak and the tapeworm behind gid; MCQ 9 (disease spread in dog urine that can cause abortion) - the live
2025 MCQ asks how leptospirosis is transmitted; MCQ 5 (CNVR) - live long questions describe the CNVR procedure, not this ask.
MCQ 1 updated: the OIE was renamed the World Organisation for Animal Health (WOAH) in 2022, so the stem now asks the acronym used
until 2022 (key OIE). MCQ 13 'tribal' kept as printed.
Replaced (marked new): 18 (carnivorous fish 'not promoted in Bhutan' - trout: Bhutan has since set up trout farms and promotes
trout culture in cold-water areas, so the 2012 answer is out of date), 22 (which drug category takes most of the Department of
Livestock's spending - a Bhutan budget fact that could not be confirmed). 17 real + 2 new = 19 MCQs load.
Web check: MCQ 17 (sheep losing competitiveness and declining fast) - Jakar sheep fell by about 80% from about 11,000 (2003) to
under 2,000 (2014): Pastoralism journal, 'Sheep farming in the highlands of Bhutan' (2017),
https://pastoralismjournal.springeropen.com/articles/10.1186/s13570-017-0078-0 ; BBS report on the national decline in sheep,
https://www.bbs.bt/country-witnesses-decline-in-sheep-population-according-to-national-sheep-farm . Key d kept.
Short answers re-marked 5 -> 6: SAQ 1 (eclampsia in an Apso bitch; a 1, b 1, c 1, d 1 -> 1.5, e 1 -> 1.5), SAQ 2 (grain/ torma
overload - rumen acidosis; a 1, b 1, c 1 -> 1.5, d 1, e 1 -> 1.5), SAQ 4 (oesophageal choke with an apple; a 1, b 1 -> 1.5,
c 1 -> 1.5, d 2). SAQ 3 (fenbendazole for a heifer): part a (how much 25% powder at 5 mg/kg) is the same calculation as the live
2015 MCQ 23 (25% w/w powder at 5 mg/kg for a 250 kg cow) - left out (recorded); parts b (1 -> 1.5), c (2 -> 3) and d (1 -> 1.5)
load as a, b, c. Two new short answers (pyometra in a bitch, colic in a horse; marked new) complete the six-question layout.
Section B (50 + 50 -> 20-mark long questions): Case 1 (FMD) repeats live FMD questions in every part - (a) serotypes in Bhutan and
the predominant one = 2022 Question 3 part 1; (b) samples and preservative = 2022 Question 2 part 2; (c) modes of transmission =
2013 Question 1 part 1; (d) prevention and control of spread to other villages and bordering dzongkhags = 2013 Question 1 part 2
(outbreak control) and 2015 Question 4 part 2 (border areas) - the whole case is recorded, not loaded. Case 2 (rabid cow): (a)
sample for laboratory confirmation repeats 2018 SAQ 3 a (and the 2022 MCQ on the rabies sample) - recorded, not loaded. (b) tests
(5), (c) advice to the family (5) and (d) modes of transmission (10) form Question 1 (20, marks as printed); (e) prevention and
control of rabies in Bhutan (25) becomes Question 2, re-marked to 20. So 2 long questions load (not padded). Kept although similar:
(b) lists the confirmatory tests (the live 2022 MCQ asks only the gold standard test).
No figures in this paper.
To check by an expert: SAQ 3 b (fenbendazole against liver fluke - textbook answer that it is not reliable against adult Fasciola
at the normal dose; doses), MCQ 2 (OIE target diseases - brucellosis is in the only plausible option), MCQ 15 (Jatsa as the
preferred draught animal), drug doses in the short answers and long questions (standard textbook values), Bhutan rabies programme
details in Section B Question 2.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Veterinary Science): BCSE 2012, batch 1"
GROUP_TAG = "vet2012"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "veterinary-science"
ADDS_TO_PAPER = True  # 2025 is the latest Veterinary Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2012 Main Examination, Technical Paper III, Veterinary Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Veterinary Science"

_M = [
    (1, "Until 2022, the World Organisation for Animal Health was known by the acronym:", ["WHO", "OIE", "SPSS", "WMO"]),
    (2, "Following the global declaration of freedom from Rinderpest disease, the World Organisation for Animal Health has targeted elimination of high impact animal diseases, which are:", ["Johne's disease, Salmonellosis, Anthrax and Swine fever", "Fascioliasis, Listeriosis, Ringworm and Black Quarter", "Foot and Mouth Disease, Peste des Petits Ruminants, Brucellosis and Rabies", "Bluetongue, Strangles, Tetanus and Toxoplasmosis"]),
    (3, "In the livestock legislation, the animal diseases which are legally required to be reported are called:", ["Endemic diseases", "Emerging diseases", "Exotic diseases", "Notifiable diseases"]),
    (4, "The first outbreak of Avian Influenza (H5N1) in Bhutan occurred in the year:", ["2005", "2006", "2010", "2008"]),
    (5, "The procedure used for dog population management and rabies control project in Bhutan is:", ["Impounding of dogs", "Catch, Neuter, Vaccinate and Release", "Extermination of dogs", "Translocation of dogs"]),
    (6, "The World Rabies Day is celebrated on one of the following date of every year:", ["27th September", "28th September", "28th July", "28th October"]),
    (7, "Parasitic infections commonly observed in the yak population of Bhutan are:", ["Fascioliasis and Strongylus vulgaris", "Trichuris spp and Pinworms", "Gid (Tapeworm) and Warble fly (Hypoderma)", "Coccidia and Giardia"]),
    (8, "Dairy farmer groups around Thimphu and Paro are currently selling fresh milk to Thimphu city. It is important to educate the public as consumption of fresh milk without pasteurization can transmit following disease/s:", ["Black quarter", "Bovine Virus Diarrhoea", "Infectious Bovine Rhinotracheitis", "Bovine Tuberculosis, Brucellosis, Rabies and Anthrax"]),
    (9, "The numbers of pet owners in Thimphu are increasing every year. As a veterinarian we need to advise especially the pregnant women because one of the following diseases can spread through the urine of dogs and cause abortion:", ["Leptospirosis", "Actinomycosis", "Brucellosis", "Lyme disease"]),
    (10, "Migratory waterfowl are considered as an important source of poultry viral infection of which of the following disease:", ["Infectious bronchitis", "Avian Influenza", "Newcastle disease", "Avian Encephalomyelitis"]),
    (11, "A concept that is gaining global momentum in preventing epidemic or epizootic disease and for maintaining ecosystem integrity is called:", ["Public and Ecosystems Health", "One World One Health", "Environment and Natural Health", "Human and Wild Life Health"]),
    (12, "Four major animal diseases that have topped the International Zoo-Sanitary agenda over the last few years were:", ["Tuberculosis, Brucellosis, Anthrax and Black Quarter", "Avian Influenza, Bovine Spongiform Encephalopathy, FMD and Rabies", "Johne's disease, Coccidiosis, Rinderpest and Bluetongue", "Mastitis, Salmonellosis, Gumboro and Newcastle disease"]),
    (13, "Which of the following bovine species is primarily reared as meat animal by tribal people of North-Eastern India but used in Bhutan for production of hybrids for dairy and draught purpose:", ["Bos frontalis", "Bos gaurus", "Bos grunniens", "Bubalus bubalis"]),
    (14, "An appropriate animal reproduction option for Bhutan that can \"concentrate breeding and calving periods\" to match fodder availability could be:", ["Introduction of sexed semen", "Estrus synchronization", "Embryo transfer", "Cloning"]),
    (15, "Which of the following bovine/ cattle types is the most preferred draught animal for ploughing agriculture land in Bhutan:", ["Jersey crossbred bullock (Jersey x indigenous Thrabum)", "Jatsa (F1 hybrid male of Mithun x indigenous Thrabum)", "Indigenous Nublang bullock", "Brown Swiss crossbred bullock (Brown Swiss x indigenous Thrabum)"]),
    (16, "Which one of the following farming systems in Bhutan offers immediate potential for organic livestock production:", ["Commercial dairy farming", "Traditional yak farming", "Commercial poultry farming", "Commercial pig farming"]),
    (17, "Which of the following livestock species is losing economic competitiveness and undergoing fast population decline in Bhutan:", ["Goat", "Cattle", "Poultry", "Sheep"]),
    (18, "Which of the following fish species is highly carnivorous and it is currently not promoted in Bhutan as its large-scale introduction is feared to impact on indigenous fish population:", ["Tilapia", "Grass carp", "Trout", "Mahseer"]),
    (19, "A popular winter fodder crop widely adopted by the dairy farmers in Bhutan is:", ["Oat", "Maize", "Barley", "Sweet Buckwheat"]),
    (20, "An important development strategy used for promotion of livestock enterprise in Bhutan is:", ["Contract Farming", "Formation of farmers groups and co-operatives", "Foreign Direct Investment", "Large-Scale Intensification"]),
    (21, "If our pet dog or cat has a circular spot on its skin, what infection are we most likely to get through its contact?", ["Tapeworm", "Ringworm", "Pinworm", "Roundworm"]),
    (22, "The Department of Livestock, Bhutan spends majority of annual expenditures for which category of veterinary drugs, medicines or vaccines:", ["Antibiotics", "Ecto and Endo-parasitic drugs", "Vaccines", "Hormonal drugs"]),
    (23, "A highly contagious disease of horses characterized by the swelling of the lymph nodes under the jowl and around the throatlatch area is:", ["Strangles", "Equine colic", "Pink eye", "Lockjaw"]),
    (24, "Major difference between swine flu (H1N1) and bird flu (H5N1) is:", ["H1N1 causes higher mortality in humans compared to H5N1", "H1N1 spreads rapidly from person to person compared to H5N1", "H1N1 is Influenza type A virus while H5N1 is Influenza type B virus", "H5N1 is zoonotic disease while H1N1 is not a zoonotic disease"]),
    (25, "A farmer reports that his Jersey cow has calved two days ago and is lying in a recumbent position with her head tucked into her flank. What is your diagnosis?", ["Botulism", "Milk fever", "Mastitis", "Tetanus"]),
    (26, "An apex body for coordination of animal health activities in Bhutan is:", ["Livestock Central Store, Phuntsholing", "Regional Livestock Development Centre, Tsimasham", "National Centre for Animal Health, Serbithang", "National Animal Hospital, Chubachu"]),
    (27, "Rabies outbreak in Bhutan is frequently observed in one of the following geographical areas:", ["Areas bordering Tibet, P.R. China in the North", "Areas bordering India in the South", "East central Bhutan of Bumthang and Trongsa", "Western central Bhutan of Punakha and Wangdiphodrang"]),
    (28, "A cow has died suddenly with un-clotted bloody discharge from the nose, mouth and other openings. Which one of the following is the most likely disease?", ["Campylobacteriosis", "Ketosis", "Anthrax", "Johne's disease"]),
    (29, "A drug of choice for treatment of a sarcoptic mange in dog is:", ["Ivermectin", "Calamine lotion", "Betadine ointment", "Amitraz"]),
    (30, "A rapid diagnostic assay employed for differential diagnosis of avian influenza from Newcastle disease and Infectious bronchitis is:", ["Hemagglutination-Inhibition test", "Real Time Reverse Transcription-Polymerase Chain Reaction", "Enzyme-Linked Immuno Sorbent Assay", "Agar gel immunodiffusion test"]),
]
import json as _json
MCQ = _json.dumps([{"n": n, "stem": s, "opts": o} for n, s, o in _M], ensure_ascii=False)

KEY = {
    1: ("b", "OIE (Office International des Epizooties) was the acronym until May 2022, when the organisation adopted WOAH; WHO is the human health body and WMO the meteorological body."),
    2: ("c", "After rinderpest was declared eradicated (2011), OIE/ FAO global strategies targeted FMD (2012 global strategy), PPR (eradication by 2030) and rabies (zero dog-mediated human deaths by 2030); the other lists hold no such targets."),
    3: ("d", "Diseases that must by law be reported to the veterinary authority are notifiable (reportable) diseases."),
    5: ("b", "Bhutan's national dog population management and rabies control programme uses Catch, Neuter, Vaccinate and Release (CNVR) of free-roaming dogs."),
    7: ("c", "Gid (coenurosis, the larval stage of the dog tapeworm Taenia multiceps in the brain) and warble fly (Hypoderma) grubs are well-known parasitic problems of yaks; Strongylus vulgaris is a horse parasite."),
    9: ("a", "Leptospires are shed in the urine of infected dogs; human leptospirosis in pregnancy can cause abortion or fetal death."),
    12: ("b", "Avian influenza, BSE, FMD and rabies (zoonotic, transboundary, high-impact diseases) dominated the international animal health (zoo-sanitary) agenda."),
    13: ("a", "Bos frontalis (mithun) is a meat animal of the tribes of north-east India; in Bhutan mithun bulls are crossed with local cattle to produce Jatsa/ Jatsham hybrids for milk and draught."),
    14: ("b", "Oestrus synchronisation (hormones such as prostaglandin or progestagens) brings cows into heat together, so breeding and calving can be timed to the fodder season."),
    15: ("b", "The Jatsa, the F1 male of mithun x local (Thrabum/ Siri) cattle, is large and strong and is the most prized draught bullock in Bhutan."),
    16: ("b", "Traditional yak herding on natural high pastures uses almost no purchased chemicals, feed or drugs, so it is closest to organic production."),
    17: ("d", "Sheep numbers have fallen sharply in Bhutan (e.g. Jakar sheep down by about 80% in a decade) as wool and sheep rearing became less attractive than other income."),
    19: ("a", "Oats are the main winter fodder crop grown by Bhutanese dairy farmers (often with vetch) for green feed or hay."),
    20: ("b", "Livestock development in Bhutan works through farmers' groups and cooperatives (e.g. milk producer groups) to pool production and marketing."),
    24: ("b", "Pandemic H1N1 (2009) spread easily from person to person; H5N1 rarely spreads between people but has a much higher fatality rate. Both are influenza A and both have animal origins."),
    28: ("c", "Sudden death with dark, unclotted blood from the natural openings is typical of anthrax (Bacillus anthracis); the carcass must not be opened."),
    30: ("b", "Real-time RT-PCR detects and types the viral RNA within hours and distinguishes AI from Newcastle disease and infectious bronchitis viruses."),
}
T = TOPIC
saq6 = lambda *a, **k: saq(*a, marks=6, **k)
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "Which of the following fish feeds mainly on aquatic plants and is used in composite (polyculture) carp farming to control pond weeds?", ["Grass carp", "Silver carp", "Common carp", "Brown trout"], "a",
            "Grass carp (Ctenopharyngodon idella) is a macrophyte feeder; silver carp eats phytoplankton, common carp is a bottom omnivore and trout is carnivorous."),
    new_mcq(2, T, "Oxytetracycline, widely used in livestock practice, belongs to which class of antimicrobial drugs?", ["Tetracyclines", "Aminoglycosides", "Beta-lactams (penicillins)", "Sulphonamides"], "a",
            "Oxytetracycline is a broad-spectrum tetracycline that inhibits bacterial protein synthesis (30S ribosome); streptomycin/ gentamicin are aminoglycosides."),
]
Q += [
    saq6(1, T, """A two and a half year old female Apsoo dog is presented to you with a history of panting, restlessness, anxiety, drooling and clamping of the jaws, stiff gait and staggering. The owner informs you that her dog gave birth to four active and healthy pups two weeks ago. On physical examination, you notice that the dog is unable to rise and the head and neck are extended with twitching of the local muscles and frequent convulsions. The pupils are dilated and body temperature is elevated (41.5°C).
a) What is the disease condition in question? (1 mark)
b) Mention two synonyms for the above disease. (1 mark)
c) What causes the disease? (1 mark)
d) How would you treat this disease? (1.5 marks)
e) What advice would you give to the owner to prevent this disease if the owner wishes to breed again? (1.5 marks)""",
        [("a) Eclampsia (acute puerperal hypocalcaemia) of the bitch", 1),
         ("b) Puerperal tetany; lactation tetany; milk fever of bitches; puerperal hypocalcaemia (any two)", 1),
         ("c) Low blood calcium (hypocalcaemia) from heavy calcium loss into milk during peak lactation (2-4 weeks after whelping), worse with large litters, poor diet or calcium supplements in pregnancy", 1),
         ("d) Slow IV 10% calcium gluconate (about 0.5-1.5 ml/kg over 10-30 min) with heart monitoring; diazepam for persistent seizures; cool the dog; then oral calcium and vitamin D; remove pups for 24 h and feed them by hand/ wean early", 1.5),
         ("e) Balanced commercial diet in pregnancy with correct Ca:P - no extra calcium supplements in pregnancy; good diet and calcium supplementation during lactation; supplement pups early with food to reduce suckling; watch closely after whelping; consider not breeding again (likely to recur)", 1.5)],
        """a) Eclampsia (puerperal tetany) - acute hypocalcaemia of the lactating bitch, typically 1-4 weeks after whelping, as here.
b) Synonyms: puerperal tetany, lactation tetany, puerperal hypocalcaemia, 'milk fever' of bitches.
c) Cause: a fall in blood (ionised) calcium because large amounts of calcium go into the milk at peak lactation, more than the diet and bone can supply. Risk factors are small breeds such as the Apso, large litters, a poor diet, and giving calcium supplements during pregnancy (which suppresses parathyroid hormone). Low calcium makes nerves over-excitable, causing tremors, tetany, convulsions and high temperature from muscle activity.
d) Treatment is an emergency: give 10% calcium gluconate slowly by intravenous injection (about 0.5-1.5 ml/kg over 10-30 minutes) while listening to the heart and stopping if the heart rate slows or becomes irregular; diazepam if seizures continue; cool the dog if the temperature stays high; then oral calcium (e.g. calcium carbonate) with vitamin D for the rest of lactation. Take the pups off the bitch for 24 hours and feed them milk replacer, then wean early or limit suckling.
e) Prevention next time: feed a good-quality, balanced diet (puppy or lactation food) with the correct calcium-phosphorus ratio during pregnancy but do not give extra calcium supplements in pregnancy; give calcium supplements and plenty of food during lactation; introduce solid food to the pups early (about 3 weeks) to reduce the drain on the bitch; watch her closely in the weeks after whelping. Because eclampsia tends to recur, the owner may be advised not to breed her again."""),
    saq6(2, T, """A farmer had performed "Rimdro" (puja) in his house two days ago. All leftover food and "Torma" made of wheat flour during the puja were fed to his cow. Next morning, the farmer noticed that his cow refused to eat and appeared dull with a distended abdomen. Immediately, the farmer called you to attend to his cow's illness. On physical examination, you observed that the rumen is distended and showed atony, with increased pulse and respiratory rates, sunken eyes and loss of dermal elasticity.
a) In your opinion, what could be the disease condition of the cow? (1 mark)
b) What laboratory tests would you perform to confirm your diagnosis? (1 mark)
c) What is your first line of treatment and explain the rationale behind your treatment? (1.5 marks)
d) What is your prognosis for this case and why? (1 mark)
e) What advice would you give to the farmer to prevent this disease condition in future? (1.5 marks)""",
        [("a) Acute rumen (lactic) acidosis - grain/ carbohydrate overload (carbohydrate engorgement) from wheat flour torma", 1),
         ("b) Rumen fluid: pH below 5.5 (often 4-5), milky grey sour smell, few/ dead protozoa, Gram-positive (Streptococcus bovis, lactobacilli) flora; blood: raised PCV (dehydration), low pH/ bicarbonate, raised L-lactate; urine pH low", 1),
         ("c) Remove the cause and correct acidosis and dehydration: oral alkalis (magnesium oxide/ hydroxide or sodium bicarbonate) in water, rumen lavage or rumenotomy in severe cases; IV fluids with sodium bicarbonate; thiamine, antihistamine, calcium; hay only; rationale - neutralise rumen acid, restore fluid and blood pH, prevent rumenitis and laminitis", 1.5),
         ("d) Prognosis: fair if treated early (alert, rumen pH above 5, mild dehydration); guarded to poor here because of marked dehydration (sunken eyes, skin tent), raised heart rate and rumen atony; complications - rumenitis, liver abscess, laminitis, fungal rumenitis", 1),
         ("e) Do not feed large amounts of leftover puja food, torma, grain, flour or rice at once; keep such food out of reach; introduce concentrates gradually; feed roughage first; if eaten accidentally call the vet early", 1.5)],
        """a) Acute rumen acidosis (lactic acidosis, carbohydrate engorgement or 'grain overload') caused by eating a large amount of wheat flour torma and leftover food. Rapid fermentation of the starch produces lactic acid, the rumen pH falls, the rumen stops moving, and acid draws water into the rumen, so the cow becomes dehydrated.
b) Laboratory tests: rumen fluid collected by stomach tube or rumenocentesis - pH (below 5.5, often 4-5 in severe cases), milky-grey colour and sour smell, absent or dead protozoa and a Gram-positive flora (Streptococcus bovis, lactobacilli) on a stained smear; blood - raised PCV and total protein (dehydration), low blood pH and bicarbonate, raised L-lactate; low urine pH.
c) First line of treatment: stop all grain and give only hay and water. Neutralise the rumen acid with oral magnesium hydroxide or magnesium oxide (about 1 g/kg) or sodium bicarbonate dissolved in water by stomach tube; in severe cases flush out the rumen contents by rumen lavage or remove them by rumenotomy. Correct dehydration and systemic acidosis with intravenous fluids containing sodium bicarbonate (isotonic 1.3% solution). Supportive drugs: thiamine (vitamin B1), antihistamines, calcium borogluconate, and antibiotics (procaine penicillin) to reduce rumenitis and liver abscess; transfer of rumen fluid from a healthy cow helps restore the flora. Rationale: removing and neutralising the acid stops further damage to the rumen wall, restoring fluids and blood pH saves the circulation, and supportive drugs prevent complications.
d) Prognosis: guarded to poor. The cow is already dehydrated (sunken eyes, poor skin elasticity) with a fast heart rate and rumen atony, signs of severe acidosis; recovery is good only when treated early, and survivors may develop rumenitis, fungal infection, liver abscesses or laminitis.
e) Advice: never feed large quantities of leftover puja food, torma, flour, rice, grain or fermented foods to cattle at one time; keep them out of reach or share small amounts over many days; change feed gradually and always give plenty of roughage (hay, straw) first; call the veterinarian early if a cow has eaten a large amount."""),
    saq6(3, T, """A farmer presented to you the laboratory result of the faecal examination of his cattle, and one of his heifers had a worm load of 900 EPG of Strongyloides. The parasitologist from NCAH had recommended fenbendazole. The body weight of the heifer is 150 kg, and the fenbendazole available at your clinic is 25% w/w powder. The dose rate of fenbendazole is 5 mg per kg body weight.
a) What advice would you give to this farmer after giving fenbendazole to his heifer? (1.5 marks)
b) Is fenbendazole indicated for liver fluke? If so, what is the dosage? (3 marks)
c) Mention other benzimidazoles available in Animal Health Centres in Bhutan. (1.5 marks)""",
        [("a) Withdrawal periods for meat (about 2 weeks) and milk if lactating; repeat faecal test/ re-treat after 3-4 weeks; deworm the herd regularly; clean, dry housing, remove dung, avoid wet bedding (Strongyloides larvae penetrate skin); pasture rotation; good feeding", 1.5),
         ("b) At the normal dose (5-7.5 mg/kg) fenbendazole is not effective against adult Fasciola; higher doses (e.g. about 10-25 mg/kg) act only partly on adult flukes and not on immature flukes, so it is not the drug of choice; use a flukicide - triclabendazole 12 mg/kg (all stages), albendazole 10 mg/kg (adult flukes), oxyclozanide or closantel", 3),
         ("c) Albendazole, oxfendazole, mebendazole, triclabendazole, thiabendazole (any two or three)", 1.5)],
        """(Dose for the heifer, for reference: 150 kg x 5 mg/kg = 750 mg fenbendazole = 3 g of the 25% powder.)
a) Advice after deworming: observe the meat withdrawal period (about 14 days) and, if the animal is in milk, the milk withdrawal period on the label; re-examine dung after 3-4 weeks and repeat treatment if eggs are still present; deworm the other young stock at the same time and plan regular deworming (e.g. before and after the monsoon) on the advice of the veterinarian; keep the shed clean and dry and remove dung daily, because Strongyloides larvae live in damp bedding and can enter through the skin; rotate pastures and avoid overcrowding; feed the heifer well so she builds resistance.
b) Fenbendazole is not a good choice for liver fluke. At the normal roundworm dose (5-7.5 mg/kg) it has no useful effect on Fasciola; at much higher doses (around 10-25 mg/kg) it acts only partly against adult flukes and not against immature flukes. For fasciolosis use a flukicide: triclabendazole 12 mg/kg orally (effective against immature and adult flukes), albendazole 10 mg/kg orally (adult flukes only), or oxyclozanide or closantel. (Expert to confirm the dose used in Bhutan.)
c) Other benzimidazoles: albendazole, oxfendazole, mebendazole, thiabendazole and triclabendazole (albendazole bolus/ suspension is the commonest in animal health centres).""",
        issues=["Fenbendazole against liver fluke: textbook answer (not reliable against adult Fasciola at the normal dose); an expert should confirm Bhutan's recommended flukicides and doses and the benzimidazoles stocked in animal health centres."]),
    saq6(4, T, """You are posted as a Veterinary Officer at the Dzongkhag Veterinary Hospital (DVH), Paro. One day, a farmer from Kichu calls you and requests you to attend to an emergency case. On arrival at the farmer's house, you notice that the cow has distension of the rumen, especially in the upper left flank. The cow is in discomfort, gets up and lies down frequently, kicking at the belly. Dyspnoea is marked and accompanied by mouth breathing, protrusion of the tongue, salivation and extension of the head. The farmer informs you that his two cows were busy eating apples from the basket two hours ago. On physical examination, you notice an apple lodged inside the oesophagus at the mid level of the neck.
a) What is the name of the disease condition? (1 mark)
b) What emergency procedure would you undertake to save the life of this cow? (1.5 marks)
c) What non-surgical method would you use to remove the apple from the oesophagus? (1.5 marks)
d) In case you fail to remove the apple from the oesophagus by a non-surgical method, what surgical operation would you undertake? Briefly explain the surgical operation. (2 marks)""",
        [("a) Oesophageal obstruction (choke) with secondary free-gas ruminal tympany (bloat)", 1),
         ("b) Relieve the bloat at once: trocar and cannula into the rumen at the left paralumbar fossa (highest point of distension) to release gas; keep the cow standing, head lowered", 1.5),
         ("c) Sedation (xylazine) and antispasmodic/ smooth-muscle relaxant; massage the apple up the neck towards the mouth and remove by hand through a mouth gag/ speculum; or gently push it down into the rumen with a lubricated probang/ stomach tube (with care)", 1.5),
         ("d) Oesophagotomy: left jugular furrow incision over the obstruction under local anaesthesia/ sedation, separate tissues, incise oesophagus longitudinally, remove the apple, close mucosa and muscle in two layers with absorbable sutures, skin closed; post-op antibiotics, no solid feed for several days (soft feed/ fluids), watch for fistula/ stricture", 2)],
        """a) Oesophageal obstruction ('choke') by an apple, with secondary free-gas ruminal tympany (bloat) - the cow cannot belch, so gas accumulates in the rumen, distending the left flank and pressing on the diaphragm, causing severe dyspnoea.
b) Emergency: relieve the bloat immediately by rumen puncture with a trocar and cannula at the left paralumbar fossa (at the point of greatest distension, midway between the last rib and the point of the hip), letting the gas out slowly and leaving the cannula in place; keep the cow standing with the head lowered. A stomach tube cannot pass the obstruction, so the trocar is the life-saving step.
c) Non-surgical removal: sedate the cow lightly (e.g. xylazine) and give a smooth-muscle relaxant/ antispasmodic (e.g. hyoscine-butylscopolamine) to relax the oesophagus; with a mouth gag in place, massage the apple gently upwards along the neck towards the pharynx and remove it by hand through the mouth. If it cannot be brought up, it may be gently pushed down into the rumen with a well-lubricated probang or flexible stomach tube - with great care, because force can rupture the oesophagus.
d) Surgery - oesophagotomy: restrain the cow standing (or in right lateral recumbency), sedate and infiltrate local anaesthetic along the left jugular furrow over the apple. Make a skin incision of about 10-15 cm over the obstruction, separate the muscles bluntly, avoiding the jugular vein, carotid artery and vagosympathetic trunk, and lift out the oesophagus. Make a longitudinal incision through the oesophageal wall over the apple (or just behind it on healthy tissue) and remove it. Close the mucosa and the muscle layer separately with absorbable sutures (e.g. simple interrupted/ continuous), then close the subcutaneous tissue and skin. Afterwards give antibiotics and anti-inflammatory drugs, withhold solid feed for several days (fluids, gruel or soft feed only) and watch for leakage, fistula or stricture.""",
        issues=["Drug doses and surgical steps are standard textbook values: an expert should check them."]),
    dict(saq6(5, T, """A 7-year-old unspayed bitch is brought to you about six weeks after her last heat. She drinks and urinates a lot, is dull, has lost her appetite and has a foul-smelling, blood-tinged pus discharge from the vulva.
a) What is your diagnosis, and how would you confirm it? (2 marks)
b) What is the treatment of choice, and when may medical treatment be tried? (2 marks)
c) How can this condition be prevented? (2 marks)""",
        [("a) Open-cervix pyometra (pus in the uterus, cystic endometrial hyperplasia under progesterone in dioestrus, E. coli); confirm by history, abdominal ultrasound or radiograph (enlarged fluid-filled uterus), CBC (neutrophilia with left shift), biochemistry (azotaemia), cytology of discharge", 2),
         ("b) Emergency ovariohysterectomy after stabilising with IV fluids and broad-spectrum antibiotics; medical treatment (aglepristone, prostaglandin F2alpha/ cloprostenol with antibiotics) only for young, valuable breeding bitches with open cervix and stable condition", 2),
         ("c) Spay bitches not meant for breeding; avoid oestrogen/ progestogen injections for heat control or mismating; check bitches after each heat; breed early in life", 2)],
        """a) Diagnosis: open-cervix pyometra - a uterus filled with pus, which develops in the dioestrus phase (4-8 weeks after heat) when progesterone causes cystic endometrial hyperplasia and bacteria (mostly E. coli) ascend from the vagina. Polydipsia and polyuria come from bacterial toxins affecting the kidneys. Confirm with abdominal ultrasound (a large, fluid-filled, thick-walled uterus) or radiographs, a blood count (high white cell count with a left shift), biochemistry (raised urea and creatinine, high globulin) and cytology of the discharge (degenerate neutrophils and bacteria).
b) Treatment of choice: ovariohysterectomy (spaying) as soon as the bitch is stabilised with intravenous fluids and broad-spectrum antibiotics (e.g. amoxicillin-clavulanate or enrofloxacin), because the condition can lead to septicaemia, uterine rupture and death. Medical treatment - aglepristone (progesterone receptor blocker) and/ or low-dose prostaglandin F2alpha or cloprostenol to open the cervix and empty the uterus, with antibiotics - may be tried only in young, valuable breeding bitches that are stable, with an open cervix; it often recurs, and she should be bred at the next heat.
c) Prevention: spay bitches that are not meant for breeding (the most effective measure); avoid hormone injections (oestrogens or progestogens) used to prevent heat or pregnancy; watch breeding bitches closely 1-2 months after each heat; breed bitches while young rather than keeping them intact for many years."""), real=False, new=True),
    dict(saq6(6, T, """A pack pony used to carry loads to a highland village is found rolling, pawing the ground, looking at its flanks and sweating, two hours after it was given a large feed of maize.
a) What is the condition, and list its common causes in horses. (2 marks)
b) What would you check in your clinical examination? (2 marks)
c) Outline the first aid and treatment. (2 marks)""",
        [("a) Colic (abdominal pain); causes - spasmodic colic, gas (flatulent) colic, impaction (large colon), grain overload, sudden feed change, poor teeth, parasites (large strongyles, tapeworms), dehydration, sand, torsion/ displacement", 2),
         ("b) Heart rate (above 60/min serious), mucous membrane colour and capillary refill, respiration, temperature, gut sounds on both sides, abdominal distension, nasogastric tube for reflux, rectal examination, degree and persistence of pain, dehydration (PCV)", 2),
         ("c) Walk gently, prevent violent rolling, remove feed; analgesics/ spasmolytics (flunixin meglumine 1.1 mg/kg IV, butylscopolamine, xylazine), nasogastric tube to relieve gas/ reflux, liquid paraffin/ water and electrolytes for impaction, IV fluids; refer for surgery if pain persists, heart rate rises or reflux/ torsion signs", 2)],
        """a) Colic - abdominal pain, most often from the stomach or intestines. Common causes: spasmodic colic (gut spasm), gas (flatulent) colic and grain overload after a large feed of grain such as maize, impaction of the large colon (dry fodder, little water, heavy work), sudden change of feed, poor teeth, parasites (large strongyles, tapeworms), sand, and serious displacements or twisting (torsion) of the intestine.
b) Examination: heart rate (above 60 per minute suggests a serious problem), colour of the mucous membranes and capillary refill time, breathing rate, temperature, sweating, degree and persistence of pain; listen for gut sounds on both flanks; look for abdominal distension; pass a nasogastric tube to check for gas or fluid reflux from the stomach; rectal examination for impaction, gas-filled loops or displaced bowel; check dehydration (skin tent, PCV).
c) First aid and treatment: remove all feed; walk the pony gently and stop it rolling violently; give pain relief and spasmolytics - flunixin meglumine 1.1 mg/kg IV, hyoscine-butylscopolamine, or xylazine for severe pain; pass a nasogastric tube to release gas or stomach fluid; for impaction or grain overload give liquid paraffin (mineral oil) with water and electrolytes by tube, and IV fluids if dehydrated. Refer for surgery if pain continues despite pain relief, the heart rate keeps rising, there is reflux or a rectal finding of displacement or torsion. Prevent by regular deworming and dental care, gradual feed changes, plenty of water and avoiding large grain feeds."""), real=False, new=True),
]

RAB = """Question 1: A rabid cow at Samdrupjongkhar (laboratory confirmation, advice and transmission)
You are posted at the Dzongkhag Veterinary Hospital, Samdrupjongkhar, and one day a farmer from a nearby village requests you to check and examine one of his milking cows, which is showing abnormal behaviour. When you reach the farmer's house, you notice drooling of saliva, an alert appearance with ears held erect and staring eyes in this cow. The cow is sensitive to sound and movement, with an incoordinated gait. All these signs and symptoms make you think that this is a rabid cow. The cow eventually died 3 days after your visit and the farmer again requested your service."""
RAB2 = """Question 2: Rabies in Bhutan (prevention and control)
You are posted at the Dzongkhag Veterinary Hospital, Samdrupjongkhar. A milking cow in a nearby village showed drooling of saliva, an alert appearance with ears held erect, staring eyes, sensitivity to sound and movement and an incoordinated gait, and died three days later; rabies was suspected."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("vet2012", 1, T, RAB, items=[
    it("1. What are the tests for laboratory confirmation of rabies?", 5,
       [("Fluorescent antibody test (FAT/ dFAT) on fresh brain smears (brainstem, hippocampus, cerebellum) - gold standard (WOAH/ WHO)", 2),
        ("Other tests: direct rapid immunohistochemical test (dRIT); RT-PCR/ real-time RT-PCR; virus isolation - mouse inoculation test or cell culture (rabies tissue culture infection test); histopathology for Negri bodies (Seller's stain) - not reliable alone", 2),
        ("Rapid immunochromatographic (lateral flow) tests as screening only; serology (RFFIT/ FAVN, ELISA) measures vaccine antibodies, not used for diagnosis in the dead animal", 1)],
       """Laboratory confirmation is done on brain tissue (brainstem, hippocampus/ Ammon's horn, cerebellum) collected after death:
1. Fluorescent antibody test (FAT/ direct FAT) on brain impression smears - the gold standard recommended by WOAH and WHO, rapid and highly sensitive.
2. Direct rapid immunohistochemical test (dRIT) - a light-microscope alternative to FAT.
3. Molecular tests: conventional or real-time RT-PCR to detect rabies virus RNA (also used to type the virus).
4. Virus isolation: rabies tissue culture infection test (neuroblastoma cells) or mouse inoculation test, used to confirm doubtful FAT results.
5. Histopathology for Negri bodies (Seller's stain) - a historical test with low sensitivity; a negative result does not rule out rabies.
Rapid immunochromatographic (lateral flow) kits can be used for screening in the field, but positives and negatives should be confirmed in the laboratory (NCAH). Serological tests (RFFIT, FAVN, ELISA) measure antibodies after vaccination and are not used to diagnose rabies in a dead animal."""),
    it("2. What advice would you give to this farmer and his family members who had either handled this cow or consumed milk from this cow?", 5,
       [("Risk assessment: contact of saliva with broken skin/ mucous membranes (e.g. putting a hand in the mouth while drenching) = exposure; drinking boiled/ pasteurised milk = negligible risk; raw milk = theoretical risk", 2),
        ("Wash any wounds/ contaminated skin at once with soap and running water for 15 minutes and apply antiseptic (povidone iodine/ alcohol)", 1),
        ("Go to the nearest hospital/ BHU at once for post-exposure prophylaxis (anti-rabies vaccine, and rabies immunoglobulin for category III exposure) as decided by the health worker; complete all doses", 1.5),
        ("Do not drink raw milk or eat meat from sick animals; bury the carcass deeply, disinfect the shed; report to health and livestock authorities; watch other animals", 0.5)],
       """1. Find out who had contact: people who handled the cow's mouth or saliva (drenching, feeding, examining) with cuts or scratches on their hands, or saliva on their eyes, nose or mouth, are exposed; people who only drank boiled or pasteurised milk are at negligible risk, while drinking raw milk carries a small, theoretical risk.
2. Anyone with saliva on broken skin or mucous membranes should immediately wash the area with plenty of soap and running water for about 15 minutes and apply an antiseptic such as povidone-iodine or alcohol.
3. Send all exposed people (and, to be safe, those who drank raw milk) to the nearest hospital or BHU without delay; the health worker will assess the exposure and give post-exposure prophylaxis - a full course of anti-rabies vaccine and rabies immunoglobulin for severe (category III) exposure. Rabies is almost always fatal once symptoms appear but is fully preventable if PEP is started early, so they must not wait for laboratory results and must complete every dose.
4. Do not consume milk or meat from the sick animal; bury the carcass deeply (after the brain sample is taken) and do not skin it; disinfect the shed; keep other animals under observation and vaccinate the farm dogs; the case is reported to the Dzongkhag livestock and health authorities (One Health response)."""),
    it("3. Describe the modes of transmission of rabies.", 10,
       [("Main route: bite of a rabid animal - virus in saliva introduced into the wound; dogs are the source of over 95% of human cases; in Bhutan stray dogs from across the southern border, also cattle bitten by dogs (dead-end hosts)", 3),
        ("Other routes: saliva on fresh scratches, open wounds or mucous membranes (eyes, nose, mouth) - licks; handling infected tissue/ carcasses, drenching rabid animals", 2),
        ("Rare routes: inhalation of aerosol (bat caves, laboratories), organ/ corneal transplant, possibly ingestion of raw infected milk/ meat (theoretical), transplacental (very rare)", 2),
        ("Pathogenesis: virus multiplies in muscle at the bite, travels along peripheral nerves to the CNS (incubation weeks to months; shorter for head bites), then to salivary glands - shed in saliva before signs", 2),
        ("Reservoirs: domestic dogs (urban cycle), wildlife - foxes, jackals, mongooses, bats (sylvatic cycle); cattle, horses, humans are dead-end hosts", 1)],
       """Rabies is caused by a lyssavirus that is present in the saliva of infected animals.
1. Bites: the main route. Virus in the saliva of a rabid animal is deposited in the bite wound. Domestic dogs cause more than 95% of human rabies; in Bhutan most outbreaks are in the southern dzongkhags bordering India, linked to free-roaming dogs crossing the border, and cattle are usually infected by dog bites.
2. Scratches and licks: saliva on fresh scratches, open wounds or mucous membranes (eyes, nose, mouth), for example when a farmer puts a hand in the mouth of a 'choking' rabid cow.
3. Handling infected tissues: butchering or skinning rabid animals or contact with brain tissue (laboratory and post-mortem work).
4. Rare routes: inhalation of aerosolised virus (caves with many bats, laboratories), organ and corneal transplants from undiagnosed donors, and possibly drinking raw milk or eating raw tissue of a rabid animal (a theoretical risk; no confirmed human case from properly boiled milk).
After entry the virus multiplies in muscle near the bite, enters peripheral nerves and travels to the spinal cord and brain (incubation usually 1-3 months, shorter for bites on the head and in children), then spreads along nerves to the salivary glands; animals shed virus in saliva a few days before signs appear. Reservoir hosts are dogs (urban cycle) and wild carnivores such as foxes, jackals and mongooses, and bats (sylvatic cycle); cattle, horses and humans are dead-end hosts that rarely pass it on."""),
])
Q += case("vet2012", 2, T, RAB2, items=[
    it("Describe the prevention and control measures of rabies adopted in Bhutan.", 20,
       [("Mass dog vaccination (annual anti-rabies vaccination of owned and free-roaming dogs, aim at least 70% coverage) and vaccination of livestock in outbreak areas/ ring vaccination", 4),
        ("Dog population management: nationwide Catch-Neuter-Vaccinate-Release (CNVR) of free-roaming dogs (national programme since 2009; the 2021-2023 Nationwide Accelerated Dog Population Management and Rabies Control Programme sterilised almost all free-roaming dogs), pet registration and microchipping, responsible pet ownership", 4),
        ("Outbreak response: notification (rabies is notifiable), quarantine and movement control, ring vaccination, surveillance and laboratory confirmation at NCAH/ regional labs, tracing of bite cases, safe carcass disposal", 4),
        ("Human side and One Health: post-exposure prophylaxis (vaccine and immunoglobulin) at hospitals/ BHUs, joint investigation by livestock and health (zoonotic disease committee), National Rabies Prevention and Control Plan; pre-exposure vaccination of high-risk staff", 4),
        ("Border and public measures: vigilance along the southern border, control of stray dog entry, waste management to reduce food for strays, public awareness/ education (World Rabies Day, schools), legislation (Livestock Act/ Rules), research and surveillance", 4)],
       """Bhutan follows a One Health approach to rabies, which is endemic mainly in the southern dzongkhags bordering India:
1. Dog vaccination: annual mass anti-rabies vaccination of owned and free-roaming dogs (and cats), aiming at 70% or more coverage, with intensified vaccination in high-risk southern areas; ring vaccination of dogs and livestock (cattle) around an outbreak.
2. Dog population management: the National Dog Population Management and Rabies Control Programme uses Catch, Neuter, Vaccinate and Release (CNVR) of free-roaming dogs (started around 2009); the Nationwide Accelerated Dog Population Management and Rabies Control Programme (2021-2023) aimed to sterilise and vaccinate all free-roaming dogs; pet dogs are registered and microchipped and responsible ownership is promoted.
3. Surveillance and outbreak response: rabies is a notifiable disease; suspected cases are reported, samples (brain) are confirmed by FAT at NCAH or the regional veterinary laboratories; outbreak areas are put under quarantine with movement restrictions, suspected animals are isolated or humanely destroyed, carcasses buried deeply, and contacts traced.
4. Human health side: free post-exposure prophylaxis (anti-rabies vaccine and rabies immunoglobulin) at hospitals and BHUs, wound care education, pre-exposure vaccination of high-risk staff (veterinary and laboratory workers); joint investigation by livestock and health staff under the national rabies prevention and control plan and zoonoses committees.
5. Border control and prevention of introduction: surveillance and control of stray dogs entering from across the southern border, checks on animal movement, and cooperation with Indian counterparts.
6. Public awareness and environment: education in schools and communities (World Rabies Day), proper garbage and slaughter-waste management so that stray dogs do not gather, and legislation (Livestock Act and rules) supporting control. Together these measures aim at zero human deaths from dog-mediated rabies by 2030.""",
       ),
])
for q in Q:
    if q["key"] in ("S1", "S2", "C1Q2"): q["issues"] = q.get("issues", []) + ["Drug doses and human PEP details are standard textbook values: an expert should check them against Bhutan's guidelines."]
    if q["key"] == "C2Q1": q["issues"] = q.get("issues", []) + ["Bhutan rabies programme details (CNVR start year, 2021-2023 accelerated programme, free PEP) should be checked by an expert."]
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (answer any five)", "type": "short_answer", "count": 6, "marks_each": 6, "answer_any": 5},
    {"title": "Section B: Long answer questions (answer any TWO)", "type": "passage", "count": 4, "marks_each": 20, "answer_any": 2},
]
