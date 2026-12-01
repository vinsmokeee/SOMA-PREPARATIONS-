"""ME Technical Paper III (Subject Specialisation Paper), Animal Science, BCSE 2020 - real paper (PDF sent by the founder; exam held 27 Feb 2021).
Re-laid to the 2025 Animal Science layout (the latest): 30 MCQs, Part II any 5 of 6 short answers x 6, Section B any 2 of 4
long answers x 20. The 2020 paper had four short answers x 5 and two 50-mark cases (20 + 20 + 10 each).
Repeats (same question already live for Animal Science, recorded as 2020 appearances, NOT loaded and not padded):
MCQ 8 (intermediate host of Fasciola), 9 (final host of Taenia solium), 10 (intermediate host of Taenia saginata),
11 (age for Marek's vaccine), 12 (best silage crop, sub-tropical), 13 (typical transboundary animal disease), 17 (order of
the ruminant stomach), 21 (HTST pasteurisation), 24 (poultry vaccination not used in Bhutan), 26 (full form of FCR).
So Part I has 20 MCQs here.
Replaced by new MCQs of the same kind (marked new): 7 (game fish recently introduced at the Haa fisheries centre - could not
be confirmed), 14 (year the Livestock Act was amended - could not be confirmed), 19 (marketing agency under the former
Ministry of Agriculture and Forests - out of date after the 2022 restructuring), 23 (which disease is under vaccination
coverage in Bhutan - LSD vaccination status in different years could not be confirmed, so no single answer).
Fixes: MCQ 1 'Australop' -> 'Australorp'; MCQ 2 'Apis cerena/ laborisa' -> 'Apis cerana/ laboriosa'; MCQ 4 'braken' ->
'bracken', 'Haemoglobinurea' -> 'Haemoglobinuria'; MCQ 15 'Fresian' -> 'Friesian'; MCQ 29 'aureu' -> 'aureus'.
MCQ 3 (improved temperate pasture mix) asks what the live 2022 short answer 1a asks, but as an MCQ: kept.
Short answers (re-marked 5 -> 6): 1 (names of the government farms/ centres in Bumthang, Paro, Trashiyangphu and Gelephu)
was left out - the agency names could not be confirmed and changed in the 2022 restructuring; replaced by a new short answer
on bloat (marked new). 2 feed analysis parameters (5 x 1.2); 3 meat hygiene (a-e x 1.2); 4 mule breeding (a 3, b-d 1 each).
Two new short answers (Newcastle disease; brucellosis; marked new) make six.
Long answers (the cases, re-grouped into four of 20): 1 = Case I Q1 broiler housing cost (20 -> 10) + Q2 broiler production,
marketing and net profit (20 -> 10); 2 = Case I Q3 broiler product diversification (10 -> 20); 3 = Case II Q1 piggery
housing cost (20 -> 10) + Q2 piggery production and net profit (20 -> 10); 4 = Case II Q3 pork products (10 -> 20).
These are similar in kind to the live 2023 layer-farm and broiler questions and the 2022 piggery question, but the
enterprise and size differ (500 broilers, 50 fatteners), so they are kept.
Long answers 1 and 3 use illustrative costs and prices: an expert should check current Bhutan figures.
No figures.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Animal Science): BCSE 2020, batch 1"
GROUP_TAG = "animalsci2020"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "animal-science"
ADDS_TO_PAPER = True  # 2025 is the latest Animal Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2020 Main Examination, Technical Paper III, Animal Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Animal Science"

MCQ = r"""[
{
"n": 1,
"stem": "Popular layer bird breed in Bhutan is",
"opts": [
"White Leghorn",
"Hyline Brown",
"Australop",
"Plymouth Rock"
]
},
{
"n": 2,
"stem": "What is the local bee species reared in Bhutan at commercial scale?",
"opts": [
"Apis cerena",
"Apis mellifera",
"Apis dorsata",
"Apis laborisa"
]
},
{
"n": 3,
"stem": "Improved temperate pasture mix consists of",
"opts": [
"Italian rye, Tall fescue, Cocks foot, White clover.",
"Ruzi, Paspalum, Molasses, Stylo.",
"Napier, Guatemala, Kikyu.",
"Green leaf desmodium, Silver leaf desmodium, Fodder peanut."
]
},
{
"n": 4,
"stem": "Typical feature of symptoms of braken fern in cattle is",
"opts": [
"Bloody diarrhoea",
"Bloat",
"Haematuria",
"Haemoglobinurea"
]
},
{
"n": 5,
"stem": "Antidote for organophosphate poisoning in animals is",
"opts": [
"Calcium chloride",
"Calcium gluconate",
"Atropine sulphate",
"Theophylline"
]
},
{
"n": 6,
"stem": "What is the main ingredient in universal antidote for ingested poison in animals?",
"opts": [
"Calcium hydrochloride",
"Activated charcoal",
"Magnesium sulphate",
"Sodium bicarbonate"
]
},
{
"n": 7,
"stem": "What is the recently introduced game (sports) fish species at National Centre for Riverine and Lake Fishery, Haa called?",
"opts": [
"Asla",
"Katla",
"Catfish",
"Siberian sturgeon"
]
},
{
"n": 8,
"stem": "Intermediate host of Fasciola parasite is",
"opts": [
"Earthworm",
"Tick",
"Snail",
"Beetle"
]
},
{
"n": 9,
"stem": "Final/definitive host of Taenia solium (pork tapeworm) is",
"opts": [
"Pig",
"Dog",
"Cat",
"Human"
]
},
{
"n": 10,
"stem": "Intermediate host of Taenia saginata (beef tapeworm) is",
"opts": [
"Dog",
"Cattle",
"Humans",
"Horse"
]
},
{
"n": 11,
"stem": "When does the chicken receive Marek’s vaccine?",
"opts": [
"0 day of age",
"3 days of age",
"7 days of age",
"14 days of age"
]
},
{
"n": 12,
"stem": "Best crop for making silage in sub-tropical area is",
"opts": [
"Wheat",
"Buckwheat",
"Maize",
"Paddy"
]
},
{
"n": 13,
"stem": "Which one of the following is an example of typical Transboundary Animal Disease (TAD)?",
"opts": [
"Black quarter",
"Haemorrhagic Septicemia",
"Anthrax",
"Food and mouth disease"
]
},
{
"n": 14,
"stem": "The Livestock Act of Kingdom of Bhutan was amended in the year",
"opts": [
"1981",
"1982",
"2001",
"2002"
]
},
{
"n": 15,
"stem": "Which of the following cattle breed has the highest milk yield?",
"opts": [
"Ayrshire",
"Great Dane",
"Guernsey",
"Holstein Fresian"
]
},
{
"n": 16,
"stem": "What is the Jersey breed genetic composition of a progeny born out of mating 100% Jersey bull and 50% Jersey cow?",
"opts": [
"60% Jersey",
"70% Jersey",
"75% Jersey",
"80% Jersey"
]
},
{
"n": 17,
"stem": "Sequence of ruminant stomachs from anterior to posterior end is",
"opts": [
"omasum, rumen, reticulum and abomasum.",
"rumen, reticulum, omasum and abomasum.",
"rumen, omasum, reticulum and abomasum.",
"abomasum, omasum, reticulum and rumen."
]
},
{
"n": 18,
"stem": "Maintenance of luteal cyst is due to the prolonged production of",
"opts": [
"Oestrogen",
"Testosterone",
"Progesterone",
"Prostaglandin"
]
},
{
"n": 19,
"stem": "Which is the agency under Ministry of Agriculture and Forests responsible for supporting marketing of agriculture products?",
"opts": [
"Bhutan Agriculture and Food Regulatory Authority",
"Information and Communication Technology Division",
"Department of Livestock",
"Department of Agriculture and Marketing Cooperatives"
]
},
{
"n": 20,
"stem": "Genetic gain expressed in F1 generation in cross breeding between two different breeds is called",
"opts": [
"Hybrid rigour",
"Mutant",
"Hybrid vigour",
"Runt"
]
},
{
"n": 21,
"stem": "What is the temperature and time combination of high temperature and short time (HTST) milk pasteurization?",
"opts": [
"63°C for 30 min",
"72°C for 15 sec",
"115°C for 20 min",
"138°C for 2 sec"
]
},
{
"n": 22,
"stem": "Removal of uterus along with ovary from a dog in a surgical procedure of sterilization is called",
"opts": [
"Tubectomy",
"Hysterectomy",
"Vasectomy",
"Ovariohysterectomy"
]
},
{
"n": 23,
"stem": "Which animal disease in Bhutan comes under vaccination coverage?",
"opts": [
"Lumpy skin disease",
"Infectious bursal disease",
"African swine fever",
"African horse sickness"
]
},
{
"n": 24,
"stem": "Which of the following poultry disease is not included in official vaccination programme in Bhutan?",
"opts": [
"Infectious bursal disease",
"Fowl pox",
"Avian influenza",
"Newcastle disease"
]
},
{
"n": 25,
"stem": "Who discovered penicillin?",
"opts": [
"Gerhard Domagk",
"Robert Coghill",
"Howard Florey",
"Alexander Fleming"
]
},
{
"n": 26,
"stem": "In animal husbandry, FCR is the efficiency measurement with which the bodies of livestock convert feed into the desired output. What is the full form of FCR?",
"opts": [
"Feed Consumption Rate",
"Feed Conversion Ratio",
"Feed Concentrate Reserve",
"Feed Capacity Rate"
]
},
{
"n": 27,
"stem": "In tropical and subtropical areas, bee keeping is challenged by predators. Which is the most common predator of bee in these areas?",
"opts": [
"Butterfly",
"Hornet",
"Beetle",
"Birds"
]
},
{
"n": 28,
"stem": "Cold water fishery in Haa rear which one of the following type of fish?",
"opts": [
"Tilapia",
"Rainbow trout",
"Barramundi",
"Carp"
]
},
{
"n": 29,
"stem": "Commonly used microorganism for fermenting milk into yogurt is",
"opts": [
"Staphylococcus aureu",
"Lactobacillus bulgaricus",
"Pseudomonas aeruginosa",
"Escherichia coli"
]
},
{
"n": 30,
"stem": "What is the full form of BLDCL, a State-Owned Enterprise engaged in livestock and livestock products business?",
"opts": [
"Bhutan Livestock Development Corporation Ltd",
"Bhutan Livestock Department Cooperation Ltd",
"Breed and Livestock Development Corporation Ltd",
"Bhutan Livestock Development Centre Ltd"
]
}
]"""
FIX = {1: {"opts": ["White Leghorn", "Hyline Brown", "Australorp", "Plymouth Rock"]},
       2: {"opts": ["Apis cerana", "Apis mellifera", "Apis dorsata", "Apis laboriosa"]},
       4: {"stem": "Typical feature of symptoms of bracken fern poisoning in cattle is", "opts": ["Bloody diarrhoea", "Bloat", "Haematuria", "Haemoglobinuria"]},
       15: {"opts": ["Ayrshire", "Great Dane", "Guernsey", "Holstein Friesian"]},
       29: {"opts": ["Staphylococcus aureus", "Lactobacillus bulgaricus", "Pseudomonas aeruginosa", "Escherichia coli"]}}
KEY = {
    1: ("b", "Hyline Brown, a commercial brown-egg hybrid, is the layer most farms in Bhutan keep; the others are pure breeds."),
    2: ("a", "Apis cerana (Asian hive bee) is the native bee kept in hives; A. mellifera is exotic and A. dorsata/ laboriosa are wild rock bees."),
    3: ("a", "Temperate mix: Italian ryegrass, tall fescue, cocksfoot with white clover; the others are sub-tropical species."),
    4: ("c", "Chronic bracken poisoning causes bovine enzootic haematuria (blood in urine from bladder tumours/ bleeding)."),
    5: ("c", "Atropine sulphate blocks the muscarinic effects of organophosphate (cholinesterase inhibitor) poisoning."),
    6: ("b", "Activated charcoal, which adsorbs poisons in the gut, is the main ingredient of the universal antidote."),
    15: ("d", "Holstein Friesian gives the highest milk yield of the dairy breeds (Great Dane is a dog breed)."),
    16: ("c", "Progeny = (100% + 50%) / 2 = 75% Jersey."),
    18: ("c", "A luteal cyst is lined by luteal tissue and keeps producing progesterone, so the cow stays out of heat."),
    20: ("c", "Hybrid vigour (heterosis): F1 crossbreds perform better than the average of their parents."),
    22: ("d", "Ovariohysterectomy (spaying) removes both ovaries and the uterus."),
    25: ("d", "Alexander Fleming discovered penicillin in 1928."),
    27: ("b", "Hornets (Vespa spp.) are the main predators of honey bees in tropical and subtropical areas."),
    28: ("b", "Rainbow trout is the cold-water fish reared at the Haa fish farm."),
    29: ("b", "Yoghurt is fermented by Lactobacillus bulgaricus together with Streptococcus thermophilus."),
    30: ("a", "BLDCL = Bhutan Livestock Development Corporation Ltd."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Which fish is commonly stocked in warm-water carp polyculture ponds as a bottom feeder?", ["Common carp", "Rainbow trout", "Brown trout", "Silver carp"], "a",
            "Common carp feeds on the pond bottom; silver carp is a surface (phytoplankton) feeder and trout are cold-water fish."),
    new_mcq(2, T, "The withdrawal period of a veterinary drug is the time between", ["the last dose and when the animal's milk, meat or eggs can safely be used for food", "buying the drug and its expiry date",
            "the first dose and the start of recovery", "two doses of the same drug"], "a",
            "Withdrawal periods let drug residues fall below safe limits before the products enter the food chain."),
    new_mcq(3, T, "Which United Nations agency leads international work on food, agriculture and livestock development?", ["Food and Agriculture Organization (FAO)", "UNICEF", "UNESCO", "International Labour Organization (ILO)"], "a",
            "FAO leads UN work on food security, agriculture, livestock and fisheries."),
    new_mcq(4, T, "Which of the following cattle diseases is caused by a bacterium and prevented by vaccination?", ["Haemorrhagic septicaemia", "Foot and mouth disease", "Lumpy skin disease", "Theileriosis"], "a",
            "HS is caused by Pasteurella multocida; FMD and LSD are viral and theileriosis is protozoal."),
]
Q += [
    dict(saq(1, T, """Bloat is a common emergency in cattle grazing lush pasture.
