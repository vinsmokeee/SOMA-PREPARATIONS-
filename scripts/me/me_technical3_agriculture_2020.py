"""ME Technical Paper III (Subject Specialisation Paper), Agriculture, BCSE 2020 - real paper (PDF sent by the founder; it was
named without a year; exam held 27 February 2021). Standard pattern, same as the 2024 Agriculture paper (the latest), so it
is ADDED to the pattern. The 2020 paper already has the latest layout (30 MCQ x 1, 4 short answers x 5, Case I or Case II
x 50). No figures are needed (the PDF has none for any question).
Repeats (already live word for word or nearly; recorded as 2020 appearances, not loaded and not padded): MCQs 2 (PRA
tool), 3 (one decimal in m²), 7 (Corylus avellana), 20 (moniliform antennae), 24 (cardinal temperatures), 27
(photoperiodism), 30 (monoecious); short answer 3 d) (permanent wilting point/ percentage = 2021 short answer 2 c) and
3 e) (disease triangle = 2021 short answer 3); Case II second half (strategy to enhance food self-sufficiency = 2021 Case II
question 3).
Re-layout: short answer 3 keeps its three remaining terms, re-marked 1+1+1 -> 1.5+1.5+2 (5 marks). Case II was printed as one
question of 25+25 marks; with the strategy half dropped as a repeat, its first half (major issues behind continued food
imports, focus on rice and vegetables) is split into two 25-mark questions - rice and vegetables - so the case still totals 50.
Short answers 1, 2 and 4 printed their marks as (2+3), (1+4), (1+1+3): they are lettered a), b), c) with those marks.
Replaced by new MCQs of the same kind (marked new): 5 (RNR Census 2019 fallow-land figure), 19 (name of a Bhutanese
variety - 'Yusi Map'; the PDF also prints option d as a second 'a)') and 29 (Labour Force Survey 2018 agriculture employment
share) - Bhutan figures/ names that could not be confirmed here.
Fixed: MCQ 8 option 'Psuedogene' -> 'Pseudogene'; MCQ 13 options capitalised (N, P, K, Mg); MCQ 18 'define' -> 'defined'.
To check by an expert: MCQ 13 (organic carbon as an index of available N - the soil-testing convention used in South Asia),
short answer 4 c) (how LOAS and third-party organic certification are run in Bhutan today).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Agriculture): BCSE 2020, batch 1"
GROUP_TAG = "agriculture2020"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "agriculture"
ADDS_TO_PAPER = True  # 2024 is the latest Agriculture paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2020 Main Examination, Technical Paper III, Agriculture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Agriculture"

MCQ = r"""[
{"n": 1, "stem": "Which of the following central tendency should be used to represent the soil type of any locality?", "opts": ["Mean", "Median", "Mode", "All of the above"]},
{"n": 4, "stem": "Self-pollination is a form of", "opts": ["Inbreeding", "Outbreeding", "Random mating", "None of the above"]},
{"n": 6, "stem": "The scientific study of fungi is known as", "opts": ["Parasitology", "Phycology", "Mycology", "Myology"]},
{"n": 8, "stem": "The alternative form of a gene is known as", "opts": ["Transgene", "Mixed gene", "Psuedogene", "Alleles"]},
{"n": 9, "stem": "Whiptail in cauliflower is caused due to", "opts": ["excess of boron.", "deficiency of boron.", "excess of molybdenum.", "deficiency of molybdenum."]},
{"n": 10, "stem": "Powdery mildew disease is caused by", "opts": ["Bacteria", "Fungus", "Virus", "None of the above"]},
{"n": 11, "stem": "Which of the following is not an essential micronutrient for plant growth?", "opts": ["Iron", "Zinc", "Magnesium", "Manganese"]},
{"n": 12, "stem": "When we say maize belongs to Poaceae, we are referring to its", "opts": ["Order", "Family", "Sub-family", "Genus"]},
{"n": 13, "stem": "Organic carbon is a measure of", "opts": ["Available n in soil", "Available p in soil", "Available k in soil", "Available mg in soil"]},
{"n": 14, "stem": "UG-99 is a serious disease of the", "opts": ["Rice", "Wheat", "Chilli", "Buckwheat"]},
{"n": 15, "stem": "What is the role of Rhizobium bacteria found in the nodules on the legume plants?", "opts": ["They provide energy for root growth.", "They provide an available source of nitrogen to the plant.", "They provide resistance to plant pathogens.", "They assist in absorbing water and plant nutrients."]},
{"n": 16, "stem": "When is the World Soil day celebrated?", "opts": ["December 5", "October 16", "June 5", "June 17"]},
{"n": 17, "stem": "A farmer decides to stop growing a crop A and instead use the land to grow crop B. The amount of potential profit lost by not growing crop A represent the farmer’s", "opts": ["Opportunity costs", "Variable costs", "Marginal cost", "Fixed costs"]},
{"n": 18, "stem": "Cropping pattern is define as", "opts": ["the proportion of area under different crops.", "growing different crops in a recurrent succession.", "the proportion of area under different crops at a particular point of time.", "a method of growing different crops."]},
{"n": 21, "stem": "Which of the following is not an essential amino acid?", "opts": ["Histidine", "Proline", "Leucine", "Methionine"]},
{"n": 22, "stem": "Hybrid is also known as", "opts": ["Homozygous", "Heterozygous", "Often homozygous", "None of the above"]},
{"n": 23, "stem": "A farmer in Punakha planted rice as first crop and after harvesting it, he introduced potato as second crop in the field. This type of cropping pattern is known as", "opts": ["Relay", "Sequential", "Mix", "Differential"]},
{"n": 25, "stem": "At low pH or acidic condition, _________ gets fixed in the soil.", "opts": ["nitrogen", "potassium", "phosphorus", "hydrogen"]},
{"n": 26, "stem": "Potato is propagated through", "opts": ["Tuber", "Micro tuber", "TPS (True Potato Seed)", "All of the above"]},
{"n": 28, "stem": "Foundation seed is produced from", "opts": ["Nucleus seeds", "Quality seeds", "Breeder seeds", "Certified seeds"]}
]"""
FIX = {8: {"opts": ["Transgene", "Mixed gene", "Pseudogene", "Alleles"]},
       13: {"opts": ["Available N in soil", "Available P in soil", "Available K in soil", "Available Mg in soil"]},
       18: {"stem": "Cropping pattern is defined as"}}
KEY = {
    1: ("c", "Soil type is a categorical (nominal) variable, so the most frequent type - the mode - represents it; mean and median need numbers or order."),
    4: ("a", "Self-pollination is the extreme form of inbreeding (mating of related individuals), which increases homozygosity."),
    6: ("c", "Mycology is the study of fungi (phycology - algae; parasitology - parasites; myology - muscles)."),
    8: ("d", "Alleles are alternative forms of the same gene at the same locus."),
    9: ("d", "Whiptail of cauliflower is caused by molybdenum deficiency, common in acid soils; boron deficiency causes browning and hollow stem."),
    10: ("b", "Powdery mildews are caused by fungi (order Erysiphales)."),
    11: ("c", "Magnesium is a secondary macronutrient; iron, zinc and manganese are micronutrients."),
    12: ("b", "Poaceae (Gramineae, the grass family) is a family."),
    13: ("a", "In routine soil testing (e.g. Walkley-Black method in South Asia), organic carbon is used as an index of available nitrogen, since most soil N is in organic matter."),
    14: ("b", "Ug99 is a virulent race of wheat stem (black) rust, Puccinia graminis f. sp. tritici, first found in Uganda in 1999."),
    15: ("b", "Rhizobium fixes atmospheric nitrogen into ammonia in the root nodules, supplying nitrogen to the legume."),
    16: ("a", "World Soil Day is 5 December (16 October is World Food Day, 5 June World Environment Day, 17 June the day to combat desertification and drought)."),
    17: ("a", "Opportunity cost is the value of the best alternative given up."),
    18: ("c", "Cropping pattern is the proportion of area under various crops at a point of time; growing crops in a recurrent succession is crop rotation."),
    21: ("b", "Proline is non-essential (the body makes it); histidine, leucine and methionine are essential amino acids."),
    22: ("b", "A hybrid (F1) from two different parents is heterozygous at many loci."),
    23: ("b", "Growing two crops one after the other in the same field in a year (after the first is harvested) is sequential cropping; relay cropping sows the second crop before the first is harvested."),
    25: ("c", "In acid soils phosphorus is fixed as insoluble iron and aluminium phosphates."),
    26: ("d", "Potato is grown from seed tubers, micro-tubers (from tissue culture) and true potato seed (TPS)."),
    28: ("c", "Foundation seed is the progeny of breeder seed; certified seed is produced from foundation seed."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "A farm household owns 4 acres of agricultural land, of which 1.5 acres is left fallow. The share of its land left fallow is", ["15%", "26.7%", "37.5%", "60%"], "c",
            "1.5 / 4 = 0.375, i.e. 37.5% of the land is fallow."),
    new_mcq(2, T, "IR64, an improved variety developed by the International Rice Research Institute (IRRI) and widely grown in Asia, is a variety of", ["rice", "wheat", "maize", "potato"], "a",
            "IR64 is a high-yielding indica rice variety released by IRRI in 1985."),
    new_mcq(3, T, "In a labour force survey, the unemployment rate is", ["unemployed persons as a percentage of the labour force", "unemployed persons as a percentage of the total population", "employed persons as a percentage of the labour force", "persons outside the labour force as a percentage of the population"], "a",
            "The labour force is the employed plus the unemployed; the unemployment rate = unemployed / labour force x 100."),
    saq(1, T, """Answer the following on composting.
