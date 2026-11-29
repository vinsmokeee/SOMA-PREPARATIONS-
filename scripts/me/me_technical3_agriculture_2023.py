"""ME Technical Paper III (Subject Specialisation Paper), Agriculture, BCSE 2023 - real paper (PDF sent by the founder, 29 Nov 2026).
Standard pattern, same as the 2024 Agriculture paper (the latest). Part II was printed as two short answers x 10 marks;
it is re-marked to the latest layout of four short answers x 5 (each 10-mark question is split in two; wording kept).
Repeats (already in the bank from an earlier Agriculture paper; recorded as 2023 appearances, not loaded twice): MCQ 20 (germination), MCQ 30 (aflatoxin).
Replaced by new MCQs (marked new): 14 (name of a black pepper variety: could not be confirmed), 18 (p-value: no option is
strictly correct), 19 (a cost-of-production figure that could not be confirmed), 27 (2023 monsoon outlook: could not be confirmed).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Agriculture): BCSE 2023, batch 1"
GROUP_TAG = "agri2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "agriculture"
ADDS_TO_PAPER = True  # 2024 is the latest Agriculture paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, Agriculture", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Agriculture"

MCQ = r"""[
{
"n": 1,
"stem": "Push-pull technology is a sustainable pest management strategy used to control pests and improve crop yields. Which of the following best describes the strategy?",
"opts": [
"A method of using chemical repellents to push pests away from the main crop.",
"A strategy of intercropping plants to pull nutrients from the soil and push them to the main crop.",
"An approach involving the use of trap crops to attract and concentrate pests away from the main crop.",
"A process of physically pushing pests off the leaves of the main crop to prevent damage."
]
},
{
"n": 2,
"stem": "Which soil ameliorants are used in sodic soil reclamation which is cheaper and easily available?",
"opts": [
"Lime",
"Gypsum",
"Ammonium Nitrate",
"Ammonium Sulphate"
]
},
{
"n": 3,
"stem": "Which of the following is a micronutrient essential for chlorophyll synthesis in plants?",
"opts": [
"Iron (Fe)",
"Magnesium (Mg)",
"Phosphorus (P)",
"Sulfur (S)"
]
},
{
"n": 4,
"stem": "Which of the following taxonomic levels in the correct hierarchical order, starting from the broadest category to the most specific?",
"opts": [
"Genus, Family, Order, Class, Kingdom, Phylum, Species, Domain",
"Domain, Kingdom, Phylum, Class, Order, Family, Genus, Species",
"Species, Family, Order, Class, Kingdom, Genus, Phylum, Domain",
"Domain, Phylum, Kingdom, Order, Genus, Family, Class, Species"
]
},
{
"n": 5,
"stem": "The process when a plant is propagated using small tissue or part of plant is termed as:",
"opts": [
"Sexual Propagation",
"Micro Propagation",
"Hybridization",
"Somatic hybridization"
]
},
{
"n": 6,
"stem": "In which of the following seed storage conditions, the longevity of the seeds would be maximum?",
"opts": [
"Normal ambient storage",
"Moisture proof storage",
"Dehumidified with low temperature (5 - 8°C) storage",
"Dehumidified storage only"
]
},
{
"n": 7,
"stem": "Rice inflorescence has got __________ number of stamens?",
"opts": [
"Three (3)",
"Four (4)",
"Five (5)",
"Six (6)"
]
},
{
"n": 8,
"stem": "Which of the following agency is mandated to provide third-party certification for organic agriculture in Bhutan?",
"opts": [
"Bhutan Agriculture and Food Regulatory Authority",
"National Plant Protection Centre",
"National Centre for Organic Agriculture",
"National Soil Service Centre"
]
},
{
"n": 9,
"stem": "One molecule of glucose contains ________ of energy.",
"opts": [
"686 K cal",
"343 K cal",
"40 K cal",
"12 K cal"
]
},
{
"n": 10,
"stem": "Which one of the following is the correct sequence of stages of mitosis in the cell cycle?",
"opts": [
"Interphase, Prophase and Metaphase",
"Interphase, Prophase and Anaphase",
"Prophase, Telophase and Anaphase II",
"Prophase I, Metaphase I and Telophase II"
]
},
{
"n": 11,
"stem": "What does FSAPP stand for?",
"opts": [
"Food Sufficiency and Agriculture Production Project",
"Food Security and Agriculture Productivity Project",
"Food Self-sufficiency and Agriculture Production Project",
"Food Self-reliant and Agricultural Productivity Project"
]
},
{
"n": 12,
"stem": "Interveinal chlorosis and whitening of leaves are the characteristic features of:",
"opts": [
"Nitrogen deficiency",
"Zinc deficiency",
"Iron deficiency",
"Phosphorous deficiency"
]
},
{
"n": 13,
"stem": "Which of the following is not under the Ministry of Agriculture and Livestock?",
"opts": [
"Department of Agricultural Marketing and Cooperatives",
"National Biodiversity Centre",
"Department of Forest",
"Department of Livestock"
]
},
{
"n": 14,
"stem": "During the 25th Variety Release Committee (VRC) meeting, the Department of Agriculture released a variety of Black pepper in the name of ______________.",
"opts": [
"SamtenlingMarij -1",
"Samtenling Na-le-sham 1",
"SamtenlingYungwaMaap",
"Samtenling pepper 1"
]
},
{
"n": 15,
"stem": "Which of the following agricultural practices is aimed at increasing carbon sequestration in the soil and vegetation to mitigate climate change?",
"opts": [
"Intensive tillage for better soil aeration",
"Frequent crop residue burning after harvest",
"Planting cover crops during fallow periods",
"Applying excessive synthetic fertilizers for higher yields"
]
},
{
"n": 16,
"stem": "If a linear relation exists between the variable X and Y, then the coefficient of correlation between them will be:",
"opts": [
"Infinite",
"Zero",
"One",
"Two"
]
},
{
"n": 17,
"stem": "ELISA can be used to measure the concentration of important nutrients in the soil, such as nitrogen, phosphorus, and potassium. What is the full form of ELISA?",
"opts": [
"Enzyme-Linked Immunosorbent Assay",
"Enzyme-Linked Immunodeficiency Syndrome Assay",
"Electrochemical Laboratory In Situ Analysis",
"Enzymatic Long-term Immunity Screening Approach"
]
},
{
"n": 18,
"stem": "In agricultural research, what does the p-value represent in hypothesis testing?",
"opts": [
"The strength of the relationship between two test variables",
"The validity of the null hypothesis for the agricultural experiment",
"The effect size of the agricultural intervention or treatment",
"The variability of data points in the dataset"
]
},
{
"n": 19,
"stem": "As per the Cost of Production (CoP) for Field and Horticulture Crops in Bhutan 2020, the CoP of Mid-altitude paddy is ________.",
"opts": [
"38",
"39",
"40",
"41"
]
},
{
"n": 20,
"stem": "The enzyme secreted by embryo of seeds which induces germination process is:",
"opts": [
"Auxin",
"Gibberellin",
"Cytokinin",
"Ethylene"
]
},
{
"n": 21,
"stem": "What does \"Absolute Advantage\" refer to in agricultural economics?",
"opts": [
"The ability of a country to produce a specific agricultural product more efficiently and at a lower cost than another country.",
"The willingness of a country to engage in international trade for agricultural products.",
"The overall self-sufficiency of a country in agricultural production.",
"The total agricultural output of a country compared to its neighboring countries."
]
},
{
"n": 22,
"stem": "Which classes of pesticides are permitted for use in Bhutan, according to the World Health Organization (WHO) Hazard classification system?",
"opts": [
"Class I only",
"Class II only",
"Class III only",
"Class II and III"
]
},
{
"n": 23,
"stem": "The 17th nutrient added to the list of essential elements is:",
"opts": [
"Nickel",
"Molybdenum",
"Chlorine",
"Boron"
]
},
{
"n": 24,
"stem": "What is the optimum temperature for tuberization in potato?",
"opts": [
"< 20 °C",
"20-25 °C",
"25-30 °C",
"30-35 °C"
]
},
{
"n": 25,
"stem": "Close Breeding and Line Breeding are the type of which one of the following?",
"opts": [
"Grading up",
"Remote breeding",
"Inbreeding",
"Out Breeding"
]
},
{
"n": 26,
"stem": "Bhutan is one of the members of ICIMOD? What does the acronym \"ICIMOD\" stand for?",
"opts": [
"International Centre for Irrigation Management and Organizational Development",
"Integrated Crop Improvement and Mountain Observational Database",
"International Coalition for Indigenous Mountain Outreach and Development",
"International Centre for Integrated Mountain Development"
]
},
{
"n": 27,
"stem": "Based on the consensus of the 9th National Climate Outlook Forum (NCOF), the rainfall forecasted for the monsoon JJAS 2023 in Bhutan is:",
"opts": [
"Normal",
"Slightly above normal",
"Slightly below normal",
"Cannot forecast"
]
},
{
"n": 28,
"stem": "What is the primary purpose of training grapevines in a vineyard?",
"opts": [
"To reduce the height of the grapevines for easy harvesting.",
"To create a well-organized and balanced vine canopy.",
"To prevent the spread of diseases in the vineyard.",
"To increase the number of lateral shoots on the grapevines."
]
},
{
"n": 29,
"stem": "Plant-based protein alternatives have gained popularity due to",
"opts": [
"lower cost compared to animal-based proteins.",
"their ability to be stored for long periods without refrigeration.",
"increased demand for sustainable and healthier food choices.",
"their ability to provide a wider range of essential amino acids than animal-based proteins."
]
},
{
"n": 30,
"stem": "Aflatoxin contamination in stored maize is a major issue. Which fungus is primarily responsible for producing aflatoxins?",
"opts": [
"Penicillium chrysogenum",
"Rhizopusstolonifer",
"Aspergillus flavus",
"Fusarium oxysporum"
]
}
]"""
FIX = {}
KEY = {
    1: ("c", "Push-pull: repellent intercrops 'push' pests away and attractive trap crops 'pull' them away from the main crop."),
    2: ("b", "Gypsum supplies calcium to replace sodium; it is cheap and widely available."),
    3: ("a", "Iron is a micronutrient needed for chlorophyll synthesis (magnesium, in the chlorophyll molecule, is a macronutrient)."),
    4: ("b", "Domain, Kingdom, Phylum, Class, Order, Family, Genus, Species."), 5: ("b", "Micropropagation uses small tissue pieces (tissue culture)."),
    6: ("c", "Low moisture and low temperature give the longest seed life."), 7: ("d", "A rice floret has six stamens."),
    8: ("a", "BAFRA is the competent authority for third-party organic certification in Bhutan."),
    9: ("a", "Complete oxidation of one mole of glucose releases about 686 kcal."),
    10: ("a", "Interphase, then prophase, then metaphase (followed by anaphase and telophase)."),
    11: ("b", "FSAPP = Food Security and Agriculture Productivity Project."),
    12: ("c", "Iron deficiency: interveinal chlorosis of young leaves that can turn white."),
    13: ("c", "The Department of Forests and Park Services is under the Ministry of Energy and Natural Resources."),
    15: ("c", "Cover crops add organic matter and store carbon in soil and plants."), 16: ("c", "A perfect linear relation gives r = ±1."),
    17: ("a", "ELISA = Enzyme-Linked Immunosorbent Assay."),
    21: ("a", "Absolute advantage: producing a good with fewer resources (more efficiently) than another country."),
    22: ("d", "Bhutan does not allow WHO Class I (extremely/ highly hazardous) pesticides; Class II and III are used."),
    23: ("a", "Nickel was the 17th element recognised as essential."), 24: ("a", "Tubers form best at cool temperatures, below about 20 °C."),
    25: ("c", "Close breeding and line breeding are forms of inbreeding."), 26: ("d", "International Centre for Integrated Mountain Development."),
    28: ("b", "Training builds a balanced, well-organised canopy for light, airflow and yield."), 29: ("c", "Driven by demand for sustainable, healthier food."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Black pepper (Piper nigrum) is propagated commercially mainly by", ["seeds", "runner shoots/ stem cuttings", "tubers", "bulbs"], "b",
            "Pepper is propagated vegetatively from runner shoots or stem cuttings so plants stay true to type and bear earlier."),
    new_mcq(2, T, "In a field experiment, a p-value of 0.03 with a significance level of 0.05 means that", ["the null hypothesis is proved true", "the null hypothesis is rejected at the 5% level", "the treatment effect is large", "the experiment must be repeated"], "b",
            "p < α, so the result is statistically significant and the null hypothesis is rejected (it says nothing about effect size)."),
    new_mcq(3, T, "The cost of production of a crop per kilogram is calculated as", ["total cost of cultivation divided by total yield", "total yield divided by area", "market price minus input cost", "gross income divided by area"], "a",
            "Cost of production (Nu/kg) = total cost of cultivation (per acre) ÷ yield (kg per acre)."),
    new_mcq(4, T, "The main rainy season in Bhutan, from June to September, is brought by the", ["western disturbances", "southwest (Indian summer) monsoon", "northeast monsoon", "polar easterlies"], "b",
            "About 70-80% of Bhutan's rain falls during the southwest monsoon (June-September)."),
    new_mcq(5, T, "Which plant hormone promotes cell division and delays leaf senescence?", ["Auxin", "Gibberellin", "Cytokinin", "Abscisic acid"], "c",
            "Cytokinins promote cell division and keep leaves green longer."),
    new_mcq(6, T, "Grain stored at high moisture content is most likely to suffer from", ["mould growth and mycotoxins", "better germination", "lower insect attack", "higher protein content"], "a",
            "Moist grain (above about 13-14% moisture for cereals) heats and grows moulds that can produce mycotoxins; dry grain before storage."),
    saq(1, T, """a) Define remote sensing. (2 marks)
