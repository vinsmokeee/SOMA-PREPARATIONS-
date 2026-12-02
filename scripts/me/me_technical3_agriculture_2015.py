"""ME Technical Paper III (Subject Specialisation Paper), Agriculture, BCSE 2015 - real paper (RCSC PDF; exam held 11 Oct 2015).
Standard pattern, same as the 2024 Agriculture paper (the latest): 30 MCQs, 4 short answers x 5, two 50-mark cases (answer one).
Re-layout: marks already match. Short answer 2 printed its first question (the agency) without a letter: it is now part a)
(1 mark) and the four research types are parts b) to e) (1 mark each). Each case is printed as one essay with marks per
component; each component is one case question here (Case 1: five x 10; Case 2: 10 + 20 + 20), wording kept.
Repeats (same question already live for Agriculture, recorded as 2015 appearances, NOT loaded and not padded):
MCQ 5 (Golden rice biosynthesises beta-carotene: identical stem), 10 (bulk density of agricultural soils), 17 (nitrate lost by
denitrification), 20 (allelopathy), 29 (urea for 100 kg nitrogen). So Part I has 25 MCQs here.
Kept although similar to a live item: MCQ 25 (potato pathogen of the Irish famine; the only similar live item, 'Late blight of
potato is caused by', is a NEW question Claude wrote for 2022); short answer 3 (genus names of five cereals; live MCQs ask single
binomials such as Triticum aestivum and Fagopyrum esculentum).
Replaced by a new MCQ of the same kind (marked new): 18 (yields on experimental plots under the best technology: 'potential yield'
and 'attainable yield' are both used for this in the yield-gap literature, so two options are defensible) -> N1.
Fixes: MCQ 24 option 'El nino' -> 'El Nino'; MCQ 29 not loaded (repeat).
Facts checked on the web: RNR Research Policy of Bhutan 2012 and the Council for RNR Research of Bhutan (CoRRB), which coordinated
RNR research for the ministry (The Bhutanese, 'Cabinet approves RNR Research Policy', https://thebhutanese.bt/cabinet-approves-rnr-research-policy/;
policy text https://policy.asiapacificenergy.org/node/78). The ministry has since been reorganised (Ministry of Agriculture and
Livestock, 2023): the model answer says CoRRB for 2012-2015 and asks the marker to accept the current research body - FLAGGED.
Short answer 4 c): Biosafety Act of Bhutan 2015 prohibits GMOs capable of reproducing; non-viable GM products may be imported after
risk assessment and approval (FAO GM Foods Platform, Bhutan country page, https://www.fao.org/gm-platform/browse-information/country-details/bhutan/en),
so the statement is False.
Case 1 (history of extension in Bhutan) and Case 2 (Mountain Hazelnuts as FDI) model answers give history in general terms;
an agriculture officer should check dates and present set-up (FLAGGED).
Figures: none.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Agriculture): BCSE 2015, batch 1"
GROUP_TAG = "agri2015"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "agriculture"
ADDS_TO_PAPER = True  # 2024 is the latest Agriculture paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2015 Main Examination, Technical Paper III, Agriculture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Agriculture"

MCQ = r"""[
{
"n": 1,
"stem": "The industrial process by which ammonia (for fertilizer production) is made from nitrogen is called:",
"opts": [
"Linde-Hampson process",
"Haber-Bosch process",
"KM-CDR process",
"Castner-Kellner process"
]
},
{
"n": 2,
"stem": "Glyphosate is a common herbicide used all over the world, including Bhutan, as an effective control of weeds. It is marketed under the trade name of:",
"opts": [
"Avenge",
"Checkmate",
"Dacthal",
"Roundup"
]
},
{
"n": 3,
"stem": "Growing of plants in water in combination with animals such as fish, snails, etc, is called:",
"opts": [
"Hydroponics",
"Aquaculture",
"Aquaponics",
"Aquanomics"
]
},
{
"n": 4,
"stem": "In order to hasten the artificial ripening of mango fruits, some bad traders are known to apply a chemical on the fruits. This chemical is:",
"opts": [
"Calcium carbide",
"Calcium carbonate",
"Boric acid",
"Zinc sulphate"
]
},
{
"n": 5,
"stem": "Golden rice, although a GMO crop, has earned much fame for its ability to biosynthesize:",
"opts": [
"Folic acid",
"Beta-carotene",
"Vitamin C",
"Vitamin D"
]
},
{
"n": 6,
"stem": "Millets are drought tolerant crops and hardy plants. As a diet from health perspective they are even known to be better than rice or wheat although people consume relatively less of this amazing cereal. The most widely grown species is:",
"opts": [
"Foxtail millet",
"Finger millet",
"Pearl millet",
"Proso millet"
]
},
{
"n": 7,
"stem": "EM (Effective Microorganism) technology, which has now become popular worldwide as an alternative to chemical fertilizers and pesticides, was developed by a scientist from:",
"opts": [
"Thailand",
"Japan",
"India",
"China"
]
},
{
"n": 8,
"stem": "Chilli peppers are native to which continent:",
"opts": [
"Asia",
"Africa",
"South America",
"Europe"
]
},
{
"n": 9,
"stem": "Which of the following is not in the same genus as the other three:",
"opts": [
"Potato",
"Tomato",
"Chilli",
"Eggplant"
]
},
{
"n": 10,
"stem": "The bulk density (dry mass per unit volume) of typical agricultural soils is near:",
"opts": [
"1300 kg/m3",
"2000 kg/m3",
"3000 kg/m3",
"3500 kg/m3"
]
},
{
"n": 11,
"stem": "The Headquarter of FAO (Food and Agriculture Organisation) is in:",
"opts": [
"Brussels",
"Geneva",
"Rome",
"Paris"
]
},
{
"n": 12,
"stem": "Hornblende is a kind of:",
"opts": [
"Whiskey made from barley",
"Vodka made from wheat",
"Primary soil mineral",
"Blending technique"
]
},
{
"n": 13,
"stem": "Soil texture relates to its:",
"opts": [
"Profile",
"Particle size",
"Colour",
"Mineral content"
]
},
{
"n": 14,
"stem": "Which of the following has the smallest particle size:",
"opts": [
"Silt",
"Fine sand",
"Clay",
"Coarse sand"
]
},
{
"n": 15,
"stem": "Plants have evolved to develop certain special tissues to adapt to their environment. One such amazing tissue is the aerenchymatous tissue. Which of the following has it:",
"opts": [
"Maize",
"Rice",
"Buckwheat",
"Millet"
]
},
{
"n": 16,
"stem": "The other term for hybrid vigour is:",
"opts": [
"Heterosis",
"Homozygosity",
"Epistasis",
"Pluralism"
]
},
{
"n": 17,
"stem": "Nitrate-nitrogen can be lost from soil to the atmosphere by conversion to gaseous N2O or N2 under anaerobic conditions by a variety of bacteria. This process is called:",
"opts": [
"Nitrification",
"Denitrification",
"Ammonification",
"Nitrogen mineralization"
]
},
{
"n": 18,
"stem": "Crop yields obtained on experimental plots under best available technology is called:",
"opts": [
"Actual yield",
"Record yield",
"Attainable yield",
"Potential yield"
]
},
{
"n": 19,
"stem": "Kjeldahl analysis is a simple technique to measure in plant materials the:",
"opts": [
"Total nitrogen",
"Total lipids",
"Total carbohydrates",
"Total minerals"
]
},
{
"n": 20,
"stem": "The interference exerted by a plant onto its neighbours by way of releasing chemical substances is termed:",
"opts": [
"Allelopathy",
"Antipathy",
"Encephalopathy",
"Enteropathy"
]
},
{
"n": 21,
"stem": "The practice of planting one crop within open areas of another, usually in alternating rows, in the same field is called:",
"opts": [
"Intercropping",
"Mixed cropping",
"Relay cropping",
"Cover cropping"
]
},
{
"n": 22,
"stem": "A researcher wishes to examine the impact of a training program imparted to farmers. He gives the training to 25 farmers. Their skills and knowledge were assessed individually before and after the training so that the impact could be assessed. Which of the following statistical test is appropriate in this case:",
"opts": [
"2 sample student t-test",
"Paired t-test",
"Chi-square test of independence",
"ANOVA"
]
},
{
"n": 23,
"stem": "The “Dust Bowl” event in the 1930s happened in:",
"opts": [
"USA",
"England",
"USSR",
"Australia"
]
},
{
"n": 24,
"stem": "The “Dust Bowl” event is attributed to:",
"opts": [
"Climate change",
"El nino",
"Unsustainable farming practices",
"The Great Depression"
]
},
{
"n": 25,
"stem": "Which of the following pathogen affecting potato was responsible for The Great Famine in Ireland in the 1840s that resulted in the deaths of millions and mass emigration to USA, Canada and elsewhere:",
"opts": [
"Phytophthora infestans",
"Erysiphe cichoracearum",
"Botrytis cinerea",
"Fusarium oxysporum"
]
},
{
"n": 26,
"stem": "In 1962, a book titled “Silent Spring” was published. It talked about the indiscriminate use of chemical pesticides on farms and the devastating effects on environment. Although it received fierce opposition from chemical companies, the book became so famous that it inspired a wave of environmental movements. Who was the author of “Silent Spring”?",
"opts": [
"Sir Bobby Charlton",
"Clifford Geertz",
"Jeff Goodwell",
"Rachel Carson"
]
},
{
"n": 27,
"stem": "Which of the following crops has the highest tolerance to salinity?",
"opts": [
"Bean",
"Maize",
"Wheat",
"Barley"
]
},
{
"n": 28,
"stem": "When supply increases in an agricultural market, farmers’ earnings might fall because:",
"opts": [
"Supply is price elastic",
"Demand is price inelastic",
"The government buys up all the excess production",
"All output must be sold at a maximum price"
]
},
{
"n": 29,
"stem": "If a farmer wants to apply 100 kg nitrogen, how much urea should be use?",
"opts": [
"40 kg",
"87 kg",
"115 kg",
"217 kg"
]
},
{
"n": 30,
"stem": "Silt has intermediate characteristics between:",
"opts": [
"Sand and loam",
"Clay and loam",
"Loam and gravel",
"Sand and clay"
]
}
]"""
KEY = {
    1: ("b", "The Haber-Bosch process combines nitrogen and hydrogen over an iron catalyst at high temperature and pressure to make ammonia."),
    2: ("d", "Roundup (Monsanto, now Bayer) is the best-known trade name of glyphosate."),
    3: ("c", "Aquaponics combines aquaculture (fish, snails) with hydroponics: fish waste feeds the plants and the plants clean the water."),
    4: ("a", "Calcium carbide releases acetylene gas, which ripens fruit like ethylene; its use is banned because it can carry arsenic and phosphorus impurities."),
    6: ("c", "Pearl millet is the most widely grown millet, about half of world millet area (India and Africa)."),
    7: ("b", "EM technology was developed by Professor Teruo Higa of the University of the Ryukyus, Okinawa, Japan."),
    8: ("c", "Capsicum peppers are native to the Americas; wild chillies come from South America (Bolivia region), and only South America among the options is in the Americas."),
    9: ("c", "Chilli belongs to the genus Capsicum; potato (Solanum tuberosum), tomato (Solanum lycopersicum) and eggplant (Solanum melongena) are all Solanum."),
    11: ("c", "FAO has its headquarters in Rome, Italy."),
    12: ("c", "Hornblende is an amphibole, a primary (rock-forming) mineral that weathers to form soil."),
    13: ("b", "Soil texture is the relative proportion of sand, silt and clay, i.e. particle size."),
    14: ("c", "Clay particles are smaller than 0.002 mm, smaller than silt (0.002-0.05 mm) and sand."),
    15: ("b", "Rice has aerenchyma (air spaces) in roots and stems, letting oxygen reach the roots in flooded soil."),
    16: ("a", "Hybrid vigour is heterosis: the F1 outperforms the mean (or better) parent."),
    19: ("a", "The Kjeldahl method digests the sample in sulphuric acid and measures total (organic + ammonium) nitrogen; protein = N x 6.25."),
    21: ("a", "Growing two or more crops together in the same field in a pattern, such as alternate rows, is intercropping (row intercropping)."),
    22: ("b", "The same 25 farmers are measured before and after, so the observations are paired: use the paired t-test."),
    23: ("a", "The Dust Bowl struck the southern Great Plains of the USA in the 1930s."),
    24: ("c", "Severe drought struck land whose grass cover had been ploughed out and over-farmed; the unsustainable farming practices are the accepted cause of the soil blowing."),
    25: ("a", "Late blight, caused by Phytophthora infestans, destroyed Ireland's potato crop in 1845-1849."),
    26: ("d", "Silent Spring (1962) was written by the American biologist Rachel Carson."),
    27: ("d", "Barley is the most salt-tolerant of the field crops listed; beans are very sensitive, maize moderately sensitive and wheat moderately tolerant."),
    28: ("b", "Demand for food is price inelastic, so a bigger supply makes prices fall more than quantity sold rises, and total earnings fall."),
    30: ("d", "Silt particles (0.002-0.05 mm) lie between clay (<0.002 mm) and sand (0.05-2 mm) in size and properties."),
}
FIX = {24: {"opts": ["Climate change", "El Nino", "Unsustainable farming practices", "The Great Depression"]}}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX)
Q += [
    new_mcq(1, T, "The difference between the yield obtained on research station plots and the average yield obtained on farmers' fields is called the", ["Yield gap", "Harvest index", "Yield plateau", "Economic yield"], "a",
            "The yield gap is the difference between the yield achievable with the best technology (research plots) and the actual average farm yield."),
]
POLICY = ["CoRRB answered for the 2012-2015 period; RNR research was reorganised under the Ministry of Agriculture and Livestock in 2023 - an agriculture officer should confirm what to accept as the current body."]
Q += [
    saq(1, T, "What does Food Fortification mean and what is its purpose? Give 3 examples of fortified food.",
        [("Meaning: deliberately adding essential micronutrients (vitamins and minerals) to commonly eaten foods or condiments during processing", 1.5),
         ("Purpose: prevent or correct micronutrient deficiencies (iodine, iron, vitamin A, folic acid, zinc, vitamin D) in the population at low cost without changing eating habits; public health benefit (anaemia, goitre, neural tube defects)", 2),
         ("Three examples, 0.5 each: iodised salt; fortified rice/ wheat flour (iron, folic acid, B vitamins); vitamin A and D fortified milk/ edible oil; fortified breakfast cereals; double-fortified salt", 1.5)],
        """Food fortification is the deliberate addition of essential micronutrients - vitamins and minerals such as iodine, iron, zinc, folic acid, vitamin A and vitamin D - to foods or condiments that people commonly eat, usually during processing, to raise their nutritional value.
