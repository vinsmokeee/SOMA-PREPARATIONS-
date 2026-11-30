"""ME Technical Paper III (Subject Specialisation Paper), Animal Science, BCSE 2022 - real paper (PDF sent by the founder, 30 Nov 2026).
Re-laid to the 2025 Animal Science layout (the latest): 30 MCQs, Part II any 5 of 6 short answers x 6, Section B any 2 of 4
long answers x 20. The 2022 paper had four short answers x 5 and two 50-mark cases.
Repeats (same question already live for Animal Science, recorded as 2022 appearances, NOT loaded and not padded):
MCQ 6 (gestation of a sow/ pig), 9 (intermediate host of Fasciola), 10 (age for Marek's vaccine), 13 (hormone for milk
let-down), 29 (drug of choice for Fasciola); Case I Q3 (broiler farm with 2000 broilers, one cycle) and Case I Q4
(potential market for chicken in Bhutan) = 2023 long answers 3 and 4a. So Part I has 25 MCQs here.
Replaced by new MCQs (marked new): 2 (Hyline lines include brown and white layers; RIR also lays brown eggs - ambiguous),
14 and 15 (years of the Livestock Act and the Livestock Rules and Regulations could not be confirmed), 16 (year of the first
H5N1 outbreak in Bhutan could not be confirmed), 17 (which systems are or are not practised in Bhutan could not be confirmed),
18 (weaning age varies from 3 to 8 weeks by system - no single answer), 20 (self-sufficiency changes over time; could not be
confirmed), 28 (serotypes in the vaccine now used in Bhutan could not be confirmed).
Short answers (re-marked 5 -> 6): 1 pasture mixture and fodder conservation (a 2, b 4); 2 CNVR - part b (expansion and
coordinator of 'NADPM & RCP') could not be confirmed and was replaced by a question on how CNVR controls rabies, so the
short answer is marked new; 3 Jersey blood level - part b's '75% Nublang bull' does not say what the other 25% is, so it
is stated as a purebred Nublang bull (a 3, b 3); 4 five abbreviations x 1.2. Two new short answers (African swine fever;
feed conversion ratio; marked new) make six.
Long answers: 1 = Case I Q1 piggery with 200 fatteners (10 -> 15) + Q2 market for pork (5); 2 = Case I Q5 circular economy
(10) + Q6 export (10); 3 = Case II Q5 role of the National Biodiversity Centre (5 -> 10) + Q6 role of Bhutan Livestock
Development Corporation Ltd (5 -> 10); 4 = new long answer on ration formulation (Pearson square; marked new). Case II Q1-Q4
(mandates and research of the named dairy, poultry and pig centres and NCAH Serbithang; names of the farms rearing native
cattle, chickens, pigs, mithun and Spiti horses) were left out: the mandates and farm names could not be confirmed.
Fixes: MCQ 3 'Apis cerena/ laborisa' -> 'Apis cerana/ laboriosa'; MCQ 22 'complimentary' -> 'complementary'.
Long answer 1 and 2 use illustrative figures; long answer 3 (b) describes BLDCL's roles in general terms - an expert should check.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Animal Science): BCSE 2022, batch 1"
GROUP_TAG = "animalsci2022"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "animal-science"
ADDS_TO_PAPER = True  # 2025 is the latest Animal Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2022 Main Examination, Technical Paper III, Animal Science", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Animal Science"

MCQ = r"""[
{
"n": 1,
"stem": "Name the gas exploited by Biogas project in Bhutan to be used in household cooking:",
"opts": [
"Butane",
"Methane",
"Ethane",
"Carbon dioxide"
]
},
{
"n": 2,
"stem": "Brown egg layer chicken popularly reared in Bhutan:",
"opts": [
"White leghorn",
"Hyline",
"Rhode Island Red",
"Plymouth Rock"
]
},
{
"n": 3,
"stem": "Exotic bee species popularly reared in Bhutan:",
"opts": [
"Apis cerena",
"Apis dorsata",
"Apis laborisa",
"Apis mellifera"
]
},
{
"n": 4,
"stem": "Broad leaf fodder tree abundantly found in tropical and subtropical areas:",
"opts": [
"Willow",
"Ficus",
"Oak",
"Pine"
]
},
{
"n": 5,
"stem": "Average length of estrus cycle in a cow:",
"opts": [
"19 days",
"21 days",
"23 days",
"25 days"
]
},
{
"n": 6,
"stem": "Average length of gestation in a sow:",
"opts": [
"115 days",
"117 days",
"119 days",
"121 days"
]
},
{
"n": 7,
"stem": "Range of chicken egg hatching:",
"opts": [
"17-18 days",
"18-19 days",
"19-20 days",
"20-21 days"
]
},
{
"n": 8,
"stem": "Exotic cold water fish species introduced in Bhutanese river system:",
"opts": [
"Carp",
"Barramundi",
"Trout",
"Salmon"
]
},
{
"n": 9,
"stem": "Intermediate host of Fasciola parasite:",
"opts": [
"Fly",
"Beetle",
"Snail",
"Bees"
]
},
{
"n": 10,
"stem": "Marek’s disease vaccination age in chicken:",
"opts": [
"0 day old",
"3 days old",
"6 days old",
"9 days old"
]
},
{
"n": 11,
"stem": "A typical example of transboundary animal disease:",
"opts": [
"Black quarter",
"Glander",
"Strangle",
"Foot and Mouth Disease"
]
},
{
"n": 12,
"stem": "Hormone responsible for cows coming in heat:",
"opts": [
"Oxytocin",
"Progesterone",
"Estrogen",
"Prolactin"
]
},
{
"n": 13,
"stem": "Hormone responsible for milk let down:",
"opts": [
"Oxytocin",
"Progesterone",
"Estrogen",
"Prolactin"
]
},
{
"n": 14,
"stem": "Existing Livestock Act of Bhutan is of year:",
"opts": [
"2019",
"2001",
"2003",
"2005"
]
},
{
"n": 15,
"stem": "Existing Livestock Rules and Regulations is of year:",
"opts": [
"2016",
"2017",
"2018",
"2019"
]
},
{
"n": 16,
"stem": "Select the year of first outbreak of Bird Flu (H5N1) in Bhutan.",
"opts": [
"2008",
"2010",
"2012",
"2014"
]
},
{
"n": 17,
"stem": "Which of the following poultry rearing system is not practised in Bhutan?",
"opts": [
"Battery cage",
"Free range",
"Intensive",
"Extensive"
]
},
{
"n": 18,
"stem": "Range of weaning age of piglets:",
"opts": [
"25-30 days",
"30-35 days",
"35-40 days",
"40-45 days"
]
},
{
"n": 19,
"stem": "Choice of fluid in the treatment of milk fever in a cow:",
"opts": [
"Dextrose-5",
"Normal saline",
"Calcium borogluconate",
"Ringer lactate"
]
},
{
"n": 20,
"stem": "Bhutan is self-sufficient in which of the following livestock produce?",
"opts": [
"Pork",
"Milk",
"Egg",
"Honey"
]
},
{
"n": 21,
"stem": "What is the temperature and time for regular HTST pasteurization of milk?",
"opts": [
"138ºC for 2 sec",
"72ºC for 15 sec",
"115ºC for 20 min",
"63ºC for 30 min"
]
},
{
"n": 22,
"stem": "The method of crossing two different breeds that have complimentary traits to produce a hybrid progeny is called:",
"opts": [
"Inbreeding",
"Cross breeding",
"Outbreeding",
"Back-crossing"
]
},
{
"n": 23,
"stem": "Which of the following criteria are used for evaluation of semen?",
"opts": [
"Motility",
"Volume",
"Concentration",
"All of the above"
]
},
{
"n": 24,
"stem": "Which of the following is a compound stomach animal?",
"opts": [
"Cow",
"Horse",
"Dog",
"Cat"
]
},
{
"n": 25,
"stem": "In Bhutan, horse breeding with Haflinger breed was discontinued from late 1990s and subsequently the Department of Livestock introduced mountain pony breed of horse. Select the introduced breed:",
"opts": [
"Jhanskari",
"Shetland",
"Spiti",
"Thoroughbred"
]
},
{
"n": 26,
"stem": "Correct order of compound stomach (anterior to posterior):",
"opts": [
"Omasum, rumen, reticulum and abomasum",
"Rumen, reticulum, omasum and abomasum",
"Rumen, omasum, reticulum and abomasum",
"Abomasum, omasum, reticulum and rumen"
]
},
{
"n": 27,
"stem": "Which one of the following poultry vaccinations is not practised in Bhutan?",
"opts": [
"Infectious bursal disease",
"Avian Influenza",
"Newcastle disease",
"Marek’s Disease"
]
},
{
"n": 28,
"stem": "Currently used FMD vaccine in Bhutan contains:",
"opts": [
"Serotype A, O, C",
"Serotype A, O Asia-1",
"Serotype A, O",
"Serotype O, Asia-1"
]
},
{
"n": 29,
"stem": "Choice of drug for the treatment of Fasciola:",
"opts": [
"Triclabendazole",
"Piperazine",
"Praziquantel",
"Oxyclozanide"
]
},
{
"n": 30,
"stem": "Final host of Taenia solium:",
"opts": [
"Human",
"Pig",
"Dog",
"Cat"
]
}
]"""
FIX = {3: {"opts": ["Apis cerana", "Apis dorsata", "Apis laboriosa", "Apis mellifera"]},
       22: {"stem": "The method of crossing two different breeds that have complementary traits to produce a hybrid progeny is called:"}}
KEY = {
    1: ("b", "Biogas is mainly methane (about 50-70%), the gas burnt for cooking."),
    3: ("d", "Apis mellifera (European honey bee) is the exotic species; A. cerana, A. dorsata and A. laboriosa are native."),
    4: ("b", "Ficus species are the common broad-leaf fodder trees of tropical and subtropical areas."),
    5: ("b", "The oestrous cycle of a cow averages 21 days (range 18-24)."), 7: ("d", "Chicken eggs hatch in about 21 days (20-21)."),
    8: ("c", "Brown trout, a cold-water fish, was introduced into Bhutan's rivers."),
    11: ("d", "FMD spreads rapidly across borders and is a classic transboundary animal disease."),
    12: ("c", "Oestrogen from the follicle causes heat (oestrous behaviour)."),
    19: ("c", "Milk fever is hypocalcaemia, treated with calcium borogluconate given slowly IV."),
    21: ("b", "HTST pasteurisation: 72 °C for 15 seconds (63 °C for 30 min is the batch/ LTLT method)."),
    22: ("b", "Crossbreeding mates two breeds to combine complementary traits and gain hybrid vigour."),
    23: ("d", "Semen is evaluated for volume, concentration, motility (and morphology)."), 24: ("a", "The cow is a ruminant with a four-compartment stomach."),
    25: ("c", "The Spiti, a hardy Himalayan mountain pony, was introduced after Haflinger breeding stopped (the paper's Case II also refers to a farm for Spiti horses)."),
    26: ("b", "Rumen, reticulum, omasum, abomasum."),
    27: ("b", "Bhutan controls avian influenza by stamping out (culling), not by vaccination; IBD, ND and Marek's vaccines are used."),
    30: ("a", "Humans are the definitive (final) host of Taenia solium; pigs are the intermediate host."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Which of the following chicken breeds lays white-shelled eggs?", ["White Leghorn", "Rhode Island Red", "Australorp", "Plymouth Rock"], "a",
            "White Leghorn is the classic white-egg layer; the others lay brown or tinted eggs."),
    new_mcq(2, T, "Which international organisation sets the standards for animal health and zoonoses that are recognised under the WTO SPS Agreement?", ["World Organisation for Animal Health (WOAH, formerly OIE)", "World Health Organization (WHO)", "World Trade Organization (WTO)", "International Union for Conservation of Nature (IUCN)"], "a",
            "WOAH (OIE) is the reference body for animal health standards under the SPS Agreement."),
    new_mcq(3, T, "The Codex Alimentarius standards are concerned with", ["food safety and quality", "conservation of wild animals", "veterinary education", "pasture development"], "a",
            "The FAO/WHO Codex Alimentarius sets international food standards."),
    new_mcq(4, T, "Highly pathogenic avian influenza (bird flu) is caused by", ["Influenza A virus (e.g. subtype H5N1)", "Newcastle disease virus", "Mycoplasma gallisepticum", "Pasteurella multocida"], "a",
            "HPAI is caused by influenza A viruses such as H5N1; Pasteurella causes fowl cholera."),
    new_mcq(5, T, "Rearing poultry on a deep litter floor inside a house, with all feed supplied, is an example of", ["an intensive system", "an extensive system", "a free-range system", "backyard scavenging"], "a",
            "Deep litter and cage systems keep birds confined with full feeding: intensive systems."),
    new_mcq(6, T, "Piglets raised indoors are commonly given an iron injection in the first few days of life to prevent", ["anaemia", "rickets", "scours caused by E. coli", "swine fever"], "a",
            "Sow's milk is low in iron and indoor piglets have no soil contact, so iron-deficiency anaemia develops."),
    new_mcq(7, T, "Which dairy product is made by churning cream?", ["Butter", "Cheese", "Yoghurt", "Paneer"], "a",
            "Churning breaks fat globules so they clump into butter."),
    new_mcq(8, T, "Foot and mouth disease is caused by a virus belonging to the genus", ["Aphthovirus", "Morbillivirus", "Capripoxvirus", "Orbivirus"], "a",
            "FMD virus is an Aphthovirus (family Picornaviridae) with seven serotypes."),
    saq(1, T, """Answer both parts:
