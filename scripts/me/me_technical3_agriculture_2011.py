"""ME Technical Paper III (Subject Specialisation Paper), Agriculture, BCSE 2011 - real paper (RCSC PDF with a text layer; exam
held 30 October 2011). Questions were taken from the text layer and checked against the page images (MCQ 5 table, short
answer 4 figure).
Standard pattern, same as the 2024 Agriculture paper (the latest): 30 MCQs, 4 short answers x 5, two 50-mark cases (answer one).
Layout as printed: 30 MCQ x 1, 4 short answers x 5, Section B Case 1 or Case 2 x 50 - already the latest layout.
Re-layout: the short answers had no marks per part: short answer 1 is one 5-mark question; 2 is split a) define seed treatment
(2) b) two benefits (3); 3 is split a) land degradation (1) b) two ways to check soil erosion (2) c) additional benefits (2);
4 is split a) explain elastic demand with the figure (3) b) one example with justification (2). Each case was printed as one
50-mark essay without marks per ask. Case 1 (climate change) is split into its printed asks: 1. what is climate change (5);
2. physical evidence in Bhutan (15); 3. opportunities (15) and 4. problems for agriculture and food security (15). Case 2 (food
security policy) printed three asks: define food security and food self-sufficiency; can we achieve the policy objectives (with
arguments and strategies); if not, your suggestions. The definition ask is a repeat (see below) and is not loaded, so the case
is re-marked: 1. can Bhutan achieve its food security/ self-sufficiency objectives - position and arguments (20); 2. strategies
to achieve them, or, if you think they cannot be achieved, your suggestions for agriculture development (30) = 50.
MCQ 5 was printed with the CEC table and no options: the four soils are given as options a) to d) (Soil A to Soil D, with
their CEC values in the stem).
Repeats (already live for Agriculture; recorded as 2011 appearances, NOT loaded and not padded): MCQ 19 (focus crops of CIMMYT
= live MCQ 'International research institute CIMMYT primarily coordinates research on'); Case 2 ask 'define food security and
food self-sufficiency' (= live case question 'Define the following: (i) Food security; (ii) Food self-sufficiency', Case I on
rice self-sufficiency). Part I therefore has 29 MCQs here.
Kept although similar to a live item: MCQ 27 (OGTP stands for, as an MCQ) - the live 2012 item is one fill-in-the-blank part of
short answer 2, a different question format; MCQ 15 (maize is a C4 plant) differs from the live true/false 'C4 plants are more
water-efficient'; MCQ 22 (bulk density indicates compaction) differs from the live 'bulk density of typical soils is near';
MCQ 14 (where IRRI is based) differs from the live IR64 MCQ. Case 1 (climate change: definition, evidence in Bhutan,
opportunities and problems) differs from the live climate-change cases (agriculture as a cause, four pillars of food security,
vulnerability; key factors, adaptation, pests). Case 2 (can the policy goals be achieved) differs from the live cases on rice
self-sufficiency to 60%, COVID-19 and food self-sufficiency, and rice/ vegetable imports.
Replaced by new MCQs of the same kind (marked new): 6 (functions of mulching: a, b and c are all true and there is no 'all of the
above' option) -> N1; 11 (quantity of rice imported in 2009: 53,471 MT could not be confirmed on the web) -> N2; 20 (national
mandate of RNR RDC Bajo: could not be confirmed, and the research centres were reorganised as ARDCs in 2016) -> N3; 24 (who is
the Secretary of the MoAF: out of date - the ministry is now the Ministry of Agriculture and Livestock) -> N4; 25 (three
functional divisions of the Department of Agriculture: out of date and could not be confirmed) -> N5; 26 (MAP 'triple gem'
concept of the MoAF: the meaning could not be confirmed on the web) -> N6.
Checked on the web: MCQ 29 - cultivated agricultural land was 2.93% of Bhutan's area in the Land Cover Mapping Project 2010
(RSPN, 'Bhutan's Land Cover Maps Updated', https://rspnbhutan.org/?p=291; NLCS, 'Empowering Land Governance',
https://www.nlcs.gov.bt/wp-content/uploads/publications/empowerlandgovernance.pdf). Later mapping gives a different figure, so
the stem now names the 2010 project ('According to the Land Cover Mapping Project 2010, ...'). N3 - ARDC Bajo is in Wangdue
Phodrang (renamed RNR RDC in 2011, ARDC in 2016) (DevelopmentAid, 'ARDC - Agriculture Research and Development Centre',
https://www.developmentaid.org/organizations/view/250808). N5 - the National Biodiversity Centre manages the national genebank
(NBC, 'SAP Cereals', https://nbc.gov.bt/wp-content/uploads/2022/12/SAP-Cereals-co-.pdf).
Fixes (typing): MCQ 13 'Maze' -> 'Maize'; MCQ 14 'a part Consultative Group' -> 'a part of the Consultative Group'; MCQ 16
'Venturia Inaequalis' -> 'Venturia inaequalis'; MCQ 10 'Green house gas' -> 'Greenhouse gas'.
FLAGGED for an agriculture officer: MCQ 17 (wild boar as the most important wild-animal pest of maize - well reported, but an
officer should confirm); Case 1 (Bhutan climate evidence given in general terms: glacier retreat, GLOFs such as 1994 Lugge Tsho,
erratic monsoon, warmer winters, new pests at higher altitude); Case 2 (rice import share and policy names given in general
terms).
Figures: short answer 4 - elastic demand curve (Price P1, P2; Quantity Q1, Q2; 'Demand'), cropped from page 7
(tech3-agriculture-2011-elastic-demand.png).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Agriculture): BCSE 2011, batch 1"
GROUP_TAG = "agri2011"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "agriculture"
ADDS_TO_PAPER = True  # 2024 is the latest Agriculture paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2011 Main Examination, Technical Paper III, Agriculture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Agriculture"

_M = [
    (1, "Stomata found in the leaf and stem epidermis are used for:", ["Nutrient exchange", "Water exchange", "Gas exchange", "None of the above"]),
    (2, "Photosynthesis takes place in:", ["Chloroplast", "Cuticle", "Bundle sheath", "Guard Cell"]),
    (3, "Application of fertilizers, soil amendments, or other water soluble products through an irrigation system is called:", ["Drip irrigation", "Sprinkler irrigation", "Fertigation", "Soil fumigation"]),
    (4, "The process of wearing away of the soils and land surface by physical forces (rainfall, flowing water, wind etc.) and anthropogenic agents from one point of the earth's surface and deposited elsewhere is called:", ["Soil deposition", "Soil formation", "Soil erosion", "Soil transportation"]),
    (5, "Cation Exchange Capacity (CEC) is one way to determine soil fertility. Which of the following soil types is likely to be more fertile? CEC (in meq/100 g soil): Soil A - 20; Soil B - 40; Soil C - 100; Soil D - 80.", ["Soil A", "Soil B", "Soil C", "Soil D"]),
    (6, "Mulching is one of the agronomic recommendations. What is its appropriate function or functions?", ["It helps to control weeds", "It helps to control the spread of pests and diseases", "It helps to keep the soil cool and moist to enhance the growth and early establishment of vegetation", "None of the above"]),
    (7, "What are the macro-nutrients required for the plants?", ["N, P, K, Ca, Mg, S", "N, P, K, Ca, Zn, Fe", "N, P, K, Fe, Cl, Cu", "N, P, K, Fe, Mg, Zn"]),
    (8, "Organic matter that has been decomposed and recycled as a fertilizer and soil amendment is called:", ["Chemical fertilizers", "Weedicide", "Pesticides", "Compost"]),
    (9, "Which among the following statements is true for Conservation Tillage or Zero Tillage technique?", ["It is costly and reduces yield", "It increases the risk of soil erosion and water loss", "It improves soil organic contents but results into soil compaction in the long run", "It increases the amount of water and organic matter in the soil and decreases erosion"]),
    (10, "A gas in an atmosphere that absorbs and emits radiation within the thermal infrared range is called:", ["Greenhouse gas (GHG)", "Liquefied petroleum gas", "Natural gas", "Artificial gas"]),
    (11, "The country continues to import rice from other countries to meet the internal demand. What was the quantity of rice imported in 2009?", ["53,471 MT", "50,000 MT", "40,000 MT", "45,000 MT"]),
    (12, "Rice blast is one of the important diseases in rice in the country. The disease is caused by:", ["Fungus", "Bacteria", "Virus", "Nematodes"]),
    (13, "Rice hybrids are the F1 progeny of crosses between:", ["Rice varieties having same genetic attributes", "Rice and Maize with different genetic attributes", "Rice and wheat with similar genetic attributes", "Rice varieties having different genetic attributes"]),
    (14, "International Rice Research Institute, a part of the Consultative Group on International Agricultural Research, is based in which country?", ["Bhutan", "United States of America", "Brazil", "The Philippines"]),
    (15, "Maize is:", ["C1 Plant", "C2 Plant", "C3 Plant", "C4 Plant"]),
    (16, "Turcicum Leaf Blight (TLB) is one of the important diseases in maize that has affected almost all maize growing Dzongkhags in the country. TLB is caused by:", ["Exserohilum turcicum syn. Helminthosporium turcicum", "Cercospora zeae-maydis", "Tilletia caries or T. foetida", "Venturia inaequalis"]),
    (17, "More than 11% of the maize crop is lost to wild animals each year. Which among the wild animals listed is the most important pest?", ["Wild boar/Pigs", "Deer", "Blue Sheep", "Takin"]),
    (18, "One of the current researches in maize focuses to genetically ameliorate the poor nutritional value, especially to enhance the content of essential amino acids. Such maize is known as:", ["Quality maize product (s)", "Quality Protein Maize", "Hybrid Maize", "Processed Maize"]),
    (19, "CIMMYT is one of the international agriculture research organizations. What is their focus crop or crops?", ["Maize and rice", "Maize and wheat", "Wheat and Barley", "Oat and millet"]),
    (20, "The national mandate of RNR RDC Bajo located in Wangdi Phodrang Dzongkhag is to co-ordinate:", ["National field crop research", "National horticulture research", "National organic research", "National livestock research"]),
    (21, "In Bhutan cereal crops are generally classified as major and minor depending on area under cultivation and its level of contribution towards country's food security basket. Which are minor cereal crops?", ["Maize and wheat", "Rice and millet", "Wheat and millet", "Rice and maize"]),
    (22, "Bulk density is an indicator of:", ["Solar radiation", "High soil organism presence", "Percentage of stone contents in the soil", "Soil Compaction"]),
    (23, "Ministry of Agriculture and Forest is also referred to as RNR Sector. RNR stands for", ["Re-useable Natural Resources", "Renewable Natural Resources", "Reuse N Recycle", "None of the above"]),
    (24, "Who is the Secretary of Ministry of Agriculture and Forest?", ["Sherub Tenzin", "Sherub Rinchen", "Sherub Gyaltshen", "Sherub Dorji"]),
    (25, "There are three functional divisions under the Department of Agriculture. They are:", ["Agriculture Division, Horticulture Division, Organic Division", "Agriculture Division, Fishery Division, Organic Division", "Agriculture Division, Horticulture Division, Engineering Division", "Agriculture Division, Horticulture Division, Social Forestry Division"]),
    (26, "MAP is the triple gem concept of the MoAF. MAP stands for", ["Medicinal Plant and Aromatic Plants", "Marketing, Access and Production", "Mapping and Planning", "None of the above"]),
    (27, "One of the initiatives of the Ministry of Agriculture and Forest in the 10th FYP is the implementation of OGTP activities. OGTP stands for:", ["One Geog Two Products", "One Geog Three Products", "One Geog Ten Products", "One Geog Twenty Products"]),
    (28, "Regression analysis allows us to understand the relationship between a dependent variable and one or more independent variables. Understanding of such relationship can allow us to:", ["Check the level of data accuracy", "Check the normal distribution of the data", "Predict and forecast", "None of the above"]),
    (29, "According to the Land Cover Mapping Project 2010, what percentage of land in the country is under cultivated agriculture area?", ["10%", "20%", "1%", "2.93%"]),
    (30, "Agriculture system that relies on ecological processes, biodiversity and cycles adapted to local conditions, rather than the use of inputs with adverse effects is called:", ["Intensive agriculture", "Extensive agriculture", "Modern agriculture", "Organic agriculture"]),
]
import json as _json
MCQ = _json.dumps([{"n": n, "stem": s, "opts": o} for n, s, o in _M])
KEY = {
    1: ("c", "Stomata are pores, opened and closed by guard cells, through which CO2 enters and O2 and water vapour leave the leaf: gas exchange."),
    2: ("a", "Photosynthesis takes place in the chloroplasts, which contain chlorophyll (light reactions on the thylakoids, Calvin cycle in the stroma)."),
    3: ("c", "Fertigation is applying fertilisers and other water-soluble products through the irrigation water, usually a drip or sprinkler system."),
    4: ("c", "Soil erosion is the detachment and transport of soil by water, wind or human action and its deposition elsewhere."),
    5: ("c", "A higher CEC means the soil can hold more exchangeable nutrient cations (Ca, Mg, K), so Soil C (100 meq/100 g) is likely to be most fertile."),
    7: ("a", "The macronutrients are the primary N, P, K and the secondary Ca, Mg and S; Zn, Fe, Cl and Cu are micronutrients."),
    8: ("d", "Compost is decomposed organic matter used as a fertiliser and soil amendment."),
    9: ("d", "Leaving crop residues on an undisturbed surface increases infiltration, soil water and organic matter and reduces erosion."),
    10: ("a", "Greenhouse gases (CO2, CH4, N2O, water vapour) absorb and emit thermal infrared radiation and so warm the atmosphere."),
    12: ("a", "Rice blast is caused by the fungus Magnaporthe oryzae (Pyricularia oryzae)."),
    13: ("d", "A hybrid rice variety is the first-generation (F1) offspring of two genetically different rice parent lines, which shows hybrid vigour."),
    14: ("d", "IRRI, a CGIAR centre, has its headquarters at Los Banos in the Philippines."),
    15: ("d", "Maize fixes CO2 first into a four-carbon acid (C4 pathway with Kranz anatomy); rice and wheat are C3 plants. There are no 'C1' or 'C2' plants."),
    16: ("a", "Turcicum (northern corn) leaf blight is caused by Exserohilum turcicum (syn. Helminthosporium turcicum); Cercospora zeae-maydis causes grey leaf spot, Tilletia wheat bunt and Venturia apple scab."),
    17: ("a", "Wild pigs (wild boar) are the most damaging crop raiders of maize in Bhutan, digging and trampling the crop from sowing to harvest."),
    18: ("b", "Quality Protein Maize (QPM), based on the opaque-2 gene, has about twice the lysine and tryptophan of normal maize."),
    21: ("c", "In Bhutan rice and maize are the major cereals; wheat, barley, buckwheat and millets are the minor cereals."),
    22: ("d", "Bulk density (dry soil mass per unit volume) rises when soil is compacted, so it is used as an indicator of compaction."),
    23: ("b", "RNR stands for Renewable Natural Resources - agriculture, livestock and forestry."),
    27: ("b", "OGTP = One Gewog Three Products: each gewog promotes three products in which it has a comparative advantage."),
    28: ("c", "Once the relationship is estimated, the regression equation can be used to predict and forecast the dependent variable."),
    29: ("d", "The Land Cover Mapping Project 2010 found 2.93% of Bhutan's area under cultivated agriculture (kamzhing, chhuzhing and orchards)."),
    30: ("d", "This is the definition of organic agriculture (IFOAM): it relies on ecological processes, biodiversity and local cycles instead of harmful inputs."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T)
Q += [
    new_mcq(1, T, "Which of the following is NOT a usual benefit of mulching?", ["Conserving soil moisture", "Suppressing weeds", "Moderating soil temperature", "Increasing soil compaction"], "d",
            "Mulch conserves moisture, smothers weeds, keeps soil temperature even and protects the surface from rain impact, which reduces crusting and compaction."),
    new_mcq(2, T, "Bhutan imports most of the rice it needs, beyond its own production, from", ["India", "Thailand", "China", "Bangladesh"], "a",
            "Almost all of Bhutan's imported rice comes from India, its main trading partner, under the free trade arrangement."),
    new_mcq(3, T, "Which Agriculture Research and Development Centre (ARDC) of Bhutan is located in Wangdue Phodrang Dzongkhag?", ["ARDC Bajo", "ARDC Wengkhar", "ARDC Samtenling", "ARDC Yusipang"], "a",
            "ARDC Bajo is in Wangdue Phodrang; Wengkhar is in Mongar and Samtenling in Sarpang, while Yusipang (Thimphu) is a forestry research centre."),
    new_mcq(4, T, "Under the 2022 restructuring of Bhutan's ministries, the Ministry of Agriculture and Forests became the", ["Ministry of Agriculture and Livestock", "Ministry of Renewable Natural Resources", "Ministry of Agriculture and Food Security", "Ministry of Energy and Agriculture"], "a",
            "In the 2022 civil service reform the MoAF became the Ministry of Agriculture and Livestock (MoAL); forestry moved to the Ministry of Energy and Natural Resources."),
    new_mcq(5, T, "In Bhutan, the national genebank that conserves seeds of traditional crop varieties is managed by the", ["National Biodiversity Centre", "National Soil Services Centre", "National Plant Protection Centre", "Agriculture Machinery Centre"], "a",
            "The National Biodiversity Centre (NBC) at Serbithang runs the national genebank for crop genetic resources."),
    new_mcq(6, T, "In crop protection, the abbreviation IPM stands for", ["Integrated Pest Management", "Integrated Plant Monitoring", "Insect Population Measurement", "Intensive Pesticide Management"], "a",
            "Integrated Pest Management combines cultural, biological, mechanical and, only when needed, chemical methods to keep pests below economic damage levels."),
]
FIG = "/papers/me/tech3-agriculture-2011-elastic-demand.png"
Q += [
    saq(1, T, "What are the advantages of growing vegetables on raised beds?",
        [("Any five, 1 each: good drainage - no waterlogging, roots get air; soil warms up faster in spring - earlier planting; loose, deep, uncompacted soil because people do not walk on the bed - better root growth; easier to add compost and improve fertility in the bed; easier weeding, watering and harvesting; closer, intensive spacing gives more yield per area; less soil erosion and better water management on slopes/ furrows act as channels; fewer soil-borne diseases (e.g. root rots)", 5)],
        """Growing vegetables on raised beds (beds lifted 15-30 cm above the paths) has these advantages:
1. Better drainage: excess water runs off into the paths, so roots are not waterlogged and get enough air - important in the monsoon.
2. The soil warms up and dries out earlier in spring, so sowing can start earlier.
3. The bed is never walked on, so the soil stays loose and deep and roots grow well.
4. Compost and manure are concentrated in the growing area, raising fertility and saving inputs.
5. Weeding, watering, mulching and harvesting are easier, and plants can be spaced closely, giving more yield per unit area.
6. Fewer soil-borne diseases such as root and collar rots, and the paths/ furrows can carry irrigation water and reduce erosion."""),
    saq(2, T, """Answer the following on seed treatment.
a) Define seed treatment. (2 marks)
b) Mention at least two benefits of treated seeds. (3 marks)""",
        [("a) Applying chemical (fungicide/ insecticide), biological (e.g. Trichoderma, Rhizobium) or physical (hot water, solar) agents to seeds before sowing to protect them from seed- and soil-borne pests and diseases and/ or to improve germination", 2),
         ("b) Any two or three (3 marks for clear benefits): controls seed-borne and soil-borne diseases (e.g. smuts, damping off); protects seeds and seedlings from soil insects and storage pests; better and uniform germination and emergence, healthy stand; less seed needed; Rhizobium inoculation improves nodulation and nitrogen fixation; cheap insurance - small amount of chemical compared with spraying the field", 3)],
        """a) Seed treatment is the application of a chemical (fungicide or insecticide), a biological agent (such as Trichoderma or Rhizobium) or a physical treatment (hot water, sun drying) to seeds before sowing, to kill or protect against seed- and soil-borne pathogens and insects and to improve germination and early growth.