Purpose: to prevent or correct micronutrient deficiencies (\"hidden hunger\") in the population, such as iodine deficiency disorders (goitre), iron-deficiency anaemia, vitamin A deficiency and neural tube defects, in a cheap and effective way that reaches many people without asking them to change what they eat. It improves public health, child growth and work capacity.
Examples: (1) iodised salt (Bhutan has iodised all edible salt for decades); (2) fortified rice or wheat flour with iron, folic acid and B vitamins (fortified rice is served in Bhutanese school feeding); (3) milk or edible oil fortified with vitamins A and D. Others: fortified breakfast cereals, double-fortified salt (iodine + iron)."""),
    saq(2, T, """The RNR Research Policy of Bhutan was approved in 2012. Answer part a), then give an example each to describe the four types of research in parts b) to e).
a) Which government agency in Bhutan oversees the RNR Research Policy 2012? (1 mark)
b) Basic research (1 mark)
c) Applied research (1 mark)
d) Adaptive research (1 mark)
e) Policy research (1 mark)""",
        [("a) Council for RNR Research of Bhutan (CoRRB) under the then Ministry of Agriculture and Forests (accept the current research body of the Ministry of Agriculture and Livestock)", 1),
         ("b) Basic: generates new fundamental knowledge without immediate use, e.g. studying the genetics/ genome or physiology of cold tolerance in traditional rice", 1),
         ("c) Applied: solves a specific practical problem, e.g. developing/ testing a blast-resistant rice variety or a fertiliser recommendation", 1),
         ("d) Adaptive: tests and adjusts an existing technology to local conditions/ farmers' fields, e.g. on-farm trials of an imported maize hybrid or power tiller in a gewog", 1),
         ("e) Policy: provides evidence for decisions, e.g. study of the impact of rice import tariffs/ subsidies or of human-wildlife conflict compensation on farmers", 1)],
        """a) The RNR research policy is overseen by the Council for RNR Research of Bhutan (CoRRB), which coordinated, prioritised and evaluated research for the then Ministry of Agriculture and Forests (the research centres, now Agriculture Research and Development Centres, carried out the research). Since 2023 the work is under the Ministry of Agriculture and Livestock.
