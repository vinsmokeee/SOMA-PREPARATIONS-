"""ME Technical Paper III (Subject Specialisation Paper), Animal Science, BCSE 2019 - real paper (PDF sent by the founder; exam held 13 Oct 2019).
Re-laid to the 2025 Animal Science layout (the latest): 30 MCQs, Part II any 5 of 6 short answers x 6, Section B any 2 of 4
long answers x 20. The 2019 paper had four short answers x 5 and two 50-mark cases (nine components in Case I; eight economics
parts and two health parts in Case II).
Repeats (same question already live for Animal Science, recorded as 2019 appearances, NOT loaded and not padded):
MCQ 1 (order of the ruminant stomachs), 2 (luteal cyst: hormone), 7 (improved temperate pasture mixture), 8 (HTST pasteurisation),
15 (poultry vaccination not official in Bhutan), 20 (full form of FCR), 23 (common predator of bees), 25 (fish reared in
the cold-water fishery in Haa), 26 (yogurt starter organism); short answer 2e (what is mastitis) was dropped from its question.
So Part I has 21 MCQs here.
Replaced by new MCQs of the same kind (marked new): 3 (tuber fodder for winter feeding in Bhutan: key not certain), 4 (agency
under the former Ministry of Agriculture and Forests: out of date after the 2022 restructuring), 10 (what Bhutan is self-sufficient
in: changes by year), 13 (percentage of pork produced in Bhutan: figure could not be confirmed), 16 (month of the 2019 HPAI report:
could not be confirmed), 28 (centre producing pork sausage, ham and bacon: agency names changed).
Kept although similar to a live item: MCQ 19 (year penicillin was discovered; the live item asks who discovered it) and MCQ 21 (gid
and Taenia multiceps; the live item asks the larval stage from the tapeworm side).
Fixes: MCQ 18 'Praziquintal' -> 'Praziquantel'; MCQ 24 'Peste des petit ruminants' -> 'Peste des petits ruminants'.
Short answers (re-marked 5 -> 6): 1 vaccination programme (a-e, 1.2 each; the FMD vaccine serotypes, the Bhutan poultry and pig
vaccines are FLAGGED for an expert); 2 dairy husbandry (a-d, 1.5 each; part d clarified as dry-matter intake as a % of body weight,
part e dropped as a repeat); 3 veterinary surgery (a 2.4, b-d 1.2 each). 4 (animal welfare) is a NEW question: the real parts on the
banned poultry housing system and the Bhutan animal welfare groups could not be confirmed, so only the road sign and chicken stunning
parts were kept inside a new question with a third part on transport. Two more new short answers (PPR; dystocia; marked new) make six.
Long answers (the cases, re-grouped into four of 20): 1 = Case I components 1, 2, 3, 8 (6 + 6 + 4 + 4); 2 = Case I components 4, 5, 6, 7, 9
(3 + 4 + 5 + 4 + 4); 3 = Case II economics of 500 layers and 500 broilers, parts a-f (3 + 3 + 3 + 3 + 4 + 4); 4 = Case II poultry waste, constraints,
biosecurity and vaccination (5 each). Long answer 3 uses illustrative costs and prices: an expert should check current Bhutan figures.
Long answer 3 partly overlaps the live 2020 broiler-farm question (500 broilers) but also covers layers: kept.
No figures.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Animal Science): BCSE 2019, batch 1"
GROUP_TAG = "animalsci2019"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "animal-science"
ADDS_TO_PAPER = True  # 2025 is the latest Animal Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Technical Paper III, Animal Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Animal Science"

MCQ = r"""[
{
"n": 1,
"stem": "Sequence of ruminant stomachs from anterior to posterior end are",
"opts": [
"omasum, rumen, reticulum and abomasum",
"rumen, reticulum, omasum and abomasum",
"rumen, omasum, reticulum and abomasum",
"abomasum, omasum, reticulum and rumen"
]
},
{
"n": 2,
"stem": "Maintenance of luteal cyst is due to the prolonged production of:",
"opts": [
"Oestrogen",
"Testosterone",
"Progesterone",
"Prostaglandin"
]
},
{
"n": 3,
"stem": "Which of the following Tuber fodder species is cultivated for winter feeding of livestock?",
"opts": [
"Radish",
"Carrot",
"Swede",
"Potato"
]
},
{
"n": 4,
"stem": "Which is the agency under Ministry of Agriculture and Forests responsible for disseminating information on agriculture practices to relevant stakeholders?",
"opts": [
"Bhutan Agriculture and Food Regulatory Authority",
"Department of Agriculture Marketing Cooperatives",
"Information and Communication Technology Division",
"Department of Livestock"
]
},
{
"n": 5,
"stem": "Genetic gain expressed in F1 generation in cross breeding between two different breeds is called",
"opts": [
"Hybrid rigour",
"Mutant",
"Hybrid vigour",
"Runt"
]
},
{
"n": 6,
"stem": "High roughage content feed is suitable for",
"opts": [
"Cattle",
"Fish",
"Birds",
"Pigs"
]
},
{
"n": 7,
"stem": "Improved pasture mixture species for temperate region is",
"opts": [
"Napier-Guatemala-Lucerne-Kikyu",
"Italian rye-Tall fescue-Cocks foot-White clover",
"Ruzi-Paspalum-Molasses-Stylo",
"Green leaf desmodium-Silver leaf desmodium-Fodder peanut"
]
},
{
"n": 8,
"stem": "What is the temperature and time combination of HTST milk pasteurization?",
"opts": [
"63°C for 30 min",
"72°C for 15 sec",
"115°C for 20 min",
"138°C for 2 sec"
]
},
{
"n": 9,
"stem": "The term “orchitis” defines the inflammation of",
"opts": [
"Penis",
"Joint capsule",
"Testes",
"Ear"
]
},
{
"n": 10,
"stem": "Bhutan is self-sufficient in",
"opts": [
"Milk",
"Beef",
"Pork",
"Egg"
]
},
{
"n": 11,
"stem": "Removal of uterus from a dog in a surgical procedure of sterilization is called",
"opts": [
"Tubectomy",
"Ovariectomy",
"Hysterectomy",
"Vasectomy"
]
},
{
"n": 12,
"stem": "Which disease in the following list is not covered under livestock vaccination and poultry programme in Bhutan?",
"opts": [
"Foot and mouth disease",
"Fowl pox",
"Marek’s disease",
"African swine fever"
]
},
{
"n": 13,
"stem": "What percentage of pork consumption in Bhutan is domestically produced?",
"opts": [
"75%",
"65%",
"45%",
"35%"
]
},
{
"n": 14,
"stem": "Which of the following is used to sustain pregnancy to full term in the cases of recurrent abortion in cows?",
"opts": [
"Oxytocin",
"Estrogen",
"Prolactin",
"Progesterone"
]
},
{
"n": 15,
"stem": "Which of the following is not an official vaccination programme in Bhutan for poultry?",
"opts": [
"Infectious bursal disease",
"Fowl pox",
"Avian influenza",
"Newcastle disease"
]
},
{
"n": 16,
"stem": "In 2019, highly pathogenic avian influenza (HPAI) was reported in",
"opts": [
"January 2019",
"April 2019",
"June 2019",
"August 2019"
]
},
{
"n": 17,
"stem": "Every year around the world, World Rabies Day (WRD) is observed on",
"opts": [
"August 28",
"September 28",
"October 28",
"November 28"
]
},
{
"n": 18,
"stem": "Commonly used agent in dogs for the treatment of mange caused by Demodex mange is",
"opts": [
"Mebendazole",
"Praziquintal",
"Ivermectin",
"Piperazine"
]
},
{
"n": 19,
"stem": "Penicillin was discovered in",
"opts": [
"1918",
"1928",
"1938",
"1948"
]
},
{
"n": 20,
"stem": "In animal husbandry, FCR is the efficiency measurement with which the bodies of livestock convert feed into the desired output. What is the full form of FCR?",
"opts": [
"Feed consumption rate",
"Feed conversion ratio",
"Feed concentrate reserve",
"Feed capacity rate"
]
},
{
"n": 21,
"stem": "Gid in young yaks is caused by the intermediate stage of parasite",
"opts": [
"Echinococcus granulosus",
"Taenia multiceps",
"Fasciola hepatica",
"Hypoderma bovis"
]
},
{
"n": 22,
"stem": "What is the average age of layers to start laying eggs?",
"opts": [
"12 weeks",
"15 weeks",
"20 weeks",
"25 weeks"
]
},
{
"n": 23,
"stem": "The most common predator of bee is",
"opts": [
"Butterfly",
"Hornet",
"Beetle",
"Birds"
]
},
{
"n": 24,
"stem": "Which one of the following is the common viral disease that affects goat?",
"opts": [
"Newcastle disease",
"Peste des petit ruminant",
"Distemper",
"Herpes"
]
},
{
"n": 25,
"stem": "Which type of fish is reared in cold water fishery in Haa?",
"opts": [
"Tilapia",
"Rainbow trout",
"Barramundi",
"Carp"
]
},
{
"n": 26,
"stem": "Commonly used microorganism for fermenting milk into yogurt is",
"opts": [
"Staphylococcus aureus",
"Lactobacillus bulgaricus",
"Pseudomonas aeruginosa",
"Escherichia coli"
]
},
{
"n": 27,
"stem": "Which one of the following is recommended in animal slaughter process?",
"opts": [
"Stunning",
"Gun shot",
"Hanging",
"Axing"
]
},
{
"n": 28,
"stem": "The Centre which produce pork sausage, ham and beacon is",
"opts": [
"National Dairy Research and Development Centre",
"National Pig Research and Development Centre",
"Livestock Product Value Addition Centre",
"Regional Livestock Development Centre"
]
},
{
"n": 29,
"stem": "An adult cow behaves like a bull: shows enhanced sexual behaviour, mounts on other cows and comes back to heat time and again. What is the condition called?",
"opts": [
"Silent heat",
"Pica",
"Anoestrus",
"Follicular cyst"
]
},
{
"n": 30,
"stem": "Milk fever in recently calved high yielding cow is caused by",
"opts": [
"Increased body temperature",
"Decreased blood phosphorus",
"Decreased blood calcium",
"Decreased blood cobalt"
]
}
]"""
FIX = {18: {"opts": ["Mebendazole", "Praziquantel", "Ivermectin", "Piperazine"]},
       24: {"opts": ["Newcastle disease", "Peste des petits ruminants", "Distemper", "Herpes"]}}
KEY = {
    5: ("c", "Hybrid vigour (heterosis): the F1 crossbreds perform better than the average of their parents."),
    6: ("a", "Cattle, being ruminants, do well on high-roughage (fibrous) feed; fish, birds and pigs need low-fibre concentrate feeds."),
    9: ("c", "Orchitis = inflammation of the testes (testicles)."),
    11: ("c", "Removal of the uterus is hysterectomy (in dogs, spaying normally removes ovaries and uterus: ovariohysterectomy)."),
    12: ("d", "There is no vaccine for African swine fever, so it is not part of the vaccination programme; FMD, fowl pox and Marek's disease are vaccinated against."),
    14: ("d", "Progesterone maintains pregnancy; it is given when abortion is due to low progesterone."),
    17: ("b", "World Rabies Day is observed every year on 28 September (death anniversary of Louis Pasteur)."),
    18: ("c", "Ivermectin (and other macrocyclic lactones) is used to treat demodectic mange."),
    19: ("b", "Alexander Fleming discovered penicillin in 1928."),
    21: ("b", "Gid (coenurosis) is caused by the larva (Coenurus cerebralis) of Taenia multiceps, the dog tapeworm."),
    22: ("c", "Layers normally start laying at about 18-20 weeks of age (point of lay about 20 weeks)."),
    24: ("b", "PPR (goat plague) is a common, serious viral disease of goats and sheep; Newcastle disease is of poultry and distemper of dogs."),
    27: ("a", "Stunning (making the animal insensible before bleeding) is recommended for humane slaughter."),
    29: ("d", "Nymphomania (bull-like behaviour, mounting, frequent heat) is typical of cows with follicular (cystic) ovarian disease."),
    30: ("c", "Milk fever (parturient paresis) is caused by a sudden fall in blood calcium after calving."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Which of the following is a root crop grown mainly as fodder for livestock?", ["Napier grass", "Fodder beet", "Lucerne", "Sorghum"], "b",
            "Fodder beet is a root crop grown for animal feed; Napier grass and sorghum are grasses and lucerne is a leguminous forage."),
    new_mcq(2, T, "Livestock extension services mainly aim to", ["pass information and improved technology to farmers", "collect taxes from farmers", "buy all livestock products from farmers", "replace the farmer's own decisions"], "a",
            "Extension transfers knowledge, skills and technology to farmers so that they can improve production."),
    new_mcq(3, T, "A country is self-sufficient in a livestock product when", ["its domestic production meets the domestic demand without imports", "it exports more than it imports", "it imports all the product it needs", "its prices are the lowest in the region"], "a",
            "Self-sufficiency = domestic production divided by domestic consumption reaches 100% without relying on imports."),
    new_mcq(4, T, "Classical swine fever of pigs is caused by a", ["bacterium", "virus", "protozoan", "fungus"], "b",
            "Classical swine fever (hog cholera) is a viral disease of the genus Pestivirus; it is prevented by vaccination and biosecurity."),
    new_mcq(5, T, "A poultry flock suddenly shows high death loss, respiratory signs and swollen heads. The farmer should first", ["sell the birds quickly", "report to the nearest livestock/ veterinary office and isolate the flock", "bury the dead birds near the water source", "feed the dead birds to pigs"], "b",
            "A suspected notifiable disease such as avian influenza must be reported at once, and the flock isolated to stop spread; never sell or move birds or dispose of carcasses unsafely."),
    new_mcq(6, T, "Sausage, ham and bacon are examples of", ["fresh meat", "processed and cured meat products", "dairy products", "fishery products"], "b",
            "These are made by curing, smoking or mincing and processing pork or other meat."),
]
FLAG = ["Bhutan-specific vaccine details: an expert should confirm the FMD vaccine serotypes and the poultry and pig vaccines used in Bhutan."]
Q += [
    saq(1, T, """The following questions are from preventive veterinary medicine on the vaccination programme in the country for different animal and poultry species.
