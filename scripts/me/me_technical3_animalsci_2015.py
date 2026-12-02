"""ME Technical Paper III (Subject Specialisation Paper), Animal Science, BCSE 2015 - real paper (RCSC PDF; exam held 11 Oct 2015).
Re-laid to the 2025 Animal Science layout (the latest): 30 MCQs, Part II any 5 of 6 short answers x 6, Section B any 2 of 4
long answers x 20. The 2015 paper had four short answers x 5 and two 50-mark cases of five questions each.
Repeats (same question already live for Animal Science, recorded as 2015 appearances, NOT loaded and not padded):
MCQ 8 (gas in biogas from animal waste = methane; live 2022 'Name the gas exploited by Biogas project'), 12 (organism fermenting
milk to yoghurt; live 'Commonly used microorganism for fermenting milk into yogurt'), 19 (cow behaving like a bull = follicular
cyst; live 2019 item with the same options). So Part I has 27 MCQs here.
Kept although similar to a live item: MCQ 13 (pasture mix for Yusipang; the live item asks what tall fescue, cocksfoot and Italian
rye are examples of); MCQ 15 and short answer 1 both concern broiler ascites (as printed in the same paper).
Replaced by new MCQs of the same kind (marked new): 4 (DMI of a 450 kg Jersey giving 23 litres: answer depends on the formula and
fat %, NRC 2001 gives about 19.3 kg, rules of thumb 15-18 kg - no single defensible option) -> N1; 6 (not tested in a bull breeding
soundness evaluation: both 'libido' and 'mating ability' are outside the standard examination) -> N2; 9 (vaccine not in Bhutan's
national schedule: Bhutan schedule could not be confirmed and may have changed) -> N3; 11 (manure volume from 10 cows in 120 days:
the figures depend on the bedding/ storage assumptions, no source found) -> N4; 14 (storage life of butter at -20 C: 6-9 months
(USDA FoodKeeper) and about 12 months are both quoted) -> N5; 17 (Department of Livestock's major 11th FYP programme: could not be
confirmed) -> N6; 20 (feed into body mass: FCE, FCR and 'all of the above' all defensible) -> N7; 23 (drinkers for 2000 layers:
guidelines differ, 30-60 and 80-100 both defensible) -> N8; 24 (year the Livestock Rules and Regulations were endorsed: versions
exist for 2008 and 2017, amended 2022 (UNEP LEAP, https://leap.unep.org/en/countries/bt/national-legislation/livestock-rules-and-regulations-bhutan-2017),
so the item is out of date) -> N9; 28 (not a notifiable disease in Bhutan: the current list could not be confirmed) -> N10;
29 (honey bee not found in Bhutan: occurrence of Apis andreniformis in Bhutan could not be confirmed) -> N11; 30 (how often the
Essential Veterinary Drug Programme supplies Dzongkhags: Bhutan practice could not be confirmed) -> N12.
MCQ 5 (deep litter 4 m x 9 m = 36 m2 = about 390 sq ft; at about 1.5-2 sq ft per layer that is about 190-260 birds): only option c
fits. MCQ 21 worked: xylazine 2.2 x 60 = 132 mg = 1.32 ml of 10%; ketamine 4.4 x 60 = 264 mg = 2.64 ml; total 3.96 ml.
Fixes: MCQ 1 option 'An Endotherm' -> 'Endotherm'; MCQ 13 'Centre, plans' -> 'Centre plans'; MCQ 27 stem '?' removed;
short answer 3 'under trail' -> 'under trial'.
Short answers (re-marked 5 -> 6): 1 broiler ascites at Genekha (1.2, 1.2, 3.6); 2 dairy group at Dolepchen (1.2, 1.2, 2.4, 1.2);
3 National Cattle Identification System (1.2, 1.2, 2.4, 1.2); 4 suspected anthrax in Zhemgang (1.2, 2.4, 1.2, 1.2). Two NEW short
answers (marked new) make six: 5 lumpy skin disease, 6 hay making.
Long answers (the cases, re-grouped into four of 20): 1 = Case 1 questions i, ii (15 + 5, as printed); 2 = Case 1 questions iii, iv, v
(7 + 7 + 6); 3 = Case 2 questions i, ii (10 + 10); 4 = Case 2 questions iii, iv, v (7 + 7 + 6).
FLAGGED for an expert: short answer 3 (NCIS ear tags; TADinfo full form 'Transboundary Animal Disease Information system' - no
public source found; NCIS itself could not be confirmed on the web), short answer 4 (legal provisions: Livestock Act 2001, Livestock
Rules and Regulations 2017 and the Food Act - check sections), short answer 2 (pasture species for 1400 masl), long answer 2 (land
and feed figures are illustrative estimates), long answers 3-4 (Bhutan breeding history and technologies in use).
Figures: none.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1"
GROUP_TAG = "animalsci2015"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "animal-science"
ADDS_TO_PAPER = True  # 2025 is the latest Animal Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Animal Science"

MCQ = r"""[
{
"n": 1,
"stem": "An animal whose body temperature changes with the temperature of its surroundings is called:",
"opts": [
"An Endotherm",
"Vertebrate",
"Poikilotherm",
"Homeotherm"
]
},
{
"n": 2,
"stem": "A milky white substance produced by worker honey bees and fed to larvae which are being raised as potential queen bees is called:",
"opts": [
"Royal Jelly",
"Nectar",
"Jelly Bean",
"Honey"
]
},
{
"n": 3,
"stem": "The application of estrous synchronization in cattle enables improvement in genetic base of the herd. Which of the following two hormones are used in estrus synchronization?",
"opts": [
"GnRH + bGH",
"PGF2α & LH",
"GnRH & LH",
"PGF2α & GnRH"
]
},
{
"n": 4,
"stem": "What will be the daily dry matter intake (DMI) for an adult pure Jersey cow with live body weight of 450 kg in 3rd lactation producing 23 litres of milk:",
"opts": [
"15.75 kg",
"23.37 kg",
"19.53 kg",
"17.31 kg"
]
},
{
"n": 5,
"stem": "A potential poultry farmer has established a deep litter house measuring 4m by 9m for layer birds. Considering the optimal space requirement for birds, what would be the total layer stock you would advise in the above space?",
"opts": [
"430 - 500",
"350 - 420",
"180 - 250",
"270 - 340"
]
},
{
"n": 6,
"stem": "Which of the following fertility factor is not tested in a breeding soundness evaluation of a bull?",
"opts": [
"Scrotal circumference",
"Libido",
"Semen quality",
"Mating ability"
]
},
{
"n": 7,
"stem": "A farmer complains of fishes dying in his backyard freshwater pond. On closer observation, you find that the pH of the water is abnormally high causing the death of fishes. What would be your immediate and long term recommendations for the farmer?",
"opts": [
"Calcium carbonate and lime stones",
"Sodium bicarbonate and chemical fertilizer",
"Boric acid and borate chloride",
"Alum and decomposable organic fertilizer"
]
},
{
"n": 8,
"stem": "Which of the following is a biogas produced from animal waste?",
"opts": [
"Hexane",
"Methane",
"Octane",
"Butane"
]
},
{
"n": 9,
"stem": "Which of the following vaccine is not included in the national vaccination schedule for animals in Bhutan?",
"opts": [
"R2B vaccine",
"IBD vaccine",
"DHPPi/L vaccine",
"Anti-rabies vaccine"
]
},
{
"n": 10,
"stem": "Frankfurter, Salami, Bratwurst and Pepperoni are the types of:",
"opts": [
"Bacon",
"Cheese",
"Casings",
"Sausages"
]
},
{
"n": 11,
"stem": "What will be the manure volume produced by 10 cow milking unit in 120 days with average weight of 350 kg with free stall housing facility. The manure is kept for 120 days to form a compost.",
"opts": [
"1800 cu. ft.",
"4300 cu. ft.",
"9000 cu. ft.",
"12000 cu. ft."
]
},
{
"n": 12,
"stem": "Which of the following organism is used for fermenting milk to produce yoghurt as cultures?",
"opts": [
"Campylobacter jejuni",
"Pseudomonas aeruginosa",
"Mycobacterium chelonae",
"Streptococcus bulgaricus"
]
},
{
"n": 13,
"stem": "The National Dairy Development Centre, plans to establish pasture on 2 acres land at Yusipang (below NDDC office complex, altitude 2500 masl). What pasture species combination would you advise?",
"opts": [
"Cock's foot and Italian rye grass",
"Ruzi and red clover",
"White clover and paspalum",
"Tall fescue and molasses"
]
},
{
"n": 14,
"stem": "How long can you preserve butter at -20oC freezer for domestic consumption?",
"opts": [
"10 - 12 months",
"19 - 24 months",
"6 - 9 months",
"15 - 18 months"
]
},
{
"n": 15,
"stem": "A farmer from Damthang (altitude 2300 masl) complains of broiler mortality in his farm. Investigation findings show that the broiler stock has pulmonary hypertension secondary to high altitude-associated hypoxia: What is the condition called:",
"opts": [
"Angara disease",
"Ascites Syndrome",
"New World Screwworm",
"Raillietiniasis"
]
},
{
"n": 16,
"stem": "Data can be plotted in a frequency distribution to show the general shape of the distribution and represent the \"center\" of the distribution. These statistics are commonly referred to as measures of central tendency. Which of the following is not a measure of central tendency?",
"opts": [
"Median",
"Mean",
"Mode",
"Standard deviation"
]
},
{
"n": 17,
"stem": "Major program of the Department of Livestock for the 11th Five Year Plan (2013-2018) is:",
"opts": [
"Commodity and Highland Program",
"Accelerating Bhutan's Socio-economic Development (ABSD) Program",
"One Gewog Three Product (OGTP) Program",
"Gewog Centric Development Program"
]
},
{
"n": 18,
"stem": "Fermented, high-moisture stored fodder made from grass crops such as maize or sorghum using the entire green plant that can be fed to ruminants is called?",
"opts": [
"Roughage",
"Haylage",
"Silage",
"Ensilage"
]
},
{
"n": 19,
"stem": "A farmer reports that one of his high producing dairy cow shows increased sexual behavior. The cow mounts other cows excessively, act like a bull and have a significant decrease in milk production. What could be the appropriate underlying cause of this condition?",
"opts": [
"Pica",
"Anestrous",
"Silent heat",
"Follicular cystic disease"
]
},
{
"n": 20,
"stem": "The ability of livestock to turn feed mass into body mass is called?",
"opts": [
"Feed Conversion Efficiency (FCE)",
"Feed Conversion Rate (FCR)",
"Feed Conversion Ratio (FCR)",
"All of the above"
]
},
{
"n": 21,
"stem": "Xylazine: Ketamine can be used as an effective restraint anesthesia for translocation of wild animals at 1:2 combination. Xylazine is available as 10% xylazine hydrochloride and ketamine as 100mg/ml solution. With the dose rate of 2.2 mg/kg xylazine and 4.4 mg/kg ketamine, what volume of mixture is required for a bear weighing 60 kg?",
"opts": [
"3.96 ml",
"1.54 ml",
"6.69 ml",
"5.48 ml"
]
},
{
"n": 22,
"stem": "A method of crossing of a hybrid with one of its parents or an individual genetically similar to its parent, in order to achieve offspring with a genetic identity which is closer to that of the parent is called:",
"opts": [
"Inbreeding",
"Cross breeding",
"Backcrossing",
"Out crossing"
]
},
{
"n": 23,
"stem": "A poultry farmer seeks your advice on the number of drinkers to be placed in his 2000 layer house. He has already placed feeders at the rate of 1:20. How many drinkers would you advise?",
"opts": [
"30 - 60",
"80 - 100",
"120 - 140",
"160 - 180"
]
},
{
"n": 24,
"stem": "When did the Ministry of Agriculture and Forests endorse the Livestock Rules and Regulations?",
"opts": [
"Year 2001",
"Year 2005",
"Year 2008",
"Year 2011"
]
},
{
"n": 25,
"stem": "You are asked to estimate the point prevalence of abortion in dairy cattle supplied to different Dzongkhags over the last ten years through ABSD program. What type of study would you conduct?",
"opts": [
"Case control study",
"Cohort study",
"Longitudinal study",
"Cross sectional study"
]
},
{
"n": 26,
"stem": "Which of the following production system is against the animal welfare standards?",
"opts": [
"Swine Bio-farming",
"Free range poultry",
"Backyard dairy",
"Battery cage poultry"
]
},
{
"n": 27,
"stem": "An herbivore is an animal that?",
"opts": [
"Only eats meat",
"Only eats plants",
"Only eats protein",
"Eats plant matter and meat"
]
},
{
"n": 28,
"stem": "Which of the following is not a notifiable disease of Livestock in Bhutan?",
"opts": [
"Foot and Mouth disease",
"African Horse Sickness",
"Rinderpest",
"Classical Swine Fever"
]
},
{
"n": 29,
"stem": "Which of the following honey bee species is not found in Bhutan?",
"opts": [
"Apis mellifera",
"Apis cerena",
"Apis dorsata",
"Apis andreniformis"
]
},
{
"n": 30,
"stem": "The Essential Veterinary Drug Program takes the responsibilities of distributing the veterinary drugs and vaccines to the Dzongkhags. What is the frequency of distribution of drugs to Dzongkhags from Livestock Central Stores?",
"opts": [
"Once a year",
"Twice a year",
"Thrice a year",
"Four times a year"
]
}
]"""
KEY = {
    1: ("c", "A poikilotherm (ectotherm, 'cold-blooded') has a body temperature that varies with its surroundings; endotherms/ homeotherms keep it constant."),
    2: ("a", "Royal jelly is secreted by the hypopharyngeal glands of young worker bees and fed to queen larvae."),
    3: ("d", "Standard protocols (e.g. Ovsynch: GnRH - PGF2a - GnRH) use prostaglandin F2a and GnRH to synchronise oestrus and ovulation."),
    5: ("c", "36 m2 is about 390 sq ft; at about 1.5-2 sq ft (0.14-0.19 m2) per layer on deep litter the house holds roughly 190-260 birds."),
    7: ("d", "Alum (aluminium sulphate) quickly lowers a high pond pH; decomposing organic manure releases CO2 and organic acids, which keep pH down in the long term."),
    10: ("d", "Frankfurter, salami, bratwurst and pepperoni are all sausages."),
    13: ("a", "At 2500 masl temperate grasses are suitable: cocksfoot and Italian ryegrass (usually with white clover). Ruzi and paspalum are tropical/ subtropical, and molasses is not a pasture plant."),
    15: ("b", "High-altitude hypoxia causes pulmonary hypertension, right heart failure and fluid in the abdomen: ascites syndrome (water belly)."),
    16: ("d", "Mean, median and mode are measures of central tendency; standard deviation measures dispersion."),
    18: ("c", "Silage is green whole-crop fodder (maize, sorghum, grass) fermented anaerobically and stored moist; ensilage is the process, haylage is wilted, drier grass silage."),
    21: ("a", "Xylazine 2.2 x 60 = 132 mg = 1.32 ml of 10% (100 mg/ml); ketamine 4.4 x 60 = 264 mg = 2.64 ml; total 3.96 ml."),
    22: ("c", "Crossing a hybrid back to one of its parents (or a genotype like it) is backcrossing."),
    25: ("d", "Point prevalence (proportion affected at one point in time) is estimated by a cross-sectional study."),
    26: ("d", "Battery cages restrict movement and natural behaviour (dust-bathing, nesting) and are against animal welfare standards; they are banned in the EU."),
    27: ("b", "A herbivore eats only plants; an animal eating both plants and meat is an omnivore."),
}
FIX = {
    1: {"opts": ["Endotherm", "Vertebrate", "Poikilotherm", "Homeotherm"]},
    13: {"stem": "The National Dairy Development Centre plans to establish pasture on 2 acres of land at Yusipang (below the NDDC office complex, altitude 2500 masl). What pasture species combination would you advise?"},
    27: {"stem": "An herbivore is an animal that"},
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Using the rule that a lactating dairy cow eats dry matter equal to about 3% of her body weight, what is the daily dry matter intake of a 400 kg cow?", ["8 kg", "12 kg", "20 kg", "30 kg"], "b",
            "DMI = 3% x 400 kg = 12 kg of dry matter a day."),
    new_mcq(2, T, "In a bull breeding soundness evaluation, which measurement is closely related to the bull's sperm output and is easy to take in the field?", ["Scrotal circumference", "Heart girth", "Height at withers", "Body condition score"], "a",
            "Scrotal circumference reflects testis size and therefore daily sperm production; minimum values are set by age and breed."),
    new_mcq(3, T, "R2B (Mukteswar strain) vaccine is used in poultry against", ["Newcastle (Ranikhet) disease", "Infectious bursal disease", "Marek's disease", "Fowl pox"], "a",
            "R2B is a mesogenic Newcastle disease vaccine strain (Mukteswar), given to birds older than about 8 weeks as a booster."),
    new_mcq(4, T, "A dairy cow produces fresh manure (dung and urine together) amounting to roughly what share of her body weight each day?", ["About 1%", "About 3%", "About 8-10%", "About 25%"], "c",
            "Dairy cattle excrete roughly 8-10% of body weight a day as dung plus urine (e.g. about 35 kg for a 400 kg cow)."),
    new_mcq(5, T, "Butter with a sharp, cheesy, soapy off-flavour caused by lipase enzymes releasing free butyric acid has developed", ["Hydrolytic (lipolytic) rancidity", "Oxidative rancidity", "Proteolysis", "Caramelisation"], "a",
            "Lipase hydrolyses milk fat into free fatty acids such as butyric acid: hydrolytic rancidity. Oxidative rancidity gives tallowy, metallic flavours from oxygen attack on unsaturated fats."),
    new_mcq(6, T, "In a livestock value chain approach, 'value addition' means", ["Increasing the worth of a product by processing, grading, packaging or marketing it", "Raising the number of animals kept", "Lowering the price paid to farmers", "Exporting live animals only"], "a",
            "Value addition turns raw products (milk, meat, eggs) into products worth more, e.g. cheese, butter, packed and graded eggs, through processing, packaging and marketing."),
    new_mcq(7, T, "A lower feed conversion ratio (FCR) in a broiler flock means that the birds", ["Need less feed for each kg of live weight gained", "Eat less feed but grow more slowly", "Need more feed for each kg of live weight gained", "Have a higher mortality"], "a",
            "FCR = feed eaten / weight gained, so a lower FCR means better feed efficiency."),
    new_mcq(8, T, "Nipple drinkers are preferred to open water troughs in poultry houses mainly because they", ["Keep water clean and the litter dry", "Allow birds to bathe", "Use more water", "Need no water pressure"], "a",
            "Closed nipple drinkers reduce contamination and spillage, so water stays clean and litter dry, lowering disease and ammonia."),
    new_mcq(9, T, "The Livestock Act of Bhutan, under which the livestock rules and regulations are made, was enacted in", ["2001", "1995", "2008", "2017"], "a",
            "The Livestock Act of Bhutan 2001 is the parent law; the Livestock Rules and Regulations (2008, replaced in 2017) were issued under it."),
    new_mcq(10, T, "Rinderpest was declared eradicated worldwide by the OIE (now WOAH) and FAO in", ["2011", "1980", "1995", "2020"], "a",
            "Rinderpest was declared globally eradicated in 2011, the second disease after smallpox and the first animal disease to be eradicated."),
    new_mcq(11, T, "The giant Himalayan honey bee, which builds large single combs on high cliffs, is", ["Apis laboriosa", "Apis florea", "Apis mellifera", "Apis cerana"], "a",
            "Apis laboriosa (Himalayan cliff bee) nests on cliffs at high altitude; A. florea is the dwarf bee, A. cerana the Asian hive bee and A. mellifera the European bee."),
    new_mcq(12, T, "Most veterinary vaccines in a cold chain must be stored and transported at", ["2-8 °C", "20-25 °C", "Room temperature", "Above 30 °C"], "a",
            "Most vaccines are kept at +2 to +8 °C (refrigerator); some live freeze-dried vaccines may be stored frozen, but none at room temperature."),
]
NCIS = ["NCIS and TADinfo details could not be confirmed on the web: an expert should check the tag type and the full form of TADinfo."]
LAW = ["Legal provisions given in general terms (Livestock Act of Bhutan 2001, Livestock Rules and Regulations 2017, Food Act of Bhutan 2005): an expert should confirm the sections."]
PAST = ["Pasture species for 1400 masl and the product choice should be checked by a livestock officer."]
Q += [
    saq(1, T, """A poultry farmer at Genekha reports high mortality in his broiler farm during winter. On investigation, you find that the intensive broiler farm has inadequate ventilation. Most of the dead and sick broilers show a distended abdomen. Answer the following questions.