b) Benefits of treated seed: (1) it controls seed-borne and soil-borne diseases such as smuts, bunts and damping-off; (2) it protects seeds and young seedlings from soil insects and storage pests; (3) germination and emergence are better and more uniform, giving a healthy, even crop stand with less seed; (4) inoculation of legume seed with Rhizobium improves nodulation and nitrogen fixation. It is a cheap insurance because a small amount of product on the seed replaces later field sprays."""),
    saq(3, T, """Soil erosion is one example of land degradation that affects Bhutan.
a) What is land degradation? (1 mark)
b) List two different ways in which soil erosion can be checked or contained. (2 marks)
c) Explain the additional benefits of these measures. (2 marks)""",
        [("a) A decline in the productive capacity and quality of land (soil, water, vegetation) caused by natural processes or human activities - e.g. erosion, nutrient loss, compaction, landslides, deforestation", 1),
         ("b) Any two, 1 each: terracing/ bench terraces; contour farming/ contour bunds and hedgerows (SALT); cover crops and mulching; agroforestry and tree planting/ afforestation; grass strips and check dams on gullies; avoiding over-grazing and shifting cultivation", 2),
         ("c) Any two, 1 each: conserve soil moisture and improve infiltration; maintain/ increase soil fertility and organic matter, better yields; hedgerows give fodder, fuelwood and green manure; protect water sources and reduce landslides and siltation downstream; carbon storage and biodiversity", 2)],
        """a) Land degradation is the decline in the quality and productive capacity of land - its soil, water and vegetation - caused by natural processes or human activities, for example soil erosion, loss of nutrients and organic matter, compaction, landslides and deforestation.