a) What is composting? (2 marks)
b) Briefly explain how compost improves the soil. (3 marks)""",
        [("a) Controlled aerobic decomposition (biological breakdown) of organic wastes - crop residues, leaves, manure, kitchen waste - by microorganisms into a stable, dark, humus-like material (compost); needs moisture, air, a suitable C:N ratio and heat", 2),
         ("b) Any three effects explained (1 each): adds organic matter/ humus; supplies nutrients (N, P, K and micronutrients) released slowly; improves soil structure and aggregation (better aeration, drainage, less crusting/ erosion); increases water-holding capacity (sandy soils); increases CEC and buffers pH; increases beneficial soil organisms and can suppress some diseases; reduces need for chemical fertilisers", 3)],
        """a) Composting is the controlled, mainly aerobic decomposition of organic materials - crop residues, weeds, leaves, animal manure and kitchen waste - by bacteria, fungi and other organisms into a stable, dark, crumbly, humus-like product called compost. It needs the right mix of materials (C:N ratio of about 25-30:1 at the start), moisture, air (turning) and heat, which also kills many weed seeds and pathogens.
b) Compost improves the soil in several ways: (1) it adds organic matter and humus, which bind soil particles into stable aggregates, improving structure, aeration and drainage in clay soils and reducing crusting and erosion; (2) it increases the water-holding capacity, especially of sandy soils; (3) it supplies nitrogen, phosphorus, potassium and micronutrients that are released slowly, and raises the cation exchange capacity so nutrients are held against leaching, while buffering soil pH; (4) it feeds earthworms and beneficial microorganisms, increases biological activity and can suppress some soil-borne diseases. As a result crops grow better and less chemical fertiliser is needed."""),
    saq(2, T, """Answer the following on agro-forestry.
