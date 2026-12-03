"""ME Technical Paper III (Subject Specialisation Paper), Animal Science, BCSE 2013 - real paper (RCSC PDF; exam held 14 Oct 2013).
Re-laid to the 2025 Animal Science layout (the latest): 30 MCQs, Part II any 5 of 6 short answers x 6, Section B any 2 of 4
long answers x 20. The 2013 paper had four short answers x 5 and two 50-mark cases (Case 1: five questions x 10; Case 2: 15 + 15
+ 10 + 10).
Repeats (same question already live for Animal Science, recorded as 2013 appearances, NOT loaded and not padded):
MCQ 9 (gas produced in biogas = methane; live 2022 'Name the gas exploited by Biogas project'), 18 (horse breed imported to
replace Haflinger = Spiti; live 2022 item 'In Bhutan, horse breeding with Haflinger breed was discontinued...'), 20 (gid in yaks
= Taenia multiceps; live 'Gid in young yaks is caused by the intermediate stage of parasite'), 25 (milk fever = calcium
deficiency; live 'Milk fever in recently calved high yielding cow is caused by').
Kept although similar to a live item: MCQ 3 (standard temperate pasture mixture; live items ask what tall fescue, cocksfoot and
Italian rye are examples of, and to name the mixture in a short answer), MCQ 15 (CNVR procedure as an MCQ; the live short answer
asks the full form and how it works), short answer 3 (chronic fasciolosis case; the live MCQ asks only the drug of choice).
Replaced by new MCQs of the same kind (marked new): 2 (seasonal breeder: yak and goat are both seasonal breeders in Bhutan's
conditions) -> N1; 4 (year of the first Livestock Act: the 2001 Act names a 1981 Act, the Attorney General's list a 1980 Act
(UNEP LEAP, https://leap.unep.org/en/countries/bt/national-legislation/livestock-act-kingdom-bhutan-1981) - two options
defensible) -> N2; 12 (current brown egg layer breed in Bhutan: could not be confirmed and out of date) -> N3; 14 (year of the
battery cage ban order: could not be confirmed) -> N4; 17 (animal that cannot breed: 'Yangku' could not be identified, so it may
also be a sterile hybrid) -> N5; 22 (two exotic dairy breeds promoted: Jersey with Brown Swiss and Jersey with Holstein are both
defensible over the years) -> N6; 24 (weaning age in Bhutan's pig breeding farms: could not be confirmed) -> N7; 26 (exotic pig
breeds in Bhutan's breeding farms: could not be confirmed, has changed) -> N8; 28 (product Bhutan is self-sufficient in 'at
present': out of date and could not be confirmed for 2013) -> N9. So Part I has 26 MCQs here.
Checked on the web: MCQ 5 - the first H5N1 outbreak in Bhutan was at Rinchending, Chhukha, in February 2010 (The Poultry Site,
'Bhutan Reports New Bird Flu Outbreak', https://www.thepoultrysite.com/news/2010/02/bhutan-reports-new-bird-flu-outbreak).
MCQ 13 - PPR in goats in 2010: Bhutan's statistics record PPR outbreaks from 2010 (BBS, https://www.bbs.bt/185541/), but no source
names the first outbreak or the Tshethar link - key 'PPR' kept as the only option that fits, FLAGGED for an expert.
MCQ 16 worked: 300 kg x 5 mg = 1500 mg = 1.5 g active; 25% powder -> 1.5 / 0.25 = 6 g.
Short answers (re-marked 5 -> 6, each mark x 1.2): 1 cross breeding vs. indigenous breeds (2.4, 1.2, 2.4); 2 dairy farm of 15 Jersey
cows in Gelephu (2.4, 1.2, 2.4); 3 chronic fasciolosis (1.2, 2.4, 1.2, 1.2); 4 disadvantages and requirements of AI (3 + 3). Two NEW
short answers (marked new) make six: 5 heat detection and timing of AI, 6 brooding of day-old chicks.
Long answers (the cases, re-grouped into four of 20): 1 = Case 1 questions i, ii (10 + 10, as printed); 2 = Case 1 questions iii,
iv, v (7 + 7 + 6); 3 = Case 2 questions i, ii (10 + 10, printed 15 + 15); 4 = Case 2 questions iii, iv (10 + 10, as printed).
FLAGGED for an expert: short answer 2 (pasture land per cow and the Bhutan vaccination schedule), short answer 3 (doses and
re-test interval), long answers 1-2 (cattle migration practice and policy given in general terms), long answers 3-4 (dairy
figures and programmes in general terms).
Figures: none.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1"
GROUP_TAG = "animalsci2013"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "animal-science"
ADDS_TO_PAPER = True  # 2025 is the latest Animal Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Animal Science"

MCQ = r"""[
{
"n": 1,
"stem": "Hormone responsible for the growth of mammary tissue, and stimulates milk production in postpartum mammals.",
"opts": [
"Estrogen",
"Progesterone",
"Oxytocin",
"Prolactin"
]
},
{
"n": 2,
"stem": "Which of the following species is a seasonal breeder?",
"opts": [
"Cow",
"Yak",
"Pig",
"Goat"
]
},
{
"n": 3,
"stem": "The standard pasture seed mixture for the temperate regions of Bhutan consists of:",
"opts": [
"Italian rye, Tall fescue and Ruzi",
"Italian rye, Tall fescue and Lucern",
"Italian rye, Tall fescue, Cocks foot and White clover",
"Italian rye, Cocks foot and Green leaf desmodium"
]
},
{
"n": 4,
"stem": "The first livestock Act of Kingdom of Bhutan was enacted in the year:",
"opts": [
"1980",
"1981",
"1982",
"1983"
]
},
{
"n": 5,
"stem": "The first outbreak of Avian Influenza (H5N1) in Bhutan occurred in the year:",
"opts": [
"2005",
"2006",
"2008",
"2010"
]
},
{
"n": 6,
"stem": "The 37th Session of APHCA was recently held in Thimphu. What is the full form of APHCA?",
"opts": [
"Asia Pacific Health Commission for Animal",
"Animal Production and Health Commission for Asia and the Pacific",
"Animal Production and Health Centre for Asia",
"Asia Pacific Humane Commission for Animal"
]
},
{
"n": 7,
"stem": "The popular winter fodder adopted by the dairy farmers in Bhutan is:",
"opts": [
"Barley",
"Wheat",
"Oat",
"Buckwheat"
]
},
{
"n": 8,
"stem": "An important development strategy adopted by the Department of Livestock for promotion of livestock enterprise in Bhutan is:",
"opts": [
"Foreign Direct Investment",
"Formation of farmers groups and co-operatives",
"Contract farming",
"Leasing of government land"
]
},
{
"n": 9,
"stem": "What is the gas produced in the biogas technology:",
"opts": [
"Ethane",
"Methane",
"Propane",
"Butane"
]
},
{
"n": 10,
"stem": "As per Livestock Statistics 2010, which of the following Dzongkhags do not have yaks:",
"opts": [
"Trongsa",
"Wangdue",
"Lhuentse",
"Dagana"
]
},
{
"n": 11,
"stem": "Which of the following is not a notifiable disease in Bhutan?",
"opts": [
"Anthrax",
"Foot & Mouth Disease",
"Canine Distemper",
"Rabies"
]
},
{
"n": 12,
"stem": "The current brown egg layer poultry breed in Bhutan is:",
"opts": [
"Rhode Island Red",
"Plymouth Rock",
"Hyline",
"New Brown Red"
]
},
{
"n": 13,
"stem": "A disease of goat introduced in Bhutan in 2010 through Tsethar practice is:",
"opts": [
"PPR (Peste des petits ruminants)",
"Blue tongue",
"Goat pox",
"Contagious Caprine Pleuropneumonia (CCPP)"
]
},
{
"n": 14,
"stem": "The Ministry of Agriculture and Forests issued executive order banning battery cage poultry rearing in Bhutan in which year?",
"opts": [
"2010",
"2011",
"2012",
"2013"
]
},
{
"n": 15,
"stem": "The procedure used for stray dog population management and rabies control project funded jointly by RGOB and HSI (Humane Society International) in Bhutan is:",
"opts": [
"Oral poisoning of dogs",
"Catch, Neuter, vaccinate and Release",
"Impounding of dogs",
"Shooting of dogs"
]
},
{
"n": 16,
"stem": "The body weight of a horse is 300 kg and the dose of Fenbendazole is 5 mg per Kg body weight. Fenbendazole is available as 25% w/w powder. How much Fenbedazole powder would you give to above horse?",
"opts": [
"1.5 gm",
"4.5 gm",
"6 gm",
"7.5 gm"
]
},
{
"n": 17,
"stem": "Which of the following animal cannot breed?",
"opts": [
"Yangku",
"Stallion",
"Jatsha",
"Nublang"
]
},
{
"n": 18,
"stem": "The horse breed imported to Bhutan to substitute Haflinger is:",
"opts": [
"Hequ",
"Thoroughbred",
"Spiti",
"Arabian"
]
},
{
"n": 19,
"stem": "If a cow is “anoestrus”, what does this mean?",
"opts": [
"She cycles every 21 days",
"She cycles only once a year",
"She cycles during specific season",
"She is not cycling at all"
]
},
{
"n": 20,
"stem": "Gid in yaks is caused by:",
"opts": [
"Fasciola hepatica",
"Hypoderma bovis",
"Taenia multiceps multiceps",
"Echinococcus granulosus"
]
},
{
"n": 21,
"stem": "The primary vaccination for FMD in calves is:",
"opts": [
"Between 4-5 months of age",
"Between 6-12 months of age",
"Between 1-3 months of age",
"Above one year of age"
]
},
{
"n": 22,
"stem": "Two exotic dairy cattle breeds promoted by the Department of Livestock in Bhutan are:",
"opts": [
"Holstein Freisian and Brown Swiss",
"Jersey and Holstein Freisian",
"Jersey and Brown Swiss",
"Jersey and Guernsey"
]
},
{
"n": 23,
"stem": "The main ingredient for energy in the cattle and poultry feed is:",
"opts": [
"Barley",
"Maize",
"Paddy",
"Buckwheat"
]
},
{
"n": 24,
"stem": "Weaning age of piglets in Pig Breeding farms is:",
"opts": [
"21-28 days",
"28-35 days",
"35-42 days",
"42-49 days"
]
},
{
"n": 25,
"stem": "Milk fever is caused due to deficiency of which salt in the blood stream:",
"opts": [
"Magnesium",
"Phosphorus",
"Manganese",
"Calcium"
]
},
{
"n": 26,
"stem": "The exotic pig breeds used in pig breeding farms in Bhutan are:",
"opts": [
"Large black, Saddle back, and Landrace",
"Large black, Saddle back and Hampshire",
"Large Black, Saddle back and Duroc",
"Large Black, Duroc and Landrace"
]
},
{
"n": 27,
"stem": "Average lactation length of a jersey cow is:",
"opts": [
"285 days",
"305 days",
"300 days",
"365 days"
]
},
{
"n": 28,
"stem": "Bhutan at present is just about self sufficient in which of the following livestock products:",
"opts": [
"Milk",
"Eggs",
"Butter",
"Cheese"
]
},
{
"n": 29,
"stem": "Which one of the following fish species is not reared in the National Centre for Aquaculture, Gelephug:",
"opts": [
"Common Carp",
"Grass Carp",
"Silver Carp",
"Brown trout"
]
},
{
"n": 30,
"stem": "The average time a bovine female in standing heat is:",
"opts": [
"2-6 hours",
"12-18 hours",
"2-3 days",
"21 days"
]
}
]"""
KEY = {
    1: ("d", "Prolactin (from the anterior pituitary) promotes growth of mammary secretory tissue and starts and maintains milk secretion after birth; oxytocin causes milk let-down."),
    3: ("c", "The standard temperate mixture is Italian ryegrass, tall fescue and cocksfoot (orchard grass) with white clover; Ruzi and Desmodium are subtropical."),
    5: ("d", "Bhutan's first H5N1 outbreak was in backyard chickens at Rinchending, Chhukha, in February 2010."),
    6: ("b", "APHCA is the FAO Animal Production and Health Commission for Asia and the Pacific."),
    7: ("c", "Oats are the main winter fodder grown by Bhutanese dairy farmers, fed green or conserved as hay/ silage."),
    8: ("b", "The Department of Livestock promotes livestock enterprises through farmers' groups and cooperatives (e.g. milk producers' groups) for production and marketing."),
    10: ("d", "Dagana is a southern, subtropical Dzongkhag with no yak herds; Trongsa, Wangdue and Lhuentse have alpine yak herding areas."),
    11: ("c", "Anthrax, FMD and rabies are notifiable diseases; canine distemper is not notifiable."),
    13: ("a", "PPR, a viral disease of goats and sheep, came with goats brought in from outside for release (tshethar); the other options were not the disease reported."),
    15: ("b", "The HSI-RGoB programme used Catch, Neuter, Vaccinate and Release (CNVR) of stray dogs."),
    16: ("c", "Dose = 300 kg x 5 mg = 1500 mg = 1.5 g fenbendazole; the powder is 25%, so 1.5 / 0.25 = 6 g of powder."),
    19: ("d", "Anoestrus means the cow is not cycling (no heat), e.g. from poor nutrition or after calving."),
    21: ("a", "Calves are first vaccinated against FMD at about 4 months, after maternal antibodies decline, with a booster about a month later and then every six months."),
    23: ("b", "Maize is the main energy source in cattle and poultry concentrate feed."),
    27: ("b", "Lactation is recorded on the standard 305-day basis, the expected lactation length of a dairy cow such as the Jersey."),
    29: ("d", "Gelephu is a warm-water centre for carps (common, grass, silver); brown trout is a cold-water fish."),
    30: ("b", "Standing heat in cattle lasts on average about 12-18 hours."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "Sheep of temperate breeds are 'short-day' breeders. This means they come into heat mainly when", ["Day length is decreasing in autumn", "Day length is increasing in spring", "Temperature is highest in summer", "Rainfall is heaviest"], "a",
            "Falling day length raises melatonin, which triggers reproductive activity in sheep (and goats) in autumn; horses are long-day breeders."),
    new_mcq(2, T, "The World Organisation for Animal Health (WOAH) was formerly known as", ["OIE (Office International des Epizooties)", "FAO", "WHO", "APHCA"], "a",
            "The OIE, founded in 1924, adopted the name World Organisation for Animal Health (WOAH) in 2022; it sets international animal health standards."),
    new_mcq(3, T, "Which of the following is a commercial brown-egg laying strain of poultry?", ["Hy-Line Brown", "White Leghorn", "Cobb 500", "Ross 308"], "a",
            "Hy-Line Brown is a brown-egg layer hybrid; White Leghorn lays white eggs and Cobb 500 and Ross 308 are broiler strains."),
    new_mcq(4, T, "An enriched (furnished) cage for laying hens differs from a conventional battery cage mainly because it provides", ["A nest box, perch and scratching area", "Less floor space per hen", "No feeder or drinker", "Continuous lighting"], "a",
            "Enriched cages give more space plus a nest, perches and a litter/ scratching area so hens can show natural behaviour."),
    new_mcq(5, T, "A heifer calf born as a twin with a bull calf, which is usually sterile, is called a", ["Freemartin", "Gilt", "Springer", "Heifer-in-calf"], "a",
            "In about 90% of mixed-sex cattle twins, shared placental blood vessels let male hormones and cells reach the female, whose reproductive tract fails to develop: a freemartin."),
    new_mcq(6, T, "Which exotic dairy breed is known for the highest butterfat percentage in its milk?", ["Jersey", "Holstein Friesian", "Brown Swiss", "Ayrshire"], "a",
            "Jersey milk has about 4.8-5% fat, the highest of these; Holstein Friesians give the most milk but with about 3.5-3.7% fat."),
    new_mcq(7, T, "Early weaning of piglets (at about 3-5 weeks instead of 8 weeks) mainly helps the farmer to", ["Get more litters per sow per year", "Raise piglet birth weight", "Reduce the need for creep feed", "Delay the sow's next heat"], "a",
            "After weaning the sow returns to heat in about 4-7 days, so early weaning shortens the farrowing interval and raises litters per sow per year."),
    new_mcq(8, T, "Which pig breed is white, with long body and large drooping ears, and known for good mothering ability?", ["Landrace", "Hampshire", "Duroc", "Large Black"], "a",
            "The Landrace is white with long body and lop ears; Hampshire is black with a white belt, Duroc red and Large Black black with lop ears."),
    new_mcq(9, T, "In the dairy sector, 'import substitution' means", ["Producing at home products that were previously imported", "Importing more milk powder", "Exporting all milk produced", "Replacing milk with other drinks"], "a",
            "Import substitution replaces imported goods (e.g. milk powder, butter, cheese) with domestic production, saving foreign exchange."),
]
SA = [
    ("""One of the policies of the Department of Livestock is to promote cross breeding in cattle. On the other hand, the government also has emphasis on conservation of indigenous breeds of animals in the country. In relation to the above statement, answer the following questions.