a) Diagnose the disease. (1.2 marks)
b) How will you confirm your field diagnosis? (1.2 marks)
c) What are the possible preventive and control measures for this disease? (3.6 marks)""",
        [("a) Ascites syndrome (pulmonary hypertension syndrome, 'water belly'), due to hypoxia from altitude and poor ventilation in cold weather", 1.2),
         ("b) Post-mortem: yellowish fluid/ clots in the abdomen, enlarged flabby heart with dilated/ thick right ventricle (RV:total ventricle ratio above about 0.25-0.28), congested lungs and liver; rule out infections by laboratory tests", 1.2),
         ("c) Any six, 0.6 each: ventilation that removes CO2, ammonia and moisture while keeping birds warm (avoid fuel heaters without exhaust); slow early growth (feed restriction, mash instead of pellets, lighting programme); proper brooding temperature; lower stocking density; avoid excess salt; vitamins C/ E and selenium; ascites-resistant/ slower-growing strains; good litter and hygiene; remove and dispose of affected birds", 3.6)],
        """a) Ascites syndrome (pulmonary hypertension syndrome, 'water belly'). At Genekha's altitude the air has less oxygen, and in winter the farmer closed the house for warmth, so poor ventilation added CO2, ammonia and dust. Fast-growing broilers then cannot get enough oxygen, the pressure in the lung vessels rises, the right side of the heart fails and fluid collects in the abdomen.
