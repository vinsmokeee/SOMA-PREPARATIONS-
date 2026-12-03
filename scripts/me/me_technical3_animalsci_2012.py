"""ME Technical Paper III (Subject Specialisation Paper), Animal Science, BCSE 2012 - real paper (RCSC PDF; exam held 14 Oct 2012).
The PDF is a scanned image with no text layer: every question and option was typed from the page images.
Re-laid to the 2025 Animal Science layout (the latest): 30 MCQs, Part II any 5 of 6 short answers x 6, Section B any 2 of 4
long answers x 20. The 2012 paper had 30 MCQs, four short answers x 5 (2.5 + 2.5) and two 50-mark cases (each a, b, c x 10 and
d x 20).
Repeats (same question already live for Animal Science, recorded as 2012 appearances, NOT loaded and not padded):
MCQ 9 (improved pasture seed mixture for temperate regions; live 'The standard pasture seed mixture for the temperate regions of
Bhutan consists of:'), 12 (bracken fern poisoning symptom; live 'Typical feature of symptoms of bracken fern poisoning in cattle
is'), 13 (average length of the oestrus cycle in a cow; live 'Average length of estrus cycle in a cow:'), 14 (main ingredient of
the universal antidote; live 'What is the main ingredient in universal antidote for ingested poison in animals?'), 17 (fish not
reared at the National Centre for Aquaculture, Gelephu; live 'Which one of the following fish species is not reared in the National
Centre for Aquaculture, Gelephug:'), 20 (intermediate host of Fasciola; live 'Intermediate host of Fasciola parasite is'), 23 (age at
Marek's disease vaccination; live 'When should the chicken receive Marek's vaccine?'), 30 (FMD as a transboundary animal disease;
live 'A typical example of transboundary animal disease:'). So Part I has 22 MCQs here.
Kept although similar to a live item: MCQ 1 (technology promoted for livestock waste = biogas; the live item asks which gas biogas
uses), 2 (reason for the 2012 battery cage ban; the only similar live item is a NEW Claude-written MCQ on enriched cages), 15
(gestation AND lactation length together; live items ask each separately, for a cow and for a Jersey), 28 (what the livestock
legislation comprised; the live item asks the year the Livestock Act was enacted). MCQ 24 (energy AND protein
sources in concentrate feed = maize and soybean; the live item 'The main ingredient for energy in the cattle and poultry feed is:'
asks only the energy source). Long answer 1-2 (feed and fodder
self-sufficiency in the 11th FYP: the live 'Fodder and nutrition resources...' case asks different questions).
Replaced by new MCQs of the same kind (marked new): 4 (horse breed imported for the 2008 coronation: could not be confirmed on the
web; Spiti horses were imported in 2000 for breeding) -> N1; 5 ('current' brown-egg layer breed in Bhutan: out of date and could not
be confirmed - the 2013 paper's same item was replaced too) -> N2; 6 (poultry recently introduced from Thailand: could not be
confirmed) -> N3; 10 (system in which the Department planned to introduce PES: could not be confirmed) -> N4; 11 (popular fodder tree
near houses in the subtropics: Leucaena leucocephala and Ficus roxburghii (nebharo/ timla) are both widely grown, no single key) ->
N5; 18 (exotic pig breeds 'currently' used in Bhutan: could not be confirmed and has changed) -> N6; 27 (where yak-cattle
hybridisation is 'predominantly' practised: hybrids are found in almost all of Bhutan's yak areas, so the key is not certain) -> N7.
Fix: MCQ 28 stem 'The Livestock legislation in Bhutan comprises of:' -> 'In 2012, the livestock legislation in Bhutan comprised:'
(the 2008 Rules were later replaced by the Livestock Rules and Regulations of Bhutan 2017).
Checked on the web: MCQ 2 - Bhutan's 2012 ban on battery cages was announced as an animal-welfare measure (The Poultry Site, 'Bhutan
Bans Extreme Confinement Cages for Layers', https://www.thepoultrysite.com/news/2012/08/bhutan-bans-extreme-confinement-cages-for-layers).
MCQ 28 - Livestock Rules and Regulations of Bhutan 2008 were made under the Livestock Act of Bhutan 2001 (UNEP LEAP,
https://leap.unep.org/en/countries/bt/national-legislation/livestock-rules-and-regulations-bhutan-2008). N1 - Yuta make up about 97%
of Bhutan's horses (Bhutan Journal of Animal Science, 'Morphological diversity of principal horse (Equus caballus) populations of
Bhutan', https://ojs.moal.gov.bt/index.php/bjas/article/view/230). N7 - F1 male yak-cattle hybrids (zo) are sterile, females (zom)
fertile (Indian Journal of Animal Sciences, https://epubs.icar.org.in/index.php/IJAnS/article/download/45405/19704/108285).
Short answers (re-marked 5 -> 6: each printed part 2.5 -> 3): 1 non-food functions of livestock; 2 poultry sector progress 2009-2011;
3 public-private partnership in livestock; 4 subsistence mixed farming and livestock industrialisation. Two NEW short answers (marked
new) make six: 5 clean milk production, 6 making silage.
Long answers (the two cases, re-grouped into four of 20): 1 = Case 1 a, b (10 + 10, as printed); 2 = Case 1 c, d (printed 10 + 20,
re-marked 8 + 12); 3 = Case 2 a, b (10 + 10, as printed); 4 = Case 2 c, d (printed 10 + 20, re-marked 8 + 12). Case wording kept
(written for 2012: the 11th FYP was then being drafted).
FLAGGED for an expert: short answer 2 (drivers of poultry growth 2009-2011 given in general terms), long answers 1-2 (feed and fodder
programmes in general terms), long answers 3-4 (10th/ 11th FYP planning differences, core areas and the Department's institutions
as of 2012 given from general knowledge - check names of centres and the planning approach).
Figures: none.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Animal Science): BCSE 2012, batch 1"
GROUP_TAG = "animalsci2012"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "animal-science"
ADDS_TO_PAPER = True  # 2025 is the latest Animal Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2012 Main Examination, Technical Paper III, Animal Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Animal Science"

_M = [
    (1, "The technology that the Department of Livestock is currently promoting to optimize the use of livestock waste, minimize green house gas emission and generate energy is:", ["Solar power", "Biogas", "Wind mill", "Biomass"]),
    (2, "In July 2012, the Ministry of Agriculture and Forests has issued an executive order prohibiting battery cage poultry rearing in Bhutan because:", ["It is an unknown technology in Bhutan", "It is not acceptable in terms of animal welfare", "It is difficult to implement bio-security measures", "It reduces egg and chicken production"]),
    (3, "The principle exotic dairy cattle breeds promoted in Bhutan are:", ["Mithun and Jaba", "Holstein Friesian and Tarentaise", "Jersey and Brown Swiss", "Sahiwal and Red Sindhi"]),
    (4, "One of following breed of horse was imported to Bhutan for coronation ceremony in 2008:", ["Spiti", "Hequ", "Thoroughbred", "Haflinger"]),
    (5, "The current brown egg layer poultry breed in Bhutan is:", ["White leghorn", "Hyline", "Australop", "Plymouth Rock"]),
    (6, "Which of the following specific poultry was recently introduced to Bhutan from Thailand:", ["Duck", "Rhode Island Red", "White Leghorn", "Turkey"]),
    (7, "Swine flu (H1N1) is spread through:", ["Eating of un-cooked pork", "Respiratory air droplets", "Blood transmission", "Biting of fleas"]),
    (8, "An exotic bee species reared for honey production by the Bee Keepers Association of Bhutan based in Bumthang is:", ["Apis cerena", "Apis mellifera", "Apis dorsata", "Apis laboriosa"]),
    (10, "Under which of the following systems is the Department of Livestock planning to introduce payment for environmental services (PES) in Bhutan:", ["High altitude rangelands systems", "Integrated crop-livestock systems", "Fodder in integrated systems", "Agro-forestry systems"]),
    (11, "A popular fodder tree grown by the Bhutanese farmers near their houses, along the fences and border of crop land in the subtropical belts of Bhutan is:", ["Willow tree", "Leucaena leucocephala", "Ficus roxburghi", "Oak tree"]),
    (15, "An average gestation period and lactation length of a cow is:", ["200 days and 300 days", "285 days and 305 days", "350 days and 280 days", "400 days and 500 days"]),
    (16, "An incubation period of chicken is:", ["18 days", "21 days", "25 days", "28 days"]),
    (18, "The exotic pig breeds currently used for pig production in Bhutan are:", ["Tamworth, Pietrain and Hereford", "Large black, Saddle back and Duroc", "Hampshire, Meishan and Landrace", "Berkshire, Cantonese and Chester White"]),
    (19, "The main justification for conservation of indigenous domestic animal genetic resources in Bhutan is:", ["They are high producers", "They are adapted to local climate and requires low input", "They are highly preferred by farmers", "They are expensive"]),
    (21, "Milk Fat (%) in yak and buffalo is:", ["Lower than Jersey and Brown Swiss", "Higher than Jersey and Brown Swiss", "Same as Jersey and Brown Swiss", "None of the above"]),
    (22, "One of the following bovine species is typically a shy-breeder:", ["Buffalo", "Mithun", "Jersey", "Yak"]),
    (24, "The main ingredients for energy and protein sources in the cattle and poultry concentrate feed are:", ["Barley and Kidney beans", "Maize and Soyabean", "Paddy and Green pea", "Buckwheat and Lentils"]),
    (25, "One of the following cattle breed has the largest milk production. Few cows of this breed are already being introduced to Bhutan by semi-commercial dairy farmers:", ["Guernsey", "Holstein Friesian", "Hereford", "Milking Shorthorn"]),
    (26, "The Livestock Department is careful in encouraging large scale goat farming under free grazing system as:", ["Goat farming is not economically viable", "Goat are browsers and impacts plant regeneration", "Goat is very expensive", "Goat has long gestation period"]),
    (27, "Hybridization of yak and cattle to produce Zo and Zom is predominantly practiced by:", ["Herders of Merak and Sakteng in Tashigang", "Herders of Dagala in Thimphu", "Herders of Soey-Yaktsa and Nubri in Paro", "Herders of Haatoe, Haa"]),
    (28, "The Livestock legislation in Bhutan comprises of:", ["Draft Pasture Policy 1985 and Draft Breeding Policy 1995", "Livestock Act of Bhutan 2001 and Livestock Rules & Regulation 2008", "Forest and Nature Conservation Act 1995", "Cooperatives Act 2001"]),
    (29, "The most important indigenous cattle in Bhutan is:", ["Mithun hybrids", "Nublang", "Jaba", "Goleng"]),
]
import json as _json
MCQ = _json.dumps([{"n": n, "stem": s, "opts": o} for n, s, o in _M])
KEY = {
    1: ("b", "Biogas plants digest dung and other livestock waste without air, producing methane for cooking and lighting (cutting greenhouse gas emissions) and slurry as manure."),
    2: ("b", "The ban on battery cages was announced as an animal-welfare measure: hens must not be kept continuously in cages so small that they cannot stretch or behave naturally."),
    3: ("c", "Jersey and Brown Swiss are the main exotic dairy breeds used in Bhutan's crossbreeding programme; Mithun and Jaba (Siri) are local, Tarentaise and the Indian zebu breeds are not promoted."),
    7: ("b", "Swine flu (pandemic H1N1, 2009) spreads from person to person by respiratory droplets; it is not caught by eating properly handled pork."),
    8: ("b", "Apis mellifera, the European honey bee, is the exotic species; Apis cerana, A. dorsata and A. laboriosa are native Asian bees."),
    15: ("b", "A cow carries her calf for about 280-285 days, and a standard lactation is 305 days."),
    16: ("b", "Chicken eggs hatch after about 21 days of incubation (duck about 28 days)."),
    19: ("b", "Indigenous breeds are adapted to the local climate, terrain, feed and diseases and need few inputs, and they hold unique genes; they are not high producers."),
    21: ("b", "Yak milk (about 6-7% fat) and buffalo milk (about 7%) are richer in fat than Jersey (about 5%) and Brown Swiss (about 4%) milk."),
    22: ("a", "The buffalo is the classic 'shy breeder': its heat signs are weak or silent (especially in hot seasons), so heat is often missed."),
    24: ("b", "Maize is the main energy source and soybean (meal) the main protein source in cattle and poultry concentrates."),
    25: ("b", "Holstein Friesian is the highest-yielding dairy breed in the world; Guernsey and Milking Shorthorn yield less and Hereford is a beef breed."),
    26: ("b", "Goats browse shrubs and tree seedlings, so large free-grazing flocks can damage forest regeneration."),
    28: ("b", "The Livestock Act of Bhutan 2001 and the Livestock Rules and Regulations of Bhutan 2008 made under it (the 2008 Rules were later replaced by the 2017 Rules); the others are draft policies or other sectors' laws."),
    29: ("b", "Nublang (Siri) is Bhutan's main indigenous cattle breed, kept across the country and conserved as a national breed."),
}
FIX = {28: {"stem": "In 2012, the livestock legislation in Bhutan comprised:"}}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "Which local horse type makes up the great majority (about 97%) of Bhutan's horse population?", ["Yuta", "Haflinger", "Spiti", "Thoroughbred"], "a",
            "Studies of Bhutan's horses found Yuta to be about 97% of the population; Boeta, Sharta and Haflinger crosses make up the rest. Spiti and Haflinger were introduced breeds."),
    new_mcq(2, T, "Which of the following is a dual-purpose (eggs and meat) breed of chicken that lays brown eggs?", ["Rhode Island Red", "White Leghorn", "Cobb 500", "Ross 308"], "a",
            "Rhode Island Red is a dual-purpose breed that lays brown eggs; White Leghorn is a white-egg layer and Cobb 500 and Ross 308 are broiler strains."),
    new_mcq(3, T, "Khaki Campbell, a breed known for high egg production, is a breed of", ["Duck", "Turkey", "Quail", "Goose"], "a",
            "Khaki Campbell is an egg-laying duck breed developed in England; it can lay about 250-300 eggs a year."),
    new_mcq(4, T, "Payment for environmental services (PES) is a scheme in which", ["Users of an ecosystem service (such as clean water) pay the land managers who protect it", "Farmers pay a tax for using pastures", "The government fines herders for overgrazing", "Tourists pay entry fees to national parks only"], "a",
            "In PES, beneficiaries of a service (downstream water users, hydropower plants) pay upstream land users (herders, community forests) to manage land so the service continues."),
    new_mcq(5, T, "Leucaena leucocephala leaves should form only a limited part of a ruminant's diet because they contain the toxic amino acid", ["Mimosine", "Gossypol", "Ricin", "Solanine"], "a",
            "Mimosine in Leucaena can cause hair loss, goitre and poor growth if fed in large amounts (usually above about 30% of the diet) to animals without adapted rumen bacteria."),
    new_mcq(6, T, "Which exotic pig breed is black with a white belt around the shoulders and front legs, and has erect ears?", ["Hampshire", "Large White", "Landrace", "Duroc"], "a",
            "The Hampshire is a black breed with a white belt and erect ears; Large White and Landrace are white and the Duroc is red."),
    new_mcq(7, T, "In first-cross (F1) hybrids of yak and cattle, the males (zo) are usually", ["Sterile, but the females (zom) are fertile", "Fertile, and the females are sterile", "Both fertile", "Both sterile"], "a",
            "F1 yak-cattle males are sterile and used as pack and draught animals; F1 females (zom) are fertile and give more milk than yaks."),
]
SA = [
    ("""Livestock has multiple functions under the mixed crop-livestock farming systems. However the development focus so far in Bhutan has been for the direct livestock products such as dairy, egg, meat etc.; while the non-food functions has not received priority attention.