a) What is bloat, and how does frothy bloat differ from free-gas bloat? (3 marks)
b) Describe the emergency treatment of bloat and two ways to prevent it. (3 marks)""",
        [("a) Bloat (ruminal tympany): over-distension of the rumen-reticulum with gas the animal cannot belch, swelling of the left flank, distress, death from pressure on the lungs and heart", 1),
         ("a) Frothy bloat: gas trapped as stable foam (lush legumes such as clover/ lucerne, finely ground grain), cannot be released by a tube; free-gas bloat: gas collects above the contents because belching fails (oesophageal obstruction, choke, posture, hypocalcaemia) and is released by a stomach tube", 2),
         ("b) Treatment: keep the animal standing/ walking, stomach tube; antifoaming agent (vegetable or mineral oil, poloxalene, dimethicone/ turpentine oil) for frothy bloat; trocar and cannula in the left paralumbar fossa or rumenotomy in severe cases; call the veterinarian", 2),
         ("b) Prevention (any two): introduce lush legume pasture gradually; feed hay before turning out; keep legumes under about 50% of the sward; antifoaming agents in water/ feed; avoid finely ground high-grain rations", 1)],
        """a) Bloat (ruminal tympany) is over-distension of the rumen and reticulum with fermentation gas that the animal cannot belch. The left flank swells, the animal is restless, breathes with difficulty and may die quickly because the swollen rumen presses on the lungs and heart. In frothy (primary) bloat the gas is trapped as a stable foam in the rumen contents - typical on lush clover or lucerne pasture or finely ground grain - so a stomach tube does not release it. In free-gas (secondary) bloat the gas collects as a pocket above the contents because belching fails, for example from choke (oesophageal obstruction), abnormal posture or hypocalcaemia, and it escapes when a stomach tube is passed.