a) Do you support this cross breeding policy and why? (2.4 marks)
b) What would be the consequence of not having a breeding policy in the country? (1.2 marks)
c) In your opinion, what are the possible ways to conserve indigenous livestock breeds? (2.4 marks)""",
     [("a) A clear position with reasons: yes, crossbreeding with Jersey/ Brown Swiss raises milk yield quickly, earns income, substitutes imports and suits intensive farms; but it should be zoned and controlled so that it does not replace local breeds everywhere (local breeds are hardy, disease-resistant, fit for steep land and low inputs)", 2.4),
      ("b) Indiscriminate breeding: genetic dilution and loss of indigenous breeds, inbreeding, unplanned and unsuitable crosses, poor production, waste of resources/ no direction for AI and bull supply", 1.2),
      ("c) Any four, 0.6 each: in-situ conservation - breeding zones/ areas where crossbreeding is not done (e.g. Nublang, Mithun, yak, local pigs and poultry), nucleus/ conservation farms; incentives to farmers keeping local breeds; ex-situ - semen and embryo banks (cryopreservation), gene bank; characterisation, registration and recording; value addition/ niche products from local breeds; awareness and policy", 2.4)],
     """a) Yes, I support the policy, with conditions. Crossing local cattle with exotic dairy breeds such as Jersey and Brown Swiss raises milk yield several times within one generation, increases farm income and helps Bhutan substitute imported dairy products; crossbreds also suit commercial and peri-urban farms with good feed. However it should be done according to breeding zones and the farmer's feed resources, so that it does not wipe out local breeds that are hardy, disease-resistant and suited to steep land and low-input systems.