a) Elaborate on the non-food functions of livestock in Bhutan. (3 marks)
b) Suggest strategies to mainstream and promote development of non-food functions of livestock in Bhutan. (3 marks)""",
     [("a) Any six, 0.5 each: draught power (ploughing, threshing); manure for crop fertility (and fuel/ biogas); transport and pack animals (horses, mules, yaks, zo) where there are no roads; savings, insurance and asset (sold in need), collateral; social, cultural and religious roles (dowry, festivals, offerings, tshethar, status); fibre, hair, hides and wool (yak-hair tents, textiles); recycling crop residues and kitchen waste; tourism (trekking, pony hire)", 3),
      ("b) Any six, 0.5 each: recognise and value non-food functions in policy and plans; promote manure management, composting and biogas linked to organic farming; improve pack and draught animals (horse/ mule breeding, harnesses) and services along trekking routes; develop yak fibre, hair and hide products and handicrafts; livestock insurance and credit; research and data on their value; extension and training; link with tourism (farm stays, pony trekking); incentives to farmers", 3)],
     """a) Non-food functions: (1) draught power - oxen and buffalo plough fields and thresh grain on terraces where machines cannot go; (2) manure - dung and urine mixed with leaf litter are the main source of soil fertility, and dung is used for biogas or fuel; (3) transport - horses, mules, yaks and zo carry goods and people to roadless villages, highland camps and army posts; (4) a living bank - animals are savings and insurance that can be sold in emergencies, and show social status; (5) social, cultural and religious roles - dowry, festivals, offerings and life release (tshethar); (6) fibre and hides - yak hair for tents, ropes and textiles, sheep wool, hides and horns; (7) recycling crop residues and household waste into manure; (8) tourism - pack ponies and horses for trekking.
