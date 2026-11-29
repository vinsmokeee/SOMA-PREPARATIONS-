"""ME Technical Paper III (Subject Specialisation Paper), Animal Science, BCSE 2023 - real paper (PDF sent by the founder, 29 Nov 2026).
Re-laid to the 2025 Animal Science layout (the latest): 30 MCQs, Part II any 5 of 6 short answers x 6, Section B any 2 of 4
long answers x 20. The 2023 paper had five short answers (4-5 marks) and two 50-mark cases; the short answers are re-marked
to 6, short answer 3 (biosecurity) repeats the 2024/2025 bank and is recorded as a 2023 appearance; two new short answers (mastitis, colostrum; marked new) make six, and the case questions are grouped into four long answers
of 20 (layer farm set-up and economics; egg quality and prices; broiler farm; markets, export and value addition).
Long answer 1 (layer farm costs) uses illustrative figures: an expert should check current Bhutan prices.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Animal Science): BCSE 2023, batch 1"
GROUP_TAG = "animalsci2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "animal-science"
ADDS_TO_PAPER = True  # 2025 is the latest Animal Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, Animal Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Animal Science"

MCQ = r"""[
{
"n": 1,
"stem": "The act of mating in sheep is called as:",
"opts": [
"Tupping",
"Serving",
"Covering",
"Coupling"
]
},
{
"n": 2,
"stem": "The castrated male horse is known as:",
"opts": [
"Gelding",
"Donkey",
"Steer",
"Pony"
]
},
{
"n": 3,
"stem": "The gestation period of a cow is",
"opts": [
"12 months",
"3 months",
"7 months",
"9 months"
]
},
{
"n": 4,
"stem": "The vitamin which is associated with sterility in male is",
"opts": [
"Vit A",
"Cyanocobalamin",
"Vit B6",
"Vit E"
]
},
{
"n": 5,
"stem": "Nucleated RBC is seen in",
"opts": [
"Dog",
"Cat",
"Cow",
"Poultry"
]
},
{
"n": 6,
"stem": "Cart wheel appearing cell is also knows as",
"opts": [
"RBC",
"Neutrophil",
"Sertoli cell",
"Plasma cells"
]
},
{
"n": 7,
"stem": "“Veal” refers to",
"opts": [
"Meat of a young pig",
"Meat of a young goat",
"Meat of local chicken",
"Meat of a calf"
]
},
{
"n": 8,
"stem": "Vaccination of animals younger than 3 months are usually not recommended due to",
"opts": [
"interference from maternal antibody.",
"natural immunity present till three months.",
"not susceptible to infection.",
"immune system is strong."
]
},
{
"n": 9,
"stem": "“Caviar” is a rare, expensive and cherished delicacy. Which fish is this product obtained from?",
"opts": [
"Artic salmon",
"Rainbow trout",
"Golden mahseer",
"Sturgeon"
]
},
{
"n": 10,
"stem": "In poultry, the primary function of gizzard is",
"opts": [
"Carbohydrate digestion",
"Lipid digestion",
"Protein digestion",
"Mechanical grinding of food"
]
},
{
"n": 11,
"stem": "The observable traits of an organism that is influenced by environment and genetics is",
"opts": [
"Genotype",
"Allele",
"Gene",
"Phenotype"
]
},
{
"n": 12,
"stem": "Which of the following parasites is responsible for causing demodectic mange in animals?",
"opts": [
"Fleas",
"Ticks",
"Mites",
"Lice"
]
},
{
"n": 13,
"stem": "Which hormone is associated with stress response in animals and is often referred to as the \"fight or flight\" hormone?",
"opts": [
"Insulin",
"Adrenaline",
"Thyroxine",
"Estrogen"
]
},
{
"n": 14,
"stem": "Which of the following livestock production systems allows animals to roam freely in a natural environment?",
"opts": [
"Intensive system",
"Extensive system",
"Concentrated system",
"Confined system"
]
},
{
"n": 15,
"stem": "Which hormone is responsible for milk ejection during breastfeeding in mammals?",
"opts": [
"Insulin",
"Progesterone",
"Prolactin",
"Oxytocin"
]
},
{
"n": 16,
"stem": "In breeding, what is the term for the mating of closely related individuals?",
"opts": [
"Outbreeding",
"Hybridization",
"Inbreeding",
"Crossbreeding"
]
},
{
"n": 17,
"stem": "The process of removing female reproductive organs to control reproduction is called:",
"opts": [
"Castration",
"Spaying",
"Insemination",
"Fertilization"
]
},
{
"n": 18,
"stem": "Process by which complex nutrients are broken down into simpler substances for absorption is",
"opts": [
"Assimilation",
"Digestion",
"Fermentation",
"Absorption"
]
},
{
"n": 19,
"stem": "Which structure connects the middle ear to the pharynx and helps equalize air pressure on both sides of the eardrum?",
"opts": [
"Eustachian tube",
"Cochlea",
"Semicircular canal",
"Tympanic membrane"
]
},
{
"n": 20,
"stem": "In the respiratory system, which structure prevents food and liquids from entering the trachea?",
"opts": [
"Epiglottis",
"Alveoli",
"Bronchi",
"Pharynx"
]
},
{
"n": 21,
"stem": "Removal of a dog's tail in part or whole for cosmetic reasons or to prevent possible injury is called",
"opts": [
"Tail cutting",
"Docking",
"Dehorning",
"Culling"
]
},
{
"n": 22,
"stem": "Which animal welfare principle emphasizes the need to provide animals with environments that allow them to express natural behaviors?",
"opts": [
"Five Freedoms",
"Animal rights",
"Utilitarianism",
"Bioethics"
]
},
{
"n": 23,
"stem": "When should the chicken receive Marek’s vaccine?",
"opts": [
"Day old chick",
"3 days of age",
"7 days of age",
"14 days of age"
]
},
{
"n": 24,
"stem": "Best crop for making silage in sub-tropical area is",
"opts": [
"Wheat",
"Buckwheat",
"Maize",
"Paddy"
]
},
{
"n": 25,
"stem": "Intermediate host of Fasciola parasite is",
"opts": [
"Earthworm",
"Tick",
"Snail",
"Beetle"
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
"stem": "Intermediate host of Taenia saginata (beef tapeworm) is",
"opts": [
"Dog",
"Cattle",
"Humans",
"Horse"
]
},
{
"n": 28,
"stem": "What is often referred to as the \"queen of fodder grass,\" valued for its exceptional nutritional content and suitability as livestock fodder?",
"opts": [
"Hybrid napier",
"Rye grass",
"Alfalfa",
"Gautemala"
]
},
{
"n": 29,
"stem": "The Kjeldahl method is commonly employed in animal nutrition to:",
"opts": [
"Assess the energy content of feed ingredients.",
"Determine the fiber content in animal feeds.",
"Analyze the mineral composition of animal tissues.",
"Measure the protein content in feed samples."
]
},
{
"n": 30,
"stem": "Proximate analysis in animal nutrition involves the determination of various components in feedstuffs to assess their nutritional value. Which of the following is NOT a component typically analyzed in proximate analysis?",
"opts": [
"Protein",
"Carbohydrates",
"Lipids (Fats)",
"Vitamins"
]
}
]"""
FIX = {6: {"stem": "Cart wheel appearing cell is also known as"},
       28: {"opts": ["Hybrid napier", "Rye grass", "Alfalfa", "Guatemala"]}}
KEY = {
    1: ("a", "Mating in sheep is called tupping."), 2: ("a", "A castrated male horse is a gelding."), 3: ("d", "About 280-285 days (9 months)."),
    4: ("d", "Vitamin E deficiency causes sterility (testicular degeneration) in males."), 5: ("d", "Birds have nucleated red blood cells."),
    6: ("d", "Plasma cells have a 'cart-wheel' (clock-face) chromatin pattern."), 7: ("d", "Veal is calf meat."),
    8: ("a", "Maternal antibodies from colostrum neutralise the vaccine."), 9: ("d", "Caviar is salted sturgeon roe."),
    10: ("d", "The gizzard grinds food mechanically."), 11: ("d", "Phenotype = observable traits (genes + environment)."),
    12: ("c", "Demodex mites cause demodectic mange."), 13: ("b", "Adrenaline (epinephrine) is the fight-or-flight hormone."),
    14: ("b", "Extensive systems let animals graze/ roam freely."), 15: ("d", "Oxytocin causes milk let-down."), 16: ("c", "Mating close relatives is inbreeding."),
    17: ("b", "Spaying removes the ovaries (and uterus)."), 18: ("b", "Digestion breaks complex nutrients into absorbable units."),
    19: ("a", "The Eustachian tube links the middle ear and pharynx."), 20: ("a", "The epiglottis covers the larynx during swallowing."),
    21: ("b", "Docking."), 22: ("a", "Freedom to express normal behaviour is one of the Five Freedoms."), 23: ("a", "Marek's vaccine is given to day-old chicks (or in ovo)."),
    24: ("c", "Maize is the best silage crop (high sugar, good yield)."), 25: ("c", "Lymnaea snails are the intermediate host of Fasciola."),
    26: ("b", "Feed Conversion Ratio = feed eaten / product (weight gain, eggs)."), 27: ("b", "Cattle carry the cysts (Cysticercus bovis) of Taenia saginata."),
    28: ("c", "Alfalfa (lucerne) is called the 'queen of forages'."), 29: ("d", "Kjeldahl measures nitrogen; crude protein = N × 6.25."),
    30: ("d", "Vitamins are not part of proximate (Weende) analysis."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    saq(1, T, """a) What is proximate analysis? (2 marks)
