"""ME Technical Paper III (Subject Specialisation Paper), Agriculture, BCSE 2022 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2024 Agriculture paper (the latest), so it is ADDED to the pattern. No figures in this paper.
Re-laid to the latest layout: Part II was printed as three short answers of 7, 6 and 7 marks (20); it is now four short
answers x 5 (wording kept): short answer 1 (food and nutrition security, 2+2+3) re-marked to 1+2+2; short answer 2
(citrus greening, 6) re-marked to 5; short answer 3 (3+4) split into two questions of 5 - protected agriculture (3 -> 5)
and hydroponics/ aeroponics (4 -> 5). Section B keeps its printed marks (Case I 15+15+20, Case II 30+20).
Fixed: MCQs 11 and 26 had blanks/ broken wording in the stem; MCQ 24 option d spelling (Xanthomonas campestris pv.
campestris); MCQ 30 option b 'combiner' -> 'combine harvester'.
Repeats: none found against the live Agriculture questions (Bordeaux mixture is asked differently in the bank).
Replaced by new MCQs (marked new): 6 (name of a dragon fruit variety), 7 (name of the 2022 potato variety), 9 (km of
electric fencing in 2020-21), 10 (Secretary of the former Ministry of Agriculture and Forests - out of date),
13 (largest plant cell - fibres and vessels both defensible), 15 (locations of research centres), 16 (first year of the
Bhutanese Journal of Agriculture), 21 (PHCB 2017 food-insufficiency figure) - Bhutan facts that could not be confirmed.
Bhutan figures kept (widely published, please check): MCQ 8 (BAFRA is Bhutan's NPPO), MCQ 29 (PAR 2017 poverty 8.2%).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Agriculture): BCSE 2022, batch 1"
GROUP_TAG = "agriculture2022"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "agriculture"
ADDS_TO_PAPER = True  # 2024 is the latest Agriculture paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2022 Main Examination, Technical Paper III, Agriculture", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Agriculture"

MCQ = r"""[
{
"n": 1,
"stem": "Wind velocity at any given point in time is measured by:",
"opts": [
"Barometer",
"Altimeter",
"Anemometer",
"Odometer"
]
},
{
"n": 2,
"stem": "Which one of the following is NOT an agronomic erosion prevention method?",
"opts": [
"Contour Bunding",
"Tillage",
"Contour Cultivation",
"Mulching"
]
},
{
"n": 3,
"stem": "A market phenomenon where a small change in the price of a commodity leads to considerable extension/contraction of demand is known as",
"opts": [
"relatively elastic demand.",
"perfectly inelastic demand.",
"unitary elastic demand.",
"relatively inelastic demand."
]
},
{
"n": 4,
"stem": "Which is the progeny of nucleus seed of a variety and is produced by the originating breeder?",
"opts": [
"Foundation seed",
"Certified seed",
"Nucleus Seed",
"Breeders Seed"
]
},
{
"n": 5,
"stem": "Which one of the following is not mineral plant nutrient?",
"opts": [
"Nitrogen",
"Carbon",
"Potash",
"Phosphorus"
]
},
{
"n": 6,
"stem": "Dragon fruit is released as_____________________ in Bhutan?",
"opts": [
"Zhimpeykotong Sep",
"Gewaringpa 1",
"Soekham Drukchu",
"Zhimpeykotong Phosing"
]
},
{
"n": 7,
"stem": "The new potato variety released in 2022 from NCOA- Yusipang is ____________.",
"opts": [
"Yusi Maap 2",
"Desiree",
"Nasephey Kewa Kaap",
"Yusi Maap"
]
},
{
"n": 8,
"stem": "Which agency in Bhutan is designated as the National Plant Protection Organization by International Plant Protection Convention (IPPC)?",
"opts": [
"National Plant Protection Centre (NPPC)",
"National Seed Centre (NSC)",
"Bhutan Agriculture and Food Regulatory Authority (BAFRA)",
"National Biodiversity Centre (NBC)"
]
},
{
"n": 9,
"stem": "As per the National Plant Protection Centre (NPPC), ________________of agricultural land was brought under electric fencing in the financial year 2020-2021.",
"opts": [
"580.64 km",
"4251.30 km",
"2566.00 km",
"620.70 km"
]
},
{
"n": 10,
"stem": "Who is the current Secretary of Ministry of Agriculture & Forests?",
"opts": [
"Dasho Rinzin Dorji",
"Dasho Thinley Namgyel",
"Dasho Sherub Gyaltshen",
"Dasho Tenzin Dhendup"
]
},
{
"n": 11,
"stem": "Inbreeding in cross pollinated crops increases due to________________.",
"opts": [
"population mean",
"homozygosity",
"heterozygosity",
"polyploidy"
]
},
{
"n": 12,
"stem": "The degree to which a chemical is poisonous to the insect/pathogen is its",
"opts": [
"lethal dose",
"toxicity",
"hazard rating",
"kill value"
]
},
{
"n": 13,
"stem": "What is the largest plant cell?",
"opts": [
"Prenchyma cells",
"Sieve tube cells",
"Sclerenchyma fibres",
"Xylem vessel cell"
]
},
{
"n": 14,
"stem": "The fruit which develops only from the ovary after fertilization are called",
"opts": [
"parthenocarpic fruits.",
"apomictic fruits.",
"true fruits.",
"false fruits."
]
},
{
"n": 15,
"stem": "Match the following research centers and their location correctly.",
"opts": [
"(A-II), (B-IV), (C-III), (D-I)",
"(A-III), (B-IV), (C-II), (D-I)",
"(A-I), (B-III), (C-II), (D-the)",
"(A-IV), (B-II), (C-IV), (D-I)"
]
},
{
"n": 16,
"stem": "The Bhutanese Journal of Agriculture (BJA) Volume 1 Issue I was first published in _________.",
"opts": [
"2016",
"2017",
"2018",
"2019"
]
},
{
"n": 17,
"stem": "Bordeaux mixture was discovered by:",
"opts": [
"E.J. Butler",
"P.M.A. Millardet",
"M.Tillet",
"H.A. deBary"
]
},
{
"n": 18,
"stem": "If equilibrium population level of a crop damaging insect is above the economic injury level, it is a _________________.",
"opts": [
"potential pest",
"not a pest",
"sporadic pest",
"regular pest"
]
},
{
"n": 19,
"stem": "The Aroma in the ripe fruit of apple is due to",
"opts": [
"Ethyl-2-methyl butyrate.",
"Eugenol.",
"Hexanol.",
"Isopentanol."
]
},
{
"n": 20,
"stem": "Which of the following organism is used in the preparation of vermicompost?",
"opts": [
"actinomycetes",
"azotobacter",
"eisenia foetida",
"rhizobium sps."
]
},
{
"n": 21,
"stem": "As per the Population and Housing Census of Bhutan (PHCB) 2017 of Bhutanese households reported to have experienced food insufficiency during the 12 months prior to the census.",
"opts": [
"12.6%",
"8.1%",
"6.2%",
"2.9%"
]
},
{
"n": 22,
"stem": "How many ATP are consumed/used in glycolysis to produce 4 ATP and 2 NADH molecules?",
"opts": [
"1 ATP",
"2 ATP",
"3 ATP",
"None of the above"
]
},
{
"n": 23,
"stem": "What is the optimum N:P: K ratio for balanced fertilizer use in most of the crops?",
"opts": [
"6:4:2",
"6:2:1",
"4:4:2",
"4:2:1"
]
},
{
"n": 24,
"stem": "Bacterial wilt of Solaneceous crop is caused by:",
"opts": [
"Ralstonia solanacearum",
"Pectobacterium atrosepticum",
"Erwinia carotovora",
"Xanthomonas campertris pv. Campetris"
]
},
{
"n": 25,
"stem": "The botanical form of kiwi fruit is____________.",
"opts": [
"Drupe",
"Berry",
"Pome",
"Nut"
]
},
{
"n": 26,
"stem": "Synapsis between homologous chromosome occurring during the stage of the prophase of meiosis.",
"opts": [
"Diplotene",
"Leptotene",
"Zygotene",
"Pachytene"
]
},
{
"n": 27,
"stem": "Potato tuber is scientifically called as",
"opts": [
"underground stem.",
"rhizome.",
"root.",
"seed."
]
},
{
"n": 28,
"stem": "A breeding method in self-pollinated crops where many desirable plants of similar phenotypes are selected, and their seeds are mixed to constitute new variety is known as",
"opts": [
"pure line selection.",
"mass selection.",
"pedigree selection.",
"backcross selection."
]
},
{
"n": 29,
"stem": "Based on the Poverty Analysis Report (PAR) 2017, using the updated poverty line, an estimate of _____________of the Bhutanese population are found to be poor?",
"opts": [
"12%",
"11.9%",
"8.2%",
"2.8%"
]
},
{
"n": 30,
"stem": "The farm equipment that completes both harvesting and threshing in one pass is called",
"opts": [
"reaper.",
"combiner.",
"harvester.",
"mower."
]
}
]
"""
FIX = {
    5: {"stem": "Which one of the following is NOT a mineral plant nutrient?"},
    11: {"stem": "Inbreeding in cross-pollinated crops increases ________________."},
    24: {"opts": ["Ralstonia solanacearum", "Pectobacterium atrosepticum", "Erwinia carotovora", "Xanthomonas campestris pv. campestris"]},
    26: {"stem": "Synapsis between homologous chromosomes occurs during the ________ stage of prophase I of meiosis."},
    30: {"opts": ["reaper.", "combine harvester.", "harvester.", "mower."]},
}
KEY = {
    1: ("c", "An anemometer measures wind speed; a barometer measures air pressure."),
    2: ("a", "Contour bunding is a mechanical (engineering) measure; tillage practices, contour cultivation and mulching are agronomic measures."),
    3: ("a", "Relatively elastic demand: a small price change causes a proportionately larger change in quantity demanded."),
    4: ("d", "Breeder seed is the progeny of nucleus seed, produced under the direct control of the originating breeder."),
    5: ("b", "Carbon (with hydrogen and oxygen) comes from air and water - a non-mineral nutrient; N, P and K (potash) are mineral nutrients."),
    8: ("c", "BAFRA is Bhutan's National Plant Protection Organization (NPPO) under the IPPC."),
    11: ("b", "Inbreeding increases homozygosity (and can cause inbreeding depression in cross-pollinated crops)."),
    12: ("b", "Toxicity is the inherent capacity of a chemical to poison an organism."),
    14: ("c", "True fruits develop only from the ovary; false fruits include other floral parts (e.g. apple from the thalamus)."),
    17: ("b", "P.M.A. Millardet discovered Bordeaux mixture (1882-1885) against grapevine downy mildew in France."),
    18: ("d", "If the general equilibrium population stays above the economic injury level, the insect is a regular (key/ severe) pest."),
    19: ("a", "Esters such as ethyl-2-methyl butyrate give ripe apples their characteristic fruity aroma."),
    20: ("c", "Eisenia foetida (red wiggler earthworm) is used for vermicomposting."),
    22: ("b", "Glycolysis uses 2 ATP (investment phase) and makes 4 ATP and 2 NADH, a net gain of 2 ATP."),
    23: ("d", "N:P2O5:K2O of 4:2:1 is the general ratio for balanced fertiliser use."),
    24: ("a", "Bacterial wilt of tomato, potato, brinjal and chilli is caused by Ralstonia solanacearum."),
    25: ("b", "Kiwifruit is a berry (many-seeded fleshy fruit from a superior ovary)."),
    26: ("c", "Homologous chromosomes pair (synapsis) at zygotene; crossing over occurs at pachytene."),
    27: ("a", "A potato tuber is a swollen underground stem (it has nodes - the 'eyes' - with buds)."),
    28: ("b", "Mass selection: many plants of similar phenotype are selected and their seed bulked to form the variety."),
    29: ("c", "The Poverty Analysis Report 2017 put the poverty rate at 8.2% of the population."),
    30: ("b", "A combine harvester reaps, threshes and cleans grain in one pass."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Dragon fruit (Hylocereus/ Selenicereus spp.) belongs to the family", ["Rosaceae", "Cactaceae", "Rutaceae", "Solanaceae"], "b",
            "Dragon fruit is a climbing cactus of the family Cactaceae."),
    new_mcq(2, T, "Late blight of potato is caused by", ["Alternaria solani", "Phytophthora infestans", "Ralstonia solanacearum", "Streptomyces scabies"], "b",
            "Phytophthora infestans (an oomycete) causes late blight; Alternaria solani causes early blight."),
    new_mcq(3, T, "An electric fence protects crops from wild animals mainly by", ["killing animals that touch it", "giving a short, high-voltage, low-current pulse that delivers a painful but non-lethal shock", "producing a loud noise all night", "releasing a chemical repellent"], "b",
            "Energisers send brief high-voltage, low-current pulses; the shock teaches animals to avoid the fence without killing them."),
    new_mcq(4, T, "Today, the ministry responsible for agriculture and livestock in Bhutan is the", ["Ministry of Agriculture and Forests", "Ministry of Agriculture and Livestock", "Ministry of Energy and Natural Resources", "Ministry of Industry, Commerce and Employment"], "b",
            "The former Ministry of Agriculture and Forests became the Ministry of Agriculture and Livestock; forests moved to the Ministry of Energy and Natural Resources."),
    new_mcq(5, T, "In flowering plants, sugars made in the leaves are transported to other parts mainly through", ["xylem vessels", "sieve tubes of the phloem", "sclerenchyma fibres", "cortex parenchyma"], "b",
            "Phloem sieve tubes (with companion cells) carry sugars; xylem vessels carry water and minerals."),
    new_mcq(6, T, "The main aim of plant quarantine at a country's borders is to", ["prevent the entry and spread of exotic pests and diseases through plants and plant products", "fix the market price of imported vegetables", "register new crop varieties", "certify organic farms"], "a",
            "Plant quarantine inspects, treats or rejects imported plant material to keep out pests and diseases not yet present."),
    new_mcq(7, T, "In a randomised complete block design (RCBD), plots are grouped into blocks in order to", ["increase the number of treatments", "reduce experimental error by grouping similar plots together", "avoid randomisation", "make every plot receive all treatments"], "b",
            "Blocking groups homogeneous plots (e.g. same slope or fertility), so block differences are removed from the error."),
    new_mcq(8, T, "The self-sufficiency ratio (SSR) of a food item is calculated as", ["production ÷ (production + imports - exports) × 100", "imports ÷ production × 100", "exports ÷ imports × 100", "consumption ÷ population"], "a",
            "SSR = domestic production as a percentage of domestic use (production + imports - exports)."),
    saq(1, T, """Answer the following on food and nutritional security.