a) What is the full form of DHPPi-L? (1.2 marks)
b) What are the three serotypes present in the trivalent FMD vaccine used in Bhutan? (1.2 marks)
c) Name four poultry vaccines used in Bhutan. (1.2 marks)
d) Name two vaccines that are used in pig husbandry in Bhutan. (1.2 marks)
e) What is the dose (ml) of the anti-rabies vaccine in a dog? (1.2 marks)""",
        [("a) Distemper, Hepatitis (infectious canine hepatitis, adenovirus), Parvovirus, Parainfluenza and Leptospirosis vaccine", 1.2),
         ("b) Serotypes O, A and Asia 1", 1.2),
         ("c) Any four: Newcastle disease (Ranikhet), infectious bursal disease (Gumboro), fowl pox, Marek's disease (also infectious bronchitis, fowl cholera)", 1.2),
         ("d) Classical swine fever (CSF) vaccine; any other pig vaccine in use (e.g. FMD, swine erysipelas)", 1.2),
         ("e) 1 ml (injected under the skin or into the muscle)", 1.2)],
        """a) DHPPi-L is the combined dog vaccine against Distemper, infectious canine Hepatitis (adenovirus), Parvovirus, Parainfluenza and Leptospirosis.
b) The trivalent FMD vaccine contains the serotypes O, A and Asia 1.
c) Four poultry vaccines: Newcastle disease (Ranikhet), infectious bursal disease (Gumboro), fowl pox and Marek's disease (infectious bronchitis and fowl cholera vaccines are also used elsewhere).
d) In pigs the main vaccine is against classical swine fever (CSF); other vaccines used in pig production include FMD and swine erysipelas where needed.
e) The dose of the anti-rabies vaccine in a dog is 1 ml, given under the skin or into the muscle, with a booster every year.""", marks=6, issues=FLAG),
    saq(2, T, """The following questions are from dairy husbandry and dairy technology.