b) Confirm by post-mortem examination: straw-coloured fluid and fibrin clots in the abdominal cavity, an enlarged, flabby heart with a dilated and thickened right ventricle (right ventricle to total ventricle weight ratio above about 0.25-0.28), and congested, oedematous lungs and liver. Laboratory tests can rule out infectious causes.
c) Prevention and control: (1) improve ventilation to remove CO2, ammonia and moisture while keeping the birds warm, e.g. with controlled side curtains and heaters that vent fumes outside; (2) slow early growth by mild feed restriction, mash instead of pellets, lower-energy diets or a lighting programme; (3) correct brooding temperature to avoid chilling; (4) lower stocking density; (5) avoid excess salt in feed and water; (6) supplement vitamins C and E and selenium; (7) use ascites-resistant or slower-growing strains at high altitude; (8) keep litter dry and clean, and cull and dispose of affected birds properly.""",
        marks=6),
    saq(2, T, """Fifteen farmers of Dolepchen under Dorona Gewog, Dagana qualified for a BOIC (Business Opportunity and Information Centre) loan to start dairy farming. Dolepchen is a flat valley at 1400 masl, but there is no road connectivity: it takes the locals one day to reach the gewog office. Answer the following questions.
a) What pasture species development would you advise for the group? (1.2 marks)
b) Which dairy processing equipment will you prioritise for the group? (1.2 marks)
c) What dairy product should the farmers focus on, and why? (2.4 marks)
d) Briefly outline your breeding plan for the dairy animals. (1.2 marks)""",
        [("a) Species for 1400 m (warm temperate/ subtropical): grasses such as Setaria, Napier/ hybrid Napier, Congo signal (Ruzi), Italian ryegrass/ oats in winter, with legumes (Desmodium, stylo, white clover); fodder trees; group pasture plots", 1.2),
         ("b) Cream separator, butter churn, ghee/ boiling kettle, cheese (datshi) moulds and press, milk cans and strainers (all manual, no power or road)", 1.2),
         ("c) Butter (and ghee) and local cheese (datshi/ chhurpi): long shelf life without cold chain, light and compact to carry for a day, strong local demand and good price; fresh milk would spoil and cannot be marketed", 2.4),
         ("d) Upgrade local cows with Jersey (suited to the climate and terrain) by AI where an AI technician and nitrogen can reach, otherwise a supplied Jersey breeding bull shared by the group, rotated to avoid inbreeding; select heifers and keep records", 1.2)],
        """a) At about 1400 masl (warm temperate to subtropical) I would advise improved pasture of Setaria and Congo signal (Ruzi) or Napier/ hybrid Napier for cutting, mixed with legumes such as Desmodium and stylo (white clover in cooler places), plus winter fodder (oats or Italian ryegrass) and fodder trees on bunds, developed as group plots near the homesteads.