a) Name the improved temperate pasture seed mixture. (2 marks)
b) Briefly describe two winter fodder conservation methods. (4 marks)""",
        [("a) Temperate grass-legume mixture: cocksfoot (orchard grass), tall fescue and Italian/ perennial ryegrass with white clover (legume)", 2),
         ("b) Any two, each described: hay making (cut at early flowering, sun-dry to about 15% moisture, store dry); silage making (chop green fodder, pack, exclude air, ferment to pH about 4); also urea-treated straw, fodder trees/ tree leaves conserved", 4)],
        """a) The improved temperate pasture mixture is a grass-legume mixture of cocksfoot (orchard grass), tall fescue and Italian or perennial ryegrass sown with white clover; the legume fixes nitrogen and raises protein, and the grasses give bulk.
b) (1) Hay making: cut the grass or oats at early flowering when nutrients are highest, dry it in the sun (on racks or the ground, turning it) to about 15% moisture so that it does not mould, and store it in a dry, covered place for winter feeding. (2) Silage making: chop green fodder such as maize, oats or pasture grass at the right stage, fill it into a pit, bunker or plastic bag, press out the air and seal it airtight; lactic acid bacteria ferment the sugars and lower the pH to about 4, preserving the green fodder for months. Treating paddy straw with urea is another method that improves winter roughage.""", marks=6),
    dict(saq(2, T, """Answer both parts:
a) Write the extended form of CNVR and name the animal for which this protocol is used. (2 marks)
b) Explain how CNVR helps to control the dog population and rabies. (4 marks)""",
        [("a) Catch-Neuter-Vaccinate-Release; free-roaming (stray) dogs", 2),
         ("b) Neutering (sterilisation) stops breeding so the population falls over time; vaccinating against rabies builds herd immunity (about 70% coverage) and breaks transmission; released dogs keep their territory so new unvaccinated dogs do not move in; ear notch/ marking and records; combined with responsible ownership and waste control", 4)],
        """a) CNVR stands for Catch-Neuter-Vaccinate-Release. It is used for free-roaming (stray) dogs.
b) Dogs are caught humanely, sterilised (castration or spaying), vaccinated against rabies, marked (e.g. an ear notch) and released where they were caught. Sterilisation stops breeding, so the number of stray dogs falls over the years without culling. Vaccinating a large share of the dog population (about 70%) builds herd immunity and breaks the chain of rabies transmission to other dogs, livestock and people. Because sterilised, vaccinated dogs keep their territory, they prevent new unvaccinated dogs from moving in. CNVR works best when combined with registration and responsible ownership of pet dogs and good management of waste that feeds stray dogs.""", marks=6), real=False, new=True),
    saq(3, T, """What is the Jersey blood level in a progeny:
a) Born out of a 50% Jersey cow and a 75% Jersey bull? (3 marks)
b) Born out of a 75% Jersey cow and a purebred Nublang bull (0% Jersey)? (3 marks)""",
        [("a) Progeny blood level = (sire % + dam %) / 2 = (75 + 50) / 2 = 62.5% Jersey", 3),
         ("b) (0 + 75) / 2 = 37.5% Jersey (62.5% Nublang)", 3)],
        """Each parent passes on half of its genes, so the progeny's blood level is the average of the sire's and dam's levels.
a) (75% + 50%) / 2 = 62.5% Jersey.
b) (0% + 75%) / 2 = 37.5% Jersey (and 62.5% Nublang).""", marks=6),
    saq(4, T, """Write the extended form of the following:
a) Disease - ASF (1.2 marks)
b) Milk component - SNF (1.2 marks)
c) Nutrient - CP (1.2 marks)
d) Vaccine - ARV (1.2 marks)
e) Hormone - PG (1.2 marks)""",
        [("a) African Swine Fever", 1.2), ("b) Solids-Not-Fat", 1.2), ("c) Crude Protein", 1.2), ("d) Anti-Rabies Vaccine", 1.2), ("e) Prostaglandin", 1.2)],
        """a) ASF - African Swine Fever.