a) Name the different constituents of milk. (1.5 marks)
b) Name two dairy products produced indigenously. (1.5 marks)
c) Name two dairy products produced with improved technology. (1.5 marks)
d) What is the dry matter intake (as a percentage of body weight) required for a milking cow? (1.5 marks)""",
        [("a) Water (about 87%), fat (3.5-5%), protein (casein and whey proteins, about 3.3%), lactose (about 4.8%), minerals (about 0.7%), vitamins and enzymes", 1.5),
         ("b) Any two: butter (mar), ghee, cheese (chhurpi, datshi), curd, buttermilk, dried cheese", 1.5),
         ("c) Any two: pasteurised milk, processed/ hard cheese, yoghurt, butter by machine, milk powder, ice cream", 1.5),
         ("d) About 3% of body weight (2.5-3.5%); high yielders up to 4%", 1.5)],
        """a) Milk consists of water (about 87%), fat (3.5-5%), proteins (mainly casein and whey proteins, about 3.3%), lactose or milk sugar (about 4.8%), minerals such as calcium and phosphorus (about 0.7%), vitamins and enzymes.
b) Indigenous (traditional) dairy products: butter (mar), cheese such as chhurpi and datshi, curd and buttermilk.
c) Products made with improved technology: pasteurised milk, processed or hard cheese, yoghurt, milk powder and ice cream.
d) A milking cow needs about 3% of its body weight as dry matter each day (range 2.5-3.5%; high-yielding cows up to about 4%), with about two-thirds from roughage and the rest from concentrate.""", marks=6),
    saq(3, T, """The following questions are from the basics of veterinary surgery.