a) What is food and nutritional security? (1 mark)
b) What are the four dimensions of food and nutritional security? (2 marks)
c) In your opinion, what is the current status of food and nutritional security in Bhutan and how can Bhutan achieve food and nutritional security? (2 marks)""",
        [("a) All people, at all times, have physical, social and economic access to sufficient, safe and nutritious food for an active and healthy life (FAO); nutrition security adds proper care, health, water and sanitation so the food is well used by the body", 1),
         ("b) Availability, access, utilisation, stability (each explained briefly)", 2),
         ("c) Status: food available nationally but heavy import dependence (rice, oil, meat, winter vegetables), small fragmented land, labour shortage, wildlife damage; nutrition: stunting reduced but still present, anaemia, rising overweight/ NCDs. Way forward: raise productivity (irrigation, improved seed, mechanisation, HWC control), commercialisation and markets, cut post-harvest loss, food reserves, youth in farming, diverse diets, nutrition education, school feeding, WASH", 2)],
        """a) Food security exists when all people, at all times, have physical, social and economic access to sufficient, safe and nutritious food that meets their dietary needs and food preferences for an active and healthy life (FAO). Nutritional security adds that the body can use this food well - with adequate care practices, health services, safe water and sanitation.
b) The four dimensions are: availability (enough food from production, stocks and imports); access (people can obtain it - income, prices, roads and markets); utilisation (safe, diverse diets, clean water, sanitation and health so nutrients are absorbed); and stability (availability, access and utilisation are maintained over time, despite shocks such as disasters, price rises or border closures).
c) In my view Bhutan is food secure at national level in terms of availability, but it depends heavily on imports of rice, cooking oil, meat and many vegetables (especially in winter), which makes it vulnerable to supply and price shocks, as seen during the COVID-19 border closures. Production is limited by small, steep and fragmented land, labour shortage from rural-urban migration, wildlife damage and climate risks. Child stunting has fallen but is still present, anaemia among women and children remains a concern, and overweight and non-communicable diseases are rising. Bhutan can achieve food and nutritional security by raising productivity (irrigation, improved varieties, mechanisation, farm roads, protection from wildlife), commercialising farming and linking farmers to markets, reducing post-harvest losses with storage and cold chains, keeping national food reserves, attracting youth to farming, promoting diverse local foods (pulses, vegetables, fruits, eggs, dairy), nutrition education, school feeding, and safe water and sanitation."""),
    saq(2, T, "What causes citrus greening in Bhutan? Explain the problem, causal organism (biology), symptoms, and management practices. (5 marks)",
        [("Cause and biology: Huanglongbing (HLB), phloem-limited bacterium 'Candidatus Liberibacter asiaticus', spread by the Asian citrus psyllid (Diaphorina citri) and by infected budwood/ planting material; no cure", 2),
         ("Problem and symptoms: major cause of mandarin (citrus) decline and income loss in Bhutan; blotchy mottle (asymmetric yellowing), yellow shoots, zinc-deficiency-like leaves, small lopsided fruits that stay green, bitter, aborted seeds, fruit drop, twig dieback, root decay, tree death", 1.5),
         ("Management: certified disease-free seedlings from protected nurseries, control the psyllid (insecticides, biological control e.g. Tamarixia radiata, remove Murraya hosts), remove/ destroy infected trees, quarantine on budwood movement, good nutrition, area-wide action and farmer training", 1.5)],
        """Citrus greening, or Huanglongbing (HLB), is caused by a phloem-limited, Gram-negative bacterium, 'Candidatus Liberibacter asiaticus', which cannot be cultured. It is spread by the Asian citrus psyllid (Diaphorina citri): nymphs and adults feeding on infected phloem pick up the bacterium and pass it to healthy trees for the rest of their life; it also spreads through infected budwood, grafting and nursery plants. Problem: it is a major cause of mandarin (citrus) decline in Bhutan's orchards, cutting yield and fruit quality and the cash income of farmers who depend on mandarin exports; there is no cure, so infected trees decline and die within a few years. Symptoms: blotchy mottle - asymmetric yellowing of leaves across the veins - yellowing of individual shoots ('yellow dragon'), small upright leaves like zinc deficiency, small, lopsided fruits that stay green at the bottom, taste bitter and have aborted seeds, heavy fruit drop, twig dieback, root decay and decline of the whole tree. Management: plant only certified disease-free seedlings from insect-proof nurseries; control psyllids with timely insecticide sprays, systemic insecticides and biological control (e.g. the parasitoid Tamarixia radiata), and remove alternative hosts such as Murraya; remove and destroy infected trees; enforce quarantine on moving budwood and plants; keep trees well fed; and act area-wide through farmer groups with training and surveillance."""),
    saq(3, T, "What is protected agriculture and why is it important for horticulture development in Bhutan? (5 marks)",
        [("Definition: growing crops in a modified/ controlled environment (greenhouse, polyhouse, poly tunnel, shade net, mulch, low tunnel) that protects plants from adverse weather and pests and controls temperature, light, humidity, water", 2),
         ("Importance in Bhutan: off-season and year-round vegetables in cold winters/ high altitude, cut winter imports, protection from hail, heavy monsoon rain, frost and pests, higher yield and quality, quality nursery seedlings, efficient water/ nutrient use with drip, income and jobs for youth, commercial horticulture on small land", 3)],
        """Protected agriculture (protected cultivation) is growing crops in a modified or controlled environment - greenhouses, polyhouses, plastic low tunnels, shade nets, plastic mulch - so that the crop is protected from adverse weather and pests, and temperature, light, humidity, water and nutrients can be partly controlled. It is important for horticulture in Bhutan because: cold winters and frost at mid and high altitudes stop open-field vegetable growing for several months, and polyhouses allow off-season and year-round production, reducing winter imports of vegetables; it protects crops from hail, heavy monsoon rain, frost, pests and diseases, giving higher yields and better quality produce; it is used to raise healthy nursery seedlings for vegetables and fruits; with drip irrigation it uses water and fertiliser efficiently; it gives high returns from small, steep landholdings; and it creates income and jobs, especially for youth and commercial growers near towns."""),
    saq(4, T, "Define hydroponics and aeroponics, and list down some of the major differences between them. (5 marks)",
        [("Hydroponics: growing plants without soil with roots in a nutrient solution (water culture, NFT, deep water, or inert media such as cocopeat, perlite)", 1),
         ("Aeroponics: growing plants without soil with roots hanging in air in a closed chamber, sprayed with a fine mist of nutrient solution", 1),
         ("Differences (any three): root medium (solution/ substrate vs air mist); oxygen to roots (higher in aeroponics); water and nutrient use (aeroponics less); cost and technical skill (aeroponics higher, needs misting pumps, timers); risk from pump/ power failure (aeroponics roots dry in minutes); common uses (hydroponics - leafy greens, tomatoes; aeroponics - seed potato minitubers, research)", 3)],
        """Hydroponics is growing plants without soil, with the roots in a nutrient solution - either directly in water (deep water culture, nutrient film technique) or in an inert medium such as cocopeat, perlite or gravel that is fed with the solution. Aeroponics is growing plants without soil, with the roots hanging in the air inside a closed, dark chamber and sprayed at intervals with a fine mist of nutrient solution. Differences: (1) In hydroponics the roots sit in solution or a wet substrate; in aeroponics they are suspended in air and misted. (2) Aeroponic roots get more oxygen, so growth can be faster. (3) Aeroponics uses even less water and nutrients than hydroponics. (4) Aeroponics is costlier and more technical - it needs high-pressure misting nozzles, pumps and timers - while simple hydroponic systems are cheap and easy. (5) Aeroponics is riskier: if the pump or power fails, the roots dry out within minutes, whereas hydroponic solution buffers short failures. (6) Hydroponics is widely used for leafy greens, herbs, tomatoes and strawberries; aeroponics is used mainly for producing disease-free seed potato minitubers, propagating cuttings and research."""),
]
C1 = """CASE I
Agroecological principles can contribute to creating a more sustainable, socially just, and secure global food system. Agroecological concepts and principles embrace a wide range of practices and have broad scope for implementation. This means that they have considerable resonance with other concepts, principles, and practices in the field of sustainable agriculture that also offer alternative structures to the mainstream paradigm of industrial agriculture."""
C2 = """CASE II
Global agriculture system has been changing drastically since the early domestication of plants and animals about 10000 years ago. This change has been consistent with parallel development in other sectors leading to various innovation and advancement within the sector. Similarly, the agricultural system in Bhutan has been changing since time unknown and further catalysed by planned agriculture development after 1960s. In this context answer the following questions."""
Q += case("agriculture2022", 1, T, C1, items=[
    ("1. What do you understand by agroecology and explain the five major properties of agroecology?", 15,
     [("Agroecology: application of ecological concepts and principles to the design and management of sustainable agroecosystems and food systems; a science, a set of practices and a social movement (FAO)", 5),
      ("Five properties of agroecosystems (Conway/ Marten): productivity, stability, sustainability (resilience), equitability, autonomy - each explained", 10)],
     "Agroecology is the application of ecological concepts and principles to the design and management of sustainable agricultural systems and food systems. It is at the same time a science (studying the ecology of farming systems), a set of practices (diversification, recycling, biological pest control, integration of crops, trees and livestock) and a social movement that values farmers' knowledge, local food systems and social justice (FAO). The five major properties used to judge an agroecosystem are: (1) Productivity - the output of valued products (yield, income, nutrition) per unit of land, labour or other input. (2) Stability - how constant production stays over time under normal small variations in weather, prices and other conditions. (3) Sustainability (resilience) - the ability to keep producing when subjected to stress or major shocks such as drought, floods, soil degradation or pest outbreaks, and to recover afterwards. (4) Equitability - how fairly the products and benefits are shared among the people involved (farmers, women, labourers, consumers, communities). (5) Autonomy - the degree to which the system depends on its own internal resources and decisions rather than on purchased external inputs and outside control (self-reliance). Good agroecosystems balance these properties rather than maximising productivity alone."),
    ("2. What do you understand by organic agriculture and explain how is the concepts of organic agriculture different or similar to the principles of agroecology?", 15,
     [("Organic agriculture: holistic production management system that promotes agroecosystem health, biodiversity, biological cycles and soil biological activity, avoiding synthetic fertilisers, pesticides and GMOs (Codex/ IFOAM); principles of health, ecology, fairness and care; standards and certification", 5),
      ("Similarities: both are ecological, build soil health and organic matter, recycle nutrients, use biodiversity and biological pest control, reduce external/ chemical inputs, aim at sustainability and healthy food", 5),
      ("Differences: organic is defined by standards, certification and market labels (can become input substitution or monoculture); agroecology is broader - a science, practice and movement, no certification, context-specific, includes social, economic and political aspects (equity, local food systems, farmers' knowledge), not strictly banning every synthetic input", 5)],
     "Organic agriculture is a holistic production management system that promotes and enhances agroecosystem health, including biodiversity, biological cycles and soil biological activity, using on-farm agronomic, biological and mechanical methods instead of synthetic fertilisers, synthetic pesticides and genetically modified organisms (Codex Alimentarius/ IFOAM). IFOAM's four principles are health, ecology, fairness and care. It is usually governed by standards, inspection and certification, and organic products are sold with labels. Similarities with agroecology: both are based on ecological processes; both build soil fertility through organic matter, compost, manures, legumes and crop rotation; both use diversity (mixed cropping, crop-livestock integration) and biological pest control; both reduce dependence on external chemical inputs; and both aim at sustainable production of healthy food and care for the environment and farmers. Differences: organic farming is defined by rules about permitted and prohibited inputs and is often market-driven - a large organic farm can still be a monoculture that simply substitutes approved inputs; agroecology is broader - it is a science, a practice and a social movement, has no certification, adapts principles to the local context, and also addresses social and economic questions such as equity, farmers' knowledge and rights, local markets and food sovereignty. Agroecology does not insist on a total ban on synthetic inputs, but seeks to reduce them by redesigning the farming system. Organic farming can therefore be one way of applying agroecological principles."),
    ("3. The agriculture sector in Bhutan is under immense pressure to make Bhutan food secure, hence considering this explain how is the concepts of agroecology considered in the current system of Bhutanese agriculture and will it help Bhutan to enhance its food security?", 20,
     [("Agroecology already in Bhutanese farming: traditional integrated crop-livestock-forest systems (forest litter and farmyard manure), diverse cropping and landraces (e.g. red rice, buckwheat, maize), terraces, home gardens, low chemical use, seed saving", 5),
      ("Policy and programmes: GNH and environmental conservation (constitutional forest cover), national organic policy/ programme, IPM and judicious pesticide use, sustainable land management, conservation of agrobiodiversity (gene bank, community seed banks), farmer groups and cooperatives, climate-smart agriculture", 5),
      ("Contribution to food security: resilience to climate and price shocks, diversified diets and nutrition, lower input costs and import dependence on agrochemicals, healthy soils for long-term productivity, local markets", 5),
      ("Limits and balanced view: yields may fall without enough nutrients, labour shortage, wildlife damage, small fragmented land, need research, extension and markets; combine agroecology with improved varieties, irrigation, mechanisation and targeted inputs", 5)],
     "Bhutanese farming has many agroecological features. Traditional systems integrate crops, livestock and forests: leaf litter from forests and farmyard manure from cattle maintain soil fertility; farmers grow many crops and local landraces (red rice, buckwheat, maize, millets, potatoes, chillies) on terraces, use mixed cropping, keep home gardens, save their own seed and use few chemicals. Policies reinforce this: Gross National Happiness and the constitutional requirement to keep at least 60% forest cover put environmental conservation at the centre; the national organic policy and programme promote organic production; integrated pest management and controlled use of pesticides are promoted; sustainable land management protects steep slopes from erosion; agrobiodiversity is conserved in the national gene bank and community seed banks; farmer groups and cooperatives are supported; and climate-smart and nutrition-sensitive agriculture are encouraged. Will it help food security? Partly, yes: diverse crops and livestock spread risk and make farms more resilient to climate shocks and price changes; diverse local foods improve nutrition; lower spending on imported fertilisers and pesticides cuts costs and dependence; healthy soils keep land productive in the long term; and local markets keep food and money in communities. However, agroecology alone may not close the production gap: yields can fall if nutrients are not replaced; it needs more labour when rural labour is short; wildlife damage, small fragmented holdings and limited irrigation remain; and it needs research, extension and markets. Bhutan should therefore combine agroecological principles with improved varieties, irrigation, appropriate mechanisation, protection against wildlife, targeted and judicious use of inputs, and better markets and storage - a balanced, sustainable intensification that raises production while protecting the environment."),
])
Q += case("agriculture2022", 2, T, C2, items=[
    ("1. Identify six major drivers of change that brings about the paradigm shift in agriculture sector in Bhutan. Explain in detail including challenges and opportunities.", 30,
     [("Demographic change and rural-urban migration/ youth: labour shortage, fallow land, ageing farmers - opportunity for mechanisation, youth agri-enterprises, commercial farming", 5),
      ("Climate change: erratic rainfall, drought, hail, new pests, water shortage - opportunity for climate-smart agriculture, irrigation, resilient varieties, higher-altitude crops", 5),
      ("Markets, urbanisation and changing diets: growing urban demand, import competition, price volatility - opportunity for commercialisation, value chains, processing, import substitution, exports (e.g. high-value crops)", 5),
      ("Technology and innovation: mechanisation, improved varieties, protected cultivation, ICT - challenges of cost, skills, small terraced plots - opportunity for higher productivity and youth appeal", 5),
      ("Policy and institutions: Five-Year Plans, food self-sufficiency/ security goals, organic policy, farm roads, irrigation, credit, cooperatives - challenge of implementation and coordination; opportunity of public support", 5),
      ("Natural resource and land constraints including human-wildlife conflict: small fragmented steep land, land conversion, crop loss to wildlife - opportunity for electric fencing, land pooling/ consolidation, sustainable land management", 5)],
     "Six drivers of change in Bhutanese agriculture: (1) Demographic change and rural-urban migration - youth leave villages for towns and jobs, causing farm labour shortage, ageing farmers and fallow land (challenge); the opportunity is mechanisation, labour-saving technology and attracting educated youth into commercial farming and agri-enterprises. (2) Climate change - erratic monsoon, dry spells, hailstorms, floods, drying water sources and new pests and diseases threaten yields; opportunities lie in climate-smart agriculture, efficient irrigation, resilient varieties and new crops at higher altitudes. (3) Markets, urbanisation and changing diets - growing urban populations demand more rice, vegetables, meat and processed food; Bhutanese produce competes with cheaper imports and faces price swings and poor market access; opportunities are commercialisation, value chains, processing, cold storage, import substitution and exports of high-value niche products. (4) Technology and innovation - power tillers, transplanters, threshers, improved seeds, protected cultivation, irrigation technology and ICT are changing farming; challenges are cost, skills and small terraced plots; opportunities are higher productivity, less drudgery and making farming attractive to youth. (5) Policy and institutional support - planned development through Five-Year Plans since the 1960s, food self-sufficiency and security goals, the organic policy, farm roads, irrigation schemes, research and extension centres, credit and cooperatives; challenges are coordination, implementation and sustaining investments; opportunities are strong government backing and donor projects. (6) Natural resource limits and human-wildlife conflict - small, steep and fragmented landholdings, conversion of farmland to urban uses, soil erosion and heavy crop losses to wild boar, deer, monkeys and elephants; opportunities include electric fencing, land pooling and consolidation, sustainable land management and community-based crop protection. Together these drivers are shifting Bhutanese agriculture from subsistence farming towards a more commercial, market-oriented and technology-based sector."),
    ("2. To address challenges of agriculture development, the global agricultural communities have come up with many innovations and interventions such as precision farming. Identify and detail at least four major innovations in modern agriculture and explain its implementations in Bhutan?", 20,
     [("Precision farming: GPS, sensors, remote sensing/ drones, soil testing and variable-rate application of water, fertiliser and pesticides; in Bhutan: soil fertility maps, GIS land suitability, drone trials, limited by small plots - adapt at scheme level", 5),
      ("Farm mechanisation and automation: power tillers, transplanters, harvesters, threshers, mini machines for terraces; in Bhutan: machinery hiring services, training of operators, subsidies, design for small terraces", 5),
      ("Protected cultivation, hydroponics and micro-irrigation: polyhouses, drip/ sprinkler; in Bhutan: greenhouses for off-season vegetables, youth hydroponic ventures, drip for water-scarce areas", 5),
      ("Digital/ ICT agriculture and improved genetics: mobile advisories, e-marketing, weather and pest alerts, databases; improved/ hybrid and climate-resilient varieties, tissue culture, biocontrol; in Bhutan: variety releases, agro-met advisories, online marketing platforms", 5)],
     "(1) Precision farming uses GPS, sensors, satellite images, drones and soil testing to apply the right amount of water, fertiliser, seed and pesticide at the right place and time (variable-rate application), raising efficiency and cutting waste. In Bhutan, soil testing and soil fertility maps, GIS-based land suitability and crop zoning, and trials of drones for crop monitoring and spraying are the main forms; full precision farming is limited by small terraced plots, so it fits best at the level of large schemes, commercial farms and planning. (2) Farm mechanisation and automation - tractors, power tillers, rice transplanters, reapers, combine harvesters, threshers and small machines - reduce drudgery and labour needs. Bhutan promotes power tillers, threshers, mini-tillers and transplanters through machinery hiring services, operator training and support, and adapts machines to small, steep fields to deal with labour shortage. (3) Protected cultivation, hydroponics and micro-irrigation - polyhouses and greenhouses, soilless cultivation and drip or sprinkler irrigation give high yields with less water and allow off-season production. Bhutan supports greenhouses for winter vegetables and nurseries, youth enterprises in hydroponics, and drip and sprinkler systems in water-scarce areas, together with water harvesting. (4) Digital agriculture and improved genetics - mobile phone advisories, weather and pest alerts, e-marketing platforms and farm databases help farmers decide and sell better; improved, hybrid and climate-resilient varieties, tissue-culture planting material and biological control raise productivity. In Bhutan, research centres release improved crop varieties, agro-met and pest advisories are shared through media and phones, and online and cooperative marketing links farmers with buyers. Others include solar electric fencing against wildlife, biotechnology and renewable-energy-based processing. For these innovations to work in Bhutan they must be affordable, suited to small farms, backed by training and extension, and linked to markets."),
])
PATTERN = STANDARD