b) SNF - Solids-Not-Fat.
c) CP - Crude Protein.
d) ARV - Anti-Rabies Vaccine.
e) PG - Prostaglandin.""", marks=6),
    dict(saq(5, T, """Answer both parts:
a) What is African swine fever and why is it a serious threat to pig farmers? (2 marks)
b) Describe four measures to prevent African swine fever from entering a pig farm. (4 marks)""",
        [("a) Highly contagious viral haemorrhagic disease of domestic and wild pigs (ASF virus, Asfarviridae); very high mortality (up to 100%); no vaccine or treatment, control by culling; not a human disease but huge economic loss and trade bans", 2),
         ("b) Any four: buy pigs only from known healthy sources and quarantine new pigs; do not feed swill/ kitchen waste or uncooked pork; fencing and restricting visitors and vehicles, farm clothes and footbaths; cleaning and disinfection; keep wild pigs away; do not move pigs or pork from affected areas; report sick/ dead pigs immediately", 4)],
        """a) African swine fever (ASF) is a highly contagious viral haemorrhagic disease of domestic and wild pigs caused by the ASF virus. It causes high fever, red or blue skin patches, bleeding and death, with mortality up to 100%. There is no effective treatment or widely available vaccine, so outbreaks are controlled by culling, movement bans and trade restrictions. It does not infect people, but it can wipe out a farmer's herd and income.
b) (1) Buy piglets only from known healthy sources and keep new pigs apart (quarantine) before mixing. (2) Never feed swill, kitchen waste or uncooked pork products, which can carry the virus for months. (3) Fence the farm, limit visitors and vehicles, and use farm clothes, boots and footbaths; clean and disinfect pens, equipment and vehicles. (4) Keep wild pigs out, avoid moving pigs or pork from infected areas, and report any sick or sudden pig deaths to the veterinary office at once.""", marks=6), real=False, new=True),
    dict(saq(6, T, """A broiler farmer's batch of birds ate 3 400 kg of feed and reached a total live weight of 2 000 kg at sale.