a) Name seven tenets (principles) of surgery. (2.4 marks)
b) Name one drug used in dogs to sedate them and prepare them for surgery. (1.2 marks)
c) Name one type of suture material for skin and one for soft tissue. (1.2 marks)
d) Name one inhalation anaesthetic. (1.2 marks)""",
        [("a) Halsted's principles: (1) gentle handling of tissue; (2) meticulous haemostasis; (3) preservation of blood supply; (4) strict asepsis; (5) minimum tension on tissue; (6) accurate tissue apposition; (7) obliteration of dead space", 2.4),
         ("b) Any one: xylazine, acepromazine, medetomidine, diazepam (with an opioid)", 1.2),
         ("c) Skin: non-absorbable suture such as nylon or polypropylene (silk); soft tissue: absorbable suture such as chromic catgut or polyglactin 910 (Vicryl)", 1.2),
         ("d) Any one: isoflurane, halothane, sevoflurane", 1.2)],
        """a) The seven tenets (Halsted's principles) of surgery: (1) gentle handling of tissues; (2) meticulous haemostasis (control of bleeding); (3) preservation of blood supply; (4) strict aseptic technique; (5) minimum tension on tissues and sutures; (6) accurate apposition of tissues; (7) elimination (obliteration) of dead space.
b) Xylazine (or acepromazine, medetomidine).
c) Skin: a non-absorbable suture such as nylon or polypropylene. Soft tissue: an absorbable suture such as chromic catgut or polyglactin 910 (Vicryl).
d) Isoflurane (halothane and sevoflurane are also used).""", marks=6),
    dict(saq(4, T, """Answer the following on animal welfare.