b) Strategies: (1) recognise these functions in livestock policy, plans and valuation, not only milk, meat and eggs; (2) promote manure management, composting, vermicompost and biogas linked to organic farming; (3) improve pack and draught animals - horse and mule breeding, better harnesses and animal welfare - and organise pony services for trekking; (4) develop value chains for yak hair, wool and hides (weaving, handicrafts); (5) offer livestock insurance and credit; (6) research and record their economic value; (7) train extension staff and farmers and link with tourism and agriculture programmes."""),
    ("""Poultry sector in Bhutan saw significant progress over the last four years (2009 to 2011).
a) What were the main drivers for the success of poultry enterprise in recent years? (3 marks)
b) What are key challenges for up-scaling further poultry production and suggest measures to address these challenges? (3 marks)""",
     [("a) Any six, 0.5 each: government support - supply of improved day-old chicks/ point-of-lay pullets, subsidies on housing materials, equipment and feed; national poultry breeding farms/ hatcheries; strong and growing market demand for eggs (and meat) and good prices; quick returns and short cycle, small land needed; road access and marketing; extension, training and veterinary services; private feed supply; group/ cooperative farming; import substitution policy", 3),
      ("b) Challenges with measures (any three pairs, 1 each): high cost of and dependence on imported feed -> local feed milling using maize/ soybean, PPP; disease outbreaks (avian influenza, Newcastle) -> biosecurity, vaccination, surveillance; religious sentiment against slaughter -> focus on layers, awareness, private sector for broilers; competition from cheap imports and seasonal gluts -> marketing, cold storage, egg grading, institutional buyers; supply of chicks -> more hatcheries/ parent stock; waste management -> composting, biogas", 3)],
     """a) Drivers of success: (1) government support - supply of improved day-old chicks and point-of-lay pullets from national poultry farms and hatcheries, and subsidies for housing materials, equipment and feed in the early stages; (2) strong and growing demand for eggs (and chicken), with good prices, as incomes and towns grew; (3) poultry gives quick returns from little land and small investment, suiting smallholders, youth and women; (4) better roads and market access; (5) training, extension and veterinary services; (6) commercial feed made available through private suppliers; (7) group and cooperative farming and the government's aim to cut imports.