b) Emergency treatment: keep the animal standing and walking, with the front higher; pass a stomach tube to release free gas; for frothy bloat give an antifoaming agent by tube (vegetable or mineral oil, poloxalene or dimethicone); in a life-threatening case puncture the rumen with a trocar and cannula in the left paralumbar fossa (or an emergency rumenotomy) and call a veterinarian. Prevention: introduce animals to lush legume pasture gradually and feed hay or dry roughage before turning them out; keep legumes to less than about half of the pasture; give antifoaming agents in water or feed in high-risk periods; avoid sudden changes to finely ground, high-grain rations.""", marks=6), real=False, new=True),
    saq(2, T, "What are five different important parameters that you would consider in the analysis of animal feed? (6 marks)",
        [("Any five, 1.2 marks each: moisture/ dry matter; crude protein; crude fat (ether extract); crude fibre (or NDF/ ADF); total ash/ minerals (Ca, P); nitrogen-free extract/ energy (TDN, ME); also digestibility, toxins such as aflatoxin", 6)],
        """Feed is analysed mainly by proximate (Weende) analysis together with tests for minerals and energy. Five important parameters: (1) moisture and dry matter (DM) - nutrients are expressed on a DM basis, and high moisture means mould risk; (2) crude protein (CP), from nitrogen by the Kjeldahl method (N x 6.25), for growth, milk and eggs; (3) ether extract (crude fat), the most energy-dense fraction; (4) crude fibre (or neutral and acid detergent fibre, NDF/ ADF), which shows the roughage value and digestibility; (5) total ash and minerals such as calcium and phosphorus. Nitrogen-free extract (soluble carbohydrates) is found by difference and, with the other fractions, gives the energy value (TDN or metabolisable energy). Feed may also be checked for digestibility and for toxins such as aflatoxin.""", marks=6),
    saq(3, T, """There are several disease conditions that are associated with poor meat hygiene.
