"""ME Technical Paper III (Subject Specialisation Paper), Agriculture, BCSE 2010 - real paper (RCSC PDF with a text layer; exam
held 24 November 2010; the cover states eight pages and all eight are present). Questions were taken from the text layer and
checked against the page images. There are no figures.
Standard pattern, same as the 2024 Agriculture paper (the latest): 30 MCQs, 4 short answers x 5, two 50-mark cases (answer one).
Layout as printed: 30 MCQ x 1, 4 short answers x 5, Section B Case study 1 or Case study 2 x 50 - already the latest layout.
Re-layout: short answers 1 and 2 printed the choices as a) to d); they are written inline in the stem (the builder would split
a) to d) into separate parts). Each short answer is one 5-mark question (no marks per part were printed). Case study 1 is one
50-mark question, as printed (one ask: continue agriculture-led development or move to a non-agriculture approach, with
justification). Case study 2 printed two asks without marks: 1. what triggered the 2009 changes (20) and 2. agree or disagree,
with reasons (30) = 50.
Repeats (already live for Agriculture; recorded as 2010 appearances, NOT loaded and not padded): MCQ 14 (headquarters of FAO =
live MCQ 'The Headquarter of FAO (Food and Agriculture Organisation) is in:'). Part I therefore has 29 MCQs here.
Kept although similar to a live item: MCQ 6 (harvest index from its formula) differs from the live 'Crop harvest index is defined
as'; MCQ 12 (which does NOT cause soil erosion) differs from the live 'How does contour plowing help...'; MCQ 26 and short answer 1
(most elastic demand: milk, salt, pork or sugar) differ from the live elastic-demand figure question (explain with the figure;
give one example) - MCQ 26 and short answer 1 are the same question in the paper itself (MCQ, then with reasons) and both are
kept as printed; short answer 2 (long-term effect of import barriers) differs from the live 'tariff on Indian rice - demand curve'
MCQ; short answer 3 (soil degradation) differs from the live 2011 part 'What is land degradation? (1 mark)'; short answer 4
(advantages of genetically engineered crops) differs from the live GMO items (first GM crop; golden rice; import of GMO true/
false). Case study 1 (agriculture-led or non-agriculture development) differs from the live food-security/ self-sufficiency cases.
Replaced by new MCQs of the same kind (marked new): 3 (share of radiation used in photosynthesis: the option ranges do not match
standard textbook figures, no single defensible key) -> N1; 11 (current Minister of Agriculture and Forests: out of date - the
ministry is now the Ministry of Agriculture and Livestock) -> N2; 15 (per-capita rice consumption range: Bhutan figure could not
be confirmed) -> N3; 16 (how moisture stress affects the cell: cell division, cell expansion and cell mortality are all affected -
more than one defensible answer) -> N4; 19 (percentage of Bhutan under agriculture: 7.8% was the old RNR figure, the 2010 land
cover mapping gave 2.93% and later mapping differs - out of date) -> N5; 21 (number one export crop: changes from year to year
and could not be confirmed for 2010 or now) -> N6; 25 (share of population dependent on agriculture: 2010 figure could not be
confirmed and is out of date) -> N7; 28 (where and when WMO was established: WMO was established in 1950 in Geneva - no
option is correct) -> N8; 30 (theory of natural selection: Darwin and Wallace proposed it jointly in 1858 - two defensible
answers with Wallace listed) -> N9.
Checked on the web: MCQ 9 - the Cooperatives Act of Bhutan 2001 was amended by the Cooperative (Amendment) Act of Bhutan 2009
(UNEP LEAP, 'cooperative amendment act bhutan 2009', https://leap.unep.org/en/countries/bt/national-legislation/cooperative-amendment-act-bhutan-2009).
Fixes (typing/ wording): MCQ 1 'Which is not basic principle of Agronomy ?' -> 'Which is not a basic principle of agronomy?';
MCQ 7 'Effective cause of atmospheric pressure is not' -> 'Which of the following does NOT affect atmospheric pressure?';
MCQ 23 'A )' option label; MCQ 22 'Cordycep' -> 'Cordyceps'; MCQ 29 stem 'with scientific name Pyrus malus' kept (old name of
apple, Malus domestica, noted in the explanation); short answer 1 'Salt,' and 'Sugar.' punctuation.
FLAGGED for an agriculture officer: MCQ 2 (late blight as the most common potato disease in Bhutan - well reported, an officer
should confirm); MCQ 17 (Bangladesh and India as the export markets for Bhutanese oranges - true for 2010 and still the main
markets); MCQ 18 (the printed shares are approximate; the key relies on X-rays/ gamma rays carrying a negligible share of solar
energy); short answer 2 (key 'both price and production increase' - an economist should confirm the intended 'long term'
answer); Case study 2 (history of the 2009 renaming and the Department of Agricultural Marketing and Cooperatives given in general
terms; the ministry was restructured again in 2022 as the Ministry of Agriculture and Livestock).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Agriculture): BCSE 2010, batch 1"
GROUP_TAG = "agri2010"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "agriculture"
ADDS_TO_PAPER = True  # 2024 is the latest Agriculture paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2010 Main Examination, Technical Paper III, Agriculture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Agriculture"

_M = [
    (1, "Which is not a basic principle of agronomy?", ["To select appropriate materials for seed & sowing", "Management of soil and climate", "Appropriate intercropping activities management for crop", "Livestock management for Agriculture"]),
    (2, "The most common disease of Potato crop in Bhutan is:", ["Blast", "Blight", "Nematodes", "Tuber root"]),
    (3, "How much radiation energy percentage radiating on plant used in photosynthesis?", ["0.50% - 2.10%", "0.42%-1.66%", "0.25%-0.30%", "0.16%-0.24%"]),
    (4, "Which of the following elements play an important role in nitrogen metabolism?", ["Iron", "Molybdenum", "Manganese", "Magnesium"]),
    (5, "The X and Y chromosomes in humans are called:", ["multiple alleles.", "polygenic traits.", "sex chromosomes.", "co-dominance."]),
    (6, "Which one of the following can be assessed by using the equation A = Economic Production / Biomass production?", ["Panicle emergence rate", "Rate of flowering", "Harvest Index", "Leaf production rate"]),
    (7, "Which of the following does NOT affect atmospheric pressure?", ["Temperature", "Altitude from the sea level", "Rotation of earth", "Soil erosion"]),
    (8, "Which pair of chromosomes would produce a male offspring?", ["XX", "XY", "XO", "AB"]),
    (9, "The Cooperative Act of Bhutan 2001 was amended in which of the following year", ["2010", "2005", "2007", "2009"]),
    (10, "Genetics is:", ["a study of pea plants", "a study of heredity", "a phenotype of an organism", "a characteristic that can be passed on"]),
    (11, "Who among the following is the current Minister incharge of the Ministry of Agriculture and Forests?", ["Lyonpo Pema Gyeltshen", "Lyonpo Pema Gyamtsho", "Lyonpo Pema Gyatsho", "Lyonpo Pemba Gyamtsho"]),
    (12, "Which one of the following does not cause soil erosion?", ["Monoculture and the use of fertilizer", "Contour ploughing", "Removal of hedgerows", "Overgrazing by animals"]),
    (13, "During his experiments, Mendel found that:", ["all traits do not blend", "in the first generation all of the offspring showed the dominant trait.", "in the second generation the ratio of purple flowers to white flowers was 3:1.", "All of the above"]),
    (14, "The headquarter of Food and Agriculture Organisation (FAO) of UN is located in one of the following countries. Choose the correct one.", ["USA", "Japan", "Italy", "Philippines"]),
    (15, "Rice is the staple food of Bhutan. Which one of the following ranges contain the per capita rice consumption of Bhutan", ["100 - 150 kg/year", "150 - 200 kg/year", "200 - 250 kg/year", "250 - 300 kg/year"]),
    (16, "How does the moisture stress affect the cell?", ["Affect cell division", "Affect cell expansion", "Cell mortality rate is affected", "No effect on cell"]),
    (17, "Oranges from Bhutan are exported to:", ["Pakistan and India", "India and Nepal", "India & Bangladesh", "India and Sri Lanka"]),
    (18, "Which is not correct in the following (share of the sun's radiant energy)?", ["X-rays and Gamma rays - 9% of energy", "Visible lighting rays - 41% of energy", "Infrared rays - 50% of energy", "Ultraviolet rays - 10% of energy"]),
    (19, "What percentage of Bhutan's area is under agriculture?", ["12.8 %", "7.8 %", "20.0 %", "15.3 %"]),
    (20, "A characteristic that an organism can pass on to its offspring is called a:", ["phenotype", "trait", "genotype", "gene"]),
    (21, "Which among the following is the number one export crop of Bhutan?", ["Potato", "Apple", "Cardamom", "Orange"]),
    (22, "Most valuable Non Timber Forest Product (NTFP) of Bhutan:", ["Cordyceps", "Chirata", "Pipla", "Star anise"]),
    (23, "Which of the following is the least likely reason for using tillage in seedbed preparation?", ["Improvement of the physical condition of the soil", "Incorporation of crop and weed residues", "Elimination of weeds", "Change of soil texture"]),
    (24, "Major nutrients required by crops are:", ["Nitrogen, Zinc and Calcium", "Phosphorus, Zinc & Boron", "Nitrogen, Phosphorus & Potassium", "Potassium, Boron & Nitrogen"]),
    (25, "What percent of Bhutanese population is depended on agriculture?", ["79 %", "59 %", "69 %", "65 %"]),
    (26, "Demand for which of the following product is likely to be the most elastic?", ["Milk", "Salt", "Pork", "Sugar"]),
    (27, "Which is not an inorganic matter?", ["Magnesium", "Iron", "Fat", "Iodine"]),
    (28, "Where and when was World Meteorological Organization established?", ["Washington - 1978", "Rome - 1976", "Geneva - 1978", "New York - 1980"]),
    (29, "The important crop in Bhutan with scientific name Pyrus malus is commonly known as", ["Coffee", "Apple", "Banana", "Sorghum"]),
    (30, "Who propounded the theory of Natural Selection?", ["Darwin", "Lamarck", "Linnaeus", "Wallace"]),
]
import json as _json
MCQ = _json.dumps([{"n": n, "stem": s, "opts": o} for n, s, o in _M])
KEY = {
    1: ("d", "Agronomy deals with crop production and soil management - seed and sowing, soil and climate, cropping systems such as intercropping; livestock management is animal husbandry, not a principle of agronomy."),
    2: ("b", "Late blight (Phytophthora infestans) is the most common and damaging disease of potato in Bhutan's wet monsoon season."),
    4: ("b", "Molybdenum is part of the enzymes nitrate reductase and nitrogenase, so it is essential for nitrate reduction and biological nitrogen fixation."),
    5: ("c", "X and Y determine sex in humans, so they are the sex chromosomes; the other 22 pairs are autosomes."),
    6: ("c", "Harvest index = economic (grain) yield / total biological yield (biomass)."),
    7: ("d", "Atmospheric pressure varies with temperature, altitude and the earth's rotation (pressure belts); soil erosion has no effect on it."),
    8: ("b", "In humans a zygote with one X and one Y chromosome develops into a male; XX gives a female."),
    9: ("d", "The Cooperatives Act of Bhutan 2001 was amended by the Cooperative (Amendment) Act of Bhutan 2009."),
    10: ("b", "Genetics is the study of heredity - how traits are passed from parents to offspring - and of variation."),
    12: ("b", "Contour ploughing (ploughing across the slope) slows runoff and reduces erosion; monoculture, hedgerow removal and overgrazing increase it."),
    13: ("d", "Mendel found that traits do not blend, that the F1 showed the dominant trait and that the F2 gave a 3:1 dominant to recessive ratio (e.g. purple: white flowers)."),
    17: ("c", "Bhutanese mandarin oranges are exported mainly to Bangladesh and India."),
    18: ("a", "X-rays and gamma rays carry a negligible share of the sun's energy reaching the earth; roughly half is infrared, about 40% visible and under 10% ultraviolet."),
    20: ("b", "A trait is a characteristic (such as flower colour) that can be passed from parent to offspring; genes are the units that carry it."),
    22: ("a", "Cordyceps (Ophiocordyceps sinensis, yartsa goenbub) is by far the most valuable NTFP collected in Bhutan's alpine areas."),
    23: ("d", "Tillage improves soil tilth, buries residues and controls weeds, but it cannot change soil texture (the proportions of sand, silt and clay)."),
    24: ("c", "The primary (major) nutrients are nitrogen, phosphorus and potassium; zinc and boron are micronutrients."),
    26: ("c", "Pork is a less essential food with substitutes (other meats), so its demand is most elastic; milk, salt and sugar are necessities with inelastic demand."),
    27: ("c", "Fat is an organic compound (made of carbon, hydrogen and oxygen); magnesium, iron and iodine are inorganic mineral elements."),
    29: ("b", "Pyrus malus is an old scientific name of the apple (now Malus domestica), an important cash crop of Bhutan."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T)
Q += [
    new_mcq(1, T, "The band of light that plants use for photosynthesis (photosynthetically active radiation, PAR) has wavelengths of about", ["400-700 nm", "100-300 nm", "700-1,500 nm", "1,500-3,000 nm"], "a",
            "PAR is the visible band, about 400-700 nm; chlorophyll absorbs mainly blue and red light within it."),
    new_mcq(2, T, "Which United Nations agency was set up specifically to finance agricultural and rural development projects for poor rural people through loans and grants?", ["International Fund for Agricultural Development (IFAD)", "World Meteorological Organization (WMO)", "World Health Organization (WHO)", "International Labour Organization (ILO)"], "a",
            "IFAD is the UN specialised agency and international financial institution that funds agriculture and rural development for poor rural people."),
    new_mcq(3, T, "A farmer harvests 4 t of paddy from one hectare. If the milling recovery is 65%, how much milled rice does the farmer get?", ["2.6 t", "1.4 t", "3.2 t", "4.0 t"], "a",
            "Milled rice = 4 t x 0.65 = 2.6 t; the remaining 35% is husk, bran and broken grain."),
    new_mcq(4, T, "Which irrigation method usually gives the highest water-use efficiency for vegetable crops?", ["Drip irrigation", "Flood irrigation", "Furrow irrigation", "Basin irrigation"], "a",
            "Drip irrigation delivers water slowly to the root zone, so evaporation and runoff losses are small; efficiency is often 85-95%, against about 50-60% for surface methods."),
    new_mcq(5, T, "Under the Constitution of Bhutan, the minimum share of the country's total land to be kept under forest cover for all time is", ["60%", "40%", "50%", "70%"], "a",
            "Article 5 of the Constitution of Bhutan (2008) requires a minimum of 60% of the total land to be maintained under forest for all time."),
    new_mcq(6, T, "Large cardamom (Amomum subulatum), a cash crop of Bhutan, grows best", ["in warm, humid areas under the shade of trees", "in dry alpine pastures above 4,000 m", "in full sun on dry, sandy soils", "in flooded paddy terraces"], "a",
            "Large cardamom is a shade-loving perennial of warm, humid, high-rainfall foothills and is grown under shade trees such as alder."),
    new_mcq(7, T, "A farm household that grows crops and keeps animals mainly to feed itself, selling little of what it produces, practises", ["subsistence farming", "commercial farming", "plantation farming", "contract farming"], "a",
            "Subsistence farming produces mainly for home consumption; commercial farming produces mainly for sale."),
    new_mcq(8, T, "The World Meteorological Organization (WMO), the UN agency for weather and climate, has its headquarters in", ["Geneva", "Rome", "New York", "Washington"], "a",
            "WMO was established in 1950 and is based in Geneva, Switzerland."),
    new_mcq(9, T, "Who is known as the father of genetics for his experiments on garden peas?", ["Gregor Mendel", "Charles Darwin", "Carl Linnaeus", "Jean-Baptiste Lamarck"], "a",
            "Gregor Mendel's pea experiments (published 1866) established the laws of inheritance (segregation and independent assortment)."),
]
Q += [
    saq(1, T, "The demand for which of the following products is likely to be the most elastic, and why: milk, salt, pork or sugar?",
        [("Correct choice: pork", 1),
         ("Elasticity explained: % change in quantity demanded / % change in price; elastic when > 1 - quantity changes a lot when price changes", 1),
         ("Why pork: not an essential daily need, has many substitutes (beef, chicken, fish, vegetarian food), takes a larger share of income; cultural/ religious choice also reduces need", 2),
         ("Why the others are inelastic: milk, salt and sugar are necessities with few substitutes and/ or a small share of income - people buy about the same amount when the price changes", 1)],
        """Pork is likely to have the most elastic demand.