a) What do you mean by agro-forestry? (1 mark)
b) Briefly discuss its ecological and economic benefits in the Bhutanese farming system. (4 marks)""",
        [("a) A land use system in which trees or shrubs are deliberately grown on the same land with crops and/ or livestock, in a spatial or time arrangement, with ecological and economic interaction between them", 1),
         ("b) Ecological (about 2): soil conservation on steep slopes (roots, hedgerows), soil fertility (leaf litter, nitrogen-fixing trees), water regulation, carbon sequestration/ climate mitigation, biodiversity and habitat, microclimate/ windbreak, reduced pressure on natural forests. Economic (about 2): fodder for livestock, fuelwood and timber, fruits/ nuts (citrus, areca, walnut), cash crops (cardamom under shade), diversified and more stable income, less risk, less spending on inputs", 4)],
        """a) Agro-forestry is a land use system in which trees or shrubs are deliberately grown together with crops and/ or livestock on the same piece of land, either at the same time or in sequence, so that they interact ecologically and economically - for example fodder trees on terrace risers, fruit trees in fields, or cardamom under shade trees.
b) Ecological benefits: tree roots and hedgerows hold the soil and reduce erosion and landslides on Bhutan's steep terraces; leaf litter and nitrogen-fixing trees (e.g. alder) improve soil fertility and organic matter; trees regulate water flow, protect springs and improve the microclimate (shade, windbreaks); they store carbon and help mitigate climate change; and they provide habitat for birds, pollinators and natural enemies while reducing pressure on natural forests for fodder and fuelwood.
Economic benefits: fodder trees supply green fodder for cattle in the lean winter season, supporting the integrated crop-livestock system; trees give fuelwood, poles and timber for the household; fruit and nut trees (citrus, areca nut, walnut, pear) and shade-loving cash crops such as cardamom bring cash income; and growing several products on the same land diversifies income, spreads risk from crop failure or price falls, and reduces spending on fertiliser and feed."""),
    saq(3, T, """Briefly describe the following terms.