b) Ways to check soil erosion: (1) terracing and contour bunds, which break the slope so water cannot gather speed; (2) contour hedgerows of fodder trees and grasses (sloping agricultural land technology), cover crops and mulching, which keep the soil covered. (Agroforestry, tree planting, grass strips and check dams are also accepted.)
c) Additional benefits: the measures hold water so more rain soaks in, keeping soil moist and fertile and raising yields; hedgerows give fodder, fuelwood and green manure; and they protect springs, roads and rivers from landslides and siltation while storing carbon."""),
    saq(4, T, """The figure below represents elastic demand, where P represents Price and Q represents Quantity.
a) Explain, using the figure, what elastic demand is. (3 marks)
b) Give one example of an agricultural product with elastic demand and justify your choice of example. (2 marks)""",
        [("a) Elastic demand: the percentage change in quantity demanded is greater than the percentage change in price (price elasticity > 1 in absolute value); in the figure a small fall in price from P1 to P2 causes a large rise in quantity from Q1 to Q2 (flat demand curve); total revenue rises when price falls", 3),
         ("b) A suitable example (e.g. a particular fruit such as apples or mandarins, mushrooms, cut flowers, organic/ specialty products, meat) with justification: many close substitutes, a non-essential or luxury item, or a large share of the budget, so buyers respond strongly to price", 2)],
        """a) Price elasticity of demand measures how much the quantity demanded responds to a change in price. Demand is elastic when the percentage change in quantity demanded is larger than the percentage change in price (elasticity greater than 1). In the figure the demand curve is fairly flat: a small fall in price from P1 to P2 leads to a large increase in the quantity bought, from Q1 to Q2. So total revenue (price x quantity) rises when the price falls and falls when the price rises.