b) Challenges and measures: (1) feed is costly and mostly imported -> promote local feed milling using maize and soybean grown in Bhutan, and public-private partnership in feed; (2) disease outbreaks such as avian influenza and Newcastle disease -> farm biosecurity, vaccination, surveillance and compensation; (3) religious sentiment against killing animals limits broiler production -> concentrate on layers, encourage private broiler units with proper slaughter facilities and raise awareness; (4) competition from cheap imports and price falls in surplus seasons -> egg grading, cold storage, marketing through cooperatives and contracts with schools and institutions; (5) limited supply of day-old chicks -> more parent-stock farms and private hatcheries; (6) manure and waste -> composting and biogas.""",
     ["Drivers of poultry growth in 2009-2011 are given in general terms: a livestock officer should check them."]),
    ("""One of the core policy objectives of the Department of Livestock is to promote Public Private Partnership (PPP) in the livestock sector development in Bhutan.
a) Elaborate possible areas for engaging or inviting private sector in the livestock development. (3 marks)
b) What immediate strategies are required to promote PPP in livestock sector? (3 marks)""",
     [("a) Any six, 0.5 each: feed milling and fodder seed production; hatcheries, parent stock and breeding farms (poultry, pigs, fish); input supply - veterinary medicines, vaccines, equipment; dairy processing and milk collection; meat processing, abattoirs and cold chain; marketing and export; AI and private veterinary services; leasing and running government farms; livestock insurance and credit", 3),
      ("b) Any six, 0.5 each: a clear PPP policy, guidelines and legal framework; incentives (tax holidays, duty exemptions, land lease, soft loans); lease or hand over government farms and facilities; clear contracts with shared risks and roles; simple licensing and quick approvals; capacity building and technical support; market information and buy-back/ assured markets; involve cooperatives and farmer groups; monitoring and quality standards", 3)],
     """a) Areas for the private sector: (1) feed milling and fodder seed production; (2) hatcheries and parent-stock farms for poultry, piglet production units and fish seed; (3) supply of veterinary medicines, vaccines, equipment and AI services, and private veterinary practice; (4) milk collection, chilling and dairy processing; (5) abattoirs, meat processing and cold chains; (6) marketing, retail and export of livestock products; (7) running or leasing government farms and centres; (8) livestock insurance and credit.