a) Saprophyte (1.5 marks)
b) Carbon sink (1.5 marks)
c) Backcross breeding (2 marks)""",
        [("a) An organism (many fungi and bacteria) that obtains its food from dead and decaying organic matter, breaking it down by secreting enzymes; important decomposers that recycle nutrients", 1.5),
         ("b) A natural or artificial reservoir that absorbs and stores more carbon (CO2) from the atmosphere than it releases - e.g. forests, soils, oceans; helps reduce greenhouse gases", 1.5),
         ("c) A breeding method in which a hybrid is crossed repeatedly back to one of its parents (the recurrent parent), selecting each generation for a desired trait from the donor parent, so that one or a few genes (e.g. disease resistance) are transferred into an otherwise good variety", 2)],
        """a) A saprophyte is an organism, such as many fungi (e.g. mushrooms, moulds) and bacteria, that gets its food from dead and decaying organic matter. It secretes enzymes to digest the material outside its body and absorbs the products. Saprophytes are important decomposers that recycle nutrients in soil and compost.
b) A carbon sink is any natural or man-made reservoir that absorbs and stores more carbon (mainly carbon dioxide from the atmosphere) than it releases - for example forests, soils rich in organic matter, peatlands and oceans. Carbon sinks reduce greenhouse gas concentrations and help mitigate climate change; Bhutan's large forest cover acts as a major carbon sink.
c) Backcross breeding is a plant breeding method used to transfer one or a few desirable genes (for example disease resistance) from a donor parent into an otherwise excellent, adapted variety (the recurrent parent). The F1 hybrid is crossed back repeatedly (usually 5-6 times) to the recurrent parent, and in each generation plants carrying the desired trait are selected. The result is a variety almost identical to the recurrent parent but with the added trait."""),
    saq(4, T, """Answer the following on organic farming.
a) What do you mean by Organic Standards in the context of organic farming? (1 mark)
b) What do you mean by Certified Organic? (1 mark)
c) Describe briefly the LOAS and the third-party organic certification system available in Bhutan. (3 marks)""",
        [("a) Organic standards: the documented set of rules and requirements for producing, processing, labelling and handling products as organic (allowed and prohibited inputs and practices, conversion period, record keeping) - e.g. national organic standards, IFOAM, Codex", 1),
         ("b) Certified organic: a product or farm that an authorised certification system has inspected and verified as meeting the organic standard, so it may carry the organic label/ logo", 1),
         ("c) LOAS (Local Organic Assurance System): a low-cost, domestic assurance system for small farmers and local markets, based on the national organic standard, with group/ community participation and checking by the national organic programme/ authorities, products sold with a local organic label (about 1.5); third-party certification: inspection and certification by an independent accredited certification body (in Bhutan the competent authority, BAFRA) against the standard, needed for export and premium markets, more rigorous and costly (about 1.5)", 3)],
        """a) Organic standards are the written rules that set out how products must be grown, processed, handled and labelled to be called organic - for example the conversion period, permitted and prohibited inputs (no synthetic fertilisers, pesticides or GMOs), soil fertility and pest management practices, animal welfare, record keeping and labelling. Examples are national organic standards, the IFOAM norms and the Codex guidelines.