a) Name one bacterial disease. (1.2 marks)
b) Name one parasitic disease. (1.2 marks)
c) Name one basic method for avoiding diseases from meat. (1.2 marks)
d) Name one safety measure that slaughter house workers should maintain while attending slaughter processes. (1.2 marks)
e) What is examination of animals before slaughter called? (1.2 marks)""",
        [("a) Any one: salmonellosis, anthrax, tuberculosis, brucellosis, E. coli infection, listeriosis, Clostridium perfringens food poisoning", 1.2),
         ("b) Any one: taeniasis/ cysticercosis (Taenia solium, T. saginata), trichinellosis, toxoplasmosis, hydatidosis", 1.2),
         ("c) Any one: cook meat thoroughly; meat inspection (only inspected meat); hygienic slaughter and handling; chilling/ cold chain", 1.2),
         ("d) Any one: protective clothing, gloves, boots and aprons; hand washing; vaccination/ health check of workers; careful knife handling (cut-resistant gloves)", 1.2),
         ("e) Ante-mortem inspection", 1.2)],
        """a) Salmonellosis (others: anthrax, tuberculosis, brucellosis, E. coli or Listeria infection).
b) Taeniasis/ cysticercosis caused by Taenia solium (pork) or Taenia saginata (beef) (others: trichinellosis, toxoplasmosis).
c) Cook meat thoroughly to a safe core temperature (also: eat only inspected meat from hygienic slaughter, and keep it chilled).
d) Wear protective clothing - gloves, apron, boots and a cap - and wash hands and tools often (also: handle knives safely and have regular health checks).
e) Ante-mortem inspection.""", marks=6),
    saq(4, T, """Answer the following questions with regard to breeding:
a) A mule is born out of mating of horse and donkey. What is the sex of each parent? (3 marks)
b) What is the chromosome number of a mule? (1 mark)
c) What is the chromosome number of a horse? (1 mark)
d) What is the chromosome number of a donkey? (1 mark)""",
        [("a) Sire: male donkey (jack); dam: female horse (mare); the reverse cross (stallion x jenny) gives a hinny", 3),
         ("b) 63 (2n = 63)", 1), ("c) 64 (2n = 64)", 1), ("d) 62 (2n = 62)", 1)],
        """a) A mule is the offspring of a male donkey (jack) mated to a female horse (mare). The reverse cross - a male horse (stallion) on a female donkey (jenny) - gives a hinny.
b) 63 chromosomes (32 from the horse and 31 from the donkey); the odd number upsets meiosis, so mules are almost always sterile.
c) 64 (2n = 64).
d) 62 (2n = 62).""", marks=6),
    dict(saq(5, T, """Newcastle disease is one of the most important diseases of poultry.
a) Name its cause and describe its main clinical signs. (3 marks)
b) Describe how Newcastle disease is prevented and controlled on a poultry farm. (3 marks)""",
        [("a) Cause: Newcastle disease virus (avian paramyxovirus type 1, an avulavirus); spread by contact, droppings, air, equipment", 1),
         ("a) Signs: sudden deaths, respiratory signs (gasping, coughing), greenish watery diarrhoea, nervous signs (twisted neck, paralysis), sharp drop in egg production and misshapen eggs; haemorrhages in the proventriculus", 2),
         ("b) Vaccination programme (e.g. live F/ B1/ LaSota strains by eye drop or drinking water, booster; killed vaccine for layers)", 1.5),
         ("b) Biosecurity: all-in all-out, restricted visitors, footbaths, clean and disinfect, keep wild birds out, safe disposal of dead birds; report outbreaks, culling and movement control", 1.5)],
        """a) Newcastle disease is caused by Newcastle disease virus (avian paramyxovirus type 1). It spreads by direct contact with sick birds, droppings, aerosols and contaminated feed, water, equipment, people and vehicles. Signs depend on the strain: sudden high mortality; respiratory signs (gasping, coughing, nasal discharge); greenish, watery diarrhoea; nervous signs such as twisting of the neck (torticollis), tremors and paralysis; and a sharp fall in egg production with soft-shelled or misshapen eggs. At post-mortem there are haemorrhages in the proventriculus and intestine.
b) Prevention relies on vaccination and biosecurity. Vaccinate chicks with live vaccines (e.g. F, B1 or LaSota strains) by eye or nasal drop or in drinking water, with boosters as scheduled, and use killed (oil-emulsion) vaccine for long-lived layers and breeders. Biosecurity: buy chicks from a reliable hatchery, keep an all-in all-out system, restrict visitors, use footbaths and farm clothing, keep wild birds out, clean and disinfect houses and equipment between batches and dispose of dead birds safely. If an outbreak is suspected, report to the veterinary authority; control is by isolation, culling, disinfection and movement restrictions.""", marks=6), real=False, new=True),
    dict(saq(6, T, """Brucellosis is an important zoonotic disease of livestock.