b) Basic research produces new fundamental knowledge without an immediate practical aim - e.g. studying the genes or physiology that give a traditional Bhutanese red rice its cold tolerance.
c) Applied research uses knowledge to solve a specific practical problem - e.g. breeding and testing a blast-resistant rice variety, or working out the best fertiliser dose for maize.
d) Adaptive research tests and adjusts a technology developed elsewhere to local conditions, usually on farmers' fields - e.g. on-farm trials of an imported maize hybrid or a new rice transplanter in different gewogs before it is recommended.
e) Policy research provides evidence for government decisions - e.g. a study of how rice import tariffs, input subsidies or compensation schemes for wildlife damage affect farmers' income and production.""",
        issues=POLICY),
    saq(3, T, """For each of the following common cereals grown in Bhutan, give the Latin name. The first part of the name, at the genus level, is enough (e.g. for oat, it is Avena).
a) Rice (1 mark)
b) Wheat (1 mark)
c) Barley (1 mark)
d) Maize (1 mark)
e) Buckwheat (1 mark)""",
        [("a) Oryza (O. sativa)", 1), ("b) Triticum (T. aestivum)", 1), ("c) Hordeum (H. vulgare)", 1), ("d) Zea (Z. mays)", 1),
         ("e) Fagopyrum (F. esculentum, sweet; F. tataricum, bitter)", 1)],
        """a) Rice - Oryza (Oryza sativa).
b) Wheat - Triticum (Triticum aestivum, bread wheat).
c) Barley - Hordeum (Hordeum vulgare).
d) Maize - Zea (Zea mays).
e) Buckwheat - Fagopyrum (Fagopyrum esculentum, sweet buckwheat, and Fagopyrum tataricum, bitter buckwheat, both grown in Bhutan; buckwheat is a pseudo-cereal)."""),
    saq(4, T, """Write True or False for each of the following 5 statements.
a) Green Revolution advocated organic farming. (1 mark)
b) In Conservation Agriculture, no agrochemicals are used. (1 mark)
c) Import of GMO products, including for pharmaceutical purposes, is not allowed in Bhutan. (1 mark)
d) C4 plants are more water-efficient than C3 plants. (1 mark)
e) Rice is a C3 plant. (1 mark)""",
        [("a) False: it relied on high-yielding varieties, chemical fertilisers, pesticides and irrigation", 1),
         ("b) False: CA is minimum/ no tillage, permanent soil cover and crop rotation; herbicides and fertilisers may be used", 1),
         ("c) False: only GMOs able to reproduce are prohibited; non-viable GM products may be imported after risk assessment and approval (Biosafety Act 2015)", 1),
         ("d) True: C4 photosynthesis concentrates CO2, so stomata can stay more closed and less water is lost per unit of dry matter", 1),
         ("e) True: rice (like wheat, barley) is a C3 plant; maize, sorghum and sugarcane are C4", 1)],
        """a) False. The Green Revolution of the 1960s-70s promoted high-yielding varieties together with chemical fertilisers, pesticides and irrigation - the opposite of organic farming.
b) False. Conservation agriculture rests on three principles - minimum or no tillage, permanent soil cover and crop rotation/ diversification. It does not forbid agrochemicals; herbicides are often used for weed control in no-till systems, and fertilisers are used as needed.
c) False. Under the Biosafety Act of Bhutan 2015, GMOs that can reproduce (viable seeds, live organisms) are prohibited, but non-viable GM products (processed food, feed, medicines) may be imported after risk assessment and approval by the competent authority.
d) True. C4 plants (maize, sorghum, sugarcane) concentrate CO2 around Rubisco, so they photosynthesise with partly closed stomata and have higher water-use efficiency than C3 plants.
e) True. Rice is a C3 plant (as are wheat, barley and most crops)."""),
]
EXT = ["History and present set-up of extension written in general terms: an agriculture officer should confirm dates, names and the post-2023 set-up."]
C1 = """Case Study 1
Write an essay titled "Agriculture Extension in Bhutan". It should cover a brief history of agriculture extension in Bhutan, how it is currently set up and functioning, what the achievements are so far, the gaps/ weaknesses that you see, and your views on how agriculture extension can be improved."""
C2 = """Case Study 2
Bhutan has opened its door to Foreign Direct Investment (FDI), including in the RNR sector. Mountain Hazelnut Ventures Ltd is an example of an agro-based FDI company in Bhutan and has been in operation for the last several years."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("agri2015", 1, T, C1, items=[
    it("1. Give a brief history of agriculture extension in Bhutan.", 10,
       [("Beginnings with planned development: First Five-Year Plan (1961), agriculture department, demonstration/ government farms, seed and input distribution, training of village-level/ extension workers, help from India, Japan (Dasho Nishioka) and others", 4),
        ("Expansion: extension agents posted in Dzongkhags then gewogs, RNR approach (agriculture, livestock, forestry together) and gewog RNR extension centres (1990s-2000s), research centres linked to extension, farmer groups and cooperatives, commercialisation in later plans", 4),
        ("Organised clearly, with approximate periods and examples", 2)],
       """Organised agriculture extension began with planned development in the 1960s. With the First Five-Year Plan (1961) the government set up an agriculture department, government and demonstration farms and seed and input supply, and trained village-level extension workers, with help from India; Japanese expert Dasho Keiji Nishioka (from 1964) introduced improved vegetables, paddy methods and farm machinery at Paro. In the 1970s-80s extension staff were posted to the Dzongkhags and technologies such as improved varieties, fertilisers, power tillers and irrigation were promoted with heavy subsidies.