b) Without a breeding policy, breeding would be haphazard: random crosses and inbreeding, genetic dilution and loss of indigenous breeds, animals unsuited to their environment, low productivity, and no direction for AI services, bull supply and investment.
c) Ways to conserve indigenous breeds: (1) in-situ conservation - declare conservation zones or areas where only local breeds (Nublang, Thrabum, Mithun, yak, local pigs and chickens) are bred and keep nucleus herds on government farms; (2) ex-situ conservation - store semen and embryos in a gene bank (cryopreservation); (3) incentives and support for farmers who keep local breeds, and recognise their value through niche, organic or branded products; (4) characterise, register and record the breeds, and raise awareness of their value."""),
    ("""A farmer in Gelephu is interested in setting up a dairy farm of 15 Jersey cows. The farmer has no previous knowledge of dairy farming. He has adequate land, and the budget to set up the farm infrastructure, buy animals and basic dairy equipment. He approaches you for advice on the following issues.
a) Housing: What type of housing would you recommend to this farmer and why? (2.4 marks)
b) Feeding: How much land should he allocate to pasture development? (1.2 marks)
c) Health care: What vaccination and deworming schedule should the farmer follow for his dairy cows? (2.4 marks)""",
     [("a) Loose or tail-to-tail/ head-to-head stall barn suited to a hot, humid climate: raised, well-ventilated shed with high roof (open sides/ half walls), concrete sloping floor with drainage, feeding and water troughs, separate calf pens and sick pen, manure pit; reasons: heat stress, hygiene, mastitis prevention, easy feeding/ cleaning", 2.4),
      ("b) A reasoned estimate: about 40 kg green fodder per cow a day = 600 kg/day = about 220 t/year; improved grasses (Napier, Guinea, Congo signal) give about 100-150 t/ha/year, so about 1.5-2 ha (4-5 acres) of intensive fodder, i.e. about 5-8 acres with grazing and a dry-season margin (about 0.3-0.5 acre per cow)", 1.2),
      ("c) Vaccines: FMD every 6 months, HS and BQ yearly before the monsoon (and anthrax where endemic), brucellosis as per policy, following the Dzongkhag schedule; deworming: every 3-6 months/ before and after the monsoon, and for flukes (e.g. triclabendazole/ oxyclozanide) twice a year in wet areas; calves dewormed from 2-3 weeks and monthly to 6 months; based on faecal tests where possible", 2.4)],
     """a) Gelephu is hot and humid, so I would recommend a well-ventilated, tail-to-tail (or head-to-head) stall barn: a raised site, high roof with good overhang and open or half-walled sides for air movement, a concrete floor sloping to a drain, feeding troughs and constant clean water, separate calf pens, a sick/ isolation pen and a covered manure pit or biogas plant. It reduces heat stress, keeps animals and udders clean (less mastitis), makes feeding, milking and cleaning easy and allows manure to be collected.