b) Simple manual equipment that needs no road or electricity: a cream separator, butter churn, ghee kettle, cheese (datshi) moulds and press, and good milk cans and strainers.
c) The group should focus on butter (and ghee) and local cheese (datshi or dried chhurpi). Without a road, fresh milk cannot reach a market before it spoils, whereas butter, ghee and cheese keep without refrigeration, are light and compact enough to carry for a day, have strong local demand and fetch good prices. Buttermilk and whey can be used at home or fed to animals.
d) Breeding plan: upgrade the local cattle by crossing with Jersey, which suits the climate and terrain. Use AI where a technician and liquid nitrogen can reach the village; otherwise place a government-supplied Jersey breeding bull with the group, exchange it every few years to avoid inbreeding, select good heifers for replacement and keep breeding records.""",
        marks=6, issues=PAST),
    saq(3, T, """The National Cattle Identification System (NCIS) developed by the National Dairy Development Centre, Yusipang is under trial in selected cattle farms. Although NCIS has no provision to record the health status of an animal, a provision to link with TADinfo is kept open. Answer the following questions.
a) What identification mark does NCIS use? (1.2 marks)
b) What is the full form of TADinfo? (1.2 marks)
c) Why is NCIS needed? List at least two advantages of NCIS. (2.4 marks)
d) What could be the possible hindrances to identifying all cattle in Bhutan? (1.2 marks)""",
        [("a) Numbered ear tags carrying a unique identification number for each animal", 1.2),
         ("b) Transboundary Animal Disease Information system", 1.2),
         ("c) Any two advantages, 1.2 each: traceability of animals and products (disease control, food safety); ownership proof and theft/ stray cattle control; breeding and production records (pedigree, AI, milk) for genetic improvement; planning, census and targeting of services; insurance and compensation claims", 2.4),
         ("d) Any one or more: remote and scattered herds, free grazing and migratory herds, tag loss/ removal, cost and staff, farmers' reluctance/ religious beliefs, poor connectivity for data entry", 1.2)],
        """a) NCIS identifies each animal with a numbered ear tag carrying a unique identification number, which is entered with the owner's details in the database.