a) What is feed conversion ratio (FCR), and what is the FCR of this batch? (3 marks)
b) Give three ways to improve FCR in broilers. (3 marks)""",
        [("a) FCR = feed consumed / weight gain (or product); 3 400 / 2 000 = 1.7 (a lower FCR is better)", 3),
         ("b) Any three: good-quality balanced feed by phase; avoid feed wastage (feeder height, not overfilling); good chick quality and brooding; correct temperature and ventilation; clean water always; disease control, vaccination and biosecurity; correct stocking density; sell at the right age/ weight", 3)],
        """a) Feed conversion ratio (FCR) is the amount of feed an animal eats to produce one unit of product (live weight gain, eggs or milk). For this batch, FCR = 3 400 kg feed / 2 000 kg live weight = 1.7, i.e. 1.7 kg of feed per kg of live weight (strictly, the chicks' starting weight should be subtracted, which makes it slightly higher). A lower FCR means better efficiency and lower cost.
b) (1) Feed good-quality, balanced starter and finisher rations and prevent wastage by setting feeders at the right height and not overfilling them. (2) Provide good brooding, correct temperature, ventilation and clean water at all times, with the right stocking density. (3) Prevent disease through vaccination, biosecurity and dry litter, and sell birds at the optimum age, before FCR rises as they grow older.""", marks=6), real=False, new=True),
]
C1 = ("The COVID-19 pandemic has tested the economic resilience of almost all countries in the whole world in one or other ways. Bhutan is no exception in this testing. "
      "Country significantly exhausted its financial reserve in responding to COVID-19 pandemic. Livestock sector is one of the few sectors that has shown an increased GDP "
      "contribution during these difficult times. During this period many farmers realized the potentials of livestock farming as a safety net for such difficult times and "
      "started piggery and poultry enterprises. This indicates that livestock farming is one of the most resilient sectors in supporting circular economy. As an Animal Science "
      "graduate and employed in these sectors, how would you support farmers in building stronger rural economy? Answer the following questions in this context.\n")
C2 = ("Department of Livestock has three different Divisions viz: a) Livestock Production Division; b) Research and Extension Division and; c) Animal Health Division. "
      "All these three Divisions work in close collaboration. There are several agencies under each Division such as Farms, Programs and Centres with specific mandates of "
      "their own. All these agencies work towards achieving overall goal of the Department of Livestock. Additionally, Department of Livestock also works in close collaboration "
      "with other agencies such as National Biodiversity Centre (animal gene bank and biodiversity) and Bhutan Livestock Development Corporation Ltd (livestock product "
      "diversification and value addition). Answer the following questions:\n")
LA = [
    (C1 + "a) Describe running a piggery farm with 200 fatteners, one cycle: rearing, slaughtering and selling pork. Assume housing is available on full subsidy from government. (15 marks)\n"
     "b) Where would be your potential market for pork in Bhutan? (5 marks)",
     [("a) Preparation and stock: clean and disinfect pens, footbath, water and feeders; buy healthy weaned piglets (about 8 weeks, 15-20 kg) from a known source; quarantine, deworm, vaccinate as per veterinary schedule (e.g. classical swine fever)", 4),
      ("a) Feeding and management: grower then finisher ration (about 1.5-3 kg/ day rising with weight), clean water, floor space (about 1 sq m per finisher), group by size, records of feed, weight, health; reach about 90-100 kg in about 4-5 months; FCR about 3-3.5", 4),
      ("a) Biosecurity and health: visitor control, no swill without cooking, disease watch (ASF, CSF), proper manure management (biogas/ compost)", 3),
      ("a) Slaughter and sale: drug withdrawal periods, licensed hygienic slaughter facility, meat inspection, chilling, cuts and packing, cold chain; simple costing (piglets, feed, labour, vet, transport) vs revenue; illustrative profit", 4),
      ("b) Urban consumers in Thimphu, Phuentsholing, Paro, Gelephu etc. via meat shops; hotels and restaurants; institutions; festivals and seasonal demand (e.g. Losar); local villages; processed products (sausages, bacon) - substitutes imported pork", 5)],
     """a) Illustrative plan (adjust figures to current local prices). Preparation: clean and disinfect the subsidised pens, set up footbaths, water nipples or troughs and feeders; allow about 1 sq m per finishing pig. Stock: buy 200 healthy weaned piglets (about 8 weeks, 15-20 kg) from a government or certified breeding farm, keep them separate for 2-3 weeks, deworm them and vaccinate as advised by the veterinary office (e.g. against classical swine fever). Feeding: grower ration (about 16-18% CP) then finisher ration (about 14-16% CP), rising from about 1.5 to 3 kg per pig per day, plus clean water at all times; group pigs by size, keep pens dry and record feed, weights, treatments and deaths. Pigs reach about 90-100 kg in 4-5 months with an FCR of about 3-3.5 (roughly 250-280 kg feed per pig). Biosecurity: fence the farm, restrict visitors, use farm boots and clothes, never feed uncooked swill, report sick pigs (ASF, CSF), and manage manure through a biogas plant or composting. Slaughter and sale: observe drug withdrawal periods, send pigs to a licensed, hygienic slaughter facility where meat is inspected, chill the carcasses, cut and pack them and keep them in the cold chain to sell fresh or frozen. Costing example: piglets 200 × Nu 4 000 = Nu 0.8 million; feed about 54 t × Nu 35/kg ≈ Nu 1.9 million; labour, veterinary care, electricity and transport about Nu 0.4 million; total about Nu 3.1 million. Revenue: about 196 pigs × 70 kg carcass × Nu 280/kg ≈ Nu 3.8 million, giving a margin of about Nu 0.7 million for the cycle. Profit depends mostly on feed price, FCR, mortality and pork price.