Price elasticity of demand is the percentage change in the quantity demanded divided by the percentage change in price; demand is elastic when this ratio is greater than one, that is, when buyers change the quantity they buy a lot in response to a price change.
Pork is not an essential daily food and has many close substitutes (beef, chicken, fish, eggs, pulses or vegetarian dishes). It also takes a bigger share of the household budget than salt or sugar. When the price of pork rises, consumers can easily switch to other foods, so the quantity bought falls sharply.
Milk, salt and sugar are necessities with few substitutes, and salt and sugar take only a tiny share of income, so people buy about the same amount whatever the price: their demand is inelastic."""),
    saq(2, T, "Which of the following is the most probable long-term effect of import trade barriers on domestic prices and production, and why: both prices and production decrease; both prices and production increase; price decreases and production increases; or price increases and production decreases?",
        [("Correct choice: both domestic prices and domestic production increase", 2),
         ("Reason - prices: tariffs/ quotas raise the cost of imports and cut supply from abroad, so consumers pay higher prices for imported and domestic goods", 1.5),
         ("Reason - production: the protected higher price makes domestic production profitable, so local producers expand output (import substitution); consumers lose, producers and government gain", 1.5)],
        """The most probable effect is that both domestic prices and domestic production increase.
Import barriers such as tariffs, quotas or bans make imported goods more expensive or scarce. With less competition from cheap imports, the domestic market price rises towards the import price plus the tariff. At this higher price domestic producers find it profitable to produce more, so domestic production increases and replaces part of the imports (import substitution).
The result: consumers pay more and may buy less, domestic producers gain from higher prices and output, and the government collects tariff revenue. Over a long period protection can also make producers less efficient, which is why barriers are usually temporary and combined with productivity support.""",
        issues=["Key 'both prices and production increase' follows the standard trade-policy answer: an economist should confirm the intended 'long-term' answer."]),
    saq(3, T, "What is soil degradation?",
        [("Definition: decline in soil quality/ health - loss of the soil's capacity to produce and to provide ecosystem services, caused by improper use or management (human) and natural processes", 2),
         ("Types (any three): physical - erosion by water/ wind, compaction, crusting, waterlogging; chemical - nutrient depletion, loss of organic matter, acidification, salinisation, pollution with chemicals/ heavy metals; biological - loss of soil organisms and biodiversity", 2),
         ("Causes and/ or effects with an example: deforestation, overgrazing, shifting cultivation, steep-slope cultivation without terracing, overuse of chemicals, mining/ roads; lower yields, landslides, sedimentation (Bhutan example)", 1)],
        """Soil degradation is the decline in the quality and productivity of soil - a loss of its physical, chemical and biological health - so that it can no longer produce crops or support ecosystems as well as before. It is caused mainly by poor land use and management, sometimes together with natural processes.
