"""ME Technical Paper III (Subject Specialisation Paper), Environmental Science, BCSE 2021 - real paper (PDF sent by the founder).
Standard pattern, same as the 2025 Environmental Science paper (the latest), so it is ADDED to the pattern (30 MCQs, 4 short
answers x 5, two 50-mark cases, as printed).
Repeats (same question already live for Environmental Science, recorded as 2021 appearances, NOT loaded and not padded):
MCQ 14 (measure of biodiversity of an area), MCQ 23 (major environmental issues of mining), Case I Q3 (difference between
EIA and SEA = 2023 Case I Q3). So Part I has 28 MCQs here.
Re-layout: Case I without its Q3 totals 40, so the remaining questions were re-marked to keep 50 and renumbered 1-4:
Q1 What is SEA 5 -> 10, Q2 development activities for SEA 5 -> 10, benefits (printed Q4) 20, recommend (printed Q5) 10.
'this tool' in the benefits question was written as 'this tool (SEA)'. Case II as printed (5 + 15 + 5 + 15 + 10).
Replaced by new MCQs (marked new): 6 (option c is not an effect of reusing or recycling - 'all of the above' is flawed),
7 (options are not health consequences; 'clean water' is not one - no clean answer), 8 (opinion-based; no single
defensible answer), 17 (options b and d are both arthritis; flawed).
Fixes: MCQ 28 'SO 2' -> 'SO2'.
No figures in this paper.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Environmental Science): BCSE 2021, batch 1"
GROUP_TAG = "envsci2021"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "environmental-science"
ADDS_TO_PAPER = True  # 2025 is the latest Environmental Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2021 Main Examination, Technical Paper III, Environmental Science", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Environmental Science"

MCQ = r"""[
{
"n": 1,
"stem": "When is the World Water Day observed?",
"opts": [
"22 March",
"22 May",
"5 June",
"16 September"
]
},
{
"n": 2,
"stem": "Hiking and sightseeing are an example of which of the following ecological services?",
"opts": [
"Cultural",
"Regulatory",
"Supportive",
"Provisional"
]
},
{
"n": 3,
"stem": "Which one of the following is top megadiverse country?",
"opts": [
"India",
"China",
"Costa Rica",
"Brazil"
]
},
{
"n": 4,
"stem": "The protection, management and preservation of genetic diversity, species and ecosystem is called",
"opts": [
"Restoration of biodiversity",
"Management of biodiversity",
"Conservation of biodiversity",
"Preservation of biodiversity"
]
},
{
"n": 5,
"stem": "According to the Sustainable Development Goal 13, the biggest threat toward development is",
"opts": [
"Climate change",
"Pollution",
"Water",
"Population growth"
]
},
{
"n": 6,
"stem": "Reusing or recycling old items instead of buying new ones helps shrink your carbon footprint by",
"opts": [
"eliminating the need for new packaging to be created.",
"cutting out the carbon dioxide when transporting new products to the store.",
"making sure you don’t buy more than you need.",
"All of the above."
]
},
{
"n": 7,
"stem": "Which of the following is a major health consequences of environmental degradation, especially in developing countries?",
"opts": [
"Waste",
"Pollution",
"Clean water",
"All of the above"
]
},
{
"n": 8,
"stem": "A major argument for the use of biotechnology is",
"opts": [
"in genetic engineering, which increases biodiversity.",
"in low-income countries, where the benefits are most likely to exceed risks.",
"in tissue culture, where the risk is small.",
"Both b) and c)"
]
},
{
"n": 9,
"stem": "The least-cost method of abating greenhouse gases internationally is through",
"opts": [
"limiting emission to 1990 levels.",
"stabilizing average temperatures at 1990 levels.",
"tradeable emission permit.",
"data are lacking to choose among the above-mentioned options."
]
},
{
"n": 10,
"stem": "The time required by rain water to reach the outlet of drainage basin is generally called",
"opts": [
"Time of concentration",
"Time of overland flow",
"Concentration time of overland flow",
"Duration of the rainfall"
]
},
{
"n": 11,
"stem": "A land is known as waterlogged when",
"opts": [
"the permanent wilting point is reached.",
"gravity drainage has ceased.",
"capillary fringe reaches the root zone of plants.",
"None of the above"
]
},
{
"n": 12,
"stem": "What is a snag?",
"opts": [
"Standing dead tree.",
"Standing live tree.",
"Felled tree.",
"None of the above."
]
},
{
"n": 13,
"stem": "The criticism about large dams are that they",
"opts": [
"displace large number of population without proper rehabilitation.",
"damage downstream ecosystem.",
"contribute enormously to deforestation and loss of biodiversity.",
"All of the above."
]
},
{
"n": 14,
"stem": "The measure of biodiversity of an area is",
"opts": [
"the number of species found there.",
"the range of different life forms.",
"both a) and b)",
"None of the above."
]
},
{
"n": 15,
"stem": "Microbes which are capable of growing over a wide range of temperatures are called",
"opts": [
"Stenothermal",
"Thermotolerant",
"Thermophilic",
"Eurythermal"
]
},
{
"n": 16,
"stem": "What is the best definition of conservation?",
"opts": [
"Setting aside land and natural resources.",
"Careful management of land and resources.",
"Using land and natural resources based on current needs.",
"Protecting land and natural resources from human activities."
]
},
{
"n": 17,
"stem": "Which of the following diseases affect women easily than that of men?",
"opts": [
"Hepatitis",
"Arthritis",
"Heart attack",
"Joint arthritis"
]
},
{
"n": 18,
"stem": "Why radiologists do not take direct X-ray photographs of intestines?",
"opts": [
"X-rays can’t cross intestine.",
"X-rays are not able to capture clear picture.",
"Intestines are affected by direct exposure to X-rays.",
"Even short exposure of X-rays causes cancer in intestines."
]
},
{
"n": 19,
"stem": "Carrying capacity of a population is determined by",
"opts": [
"Population growth rate",
"Natality",
"Mortality",
"Limiting resources"
]
},
{
"n": 20,
"stem": "In order to maintain proper ecological balance",
"opts": [
"forest should be cleared and new ones planted.",
"a tree should be planted in place of one that is cut for other uses.",
"some quick growing annuals should be planted if a tree is cut for other uses.",
"None of the above."
]
},
{
"n": 21,
"stem": "Which is the most scientific way to conserve the plant diversity of an area?",
"opts": [
"By developing seed banks.",
"By tissue culture method.",
"By creating biosphere reserves.",
"By creating botanical gardens."
]
},
{
"n": 22,
"stem": "Which group of animals is known to show maximum diversity?",
"opts": [
"Mammals",
"Reptiles",
"Birds",
"Insects"
]
},
{
"n": 23,
"stem": "Which of the following are major environmental issues associated with mining?",
"opts": [
"Air pollution",
"Water pollution",
"Soil degradation",
"All of the above."
]
},
{
"n": 24,
"stem": "What is the most important remedy to avoid negative impact due to industrialization?",
"opts": [
"Industry should be closed.",
"Do not allow new industrial units.",
"Industry should treat all the wastes generated by it before disposal.",
"Industries should be shifted far away from human settlements."
]
},
{
"n": 25,
"stem": "What is the adverse effect of modern agriculture?",
"opts": [
"Water pollution",
"Soil degradation",
"Water logging",
"All of the above."
]
},
{
"n": 26,
"stem": "The Forest and Nature Conservation Act was enacted in which of the following year?",
"opts": [
"1969",
"1974",
"1995",
"2000"
]
},
{
"n": 27,
"stem": "When was the climate change policy in Bhutan endorsed?",
"opts": [
"1995",
"2000",
"2007",
"2020"
]
},
{
"n": 28,
"stem": "Which of the following is the best indicator of SO 2 pollution?",
"opts": [
"Bryophytes",
"Pteridophytes",
"Lichens",
"Algae"
]
},
{
"n": 29,
"stem": "What is Kyoto Protocol?",
"opts": [
"It is an agreement among countries to take steps for reducing global warming.",
"It is an agreement among countries to take steps for reducing Ozone Depleting Substances.",
"It is an agreement among countries to take steps for planting trees to control pollution.",
"It is an agreement among countries to start using nuclear energy."
]
},
{
"n": 30,
"stem": "Which of the following country has organized its cabinet meeting under the sea to draw attention of the world toward the global warming and its threats?",
"opts": [
"Maldives",
"Sri Lanka",
"Fiji",
"Indonesia"
]
}
]"""

FIX = {28: {"stem": "Which of the following is the best indicator of SO₂ pollution?"}}
KEY = {
    1: ("a", "World Water Day is observed on 22 March (UN, since 1993)."),
    2: ("a", "Recreation, tourism, aesthetic and spiritual benefits are cultural ecosystem services."),
    3: ("d", "Brazil has the greatest number of known species and is ranked the top megadiverse country."),
    4: ("c", "Conservation of biodiversity covers protection, management and preservation of genes, species and ecosystems."),
    5: ("a", "The UN describes climate change (the subject of SDG 13) as the single biggest threat to development."),
    9: ("c", "Tradeable emission permits let reductions happen wherever they are cheapest, so the total cost is lowest."),
    10: ("a", "Time of concentration: time for runoff from the most remote point of the basin to reach the outlet."),
    11: ("c", "Land is waterlogged when the water table's capillary fringe rises into the root zone, cutting off air to roots."),
    12: ("a", "A snag is a standing dead (or dying) tree."),
    13: ("d", "Large dams are criticised for displacement, downstream ecosystem damage and forest and biodiversity loss."),
    15: ("d", "Eurythermal organisms tolerate a wide range of temperatures; stenothermal ones a narrow range."),
    16: ("b", "Conservation is the careful (wise, sustainable) management and use of land and resources, unlike strict preservation."),
    18: ("b", "Soft tissues such as the intestine let X-rays pass and give no clear image, so a contrast medium (barium) is used."),
    19: ("d", "Carrying capacity is set by limiting resources (food, water, space)."),
    20: ("b", "Replacing every tree cut for other uses by planting one keeps forest cover and the ecological balance."),
    21: ("c", "Biosphere reserves conserve plant diversity in situ, together with its whole ecosystem."),
    22: ("d", "Insects are the most species-rich group of animals."),
    24: ("c", "Treating all wastes before disposal removes the impact at source while keeping industry."),
    25: ("d", "Modern agriculture causes water pollution (agrochemicals), soil degradation and waterlogging (over-irrigation)."),
    26: ("c", "The Forest and Nature Conservation Act of Bhutan was enacted in 1995."),
    27: ("d", "The Climate Change Policy of the Kingdom of Bhutan is dated 2020."),
    28: ("c", "Lichens are very sensitive to sulphur dioxide and disappear where SO₂ levels are high."),
    29: ("a", "The Kyoto Protocol (1997) set binding greenhouse gas reduction targets for industrialised countries."),
    30: ("a", "The Maldives held an underwater cabinet meeting in 2009 to highlight the threat of sea-level rise."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Buying locally produced food instead of imported food mainly reduces your carbon footprint by",
            ["cutting emissions from long-distance transport", "increasing the nutritional value of food", "reducing the water content of food", "making the food cheaper"], "a",
            "Less transport (food miles) means less fuel burned and fewer emissions."),
    new_mcq(2, T, "Which of the following diseases is mainly spread through drinking water contaminated with human faeces?",
            ["Cholera", "Malaria", "Tuberculosis", "Dengue"], "a",
            "Cholera is a waterborne disease caused by Vibrio cholerae from faecal contamination; malaria and dengue spread by mosquitoes, TB by air."),
    new_mcq(3, T, "Bt crops such as Bt cotton resist insect pests because they carry a gene taken from",
            ["the bacterium Bacillus thuringiensis", "a virus that kills insects", "a wild relative of cotton", "a fungus found in soil"], "a",
            "The Bt gene from Bacillus thuringiensis makes a protein toxic to certain insect larvae."),
    new_mcq(4, T, "'Blue baby syndrome' (methaemoglobinaemia) in infants is linked to high levels of which substance in drinking water?",
            ["Nitrate", "Fluoride", "Calcium", "Chlorine"], "a",
            "Nitrate (often from fertilisers and sewage) is reduced to nitrite, which stops haemoglobin carrying oxygen."),
    saq(1, T, "What is the biodiversity hotspots? (5 marks)",
        [("Definition: a biogeographic region with very high biodiversity that is also under severe threat (concept by Norman Myers, 1988; Conservation International)", 2),
         ("Criteria: at least 1,500 endemic vascular plant species and has lost at least 70% of its original natural vegetation", 2),
         ("Facts/ example: 36 hotspots on about 2.5% of the land surface hold about half of the world's endemic plants; Bhutan lies in the Himalaya hotspot (Eastern Himalaya)", 1)],
        "A biodiversity hotspot is a biogeographic region that is both exceptionally rich in species, especially endemic ones, and seriously threatened by human activity. The idea was proposed by Norman Myers in 1988 and adopted by Conservation International. To qualify, a region must contain at least 1,500 species of vascular plants found nowhere else (endemic) and must have lost at least 70% of its original natural vegetation. There are 36 recognised hotspots; together they cover only about 2.5% of the Earth's land surface but hold about half of the world's endemic plant species and many endemic animals, so protecting them saves a large share of biodiversity at a low cost. Bhutan lies within the Himalaya hotspot (Eastern Himalaya), which is why its forests and protected areas are of global importance."),
    saq(2, T, "What are some of the causes of glacial lake outburst floods? (5 marks)",
        [("GLOF explained: sudden release of water from a glacial lake dammed by moraine or ice", 1),
         ("Rapid growth of glacial lakes from glacier melting due to warming; weak, loose moraine dams with buried ice cores melting", 1.5),
         ("Triggers: ice or rock avalanche/ landslide into the lake causing displacement waves and overtopping; seepage and piping; heavy rain or snowmelt; earthquakes; blocked outlets; failure of upstream lakes (cascade)", 2),
         ("Example: Lugge Tsho GLOF, 1994 (Punakha)", 0.5)],
        "A glacial lake outburst flood (GLOF) is the sudden release of a huge volume of water from a lake dammed by a glacier's moraine or ice. Underlying causes: global warming makes glaciers retreat, so meltwater lakes form and grow quickly behind moraine dams that are loose, unsorted and often contain buried ice which weakens as it melts. Triggers: ice or rock avalanches and landslides falling into the lake create displacement waves that overtop and erode the dam; water seeping through the moraine (piping) erodes it from inside; heavy rainfall or rapid snowmelt raise the water level; earthquakes shake and crack the dam; blocked or collapsed outlet channels; and an outburst from a lake upstream can cascade into the next lake. In Bhutan, the 1994 Lugge Tsho GLOF caused deaths and damage downstream in Punakha."),
    saq(3, T, "What is sanitation felling in forestry? (5 marks)",
        [("Definition: removal of dead, dying, diseased, damaged or pest-infested trees from a forest", 2),
         ("Purpose: stop the spread of pests and diseases (e.g. bark beetles in conifers), protect forest health and remaining trees, reduce fire hazard", 2),
         ("Other points: salvage of usable timber; done carefully to keep some snags/ dead wood for wildlife and to avoid damage; part of silvicultural management", 1)],
        "Sanitation felling (sanitation cutting) is the removal of dead, dying, diseased, damaged or insect-infested trees from a forest. Its main purpose is to protect the health of the rest of the stand: removing infested or diseased trees stops pests and diseases - for example bark beetle outbreaks in spruce and pine forests after storms, drought or fire - from spreading to healthy trees. It also reduces the fuel load and fire risk, removes hazardous trees near roads and settlements, and allows the usable timber to be salvaged before it decays. It is a silvicultural operation that should be planned and supervised so that healthy trees and regeneration are not damaged, soil is protected, and some dead wood and snags are left for wildlife."),
    saq(4, T, "What are some of the benefits of maintaining a free flowing river? (5 marks)",
        [("Ecological connectivity: fish migration and spawning (e.g. mahseer, snow trout), aquatic and riparian biodiversity", 1.5),
         ("Natural flow and sediment regime: carries sediment and nutrients to floodplains and downstream farmland, maintains channel and habitats", 1.5),
         ("Water quality and self-purification; groundwater recharge; climate resilience and natural flood regulation", 1),
         ("Human benefits: fisheries, irrigation, drinking water, cultural and spiritual values, recreation and tourism (rafting, angling)", 1)],
        "A free-flowing river is one whose flow, connectivity and natural functions are not blocked or altered by dams and diversions. Benefits: (1) fish and other aquatic animals can migrate up and down the river to feed and spawn - for example golden mahseer and snow trout - so aquatic and riparian biodiversity is maintained; (2) the natural flow and sediment regime carries sediment and nutrients to floodplains and farmland downstream and keeps river channels, banks and habitats stable; (3) flowing, well-oxygenated water purifies itself and recharges groundwater, and natural floodplains absorb floods; (4) people benefit through fisheries, irrigation and drinking water, cultural and spiritual values, and recreation and nature tourism such as rafting and angling; and (5) a healthy, connected river is more resilient to climate change."),
]
C1 = """CASE I
A growing number of countries at all levels of development have legislations or regulations prescribing the application of Strategic Environmental Assessment (SEA) and many more are introducing it as part of their policy tools. In Bhutan the Environmental Impact Assessment was formalized in 2000 after the enactment of the Environmental Assessment Act, 2000. In 2002, the Regulation for the Environmental Clearance of Projects has included the need for SEA. SEA is a very important tool in the management of environment. This tool has been applied in Bhutan few times."""
C2 = """CASE II
The fact that environment in Bhutan is still considered to be in a pristine state is attributed to the far-sighted visions and leaderships of our beloved Kings. With the strong emphasis on the environmental conservation in Bhutan, the government has approved several environment related policies and the National Assembly also enacted many legislations with various provisions on environment. As a citizen of Bhutan, it is imperative to know these policies and legislations and it becomes more important for a person working in the environment field. With this understanding, provide answers to the following questions:"""
Q += case("envsci2021", 1, T, C1, items=[
    ("1. What is Strategic Environmental Assessment?", 10,
     [("Definition: a systematic process for evaluating the environmental (and related social and economic) consequences of proposed policies, plans and programmes at the earliest stage of decision-making", 4),
      ("Key features: applied upstream at strategic level; considers alternatives and cumulative impacts; integrates environment with development planning; public and stakeholder participation", 3),
      ("Main stages: screening, scoping, baseline and analysis of alternatives/ impacts, mitigation and recommendations, report and consultation, decision and monitoring", 3)],
     "Strategic Environmental Assessment (SEA) is a systematic process for evaluating the environmental consequences - together with related social and economic effects - of proposed policies, plans and programmes (PPPs), so that they are fully considered and addressed at the earliest appropriate stage of decision-making, on a par with economic and social considerations. Unlike project-level EIA, SEA works 'upstream': it looks at sectoral policies, national and regional development plans and programmes, compares alternatives (for example different energy or road options), and assesses cumulative and large-scale impacts. Its main stages are screening (does the PPP need SEA?), scoping of key issues, describing the baseline, identifying and comparing alternatives and their impacts, proposing mitigation and recommendations, preparing a report with stakeholder and public consultation, and taking account of the findings in the decision, followed by monitoring. In Bhutan the need for SEA was included in the 2002 Regulation for the Environmental Clearance of Projects under the Environmental Assessment Act, 2000."),
    ("2. Mention development activities in Bhutan that are relevant for application of SEA.", 10,
     [("Energy: national hydropower master plans and basin-wide hydropower development, transmission networks, renewable energy plans", 2),
      ("Transport: national road and highway network plans, farm road programmes, airports, rail links", 2),
      ("Urban and regional: urban development and structure plans, new towns and industrial estates/ special economic zones, land-use plans", 2),
      ("Mining and industry: mineral development policies/ plans, industrial development programmes", 2),
      ("Sectoral policies/ plans: Five Year Plans, agriculture/ irrigation and forestry plans, tourism policy, waste management strategy, water resource (river basin) management plans", 2)],
     "SEA is relevant to policies, plans and programmes that set the framework for many projects. In Bhutan these include: (1) energy - hydropower master plans and the development of several plants in one river basin, transmission networks and renewable energy plans; (2) transport - the national highway and road network, the farm road programme, airports and planned rail links; (3) urbanisation - structure plans for Thimphu and other towns, new townships, industrial estates and special economic zones, and land-use planning; (4) mining and industry - mineral development policy and mining plans, industrial development programmes; (5) other sectors - Five Year Plans, agriculture and irrigation programmes, forest management plans, tourism policy, waste management strategies and river basin management plans. Assessing these at the strategic level allows cumulative effects and better alternatives to be considered before individual projects are proposed."),
    ("3. What will be some of the benefits for using this tool (SEA)?", 20,
     [("Integrates environment into policy and planning early (upstream), supporting sustainable development and GNH", 3),
      ("Considers alternatives (location, technology, scale) before options are fixed; prevents rather than mitigates impacts", 3),
      ("Addresses cumulative, indirect, large-scale and transboundary impacts that project EIAs miss (e.g. several hydropower plants in one basin)", 3),
      ("Strengthens and streamlines project EIA: sets context, avoids repeated studies, saves time and cost", 3),
      ("Better, more transparent decisions: stakeholder and public participation, coordination between sectors, accountability", 3),
      ("Avoids costly mistakes and conflicts; reduces risks (disasters, climate change); helps meet international commitments (e.g. CBD, climate)", 3),
      ("Builds capacity and knowledge; links to monitoring and adaptive management", 2)],
     "(1) It integrates environmental concerns into policies, plans and programmes at the earliest stage, so development is planned sustainably in line with GNH and the constitutional duty to protect the environment. (2) It considers alternatives - different locations, technologies, scales or ways of meeting a need - before decisions are fixed, so impacts can be avoided rather than only mitigated later. (3) It deals with cumulative, indirect, large-scale and transboundary impacts that project-by-project EIA cannot capture, for example several hydropower projects, roads and transmission lines in the same river basin. (4) It strengthens and streamlines project EIA: projects that fit a sound plan face fewer issues, studies are not repeated, and approvals are faster and cheaper. (5) It improves governance: consultation with stakeholders and the public, coordination between sectors and agencies, and transparency and accountability in decisions. (6) It avoids costly mistakes, conflicts and delays, and reduces long-term risks from disasters and climate change. (7) It helps Bhutan meet commitments under multilateral environmental agreements (biodiversity, climate). (8) It builds information and capacity and sets up monitoring, so plans can be adjusted over time."),
    ("4. Would you recommend this tool to the environmental professionals? Explain your justification.", 10,
     [("Clear position (yes, with reasons)", 2),
      ("Justification: SEA fills gaps of project EIA (cumulative impacts, alternatives, policies); required by the 2002 Regulation; international good practice", 4),
      ("Practical points: build capacity, guidelines, data, institutional support and political will; integrate in planning cycles", 3),
      ("Acknowledge limitations: time, cost, data, skills; still worth it", 1)],
     "Yes, I would strongly recommend SEA to environmental professionals. Project EIA comes too late to question whether a project is needed or where it should go, and it cannot capture the cumulative effects of many projects; SEA does this at the level of policies, plans and programmes, where the biggest decisions are made. It is already provided for in Bhutan by the 2002 Regulation for the Environmental Clearance of Projects and is international good practice, but it has been applied only a few times, so professionals should promote it in sectors such as hydropower, roads, mining and urban planning. To use it well, they need training, national guidelines, good baseline data, cooperation between agencies and support from decision-makers, and SEA should be built into the Five Year Plan and sectoral planning cycles. SEA takes time, money and skills and its recommendations are not always followed, but the benefits - better decisions, fewer conflicts and long-term sustainability - outweigh these limitations."),
])
Q += case("envsci2021", 2, T, C2, items=[
    ("1. List the environment related policies that the Royal Government has adopted thus far.", 5,
     [("Any five correct, e.g. National Forest Policy of Bhutan (2011); Bhutan Water Policy (2003); Climate Change Policy of the Kingdom of Bhutan (2020); Alternative Renewable Energy Policy (2013); National Environment Strategy 'The Middle Path' (1998); Mineral Development Policy; National Irrigation Policy; Economic Development Policy - 1 mark each", 5)],
     "Environment-related policies include: (1) the National Forest Policy of Bhutan, 2011; (2) the Bhutan Water Policy, 2003; (3) the Climate Change Policy of the Kingdom of Bhutan, 2020; (4) the Alternative Renewable Energy Policy, 2013; and (5) the National Environment Strategy 'The Middle Path', 1998. Others with environmental provisions include the Mineral Development Policy, the National Irrigation Policy and the Economic Development Policy, together with strategies such as the National Waste Management Strategy and the National Biodiversity Strategies and Action Plan."),
    ("2. Briefly explain each of the policy listed above.", 15,
     [("National Forest Policy 2011: sustainable management of forests, maintain at least 60% forest cover, protected areas and biodiversity, community and private forestry, watershed protection, benefits to people", 3),
      ("Water Policy 2003: water as a precious resource; integrated water resources management by river basin; priority to drinking water and sanitation; protection of water quality and catchments; equitable use", 3),
      ("Climate Change Policy 2020: remain carbon neutral, low-emission development, adaptation and resilience, climate finance, technology, capacity and stakeholder participation", 3),
      ("Alternative Renewable Energy Policy 2013: promote solar, wind, biomass, small hydro and other renewables to diversify energy and improve energy security", 3),
      ("National Environment Strategy 1998 (Middle Path): balance development and conservation, sustainable use of natural resources; or other listed policies correctly explained", 3)],
     "National Forest Policy (2011): guides the sustainable management of Bhutan's forests to maintain forest cover (at least 60% as required by the Constitution), conserve biodiversity and watersheds through protected areas and biological corridors, promote community and private forestry, and ensure that people, especially rural communities, share the benefits. Bhutan Water Policy (2003): recognises water as a vital and finite resource; promotes integrated water resources management based on river basins; gives priority to drinking water and sanitation; and calls for protecting water quality, catchments and environmental flows and for equitable and efficient use. Climate Change Policy (2020): aims for Bhutan to remain carbon neutral and pursue low-emission, climate-resilient development; covers mitigation and adaptation, mainstreaming climate change into plans, mobilising climate finance and technology, building capacity and involving all stakeholders. Alternative Renewable Energy Policy (2013): promotes renewable sources other than large hydropower - solar, wind, biomass, small and mini hydro - to diversify the energy mix, improve energy security and reduce fossil fuel and fuelwood use. National Environment Strategy 'The Middle Path' (1998): sets out how Bhutan can balance economic development with environmental conservation - the 'middle path' - through sustainable use of natural resources, focusing on hydropower, agriculture and industry within environmental limits."),
    ("3. List environment related Acts that the National Assembly of Bhutan has enacted thus far.", 5,
     [("Any five correct, e.g. Forest and Nature Conservation Act 1995; Environmental Assessment Act 2000; Biodiversity Act 2003; National Environment Protection Act 2007; Waste Prevention and Management Act 2009; Water Act 2011; Mines and Minerals Management Act 1995; Pesticides Act 2000; Land Act 2007 - 1 mark each", 5)],
     "Environment-related Acts include: (1) the Forest and Nature Conservation Act of Bhutan, 1995; (2) the Environmental Assessment Act, 2000; (3) the Biodiversity Act of Bhutan, 2003; (4) the National Environment Protection Act, 2007; (5) the Waste Prevention and Management Act, 2009; and (6) the Water Act of Bhutan, 2011. Others with environmental provisions include the Mines and Minerals Management Act, 1995, the Pesticides Act of Bhutan, 2000 and the Land Act of Bhutan, 2007."),
    ("4. Briefly explain each of the Act listed above.", 15,
     [("Forest and Nature Conservation Act 1995: management and protection of forests, protected areas and wildlife (protected species), community forestry, forest offences and penalties", 3),
      ("Environmental Assessment Act 2000: environmental clearance required for projects, EIA procedures, roles of NEC and competent authorities, (SEA of policies/ plans), monitoring and penalties", 3),
      ("Biodiversity Act 2003: sovereign rights over genetic resources, access and benefit sharing with prior informed consent, protection of traditional knowledge, plant variety and farmers' rights", 3),
      ("National Environment Protection Act 2007: framework law; principles (precautionary, polluter pays, etc.), NEC as the highest environmental authority, standards, citizens' rights and duties, enforcement", 3),
      ("Waste Prevention and Management Act 2009 and Water Act 2011 (or other listed Acts) correctly explained: 3Rs, segregation, responsibilities, polluter pays; water as state property, priorities, IWRM, pollution control", 3)],
     "Forest and Nature Conservation Act (1995): provides for the protection and sustainable management of forests and nature; government reserved forests, protected areas and wildlife (with lists of protected species); community and social forestry; and controls on harvesting, with offences and penalties. Environmental Assessment Act (2000): requires environmental clearance before projects that may harm the environment can proceed; sets out EIA procedures, the roles of the National Environment Commission and competent authorities, assessment of policies, plans and programmes, monitoring and penalties. Biodiversity Act (2003): asserts Bhutan's sovereign rights over its biological and genetic resources; regulates access to them with prior informed consent and fair and equitable benefit sharing; protects traditional knowledge; and provides for plant variety and farmers' rights. National Environment Protection Act (2007): the framework environmental law; it sets principles such as the precautionary principle and polluter pays, establishes the National Environment Commission as the highest decision-making body on the environment, provides for environmental standards, and defines the rights and duties of citizens and agencies and enforcement. Waste Prevention and Management Act (2009): promotes reduce, reuse and recycle, segregation at source and proper disposal; assigns responsibilities to implementing agencies, local governments and waste generators; prohibits littering and illegal dumping; applies polluter pays. Water Act (2011): treats water as state property; sets priorities of use (drinking water and sanitation first); promotes integrated water resources management by river basin; requires clearances for water use and controls pollution of water bodies."),
    ("5. Discuss whether Bhutan has adequate Policies and Acts to safeguard the environment. Justify your opinion.", 10,
     [("Clear opinion stated", 1),
      ("Strengths: Constitution Article 5 (60% forest cover), comprehensive set of Acts and policies covering forests, biodiversity, EA, waste, water, climate; GNH; protected area network; strong results (forest cover, carbon negative)", 4),
      ("Gaps: weak enforcement and monitoring, limited capacity and funding, overlaps and coordination problems, outdated provisions, emerging issues (e-waste, plastics, air quality, urbanisation, climate change), development pressure", 4),
      ("Conclusion: framework largely adequate; focus on implementation, review and harmonisation", 1)],
     "In my opinion Bhutan has a largely adequate legal and policy framework, but implementation is the weak point. Strengths: the Constitution (Article 5) makes every Bhutanese a trustee of the environment and requires at least 60% forest cover for all time; there are Acts covering forests and wildlife, environmental assessment, biodiversity, a framework environment law, waste and water, supported by policies on forests, water, climate change and renewable energy and by GNH; the results are visible - over 70% forest cover, about half the country in protected areas and biological corridors, and carbon-negative status. Gaps: enforcement and monitoring are weak because of limited staff, funds and data; mandates of agencies overlap and coordination is poor; some laws and regulations are outdated or lack rules for emerging issues such as e-waste, plastics, urban air and water pollution, and climate change impacts; and pressure from hydropower, roads, mining and urbanisation is rising. Therefore the framework is broadly adequate, but it needs regular review and harmonisation, stronger enforcement and capacity, and public participation to safeguard the environment effectively."),
])
PATTERN = STANDARD