b) Example: apples (or any one fruit, mushrooms or cut flowers). Justification: consumers can easily switch to other fruits such as oranges or bananas, and fruit is less essential than staples like rice, so when the price of apples rises buyers buy much less, and when it falls they buy much more. (Staples such as rice or salt have inelastic demand.)""",
        image=FIG),
]
C1 = """Case 1
One of the current concerns globally, regionally and nationally is Climate Change. While it is hotly debated among scientists and academia alike, it is generally accepted that over the years our climate has changed greatly. Some argue that it will negatively affect agriculture and hence food security will be a concern. There are also expert groups who think it is good for agriculture."""
C2 = """Case 2
Since the start of agriculture development in the early 60's, the Ministry of Agriculture and Forest has been pursuing the policy to attain "food security" or "food self sufficiency". However, considering the present trend of population growth and the import of cereal, especially rice (which is close to 50% of internal requirement annually), it is unlikely that we will achieve our policy goals. There is also an increase of rural-urban migration, aggravating the already dwindling labour force in the villages. Further, the available land for agriculture is limited and most is located on steep slopes which are prone to landslides, erosion etc."""
CLI = ["Bhutan climate evidence is given in general terms (glacier retreat, GLOFs such as Lugge Tsho 1994, erratic monsoon, warmer winters, crops and pests moving to higher altitudes): an agriculture officer should check it. Either view (mainly a threat, or some opportunities) earns marks if well argued."]
FS = ["Figures (rice imports about half of need, under 3% of land cultivated) and policy names are given in general terms: an officer should check them. Either position earns full marks if well argued."]
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. What is climate change?", 5,
       [("Definition: a long-term (decades or longer) change in the average and variability of climate - temperature, rainfall, winds, extremes - of a place or the earth", 2),
        ("Causes: mainly human emissions of greenhouse gases (CO2 from fossil fuels, deforestation; CH4 from livestock and paddy; N2O from fertilisers) enhancing the greenhouse effect - global warming; natural factors also; link to UNFCCC/ IPCC", 3)],
       """Climate change is a long-term change, over decades or longer, in the average state and variability of the climate - temperature, rainfall, seasons, winds and extreme events - of a region or of the whole earth. Today it refers mainly to the warming caused by human activities: burning fossil fuels and clearing forests release carbon dioxide, and livestock, flooded paddy and fertilisers release methane and nitrous oxide. These greenhouse gases trap more heat in the atmosphere (the enhanced greenhouse effect), so average temperatures rise (global warming) and rainfall patterns and extremes change. Natural factors such as solar and volcanic activity also play a smaller part. The IPCC assesses the science and the UNFCCC and Paris Agreement guide the global response."""),
    it("2. What are the physical evidences or events in Bhutan that support that the climate has changed?", 15,
       [("Cryosphere: retreat and thinning of glaciers, growth of glacial lakes, GLOF events (e.g. Lugge Tsho 1994) and GLOF risk; less snow cover", 5),
        ("Weather: rising temperatures and warmer winters; erratic, delayed or intense monsoon; drought and dry spells; flash floods, landslides, windstorms and hailstorms (e.g. Cyclone Aila 2009)", 5),
        ("Biological/ agricultural signs: drying springs and streams; crops (e.g. rice, chilli, mosquitoes) and pests/ diseases appearing at higher altitudes; changes in flowering/ fruiting time; forest fires; shifts of tree line and species", 5)],
       """Evidence in Bhutan:
1. Glaciers and glacial lakes: Bhutan's glaciers are retreating and thinning, and glacial lakes in Lunana and other northern areas are growing. The 1994 Lugge Tsho glacial lake outburst flood killed people and damaged Punakha, and lakes such as Thorthormi needed artificial lowering to reduce GLOF risk. Snow cover on the mountains is less than before.
2. Temperature: people and weather records report warmer winters and hotter summers; rice and other warm crops are now grown at higher altitudes than before.
3. Rainfall: the monsoon has become erratic - late onset, long dry spells and then very heavy rain - causing droughts, flash floods and landslides; Cyclone Aila (2009) brought floods and damage across the country.
4. Water: many springs and streams that feed drinking water and irrigation are drying up.
5. Extreme events: more frequent windstorms and hailstorms that flatten crops, and more forest fires in dry winters.
6. Living things: pests and diseases, and mosquitoes, are found at higher altitudes; flowering and fruiting times of plants are changing and the tree line is shifting upwards."""),
    it("3. In your assessment, what are the opportunities for agriculture in Bhutan in the context of climate change?", 15,
       [("Warmer temperatures extend the growing season and allow crops (rice, maize, vegetables, fruits) at higher altitudes; possible double cropping; new crops and varieties", 5),
        ("CO2 fertilisation can raise yields of C3 crops (rice, wheat, potato) where water and nutrients allow; shorter, milder winters for livestock", 4),
        ("Policy and finance opportunities: climate funds and projects (adaptation, irrigation, research), climate-smart and organic agriculture, carbon-neutral branding, agroforestry, diversification and off-season vegetables for markets", 6)],
       """Climate change also brings some opportunities for Bhutanese agriculture:
1. Higher altitudes become warmer, so the growing season becomes longer and crops such as rice, maize, chilli, vegetables and fruits can be grown higher up; double cropping may become possible in some valleys and new crops and varieties can be introduced.
2. Higher carbon dioxide can increase photosynthesis and yields of C3 crops such as rice, wheat, barley and potato where water and nutrients are not limiting.
3. Milder winters can reduce cold injury to crops and stress on livestock in the high areas.
4. International climate finance (adaptation funds, Green Climate Fund and others) supports irrigation, research, climate-resilient varieties and farmer training.
5. Bhutan can market its farming as carbon-neutral, organic and climate-smart, and promote agroforestry, diversification and off-season vegetables for Indian markets.
These gains are uncertain and uneven: they depend on water and on managing new pests."""),
    it("4. What are the problems for agriculture, and hence for food security, in Bhutan in the context of climate change?", 15,
       [("Water: erratic monsoon, drought and drying springs reduce irrigation for paddy and crops; less snow and glacier melt in the long term", 4),
        ("Extremes and disasters: floods, GLOFs, landslides, hail and windstorms destroy crops, land, irrigation channels and farm roads on steep slopes", 4),
        ("Pests, diseases and crop stress: new pests/ diseases at higher altitudes (e.g. blast, armyworm), heat stress, shifts in suitability of traditional crops; livestock and pasture effects", 4),
        ("Food security link: lower and more uncertain yields, income loss for smallholders, more dependence on imports (rice), all four pillars (availability, access, utilisation, stability) affected; need for adaptation", 3)],
       """Problems:
1. Water stress: delayed or erratic monsoon rains, longer dry spells and drying springs reduce water for paddy transplanting and irrigation, while long-term glacier loss threatens dry-season river flow.
2. Disasters: flash floods, GLOFs, landslides, hailstorms and windstorms destroy standing crops, wash away terraces and irrigation channels and damage farm roads - especially serious because most farmland is on steep slopes.
3. Pests and diseases: warmer conditions let pests and diseases spread to higher altitudes and new pests appear (for example rice blast outbreaks, fall armyworm in maize); weeds change too.
4. Crop and livestock stress: heat and drought stress at flowering reduce yields; traditional varieties may no longer suit their zones; pastures and yak herding in the alpine areas are affected.
Food security: these problems make yields lower and less predictable, cut smallholder incomes and increase dependence on imported rice and vegetables. All four pillars are affected - availability (production), access (incomes, prices), utilisation (nutrition, safe water) and stability (shocks from disasters and import supply). Bhutan therefore needs adaptation: climate-resilient varieties, efficient irrigation and water harvesting, early warning, crop insurance and diversification."""),
], issues=CLI)
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. Given the above background on the agriculture situation in the country, do you think Bhutan can achieve its policy objectives of food security and food self-sufficiency in the foreseeable future? Give your position and arguments.", 20,
       [("Clear position (yes, partly - food security yes but full self-sufficiency unlikely, or no), using the difference between food security (access through production and imports) and self-sufficiency (meeting needs from domestic production)", 5),
        ("Arguments against/ constraints: rising population and urban demand; rice imports about half of need; under 3% of land cultivated, steep and landslide-prone; labour shortage and fallow land from rural-urban migration; small holdings; wildlife damage; climate change; cheap imports", 9),
        ("Arguments for/ potential: irrigation and mechanisation, improved varieties and inputs, unused/ fallow land, commercial farming and youth, diverse agro-ecological zones, high-value exports to pay for imports, policy support", 6)],
       """Position: I think Bhutan can achieve food security, but full food self-sufficiency in cereals, especially rice, is unlikely in the foreseeable future. (A different position earns full marks if well argued.)
Food security means that all people at all times have physical and economic access to enough safe and nutritious food (it can be met by both production and imports); food self-sufficiency means meeting food needs from domestic production.
Arguments why full self-sufficiency is hard:
1. Demand is growing with the population and urbanisation, while rice imports already meet about half of the internal requirement.
2. Less than 3% of the land is cultivated, much of it on steep slopes prone to landslides and erosion, and good land in valleys is being converted for towns and roads.
3. Rural-urban migration has left villages with an ageing, shrinking labour force, and much farmland lies fallow.
4. Holdings are small and scattered; wild animals destroy crops; mechanisation is difficult on slopes.
5. Climate change brings erratic rain, drought, floods and new pests.
6. Cheap imported rice from India makes local production less profitable.
Arguments for what is achievable:
1. Productivity can rise with irrigation, improved varieties, fertiliser and mechanisation (power tillers), and fallow land can be brought back.
2. Diverse altitude zones allow many crops; vegetables, potatoes, dairy and eggs can be close to self-sufficient.
3. Earnings from high-value exports (cardamom, potato, oranges, apples) and hydropower can pay for imports, which secures food access.
So the realistic goal is food security with higher self-sufficiency in key foods, not 100% self-sufficiency."""),
    it("2. Suggest strategies to achieve the policy objectives. If you think the objectives cannot be achieved, give your suggestions for agriculture development in the country, with strong arguments.", 30,
       [("Production strategies: irrigation (new and renovated schemes, efficient irrigation), improved and hybrid varieties, quality seed, balanced fertilisers, IPM, farm mechanisation suited to slopes, land development and terrace repair, bringing fallow land back", 9),
        ("Farmers and labour: make farming attractive to youth (commercial farming, credit, land leasing), cooperatives and group farming, extension and training, protection from wildlife (electric/ chain-link fencing, insurance)", 7),
        ("Markets and value chain: farm roads, collection and storage, minimum support prices/ buy-back, processing and value addition, linking to schools, hotels and exports, focus on comparative advantage high-value crops", 7),
        ("Resilience and policy: climate-smart agriculture, land-use protection of prime farmland, research, data, nutrition and strategic food reserves, diversification of diet; realistic targets (food security rather than full self-sufficiency) with sound arguments", 7)],
       """Strategies (or, if self-sufficiency is not achievable, the direction agricultural development should take):
1. Raise productivity: build and renovate irrigation schemes and use efficient methods (drip, sprinkler, water harvesting); supply improved and hybrid varieties and quality seed; promote balanced use of fertilisers and organic manure and integrated pest management; introduce small machines (power tillers, transplanters, threshers) suited to terraces; repair terraces and bring fallow land back into use through land leasing.
2. Make farming attractive: support commercial and youth farming with credit, land leasing and start-up support; encourage cooperatives and group farming to share labour and machines; strengthen extension and training.
3. Protect crops: electric and chain-link fencing, guarding schemes and crop and livestock insurance against wildlife damage and disasters.
4. Markets and value chains: farm roads, collection centres, cold storage, buy-back and support prices, processing and value addition; link farmers with schools, hospitals, the armed forces and hotels, and with export markets.
5. Comparative advantage: grow what Bhutan grows best - high-value cash crops (cardamom, potato, citrus, apples, vegetables in the off-season, organic niche products) - and use the earnings to import cereals where local production is not competitive.
6. Resilience: climate-smart agriculture, research on resilient varieties, protection of prime farmland from conversion, good data and early warning, and a strategic food reserve.
7. Nutrition: diversify diets and promote local foods (maize, buckwheat, millet, vegetables, dairy) so that food security does not depend only on rice.
Argument: because land, labour and climate limit cereal production, a realistic policy aims at food and nutrition security - more self-sufficiency in vegetables, livestock products and some cereals, higher farm incomes and secure access to imports - rather than 100% self-sufficiency in rice."""),
], issues=FS)
PATTERN = STANDARD