a) Name the causative organism in cattle and describe the main signs of the disease in cattle. (3 marks)
b) How do people become infected, and how is the disease controlled in a cattle herd? (3 marks)""",
        [("a) Brucella abortus (cattle); B. melitensis in sheep and goats, B. suis in pigs", 1),
         ("a) Signs: abortion in the last third of pregnancy, retained placenta, metritis, infertility, weak calves, fall in milk yield; orchitis and epididymitis in bulls; hygroma", 2),
         ("b) Human infection: handling aborted foetuses, placenta and discharges; raw milk and milk products; undulant fever", 1),
         ("b) Control: test (RBPT, ELISA, milk ring test) and remove/ cull reactors; vaccination of young females (S19/ RB51); hygienic disposal of aborted material and disinfection; buy tested animals; pasteurise milk; protective gloves", 2)],
        """a) In cattle brucellosis is caused by Brucella abortus (B. melitensis affects sheep and goats and B. suis pigs). The main sign is abortion in the last third of pregnancy, followed by retained placenta, metritis and infertility; weak calves may be born and milk yield falls. Bulls develop orchitis and epididymitis, and some animals have swollen knee joints (hygroma).
b) People are infected by handling aborted foetuses, placentas and uterine discharges without protection (farmers, veterinarians, butchers) and by drinking raw milk or eating unpasteurised dairy products; they suffer undulant fever, joint pain and fatigue. Control in a herd: test regularly (Rose Bengal plate test, ELISA, milk ring test) and remove or cull positive animals; vaccinate young female calves (S19 or RB51) where allowed; isolate cows that abort, dispose of aborted material by burial or burning and disinfect the area; buy only tested animals; pasteurise or boil milk; and wear gloves when assisting calvings.""", marks=6), real=False, new=True),
]
C1 = ("Poultry industry is booming in Bhutan despite strong resistance from religious sentiments. To achieve and sustain livestock product self-sufficiency, "
      "poultry is one of the most important components. As livestock entrepreneur to establish a broiler farm, describe the establishment and economics of "
      "completing a cycle of broiler business with the capacity of 500 birds.\n")
C2 = ("Pork industry is still struggling to achieve the target of pork self-sufficiency in the country. Bhutan produces only about 1/3 of pork required for domestic "
      "consumption. In other sense, 2/3 of pork required every year is being imported. The following questions are on establishing and running 50 fatteners.\n")
ILL = ["Illustrative cost and price figures: an expert should check current Bhutan prices."]
LA = [
    (C1 + "a) Describe in detail the cost of constructing housings and other associated infrastructure. (10 marks)\n"
     "b) Describe in detail the production and marketing: feed, salary, sale of dressed chicken, other associated costs and show the net profit. For calculating the net profit, "
     "do not include the cost of housing and other associated infrastructure. Include only the cost starting from the receipt of DOC. (10 marks)",
     [("a) Size and design: about 0.1 m2 (1 sq ft) per broiler -> shed of about 50 m2 for 500 birds; site (dry, well-drained, away from houses and water), east-west orientation, deep litter floor, half walls with wire mesh and curtains, roof with overhang", 4),
      ("a) Associated infrastructure: feed/ store room, small dressing (slaughter) room, water supply and tank, electricity, footbath and fencing, manure/ carcass disposal pit; equipment (brooders, feeders, drinkers, scale, freezer)", 3),
      ("a) Itemised cost estimate with a total (illustrative Nu), and depreciation spread over the useful life of the shed", 3),
      ("b) Production: receive DOC, brooding (32-35 C falling weekly), feeding starter/ finisher, vaccination (e.g. ND, IBD), litter care, about 5-6 weeks to about 2 kg; mortality allowance", 3),
      ("b) Costs itemised: DOC, feed (about 3.5 kg/ bird), labour/ salary, vaccines and medicines, litter, power/ fuel, dressing and packing, transport and marketing", 3),
      ("b) Income from dressed chicken (birds sold x dressed weight x price) plus manure; net profit = income - costs, shown clearly; markets (towns, hotels, meat shops)", 4)],
     """a) Illustrative plan (prices to be adjusted to current local rates). A broiler needs about 0.1 m2 (1 sq ft) of floor space, so 500 birds need a deep-litter shed of about 50 m2 (e.g. 10 m x 5 m). Choose a dry, well-drained site away from houses and streams with road access; orient the long axis east-west; build a concrete floor with 8-10 cm of litter (sawdust or rice husk), half walls (about 0.6 m) with wire mesh above and curtains, and a CGI roof with 0.6-1 m overhangs.