b) A Jersey cow needs about 40 kg of green fodder a day: 15 cows x 40 kg = 600 kg a day, or about 220 tonnes a year. Improved subtropical grasses such as Napier/ hybrid Napier, Guinea and Congo signal with legumes yield about 100-150 tonnes per hectare a year, so about 1.5-2 ha (4-5 acres) of well-managed fodder is needed; with grazing paddocks and a dry-season margin I would allocate about 5-8 acres (roughly 0.3-0.5 acre per cow).
c) Vaccination (follow the Dzongkhag livestock sector's schedule): foot-and-mouth disease every 6 months; haemorrhagic septicaemia and black quarter once a year before the monsoon; anthrax yearly in endemic areas; brucellosis as per national policy for heifers. Deworming: adult cows every 3-6 months (before and after the monsoon) against roundworms, and against liver flukes twice a year in the wet south; calves from 2-3 weeks of age and then monthly up to 6 months; ideally guided by faecal examination. Keep records and quarantine new animals.""",
     ["Pasture area per cow and the vaccination schedule are general guidance: a livestock officer should check them against current Bhutan recommendations."]),
    ("""A case of chronic fasciolosis in a cow is presented to you. The cow is emaciated, weak and weighs about 200 kg. This has been confirmed by a laboratory through faecal examination, which showed 500 epg of Fasciola eggs. Answer the following questions.
a) What are the drugs available for treating this cow? (1.2 marks)
b) What is the drug of choice to treat this animal? (2.4 marks)
c) What is the dose of the drug of choice that you recommend for this cow? (1.2 marks)
d) When should the farmer submit the faecal sample to the laboratory after your treatment? (1.2 marks)""",
     [("a) Flukicides: triclabendazole, oxyclozanide, albendazole (adult flukes, higher dose), closantel, nitroxynil, clorsulon, rafoxanide", 1.2),
      ("b) Triclabendazole: kills immature and adult flukes, wide safety margin, single oral dose (also accept oxyclozanide for adult flukes with reasons); give supportive treatment for the weak cow", 2.4),
      ("c) Triclabendazole 12 mg/kg orally: 12 x 200 = 2400 mg (2.4 g) once", 1.2),
      ("d) About 2-3 weeks (14-21 days) after treatment, to check the faecal egg count reduction", 1.2)],
     """a) Drugs active against liver flukes: triclabendazole, oxyclozanide, albendazole (at the higher fluke dose, adult flukes only), closantel, nitroxynil, rafoxanide and clorsulon.
b) Triclabendazole is the drug of choice because it kills both immature and adult flukes (chronic cases often have flukes of mixed ages), is given as a single oral dose and has a wide safety margin, which matters for a weak, emaciated cow. Supportive care (good feed, minerals, vitamins) should be given as well.
c) Triclabendazole at 12 mg per kg body weight orally: 12 mg x 200 kg = 2400 mg (2.4 g) as a single dose.
d) The farmer should submit a faecal sample about 2-3 weeks (14-21 days) after treatment, so the egg count can be compared with the 500 epg before treatment to confirm that the treatment worked.""",
     ["Doses and the re-test interval should be checked against the drug label and Bhutan's veterinary guidelines."]),
    ("""Bhutan has advocated Artificial Insemination (AI) in cattle for a long time. There are many advantages of AI, such as disease control, farmers need not maintain a breeding bull, and good quality semen is accessible to interested farmers. Answer the following questions.
a) In relation to the above statement, what are the major disadvantages of AI? (3 marks)
b) List the basic requirements to initiate AI in an established RNR centre. (3 marks)""",
     [("a) Any five, 0.6 each: needs trained technician and equipment; accurate heat detection by farmers, timing problems; liquid nitrogen/ cold chain and semen supply in remote areas; lower conception rates if done badly, repeat breeding; disease spread if hygiene or semen screening is poor; rapid spread of genetic defects/ narrowing of genetic base; costs; not feasible for scattered/ free-grazing herds", 3),
      ("b) Any five, 0.6 each: trained AI technician; liquid nitrogen container and regular LN2 supply; frozen semen of desired breeds; AI gun, sheaths, gloves, thaw flask/ thermometer, lubricant, forceps, scissors; crush/ trevis for restraint; records and register (breeding cards); transport/ communication; farmers' awareness and heat detection training; veterinary back-up for pregnancy diagnosis and infertility", 3)],
     """a) Disadvantages of AI: (1) it needs a trained technician and special equipment; (2) farmers must detect heat accurately and call the technician in time, which is difficult in scattered villages; (3) frozen semen needs a regular supply of liquid nitrogen and a cold chain, hard to maintain in remote areas; (4) poor technique, timing or semen handling lowers conception rates and causes repeat breeding; (5) poor hygiene or unscreened semen can spread disease; (6) wide use of a few bulls can spread genetic defects and narrow the genetic base.
b) Basic requirements: (1) a trained AI technician; (2) a liquid nitrogen container with a regular supply of liquid nitrogen; (3) frozen semen of the desired breeds; (4) AI kit - insemination gun, sheaths, gloves, thawing flask and thermometer, scissors, forceps, lubricant; (5) a crush or trevis to restrain cows; (6) breeding records and registers; (7) transport and phone contact with farmers; (8) farmers trained in heat detection, with veterinary support for pregnancy diagnosis and infertility cases."""),
]
Q += [saq(i + 1, T, s, kp, m, marks=6, issues=(iss[0] if iss else ())) for i, (s, kp, m, *iss) in enumerate(SA)]
NEW_SAQ = [
    saq(5, T, """Good heat detection is the key to the success of artificial insemination in dairy cows.
a) List the main signs of heat (oestrus) in a cow. (2 marks)
b) Describe two ways a farmer can improve heat detection. (2 marks)
c) What is the 'AM-PM rule' for the timing of insemination, and why does timing matter? (2 marks)""",
        [("a) Standing to be mounted (the main sign); mounting others; restlessness, bellowing; clear stringy mucus from the vulva; swollen, red vulva; sniffing/ chin resting; reduced feed intake and milk; ruffled tail-head hair", 2),
         ("b) Any two, 1 each: observe cows at least 2-3 times a day for 20-30 minutes (early morning, late evening); keep breeding records and expect heat 18-24 days after the last; tail paint/ chalk or heat-mount detectors; teaser bull; good lighting, non-slip floor and good nutrition so heat is shown", 2),
         ("c) Cows first seen in standing heat in the morning are inseminated the same evening, those seen in the evening the next morning; semen must meet the egg at ovulation (about 10-14 hours after the end of heat), so too early or too late lowers conception", 2)],
        """a) Signs of heat: the cow stands still when mounted by other cows (the surest sign); she mounts other cows; she is restless, bellows and walks more; a clear, stringy mucus hangs from the vulva, which is swollen and red; she sniffs and rests her chin on other cows; feed intake and milk yield drop; tail-head hair is ruffled.
b) (1) Watch the cows carefully at least two or three times a day for 20-30 minutes, especially early morning and late evening, when most heat behaviour is seen. (2) Keep breeding records so the next heat (18-24 days later) is expected; use tail paint or chalk, heat-mount detectors or a teaser bull; provide good footing, light and nutrition so cows show heat clearly.
c) The AM-PM rule: a cow first seen in standing heat in the morning is inseminated in the afternoon/ evening of the same day; one first seen in the evening is inseminated the next morning. Ovulation takes place about 10-14 hours after the end of standing heat; sperm need several hours in the tract to become capable of fertilising and the egg lives only a short time, so insemination too early or too late lowers the conception rate.""", marks=6),
    saq(6, T, """Day-old chicks need careful brooding during their first weeks.
a) What is brooding, and what temperature is needed under the brooder in the first week? (2 marks)
b) How can a farmer judge from the chicks' behaviour whether the temperature is right? (2 marks)
c) List four management practices to prepare for the arrival of day-old chicks. (2 marks)""",
        [("a) Providing artificial heat (and care) to young chicks until they can regulate their body temperature; about 32-35 C at chick level in week 1, reduced by about 2-3 C a week to about 21-24 C", 2),
         ("b) Too cold: chicks crowd under the heat source and chirp loudly; too hot: they move away to the edges, pant and spread wings; draught: huddle on one side; right: evenly spread, active, eating and drinking, quiet", 2),
         ("c) Any four, 0.5 each: clean and disinfect house and equipment, rest period; fresh, dry litter 5-8 cm deep; brooder guard/ chick ring; switch on brooder 12-24 h before arrival; feeders and drinkers ready (chick starter, clean water with glucose/ vitamins); lighting; footbath and biosecurity; vaccination plan", 2)],
        """a) Brooding is the care of young chicks with artificial heat (brooders, lamps, heaters) until they can keep their own body temperature, usually the first 3-4 weeks. In the first week the temperature at chick level should be about 32-35 C, then lowered by about 2-3 C each week until about 21-24 C.
b) Watch the chicks: if they crowd under the heat source and chirp loudly, it is too cold; if they move away to the edges, pant with open beaks and hold their wings out, it is too hot; if they bunch on one side, there is a draught; if they are evenly spread, active, eating, drinking and quiet, the temperature is right.
c) (1) Clean and disinfect the house and equipment and rest it before arrival; (2) spread dry, clean litter (sawdust or rice husk) 5-8 cm deep and set up a chick guard ring; (3) switch on the brooder 12-24 hours before arrival to warm the house and litter; (4) put out feeders with chick starter and drinkers with clean, lukewarm water (glucose and vitamins); also provide continuous light the first days, a footbath and a vaccination plan.""", marks=6),
]
for q in NEW_SAQ:
    q["new"] = True; q["real"] = False