b) What components of the feed are measured using this method? (4 marks)""",
        [("a) Standard (Weende) chemical analysis that divides a feed into broad nutrient fractions to estimate its nutritive value", 2),
         ("b) Moisture/ dry matter, crude protein, ether extract (crude fat), crude fibre, total ash, nitrogen-free extract (by difference)", 4)],
        """a) Proximate (Weende) analysis is the standard laboratory method that divides a feed into broad chemical fractions to estimate its nutritive value.
b) Moisture (and dry matter) by oven drying; crude protein (Kjeldahl nitrogen × 6.25); ether extract or crude fat (Soxhlet extraction); crude fibre (acid and alkali digestion); total ash or minerals (burning at 550-600 °C); and nitrogen-free extract (soluble carbohydrates), calculated by difference.""", marks=6),
    saq(2, T, """a) What is the purpose of "crossbreeding" in livestock production? (2 marks)
b) Describe two advantages of crossbreeding. (2 marks)
c) Provide an example of a successful crossbred animal. (2 marks)""",
        [("a) Mating animals of different breeds to combine desirable traits and gain hybrid vigour (heterosis); upgrade local stock", 2),
         ("b) Any two: heterosis - higher growth, milk, fertility, survival; combines adaptation of local breed with productivity of exotic; faster improvement than selection; uses breed complementarity", 2),
         ("c) e.g. Jersey × Siri/ Thrabum cross cows in Bhutan; Holstein-Friesian crosses; mithun × Siri (Jatsha/ Jatsham); broiler/ layer hybrids", 2)],
        """a) Crossbreeding is mating animals of two or more different breeds to combine their desirable traits and obtain hybrid vigour (heterosis), and to upgrade low-producing local animals quickly.