Illustrative costs: shed 50 m2 x Nu 4,000 = Nu 200,000; store and dressing room 15 m2 x Nu 4,000 = Nu 60,000; water supply and tank Nu 20,000; electrical wiring and lights Nu 15,000; fencing and footbath Nu 20,000; manure/ carcass disposal pit Nu 10,000; equipment - 15 feeders (Nu 7,500), 15 drinkers (Nu 6,000), 4 brooders/ heaters (Nu 10,000), weighing scale, dressing equipment and chest freezer (Nu 40,000). Total about Nu 388,500. Spread over a shed life of about 15 years (equipment 5 years) this is a small cost per cycle.
b) Production (one cycle of about 6 weeks plus 2 weeks for cleaning): receive 500 day-old chicks, brood at 32-35 C falling about 3 C a week, give starter then finisher feed and clean water at all times, vaccinate (e.g. Newcastle disease and IBD as scheduled), keep litter dry and keep records. Birds reach about 2 kg live weight in 5-6 weeks. Allow 5% mortality: 475 birds sold.
Illustrative costs: DOC 500 x Nu 55 = 27,500; feed 1,750 kg (about 3.5 kg/ bird) x Nu 40 = 70,000; labour, one worker for 1.5 months = 22,500; vaccines and medicines 3,000; litter 2,000; electricity, water and brooding fuel 3,000; dressing and packing 475 x Nu 10 = 4,750; transport and marketing 4,000. Total cost = Nu 136,750.
Income: 475 birds x 1.4 kg dressed (70% of 2 kg) = 665 kg x Nu 280 = Nu 186,200; litter/ manure sold about Nu 2,000. Total income Nu 188,200.
Net profit per cycle = 188,200 - 136,750 = about Nu 51,450 (before housing depreciation). Marketing: meat shops and supermarkets in nearby towns, hotels and restaurants, institutions and direct orders, sold fresh or chilled from a hygienic, licensed dressing unit."""),
    (C1 + "In future, other than selling dressed broiler, describe your plans to diversify products from your broiler. (20 marks)",
     [("Portioned and packaged fresh/ frozen products: cut-up parts (breast, legs, wings), boneless meat, minced chicken, branded packaging", 4),
      ("Processed and ready-to-cook/ eat products: sausages, nuggets, patties, marinated chicken, smoked/ dried chicken, pickles, momo fillings; with food safety approval", 6),
      ("By-products: manure/ litter as compost or organic fertiliser and biogas; feathers, offal and blood processed safely (meal, pet food); eggs/ breeder or hatchery expansion", 5),
      ("Requirements and marketing: market study, processing equipment, cold chain, licences (food safety authority), HACCP, branding, outlets (hotels, schools, supermarkets), value-addition benefits", 5)],
     """Beyond selling whole dressed birds I would add value in stages. (1) Cut-up and packaged products: breast, legs, thighs and wings sold separately, boneless fillets and minced chicken in labelled, branded packs - fresh-chilled for nearby towns and frozen for distant shops. (2) Processed, ready-to-cook and ready-to-eat products: chicken sausages, nuggets, patties and burger mixes, marinated and spiced chicken, smoked or dried chicken and chicken pickle, and fillings for momos; these sell at higher prices to hotels, restaurants, supermarkets and institutions. (3) By-products: composted litter and manure sold as organic fertiliser or used in a biogas plant; feathers, blood and offal processed safely into meal or pet food instead of being dumped; later, a small hatchery or parent flock to supply my own chicks and other farmers. (4) Requirements: a market study, a small processing room with a mincer, sausage filler, freezer and vacuum sealer, a cold chain, food business licence and approval from the food safety authority, HACCP-based hygiene and labelling, trained staff and a brand. Diversification spreads risk, uses all parts of the bird, raises income per bird, creates jobs and substitutes imported processed chicken."""),
    (C2 + "a) Describe in detail the cost of constructing housings and other associated infrastructure. (10 marks)\n"
     "b) Describe in detail the production and marketing: feed, salary, sale of fattened pigs and other associated costs and show the net profit. For calculating the net profit, "
     "do not include the cost of housing and other associated infrastructure. Include only the cost starting from the receipt of piglet at subsidized rate. (10 marks)",
     [("a) Design: pens for groups of about 10 pigs at about 1 m2 per finisher (plus dunging area) -> 5 pens, shed about 80 m2 with feeding passage; sloping concrete floor, drains, walls, roof with overhang, east-west orientation, dry site away from houses", 4),
      ("a) Associated infrastructure: feed store, water supply/ nipple drinkers, troughs, electricity, manure pit or biogas plant, footbath, fencing, loading ramp, isolation pen", 3),
      ("a) Itemised cost estimate with a total (illustrative Nu), and depreciation", 3),
      ("b) Production: receive weaned piglets (about 2 months, 15-20 kg), quarantine, deworm and vaccinate; grower then finisher ration; about 4-5 months to about 90 kg; records, biosecurity (no raw swill, ASF/ CSF)", 3),
      ("b) Costs itemised: piglets at the subsidised rate, feed (about 240 kg/ pig), salary, veterinary, power/ water, transport and marketing, mortality allowance", 3),
      ("b) Income: pigs sold x weight x price plus manure; net profit = income - costs, shown clearly; markets (meat shops, towns, hotels, festivals)", 4)],
     """a) Illustrative plan (prices to be adjusted to current local rates). House the 50 fatteners in 5 pens of 10 pigs, each about 12 m2 (about 1 m2 per finisher plus a dunging area), with a central feeding passage: a shed of about 80 m2. Choose a dry, well-drained site downwind of houses and away from streams; orient east-west; build a sloping concrete floor with drains to a manure pit, brick or block walls about 1.2 m high with open space above, and a CGI roof with good overhangs.