It takes several forms:
1. Physical degradation: erosion of topsoil by water and wind, compaction by machinery and animals, crusting, waterlogging and landslides.
2. Chemical degradation: depletion of nutrients and organic matter through continuous cropping without replenishment, acidification, salinisation and contamination with pesticides, heavy metals or waste.
3. Biological degradation: loss of soil organisms (earthworms, microbes) and organic matter.
Causes include deforestation, overgrazing, cultivation of steep slopes without terraces, shifting (tseri) cultivation, overuse of chemical fertilisers and pesticides, and road building and mining. The effects are lower yields, more runoff and landslides, and silting of rivers and irrigation channels."""),
    saq(4, T, "What are the advantages of genetically engineered crops?",
        [("Any five, 1 mark each: higher yield; resistance to insect pests (e.g. Bt cotton/ maize) - less insecticide use; resistance to diseases/ viruses (e.g. virus-resistant papaya); herbicide tolerance - easier weed control, conservation tillage; tolerance to drought, salinity, cold, flooding; better nutrition (e.g. Golden Rice with provitamin A, biofortification); longer shelf life, better quality; faster breeding of a specific trait across species barriers; lower production costs and higher farm income", 5)],
        """Genetically engineered (GM) crops carry genes introduced in the laboratory, often from other species, to give them a specific useful trait. Their main advantages are:
1. Insect resistance: Bt cotton and Bt maize produce a protein that kills certain caterpillars, so farmers spray less insecticide and lose less of the crop.
2. Disease resistance: for example virus-resistant papaya saved the papaya industry in Hawaii.
3. Herbicide tolerance: crops tolerant to a herbicide make weed control easier and allow conservation (zero) tillage, which protects the soil.
4. Tolerance to stress: varieties tolerant to drought, salinity, cold or flooding stabilise yields in difficult conditions.
5. Better nutrition and quality: Golden Rice contains provitamin A; other crops have better oil quality or longer shelf life.
6. Higher yield and income: less loss to pests and lower input costs raise farm productivity and income.
7. Speed and precision: a single desired gene can be added quickly, even from unrelated species, which conventional breeding cannot do.
(Bhutan, as an organic-oriented country, restricts GMOs, so these advantages are weighed against biosafety, market and biodiversity concerns.)"""),
]

C1 = """Case study 1
The Royal Government has accorded high priority to agriculture development and adopted a policy approach to attain food self-sufficiency and food security in all the past Five Year Plans. Though the GDP contribution of agriculture decreased from 40% in 1990 to 19% as of 2007, it is still the highest contribution from a single sector.
The facts (as given in the 2010 paper):
(i) Bhutan has only 7.8% of its total land suitable for agriculture;
(ii) the agriculture sector provides employment to 67% of the population;
(iii) there is increasing pressure on arable land from urbanisation and other development works;
(iv) the inevitable onslaught of globalisation."""
C2 = """Case study 2
In 2009 some important institutional changes took place in the Ministry of Agriculture, including the renaming of the Ministry as the "Ministry of Agriculture and Forests" and the establishment of a new department to look after agricultural marketing and cooperatives."""
F1 = ["Either position earns full marks if well argued with the four facts. Figures are those printed in the 2010 paper."]
F2 = ["History of the 2009 changes is given in general terms; an officer should check it. The ministry was restructured again in 2022 (Ministry of Agriculture and Livestock). Either view earns full marks if well argued."]
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("Given the four facts, do you think Bhutan should continue to pursue agriculture development in the same high spirit as today, or should Bhutan move away from the dominantly agriculture-based development approach to a non-agriculture-based approach? Justify your choice.", 50,
       [("Clear position stated (continue, move away, or a reasoned balance) and the role of agriculture explained: falling GDP share (40% to 19%) but still the largest single sector, food security, rural livelihoods, culture and environment (GNH)", 10),
        ("Fact (i), only 7.8% land suitable: limits expansion - argue intensification, high-value/ niche crops, irrigation, terracing, or that land limits justify shifting labour to other sectors", 8),
        ("Fact (ii), 67% employment: agriculture cannot be abandoned without jobs elsewhere; low productivity per worker, youth migration, need to raise farm incomes or create non-farm jobs gradually", 8),
        ("Fact (iii), urbanisation pressure on arable land: land-use planning, protection of prime farmland (wetland conversion rules), peri-urban agriculture; or argument that land goes to higher-value uses", 8),
        ("Fact (iv), globalisation: competition from cheap imports (India), WTO/ trade; opportunities - organic, niche exports (cardamom, oranges, apples, potatoes), standards, value chains, comparative advantage", 8),
        ("Recommended approach/ strategies and conclusion consistent with the choice: e.g. commercialise and modernise agriculture with farm mechanisation, markets, cooperatives, value addition, while developing hydropower, tourism, manufacturing and services; balanced, coherent, well-organised answer", 8)],
       """My position: Bhutan should not abandon agriculture, but it should change the way it pursues it - from a subsistence, self-sufficiency-driven approach to a commercial, high-value and sustainable agriculture that grows alongside a stronger non-agriculture economy.
