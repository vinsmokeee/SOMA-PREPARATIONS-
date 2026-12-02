"""ME Technical Paper III (Subject Specialisation Paper), Animal Science, BCSE 2016 - real paper (RCSC PDF; exam held 2 Oct 2016).
Re-laid to the 2025 Animal Science layout (the latest): 30 MCQs, Part II any 5 of 6 short answers x 6, Section B any 2 of 4
long answers x 20. The 2016 paper had four short answers x 5 and two 50-mark cases of five 10-mark questions each.
Repeats (same question already live for Animal Science, recorded as 2016 appearances, NOT loaded and not padded):
MCQ 1 (HTST pasteurisation: identical stem), 3 (crossing breeds with complementary traits: cross breeding), 9 (criteria
for semen evaluation: identical stem), 22 (exotic honeybee reared in Bhutan: Apis mellifera); short answer 4 c) (most
appropriate sample for rabies diagnosis = live MCQ) was dropped from its question. So Part I has 26 MCQs here.
Kept although similar to a live item: MCQ 19 (milk fever recognised from signs; the live item asks its cause), 20 (simple-stomach
animal; the live item asks a compound-stomach animal), 23 (Haflinger programme discontinued; the live item asks which pony breed
replaced it), 28 (tall fescue, cocksfoot, Italian rye are temperate grasses; the live item asks the species of the temperate mix),
30 (blackleg from its description; the live item asks whether black quarter is zoonotic); long answers 3-4 (10-cow dairy at Buduney)
overlap the live 2019 10-cow dairy business plan (housing, pasture, disposal of surplus stock) but are a different case (competing
with existing milk in Samtse): kept.
Replaced by new MCQs of the same kind (marked new): 5 (pig dressed weight from body measurements: the usual formula gives about
114 kg LIVE weight and about 82 kg dressed, so the intended key is unclear) -> N1; 11 (daily concentrate for a 350 kg Jersey giving
10 litres: thumb rules give about 5-6 kg, no option fits) -> N2; 14 (vaccine given on cost-sharing by the Department of Livestock in
2016: Bhutan policy could not be confirmed and may have changed) -> N3; 17 (meat turkey breed introduced in Bhutan in 2012: could not
be confirmed) -> N4; 18 (best moisture for pit silage: sources give 60-70 %, two options fit) -> N5; 21 (Fasinex 900 mg boluses for a
430 kg cow: at 12 mg/kg the dose is about 6 boluses, not an option) -> N6; 25 (dairy breed imported by the Department of Livestock in
2014: could not be confirmed) -> N7.
MCQ 13 (Community Animal Birth Control as the newer concept) confirmed: CABC was started in 2014 under the National Dog Population
Management and Rabies Control Programme (Bhutan Journal of Animal Science review, https://ojs.moal.gov.bt/index.php/bjas/article/view/241).
Fixes: MCQ 6 'Ilium' -> 'Ileum'; 15 'spleenomegaly' -> 'splenomegaly'; 20 and 24 'Bufallo' -> 'Buffalo'; 27 'equipments' -> 'equipment';
29 'In-setu' -> 'In-situ'.
Short answers (re-marked 5 -> 6): 1 pedigree (a 1.2, b 2.4, c 1.2, d 1.2); 2 layer farm in Thangbi (1.2, 1.2, 2.4, 1.2); 3 dairy in
Dobhan (1.2, 1.2, 1.2, 2.4); 4 rabies in Orong (part c dropped as a repeat; old d becomes c; 1.5, 1.5, 3). Two NEW short answers
(marked new) make six: 5 haemorrhagic septicaemia, 6 body condition scoring.
Long answers (the cases, re-grouped into four of 20): 1 = Case 1 questions i, ii (10 + 10); 2 = Case 1 questions iii, iv, v (7 + 7 + 6);
3 = Case 2 questions i, ii (10 + 10); 4 = Case 2 questions iii, iv, v (7 + 7 + 6).
Figures: short answer 1 pedigree cropped to public/papers/me/tech3-animalsci-2016-pedigree.png. The figure draws A as a circle
(female) while the stem calls A a purebred sire; the answers do not depend on A's sex (flagged). Short answer 2 c) earnings use
illustrative prices (flagged).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Animal Science): BCSE 2016, batch 1"
GROUP_TAG = "animalsci2016"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "animal-science"
ADDS_TO_PAPER = True  # 2025 is the latest Animal Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2016 Main Examination, Technical Paper III, Animal Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Animal Science"

MCQ = r"""[
{
"n": 1,
"stem": "What is the temperature and time for regular HTST pasteurization of milk?",
"opts": [
"138oC for 2 sec",
"72oC for 15 sec",
"115oC for 20 min",
"63oC for 30 min"
]
},
{
"n": 2,
"stem": "What is the term for inflammatory reaction of tongue tissue?",
"opts": [
"Tendinitis",
"Tonsillitis",
"Gingivitis",
"Glossitis"
]
},
{
"n": 3,
"stem": "The method of crossing two different breeds that have complimentary traits to produce a hybrid progeny is called",
"opts": [
"Inbreeding",
"Cross breeding",
"Cloning",
"Back-crossing"
]
},
{
"n": 4,
"stem": "A type of reproduction by which offspring arise from a single organism, inherit the genes of that parent and almost never changes the number of chromosomes is called",
"opts": [
"Spermatogenesis",
"Asexual reproduction",
"Oogenesis",
"Sexual reproduction"
]
},
{
"n": 5,
"stem": "What will be the approximate dressed weight of a pig that has body length of 1.02 meters and heart girth of 1.27 meters?",
"opts": [
"82",
"98",
"107",
"114"
]
},
{
"n": 6,
"stem": "Name the final segment of the digestive tract of a cow?",
"opts": [
"Ilium",
"Jejunum",
"Caecum",
"Rectum"
]
},
{
"n": 7,
"stem": "What is the single most important factor affecting quality of forage at harvest?",
"opts": [
"Abundance of fertilizer.",
"Availability of water at harvest.",
"The plants stage at maturity.",
"The dry matter content."
]
},
{
"n": 8,
"stem": "What is the term for immature female horse?",
"opts": [
"Foal",
"Gelding",
"Filly",
"Pony"
]
},
{
"n": 9,
"stem": "Which of the following criteria are used for evaluation of semen?",
"opts": [
"Motility",
"Volume",
"Concentration",
"All of the above"
]
},
{
"n": 10,
"stem": "What is the average light requirement per day for maximum year round egg production in layers?",
"opts": [
"11-13 hours",
"14-16 hours",
"17-19 hours",
"20-22 hours"
]
},
{
"n": 11,
"stem": "What will be the approximate daily concentrate requirement for a jersey cow (BW-350kg) yielding 10 litres of milk?",
"opts": [
"4 kg.",
"7kg.",
"10kg.",
"13kg."
]
},
{
"n": 12,
"stem": "Which of the following in yogurt gives its texture and characteristic tang?",
"opts": [
"Lactic acid",
"Butyric acid",
"Salicylic acid",
"Hydrochloric acid"
]
},
{
"n": 13,
"stem": "Which of the following is a newer concept of population management under the existing National Dog Population Management and Rabies Control Program?",
"opts": [
"Impounding",
"Mass rabies vaccination",
"Animal welfare",
"Community Animal Birth Control"
]
},
{
"n": 14,
"stem": "Which of the following vaccine is provided by the Department of Livestock to the clients on cost sharing basis?",
"opts": [
"Fowl pox vaccine",
"Infectious Bursal disease vaccine",
"Marek's disease vaccine",
"None of the above"
]
},
{
"n": 15,
"stem": "A cow is reluctant to move in a downward slope. The condition may be caused by a sharp object penetrating the diaphragm. What is the condition called?",
"opts": [
"Acute myocarditis",
"Traumatic Reticulo-pericarditis",
"Acute spleenomegaly",
"Spongiform Encephalopathy"
]
},
{
"n": 16,
"stem": "Which of the following is an endangered species of fish in Bhutan and therefore liable for conservation?",
"opts": [
"Siberian Sturgeon (Acipenser baerii)",
"Golden Mahseer (Tor putitora)",
"Rainbow trout (Oncorhynchus mykiss)",
"African sharp tooth (Clarias gariepinus)"
]
},
{
"n": 17,
"stem": "Which of the following meat type turkey breed was introduced in Bhutan in 2012?",
"opts": [
"White Holland",
"American Bronze",
"Black Spanish",
"Bourbon Red"
]
},
{
"n": 18,
"stem": "What is the best moisture content level for making pit silage?",
"opts": [
"60-65%",
"55-60%",
"50-55%",
"65-70%"
]
},
{
"n": 19,
"stem": "A farmer reports that one of his recently calved high yielding dairy cow is in lateral recumbency. On clinical examination, the temperature is subnormal and the head is tucked in flanks. What could be the appropriate underlying cause of this condition?",
"opts": [
"Enterotoxaemia",
"Retention of Placenta",
"Pyometra",
"Parturient paresis"
]
},
{
"n": 20,
"stem": "Which of the following is a simple stomach animal?",
"opts": [
"sheep",
"Yak",
"Horse",
"Bufallo"
]
},
{
"n": 21,
"stem": "A cow suffering with chronic diarrhoea is found to have 500epg of Fasciola. Using triclabendazole, which comes as Fasinex 900mg bolus, how many bolus will you give to the cow weighing 430 kg?",
"opts": [
"3 boli",
"5 boli",
"7 boli",
"9 boli"
]
},
{
"n": 22,
"stem": "Which of the following is an exotic honeybees commercially reared by Beekeepers Association of Bhutan?",
"opts": [
"Trigona iridipennis",
"Apis dorsata",
"Apis cerana",
"Apis mellifera"
]
},
{
"n": 23,
"stem": "Which of the following breeding program was discontinued due to its poor performance in the Bhutanese terrain?",
"opts": [
"Haflinger",
"Boeta",
"Spiti",
"Heku"
]
},
{
"n": 24,
"stem": "Barbari, Saanen, Beetal and Sirohi are breeds of which animal?",
"opts": [
"Bufallo",
"Sheep",
"Goat",
"Cattle"
]
},
{
"n": 25,
"stem": "What is the breed of dairy cattle imported by the Department of Livestock in 2014 to enhance milk production in the country?",
"opts": [
"Holstein Frisian",
"Sahiwal",
"Karan Fries",
"Red Sindhi"
]
},
{
"n": 26,
"stem": "Frizzle, pure black and naked neck are native breeds of _____.",
"opts": [
"Pig",
"Sheep",
"Poultry",
"Goat"
]
},
{
"n": 27,
"stem": "Which of the following is not a cause of Cannibalism in poultry?",
"opts": [
"Over crowding",
"Dietary deficiencies",
"Debeaking",
"Insufficient feeder and watering equipments"
]
},
{
"n": 28,
"stem": "Tall fescue, Cocks foot and Italian rye are examples of ________.",
"opts": [
"Alpine fodder grasses",
"Temperate fodder grasses",
"Sub-tropical fodder grasses",
"Tropical fodder grasses"
]
},
{
"n": 29,
"stem": "A dairy technology that entails collecting fertilized ova and transferring them to a synchronized recipient to complete the gestation period is called ________.",
"opts": [
"In-setu Fertilization",
"Embryo Transfer",
"Super Ovulation",
"Artificial Insemination"
]
},
{
"n": 30,
"stem": "An acute febrile highly fatal disease of cattle and sheep caused by Clostridium chauvoei and characterized by emphysematous swelling commonly affecting healthy animals is called ___________.",
"opts": [
"Pasteurellosis",
"Enterotoxaemia",
"Blackleg",
"Tetanus"
]
}
]"""

KEY = {
    2: ("d", "Inflammation of the tongue is glossitis (gingivitis = gums, tonsillitis = tonsils, tendinitis = tendons)."),
    4: ("b", "Offspring from a single parent, inheriting only its genes with no change in chromosome number, is asexual reproduction."),
    6: ("d", "The rectum is the last segment of the digestive tract before the anus."),
    7: ("c", "Stage of maturity at harvest is the main factor in forage quality: as plants mature, fibre and lignin rise and protein and digestibility fall."),
    8: ("c", "A filly is a young female horse (usually under 4 years); a foal is any young horse, a gelding a castrated male."),
    10: ("b", "Layers need about 14-16 hours of light a day (commonly 16 h) for maximum egg production."),
    12: ("a", "Lactic acid from lactic acid bacteria coagulates milk protein, giving yoghurt its texture and sour tang."),
    13: ("d", "Community Animal Birth Control (CABC), started in 2014, brought communities into dog sterilisation and vaccination under the national programme."),
    15: ("b", "A sharp object (wire, nail) penetrating from the reticulum through the diaphragm causes traumatic reticulo-pericarditis; the cow avoids walking downhill."),
    16: ("b", "The golden mahseer (Tor putitora) is an endangered native fish (IUCN) and protected in Bhutan; the others are exotic farmed fish."),
    19: ("d", "Recently calved high yielder, sternal/ lateral recumbency, subnormal temperature and head turned to the flank: parturient paresis (milk fever, hypocalcaemia)."),
    20: ("c", "The horse is a non-ruminant (simple-stomach) herbivore with hindgut fermentation; sheep, yak and buffalo are ruminants."),
    23: ("a", "Breeding with the Haflinger horse was discontinued in Bhutan (late 1990s) as it did not suit the terrain."),
    24: ("c", "Barbari, Saanen, Beetal and Sirohi are goat breeds."),
    26: ("c", "Frizzle, naked neck and pure black are native (indigenous) chicken types."),
    27: ("c", "Debeaking (beak trimming) is a measure to prevent cannibalism, not a cause."),
    28: ("b", "Tall fescue, cocksfoot and Italian ryegrass are temperate fodder grasses."),
    29: ("b", "Collecting embryos from a donor and placing them in a synchronised recipient is embryo transfer."),
    30: ("c", "Clostridium chauvoei causes blackleg (black quarter): fever, crepitant (gas-filled) swelling of heavy muscles, sudden death in young healthy cattle."),
}
FIX = {
    6: {"opts": ["Ileum", "Jejunum", "Caecum", "Rectum"]},
    15: {"opts": ["Acute myocarditis", "Traumatic reticulo-pericarditis", "Acute splenomegaly", "Spongiform encephalopathy"]},
    20: {"opts": ["Sheep", "Yak", "Horse", "Buffalo"]},
    24: {"opts": ["Buffalo", "Sheep", "Goat", "Cattle"]},
    27: {"opts": ["Overcrowding", "Dietary deficiencies", "Debeaking", "Insufficient feeder and watering equipment"]},
    29: {"opts": ["In-situ fertilization", "Embryo transfer", "Superovulation", "Artificial insemination"]},
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Schaeffer's formula for estimating the live weight of cattle uses which two body measurements?", ["Heart girth and body length", "Height at withers and hip width", "Body length and height at withers", "Heart girth and cannon bone length"], "a",
            "Schaeffer's formula: live weight (lb) = body length (in) x heart girth (in)² / 300."),
    new_mcq(2, T, "A common thumb rule for feeding a crossbred dairy cow is to give, in addition to the maintenance ration, about 1 kg of concentrate for every", ["1 litre of milk", "2.5 litres of milk", "5 litres of milk", "10 litres of milk"], "b",
            "The usual rule is about 1 kg concentrate per 2-2.5 litres of milk for cows (about 1 kg per 2 litres for buffaloes), on top of maintenance."),
    new_mcq(3, T, "Infectious bursal disease of chickens is also known as", ["Gumboro disease", "Ranikhet disease", "Marek's disease", "Fowl cholera"], "a",
            "Infectious bursal disease (IBD) is Gumboro disease; Ranikhet is Newcastle disease."),
    new_mcq(4, T, "Broad Breasted White and Beltsville Small White are breeds of", ["Turkey", "Duck", "Goose", "Quail"], "a",
            "Both are meat-type turkey breeds; the Broad Breasted White is the main commercial meat turkey."),
    new_mcq(5, T, "In well-made silage, the main acid that preserves the forage is", ["Lactic acid", "Butyric acid", "Acetic acid", "Propionic acid"], "a",
            "Lactic acid bacteria ferment sugars to lactic acid, lowering the pH to about 4 and preserving the silage; butyric acid indicates poor silage."),
    new_mcq(6, T, "A drug is to be given at 10 mg per kg body weight. How much drug is needed for a cow weighing 350 kg?", ["350 mg", "3 500 mg", "35 000 mg", "35 mg"], "b",
            "Dose = 10 mg/kg x 350 kg = 3 500 mg (3.5 g)."),
    new_mcq(7, T, "Karan Fries, a crossbred dairy cattle breed developed in India, was produced by crossing Tharparkar cattle with", ["Holstein Friesian", "Jersey", "Brown Swiss", "Sahiwal"], "a",
            "Karan Fries was developed at NDRI, Karnal from Tharparkar cows and Holstein Friesian bulls."),
]
PED = ["The figure draws A as a circle (female) while the stem calls A a purebred sire; the answers do not depend on A's sex."]
ILLUS = ["Part c) earnings use illustrative laying rate, egg price and feed cost: an expert should check current Bumthang figures."]
Q += [
    saq(1, T, """Examine the following pedigree diagram carefully. "A" in the diagram represents a purebred sire used by Mr. Jimba Norbu for breeding his household herd. Based on the breeding facts and the diagram, answer the following questions.