b) Immediate strategies: (1) frame a clear PPP policy, guidelines and legal framework that set roles, risk-sharing and contracts; (2) give incentives - tax holidays, duty exemptions on equipment, land lease and soft loans; (3) lease out under-used government farms and facilities to private operators; (4) simplify licensing and approval procedures; (5) provide technical support, training and market information; (6) assure markets through buy-back arrangements and institutional buyers; (7) involve farmer groups and cooperatives; (8) set quality standards and monitor performance."""),
    ("""Bhutanese livestock farming is characterized by subsistence crop-livestock-forestry integrated systems.
a) Elaborate some of the advantages and disadvantages of subsistence mixed crop-livestock systems. (3 marks)
b) What could be some of the negative implications of promoting large scale livestock industrialization in Bhutan? (3 marks)""",
     [("a) Advantages (any three, 0.5 each): recycling of nutrients (manure for crops, crop residues for animals), draught power, diversified food and income and lower risk, low external inputs, environmentally sustainable, food security. Disadvantages (any three, 0.5 each): low productivity and income, small herds of low-yielding animals, labour intensive, little surplus for market, slow adoption of technology, pressure on forests through grazing and leaf litter collection", 3),
      ("b) Any six, 0.5 each: pollution of water and air from large amounts of waste; disease outbreaks and zoonoses, antimicrobial resistance; dependence on imported feed and genetics; displacement of smallholders, inequality; loss of indigenous breeds; animal welfare concerns; conflict with religious and cultural values; land and environmental degradation; market and price risks, debt", 3)],
     """a) Advantages: (1) nutrients are recycled - manure feeds the crops and crop residues and by-products feed the animals; (2) animals give draught power and transport; (3) several crops and animal species give diverse food and income, spreading risk and supporting household food security; (4) few purchased inputs are needed, so the system is low-cost and environmentally sustainable.
Disadvantages: (1) productivity and incomes are low, with many low-yielding animals; (2) it is labour intensive; (3) little surplus is produced for the market, so commercial opportunities are missed; (4) new technology is adopted slowly; (5) grazing and leaf-litter collection put pressure on forests.
b) Negative implications of large-scale industrialisation: (1) large amounts of manure and wastewater pollute rivers, soil and air (smell, greenhouse gases); (2) high animal densities raise the risk of disease outbreaks and zoonoses (e.g. avian influenza) and of antimicrobial resistance from heavy antibiotic use; (3) dependence on imported feed and breeding stock; (4) small farmers may be pushed out, increasing inequality; (5) indigenous breeds are replaced and genetic diversity lost; (6) animal welfare concerns and conflict with Buddhist values about killing animals; (7) market and price risks and debt for investors."""),
]
Q += [saq(i + 1, T, s, kp, m, marks=6, issues=(iss[0] if iss else ())) for i, (s, kp, m, *iss) in enumerate(SA)]
NEW_SAQ = [
    saq(5, T, """Clean milk production is important for consumers' health and for the price the farmer receives.