b) TADinfo stands for Transboundary Animal Disease Information system, the disease-information database used by the veterinary services.
c) NCIS is needed because Bhutan had no reliable way to identify individual cattle. Advantages: (1) traceability - the origin and movement of animals and their products can be traced in disease outbreaks and for food safety; (2) proof of ownership, which helps against theft, abandoned and stray cattle, and with insurance or compensation; (3) breeding and production records (parentage, AI, calving, milk yield) for genetic improvement; (4) accurate numbers for planning and targeting services such as vaccination.
d) Hindrances: cattle are scattered across remote villages and some herds migrate or graze freely in forests; tags can be lost or removed; tagging and data entry need staff, money and internet connectivity; and some farmers may be reluctant to tag animals for cultural or religious reasons or fear of taxes.""",
        marks=6, issues=NCIS),
    saq(4, T, """A farmer in lower Zhemgang reported the death of one of his milking cows amidst an anthrax outbreak in the area. The visiting team from the RLDC suspects anthrax on physical examination, but the farmer denies it and insists that the animal died of strangulation while tethered. The farmer is reluctant to dispose of the carcass as advised and intends to consume the meat. Answer the following questions.
a) Will you allow the farmer to consume the meat? (1.2 marks)
b) Whom do you report to if the farmer is adamant, and why? (2.4 marks)
c) What legal provisions are available if this becomes a legal case? (1.2 marks)
d) What options are available to prevent this disease at the farmers' level? (1.2 marks)""",
        [("a) No: anthrax is a zoonosis; meat from an animal suspected of anthrax is unfit and dangerous (cutaneous/ intestinal anthrax); the carcass must not be opened but buried deep with lime or burned", 1.2),
         ("b) Report to the Dzongkhag Livestock Officer/ RLDC and BAFRA (food safety authority), and the local leaders (Gup) and Dzongkhag administration (and health staff): they have legal authority to enforce disposal and restrict movement, and can protect public health and trace people exposed", 2.4),
         ("c) Livestock Act of Bhutan 2001 and Livestock Rules and Regulations (notifiable disease control, carcass disposal, penalties), Food Act of Bhutan (sale/ consumption of unfit meat), and Penal Code/ public health provisions", 1.2),
         ("d) Annual anthrax vaccination of cattle in endemic areas, prompt reporting of sudden deaths, not opening or eating carcasses, safe disposal, avoiding grazing in known infected spots", 1.2)],
        """a) No. Anthrax is a serious zoonotic disease; eating meat from an infected animal can cause intestinal anthrax and handling it cutaneous anthrax. A carcass suspected of anthrax must not be opened (opening releases spores that survive in soil for decades); it should be buried deep with lime or burned under supervision.
b) I would report to the Dzongkhag Livestock Officer and the RLDC, to BAFRA (food safety), and to the Gup and Dzongkhag administration, with the health centre informed. They have the legal authority to enforce carcass disposal, quarantine and movement restrictions, to protect the farmer's family and neighbours, and to trace and treat anyone exposed.
c) The Livestock Act of Bhutan 2001 and the Livestock Rules and Regulations made under it (control of notifiable diseases, compulsory disposal of carcasses, penalties for not complying), the Food Act of Bhutan 2005 (consumption or sale of unfit meat), and general public health and penal provisions.
d) Vaccinate cattle against anthrax every year in endemic areas; report sudden deaths at once; never open, sell or eat animals that die suddenly; dispose of carcasses safely; and avoid grazing animals in known infected spots.""",
        marks=6, issues=LAW),
]
NEW_SAQ = [
    saq(5, T, """Lumpy skin disease (LSD) has spread to cattle in many parts of South Asia in recent years.
a) What causes LSD and how is it spread? (2 marks)
b) Describe its main clinical signs. (2 marks)
c) How is LSD prevented and controlled? (2 marks)""",
        [("a) Lumpy skin disease virus (a capripoxvirus, Poxviridae); spread mainly by biting insects (mosquitoes, flies, ticks), also by animal movement, contaminated equipment and possibly milk/ semen", 2),
         ("b) Fever, firm raised skin nodules (2-5 cm) over the body, swollen lymph nodes, nasal and eye discharge, swelling of legs/ brisket, drop in milk yield, abortion, poor hides, deaths in some", 2),
         ("c) Vaccination (homologous/ goat pox-based), movement control and quarantine, vector control, isolation and supportive treatment of sick animals, disinfection, reporting (notifiable), safe carcass disposal", 2)],
        """a) LSD is caused by lumpy skin disease virus, a capripoxvirus (family Poxviridae). It spreads mainly through biting insects - mosquitoes, stable flies and ticks - and also through movement of infected cattle, shared equipment and, less often, milk or semen.
b) High fever, then firm, raised nodules 2-5 cm across over the skin of the whole body, swollen lymph nodes, discharge from the eyes and nose, swelling of the legs and brisket, sharp fall in milk yield, loss of condition, abortion and infertility; hides are damaged and some animals die.
c) Vaccinate cattle (live attenuated LSD or goat pox vaccines); restrict animal movement and quarantine affected areas; control insect vectors around sheds; isolate sick animals and give supportive treatment (antibiotics for secondary infection, anti-inflammatories); disinfect equipment; report outbreaks to the veterinary authorities; and dispose of carcasses safely.""", marks=6),
    saq(6, T, """Hay making helps farmers feed their animals through winter.
a) What is hay, and at what stage should the fodder be cut for good hay? (2 marks)
b) Describe the steps in making good-quality hay. (2 marks)
c) What are the signs of good-quality hay? (2 marks)""",
        [("a) Hay is green fodder dried to about 15-20% moisture so it keeps without spoiling; cut grasses at boot to early flowering (early heading) and legumes at early bloom, when yield and quality are balanced", 2),
         ("b) Cut in dry, sunny weather; spread and turn to dry evenly; rake into windrows; dry to about 15-20% moisture (racks/ tripods in wet areas); bale or stack and store under cover off the ground; avoid leaf loss and rain", 2),
         ("c) Green colour, leafy with fine stems, pleasant fresh smell, soft, free of mould, dust and weeds, no heating; high palatability", 2)],
        """a) Hay is green fodder (grass or legumes) dried to about 15-20% moisture so that it can be stored without spoiling and fed when green fodder is scarce. Grasses should be cut at the boot to early flowering stage and legumes at early bloom: earlier cutting gives less yield, later cutting gives coarse, fibrous, less digestible hay.
b) Cut the crop in a spell of dry, sunny weather; spread it thinly and turn it once or twice so it dries evenly; rake into windrows; where weather is wet, dry it on racks or tripods; when it reaches about 15-20% moisture (stems crack when twisted), bale or stack it and store it under a roof, off the ground and away from rain. Handle legumes gently to avoid leaf loss.
c) Good hay is green, leafy with fine stems, soft, with a pleasant fresh smell; it is free of mould, dust, weeds and foreign material, does not heat in storage, and animals eat it readily.""", marks=6),
]
for q in NEW_SAQ:
    q["new"] = True; q["real"] = False