a) Which of the individual(s) in this pedigree is/are inbred? (1.2 marks)
b) Name two genetic disadvantages of progeny "E". (2.4 marks)
c) Name the term for breeding progeny "H" with its parent "B". (1.2 marks)
d) List one advantage of breeding progeny "H" with its parent "B". (1.2 marks)""",
        [("a) D and E: D's parents are full brother and sister; E's parents are cousins with A as a common ancestor (F, G, H are not inbred)", 1.2),
         ("b) Any two: inbreeding depression (lower fertility, growth, milk yield, survival/ vigour); more homozygosity so harmful recessive genes are expressed (genetic defects, abnormalities); loss of genetic variation; lower disease resistance", 2.4),
         ("c) Backcrossing (parent-offspring mating), a form of close inbreeding", 1.2),
         ("d) Any one: fixes/ concentrates desirable genes of the parent and increases uniformity (homozygosity, prepotency); exposes hidden recessive defects so carriers can be culled", 1.2)],
        """a) D and E are inbred. D's parents are full brother and sister (both offspring of the same pair). E's parents are related: E's dam is a granddaughter of A through one son and E's sire is a grandson of A through another son, so they are cousins sharing the common ancestor A. F, G and H are not inbred because B's mate is unrelated to her.
b) Genetic disadvantages of E: (1) inbreeding depression - reduced fertility, growth rate, milk yield, vigour and survival; (2) increased homozygosity, so harmful recessive genes are expressed, causing genetic defects and abnormalities (also lower disease resistance and loss of genetic variation).
c) Mating an offspring (H) back to its parent (B) is backcrossing (parent-offspring mating), a form of close inbreeding.
d) Advantage: it concentrates and fixes the desirable genes of the parent in the line and makes the progeny more uniform (prepotent); it also exposes hidden harmful recessive genes so that carriers can be identified and culled.""",
        marks=6, issues=PED, image="/papers/me/tech3-animalsci-2016-pedigree.png"),
    saq(2, T, """Aum Dema of Thangbi, Bumthang has secured adequate funds and plans to start a 200-bird poultry flock. She has abandoned the idea of broiler farming as it involves killing, and thinks layer farming is a better option. Thangbi is about 20 km from Jakar town at an altitude of 2800 masl. She approaches you for guidance and advice. Briefly answer the following questions.