b) What do GIS and GPS stand for? (1 mark)
c) Explain two applications of remote sensing in agriculture. (2 marks)""",
        [("a) Collecting information about objects/ the earth's surface without physical contact, using sensors on satellites, aircraft or drones that record reflected/ emitted electromagnetic energy", 2),
         ("b) GIS = Geographic Information System; GPS = Global Positioning System", 1),
         ("c) Any two: crop area mapping and yield estimation, crop health/ stress (NDVI), pest/ disease and drought monitoring, soil moisture, land-use change, damage assessment", 2)],
        """a) Remote sensing is collecting information about the earth's surface without touching it, using sensors on satellites, aircraft or drones that record reflected or emitted electromagnetic energy.
b) GIS stands for Geographic Information System; GPS stands for Global Positioning System.
c) (1) Crop monitoring - vegetation indices such as NDVI show crop vigour and stress from water shortage, nutrient deficiency, pests or disease, so action can be targeted. (2) Crop area mapping and yield forecasting for food security planning; also drought, flood and hail damage assessment and land-use change monitoring."""),
    saq(2, T, "Explain the application of GIS (together with GPS) in agriculture. (5 marks)",
        [("Land suitability and crop zoning by overlaying soil, slope, climate layers", 1.5), ("Precision agriculture: GPS-guided field mapping, variable-rate fertiliser/ irrigation, yield maps", 1.5),
         ("Other: irrigation planning, pest/ disease mapping, farm/ land records, market/ infrastructure planning, disaster risk; Bhutan example", 2)],
        """GIS stores, analyses and maps spatial data, and GPS gives exact locations in the field. Together they are used for: land suitability analysis and crop zoning by overlaying soil, slope, altitude, rainfall and temperature maps (e.g. where to grow rice, maize or cardamom in Bhutan); precision agriculture - GPS-located soil samples and yield maps guide variable-rate fertiliser, seed and irrigation; planning irrigation channels and watersheds; mapping pest and disease outbreaks and wildlife damage; keeping land and farm records; planning farm roads, markets and storage; and assessing flood, landslide and drought risk to farmland."""),
    saq(3, T, """a) Define regenerative agriculture and conservation agriculture. (2 marks)