a) What is clean milk? (2 marks)
b) List four practices a dairy farmer should follow to produce clean milk. (4 marks)""",
        [("a) Milk from healthy animals, drawn and handled hygienically, with normal composition and flavour, a low bacterial count and free from dirt, disease organisms, antibiotic/ drug residues and adulterants", 2),
         ("b) Any four, 1 each: healthy cows (test/ treat mastitis, withhold milk during drug withdrawal periods); clean shed and milking area; wash and dry the udder and teats, strip foremilk; milker clean, healthy, with washed hands and trimmed nails; full-hand milking quickly and completely; clean, smooth (stainless steel/ aluminium) utensils, washed and sun-dried; strain and cool milk quickly (below about 4-5 C) and deliver quickly; teat dip after milking", 4)],
        """a) Clean milk is milk drawn from healthy animals and collected and handled hygienically, so that it has its normal composition and flavour, a low bacterial count, and is free from dirt, harmful organisms, drug residues and adulterants.
b) (1) Keep cows healthy - check for mastitis and do not sell milk from treated cows during the drug withdrawal period. (2) Keep the shed and milking place clean and dry, and milk away from dust and feeding. (3) Wash and dry the udder and teats before milking and discard the first squirts of milk; dip teats after milking. (4) The milker must be healthy and clean, with washed hands and short nails, and use full-hand milking. (5) Use clean, smooth, seamless stainless steel or aluminium utensils, washed and sun-dried after use. (6) Strain the milk, cool it quickly to below about 4-5 C and take it to the collection centre without delay."""),
    saq(6, T, """Silage making helps dairy farmers feed their animals during the lean winter season.
a) Name two crops suitable for silage making in Bhutan. (2 marks)
b) Describe the main steps in making good silage. (4 marks)""",
        [("a) Any two, 1 each: maize, sorghum, oats, Napier/ hybrid Napier, mixed grasses, ryegrass (legumes mixed with grass)", 2),
         ("b) Four steps, 1 each: harvest at the right stage (maize at milk-dough stage, grasses at early flowering; about 30-35% dry matter, wilt if too wet); chop into short pieces (2-3 cm); fill the pit/ bag quickly in layers and compact well to remove air (add molasses if low in sugar); seal airtight with plastic and weight it down; leave to ferment for about 3-6 weeks, then open one face and feed, resealing each time", 4)],
        """a) Maize and oats (also sorghum, Napier/ hybrid Napier and mixed grasses).
b) (1) Harvest the crop at the right stage - maize at the milk-dough stage, grasses and oats at early flowering - when it has about 30-35% dry matter; wilt very wet material for a few hours. (2) Chop it into short pieces of about 2-3 cm so that it packs tightly. (3) Fill the silo pit, trench or silage bag quickly, layer by layer, compacting each layer by trampling to squeeze out air; add molasses to crops low in sugar. (4) Seal it airtight with a plastic sheet and weight it down with soil or tyres, so the lactic acid bacteria can ferment without air. After about 3-6 weeks the silage is ready; open one end, take out the daily amount and reseal to prevent spoilage."""),
]
for q in NEW_SAQ:
    q["new"] = True; q["real"] = False; q["marks"] = 6
Q += NEW_SAQ
C1 = ("Inadequate feed and fodder is one of the biggest constraints in increasing livestock productivity in Bhutan. The Department of Livestock has "
      "been instructed to achieve self-sufficiency in feed and fodder during the 11th fyp. As a senior livestock officer responsible for the overall "
      "livestock development programme; provide your analysis of the current situation and responses in the following areas:\n")
C2 = ("We have shouldered various official responsibilities under the Department of Livestock for the last 10 to 15 years. We have seen through the "
      "planning process, implementation and gained substantial experiences during the 9th and 10th fyp programmes. The 11th fyp for the livestock "
      "sector has just been drafted. All of us have participated actively in the planning process. As most of you will be the major actors in the "
      "implementation of the 11th fyp livestock plan, provide your answers to the following questions.\n")
FEED = ["Feed and fodder programmes and institutions are described in general terms: a livestock officer should check them."]
FYP = ["The 10th/ 11th FYP planning approach, core areas and the Department of Livestock's institutions (as of 2012) are given from general knowledge: a livestock officer should check names and details."]
LA = [
    (C1 + "a) What are current practices advocated for feed and fodder development in Bhutan? (10 marks)\n"
     "b) What are the major limitations to feed and fodder development in Bhutan? (10 marks)",
     [("a) Practices (any five, 2 each): improved temperate pasture (ryegrass, cocksfoot, tall fescue, white clover) and subtropical pasture (Napier/ hybrid Napier, Congo signal, Ruzi, desmodium, stylo); winter fodder (oats, fodder maize, turnip); fodder trees and hedgerows; hay and silage making; crop residue use and urea/ urea-molasses treatment of straw, mineral blocks; fodder seed production and distribution (seed farms, farmer groups); pasture rehabilitation, rotational grazing and tsamdro management; concentrate feed and feed mills; training and demonstrations", 10),
      ("b) Limitations (any five, 2 each): scarce flat land and steep terrain, land used for food crops; small, fragmented holdings; tenure of community grazing land (tsamdro, sokshing), free grazing and forest grazing; long winter feed gap; shortage and cost of fodder seed; high cost and import dependence of concentrates and ingredients; labour shortage; weak extension, research and mechanisation; wildlife damage; climate (frost, drought), poor maintenance of pastures; low adoption by farmers", 10)],
     """a) Practices advocated: (1) improved temperate pastures with Italian and perennial ryegrass, cocksfoot, tall fescue and white clover, and subtropical pastures with Napier/ hybrid Napier, Congo signal, Ruzi grass, desmodium and stylo; (2) winter fodder crops such as oats, fodder maize and turnip, often in rotation after rice or potato; (3) planting fodder trees and shrubs on field borders, terrace risers and hedgerows; (4) conservation of surplus fodder as hay and silage; (5) better use of crop residues - urea or urea-molasses treatment of straw, urea-molasses mineral blocks; (6) fodder seed production through government seed farms and contract farmer groups; (7) rehabilitation of degraded pastures and better grazing management (rotational grazing, reseeding of tsamdro); (8) supply of concentrate feed through feed mills and dealers; (9) training, demonstrations and supply of seeds and planting materials.