a) Develop a checklist of the vaccination schedule for her layer flock. (1.2 marks)
b) What would be the most suitable housing design for the layer farm in Thangbi? (1.2 marks)
c) Design a marketing plan for the eggs produced from her farm. How much will she earn on a monthly basis? (2.4 marks)
d) What would be your advice on the spent layers? (1.2 marks)""",
        [("a) Marek's disease day 1 (hatchery); Newcastle disease (F1/ Lasota) about day 5-7 with boosters; infectious bursal (Gumboro) about day 14 and booster; fowl pox about 6-8 weeks; Newcastle booster (R2B/ killed) before lay at 16-18 weeks; follow the veterinary schedule, cold chain, records", 1.2),
         ("b) Cold, high altitude: closed or semi-closed, well-insulated deep-litter (or cage) house, long axis east-west with south-facing windows for sun, curtains, draught-free but ventilated, brooding heat for chicks, raised dry floor, nest boxes, rodent-proof", 1.2),
         ("c) Marketing: sell fresh, clean, graded eggs in trays to Jakar shops, hotels, schools, institutions and households, regular supply, label/ brand, fair price, group with other farmers; earnings shown with assumptions (e.g. about 75-80% lay = 150-160 eggs a day = 4 500-4 800 eggs a month; x Nu 10-12 gross; minus feed and other costs gives net)", 2.4),
         ("d) Plan replacement; sell spent hens alive (after about 72-80 weeks) to buyers/ traders or other farmers, or keep a small flock for manure/ low production; record and plan batches so income continues", 1.2)],
        """a) Vaccination checklist (example): day 1 - Marek's disease (at the hatchery); day 5-7 - Newcastle disease (F1 or Lasota, eye/ nose drop); day 14 - infectious bursal disease (Gumboro), booster at about day 21-28; week 4-5 - Newcastle booster; week 6-8 - fowl pox (wing web); week 8-10 - Newcastle (R2B) booster; week 16-18 - Newcastle (killed) and other boosters before laying; plus deworming. Use vaccines kept in the cold chain and keep records.