From the 1990s the renewable natural resources (RNR) approach brought agriculture, livestock and forestry together; extension agents were placed in every gewog and RNR extension centres were built, linked to the RNR research centres (now Agriculture Research and Development Centres) that tested technologies for each agro-ecological zone. Later plans added farmer groups and cooperatives, commercialisation, marketing support and specialised programmes (organic farming, horticulture, mechanisation, irrigation and fencing)."""),
    it("2. How is agriculture extension currently set up and how does it function?", 10,
       [("Structure: ministry (MoAL) departments and national centres set programmes and technical support; research centres (ARDCs) supply technologies; Dzongkhag agriculture sector; gewog agriculture extension officers at the RNR/ gewog centre working with farmers", 5),
        ("Functioning: farmer training, demonstrations, field days, farmer field schools, input and seed/ seedling supply, programme implementation (irrigation, fencing, mechanisation), data collection, advice and problem solving, links to markets, digital/ media extension", 5)],
       """Set-up: the Ministry of Agriculture and Livestock (through its departments and national centres, e.g. for organic agriculture, horticulture, mechanisation, seeds) sets policies and programmes and gives technical support; the Agriculture Research and Development Centres develop and test technologies for their regions; each Dzongkhag has an agriculture sector headed by the Dzongkhag Agriculture Officer; and in every gewog an agriculture extension officer, working from the gewog office/ RNR centre with livestock staff, serves the farmers.