b) Limitations: (1) little flat land, steep terrain and small fragmented holdings - farmers give priority to food crops; (2) community grazing lands (tsamdro) and forest grazing have unclear user rights and are overgrazed; (3) a long winter feed gap when grass is dormant; (4) shortage and high cost of quality fodder seed and planting material; (5) concentrate feed and ingredients are mostly imported and costly; (6) shortage of farm labour, few machines for hay and silage making; (7) limited research, extension staff and farmer adoption, poor pasture maintenance; (8) frost, drought and climate variability; (9) damage by wild animals.""",
     FEED),
    (C1 + "a) What major policy and institutional reforms are required for up-scaling feed and fodder development in Bhutan? (8 marks)\n"
     "b) What new technical options and innovations would you recommend to achieve feed and fodder self-sufficiency in the next five years? (12 marks)",
     [("a) Reforms (any four, 2 each): clear feed and fodder policy/ strategy with targets; secure tenure and lease of tsamdro and fallow land for fodder (land policy reform); feed quality standards and regulation; incentives and PPP for feed mills and fodder seed enterprises; strengthen the animal nutrition institution, research and extension; fodder seed certification; credit and insurance; coordination with agriculture and forestry (agro-forestry, forest grazing rules)", 8),
      ("b) Options (any six, 2 each): high-yielding fodder varieties (hybrid Napier, improved oats); silage (bag silage) and hay making with small machines; total mixed rations and feed blocks; local feed mills using Bhutanese maize/ soybean and by-products; fodder banks and fodder trees/ agro-forestry, using fallow land; intercropping legumes with crops; urea-molasses treatment, mineral blocks; hydroponic fodder for small herds; irrigation of pastures; community fodder groups and markets; ICT/ GIS for pasture planning", 12)],
     """a) Policy and institutional reforms: (1) a national feed and fodder policy/ strategy with clear self-sufficiency targets, budget and responsibilities; (2) land reform - secure user rights and long-term lease of tsamdro, government land and fallow farmland for fodder production; (3) feed quality standards and regulation of commercial feed; (4) incentives and public-private partnership for feed mills, fodder seed enterprises and silage makers; (5) strengthen the animal nutrition centre, research, fodder seed certification and extension at dzongkhag and gewog levels; (6) credit and insurance for fodder enterprises; (7) coordination with agriculture and forestry departments on crop residues, agro-forestry and forest grazing rules.
b) Technical options and innovations: (1) high-yielding, climate-suited fodder varieties - hybrid Napier, improved oats, legumes - with good seed and cutting supply; (2) silage making (including bag silage) and hay making with small choppers and balers, to close the winter gap; (3) total mixed rations and feed blocks; (4) local feed mills using Bhutanese maize, soybean, rice bran and brewery by-products to replace imports; (5) fodder banks, fodder trees and agro-forestry on terrace risers and fallow land; (6) intercropping and relay cropping of fodder legumes with cereals; (7) urea-molasses straw treatment and mineral supplements; (8) hydroponic fodder for small intensive units; (9) irrigation and fertilisation of improved pastures and rotational grazing; (10) community fodder groups and fodder markets; (11) GIS and mobile tools to map and plan pastures. Together these can raise fodder supply quickly while reducing imports of concentrates.""",
     FEED),
    (C2 + "a) What difference have you observed in the preparation of livestock plans between the 10th fyp and the 11th fyp? (10 marks)\n"
     "b) What are the core areas for livestock development in the 11th fyp? (10 marks)",
     [("a) Differences (any five, 2 each): 11th FYP used results-based planning with key result areas, key performance indicators, baselines and targets linked to national key result areas (more than the activity-based 10th FYP); more participatory and bottom-up (gewog and dzongkhag plans, consultations); clearer division of central and local government roles, with formula-based annual grants to local governments; stronger focus on commercialisation, import substitution and self-reliance (the 11th FYP theme 'self-reliance and inclusive green socio-economic development'); monitoring and evaluation framework; integration of cross-cutting issues (gender, environment, climate, poverty)", 10),
      ("b) Core areas (any five, 2 each): increasing production of milk, meat, eggs and fish towards self-sufficiency/ import substitution; breed improvement and breeding services; feed and fodder development; animal health, disease control and biosecurity; marketing, processing and value chains (cooperatives, PPP); commercialisation and rural income/ employment; conservation of indigenous breeds and highland (yak) development; capacity and research", 10)],
     """a) Differences between the 10th and 11th FYP planning: (1) the 11th FYP used results-based planning - key result areas, key performance indicators, baselines and targets linked to the national key result areas - while earlier plans were more activity- and project-based; (2) it was more participatory and bottom-up, with gewog and dzongkhag consultations and plans prepared by local governments; (3) roles of central agencies and local governments were clearer, with local governments receiving formula-based annual grants for their own activities; (4) the focus moved from production support and poverty reduction (10th FYP) to commercialisation, import substitution and self-reliance, under the 11th FYP theme 'self-reliance and inclusive green socio-economic development'; (5) a stronger monitoring and evaluation framework with annual performance agreements; (6) cross-cutting issues - gender, environment, climate change and poverty - were built in.