b) Urban consumers in Thimphu, Phuentsholing, Paro, Gelephu and other towns through meat shops, supermarkets and home delivery; hotels, restaurants and the tourism sector; institutions and canteens; strong seasonal demand during Losar and other festivals and family occasions; nearby villages; and processed products such as sausages, ham and bacon sold through shops. Locally produced pork can replace imported pork, which supplies a large share of the market."""),
    (C1 + "a) Describe how your business (piggery and poultry) will help circular economy in Bhutan. (10 marks)\n"
     "b) If you have to export your products (pork and chicken), where would be your market? Describe the export process and revenue generation. (10 marks)",
     [("a) Circular economy: keep resources in use; manure to biogas (cooking fuel) and compost/ slurry for crops and fodder; crop by-products, brewery/ food waste (properly cooked and safe), maize and local feed as feed", 4),
      ("a) Integrated farming (pig/ poultry - fish - vegetables), reduced imports and fertiliser, local jobs and money circulating in rural areas, value addition of by-products (feathers, blood, bones), safe disposal", 4), ("a) Links to Bhutan context: rural livelihoods, food self-sufficiency, lower emissions", 2),
      ("b) Markets: neighbouring Indian states (West Bengal, Assam, north-east), Bangladesh, niche markets for organic/ 'Brand Bhutan' products", 3),
      ("b) Export process: business licence, food business registration and export permit; meet food safety and animal health standards (licensed slaughter, HACCP, residue and disease testing); health and sanitary certificate from the competent authority; certificate of origin, customs documents; importing country's import permit; cold chain transport", 4),
      ("b) Revenue: sales in foreign currency (INR/ other), volume x price - costs (production, processing, packaging, transport, fees); illustrative calculation; benefits to economy", 3)],
     """a) A circular economy keeps resources in use and turns waste into inputs. (1) Pig and poultry manure feeds a biogas plant that gives cooking gas (methane) and replaces LPG and fuelwood; the slurry and composted litter are applied to vegetable, maize and fodder fields, cutting the need for imported chemical fertiliser. (2) Locally grown maize, crop by-products and safe food by-products (properly heat-treated kitchen or brewery waste) can be used as feed, reducing imported feed. (3) Integrated farming links pigs or poultry with fish ponds, vegetables and fodder so that the waste of one becomes the input of another. (4) By-products such as blood, bones and feathers can be processed into meal or fertiliser, and dead birds and wastes are disposed of safely. (5) Local production of pork and chicken replaces imports, keeps money circulating in the rural economy, creates jobs, and supports food self-sufficiency and lower emissions from transport and waste.
b) Markets: neighbouring Indian states such as West Bengal, Assam and the north-east, and possibly Bangladesh, with niche markets for organic or 'Brand Bhutan' products. Export process: register and license the business and obtain an export permit; process meat in a licensed slaughterhouse and processing plant meeting food safety standards (HACCP, hygiene, residue and disease testing); obtain the health/ sanitary certificate from Bhutan's food and animal health authority, a certificate of origin and customs documents; meet the importing country's requirements (import permit, labelling, disease-free status); and transport products in a cold chain. Revenue: income = quantity sold × export price, earned in foreign currency, minus production, processing, packaging, certification, transport and duty costs. For example (illustrative), exporting 10 t of frozen chicken a month at Nu 250/kg gives Nu 2.5 million gross a month; after costs of about Nu 2.1 million the net is about Nu 0.4 million. Exports bring foreign exchange, jobs and growth, but only once domestic demand is met and costs are competitive."""),
    (C2 + "a) Describe the role of National Biodiversity Centre in the context of animal science. (10 marks)\n"
     "b) Describe the role of Bhutan Livestock Development Corporation Ltd in terms of livestock products. (10 marks)",
     [("a) Conservation of animal genetic resources: inventory and characterisation of native breeds (e.g. Nublang cattle, yak, native pigs, chickens, horses), documentation and databases", 3),
      ("a) Ex-situ conservation: animal gene bank - cryopreservation of semen, embryos and tissues; in-situ conservation support with farmers and livestock farms", 4), ("a) Policy and other roles: access and benefit sharing, CBD reporting, research, awareness and coordination with the Department of Livestock", 3),
      ("b) Product diversification and value addition: processing milk, meat and eggs into new products (cheese, butter, sausages, etc.), packaging and branding", 4),
      ("b) Market links: buying from farmers/ buy-back, marketing and distribution, reducing imports, price stability; supporting farmers and commercial production; quality and food safety", 4), ("b) Business role: operates on commercial lines to complement the Department's development work", 2)],
     """a) The National Biodiversity Centre (NBC) conserves Bhutan's animal genetic resources together with the Department of Livestock. It surveys, documents and characterises native livestock breeds - such as Nublang cattle, yak, native pigs, native chickens and indigenous horses - and keeps information on them. It runs the animal gene bank for ex-situ conservation, storing semen, embryos and tissues of native breeds in liquid nitrogen (cryopreservation) so that breeds can be restored if they are lost, and it supports in-situ conservation by farmers and livestock farms. It also handles access to genetic resources and benefit sharing, reports under the Convention on Biological Diversity, supports research and raises awareness of the value of native breeds, which are adapted to local conditions and diseases.