Functioning: extension officers plan activities with the gewog and farmer groups; train farmers; set up demonstrations, field days and farmer field schools; supply improved seeds, seedlings, tools and machinery under government schemes; implement programmes such as irrigation, land development and wildlife fencing; advise on pests and diseases; collect production data; help groups and cooperatives reach markets; and increasingly use radio, TV, SMS and social media. (Since 2023 extension staff work under the Dzongkhag/ gewog administration; markers accept a correct description of the current set-up.)"""),
    it("3. What are the achievements of agriculture extension so far?", 10,
       [("Production and technology: improved varieties and practices adopted (rice, maize, potato, vegetables, fruit), mechanisation (power tillers), irrigation, higher yields, cash crops (potato, cardamom, mandarin, apple, areca)", 4),
        ("Income, food security and markets: rural incomes, nutrition, reduced poverty, farmer groups/ cooperatives, commercial farms, exports of cash crops", 3),
        ("Services and reach: extension staff in every gewog, farmer training, organic and sustainable practices, quick response to pests/ disasters, fencing and HWC support", 3)],
       """1. Technology adoption: improved rice, maize, wheat and potato varieties, vegetables and fruit trees (apple, mandarin, areca, cardamom) and better practices have spread to most villages, raising yields.
2. Mechanisation and infrastructure: power tillers and other machines are widely used, irrigation schemes and farm roads were built, and electric and chain-link fencing has reduced crop losses to wildlife.
3. Cash crops and income: potato, cardamom, mandarin, apple and vegetables became important sources of cash and exports, reducing rural poverty and improving food security and nutrition.
4. Organisation: many farmer groups and cooperatives were formed for production and marketing; commercial and youth farms have started.
5. Reach and response: an extension officer is present in every gewog, so farmers get advice, inputs and training close to home, and outbreaks of pests or diseases (e.g. citrus problems, fall armyworm) and disasters can be addressed quickly; organic and sustainable practices have been promoted."""),
    it("4. What gaps or weaknesses do you see in agriculture extension in Bhutan?", 10,
       [("Capacity and resources: one officer for a large, scattered gewog, many non-technical/ administrative duties, limited budget, transport and skills in new areas (marketing, ICT, agribusiness)", 4),
        ("Approach: top-down, target and input-distribution driven, dependency on free inputs, weak research-extension-farmer linkage and feedback, little attention to markets/ value chains and to women and youth", 4),
        ("Results: low adoption in some areas, weak monitoring/ evaluation, fallow land and food imports still high", 2)],
       """1. Too few staff for the work: usually one agriculture officer covers a large, scattered gewog with difficult terrain and limited transport, and spends much time on administration, data collection and distributing inputs rather than advising farmers.