b) Thangbi is cold (2800 m), so a closed or semi-closed, well-insulated house is best: deep-litter (or cage) system, long axis east-west with large south-facing windows for sunlight and warmth, curtains to stop cold winds while allowing ventilation, raised and dry floor, nest boxes, feeders and drinkers, brooder heating for the chicks, and rodent- and predator-proof walls.
c) Marketing plan: collect eggs twice a day, clean and grade them and sell in trays (or labelled packs) to shops, hotels, restaurants, schools and institutions in Jakar and to households, with a regular delivery schedule; agree supply contracts, keep prices fair and competitive, and join other poultry farmers for marketing. Earnings (illustrative): 200 hens at about 75-80% production lay about 150-160 eggs a day, about 4 500-4 800 eggs a month. At about Nu 10 an egg she earns about Nu 45 000-48 000 a month gross. Feed (about 115 g a hen a day: about 700 kg a month at about Nu 40/kg = Nu 28 000) and other costs (about Nu 3 000-5 000) leave about Nu 12 000-17 000 a month net.
d) Spent layers: hens decline after about 72-80 weeks; since she does not want to kill birds, she can sell spent hens alive to traders or other farmers, which also recovers money for replacement pullets. She should plan replacement batches in advance so egg supply and income continue.""",
        marks=6, issues=ILLUS),
    saq(3, T, """The Department of Livestock has posted you in Dobhan Gewog under Sarpang Dzongkhag as a Livestock Production Officer. The 24 km feeder road that connects Gelephu and Dobhan breaks down in the monsoon. On arrival, you find that Dobhan is a dairy potential area and many households rear Jersey cattle; however, farmers are not aware of improved pasture and dairy technology. Answer the following questions.