b) As the case says, Bhutan Livestock Development Corporation Ltd works on livestock product diversification and value addition. In general terms its role is to turn raw milk, meat and eggs into a wider range of products (for example cheese, butter, yoghurt, sausages and other processed meats), with proper packaging, branding and food safety standards; to buy products from farmers and link them to markets, giving farmers an assured outlet and more stable prices; to distribute and market products across the country and reduce imports; and to run on commercial lines to complement the Department of Livestock's development work. (An expert should check the corporation's current functions.)"""),
]
for i, (s, kp, mod) in enumerate(LA):
    Q.append(dict(key=f"L{i + 1}", real=True, type="long_answer", marks=20, topic=T, stem=s, key_points=kp, model=mod,
                  issues=(["Illustrative cost and price figures: an expert should check current Bhutan prices."] if i < 2 else
                          ["Roles of BLDCL written in general terms from the case text: an expert should check."])))
Q.append(dict(key="L4", real=False, new=True, type="long_answer", marks=20, topic=T,
              stem="Feed is the largest cost in livestock farming, so rations must be balanced and economical.\n"
                   "a) Explain the principles to consider when formulating a balanced ration for livestock. (10 marks)\n"
                   "b) Using the Pearson square method, formulate 100 kg of a concentrate mixture containing 18% crude protein from maize (9% CP) and soybean meal (44% CP). Show your working and check the answer. (10 marks)",
              key_points=[("a) Know the animal's requirements (species, age, weight, production level - milk, growth, eggs) from feeding standards; dry matter intake", 3),
                          ("a) Nutrient composition of available feeds; balance energy, protein, minerals, vitamins and fibre; roughage:concentrate ratio for ruminants", 3),
                          ("a) Palatability, digestibility, no toxic/ anti-nutritional factors; least cost and local availability; gradual changes; additives (salt, mineral mixture)", 4),
                          ("b) Square set-up: 18 in the centre; differences 44 - 18 = 26 parts maize, 18 - 9 = 9 parts soybean meal; total 35 parts", 4),
                          ("b) Maize = 26/35 × 100 = 74.3 kg; soybean meal = 9/35 × 100 = 25.7 kg", 4),
                          ("b) Check: 74.3 × 0.09 + 25.7 × 0.44 = 6.69 + 11.31 = 18.0 kg CP per 100 kg = 18%", 2)],
              model="""a) (1) Requirements: find the animal's nutrient needs from feeding standards (e.g. NRC/ ICAR) according to species, age, body weight and level of production (milk yield, growth rate, egg production, pregnancy), and its expected dry matter intake. (2) Feed composition: know the dry matter, energy, crude protein, fibre, calcium and phosphorus of the available feeds. (3) Balance: meet energy, protein, minerals, vitamins and fibre together; for ruminants keep a suitable roughage-to-concentrate ratio (enough fibre for rumen health) and provide salt and a mineral mixture. (4) Quality: feeds must be palatable, digestible, free of moulds, toxins and anti-nutritional factors, and the ration must not be too bulky for the animal to eat. (5) Economy: use the cheapest combination of locally available feeds that meets the requirements (least-cost formulation). (6) Change rations gradually and check results (milk yield, weight gain, body condition).
b) Pearson square: write the required CP (18%) in the centre, maize (9%) at the top left and soybean meal (44%) at the bottom left. Subtract diagonally, ignoring signs: 44 - 18 = 26 parts of maize; 18 - 9 = 9 parts of soybean meal; total = 35 parts.
Maize = 26/35 × 100 = 74.3 kg; soybean meal = 9/35 × 100 = 25.7 kg.
Check: maize 74.3 × 0.09 = 6.69 kg CP; soybean meal 25.7 × 0.44 = 11.31 kg CP; total 18.0 kg CP in 100 kg = 18% CP. (In practice about 1-2% of the mixture would be minerals and salt, and the proportions are adjusted for that.)""",
              issues=[]))
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (answer any 5 of 6)", "type": "short_answer", "count": 6, "marks_each": 6, "answer_any": 5},
    {"title": "Section B: Long answer questions (answer any 2 of 4)", "type": "long_answer", "count": 4, "marks_each": 20, "answer_any": 2},
]