b) Explain the key principles of each system. (3 marks)""",
        [("a) Regenerative: farming that restores and improves soil health, biodiversity and ecosystem functions; conservation agriculture: system based on minimal soil disturbance, permanent soil cover and crop diversification (FAO)", 2),
         ("b) CA: minimum/ zero tillage, permanent soil cover (residues/ cover crops), crop rotation/ diversification; regenerative: also living roots year-round, integrate livestock, reduce synthetic inputs, compost, agroforestry, context-specific", 3)],
        """a) Regenerative agriculture is farming that aims to restore and continually improve soil health, biodiversity, water cycles and farm ecosystems. Conservation agriculture (FAO) is a farming system that conserves soil and water through minimal soil disturbance, permanent soil cover and crop diversification.
b) Conservation agriculture rests on three principles: minimum or zero tillage; permanent organic cover of crop residues or cover crops; and diversified crop rotations and intercrops. Regenerative agriculture builds on these and adds keeping living roots in the soil as long as possible, integrating livestock and grazing, using compost and manure instead of heavy synthetic inputs, agroforestry and adapting practices to local conditions."""),
    saq(4, T, """a) Explain the benefits of regenerative and conservation agriculture for soil health, environmental sustainability and climate change mitigation. (3 marks)
b) Provide an example of practices from both systems that promote long-term agricultural productivity while minimizing environmental impacts. (2 marks)""",
        [("a) Soil: more organic matter, structure, water holding, soil life, less erosion; environment: biodiversity, less runoff/ pollution, water conservation, fewer inputs; climate: carbon sequestration, less fuel use and emissions, resilience to drought", 3),
         ("b) e.g. CA - zero-till wheat/ maize with residue mulch and legume rotation; regenerative - cover crops, rotational grazing, compost, agroforestry", 2)],
        """a) Soil health: more organic matter, better structure, water infiltration and holding capacity, more soil organisms and less erosion. Environmental sustainability: less runoff of soil, fertiliser and pesticides into rivers, more biodiversity, water saving and lower use of external inputs. Climate change mitigation: soils and plants store more carbon, less tillage burns less fuel, less synthetic nitrogen cuts nitrous oxide, and healthier soils make farms more resilient to drought and heavy rain.