a) List three of the most suitable pasture species that you will advocate for Dobhan. (1.2 marks)
b) How will the marketing strategy differ for dairy products in winter and summer? (1.2 marks)
c) What would be your monsoon arrangements to continue uninterrupted service provision to the farmers? (1.2 marks)
d) Outline the single most important intervention to further promote dairy farming in Dobhan. (2.4 marks)""",
        [("a) Any three subtropical species: Napier/ hybrid Napier, Guinea grass, Congo signal/ Ruzi grass (Brachiaria), Setaria, stylo, desmodium, fodder trees", 1.2),
         ("b) Summer (monsoon, road cut): process milk into products that keep - butter, cheese (datshi), ghee, dried cheese - and store; winter (road open): sell fresh milk and fresh products to Gelephu market, institutions", 1.2),
         ("c) Stock vaccines, medicines, mineral mixture, AI supplies/ liquid nitrogen and feed before the monsoon; trained community animal health workers/ farmer contact persons; phone advisory; regular foot visits", 1.2),
         ("d) One clear intervention with reasons, e.g. a farmers' dairy group/ cooperative with milk collection, chilling and processing unit plus training in improved pasture, feeding and hygienic milk handling; links to market", 2.4)],
        """a) For subtropical Dobhan: Napier or hybrid Napier, Guinea grass and Congo signal (or Ruzi) grass, mixed with legumes such as stylo or desmodium and fodder trees.