Illustrative costs: shed 80 m2 x Nu 4,500 = Nu 360,000; feed store 15 m2 = Nu 60,000; water supply, tank and nipple drinkers = Nu 25,000; feeding troughs = Nu 15,000; electricity = Nu 15,000; manure pit or small biogas plant = Nu 40,000; fencing, footbath and loading ramp = Nu 25,000. Total about Nu 540,000, depreciated over about 15-20 years.
b) Production (one cycle of about 4-5 months): receive 50 weaned piglets of about 15-20 kg at the subsidised rate, keep them apart for 2 weeks, deworm and vaccinate as advised by the veterinary office; feed a grower ration, then a finisher ration, with clean water; group by size, keep pens clean and dry, keep records of feed, weight and health, and follow strict biosecurity (no uncooked swill, visitor control) against ASF and classical swine fever. Pigs reach about 90 kg live weight. Allow 2% mortality: 49 pigs sold.
Illustrative costs: piglets 50 x Nu 3,000 (subsidised) = 150,000; feed 12,000 kg (about 240 kg/ pig) x Nu 35 = 420,000; salary, one worker for 5 months = 75,000; veterinary costs 10,000; electricity and water 10,000; transport and marketing 15,000; miscellaneous 10,000. Total cost = Nu 690,000.
Income: 49 pigs x 90 kg = 4,410 kg live weight x Nu 180 = Nu 793,800; manure/ slurry sold or used about Nu 5,000. Total about Nu 798,800.
Net profit per cycle = 798,800 - 690,000 = about Nu 108,800 (before housing depreciation). Marketing: licensed meat shops and butchers in nearby towns, hotels and restaurants, and the high demand during Losar and other festivals; selling locally replaces imported pork."""),
    (C2 + "Describe in detail about different pork products you would produce in future. (20 marks)",
     [("Fresh and packaged cuts: loin, belly, shoulder/ butt, leg, ribs, minced pork; chilled/ frozen, branded", 4),
      ("Cured and smoked products: bacon, ham, smoked pork, dried pork (sikam), salted pork", 5),
      ("Sausages and processed products: fresh and smoked sausages, salami, meatballs, patties, momo fillings, pickles, canned pork, lard; by-products (skin, offal, blood) used safely", 6),
      ("Requirements: hygienic licensed slaughter and processing, cold chain, food safety approval and HACCP, labelling, market study and outlets, import substitution and higher income", 5)],
     """In future I would process my pigs into a range of products instead of selling only live or fresh pork. (1) Fresh cuts: loin, belly, shoulder, leg, ribs and minced pork, packed in labelled chilled or frozen packs for supermarkets, meat shops, hotels and restaurants. (2) Cured and smoked products: bacon from the belly, ham from the leg, smoked pork, salted pork and dried pork (sikam), which keeps well and is in great demand in Bhutan. (3) Sausages and other processed products: fresh and smoked sausages, salami, meatballs and patties, momo fillings, pork pickle and canned pork; lard rendered from back fat. (4) By-products: pig skin, offal and blood used safely for local dishes or processed, with the rest composted; manure used for biogas. (5) Requirements: slaughter in a licensed, hygienic facility with meat inspection; a processing unit with a smokehouse, mincer, sausage filler, chillers and freezers; food business licence and approval from the food safety authority; HACCP-based hygiene, proper curing (salt, nitrite at safe levels), labelling with dates; market study and outlets; trained staff and a brand. Processed products sell at a higher price, extend shelf life, reduce waste, create jobs and help replace the large share of pork (and processed pork) that Bhutan imports."""),
]
for i, (s, kp, mod) in enumerate(LA):
    Q.append(dict(key=f"L{i + 1}", real=True, type="long_answer", marks=20, topic=T, stem=s, key_points=kp, model=mod, issues=(ILL if i in (0, 2) else [])))
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (answer any 5 of 6)", "type": "short_answer", "count": 6, "marks_each": 6, "answer_any": 5},
    {"title": "Section B: Long answer questions (answer any 2 of 4)", "type": "long_answer", "count": 4, "marks_each": 20, "answer_any": 2},
]