b) (1) Hybrid vigour: crossbred offspring often grow faster, produce more milk or eggs, are more fertile and survive better than the average of the parents. (2) It combines the hardiness and disease resistance of local breeds with the high productivity of exotic breeds, giving faster improvement than selection within a breed.
c) In Bhutan, Jersey crossbred cows (Jersey × local Siri/Thrabum) produce several times more milk than local cows and are widely kept by farmers; the traditional mithun × Siri cross (Jatsha/Jatsham) is another example.""", marks=6),
    dict(saq(3, T, """a) What is mastitis in dairy cattle? (2 marks)
b) Describe four measures to prevent and control mastitis in a dairy herd. (4 marks)""",
        [("a) Inflammation of the mammary gland/ udder, usually bacterial (Staph. aureus, Streptococcus, E. coli); clinical (swollen, hot udder, clots) or subclinical (high somatic cell count, detected by CMT)", 2),
         ("b) Any four: clean dry housing and bedding; milking hygiene (wash/ dry teats, clean hands, full milking); post-milking teat dip; dry cow therapy; treat clinical cases early and record; cull chronic cases; CMT screening; milk infected cows last; maintain milking machines; good nutrition", 4)],
        """a) Mastitis is inflammation of the udder, usually caused by bacteria such as Staphylococcus aureus, Streptococcus agalactiae and E. coli. Clinical mastitis shows a swollen, hot, painful quarter and abnormal milk with clots; subclinical mastitis has no visible signs but raises the somatic cell count, detected by the California Mastitis Test, and cuts milk yield.