b) In summer (monsoon) the road breaks down and milk is plentiful, so milk should be processed into products that keep - butter, datshi, ghee and dried cheese - and stored until transport is possible. In winter the road is open, so fresh milk and fresh products can be sold directly in Gelephu and to institutions, which earns more.
c) Before the monsoon, stock enough vaccines, medicines, mineral mixture, AI supplies and liquid nitrogen at the gewog centre; train community animal health workers or lead farmers in first aid and record keeping; give phone advisory and keep regular visits on foot; plan emergency referrals.
d) The single most important intervention is to form a dairy farmers' group or cooperative with a milk collection, chilling and small processing unit at Dobhan, combined with training in improved pasture, feeding and clean milk production. It solves the marketing problem caused by the road (milk is processed locally into storable products), adds value and income, and makes farmers adopt improved pasture and dairy technology together.""", marks=6),
    saq(4, T, """Laboratory tests were positive for rabies in a milking cow that died of suspected rabies in Orong, Samdrup Jongkhar. Three neighbours in the village, including the owner, consumed meat from the dead cow. Five households in the village regularly buy milk from the owner. You were informed only on the third day of the incident. Answer the following questions.
a) Develop a priority list of people for post-exposure prophylaxis that you will submit to Orong BHU. (1.5 marks)
b) Do you think that people who consumed the milk should be included in the priority list? Justify your answer. (1.5 marks)
c) Briefly describe the activities carried out by the Department to prevent rabies in animals. (3 marks)""",
        [("a) Highest: anyone bitten/ licked on broken skin or mucosa or who handled the mouth/ saliva of the cow (owner family, those who drenched or fed it); next: those who slaughtered, skinned and butchered the carcass; then those who ate the meat (especially undercooked); then raw-milk consumers", 1.5),
         ("b) Risk from boiled/ pasteurised milk is negligible (virus destroyed by heat) and no human case is proven; those who drank raw milk are included at low priority as a precaution (WHO); counsel others", 1.5),
         ("c) Mass dog vaccination; dog population management (CNVR/ sterilisation, CABC); surveillance, sample collection and laboratory diagnosis; ring vaccination and post-exposure vaccination of in-contact animals; quarantine and movement control in outbreak areas; awareness; One Health coordination with health sector; border areas control", 3)],
        """a) Priority list for post-exposure prophylaxis: (1) people with direct exposure to the cow's saliva or nervous tissue on broken skin or mucous membranes, or who were bitten - the owner and family members who fed, drenched or examined the mouth of the sick cow; (2) people who slaughtered, skinned and butchered the carcass (contact with blood, brain and saliva, possible cuts); (3) the three people who ate the meat, especially if undercooked; (4) people who drank raw milk from the cow.
b) Drinking boiled or pasteurised milk carries no real risk because heat destroys the virus, and no human rabies from milk has been proven. However, raw milk from a rabid cow is a theoretical risk, so people who drank unboiled milk should be included at the lowest priority as a precaution, while those who boiled it should be counselled rather than vaccinated.
c) The Department of Livestock prevents rabies in animals by: mass vaccination of dogs (and pets) against rabies; dog population management through sterilisation and vaccination programmes (CNVR, community animal birth control); surveillance, sample collection and laboratory diagnosis; ring vaccination of dogs and livestock around outbreaks and post-exposure vaccination of bitten animals; quarantine and movement restrictions in outbreak areas, especially along the southern border; public awareness on responsible dog ownership and reporting; and joint One Health response with the health sector.""",
        marks=6),
    dict(saq(5, T, """Haemorrhagic septicaemia (HS) is an important bacterial disease of cattle and buffalo.
a) Name its cause and describe its main clinical signs. (3 marks)
b) Describe how HS is prevented and controlled. (3 marks)""",
        [("a) Cause: Pasteurella multocida (serotype B:2 in Asia, E:2 in Africa); acute septicaemia, often in the monsoon and after stress", 1),
         ("a) Signs: high fever, depression, salivation and nasal discharge, hot painful swelling of the throat, dewlap and brisket, difficult noisy breathing, recumbency and death within 1-2 days", 2),
         ("b) Vaccination of cattle and buffalo before the monsoon (alum-precipitated or oil-adjuvant vaccine), yearly", 1.5),
         ("b) Early antibiotic treatment (e.g. oxytetracycline, sulphonamides), isolate sick animals, avoid stress/ overcrowding, safe disposal of carcasses, reporting and movement control", 1.5)],
        """a) HS is caused by the bacterium Pasteurella multocida (serotype B:2 in Asia, E:2 in Africa). It is an acute septicaemia of cattle and buffalo, most common in the hot, wet monsoon and after stress such as work or transport. Signs: sudden high fever, dullness, profuse salivation and nasal discharge, hot painful swelling of the throat, dewlap and brisket, difficult and noisy breathing, recumbency and death, often within 24-48 hours; some animals are simply found dead.
b) Prevention is by vaccination of cattle and buffalo before the monsoon each year with alum-precipitated or oil-adjuvant HS vaccine. Control: treat sick animals very early with antibiotics such as oxytetracycline or sulphonamides; isolate sick animals; avoid stress and overcrowding; dispose of carcasses safely; report outbreaks and restrict animal movement, with ring vaccination around the outbreak.""", marks=6), real=False, new=True),
    dict(saq(6, T, """Body condition scoring (BCS) is a useful management tool on dairy farms.
a) What is body condition scoring and how is it done in dairy cows? (3 marks)
b) What are the ideal scores at different stages of lactation, and how does the farmer use BCS? (3 marks)""",
        [("a) Definition: a visual and hand assessment of the fat cover (energy reserves) of a cow, independent of size and weight, on a 1-5 scale (1 very thin, 5 very fat)", 1.5),
         ("a) Method: look at and feel the spine, short ribs, hip (hook) and pin bones, tailhead and thigh; score in 0.25-0.5 steps at regular times", 1.5),
         ("b) Ideal: about 3.0-3.5 at calving and drying off; should not lose more than about 1 point in early lactation; regain in mid-late lactation", 1.5),
         ("b) Uses: adjust feeding, group cows, prevent fat cow syndrome, ketosis, milk fever and poor fertility, judge herd nutrition", 1.5)],
        """a) Body condition scoring is a quick visual and hand assessment of the amount of fat (energy reserve) a cow carries, independent of her size and weight. Dairy cows are usually scored on a 1 to 5 scale (1 = very thin, 5 = very fat), in steps of 0.25 or 0.5. The scorer looks at and feels the backbone, short ribs, hook (hip) and pin bones, the area around the tailhead and the thigh: sharp, prominent bones mean a low score, rounded and covered bones a high score.
b) Ideal scores: about 3.0-3.5 at calving; in early lactation the cow should not lose more than about 1 point (not below about 2.5); she regains condition in mid and late lactation to about 3.0-3.5 at drying off and keeps it in the dry period. Uses: the farmer adjusts concentrate feeding and groups cows by condition; avoids over-fat cows (difficult calving, fatty liver, ketosis, milk fever) and thin cows (low milk yield, delayed heat and poor conception); and checks whether the herd's nutrition is right.""", marks=6), real=False, new=True),
]
FEED = ("Fodder and nutrition resources play a crucial role in livestock development. Although the animal nutrition programme was initiated a decade ago, "
        "inadequate availability of fodder and nutrition is still one of the major constraints for livestock productivity in Bhutan. Further, only a handful "
        "of commercial feed manufacturers coupled with long-distance transport of feed has resulted in high cost of commercial feeds, thereby decreasing "
        "the profit margins of farmers. In light of these developments, answer the following questions.\n")
DAIRY = ("Fresh milk is abundantly available in Samtse. Fresh milk is made available in the market by the National Jersey Breeding Centre as well as fresh "
         "milk coming in across the border. Despite the availability of milk, Mr. Sangay plans to establish a 10-cow dairy unit at Buduney, Samtse and "
         "market his products. Obviously, Mr. Sangay needs to be competitive. He seeks your advice. Answer the following questions.\n")