2. Top-down, supply-driven approach: programmes are often designed centrally with targets for inputs or area, rather than based on farmers' needs; free distribution has created dependency.
3. Weak links between research, extension and farmers: technologies are not always suited to farmers' conditions, and farmers' problems do not flow back to research.
4. Limited skills in new areas: marketing, value chains, agribusiness, post-harvest, climate-smart practices and digital tools.
5. Little focus on markets and profitability, so extra production often cannot be sold at a good price.
6. Weak monitoring and evaluation of impact, and limited attention to women, youth and commercial farmers.
7. As a result, despite large investment, adoption is uneven, fallow land is increasing and food imports remain high."""),
    it("5. What are your views on how agriculture extension can be improved?", 10,
       [("Demand-driven, farmer-centred approach: participatory planning, farmer field schools, lead/ contact farmers, farmer groups and cooperatives, focus on women and youth", 3),
        ("Market and value-chain orientation: link production to markets, agribusiness, commercial farming, post-harvest and processing, public-private partnership", 3),
        ("Capacity and tools: more and better-trained staff, reduce non-technical work, transport, ICT/ digital extension (apps, SMS, social media), strong research-extension linkage", 3),
        ("Monitoring/ evaluation and targeted support instead of blanket free inputs", 1)],
       """1. Make extension demand-driven and participatory: plan with farmers and farmer groups, use farmer field schools, lead farmers and farmer-to-farmer learning, and give special attention to women, youth and commercial farmers.