b) Conservation agriculture: zero-tillage maize or wheat planted into the previous crop's residue mulch, rotated with a legume such as beans. Regenerative agriculture: growing cover crops in the fallow period, applying farmyard manure and compost, rotational grazing of cattle, and agroforestry with fruit or fodder trees on terraces."""),
]
C1 = """CASE I
Gender inequality has long been a prevalent issue in agriculture, rooted in patriarchal norms. However, over the years, various policies, and international frameworks have recognized the importance of addressing gender differences in agriculture. The United Nations' Sustainable Development Goals (SDGs), particularly Goal 5 (Gender Equality) and Goal 2 (Zero Hunger), emphasize the need to promote gender equality in the agricultural sector to achieve food security and sustainable development."""
C2 = """CASE II
The agricultural sector is particularly vulnerable to the impacts of climate change. As climate change continues, it poses significant challenges to agriculture, threatening food security, livelihoods, and overall sustainability."""
Q += case("agri2023", 1, T, C1, items=[
    ("1. Define gender equality in agriculture and what are the challenges faced by woman in participation and advancement in the agriculture sector? (5 + 10)", 15,
     [("Definition: women and men have equal rights, access to and control over resources (land, credit, inputs, extension, markets), equal voice in decisions and equal benefits", 5),
      ("Challenges: unequal land/ asset ownership, limited credit, extension and technology access, heavy workload/ unpaid care, low education/ skills, limited market access, under-representation in decision-making, social norms, wage gaps", 10)],
     "Gender equality in agriculture means women and men have equal rights, opportunities and access to and control over productive resources - land, water, credit, inputs, technology, training and markets - equal voice in decisions, and fair shares of the benefits. Challenges for women: less ownership or secure rights to land and assets (so less collateral for credit); limited access to extension, training and mechanisation designed for men; heavy workloads combining farm work with unpaid household and care work; lower literacy and technical skills; restricted mobility and market access; lower wages; few leadership roles in cooperatives and committees; and social norms that see men as 'farmers' and women as helpers."),
    ("2. What are the key challenges in promoting gender equality in Bhutan's agriculture sector?", 15,
     [("Feminisation of agriculture from male/ youth rural-urban migration, women left with heavy workload and labour shortage", 4),
      ("Limited mechanisation, extension and training reaching women; few female extension staff; low participation in leadership of groups/ cooperatives", 4),
      ("Access to finance, markets, technology; time poverty; data gaps (sex-disaggregated), gender mainstreaming capacity; norms (although matrilineal land inheritance in parts gives women land)", 7)],
     "In Bhutan, land is often inherited by daughters in many western and central communities, so women own a large share of land, yet challenges remain: rural-urban migration of men and youth leaves women and the elderly with heavy farm and household workloads (feminisation of agriculture) and labour shortages; machinery and tools are not designed for women; extension, training and new technology reach men more often, and there are few female extension officers; women are under-represented in leadership of farmer groups, cooperatives and local government; access to credit and markets is limited, especially in remote areas; time poverty limits training; sex-disaggregated data and gender analysis in planning are weak; and capacity and budgets for gender mainstreaming in the sector are limited."),
    ("3. What are the key initiatives to address gender equality in Bhutan's agriculture sector?", 20,
     [("Policy: National Gender Equality Policy, gender mainstreaming in Five-Year Plans and RNR/ MoAL strategies, gender focal persons, NCWC (now within NCWC/ Education ministry), CEDAW commitments", 6),
      ("Programmes: women's groups and cooperatives, targeted training, women-friendly farm machinery, access to credit (REDCL, BDBL priority sector loans), FSAPP/ CARLEP gender targets", 8),
      ("Data and participation: sex-disaggregated data, quotas/ encouraging women in leadership, reducing workload (water, energy, childcare), awareness on norms, monitoring and evaluation", 6)],
     "Policy: the National Gender Equality Policy and Bhutan's CEDAW commitments; gender mainstreaming in Five-Year Plans and agriculture strategies; gender focal persons in the ministry and agencies; gender-responsive planning and budgeting. Programmes: projects such as CARLEP and FSAPP set targets for women's participation; support to women's self-help groups and cooperatives in vegetables, dairy, poultry and processing; targeted training and extension, more female extension staff; women-friendly small machinery (power tillers, threshers); access to finance through rural credit and priority-sector loans; market linkages. Reducing workload: drinking water, improved cookstoves, labour-saving technology. Participation and data: encourage women into leadership of groups and local government, collect sex-disaggregated data, run awareness on shared roles, and monitor and evaluate results."),
])
Q += case("agri2023", 2, T, C2, items=[
    ("1. What is the climate change in the context of agriculture, and what are the key factors of climate change that directly impact crop production?", 15,
     [("Meaning: long-term changes in temperature, rainfall and extremes (due to greenhouse gases) affecting farming; agriculture both affected and a contributor", 5),
      ("Factors: rising temperature (heat stress, shorter crop duration), changing rainfall/ monsoon, drought and floods, extreme events (hail, windstorm, GLOF), CO₂ levels, pests/ diseases, water availability (glacier melt), soil erosion", 10)],
     "Climate change in agriculture means long-term shifts in temperature, rainfall patterns and extreme weather, caused mainly by greenhouse gases, that change growing conditions; agriculture is both affected by it and contributes to it (methane, nitrous oxide, land-use change). Key factors affecting crops: rising temperatures (heat stress at flowering, shorter crop duration, lower yields, crops moving to higher altitudes); erratic monsoon, delayed onset and dry spells; droughts and floods; more extreme events - hailstorms, windstorms, flash floods, landslides; changes in water from glacier melt and drying springs; higher CO₂ (fertilisation effect for some crops but lower quality); and new or more severe pests and diseases."),
    ("2. How can the agricultural sector adapt to and mitigate the impacts of climate change while ensuring sustainable food production and resilience for farming communities?", 15,
     [("Adaptation: climate-resilient/ drought and heat tolerant varieties, adjusted sowing dates, diversification, efficient irrigation and water harvesting, soil and water conservation, crop insurance, early warning/ agro-met advisories", 8),
      ("Mitigation: reduce emissions (efficient fertiliser, alternate wetting and drying rice, manure management), carbon sequestration (agroforestry, cover crops, organic matter), renewable energy; climate-smart agriculture, research and extension", 7)],
     "Adaptation: grow climate-resilient varieties (drought, heat, flood tolerant), adjust sowing dates and cropping calendars, diversify crops and livestock, harvest rainwater and use efficient irrigation (drip, sprinkler), conserve soil and water with terraces, mulching and cover crops, provide agro-met advisories and early warning, crop and livestock insurance, and strengthen farmer groups. Mitigation: use fertiliser efficiently, alternate wetting and drying in paddy to cut methane, manage manure (biogas), keep carbon in soils and trees through agroforestry, conservation tillage and organic matter, avoid residue burning, and use renewable energy. These together form climate-smart agriculture, backed by research, extension and finance."),
    ("3. How does climate change influence the distribution, behaviour, and prevalence of pests in agricultural and natural ecosystems, and what implications does this have for pest management strategies and crop protection?", 20,
     [("Distribution: pests move to higher altitudes/ latitudes, invasive species establish (e.g. fall armyworm in Bhutan), overwintering survival", 5),
      ("Behaviour and prevalence: faster development, more generations per year, changed timing (phenology mismatch with natural enemies), outbreaks after extremes, altered host plant resistance, vectors of diseases", 7),
      ("Implications: surveillance/ forecasting and early warning, IPM, resistant varieties, biological control, adjusted spray timing, quarantine, research and farmer training, avoiding pesticide overuse", 8)],
     "Distribution: warmer temperatures let pests and diseases spread to higher altitudes and new areas, more survive the winter, and invasive pests establish - for example fall armyworm reached Bhutan's maize in 2019. Behaviour and prevalence: higher temperatures speed up development, so insects complete more generations per year and populations build up faster; changes in timing can separate pests from their natural enemies; droughts and floods stress crops and trigger outbreaks; insect vectors spread plant viruses more widely; and higher CO₂ can change plant chemistry and pest feeding. Implications: stronger pest surveillance, forecasting and early warning; integrated pest management combining resistant varieties, cultural practices, biological control and judicious pesticide use; updated spray timings and thresholds; strict plant quarantine at borders; research on new pests and resistant varieties; and training farmers to recognise and report new pests, while avoiding overuse of chemicals that harms natural enemies and the environment."),
])
PATTERN = STANDARD