Why agriculture still matters: although its share of GDP fell from about 40% in 1990 to 19% in 2007, it was still the largest single sector. It feeds the nation, keeps rural communities alive, protects the landscape and culture and is central to Gross National Happiness and food security in a landlocked country that depends on imports.
Fact (i) - only 7.8% of land is suitable for agriculture: Bhutan cannot expand farmland much, so growth must come from intensification - irrigation, improved varieties, quality seed, balanced nutrients, protected cultivation and farm mechanisation suited to terraces - and from high-value and niche products (organic vegetables, mushrooms, cardamom, citrus, apples, potatoes) rather than large areas of low-value cereals. The limited land also means not everyone can make a good living from farming, so some labour must move to other sectors.
Fact (ii) - agriculture employs about 67% of the population: walking away from agriculture would leave most people without a livelihood, because non-farm sectors (hydropower, construction, services) do not create enough jobs. However, productivity per farm worker is very low, rural youth are leaving, and farm incomes must rise. Commercialisation, cooperatives, credit and market access are needed, while skills training prepares people for non-farm jobs gradually.
Fact (iii) - pressure on arable land from urbanisation and development: the best valley land (paddy fields near towns and roads) is being converted to buildings. Bhutan should use land-use planning and laws to protect prime farmland, encourage vertical urban growth, and promote peri-urban horticulture and dairy to supply towns.
Fact (iv) - globalisation: open borders mean cheap rice and vegetables from India compete with local produce, and trade rules limit subsidies. But globalisation also offers markets: Bhutan can compete on quality, organic and 'Brand Bhutan' niche products, off-season vegetables for Indian cities, and export crops in which it has a comparative advantage, provided it meets quality and food-safety standards and builds value chains.
Recommended approach: a balanced strategy - (1) keep agriculture as a priority for food and nutrition security and rural livelihoods, but focus on productivity, commercialisation, value addition, marketing and climate-resilient farming; (2) at the same time diversify the economy through hydropower, tourism, cottage and small industries, ICT and services to absorb labour that leaves agriculture; (3) link the two - agro-processing, farm tourism and supply to hotels and institutions. Bhutan should therefore continue agriculture development with the same spirit, but with a new direction suited to limited land, a shrinking farm labour force, urban growth and open markets.""",
       ),
], issues=F1)
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. In your opinion, what triggered these changes?", 20,
       [("Renaming to MoAF: forestry/ forests had become a core mandate (Department of Forests, protected areas, forest policy) - the name should reflect agriculture, livestock and forests (RNR sector) and Bhutan's constitutional forest-cover commitment; integrated management of renewable natural resources", 6),
        ("New department for marketing and cooperatives (Department of Agricultural Marketing and Cooperatives): farmers' produce lacked markets - surplus wasted, low prices, middlemen, poor access to Indian and urban markets; commercialisation of agriculture needed", 7),
        ("Cooperatives/ farmers' groups to pool small, scattered farms, share labour, inputs and machines, improve bargaining power; Cooperatives Act amended in 2009; poverty reduction and rural income goals of the 10th FYP (2008-2013); shift from production focus to market-led (farm to market) approach", 7)],
       """Several needs triggered these changes:
1. The renaming reflected the ministry's real mandate. Besides agriculture and livestock, the ministry was responsible for Bhutan's forests, protected areas and biodiversity, which cover most of the country and which the Constitution requires to stay at least 60% forest. Calling it the Ministry of Agriculture and Forests made this mandate visible and stressed the integrated management of all renewable natural resources (RNR).
2. Production had grown but marketing had not. Farmers increasingly produced surpluses of vegetables, potatoes, fruit and dairy, but they faced poor market access, low and unstable prices, losses to middlemen and waste of perishable produce. The 10th Five Year Plan (2008-2013) emphasised poverty reduction and rural incomes, which needed a market-led ('from farm to market') approach rather than a focus on production alone. A dedicated department for agricultural marketing was therefore created.
3. Bhutan's farms are small, scattered and short of labour. Cooperatives and farmers' groups allow farmers to pool land, labour, inputs and machinery, sell together, add value and get credit and better prices. The Cooperatives Act 2001 was amended in 2009 and the mandate for cooperative development was brought under the agriculture ministry, together with the new department (the Department of Agricultural Marketing and Cooperatives)."""),
    it("2. Do you agree or disagree with these changes? Give your views with reasons.", 30,
       [("Clear position (agree, disagree or partly) with reasons", 5),
        ("Arguments for: recognition of forests and integrated RNR planning; marketing support - market information, linkages to India/ Bangladesh and domestic institutions, auction yards, buy-back schemes; cooperatives and farmers' groups strengthen bargaining power, reduce costs, attract youth, support commercial farming; one department accountable for marketing", 12),
        ("Arguments against/ risks: forestry and conservation may dominate or conflict with agriculture (land, wildlife conflict); more bureaucracy and cost; overlap with trade/ economic affairs ministry and FCB (Food Corporation of Bhutan); cooperatives fail without good governance, training and genuine member ownership; marketing needs private sector, not only government", 8),
        ("Suggestions/ conclusion: clear mandates and coordination, private sector and cooperative capacity building, monitoring results (incomes, market access); note later restructuring (2022 MoAL) where relevant; well-organised answer", 5)],
       """I agree with the changes, with some conditions.