2. Shift from production targets to markets and incomes: link farmers with buyers, schools, hotels and processors; promote value chains, post-harvest handling, processing and agribusiness; work with the private sector and cooperatives.
3. Build capacity: more extension staff in large gewogs, regular in-service training in marketing, climate-smart agriculture and ICT, reduced administrative load, and transport and budget for field work.
4. Use digital tools: mobile apps, SMS advisories, social media, radio and video to reach more farmers with timely information on weather, pests and prices.
5. Strengthen the research-extension-farmer linkage: joint on-farm trials and feedback so that technologies fit local conditions.
6. Replace blanket free inputs with targeted, cost-shared support and monitor results, so that resources go where they have the greatest impact."""),
], issues=EXT)
FDI = ["Facts about Mountain Hazelnuts and the FDI policy are given in general terms: an agriculture officer should check them before publishing."]
Q += case("agri2015", 2, T, C2, items=[
    it("1. Describe your general understanding of FDI.", 10,
       [("Definition: investment by a foreign person/ company to set up or acquire a lasting interest and control (commonly 10% or more of shares) in a business in another country, as opposed to portfolio investment", 4),
        ("Forms and purpose: greenfield, joint venture, acquisition; brings capital, technology, skills, markets, jobs, exports; host country regulates by FDI policy (Bhutan FDI Policy 2010, later revised; priority/ restricted sectors, minimum investment, ownership limits)", 4),
        ("Example in Bhutan: Mountain Hazelnut Ventures, hotels, IT, manufacturing", 2)],
       """Foreign direct investment (FDI) is investment made by a foreign individual or company to establish a lasting interest in, and a significant degree of control over, a business in another country (by convention ownership of 10% or more of the voting shares). It differs from portfolio investment, which buys shares or bonds without management control.
FDI may be a new (greenfield) enterprise, a joint venture with a local partner, or the purchase of an existing company. Host countries seek it for capital, technology, management skills, access to foreign markets, jobs, exports and tax revenue; investors seek profit, resources and markets. Governments regulate FDI through policies that list priority, restricted and prohibited sectors, set minimum investment and ownership limits, and require approval. Bhutan adopted an FDI Policy in 2010 (since revised) to attract investment in priority areas such as agro-processing, tourism, ICT and manufacturing while protecting its environment and culture. Mountain Hazelnut Ventures, which grows hazelnuts with thousands of farmers, is the best-known agro-based example."""),
    it("2. Critically point out the pros and cons of welcoming FDI in the agriculture sector in Bhutan.", 20,
       [("Pros: capital for a sector with low investment, new crops and technologies (e.g. hazelnut on degraded/ fallow land), extension and inputs for farmers (free seedlings, buy-back), assured markets and exports, jobs and rural income, value addition/ processing, foreign exchange, skills and standards", 10),
        ("Cons: profits repatriated, dependence on one buyer (monopsony) and contract terms, risk to farmers if the company leaves or yields fail, land use change/ monoculture and biodiversity, competition with local enterprises, possible exploitation, cultural/ environmental concerns, limited benefit if processing done abroad", 8),
        ("Critical balance with Bhutan examples", 2)],
       """Pros:
1. Capital: agriculture in Bhutan attracts little domestic investment; FDI brings money for large-scale production, processing and marketing.
2. New crops and technology: e.g. Mountain Hazelnuts introduced hazelnut as a new perennial cash crop for marginal, sloping and fallow land, with nurseries, tissue/ propagation technology and modern orchard management.
3. Support and markets for farmers: free or cheap seedlings, technical advice and a guaranteed buy-back give smallholders a market they could not find themselves; it brings exports and foreign exchange.
4. Jobs and incomes: employment in nurseries, field teams, processing and offices; extra income for farm households and use of fallow land; may reduce rural-urban migration.
5. Value addition and standards: processing, quality control, certification and links to international markets; skills transferred to Bhutanese staff.
Cons:
1. Profits and control go abroad: much of the value may be repatriated, and key decisions are made by foreign owners.
2. Dependence and bargaining power: farmers depend on one company as the only buyer and on its contract prices; if the company fails, changes strategy or leaves, farmers are left with trees or crops they cannot sell.
3. Risk of failure: new crops may yield less than promised in Bhutan's conditions, and farmers bear the loss of land and labour.
4. Land and environment: large areas under a single crop reduce crop diversity and food crops; possible pressure on forests, water and biodiversity; chemicals.
5. Competition with local businesses and cooperatives, and possible unfair contracts or labour conditions.
6. Social and cultural concerns over foreign control of land-based activities, and limited benefit if raw produce is exported without local processing.
Overall, FDI can bring much-needed capital and markets, but its benefits depend on fair terms, risk sharing and strong regulation."""),
    it("3. Articulate your views on how Bhutan should handle FDI so that it leads to a win-win situation.", 20,
       [("Clear policy and screening: priority sub-sectors (agro-processing, high-value niche/ organic products, inputs, cold chain), environmental and social impact assessment, protection of land ownership (leases not sale), food security safeguards", 6),
        ("Fair partnership with farmers: transparent contracts, fair/ minimum prices, risk sharing and insurance, no exclusivity that traps farmers, farmer organisations/ cooperatives to bargain, dispute settlement", 6),
        ("Local benefits: local employment and training, technology transfer, joint ventures/ local equity, local processing and value addition, use of local inputs, reinvestment, taxes", 5),
        ("Facilitation and monitoring: single-window, stable rules, infrastructure; monitoring of performance, exit/ contingency plans so farmers are protected", 3)],
       """1. A clear, stable FDI policy for agriculture: identify priority areas where Bhutan lacks capital or technology - agro-processing, high-value and organic niche products, cold chains, seed and input production - and keep land ownership with Bhutanese (leases, not sales). Screen projects with environmental and social impact assessments and make sure they do not threaten food security, forests or biodiversity.
2. Fair contracts and risk sharing with farmers: transparent contract-farming agreements with fair or minimum prices, clear quality standards, no clauses that trap farmers, crop insurance or support when yields fail, and dispute-settlement mechanisms. Organise farmers into groups and cooperatives so that they can negotiate.
3. Maximise local benefits: require or encourage local employment and training of Bhutanese staff, technology transfer, joint ventures or local shareholding, processing and value addition inside the country, and use of local suppliers.
4. Make Bhutan attractive to good investors: a single-window approval, predictable rules and taxes, and public investment in roads, power, irrigation and market infrastructure.
5. Monitor and protect: track the company's performance and farmers' incomes, require contingency/ exit plans (e.g. if a company leaves, a local body can buy the produce), and learn from experiences such as Mountain Hazelnuts before approving similar projects.
Handled this way, investors earn a fair return while farmers gain income and markets and Bhutan gains jobs, skills and exports - a win-win situation."""),
], issues=FDI)
PATTERN = STANDARD