Q += NEW_SAQ
C1 = ("Cattle migration has been a traditional practice for livestock farmers in Bhutan since time immemorial. There are disadvantages as well "
      "as advantages in cattle migration. In relation to the above statement, answer the following questions.\n")
C2 = ("The poultry sector in Bhutan saw rapid progress over the years, partially fulfilling the eggs and meat requirement in the country. At the "
      "same time, as the demand for dairy products is increasing, the dairy sector in the country is not able to fulfil the dairy product requirement, "
      "resulting in imports of dairy products. As the trend in consumption of dairy products is increasing in the country, the future scope for the "
      "dairy industry stands bright. Answer the following questions.\n")
MIG = ["Cattle migration practice and policy are described in general terms: a livestock officer should check them."]
DAI = ["Dairy programmes and figures are given in general terms: a livestock officer should check them."]
LA = [
    (C1 + "a) Give your opinion as to why the farmers still practise cattle migration. (10 marks)\n"
     "b) What are the benefits of cattle migration? (10 marks)",
     [("a) Reasons (any five, 2 each): shortage of fodder and grazing near home in winter/ summer; cold and snow at high altitude in winter (to warm south) and heat, flies and disease in the south in summer; tradition and customary grazing rights (tsamdro) and social ties; crop fields occupied in the cropping season; large herds with no stall-feeding or fodder conservation; no alternative income/ low cost of migration; manure contracts with lowland farmers", 10),
      ("b) Benefits (any five, 2 each): year-round fresh grazing at little cost; better body condition and production; rest and regrowth of home pastures; manure for crops along the route and at camps (exchanged for grain/ cash); trade and barter (butter, cheese) and social links; avoids crop damage at home in the cropping season; uses distant pasture resources; maintains traditional culture and hardy local breeds", 10)],
     """a) Farmers still migrate their cattle because: (1) there is not enough grazing and fodder near the village in some seasons, and fodder conservation and stall-feeding are not common; (2) high-altitude villages are snowbound and cold in winter, so herds move down to warmer valleys, while in the south summer heat, flies, leeches and disease push herds up to cooler pastures; (3) traditional grazing rights (tsamdro) at the winter and summer pastures have been held for generations; (4) fields at home are under crops in summer, so animals must be away; (5) it costs little - natural pasture is free and the farmer's family has always done it; (6) lowland farmers welcome herds for their manure and often pay in grain or cash; (7) there are few alternative livelihoods for herders.
b) Benefits: (1) animals get fresh grazing all year at little or no cost; (2) better body condition, milk and calf production than if kept on poor home pastures; (3) home pastures rest and regrow; (4) dung is deposited on fields along the route, improving soil fertility, often bartered for food grain; (5) herders trade butter and cheese, and keep social and trade ties between highland and lowland communities; (6) crops at home are protected from the herd during the growing season; (7) remote rangelands are used productively, and hardy local breeds and the herding culture are maintained.""",
     MIG),
    (C1 + "a) What are the benefits to the Department of Livestock if the cattle migration practice is stopped? (7 marks)\n"
     "b) Given the authority to you, what strategies would you adopt to discourage this practice? (7 marks)\n"
     "c) What are the implications that you foresee for nomadic communities if you stopped cattle migration? (6 marks)",
     [("a) Benefits to the Department: easier disease control (less spread of FMD, HS, parasites across Dzongkhags, easier vaccination and movement control, border diseases); easier delivery of AI and breed improvement, extension, census and identification; better planning, stall-feeding and intensive dairy; less forest/ pasture degradation and conflict with forestry/ farmers", 7),
      ("b) Strategies: improved pasture and fodder (winter fodder, fodder trees, hay/ silage) near home; fewer but better animals - crossbreeding, culling unproductive stock; stall-feeding/ semi-intensive systems and housing support; milk collection and market access to make settled dairying pay; incentives, credit; tsamdro reform/ lease rules; awareness; phased approach and alternative livelihoods", 7),
      ("c) Implications: loss of livelihood and income for herders, loss of free grazing so higher feed costs, need to reduce herd size; social and cultural loss (traditions, highland-lowland ties, manure-for-grain exchange); hardship for families with no land or fodder; resistance/ conflict; possible over-grazing near home if not planned; need for compensation, alternatives and support", 6)],
     """a) Benefits to the Department of Livestock: (1) disease control becomes easier - migrating herds spread FMD, HS, parasites and other diseases between Dzongkhags and across borders, and are hard to vaccinate or trace; (2) breed improvement and AI, extension, identification and census are easier when animals stay in one place; (3) the Department can plan intensive and semi-intensive dairying, fodder development and milk collection; (4) less damage to forests, pastures and crops along the routes and fewer conflicts with other farmers and forestry; (5) services can be delivered more efficiently at lower cost.
b) Strategies: (1) develop improved pasture, winter fodder (oats), fodder trees and hay/ silage making near the villages so feed is available all year; (2) encourage fewer but more productive animals through crossbreeding and culling of unproductive stock; (3) support stall-feeding and semi-intensive systems with housing, water and credit; (4) organise milk collection, processing and markets so that settled dairying pays more than migration; (5) review grazing rights (tsamdro) and link them to sustainable use, with incentives for settled farming; (6) awareness, demonstrations and a gradual, consultative approach.
c) Implications for nomadic communities: (1) loss of a traditional livelihood and free grazing, with higher costs for fodder and housing, and the need to cut herd size; (2) loss of income from manure-for-grain exchange and trade along the routes; (3) social and cultural loss - customs, festivals and highland-lowland ties; (4) hardship for families with little land, and possible overgrazing near home if fodder is not developed; (5) resistance and conflict if done by force. These communities would need compensation, alternative livelihoods and support during the change.""",
     MIG),
    (C2 + "a) What strategies would you recommend to increase the availability of dairy products in the country? (10 marks)\n"
     "b) What challenges would you foresee in implementing the strategies? (10 marks)",
     [("a) Strategies: breed improvement (AI, crossbred Jersey/ Brown Swiss, sexed semen) ; feed and fodder (pasture, winter fodder, silage, affordable concentrate, TMR); animal health and services; organise farmers into dairy groups/ cooperatives; milk collection centres, chilling, processing plants, cold chain; credit and subsidies for commercial farms; value addition (cheese, butter, yoghurt, milk powder); youth/ private investment; research and extension", 10),
      ("b) Challenges: steep terrain, small scattered herds, poor roads and collection costs; fodder and feed shortage, high cost of imported feed; low AI coverage, conception rates; diseases; limited capital, labour shortage and rural-urban migration; competition from cheap imported dairy products; weak cold chain and processing, market access; religious/ cultural constraints on culling unproductive animals; climate and human-wildlife conflict", 10)],
     """a) Strategies: (1) breed improvement - expand AI with Jersey and Brown Swiss semen, sexed semen to produce more heifers, and supply of quality crossbred heifers; (2) feed and fodder - improved pasture, winter fodder (oats), fodder trees, silage and hay making, and affordable concentrate feed made in the country; (3) animal health - vaccination, deworming and veterinary services close to farmers; (4) organise farmers into dairy groups and cooperatives; (5) milk collection centres with chilling units, processing plants and a cold chain to reach markets; (6) credit, subsidies and land lease for commercial and youth-led dairy farms and private investment; (7) value addition - butter, cheese, yoghurt, UHT and powdered milk to reduce imports; (8) research, training and extension on modern dairy management.
b) Challenges: (1) steep terrain, small and scattered herds and poor roads make collection and services costly; (2) shortage and high cost of fodder and concentrate feed, much of it imported; (3) low AI coverage and conception rates, shortage of skilled staff; (4) disease outbreaks and the cost of health care; (5) labour shortage as youth migrate to towns, and limited capital; (6) competition from cheaper imported milk powder and dairy products; (7) weak cold chain, processing and marketing; (8) cultural reluctance to cull unproductive cattle, which then compete for feed; (9) climate change and wildlife predation.""",
     DAI),
    (C2 + "a) Describe the possible impact of your strategies on general livestock farmers in the country. (10 marks)\n"
     "b) How would you deal with excess production that may result from implementing your strategies? (10 marks)",
     [("a) Impact: higher milk yield and regular income, better nutrition, employment (including youth and women), import substitution; shift from subsistence to commercial farming; group/ cooperative strength; also possible negatives - higher input costs and debt, inequality between commercial and small farmers, environmental load (manure), loss of local breeds, price falls", 10),
      ("b) Dealing with surplus: processing into long-shelf-life products (cheese, butter, ghee, milk powder, UHT, yoghurt), storage/ cold chain, institutional markets (schools, armed forces, hospitals, monasteries), export (India, niche/ organic), price stabilisation/ buy-back by cooperatives or a dairy board, product diversification and branding, consumer promotion, planning production to demand", 10)],
     """a) Impact on livestock farmers: (1) higher milk yield per cow and a regular cash income from milk sales; (2) better household nutrition and food security; (3) employment for family members, youth and women in production, collection and processing; (4) a shift from subsistence to market-oriented farming, with stronger farmer groups and cooperatives and better access to services; (5) reduced imports, keeping money in the rural economy. Possible negative impacts: higher costs for feed and inputs and risk of debt; small farmers may gain less than commercial ones; more manure to manage; dilution of local breeds; and falling prices if supply outgrows demand - which must be planned for.
b) Dealing with excess production: (1) process surplus milk into products that keep - cheese (datshi), butter, ghee, milk powder, UHT milk, yoghurt and ice cream - in group and central plants with a cold chain; (2) create institutional markets such as school feeding, the armed forces, hospitals and monasteries; (3) export to India and niche markets (organic, branded Bhutanese cheese); (4) a buy-back or price-support arrangement through cooperatives or a dairy board to stabilise prices; (5) diversify and brand products and promote milk consumption; (6) plan production with market information so supply grows with demand.""",
     DAI),
]
for i, (s, kp, mod, iss) in enumerate(LA):
    Q.append(dict(key=f"L{i + 1}", real=True, type="long_answer", marks=20, topic=T, stem=s, key_points=kp, model=mod, issues=list(iss)))
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (answer any 5 of 6)", "type": "short_answer", "count": 6, "marks_each": 6, "answer_any": 5},
    {"title": "Section B: Long answer questions (answer any 2 of 4)", "type": "long_answer", "count": 4, "marks_each": 20, "answer_any": 2},
]