b) Core areas in the 11th FYP: (1) raising production of milk, meat, eggs and fish to move towards self-sufficiency and cut imports; (2) breed improvement - AI, supply of improved breeding stock, conservation of indigenous breeds; (3) feed and fodder development; (4) animal health - disease prevention and control, biosecurity, zoonoses, veterinary public health; (5) marketing, processing and value chains through farmer groups, cooperatives and private investment; (6) commercialisation for rural income and employment, including youth; (7) highland and yak development; (8) research, extension and staff capacity.""",
     FYP),
    (C2 + "a) Describe institutional arrangements under the Department of Livestock for 11th fyp implementation. (8 marks)\n"
     "b) What is your vision for livestock development over the next 10 years and what should be the priority livestock policy objectives to achieve the vision? (12 marks)",
     [("a) Arrangements (any four, 2 each): Department headquarters with divisions (animal health, livestock production) for policy, planning and monitoring; national commodity and service centres (dairy, poultry, piggery, animal nutrition, aquaculture, highland/ yak, animal health/ veterinary hospital, livestock breeding); regional livestock development centres for regional support and laboratories; dzongkhag livestock sectors and gewog livestock extension centres implementing local plans; links with BAFRA (regulation), research, cooperatives and the private sector", 8),
      ("b) A clear vision (e.g. a commercial, productive, sustainable livestock sector that ensures self-sufficiency in livestock products and better rural livelihoods) (2) and priority objectives (any five, 2 each): self-sufficiency/ import substitution in milk, meat, eggs and fish; commercialisation and value chains; animal health and biosecurity; feed and fodder self-sufficiency; breed improvement with conservation of indigenous breeds; private sector/ PPP and cooperatives; sustainable, climate-smart and welfare-friendly production; youth employment and rural incomes", 12)],
     """a) Institutional arrangements (as in 2012): (1) the Department of Livestock headquarters in Thimphu, with divisions for animal health and livestock production, sets policy, plans, budgets and monitors results; (2) national centres lead commodity and service programmes - for dairy, poultry, piggery, animal nutrition, aquaculture, highland (yak) development, livestock breeding and animal health/ the national veterinary hospital - producing breeding stock and technologies; (3) regional livestock development centres support dzongkhags in each region with veterinary laboratories, disease investigation and technical backstopping; (4) dzongkhag livestock sectors and gewog livestock extension centres carry out the local plans with farmers; (5) the Department works with BAFRA (regulation, quarantine, food safety), research centres, cooperatives, farmer groups and the private sector, and reports on annual performance targets.
b) Vision: a productive, commercial and sustainable livestock sector that meets the nation's needs for milk, meat, eggs and fish, raises rural incomes and employment, and conserves the environment and indigenous breeds.
Priority policy objectives: (1) self-sufficiency and import substitution in livestock products; (2) commercialisation - organised farmer groups, cooperatives, processing and marketing value chains; (3) feed and fodder self-sufficiency with local feed industries; (4) breed improvement, with protection of indigenous breeds and highland (yak) systems; (5) animal health and biosecurity - control of transboundary and zoonotic diseases, veterinary public health; (6) private sector participation and public-private partnership; (7) sustainable, climate-smart and animal-welfare-friendly production in line with GNH; (8) youth employment, research and human resource development.""",
     FYP),
]
for i, (s, kp, mod, iss) in enumerate(LA):
    Q.append(dict(key=f"L{i + 1}", real=True, type="long_answer", marks=20, topic=T, stem=s, key_points=kp, model=mod, issues=list(iss)))
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions (answer any 5 of 6)", "type": "short_answer", "count": 6, "marks_each": 6, "answer_any": 5},
    {"title": "Section B: Long answer questions (answer any 2 of 4)", "type": "long_answer", "count": 4, "marks_each": 20, "answer_any": 2},
]