a) Recently, some road-side sign posts show pictures of a car and an animal. What are these sign posts meant for? (1.5 marks)
b) What method is used for stunning chickens before slaughter? (1.5 marks)
c) Describe three measures to protect animal welfare during the transport of livestock. (3 marks)""",
        [("a) Warn drivers that animals (livestock, dogs or wildlife) may cross the road: slow down and drive carefully to avoid collisions", 1.5),
         ("b) Electrical stunning (birds' heads passed through an electrified water bath) so the bird is insensible before the neck cut; alternatives are controlled-atmosphere (gas) stunning", 1.5),
         ("c) Any three, 1 mark each: suitable, clean, ventilated vehicle with non-slip floor and no overcrowding; rest, water and feed on long journeys; trained, gentle handlers; avoid transporting sick, injured or heavily pregnant animals; avoid extreme heat/ cold; short journeys; careful loading and unloading", 3)],
        """a) These signs warn drivers that animals, such as cattle, dogs or wild animals, may cross the road. Drivers should slow down and drive carefully to avoid killing animals and causing accidents.
b) Chickens are stunned electrically: the head is passed through an electrified water bath so that the bird is insensible before the neck is cut. Gas (controlled-atmosphere) stunning is an alternative.
c) During transport: use a clean, ventilated vehicle with a non-slip floor and enough space (no overcrowding); load and unload gently with trained handlers, without beating or dragging; give water and rest on long journeys and keep journeys short; avoid transporting sick, injured or heavily pregnant animals; and protect animals from extreme heat, cold and rain.""", marks=6), real=False, new=True),
    dict(saq(5, T, """Peste des petits ruminants (PPR) is an important viral disease of goats and sheep.
a) Name its cause and describe its main clinical signs. (3 marks)
b) Describe how PPR is prevented and controlled. (3 marks)""",
        [("a) Cause: PPR virus (a morbillivirus, family Paramyxoviridae); spread by close contact, nasal and eye discharges, droppings", 1),
         ("a) Signs: high fever, depression, ocular and nasal discharge, mouth sores and necrosis, foul-smelling profuse diarrhoea, pneumonia and cough, dehydration, high death rate", 2),
         ("b) Vaccination of healthy animals (live attenuated PPR vaccine, long immunity); report and isolate sick animals, restrict movement, quarantine new animals", 1.5),
         ("b) Hygiene and disinfection, safe disposal of carcasses, surveillance and notification, supportive treatment/ antibiotics for secondary infection", 1.5)],
        """a) PPR is caused by the PPR virus, a morbillivirus of the family Paramyxoviridae related to the rinderpest virus. It spreads by close contact through nasal and eye discharges, saliva and droppings. Signs: sudden high fever, depression and loss of appetite, watery then pus-like discharge from the eyes and nose, erosions and sores in the mouth, severe foul-smelling diarrhoea, cough and pneumonia, dehydration and death; mortality is high, especially in kids and lambs.
b) Prevention is by vaccination of healthy animals with the live attenuated PPR vaccine, which gives long-lasting immunity. Control: report suspected cases at once; isolate sick animals; restrict animal movement; quarantine newly bought animals; clean and disinfect pens, burn or bury carcasses safely; surveillance and notification to the veterinary authority; and supportive treatment with antibiotics against secondary bacterial infection.""", marks=6), real=False, new=True),
    dict(saq(6, T, """Dystocia (difficult birth) is an emergency in cattle.
a) Define dystocia and name four causes of dystocia. (3 marks)
b) Briefly describe how a cow with dystocia is examined and managed, and how dystocia can be prevented. (3 marks)""",
        [("a) Dystocia: difficult or prolonged parturition that needs help from the farmer or veterinarian", 1),
         ("a) Four causes, 0.5 each: oversized calf (foetopelvic disproportion), abnormal presentation/ position/ posture, uterine inertia, narrow pelvis (heifers bred too young), twins, uterine torsion, failure of cervix to dilate, foetal monstrosity", 2),
         ("b) Examination: clean hands/ gloves and lubricant, check cervix, presentation, position, posture and whether the calf is alive; management: correct malpresentation, gentle traction with chains/ ropes, fetotomy or caesarean section by the veterinarian; care of the cow and calf", 2),
         ("b) Prevention: breed heifers when mature and to a suitable bull, good feeding and body condition, supervise calving, call the veterinarian early", 1)],
        """a) Dystocia is difficult or prolonged calving that needs assistance. Causes: an oversized calf relative to the pelvis (foetopelvic disproportion); abnormal presentation, position or posture of the calf (e.g. breech, head back, leg back); uterine inertia (weak contractions, as in milk fever or exhaustion); a narrow pelvis in heifers bred too young; twins; uterine torsion; and failure of the cervix to dilate.