Q += NEW_SAQ
C1 = ("In 2012, imports of livestock products reached Nu. 1.7 billion. This prompted the Royal Government of Bhutan to invest to achieve greater "
      "self-sufficiency in livestock products. Accordingly, the Department of Livestock was allotted 887 acres of government land (gentle slope with "
      "rivers on either side) at Samrang to establish livestock mega farms. The Department planned to establish a 50-acre fish farm, a 100-cow dairy "
      "unit, a 500-head goat farm, a 10 000-bird broiler farm, a 5 000-bird layer farm, a 100-head buffalo farm and a product processing centre. "
      "Answer the following questions.\n")
C2 = ("Despite a livestock breed improvement programme over the last two decades, in-country availability of breeding stock of the desired quality "
      "is still a constraint. Import options are narrowing as neighbouring countries restrict the export of germplasm. In addition, importing "
      "livestock is not a good option because of the risk of introducing exotic diseases. However, new technologies that can enhance breed "
      "improvement are available. In light of these developments, answer the following questions.\n")
ILL = ["Land, fodder and feed quantities are illustrative estimates: an expert should check them."]
BRD = ["Bhutan breeding history and technologies in use are given in general terms: an expert should check them."]
LA = [
    (C1 + "a) Considering biosecurity, waste flow and disease transmission between farms, carefully lay out the location of the above farms with justifications. (15 marks)\n"
     "b) Where would you place the product processing centre and why? (5 marks)",
     [("a) Principles: separate species units with distances/ buffers and fencing; poultry (most disease-sensitive, e.g. avian influenza, Newcastle) on the highest, upwind, most isolated part, layers and broilers apart (different ages, all-in all-out); young/ breeding stock above adult stock; one-way traffic of people, feed and vehicles, entry gates with footbaths/ wheel dips, quarantine/ isolation pens near the entrance", 6),
      ("a) Placement: poultry upslope/ upwind; dairy and buffalo in the middle on gentler land near pasture (buffalo separated from cattle), goats on drier sloping land near browse; fish ponds at the lowest part near the rivers, receiving treated manure/ nutrients but protected from raw effluent; manure/ compost, biogas and carcass disposal downslope and downwind, away from rivers and water intakes, with drainage control", 6),
      ("a) Justification of waste flow and water: gravity flow of waste downhill to treatment, no contamination of rivers (buffer strip), clean water from upstream, roads separating clean and dirty routes", 3),
      ("b) Processing centre at the entrance/ near the main road, outside the production biosecurity zone but close to the units, on clean, well-drained, flood-free land with water and power, upwind of the manure and waste areas, so raw materials come in easily and products go out without trucks entering farms", 5)],
     """a) Layout principles: keep each species unit separate, with distance, fencing and buffer vegetation between them; put the most disease-sensitive and most valuable stock highest and upwind; use one-way, separate 'clean' and 'dirty' routes for people, feed, animals and waste; have one controlled entrance with a vehicle wheel dip, footbaths, change rooms and a quarantine/ isolation unit near the gate; and let waste flow by gravity downhill to treatment, away from the rivers.
Proposed layout on the gentle slope:
1. Poultry (broiler and layer) on the upper, upwind part, furthest from the other species and the public road, because poultry diseases (avian influenza, Newcastle disease) spread fast and by air; the layer and broiler farms several hundred metres apart, each run all-in all-out, since birds of different ages must not mix.
2. Dairy (100 cows) and buffalo (100 heads) on the middle slopes on the gentlest land, next to the pasture and fodder plots, with cattle and buffalo in separate units (shared diseases such as FMD, HS and brucellosis) and calf/ young stock pens upwind of adults.
3. Goats (500) on the drier, steeper part near shrubs for browse, separated from cattle and buffalo.
4. Fish ponds (50 acres) on the lowest flat land near the rivers, where water can be drawn from upstream and drained back after settling; ponds can use treated manure or biogas slurry as fertiliser, but raw effluent must not enter them or the rivers.
5. Manure storage, composting and biogas plant, and the carcass disposal pit/ incinerator, below the livestock units and downwind, away from water sources, with buffer strips along the rivers.
Justification: this arrangement limits disease spread between species, lets waste move downhill to treatment instead of across clean areas, protects the rivers and the fish from contamination, and gives each unit its own access for feed and animals.
b) I would place the product processing centre near the main entrance and the access road, outside the farms' biosecurity zone but close enough to the units: milk, meat, eggs and fish can be brought in quickly and products dispatched to market without trucks entering the farm area. It should be on clean, well-drained, flood-free land with good water and power supply, upwind of manure and compost areas, with its own waste-water treatment.""",
     ILL),
    (C1 + "a) How much land would you allot for pasture development? What pasture would you recommend? (7 marks)\n"
     "b) Justify whether setting up a feed plant at the site is economically viable. (7 marks)\n"
     "c) Discuss a marketing strategy for the livestock products coming out of Samrang. (6 marks)",
     [("a) Calculation: green fodder need about 40 kg/day per cow or buffalo and about 5 kg per goat: (100 + 100) x 40 + 500 x 5 = about 10.5 t/day = about 3 800 t/year; improved tropical grasses yield about 100-150 t/ha/year, so about 25-40 ha (60-100 acres) of cut-and-carry fodder, plus grazing and a margin for the dry season and conservation: about 100-150 acres", 4),
      ("a) Species for subtropical Samrang: hybrid Napier, Guinea, Congo signal (Ruzi), Setaria, Paspalum, with legumes (stylo, Desmodium), fodder trees (Leucaena, Ficus) for goats, maize/ sorghum for silage", 3),
      ("b) Demand estimate: broilers about 10 000 x 3.5-4 kg feed x 5-6 batches = about 200 t; layers 5 000 x about 0.115 kg x 365 = about 210 t; dairy/ buffalo concentrate and fish feed about 200-300 t: total roughly 600-700 t/year - too small alone for an economical mill; viable only if it also supplies farmers in the eastern region, uses local maize/ by-products, has steady raw material and quality control; otherwise buy feed or start with a small mixing unit", 7),
      ("c) Marketing: brand (e.g. Samrang/ Bhutanese), quality and food safety certification, targeting eastern towns, Thimphu/ Phuentsholing and institutions (schools, hospitals, armed forces, hotels), cold chain and transport, processing for shelf life, contracts with retailers/ FCB, import substitution and competitive prices, promotion and outlets", 6)],
     """a) Land for pasture: the large ruminants need about 40 kg of green fodder per head a day and goats about 5 kg: (100 cows + 100 buffalo) x 40 kg + 500 goats x 5 kg = about 10.5 tonnes a day, or about 3 800 tonnes a year. Well-managed improved tropical grasses yield about 100-150 tonnes of green fodder per hectare a year, so 25-40 ha (about 60-100 acres) of intensive cut-and-carry fodder is needed. Adding grazing paddocks, land for silage crops and a margin for the dry season, I would allot about 100-150 acres of the 887 acres to pasture and fodder.
Species for warm, subtropical Samrang: hybrid Napier and Guinea grass for cutting; Congo signal (Ruzi), Setaria and Paspalum for grazing; legumes such as stylo and Desmodium to raise protein; fodder trees (Leucaena, Ficus) for the goats; and maize or sorghum for silage for the dry season.
b) Feed plant: estimated annual concentrate need - broilers about 10 000 birds x 3.5-4 kg x 5-6 batches = about 200 tonnes; layers 5 000 x about 115 g x 365 days = about 210 tonnes; dairy, buffalo and goat concentrate and fish feed about 200-300 tonnes; total roughly 600-700 tonnes a year. This is small for a feed mill, which needs steady throughput to cover the cost of machinery, staff and power. A plant is economically viable only if (1) it also sells feed to farmers and other farms in the eastern region, (2) raw materials such as maize, rice bran and oil cakes can be sourced locally or cheaply, (3) there is skilled management and quality control. Otherwise it is cheaper to start with a small mixing unit for on-farm rations and buy commercial poultry feed, expanding to a full plant when regional demand is secured. The saving in transport from the border and the support it could give to maize growers in the east are arguments in its favour.
c) Marketing strategy: build a recognisable brand for Samrang products with quality and food safety certification; target eastern towns, Thimphu and Phuentsholing, and institutions such as schools, hospitals, the armed forces and hotels through supply contracts; invest in a cold chain and refrigerated transport; process products with a longer shelf life (pasteurised milk, cheese, butter, dressed and frozen chicken, smoked fish); price competitively against imports and promote 'buy Bhutanese'; use retailers, the Food Corporation of Bhutan, farm outlets and online ordering; and keep records of demand to plan production.""",
     ILL),
    (C2 + "a) List the major constraints faced by the breed improvement programme in the past. (10 marks)\n"
     "b) In view of the past constraints, what breed improvement strategy would you design for dairy cattle that can show quick results? (10 marks)",
     [("a) Constraints (any five, 2 each): limited quality semen/ bulls and germplasm in the country; low AI coverage and conception rate (terrain, scattered herds, poor heat detection, liquid nitrogen supply, few technicians); poor feeding and management so improved animals do not perform; lack of records/ progeny testing and animal identification; indiscriminate/ natural mating with local bulls and inbreeding; disease risk and limits on imports; farmers' preferences/ awareness; limited budget and skilled staff", 10),
      ("b) Strategy: clear breeding policy by zone (Jersey/ crosses at low-mid, Brown Swiss at higher altitude, Holstein crosses in peri-urban areas); intensify AI with oestrus synchronisation and fixed-time AI, sexed semen for heifers; nucleus herds at government farms; MOET/ embryo transfer to multiply elite females; community breeding bulls where AI is hard; identification and records; feeding/ health support; farmer groups and incentives; monitoring", 10)],
     """a) Major constraints of the past breed improvement programme:
1. Limited supply of quality germplasm in the country - few proven bulls and semen of known merit, and dependence on imports, which are now restricted.
2. Low coverage and success of AI - steep terrain, scattered small herds, poor heat detection by farmers, irregular supply of liquid nitrogen and semen, few AI technicians, and low conception rates.
3. Poor feeding, housing and health care, so that improved crossbreds could not express their potential and farmers lost confidence.
4. No reliable animal identification, performance recording or progeny testing, so selection was weak.
5. Uncontrolled natural mating with local bulls, free grazing and inbreeding diluting genetic gains.
6. Disease risks (and quarantine) limiting the import of live animals.
7. Limited budget, infrastructure and skilled staff, and low awareness among some farmers.
b) Strategy for quick results in dairy cattle:
1. A clear breeding policy by zone: Jersey and Jersey crosses in low and mid altitudes, Brown Swiss crosses at higher altitudes, Holstein Friesian crosses in peri-urban commercial farms.
2. Intensify AI: oestrus synchronisation with fixed-time AI in farmer groups to raise coverage and conception; sexed semen on heifers to produce more female calves and replacement stock quickly.
3. Nucleus herds at government breeding farms using embryo transfer (MOET) to multiply elite females and produce bulls of known merit for semen and natural service.
4. Community breeding bulls in areas AI cannot reach, rotated to avoid inbreeding; castration of inferior local bulls.
5. Ear-tag identification, recording of breeding and milk yield, and selection of the best animals.
6. Support with feed and fodder, health care and credit, and organise farmers in groups with incentives so improved animals perform and gains are sustained.""",
     BRD),
    (C2 + "a) Discuss the application of new technologies for cattle breed improvement that can be applied in Bhutan. (7 marks)\n"
     "b) Would you consider using these breed improvement technologies in swine? If yes, which technology and why? (7 marks)\n"
     "c) What strategy would you design for unproductive animals resulting from the breed improvement programme? (6 marks)",
     [("a) Technologies with application: AI with frozen semen; oestrus synchronisation and fixed-time AI; sexed semen (more heifers, fewer unwanted males); multiple ovulation and embryo transfer (MOET), embryo freezing and import of embryos instead of live animals (lower disease risk); ovum pick-up and in-vitro fertilisation (OPU-IVF); genomic selection/ DNA tests; cryopreservation of local breeds (Nublang, Mithun) as a gene bank; data/ ICT recording", 7),
      ("b) Yes: AI with fresh/ chilled (extended) semen from boars of good breeds (Large Black, Duroc, Large White, Hampshire) - easy, cheap, short generation interval, one boar serves many sows, avoids moving boars and disease; oestrus synchronisation and planned farrowing; frozen semen/ embryo less practical in pigs (lower conception), so limited use; genetic recording", 7),
      ("c) Strategy: reduce their numbers at source (sexed semen, culling/ selection, castration of unwanted males, planned replacement); find uses (draught, biogas/ manure, sale to other farmers, beef/ meat where acceptable, ox-rearing for meat for non-vegetarian markets); community/ government cattle shelters for old animals with cost-sharing; insurance and records; awareness and laws against abandoning cattle (stray cattle)", 6)],
     """a) New technologies for cattle breed improvement in Bhutan:
1. Artificial insemination with frozen semen of proven bulls, extended by oestrus synchronisation and fixed-time AI so that many cows are inseminated at once in remote villages.
2. Sexed semen, which gives about 90% female calves, producing replacement heifers faster and reducing unwanted male calves.
3. Multiple ovulation and embryo transfer (MOET): elite cows are superovulated, their embryos collected and transferred to local recipient cows, multiplying superior females quickly; frozen embryos can be imported instead of live animals, with far less disease risk.
4. Ovum pick-up and in-vitro fertilisation (OPU-IVF) to obtain many more embryos from elite or young females.
5. Genomic selection and DNA tests (parentage, genetic defects), with ear-tag identification and computerised recording.
6. Cryopreservation (semen and embryo banks) to conserve local breeds such as Nublang and Mithun.
b) Yes. Pigs have large litters and a short generation interval, so improvement spreads quickly. The most suitable technology is AI with fresh or chilled extended semen from good boars (e.g. Large Black, Duroc, Large White): it is cheap and simple, one boar can serve many sows, farmers need not keep or transport boars, and the spread of disease through boar movement is reduced. Oestrus synchronisation can plan breeding and farrowing. Frozen semen and embryo transfer work less well in pigs (lower conception, surgical transfer) and are limited to nucleus farms.
c) Strategy for unproductive animals: (1) reduce them at source with sexed semen, careful selection of breeding animals, castration of unwanted males and planned replacement; (2) find productive uses - draught, manure and biogas, sale to other farmers for rearing or meat where culturally acceptable; (3) set up community or government cattle shelters for old animals with cost-sharing; (4) livestock insurance and records of ownership through ear tags so that owners are accountable; (5) awareness and enforcement of rules against abandoning cattle, which otherwise become stray animals that damage crops and cause road accidents.""",
     BRD),
]
for i, (s, kp, mod, iss) in enumerate(LA):
    Q.append(dict(key=f"L{i + 1}", real=True, type="long_answer", marks=20, topic=T, stem=s, key_points=kp, model=mod, issues=list(iss)))
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (answer any 5 of 6)", "type": "short_answer", "count": 6, "marks_each": 6, "answer_any": 5},
    {"title": "Section B: Long answer questions (answer any 2 of 4)", "type": "long_answer", "count": 4, "marks_each": 20, "answer_any": 2},
]