LA = [
    (FEED + "a) Describe two real challenges faced by farmers due to which they are unable to meet their own feed and nutrition demand. (10 marks)\n"
     "b) Describe two strategies to overcome fodder and nutrition shortage at high and mid altitude areas. (10 marks)",
     [("a) Challenge 1 described (e.g. shortage of land and labour for fodder: small, steep farms used for food crops, labour shortage, free grazing on degraded community/ forest land, restrictions on forest grazing)", 5),
      ("a) Challenge 2 described (e.g. seasonal shortage in winter/ dry season with no conservation - hay/ silage skills and equipment lacking; or low-quality crop residues and high cost/ poor access to concentrates and minerals, long transport, few feed mills)", 5),
      ("b) High altitude strategy: improved temperate pasture (ryegrass, cocksfoot, fescue, white clover), rangeland/ tsamdro management and rotational grazing, oats/ winter fodder, hay and silage making, fodder banks, mineral blocks for yaks", 5),
      ("b) Mid altitude strategy: integrate fodder into cropping (winter oats/ vetch after paddy, fodder on terrace risers and field bunds), fodder trees, pasture development, crop residue treatment (urea-treated straw), silage of maize/ grasses, local feed mixing", 5)],
     """a) Two real challenges:
1. Shortage of land, labour and grazing for fodder: holdings are small and steep and are used first for food crops; family labour is scarce as youth migrate; free grazing on degraded community land and forests gives little nutrition, and grazing in forests and tsamdro is restricted or disputed. Farmers therefore cannot grow enough quality fodder for their animals.
2. Seasonal shortage and dependence on poor or costly feed: in winter (and the dry season) green fodder disappears, but few farmers conserve hay or silage because they lack skills, equipment, storage and labour; animals then live on low-quality straw and residues. Commercial concentrates and minerals are costly because there are few feed mills and long transport, so many farmers cannot afford them, and production and fertility fall.
b) Two strategies:
1. High altitude (temperate and alpine): develop improved temperate pastures (Italian ryegrass, cocksfoot, tall fescue with white clover) around homesteads and on suitable tsamdro; manage rangelands with rotational and controlled grazing and reseeding; grow oats and other winter fodder; make hay and silage in summer for winter; provide mineral and urea-molasses blocks for yaks and cattle.
2. Mid altitude: integrate fodder into crop systems - grow oats, vetch or ryegrass after paddy in winter, plant fodder grasses on terrace risers and bunds, and plant fodder trees on field edges; develop improved pastures on fallow land; treat crop residues with urea to raise their value; make maize or grass silage; and set up group feed mixing using local maize and by-products to cut concentrate costs."""),
    (FEED + "a) What fodder species would you recommend for winter in mid and low altitudes? Give justifications for each of the fodder species you recommend. (7 marks)\n"
     "b) Describe two technologies that can be promoted in Bhutan to overcome the fodder and nutrition shortage problems. (7 marks)\n"
     "c) Discuss a long-term strategy to enhance feed accessibility and development for Bhutan. (6 marks)",
     [("a) Mid altitude: oats (fast winter growth, palatable, hay/ silage), Italian ryegrass and white clover (winter growth, high protein), vetch/ legumes; low altitude: Napier/ hybrid Napier and Guatemala as standing or conserved fodder, maize/ sorghum silage, fodder trees (Ficus, Bauhinia etc.) giving green leaves in the dry season, stylo; each with a reason", 7),
      ("b) Two technologies described (e.g. silage making (pit/ bag), hay making and storage, urea treatment of straw, urea-molasses mineral blocks, hydroponic fodder, TMR/ feed blocks, chaff cutters), with how it works and benefits", 7),
      ("c) Long-term strategy: national feed and fodder policy/ plan, fodder seed production and supply, land for fodder and rangeland management, support for local feed mills using local maize and by-products, research and extension, quality standards, credit and cooperatives, market and transport links, climate resilience", 6)],
     """a) Winter fodder species:
Mid altitude: oats - grow fast in the cool season after paddy, very palatable and can be fed green or made into hay or silage; Italian ryegrass with white clover - grow through winter, give several cuts, and clover adds protein and fixes nitrogen; vetch or other winter legumes with oats to raise protein.
Low altitude: Napier/ hybrid Napier and Guatemala grass - very high yielding perennials whose surplus summer growth can be kept as standing fodder or conserved as silage for winter; maize or sorghum for silage; fodder trees such as Ficus species and Bauhinia, whose leaves stay green in the dry season and are rich in protein; stylo, a drought-tolerant legume.
b) Two technologies:
1. Silage making (pit, trench or bag silage): green fodder (maize, Napier, oats, grasses) is chopped, packed tightly, sealed airtight and fermented by lactic acid bacteria to a pH of about 4; it keeps for months and gives succulent feed in winter.
2. Urea treatment of straw and urea-molasses mineral blocks: treating paddy or wheat straw with urea solution (about 4% urea) under plastic for 2-3 weeks raises its protein and digestibility; blocks supply nitrogen, energy and minerals to animals on poor roughage. (Hay making with storage, chaff cutters and hydroponic fodder are other options.)
c) Long-term strategy: prepare a national feed and fodder development plan; produce and supply fodder seed and planting material within the country; reserve and develop land and rangelands for fodder with community management; support local feed mills and farmer groups that use local maize, rice bran and by-products to cut transport costs; set feed quality standards; strengthen research and extension on fodder, conservation and rationing; provide credit and cost-sharing for machinery; and plan for climate change - so that affordable feed reaches farmers all year."""),
    (DAIRY + "a) Discuss the most suitable infrastructure for a 10-cow dairy unit at Buduney. What are the factors that you will consider for this housing design? (10 marks)\n"
     "b) Describe your plan for pasture development. Justify the area requirement and the pasture species in your description. (10 marks)",
     [("a) Infrastructure: cow shed for 10 cows (about 3.5-4 m2 standing space each plus loafing area), manger and water troughs, concrete non-slip floor with slope and drain, calf pens, maternity/ sick pen, milking area and milk room/ chiller, feed and fodder store, silage pit, manure pit/ biogas, chaff cutter, fencing, water and power", 5),
      ("a) Factors for hot humid Samtse: well-drained raised site, good ventilation, high roof with insulation/ overhang, east-west orientation, shade and fans, protection from rain, ease of cleaning and waste disposal, water supply, road access, cost and local materials, biosecurity, distance from houses and streams", 5),
      ("b) Area justified: 10 cows need about 30-40 kg green fodder each a day (about 110-150 t a year); high-yielding Napier/ hybrid Napier gives about 100-150 t/ha a year, so about 1-1.5 ha of cultivated fodder plus legumes/ grazing", 5),
      ("b) Species justified for subtropical Samtse: hybrid Napier/ Napier, Guinea, Congo signal/ Ruzi, Setaria; legumes stylo, desmodium; fodder trees; plus maize/ sorghum for silage; establishment, manure/ fertiliser, cutting interval and rotation", 5)],
     """a) Infrastructure: a single-row (or tail-to-tail) cow shed for 10 cows with about 3.5-4 m2 standing space per cow plus an open loafing area; mangers and constant water troughs; a concrete, non-slip floor sloping to a drain; separate calf pens, a maternity/ sick pen and a bull or young-stock pen if needed; a milking area and clean milk room with a cooler; a feed and fodder store, chaff cutter and silage pit; a manure pit or biogas plant; fencing, water supply and electricity.
Factors for Buduney (hot, humid, high rainfall): a raised, well-drained site with road access, water and power; plenty of ventilation (open sides or large windows) and a high roof with insulation and wide overhangs against heat and rain; long axis east-west to reduce sun on the animals; shade trees and fans; easy cleaning and drainage, with manure handling away from houses and streams; cow comfort and safety; use of local, affordable materials; biosecurity (footbath, separate entry); and room to expand.
b) Pasture plan: ten cows need about 30-40 kg of green fodder each per day, about 300-400 kg a day or 110-150 tonnes a year. Well-managed hybrid Napier yields about 100-150 tonnes of green fodder per hectare a year in a warm, wet area like Samtse, so about 1-1.5 ha (2.5-4 acres) of cultivated fodder is needed, plus some extra for legumes and the dry season.
Species: hybrid Napier or Napier (very high yield, cut every 45-60 days), Guinea grass and Congo signal (Ruzi) or Setaria (persistent, tolerate wet conditions), intercropped with legumes such as stylo and desmodium to raise protein and fix nitrogen; fodder trees on boundaries for dry-season leaves; maize or sorghum for silage. Establish with rooted slips or cuttings at the start of the monsoon, apply dung slurry and fertiliser after each cut, cut in rotation so fresh fodder is available daily, and conserve surplus as silage for the dry season."""),
    (DAIRY + "a) Describe strategies to produce milk that gives a competitive advantage over the existing milk in the market. (7 marks)\n"
     "b) Considering the economy and the existing market, discuss possible product processing and value addition that you would recommend. (7 marks)\n"
     "c) Design a long-term strategy for the disposal of unproductive animals from the farm. (6 marks)",
     [("a) Low cost of production (own fodder and silage, efficient feeding, good breeds/ AI, fertility, health) and high quality (clean milk production, cooling, testing, low bacteria, no adulteration, safe, certified), freshness and reliable supply, branding/ packaging, delivery to customers, fair price, niche (organic/ local)", 7),
      ("b) Products with market and cost reasons: pasteurised packed milk, yoghurt/ curd, paneer, butter and ghee, datshi/ cheese, flavoured milk, ice cream; choose by demand, equipment cost, shelf life and competition; hygiene and food safety licence (BFDA), packaging and labelling", 7),
      ("c) Strategy: records and culling criteria (age, low yield, infertility, chronic disease), planned replacement heifers; options without killing on farm: sell to other farmers for draught/ breeding, government/ community cattle shelters (gaushala/ cattle sanctuaries) or adoption, use for biogas/ manure; male calves sold early; sexed semen to reduce males; budget and comply with laws and animal welfare", 6)],
     """a) Competitive milk production: keep the cost of production low by growing his own fodder and silage, feeding balanced rations by yield, using high-yielding Jersey or Holstein Friesian crosses through AI, keeping cows fertile (one calf a year) and healthy, and using labour efficiently. Make the milk better than the competition: clean milk production (healthy udders, hygienic milking, clean utensils), rapid cooling, regular quality testing, no adulteration, and certification or a food safety licence. Offer freshness and reliability (milk delivered the same day to homes, shops, hotels and schools), attractive packaging and a local brand, competitive prices, and niche products such as organic or A2-type local milk.
b) Processing and value addition: choose products with steady local demand and simple equipment - pasteurised packed milk for households and institutions; yoghurt and curd; paneer; butter and ghee; local cheese (datshi) and, in time, flavoured milk or ice cream. These add value, use surplus milk, keep longer than fresh milk and face less competition from cross-border raw milk. He should start small, test demand, meet food safety and licensing requirements (Bhutan Food and Drug Authority), and use good packaging and labelling.
c) Disposal of unproductive animals (long term): keep records of yield, fertility and health; set clear culling criteria (old age, chronic low yield, repeated infertility, incurable disease) and rear replacement heifers in advance; use sexed semen to reduce unwanted male calves; sell male calves and surplus or unproductive cattle early to other farmers for draught, breeding or rearing, or through livestock markets and cooperatives; arrange for very old animals to go to cattle shelters or sanctuaries (with a contribution if required); make use of their dung for biogas and manure meanwhile; and budget for these costs while following the law, animal welfare rules and local religious sentiments."""),
]
for i, (s, kp, mod) in enumerate(LA):
    Q.append(dict(key=f"L{i + 1}", real=True, type="long_answer", marks=20, topic=T, stem=s, key_points=kp, model=mod))
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (answer any 5 of 6)", "type": "short_answer", "count": 6, "marks_each": 6, "answer_any": 5},
    {"title": "Section B: Long answer questions (answer any 2 of 4)", "type": "long_answer", "count": 4, "marks_each": 20, "answer_any": 2},
]