b) (1) Keep sheds and bedding clean and dry. (2) Hygienic milking: wash and dry teats, clean hands, milk completely, and milk infected cows last. (3) Dip teats in disinfectant after milking and give dry-cow therapy at drying off. (4) Screen with the CMT, treat clinical cases early with the vet's advice, record cases and cull chronically infected cows; also feed a balanced ration with vitamin E and selenium.""", marks=6), real=False, new=True),
    saq(4, T, """Define or explain the following terms used in livestock research:
a) p-value of less than 0.5% (2 marks)
b) 95% Confidence level (2 marks)
c) Hypothesis testing (2 marks)""",
        [("a) p < 0.005: probability of getting results this extreme if the null hypothesis is true is under 0.5%; strong evidence to reject the null hypothesis (highly significant)", 2),
         ("b) If the study were repeated many times, 95% of the confidence intervals would contain the true value; corresponds to 5% significance level", 2),
         ("c) Statistical procedure to decide between null (no effect) and alternative hypotheses using sample data, a test statistic and significance level; type I/ II errors", 2)],
        """a) A p-value is the probability of getting results at least as extreme as those observed if the null hypothesis (no effect) were true. A p-value below 0.5% (p < 0.005) means such a result would happen by chance less than 5 times in 1 000, so there is strong evidence against the null hypothesis and the effect is highly significant.
b) A 95% confidence level means that if the experiment were repeated many times, 95% of the confidence intervals calculated would contain the true population value; it matches a 5% (0.05) significance level.
c) Hypothesis testing is a statistical procedure for deciding, from sample data, whether to reject a null hypothesis (e.g. 'the new ration has no effect on weight gain') in favour of an alternative hypothesis, using a test statistic (t, F, chi-square) compared with a chosen significance level; it carries the risk of type I and type II errors.""", marks=6),
    saq(5, T, """Write the extended form of the following:
a) Disease - LSD and IB (1.2 marks)
b) Nutrient - CP and EE (1.2 marks)
c) Vaccine - ARV and BCG (1.2 marks)
d) Hormone - PG and FSH (1.2 marks)
e) Diagnostics - PCR and ELISA (1.2 marks)""",
        [("a) Lumpy Skin Disease; Infectious Bronchitis", 1.2), ("b) Crude Protein; Ether Extract", 1.2), ("c) Anti-Rabies Vaccine; Bacillus Calmette-Guérin", 1.2),
         ("d) Prostaglandin; Follicle Stimulating Hormone", 1.2), ("e) Polymerase Chain Reaction; Enzyme-Linked Immunosorbent Assay", 1.2)],
        """a) LSD - Lumpy Skin Disease; IB - Infectious Bronchitis.
b) CP - Crude Protein; EE - Ether Extract.
c) ARV - Anti-Rabies Vaccine; BCG - Bacillus Calmette-Guérin.
d) PG - Prostaglandin; FSH - Follicle Stimulating Hormone.
e) PCR - Polymerase Chain Reaction; ELISA - Enzyme-Linked Immunosorbent Assay.""", marks=6),
    dict(saq(6, T, """a) What is colostrum? (2 marks)
b) Why must a newborn calf receive colostrum within the first few hours of life? (4 marks)""",
        [("a) First milk secreted after calving (first 2-3 days), thick, yellow, rich in antibodies, protein, vitamins A and minerals", 2),
         ("b) Passive immunity - immunoglobulins absorbed intact only in first ~24 h (gut closure), best within 1-2 h; energy and nutrients; laxative (meconium); feed about 10% body weight; prevents scours and deaths", 4)],
        """a) Colostrum is the first milk produced by the cow for 2-3 days after calving. It is thick and yellow and very rich in antibodies (immunoglobulins), protein, vitamin A, minerals and energy.
b) A calf is born without antibodies. Its gut can absorb the large antibody molecules intact only for about the first 24 hours, and absorption falls quickly after the first few hours (gut closure). Feeding colostrum early - within 1-2 hours, about 10% of body weight in the first day - gives passive immunity against calf scours, pneumonia and other infections, supplies energy and vitamins, and acts as a laxative to pass the meconium. Calves that miss it are far more likely to fall sick and die.""", marks=6), real=False, new=True),
]
LA = [
    ("Poultry rearing is considered a lucrative livestock venture by numerous individuals in Bhutan. A young and aspiring entrepreneur has sought your expertise to provide guidance in setting up a layer farm that can accommodate 5000 birds.\n"
     "a) Describe in detail the cost of constructing poultry shed and other associated infrastructure. (10 marks)\n"
     "b) Describe in detail the production and marketing: feed, salary, sale of egg, other associated costs and show the net profit. For calculating the net profit, do not include the cost of housing and other associated infrastructure. Include only the cost starting from the receipt of pullets (6 weeks at Nu. 200). (10 marks)",
     [("a) Shed: floor space (~1.5-2 sq ft/ bird deep litter or cages), 5000 birds ≈ 7 500-10 000 sq ft; materials and cost per sq ft; cages/ litter, feeders, drinkers, lighting, water tank, feed store, egg room, brooding/ isolation, footbath, fence, waste pit/ incinerator, electricity", 5),
      ("a) Shows a costed list with total (illustrative)", 5),
      ("b) Costs: pullets 5000 × Nu 200; feed (~110-120 g/ bird/ day to end of lay), labour, vaccines/ medicines, electricity, transport, egg trays, mortality; revenue: eggs (birds × % lay × days × price), spent hens, manure", 6),
      ("b) Net profit = revenue - costs with stated assumptions", 4)],
     """a) Illustrative figures - adjust to current local prices. Space: about 2 sq ft per bird on deep litter (or cages at higher density), so roughly 10 000 sq ft, e.g. two sheds of 100 ft × 50 ft, east-west orientation, good ventilation, concrete floor, wire mesh sides with curtains. Cost: shed about Nu 1 000-1 500 per sq ft → about Nu 10-15 million (less with cages and local materials). Equipment: feeders and drinkers (or nipple system) Nu 300 000; laying nests or cages; lighting and wiring Nu 150 000; water tank and pipes Nu 150 000; feed store and egg room Nu 500 000; footbaths, fence and gate Nu 200 000; disposal pit or incinerator and manure shed Nu 150 000; generator Nu 200 000. Total roughly Nu 12-17 million.
b) Assumptions (illustrative): 5 000 pullets at 6 weeks × Nu 200 = Nu 1 000 000. Rearing to lay (6-18 weeks): about 6 kg feed/bird → 30 t × Nu 40/kg = Nu 1 200 000. Laying period 52 weeks: 115 g/bird/day × 4 900 birds × 364 days ≈ 205 t × Nu 38/kg = Nu 7 800 000. Labour: 3 workers × Nu 15 000 × 14 months = Nu 630 000. Vaccines/medicines Nu 100 000; electricity and water Nu 120 000; egg trays and transport Nu 300 000. Total ≈ Nu 11.15 million. Revenue: 4 900 birds × 80% lay × 364 days ≈ 1.43 million eggs × Nu 9 (farm-gate) ≈ Nu 12.8 million; spent hens 4 500 × Nu 250 = Nu 1.1 million; manure Nu 100 000. Total ≈ Nu 14.0 million. Net profit ≈ Nu 2.85 million for the cycle (before depreciation and loan interest). Profit depends mostly on feed price, laying percentage and egg price."""),
    ("Poultry rearing is considered a lucrative livestock venture by numerous individuals in Bhutan.\n"
     "a) Describe the different approaches to check the egg quality. (10 marks)\n"
     "b) The average cost of an egg in Bhutan is approximately Nu. 12 per egg. However, it's possible to import eggs at a significantly lower cost, about 50% lower, at around Nu. 6 per egg. What do you think are the reasons behind this price disparity? Please share your insights on how Bhutan can address this price difference and support its domestic egg production industry for long-term sustainability. (10 marks)",
     [("a) External: weight/ grading, shape index, shell cleanliness, cracks, shell thickness/ strength, colour; candling - air cell size, blood/ meat spots, cracks", 5),
      ("a) Internal (broken out): Haugh unit (albumen height and weight), yolk index and colour, albumen quality, freshness tests (float test), microbial/ residue tests", 5),
      ("b) Reasons: imported feed ingredients (maize, soya) and transport, small scale, high labour/ electricity, imported pullets, disease losses; India's economies of scale and subsidised feed", 5),
      ("b) Solutions: local feed production (maize, soya), feed mill support, cooperatives/ clusters, improved efficiency and breeds, credit and insurance, quality branding, policies (import regulation, quota), market links (schools, hotels)", 5)],
     """a) External quality: weigh and grade eggs by size; check shape index, shell colour, cleanliness, cracks and shell thickness or breaking strength. Candling: shining light through the egg shows cracks, air cell size (small in fresh eggs), blood and meat spots and abnormal yolks. Internal quality (broken-out egg): Haugh unit, calculated from egg weight and thick albumen height - the main freshness measure; yolk index (height/width) and yolk colour (Roche fan); albumen condition; simple float test (fresh eggs sink). Laboratory tests: Salmonella and other microbes, and drug residues.
b) Reasons: Bhutanese farms import most feed ingredients (maize, soya, premixes) and pay transport costs; farms are small with less economy of scale; pullets and medicines are imported; labour, electricity and capital costs are higher; and disease losses and low laying rates raise cost per egg. Large Indian farms have cheap local feed and huge scale. Solutions: grow maize and soya locally with buy-back arrangements and support feed mills; organise farmers into cooperatives and clusters to buy feed and sell eggs together; improve management, breeds and laying rates; provide affordable credit and insurance; regulate imports during gluts and require quality and disease certification; brand fresh local eggs and supply schools, hospitals, the army and hotels; and use manure for biogas or compost for extra income."""),
    ("In the operation of a model livestock farm, giving equal consideration to animal nutrition, animal health and biosecurity, and production is essential. Describe running a broiler farm with 2000 broilers, one cycle: rearing, slaughtering and selling chicken. Enlist the different farm biosecurity aspect that will be taken care during establishment as well as while operating the farm, including the different vaccines used and their schedule. Assume housing is available on full subsidy from government. (20 marks)",
     [("Rearing: shed preparation (cleaning, disinfecting, litter), brooding (temperature 32-35 °C falling, 1 sq ft/ bird), chicks, feed phases (pre-starter, starter, finisher), water, lighting, ventilation, records, ~5-6 weeks to 2-2.5 kg, FCR ~1.7", 6),
      ("Slaughter and sale: withdrawal period, licensed slaughter/ hygiene (stunning, bleeding, scalding, defeathering, evisceration, chilling), packing, cold chain, markets", 4),
      ("Biosecurity: site, fencing, footbaths, visitor control, all-in all-out, cleaning/ disinfection, downtime, rodent/ wild bird control, dead bird disposal, clean water/ feed", 6),
      ("Vaccines: Marek's (day 1 at hatchery), ND (Lasota/ F1) day 5-7 and booster 21-28, IBD (Gumboro) day 12-14 and booster ~21, IB with ND", 4)],
     """Preparation: clean and disinfect the shed, rest it 2 weeks, spread 5-8 cm of fresh litter (sawdust/rice husk), set up brooders, feeders and drinkers. Brooding: day-old chicks from a certified hatchery; temperature 32-35 °C in week 1, falling about 3 °C per week; about 0.5 sq ft per chick at first, rising to 1 sq ft per bird; chick guards; clean water with electrolytes on arrival. Feeding: pre-starter/starter (0-3 weeks), finisher (to market); ad lib feed and water; good ventilation and lighting; daily records of feed, weight and mortality. Market at 5-6 weeks at about 2-2.5 kg, FCR about 1.6-1.8. Slaughter and sale: observe drug withdrawal periods, starve 8-10 hours before slaughter, process in a licensed hygienic facility (stunning, bleeding, scalding, defeathering, evisceration, washing, chilling), pack and label, keep in cold chain, and sell to retailers, hotels and consumers.
Biosecurity - establishment: site away from other farms and roads, fenced, with one gate, footbath and changing room, shed with bird-proof netting, clean water source, disposal pit or incinerator. Operation: restrict visitors and vehicles, farm clothes and boots, all-in all-out with cleaning and downtime between batches, rodent and wild bird control, clean feed storage, daily removal and safe disposal of dead birds, records, and prompt reporting of disease.
Vaccines (typical schedule): Marek's disease at day 1 (hatchery); Newcastle disease (F1/Lasota, eye/nasal drop or water) at day 5-7 with a booster at day 21-28; infectious bursal disease (Gumboro) at day 12-14 with a booster around day 21; infectious bronchitis often combined with ND - following the local veterinary schedule."""),
    ("In the operation of a model livestock farm, giving equal consideration to animal nutrition, animal health and biosecurity, and production is essential.\n"
     "a) Where would be your potential market for chicken in Bhutan? (5 marks)\n"
     "b) What are the options that you will adopt as a strategy to export your products? (5 marks)\n"
     "c) Describe the use of non-meat ingredients for value addition of the meat products. (10 marks)",
     [("a) Urban consumers (Thimphu, Phuentsholing, Paro), meat shops/ supermarkets, hotels/ restaurants/ tourism, schools and institutions (school feeding, armed forces, hospitals), festivals; online/ direct sales", 5),
      ("b) Meet BFDA/ importing country standards (HACCP, certification, disease-free status), processing and cold chain, branding/ organic niche, trade agreements (India, Bangladesh), contract buyers, cooperative scale", 5),
      ("c) Binders/ fillers (flour, starch, breadcrumbs, soy protein), extenders, salt/ phosphates, curing agents (nitrite), spices/ condiments, sugar, vegetables, casings; purpose - texture, yield, flavour, colour, shelf life, cost; products - sausages, nuggets, patties, ham", 10)],
     """a) Urban consumers in Thimphu, Phuentsholing, Paro and Gelephu through meat shops, supermarkets and home delivery; hotels, restaurants and the tourism sector; institutions - schools (school feeding), the armed forces, hospitals and monasteries where acceptable; and seasonal demand during festivals and events.
b) Export strategy: meet food safety standards of BFDA and importing countries (licensed processing, HACCP, residue testing, disease-free certification); invest in processing, packaging and cold chain; work in cooperatives for volume; target niche markets with a 'Brand Bhutan' natural or organic label; use trade agreements with India and Bangladesh; find contract buyers and take part in trade fairs; and export processed products (frozen cuts, sausages) that last longer.
c) Non-meat ingredients improve texture, flavour, colour, yield, shelf life and cost of meat products. Salt extracts proteins for binding and adds flavour; phosphates increase water holding and yield; curing agents (nitrite) fix pink colour and stop Clostridium botulinum; binders and fillers (wheat flour, starch, breadcrumbs, rice flour) and extenders (soy protein, milk proteins, egg) bind pieces and lower cost; spices, herbs, garlic and onion add flavour and some antioxidant effect; sugar balances taste and helps browning; vegetables add fibre; ice/water keeps emulsions cool; antioxidants and preservatives extend shelf life; casings shape sausages. Used in sausages, nuggets, patties, meatballs and ham, they create value-added products sold at higher prices."""),
]
for i, (s, kp, mod) in enumerate(LA):
    Q.append(dict(key=f"L{i + 1}", real=True, type="long_answer", marks=20, topic=T, stem=s, key_points=kp, model=mod,
                  issues=(["Illustrative cost and price figures: an expert should check current Bhutan prices."] if i == 0 else [])))
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (answer any 5 of 6)", "type": "short_answer", "count": 6, "marks_each": 6, "answer_any": 5},
    {"title": "Section B: Long answer questions (answer any 2 of 4)", "type": "long_answer", "count": 4, "marks_each": 20, "answer_any": 2},
]