b) Examine the cow with clean, lubricated hands or gloves: check how far the cervix is open, the presentation, position and posture of the calf and whether it is alive. Correct the malposition by repelling and repositioning, then apply gentle traction with clean ropes or chains in time with the cow's contractions; if this fails the veterinarian performs fetotomy or a caesarean section. Afterwards care for the cow (fluids, calcium, antibiotics if needed, watch for retained placenta) and give the calf colostrum. Prevention: breed heifers only when mature and to a suitable bull, feed well and keep correct body condition, watch cows close to calving, and call the veterinarian early.""", marks=6), real=False, new=True),
]
DAIRY = ("You are an ambassador for livestock production, bringing positive socio-economic change for improving the livelihood of our farmers. "
         "You are requested by a concerned agency to develop a business plan for a dairy enterprise of 10 milking cows. "
         "Describe in detail the activities that you would consider under each of the following components. Do not go into the details of costing and economy.\n")
POULTRY = ("Present yourself as a successful poultry entrepreneur with 500 layers and 500 broilers. Assume that you already have an established poultry farm "
           "with housing and adequate manpower to operate the business.\n")
ILL = ["Illustrative cost and price figures: an expert should check current Bhutan prices."]
LA = [
    (DAIRY + "a) Pasture development and concentrate feed. (6 marks)\nb) Housing: office, feed store, medicine store and sheds. (6 marks)\n"
     "c) Veterinary care, preventive and curative. (4 marks)\nd) Taking care of farm waste and manure. (4 marks)",
     [("a) Improved pasture (temperate: Italian ryegrass, tall fescue, cocksfoot, white clover; sub-tropical: Napier, Guatemala, stylo and legumes), fodder trees, winter fodder (silage, hay), area per cow, grazing/ cut-and-carry; concentrate from maize, bran, oilcake, minerals; ration by yield", 6),
      ("b) Site and design: dry, well-drained, water, road access; cow shed (about 3.5-4 m2 covered and a loafing area per cow, manger, drains, floor, roof), calf pen, bull/ maternity pen, milking and milk store, feed store, medicine store, office, fodder store, manure pit, fencing", 6),
      ("c) Preventive: vaccination (FMD, HS, BQ), deworming, tick control, mastitis control, hygiene, quarantine, records, regular check-ups; curative: prompt treatment, access to veterinarian, first-aid kit, treatment of common diseases (mastitis, milk fever, bloat, retained placenta)", 4),
      ("d) Manure: collect daily, compost or farmyard manure, biogas, use on pasture and fields, urine collection, avoiding water pollution, fly control", 4)],
     """a) Pasture and feed: set aside land for improved pasture in the climate of the farm - for temperate areas a mixture of Italian ryegrass, tall fescue, cocksfoot and white clover; for sub-tropical areas Napier, Guatemala and legumes such as stylo and desmodium; plant fodder trees on field edges; and plan winter fodder by making hay and silage and growing winter fodder (oats, ryegrass). Ten cows need about 25-30 kg of green fodder each per day, from cut-and-carry or grazing with rotational paddocks, plus concentrate (maize, wheat bran, oilcake, minerals) given according to milk yield (about 0.4 kg per litre of milk) with clean water always available.
b) Housing: choose a dry, well-drained, sunny site near water and a road, away from houses. Build a shed with a manger, non-slip floor with drain and gutter, about 3.5-4 m2 covered space per cow plus an open loafing area, roof with overhang, and separate calf pens and a maternity and bull pen. Add a milking area with a milk store and cooling, feed and fodder store, medicine store, office with records, silage pit or store, manure pit and fencing.
c) Veterinary care: preventive - vaccination against FMD, haemorrhagic septicaemia and black quarter, regular deworming and tick control, mastitis control (hygienic milking, teat dipping, CMT), clean housing, quarantine of new animals, good nutrition and records. Curative - quick treatment of sick animals with a veterinarian on call, a first-aid kit, and attention to milk fever, mastitis, bloat and retained placenta.
d) Manure: scrape and collect dung and urine daily; compost it in a pit or use a biogas plant; apply the compost and slurry on the pasture and fodder fields; keep the pit away from water sources to avoid pollution and control flies and odour."""),
    (DAIRY + "a) Human resource and daily labour. (3 marks)\nb) Animal breeding practices. (4 marks)\nc) Marketing and product diversification. (5 marks)\n"
     "d) Animal welfare. (4 marks)\ne) Disposal of excess animal stock (bulls, old cows). (4 marks)",
     [("a) Manager/ farmer with training, 2-3 workers for milking, feeding, cleaning, fodder; daily schedule (milking twice, feeding, cleaning, health check), training, records, wages", 3),
      ("b) Replace by AI with proven semen (Jersey/ Holstein Friesian crosses), heat detection, record keeping, pregnancy diagnosis, calving interval of about 12-13 months, rear heifers as replacements, avoid inbreeding, cull poor breeders", 4),
      ("c) Milk sold to the dairy plant/ cooperative/ households/ hotels; products: butter, cheese (chhurpi, datshi), yoghurt, ghee, packaged milk; quality (clean milk, cooling, testing), packaging, branding, pricing, marketing channels", 5),
      ("d) Five freedoms: feed and water, comfort, health care, space and normal behaviour, freedom from fear; gentle handling, no overworking, comfortable bedding, shade, humane treatment of calves", 4),
      ("e) Sell surplus male calves, bulls and old cows to farmers (draught, fattening, breeding) or through the livestock market/ cooperatives; keep productive life records and plan culling; follow the law and sensitivities", 4)],
     """a) Human resource: one trained farm manager and two or three workers for milking (twice daily), feeding, fodder collection, cleaning and animal checks, with a clear daily schedule, training in hygienic milk handling and animal care, record keeping and fair, timely wages.
b) Breeding: use artificial insemination with semen of proven bulls (for example Jersey or Holstein Friesian crosses suited to the area), detect heat carefully, record dates, confirm pregnancy about 60 days after service, aim for a calving interval of 12-13 months, rear good heifer calves as replacements, avoid inbreeding, and remove poor breeders from the herd.
c) Marketing: sell milk to a dairy plant or cooperative, and directly to households, schools, hotels and shops; diversify into butter, ghee, cheese (chhurpi, datshi), yoghurt and packaged milk; keep milk clean and cooled, test quality, use good packaging and branding, and set fair prices and regular delivery.
d) Animal welfare: follow the five freedoms - freedom from hunger and thirst, from discomfort, from pain, injury and disease, to express normal behaviour, and from fear and distress; handle gently, give clean bedding and shade, avoid overworking and rough handling, care well for calves.
e) Excess stock: sell surplus male calves and bulls to farmers for breeding, draught or fattening and the old, unproductive cows to other farmers; plan culling from herd records; and follow the law, animal welfare rules and local sentiments."""),
    (POULTRY + "Give the economics in terms of expenditure, income and net profit for one cycle of production, for both eggs and chicken meat, with 500 birds each:\n"
     "a) Source of DOC, cost of DOC and transportation cost. (3 marks)\nb) Types of feed and cost. (3 marks)\nc) Staff payment. (3 marks)\n"
     "d) Other miscellaneous costs. (3 marks)\ne) Total product produced and sold. (4 marks)\nf) Income and net profit. (4 marks)",
     [("a) Source: government/ private hatchery or imported from a reliable hatchery; layer DOC (brown hybrid) and broiler DOC prices and transport cost per chick; illustrative layer Nu 30,000 + Nu 5,000; broiler Nu 27,500 + Nu 3,000", 3),
      ("b) Types: layer chick/ grower and layer mash, broiler starter and finisher; amounts per bird and price; illustrative layer feed about 23,750 kg x Nu 38; broiler about 1,750 kg x Nu 40", 3),
      ("c) Staff: number of workers, months of work and monthly salary for each cycle; illustrative layer Nu 204,000 (17 months), broiler Nu 18,000 (1.5 months)", 3),
      ("d) Miscellaneous: vaccines and medicines, electricity and water, litter, egg trays, dressing and packing, transport and marketing, licences; illustrative layer about Nu 115,000, broiler about Nu 16,750", 3),
      ("e) Output: layers - about 460 hens (8% mortality) x 270 eggs = about 124,200 eggs, about 120,000 sold, spent hens sold; broilers - 475 birds (5% mortality) of about 2 kg live, about 1.4 kg dressed = 665 kg", 4),
      ("f) Income: eggs and spent hens; dressed chicken; net profit = income - total cost, for each; illustrative layer about Nu 81,400, broiler about Nu 51,000 per cycle", 4)],
     """Illustrative figures (to be adjusted to current local prices).
LAYERS (500 birds, one cycle from day-old chick to 72 weeks of age, about 17 months):
a) DOC: 500 hybrid brown layer chicks from a reliable hatchery (government or private, or imported) at Nu 60 = Nu 30,000; transport Nu 5,000.
b) Feed: chick and grower mash to 20 weeks (about 7.5 kg per bird) and layer mash for 52 weeks (about 40 kg per bird): about 47.5 kg x 500 = 23,750 kg at Nu 38 = Nu 902,500.
c) Staff: one worker for 17 months at Nu 12,000 = Nu 204,000.
d) Miscellaneous: vaccines and medicines 15,000; electricity and water 34,000; egg trays (about 4,140 trays x Nu 8) 33,120; litter 8,000; transport and marketing 25,000 = Nu 115,120.
Total cost = 35,000 + 902,500 + 204,000 + 115,120 = Nu 1,256,620.
e) Product: 8% mortality leaves 460 hens; at 270 eggs per hen = 124,200 eggs; about 120,000 sold after breakage, and 460 spent hens (about 1.5 kg each) sold at the end.
f) Income: 120,000 eggs x Nu 10 = 1,200,000; spent hens 460 x 1.5 kg x Nu 200 = 138,000. Total Nu 1,338,000. Net profit = 1,338,000 - 1,256,620 = about Nu 81,400.
BROILERS (500 birds, one cycle of about 6 weeks):
a) DOC 500 x Nu 55 = 27,500; transport 3,000.
b) Feed: starter then finisher, about 3.5 kg per bird sold = 1,750 kg x Nu 40 = 70,000.
c) Staff: one worker for 1.5 months x Nu 12,000 = 18,000.
d) Miscellaneous: vaccines and medicines 3,000; litter 2,000; electricity and brooding 3,000; dressing and packing (475 x Nu 10) 4,750; transport and marketing 4,000 = Nu 16,750.
Total cost = 30,500 + 70,000 + 18,000 + 16,750 = Nu 135,250.
e) Product: 5% mortality leaves 475 birds of about 2 kg; dressed weight about 1.4 kg each = 665 kg.
f) Income: 665 kg x Nu 280 = Nu 186,200. Net profit = 186,200 - 135,250 = about Nu 50,950.
Both enterprises together give about Nu 132,000 per cycle (housing depreciation not included)."""),
    (POULTRY + "For the same farm, describe the following:\n"
     "a) Poultry waste management. (5 marks)\nb) Anticipated constraints in your business operation. (5 marks)\n"
     "c) Farm biosecurity. (5 marks)\nd) Vaccination against major poultry diseases. (5 marks)",
     [("a) Collect litter and droppings, dry and compost (or biogas, sell as manure to farmers), dead bird disposal by burial/ burning/ composting pit, hatchery/ dressing waste, wash water drainage, hygiene and fly control, no dumping into streams", 5),
      ("b) Constraints: price changes of feed and eggs/ meat, cheap imports, supply of DOC and feed, diseases (e.g. avian influenza, Newcastle), power cuts, labour, market and transport, finance, climate, religious sentiments/ regulation", 5),
      ("c) Biosecurity: fencing, controlled entry, footbath, visitors, clean and disinfect, all-in all-out, quarantine, pest and wild bird control, safe feed and water, dead bird disposal, separate layer and broiler houses, records", 5),
      ("d) Vaccination: Marek's at the hatchery (day 1); Newcastle disease (e.g. day 5-7 and boosters), infectious bursal disease (day 10-14 and booster), fowl pox, infectious bronchitis; layers: boosters before lay; schedule, method (eye drop, drinking water, injection), cold chain", 5)],
     """a) Waste management: collect litter and droppings regularly and keep them dry; compost them in a covered pit or use them in a biogas plant, then sell or apply as organic manure on fields; dispose of dead birds in a deep burial or composting pit or by incineration; drain wash water away from streams and wells; control flies and smell; do not dump waste in rivers or leave it open.
b) Constraints: high and changing feed prices; low egg or meat prices when cheap imports enter; irregular supply of DOC and feed; disease outbreaks such as avian influenza and Newcastle disease; power cuts and water shortage; labour; market access, transport and cold storage; finance; weather extremes; and regulations and social sentiments.
c) Biosecurity: fence the farm and control entry; footbaths and farm clothes for staff and visitors; limit visitors and vehicles; buy chicks from a reliable hatchery; all-in all-out management with cleaning and disinfection between batches; keep layers and broilers in separate houses; keep wild birds, rodents and dogs out; safe feed and clean water; dispose of dead birds properly; keep records and report unusual deaths at once.
d) Vaccination (example schedule): Marek's disease at day 1 at the hatchery; Newcastle disease (live vaccine by eye drop or drinking water) at about day 5-7 and boosters at 3-4 weeks and at 8-10 weeks; infectious bursal disease at day 10-14 with a booster; fowl pox at 6-8 weeks (layers); infectious bronchitis as needed; and a booster (often killed vaccine) before laying. Use vaccines kept cold from a reliable source, follow the veterinarian's schedule and keep records."""),
]
for i, (s, kp, mod) in enumerate(LA):
    Q.append(dict(key=f"L{i + 1}", real=True, type="long_answer", marks=20, topic=T, stem=s, key_points=kp, model=mod, issues=(ILL if i == 2 else [])))
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (answer any 5 of 6)", "type": "short_answer", "count": 6, "marks_each": 6, "answer_any": 5},
    {"title": "Section B: Long answer questions (answer any 2 of 4)", "type": "long_answer", "count": 4, "marks_each": 20, "answer_any": 2},
]