b) Certified organic means that a farm, product or operation has been inspected and verified by an authorised certification system as complying with an organic standard, and is therefore allowed to use the organic label or logo; consumers can trust the claim.
c) Bhutan uses two assurance routes. The Local Organic Assurance System (LOAS) is a simple, low-cost system meant for smallholder farmers and the domestic market: farmers, usually organised in groups, follow the national organic standard, keep simple records and are checked through group/ peer and official verification by the national organic programme and the agriculture authorities, after which their produce can be sold locally under a national organic label. It makes organic assurance affordable and builds trust in local markets. Third-party certification is done by an independent, accredited certification body (in Bhutan, the competent authority BAFRA) that inspects the farm or processing unit, checks records and may test samples, and certifies it against the standard; it is more rigorous and costly, and is needed for export and premium markets where buyers require internationally recognised certification."""),
]
C1 = """CASE I
Climate change is a global concern and food and agriculture is often considered as the cause of and solution for climate change. Bhutan is not spared from its impact too. Over the years, we have observed changing patterns of climate and many extreme weather events. In this context:"""
C2 = """CASE II
Despite decades of plans to promote food self-sufficiency, Bhutan still remains hugely dependent on food import to meet the demand of the population. The urgency to enhance self-sufficiency in food production is felt even greater due to events like the Covid-19 pandemic and its impact. In view of the above scenario and the country's desire to attain food self-sufficiency, discuss the major issues leading to continued import of food, with focus on rice and vegetables."""
Q += case("agriculture2020", 1, T, C1, items=[
    ("1. Briefly define climate change and global warming and describe why the food and agricultural sector is considered a cause of climate change.", 10,
     [("Climate change: long-term change in the average weather (temperature, rainfall, extremes) over decades or longer, mainly due to human greenhouse gas emissions (UNFCCC: attributed directly or indirectly to human activity)", 2),
      ("Global warming: the long-term rise in Earth's average surface temperature due to increasing greenhouse gases trapping heat", 2),
      ("Agriculture as a cause: methane from livestock enteric fermentation and manure, and from flooded rice; nitrous oxide from nitrogen fertilisers and manure; CO2 from deforestation/ land clearing for farming, burning of residues, soil organic matter loss from tillage, fossil fuels for machinery, fertiliser manufacture, transport, processing, food waste - the food system gives roughly a quarter to a third of global emissions", 6)],
     """Climate change is a long-term change in the average pattern of weather - temperature, rainfall, wind and the frequency of extreme events - over decades or longer. The UNFCCC uses the term for change that is attributed directly or indirectly to human activity that alters the composition of the global atmosphere, in addition to natural variability.
Global warming is the long-term rise in the Earth's average surface temperature, caused mainly by increasing concentrations of greenhouse gases (carbon dioxide, methane, nitrous oxide) that trap heat in the atmosphere. It is the main driver of current climate change.
Why the food and agriculture sector is a cause: (1) Livestock produce methane through enteric fermentation in ruminants (cattle, yak, sheep) and from manure. (2) Flooded rice fields release methane from anaerobic decomposition. (3) Nitrogen fertilisers and manure release nitrous oxide, a very powerful greenhouse gas. (4) Clearing forests and grasslands for farming and grazing releases stored carbon as CO2, and burning crop residues and shifting cultivation add more. (5) Ploughing and poor soil management oxidise soil organic matter. (6) Fossil fuels are used for machinery, irrigation pumps, fertiliser manufacture, processing, refrigeration and transport, and food waste in landfills releases methane. Together, the whole food system accounts for roughly a quarter to a third of global greenhouse gas emissions - but agriculture can also be part of the solution through carbon sequestration and lower-emission practices."""),
    ("2. Discuss the effects of climate change on the four pillars of food security.", 20,
     [("Availability: lower or more variable yields from heat, drought, erratic rainfall, floods, hail; new/ more pests and diseases; shifts in crop zones; water shortages for irrigation; livestock heat stress and fodder loss; damage to stores and infrastructure", 5),
      ("Access: lower farm incomes and jobs, higher and more volatile food prices, damaged roads and markets cut off remote areas, import disruptions when other producers are hit; poor and smallholders most affected", 5),
      ("Utilisation: lower nutritional quality (e.g. less protein/ zinc/ iron under high CO2), food safety (mycotoxins, spoilage in heat/ humidity), water and sanitation problems and disease (diarrhoea, vector-borne) reducing nutrient absorption, less dietary diversity", 5),
      ("Stability: more frequent extreme events and shocks make supply, prices and incomes unstable over time; seasonal shortages; repeated disasters erode coping capacity", 5)],
     """Food security rests on four pillars - availability, access, utilisation and stability - and climate change affects all of them.
(1) Availability: rising temperatures, drought, erratic and intense rainfall, floods, hailstorms and windstorms lower and destabilise crop yields; warmer conditions allow new pests and diseases to spread and multiply (e.g. fall armyworm, blast, late blight); crop zones shift upward in altitude; glacier and spring decline reduce water for irrigation; livestock suffer heat stress and fodder shortages; and floods and landslides damage fields, irrigation channels, storage and roads. Global production of staple crops may fall in many tropical regions.
(2) Access: crop and livestock losses reduce farmers' incomes and rural jobs; lower supply raises and destabilises food prices; landslides and floods cut roads and markets so remote households cannot buy or sell food; and when major exporting countries are hit, imports become costly or restricted. Poor households and smallholders, who spend much of their income on food, are hit hardest.
(3) Utilisation: higher CO2 reduces the protein, zinc and iron content of cereals; heat and humidity increase spoilage, mycotoxins (e.g. aflatoxin) and food-borne disease; water shortages and floods harm drinking water and sanitation, increasing diarrhoea and other diseases that reduce the body's use of nutrients; and lost crops reduce dietary diversity, worsening malnutrition.
(4) Stability: more frequent and severe extreme events make food supplies, prices and incomes fluctuate from season to season and year to year; repeated shocks wear down households' savings, assets and coping capacity, so even food-secure people may become food insecure at times.
Therefore adaptation (climate-resilient varieties, irrigation, early warning, crop insurance, diversification, food reserves) is essential to protect all four pillars."""),
    ("3. Explain how Bhutanese agriculture is vulnerable to climate change.", 20,
     [("Exposure: mountain terrain and wide altitude range sensitive to warming; monsoon dependence and erratic rainfall, dry spells, heavy rain, floods, flash floods, landslides, hailstorms and windstorms; glacier and spring decline; recorded crop losses from such events", 6),
      ("Sensitivity: mostly rainfed, small, fragmented and steep farms; subsistence farming; heavy dependence on rice, maize, potato and few cash crops; new and spreading pests and diseases (e.g. fall armyworm, blast); livestock heat stress and fodder shortage; soil erosion", 7),
      ("Low adaptive capacity: limited irrigation and water storage, labour shortage and ageing farmers, limited access to finance, insurance, technology, climate information and extension, poor roads and markets in remote areas, wildlife damage adding to losses, heavy food import dependence", 7)],
     """Bhutanese agriculture is highly vulnerable because of high exposure, high sensitivity and limited adaptive capacity.
Exposure: farming takes place across a very wide range of altitude in fragile mountain terrain, where warming is felt strongly. Most farming depends on the summer monsoon, which is becoming more erratic, with late onset, long dry spells and intense downpours. Farmers face flash floods, landslides, hailstorms and windstorms that flatten crops, and the retreat of glaciers and drying of springs threatens water for irrigation and drinking in the long term.
Sensitivity: most farms are small, fragmented, on steep slopes and largely rainfed, so yields depend directly on rainfall and temperature. Farming is still largely subsistence-oriented and relies on a few staples (rice, maize, potato) and cash crops (e.g. citrus, cardamom, areca nut), so one bad season hits food and income. Warmer temperatures are helping pests and diseases spread to new areas and altitudes (for example fall armyworm in maize, rice blast, citrus and cardamom diseases), and livestock face heat stress and fodder shortages. Heavy rain on steep land increases soil erosion and loss of fertility.
Low adaptive capacity: irrigation covers only part of the farmland and many channels are damaged by floods and landslides; there is a shortage of farm labour, with ageing farmers and youth migrating to towns, leaving land fallow; farmers have limited access to credit, crop insurance, climate-resilient varieties, mechanisation and timely weather and agro-met advice; remote villages have poor roads and market access; crop losses to wildlife add to the risk; and the country already imports much of its food, so domestic shortfalls cannot easily be absorbed.
Together these factors mean that climate change threatens yields, rural incomes and national food self-sufficiency, so adaptation through climate-smart agriculture, irrigation and water harvesting, resilient varieties, diversification, early warning and insurance is a priority."""),
])
Q += case("agriculture2020", 2, T, C2, items=[
    ("1. Discuss the major issues leading to the continued import of rice.", 25,
     [("Land and production issues: limited and shrinking wetland/ paddy area, conversion of paddy land to buildings and roads, fallow land, small fragmented terraces, low yields of traditional varieties, rainfed/ unreliable irrigation and damaged channels", 7),
      ("Labour and cost issues: rice is labour-intensive; farm labour shortage from rural-urban migration and ageing; limited mechanisation on terraces; high cost of local production compared with cheap (subsidised) imported rice; low returns make farmers shift to cash crops or leave land", 7),
      ("Other production constraints: wildlife damage (wild pigs, birds, deer), pests and diseases (blast), climate risks (drought, erratic monsoon, floods, hail), limited quality seed and inputs, weak extension", 5),
      ("Market and demand issues: growing population and urban demand, change in consumer preference to polished white rice, cheap and easily available imports through open trade with India, weak milling, storage, marketing and price support for local rice, limited value addition", 6)],
     """Rice is the main staple, but Bhutan meets a large share of its demand through imports. The main reasons are:
(1) Limited and shrinking land: wetland suitable for paddy is small and concentrated in a few valleys; good paddy land near towns and roads is being converted to houses, roads and other uses; much farmland lies fallow; and terraces are small, fragmented and steep, which limits production.
(2) Low productivity and water: many farmers grow traditional, low-yielding varieties; irrigation is unreliable in many areas, with channels damaged by floods and landslides and many fields depending on monsoon rain; and fertiliser and improved practices are used unevenly.
(3) Labour shortage and high cost: rice is very labour-intensive (nursery, transplanting, weeding, harvesting, threshing); youth migration to towns and an ageing farm population have created a severe labour shortage; mechanisation on small terraces is limited; so the cost of producing local rice is high.
(4) Competition with imports: imported rice from India is cheap, readily available and convenient, so local rice cannot compete on price; low returns encourage farmers to shift to cash crops, off-farm work or to leave land fallow.
(5) Wildlife and climate: wild pigs, deer, monkeys and birds destroy crops and force families to guard fields at night; diseases such as blast and pests reduce yields; and erratic monsoon, drought, floods and hail add risk.
(6) Demand and market factors: a growing and urbanising population buys more rice; consumers increasingly prefer polished white rice over local red rice; local milling, storage, branding and marketing are weak; and price support or assured markets for local rice are limited.
(7) Institutional factors: limited supply of quality seed, extension and credit, and weak coordination of irrigation, land and market policies. Together these keep domestic rice production well below demand."""),
    ("2. Discuss the major issues leading to the continued import of vegetables.", 25,
     [("Seasonal and climate issues: production mainly in summer; winter cold/ frost and dry season limit supply, leading to lean-season imports; erratic rainfall, hail, heavy monsoon damage", 6),
      ("Production constraints: small-scale, scattered, mostly subsistence production; labour shortage; limited irrigation; limited protected cultivation (greenhouses); limited quality seed and inputs; pests and diseases; wildlife damage", 7),
      ("Post-harvest and market issues: perishability; poor roads, transport, aggregation and cold storage; high post-harvest losses; glut and low prices in season, shortage off-season; middlemen; weak market information; inconsistent supply to hotels/ institutions", 7),
      ("Competition and demand: cheaper vegetables from India with open border; rising urban and tourist demand and diverse diets (onion, tomato, chilli etc.); weak processing and value addition", 5)],
     """Vegetables are imported in large quantities, especially in winter, for these main reasons:
(1) Seasonality and climate: most vegetables are grown in the summer and monsoon; in winter, cold, frost and dry weather at mid and high altitudes sharply reduce production, so supply falls and imports fill the gap. Erratic rainfall, hailstorms and heavy monsoon rain also damage crops.
(2) Small and scattered production: most farmers grow vegetables on a small scale, mainly for home use, in scattered locations, so the marketable surplus is small and irregular. Commercial, cluster-based production is still limited.
(3) Production constraints: labour shortage from rural-urban migration; limited irrigation for dry-season growing; limited use of greenhouses, poly-tunnels and other protected cultivation for off-season production; limited availability of quality seed, seedlings and inputs; pests and diseases; and heavy crop damage by wildlife.
(4) Post-harvest and marketing problems: vegetables are perishable; poor farm roads, transport, aggregation points and cold storage cause high post-harvest losses; in the peak season local markets have a glut and low prices, while off-season they face shortages; middlemen take much of the margin; and market information and contracts with buyers (hotels, schools, institutions) are weak, so supply is inconsistent.
(5) Competition and demand: cheaper vegetables from India come in easily across the open border, are available all year and in steady volumes; demand is rising with urbanisation, tourism and changing diets (onions, tomatoes, potatoes, chillies, cauliflower and others in all seasons); and there is little processing (drying, pickling) to store produce for the lean season.
Together, seasonality, small-scale production, weak post-harvest and market systems and cheaper imports keep Bhutan dependent on vegetable imports, especially in the lean winter months."""),
])
PATTERN = STANDARD