Reasons for agreeing:
1. Recognising forests: the forest sector is one of the largest mandates of the ministry and is closely linked to agriculture (fodder, leaf litter, water, wildlife damage to crops, land use). Including 'Forests' in the name made planning for all renewable natural resources more integrated and showed Bhutan's commitment to conservation.
2. Marketing: production without markets does not raise incomes. A department for agricultural marketing could provide market information, build market infrastructure (auction yards, collection centres, cold stores), link farmers to buyers in towns, schools, hotels and export markets in India and Bangladesh, and support buy-back schemes for surplus produce. This helps commercialise agriculture and reduce poverty.
3. Cooperatives: small and scattered farmers gain bargaining power, economies of scale, shared machinery and better access to credit through cooperatives and farmers' groups. This also helps attract youth to commercial farming.
4. Clear accountability: one department responsible for marketing and cooperatives gives a clear focal point and budget.
Concerns:
1. Conservation and agriculture can conflict (for example, land for farming and human-wildlife conflict), so the ministry must balance both.
2. A new department adds cost and bureaucracy and may overlap with the trade ministry and the Food Corporation of Bhutan.
3. Many cooperatives fail when they are created top-down without good governance, management skills and genuine member ownership.
4. Marketing in the long run must be driven by the private sector and farmers themselves; government should facilitate, not replace them.
Conclusion: the changes were justified responses to Bhutan's needs - integrated natural resource management and a shift from production to markets and farmer organisation - provided mandates are clear, agencies coordinate, cooperatives are built from the bottom up and results (market access, farm incomes) are monitored. (The ministry has since been restructured again in 2022 as the Ministry of Agriculture and Livestock, with forests under a different ministry.)"""),
], issues=F2)
PATTERN = STANDARD
