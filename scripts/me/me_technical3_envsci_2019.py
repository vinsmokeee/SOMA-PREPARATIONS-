"""ME Technical Paper III (Subject Specialisation Paper), Environmental Science, BCSE 2019 - real paper (PDF sent by the founder;
exam held 13 October 2019).
Standard pattern, same as the 2025 Environmental Science paper (the latest), so it is ADDED to the pattern. Marks already match
the latest layout (30 MCQs, 4 short answers x 5, Case I or II x 50; Case I 5 + 15 + 30, Case II 5 + 15 + 10 + 20, as printed).
No re-layout needed. Short answers printed no part marks (single 5-mark questions).
Repeats (same question already live for Environmental Science, recorded as 2019 appearances, NOT loaded and not padded):
MCQ 2 (year Bhutan designated its first protected area, Manas Wildlife Sanctuary), MCQ 21 (most responsible for the world
water crisis), MCQ 26 (example of a (one-way) ecological cycle - the 2019 print lost 'one-way'). So Part I has 27 MCQs here.
Replaced by new MCQs (marked new): 6 (exchange of gases between organism and environment - 'external respiration' and
'respiration' both defensible), 15 (two main reasons for soil degradation - the global GLASOD assessment ranks overgrazing,
deforestation and agriculture close together; more than one option defensible), 24 (major reservoir of carbon -
sedimentary rock vs the ocean both defensible depending on whether the active cycle is meant), 30 (altitude of blue pine
forest in Bhutan - sources give about 1,800/2,100-3,000/3,100 m; no option matches: FAO, Forestry in Bhutan,
https://www.fao.org/4/x3934e/X3934E02.htm).
Keys checked on the web: MCQ 23 - the National Biodiversity Centre says Bhutan's first Biodiversity Action Plan was developed
in 1997 (published 1998; 1998 is not an option): https://nbc.gov.bt/nbsap ; MCQ 20 - the Bhutan Forest Act 1969 is the first
environment-related Act of the National Assembly (FLAGGED for an expert to confirm).
Fixes: MCQ 5 'Anerobic' -> 'Anaerobic'; MCQ 19 'form' -> 'from'; MCQ 22 'Phobjekha' -> 'Phobjikha'; MCQ 27 'Aldoleopold' ->
'Aldo Leopold'; MCQ 29 printed 'September 26' and called the Montreal Protocol 'the first global environmental protection
treaty' - it was signed on 16 September 1987, so the stem is reworded with the correct day.
No figures in this paper.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Environmental Science): BCSE 2019, batch 1"
GROUP_TAG = "envsci2019"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "environmental-science"
ADDS_TO_PAPER = True  # 2025 is the latest Environmental Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Technical Paper III, Environmental Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Environmental Science"

MCQ = r"""[
{
"n": 1,
"stem": "When Chlorofluorocarbons are released into the atmosphere, chlorine chemical destroys the",
"opts": [
"Beta molecules",
"Helium molecules",
"Argon molecules",
"Ozone molecules"
]
},
{
"n": 2,
"stem": "The Royal Government of Bhutan designated its first protected area, the Manas Wildlife Sanctuary in",
"opts": [
"1952",
"1966",
"1969",
"1974"
]
},
{
"n": 3,
"stem": "Gene frequency, gene flow, population density, age distribution, over population are attributes of",
"opts": [
"Community",
"Population",
"Groups",
"Individuals"
]
},
{
"n": 4,
"stem": "Oxygen which is released during the process of photosynthesis comes from",
"opts": [
"Hydrogen",
"Leaves",
"Water",
"Oxygen"
]
},
{
"n": 5,
"stem": "Type of respiration which humans adopt in severe physical activities is",
"opts": [
"Aerobic",
"Anerobic",
"Fermentation",
"Accumulation"
]
},
{
"n": 6,
"stem": "Exchange of gases between organisms and environment is termed as",
"opts": [
"Internal respiration",
"External respiration",
"Respiration",
"Acquired respiration"
]
},
{
"n": 7,
"stem": "Human beings can hear range of sound frequency between",
"opts": [
"20 - 20,000 Hertz",
"10 - 1,000 Hertz",
"1 - 100 Hertz",
"1 - 7 Hertz"
]
},
{
"n": 8,
"stem": "First International Conference on environment was held in",
"opts": [
"March, 1968",
"March, 1970",
"June, 1970",
"June, 1972"
]
},
{
"n": 9,
"stem": "Sound becomes hazardous noise pollution at decibels",
"opts": [
"above 50",
"above 80",
"above 100",
"above 130"
]
},
{
"n": 10,
"stem": "Invasive species are able to survive and thrive in a new environment because of all of the following EXCEPT",
"opts": [
"The ability to travel long distances.",
"The increased risk of predation.",
"The decreased threat of disease.",
"The ability to outcompete native species."
]
},
{
"n": 11,
"stem": "Species that fulfill a narrow niche and depend on specific requirements for survival are considered",
"opts": [
"Generalists",
"Specialists",
"Survivors",
"None of the above."
]
},
{
"n": 12,
"stem": "Which part of the ocean contains most of its primary productivity?",
"opts": [
"Benthic zone",
"Abyssal zone",
"Intertidal zone",
"Photic zone"
]
},
{
"n": 13,
"stem": "What is the difficulty when conducting a cost-benefit analysis relating to an environmental action?",
"opts": [
"Benefits usually outweigh costs.",
"The environmental costs and benefits associated with an action cannot necessarily be quantified.",
"The benefits are usually exceptionally high with respect to costs.",
"The costs and benefits of an environmental action cannot be assessed."
]
},
{
"n": 14,
"stem": "Potential threats of biodiversity as a result of climate change include all of the following EXCEPT",
"opts": [
"An increase in drought in some regions.",
"The possibility that glaciers will increase in size.",
"An increase in global average surface temperature.",
"The possibility that specialized species may perish."
]
},
{
"n": 15,
"stem": "Soil degradation is an increasing global problem. Two main reasons for soil degradation are",
"opts": [
"Agriculture and Deforestation",
"Industrialization and Deforestation",
"Overgrazing and Climate change",
"Climate change and Agriculture"
]
},
{
"n": 16,
"stem": "In which of the following ecosystems do tree roots serve as important havens for biodiversity?",
"opts": [
"Coral reefs",
"Mangrove forests",
"Estuaries",
"Freshwater wetlands"
]
},
{
"n": 17,
"stem": "A resource manager attempts to harvest as many trees as possible without depleting the overall supply. This application is the concept of",
"opts": [
"Selective management",
"Maximum sustainable yield",
"Adaptive management",
"Ecosystem-based management"
]
},
{
"n": 18,
"stem": "Often endemic species is more prone to extinction than other species because it",
"opts": [
"is endangered.",
"is found only in one location on the planet.",
"is an introduced species.",
"has a limited food source."
]
},
{
"n": 19,
"stem": "How can asbestos be harmful to humans?",
"opts": [
"Asbestos binds to hemoglobin and blocks oxygen from binding, preventing oxygen form circulating in the blood.",
"Asbestos acts as an endocrine disruptor.",
"Asbestos lodges in the lining of the lungs, provoking the production of acid to destroy the invader, but over time it can potentially lead to cancer.",
"Asbestos can be absorbed into the blood, potentially poisoning the body."
]
},
{
"n": 20,
"stem": "In which year was the first environment related Act enacted by the National Assembly of Bhutan?",
"opts": [
"1952",
"1969",
"1974",
"1995"
]
},
{
"n": 21,
"stem": "Which of the following is most responsible for world water crisis?",
"opts": [
"Dams",
"Floods",
"Drought",
"Population growth"
]
},
{
"n": 22,
"stem": "One of the Ramsar site designated in Bhutan is located at",
"opts": [
"Phobjekha",
"Punatsangchhu",
"Amochhu",
"Wangchhu"
]
},
{
"n": 23,
"stem": "In which year was the first Biodiversity Action Plan developed as a framework to improve conservation and sustainable utilization of Bhutan’s natural biodiversity?",
"opts": [
"1994",
"1995",
"1996",
"1997"
]
},
{
"n": 24,
"stem": "The major reservoir of carbon is",
"opts": [
"the atmosphere.",
"ocean bed.",
"plant and animals.",
"rock."
]
},
{
"n": 25,
"stem": "What is edge species?",
"opts": [
"The species which occur abundantly in the ecotone.",
"Species on the verge of extinction.",
"Rare species.",
"Endemic species."
]
},
{
"n": 26,
"stem": "An example of one ecological cycle is",
"opts": [
"Carbon dioxide cycle",
"Water cycle",
"Energy cycle",
"Oxygen cycle"
]
},
{
"n": 27,
"stem": "“Silent Spring” is a well-known book written by",
"opts": [
"John Miller",
"Charles Darwin",
"Aldoleopold",
"Rachel Carson"
]
},
{
"n": 28,
"stem": "Many wild plant and animals are on the verge of extinction due to",
"opts": [
"Habitat destruction",
"Climate change",
"Urbanization",
"None of the above."
]
},
{
"n": 29,
"stem": "The first global environmental protection treaty “the Montreal Protocol” was signed on September 26,………………. .",
"opts": [
"1981",
"1985",
"1987",
"1990"
]
},
{
"n": 30,
"stem": "In Bhutan, the blue pine forest is found in the altitude range of",
"opts": [
"3000 masl+range",
"2500 – 3500 masl",
"1500 – 3200 masl",
"2000 – 2500 masl"
]
}
]
"""

FIX = {5: {"opts": ["Aerobic", "Anaerobic", "Fermentation", "Accumulation"]},
       19: {"opts": ["Asbestos binds to hemoglobin and blocks oxygen from binding, preventing oxygen from circulating in the blood.",
                     "Asbestos acts as an endocrine disruptor.",
                     "Asbestos lodges in the lining of the lungs, provoking the production of acid to destroy the invader, but over time it can potentially lead to cancer.",
                     "Asbestos can be absorbed into the blood, potentially poisoning the body."]},
       22: {"opts": ["Phobjikha", "Punatsangchhu", "Amochhu", "Wangchhu"]},
       27: {"opts": ["John Miller", "Charles Darwin", "Aldo Leopold", "Rachel Carson"]},
       29: {"stem": "The Montreal Protocol on Substances that Deplete the Ozone Layer was signed on 16 September of which year?"}}
KEY = {
    1: ("d", "Chlorine released from CFCs by UV light breaks down ozone molecules in the stratosphere in a chain reaction."),
    3: ("b", "Gene frequency, gene flow, density and age distribution are attributes of a population, not of an individual or a community."),
    4: ("c", "The oxygen released in photosynthesis comes from the splitting of water (photolysis)."),
    5: ("b", "In severe exercise oxygen supply cannot keep up, so muscles respire anaerobically and form lactic acid."),
    7: ("a", "The human ear hears sounds of about 20 Hz to 20,000 Hz."),
    8: ("d", "The UN Conference on the Human Environment was held in Stockholm in June 1972."),
    9: ("b", "Sound above about 80 dB is generally treated as hazardous noise; long exposure damages hearing."),
    10: ("b", "Invasive species thrive because they escape their natural predators; an increased risk of predation would not help them."),
    11: ("b", "Specialists have a narrow niche and depend on particular food or habitat conditions."),
    12: ("d", "Photosynthesis needs light, so most ocean primary productivity is in the sunlit photic zone."),
    13: ("b", "Many environmental costs and benefits (clean air, biodiversity, scenery) have no market price and are hard to quantify."),
    14: ("b", "Climate change makes glaciers shrink, not grow; the other options are real threats."),
    16: ("b", "The tangled roots of mangroves give shelter and nursery grounds to fish, crabs and many other species."),
    17: ("b", "Maximum sustainable yield is the largest harvest that can be taken without depleting the stock."),
    18: ("b", "An endemic species lives in only one place, so a local threat can wipe out the whole species."),
    19: ("c", "Inhaled asbestos fibres lodge in the lungs and their lining, causing inflammation, asbestosis, lung cancer and mesothelioma."),
    20: ("b", "The Bhutan Forest Act of 1969 was the first environment-related Act passed by the National Assembly."),
    22: ("a", "Gangtey-Phobji (Phobjikha) is one of Bhutan's Ramsar sites, with Bumdeling and Khotokha."),
    23: ("d", "Bhutan's first Biodiversity Action Plan was developed in 1997 (published in 1998)."),
    25: ("a", "Edge species are species that occur most abundantly in the ecotone (edge effect)."),
    27: ("d", "Silent Spring (1962), on the harm caused by pesticides such as DDT, was written by Rachel Carson."),
    28: ("a", "Habitat destruction is the main cause of species being pushed towards extinction."),
    29: ("c", "The Montreal Protocol was signed on 16 September 1987; 16 September is World Ozone Day."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "In humans, the exchange of oxygen and carbon dioxide between the air in the alveoli and the blood takes place by",
            ["active transport", "diffusion", "osmosis", "phagocytosis"], "b",
            "Gases move between alveolar air and blood capillaries by diffusion, down their partial pressure gradients."),
    new_mcq(2, T, "Which practice helps most to reduce soil erosion on steep cultivated slopes?",
            ["Ploughing up and down the slope", "Burning crop residues after harvest", "Terracing and contour farming", "Leaving the land bare during the monsoon"], "c",
            "Terraces and contour farming slow surface run-off so rain soaks in instead of washing the soil away."),
    new_mcq(3, T, "The conversion of atmospheric nitrogen into ammonia by bacteria such as Rhizobium is called",
            ["Nitrification", "Denitrification", "Ammonification", "Nitrogen fixation"], "d",
            "Nitrogen fixation turns N₂ into ammonia; nitrification oxidises ammonia to nitrite and nitrate."),
    new_mcq(4, T, "Which forest type typically grows at the highest altitude, just below the treeline, in the Himalaya?",
            ["Subtropical broadleaved forest", "Chir pine forest", "Fir forest", "Warm broadleaved forest"], "c",
            "Fir forests occupy the upper conifer belt just below the alpine scrub and meadows; chir pine and broadleaved forests are lower."),
    saq(1, T, "If it's hard to predict the week's weather, how can one project climate change? (5 marks)",
        [("Weather is the short-term state of the atmosphere (hours to days) and is chaotic: small errors in initial conditions grow, so detailed forecasts fail after about 1-2 weeks", 1.5),
         ("Climate is the long-term average and variability of weather (30 years or more); projections estimate statistics, not the weather on a given day", 1.5),
         ("Climate is governed by the energy balance - forcings such as greenhouse gas concentrations, solar output, aerosols - which can be calculated with physics-based climate models", 1),
         ("Models are checked against past climate (observations, paleoclimate); ensembles and scenarios (e.g. SSPs/ RCPs) give ranges; analogy: you cannot predict one dice throw but can predict the average of many", 1)],
        "Weather and climate are different things. Weather is the state of the atmosphere at a place over hours and days; it is chaotic, so small errors in the starting conditions grow quickly and detailed forecasts lose skill after about one to two weeks. Climate is the long-term average and range of weather - usually over 30 years or more - such as average temperature, rainfall and the frequency of extremes. Climate projections do not try to say what the weather will be on a given day; they estimate how these statistics change. Long-term climate is controlled by the Earth's energy balance - the energy received from the sun and the energy trapped or reflected because of greenhouse gases, aerosols, clouds, ice and land cover. These are governed by well-known physical laws, so climate models can calculate how the climate responds when, for example, carbon dioxide concentrations rise. The models are tested by checking that they reproduce past and present climate, and many model runs (ensembles) under different emission scenarios give a range of likely outcomes. An analogy: we cannot predict the result of one throw of a dice, but we can predict the average over many throws, and how it changes if the dice is loaded."),
    saq(2, T, "How will the single use plastic ban in Bhutan contribute to environmental conservation? (5 marks)",
        [("Less plastic litter in streets, rivers, forests and landscapes; cleaner environment and tourism image", 1),
         ("Protects wildlife and livestock (ingestion, entanglement) and aquatic ecosystems; less microplastics in soil and water", 1),
         ("Less waste going to landfills; fewer blocked drains and floods; less open burning releasing toxic fumes (dioxins)", 1),
         ("Saves fossil fuels and reduces greenhouse gas emissions from production and disposal of plastics", 1),
         ("Encourages reusable and biodegradable alternatives (cloth, bamboo, cane bags), behaviour change and local livelihoods; supports Bhutan's waste and conservation policies (e.g. Waste Prevention and Management Act)", 1)],
        "Banning single-use plastics such as carry bags reduces a major and long-lasting source of pollution. (1) Plastic bags take hundreds of years to break down; the ban reduces litter along roads, in towns, rivers and forests, keeping the landscape clean - important for Bhutan's environment and its tourism image. (2) It protects animals: cattle, wild animals and fish eat or become entangled in plastic, and plastic breaks into microplastics that contaminate soil, water and food chains. (3) It reduces the volume of waste going to Bhutan's limited landfills, prevents plastics from clogging drains and causing urban flooding, and reduces open burning of plastic, which releases toxic gases such as dioxins. (4) Plastics are made from fossil fuels, so less use saves resources and reduces greenhouse gas emissions from manufacture, transport and disposal. (5) It encourages people to use reusable and biodegradable alternatives such as cloth, jute, cane and bamboo bags, which can also support local crafts and livelihoods, and it changes attitudes towards waste in line with Bhutan's commitment to environmental conservation and its waste management laws."),
    saq(3, T, "Why are wetlands important? (5 marks)",
        [("Biodiversity and habitat: breeding, feeding and wintering grounds for birds (e.g. black-necked crane in Phobjikha, Bumdeling), fish, amphibians and plants", 1.5),
         ("Hydrological functions: store water, recharge groundwater, maintain dry-season flow and springs; reduce floods by absorbing excess water", 1.5),
         ("Water purification: trap sediments, absorb nutrients and pollutants; carbon storage (peatlands) and climate regulation", 1),
         ("Livelihood and cultural value: fish, fodder, reeds, medicinal plants, agriculture, ecotourism, education, religious and cultural sites", 1)],
        "Wetlands - marshes, bogs, lakes, river floodplains and similar areas - are among the most productive ecosystems. (1) They are rich in biodiversity and provide breeding, feeding and wintering habitat for many birds, fish, amphibians, insects and plants; in Bhutan the wetlands of Phobjikha, Bumdeling and Khotokha are wintering grounds of the vulnerable black-necked crane, and river wetlands support the white-bellied heron. (2) They act like sponges: they store rainwater, recharge groundwater, feed springs and keep streams flowing in the dry season, and reduce flood peaks downstream. (3) They purify water by trapping sediment and absorbing nutrients and pollutants, and peat wetlands store large amounts of carbon, helping to regulate the climate. (4) They support people's livelihoods through fish, fodder, reeds, medicinal plants and farming, and provide recreation, ecotourism, education and research; many lakes and wetlands also have cultural and religious value. Because of these values, wetlands of international importance are protected under the Ramsar Convention."),
    saq(4, T, "What is the importance of celebrating every year on 5th June as World Environment Day? (5 marks)",
        [("Background: declared by the UN General Assembly in 1972 (Stockholm Conference), first held in 1974; led by UNEP with a theme and host country each year", 1),
         ("Raises public awareness of environmental issues (pollution, climate change, biodiversity loss, plastics) worldwide", 1),
         ("Encourages action by individuals, communities, schools, businesses and governments - clean-up campaigns, tree planting, waste reduction", 1.5),
         ("Gives governments a platform to announce policies and commitments; promotes international cooperation and the sharing of solutions", 1),
         ("In Bhutan: reinforces the constitutional duty to protect the environment and GNH values; national events, clean-up and planting drives", 0.5)],
        "World Environment Day was established by the UN General Assembly in 1972, on the opening day of the Stockholm Conference on the Human Environment, and has been celebrated every 5 June since 1974. It is led by the UN Environment Programme, with a different theme and host country each year. Its importance: (1) it raises awareness among millions of people around the world about urgent environmental issues such as pollution, plastics, climate change, land degradation and biodiversity loss; (2) it encourages practical action by individuals, communities, schools, businesses and governments - clean-up campaigns, tree planting, waste reduction and energy saving; (3) it gives governments and organisations a platform to announce new policies, laws and commitments, and promotes international cooperation and the sharing of solutions; (4) it builds a sense of shared responsibility for the planet, especially among young people. In Bhutan the day is marked with national events, cleaning and planting campaigns, reminding citizens of the constitutional duty of every Bhutanese to protect the environment and of the importance of conservation in Gross National Happiness."),
]
C1 = """CASE I
Forest fire can be caused by natural as well as manmade causes. Fire is an integral part of forests and many forests types have evolved and adapted to fire. In Bhutan, every year there are several incidences of forest fires. Similarly, wildfires across the nations are not uncommon but the fire in the Amazon Rainforest in Brazil is a global concern because as much of its history, rainforest has been fire-resistant due to its natural moisture and humidity. Answer the following questions:"""
C2 = """CASE II
The quality of the environment, both natural and man-made, is essential to tourism. However, the relationship of tourism with the environment is complex. It involves many activities that can have adverse environmental effects. Many of these impacts are linked with the construction of general infrastructure such as roads and airports, and of tourism facilities, including resorts, hotels, restaurants, shops, etc. The negative impacts of tourism development can gradually destroy environmental resources on which it depends. On the other hand, tourism has the potential to create beneficial effects on the environment by contributing to environmental protection and conservation. Growing environmental concern coupled with an emerging dissatisfaction with mass tourism led to increased demand for ecotourism. Based on this information, answer the following:"""
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("1. Mention types of forest fires.", 5,
     [("Ground fire: burns organic matter (humus, peat, roots) below the litter layer; smoulders slowly without flame, hard to detect and put out", 2),
      ("Surface fire: burns litter, grass, herbs, shrubs and small trees on the forest floor; the most common type", 1.5),
      ("Crown fire: spreads through the tree crowns/ canopy, very fast and intense, usually driven by wind and common in conifer (pine) forests", 1.5)],
     "Forest fires are classified into three types by the layer of fuel they burn. (1) Ground fire: burns the organic matter below the surface litter - humus, peat and roots; it smoulders slowly with little flame or smoke, can continue for a long time and is difficult to detect and extinguish. (2) Surface fire: burns the dry leaves, twigs, grasses, herbs, shrubs and young trees on the forest floor; it is the most common type in Bhutan, especially in the dry winter and spring in chir pine and blue pine forests. (3) Crown fire: spreads through the crowns of trees from tree to tree, usually after a surface fire climbs up ladder fuels; driven by wind it is very fast, intense and destructive, especially in conifer forests."),
    ("2. There is a fire in the Amazon Rainforest of Brazil. Why is the Amazon rainforest so important to life on Earth?", 15,
     [("Biodiversity: the largest tropical rainforest (about 5.5 million km² across nine countries) holding about one in ten known species; many endemic and undiscovered species; source of medicines, food and genetic resources", 4),
      ("Carbon store and climate regulation: stores very large amounts of carbon (about 150-200 billion tonnes) in trees and soil; absorbs CO₂, so its loss and burning release greenhouse gases and accelerate global warming", 4),
      ("Water cycle: transpiration recycles rainfall; 'flying rivers' carry moisture across South America; influences regional and global rainfall and atmospheric circulation; the Amazon River carries about 15-20% of the world's river discharge to the ocean", 4),
      ("People and ecosystem services: home to indigenous peoples and their cultures; livelihoods, food, timber and non-timber products; soil protection; risk of a tipping point turning forest into savanna if deforestation and fire continue", 3)],
     "The Amazon is the largest tropical rainforest on Earth, covering about 5.5 million km² across Brazil and eight other countries, and it matters to life on the whole planet. Biodiversity: it holds roughly one in ten of all known species - plants, insects, birds, fish, mammals such as the jaguar - many found nowhere else and many still undescribed; it is a source of food, medicines and genetic resources. Climate: its trees and soils store an enormous amount of carbon (of the order of 150-200 billion tonnes) and, while healthy, it absorbs carbon dioxide from the atmosphere; burning and clearing release this carbon and accelerate global warming. Water: through transpiration the forest returns huge amounts of water vapour to the air, recycling much of its own rainfall and sending 'flying rivers' of moisture that bring rain to farms and cities across South America; the Amazon River carries roughly 15-20% of all river water reaching the oceans, and the forest influences atmospheric circulation and rainfall far beyond the region. People: it is home to hundreds of indigenous groups whose cultures and livelihoods depend on the forest, and it provides timber, fruits, nuts, fish and other ecosystem services such as soil protection. Because the rainforest is naturally moist and not adapted to fire, repeated fires and deforestation could push it past a tipping point where large parts turn into dry savanna, releasing more carbon and causing irreversible loss - which is why fires there are a global concern."),
    ("3. Discuss some environmental impact of forest fire?", 30,
     [("Loss of vegetation and biodiversity: trees, seedlings and regeneration killed; habitat destroyed; wildlife killed or displaced; fire-sensitive species replaced by fire-tolerant/ invasive species and grasses; loss of rare and endemic species", 6),
      ("Soil: burning of litter and humus; loss of organic matter, nutrients (N lost by volatilisation) and soil organisms; water-repellent soils; exposed soil eroded by rain, landslides on steep slopes", 6),
      ("Water: more run-off and floods, less infiltration and groundwater recharge, drying springs; ash and sediment pollute streams, harm fish and drinking-water supplies and silt reservoirs/ hydropower plants", 5),
      ("Air and climate: smoke, particulate matter (PM2.5), CO, NOx and other pollutants - haze and health problems; release of stored carbon as CO₂, methane and black carbon - adds to global warming; loss of carbon sink", 6),
      ("Ecosystem processes and services: changes in forest structure and succession; pest and disease outbreaks in weakened trees; loss of timber, NWFPs, grazing, watershed protection, scenic and tourism value", 4),
      ("Positive/ ecological role and Bhutan context: some fire-adapted ecosystems (chir pine) need low-intensity fire for regeneration and nutrient release; but most fires in Bhutan are human-caused and occur in the dry winter-spring season and damage the environment; prevention and community fire management needed", 3)],
     "Forest fires affect almost every part of the environment. (1) Vegetation and biodiversity: fires kill trees, saplings, seedlings and ground plants, destroy seeds and regeneration, and change the composition of the forest; fire-sensitive broadleaved species may be replaced by fire-tolerant pines, grasses, weeds and invasive species. Animals - especially slow-moving ones, nesting birds, young animals, insects and soil fauna - are killed, and others lose their food and shelter and are forced to move, sometimes into farms and villages, increasing human-wildlife conflict. Rare and endemic species with small ranges can be lost. (2) Soil: the litter and humus layer burns away; organic matter and nutrients are lost (nitrogen and sulphur go up in smoke, and nutrients in the ash are easily washed away); soil micro-organisms and earthworms are killed; intense fires can make the soil water-repellent and bake it. The bare soil is then exposed to rain, causing sheet and gully erosion and, on Bhutan's steep slopes, landslides. (3) Water: with the vegetation and litter gone, less rain soaks in and more runs off, leading to flash floods, less groundwater recharge and drying springs and streams in the dry season. Ash, sediment and debris wash into rivers, raising turbidity and nutrient levels, harming fish and aquatic life, polluting drinking-water sources and silting irrigation channels, reservoirs and hydropower intakes. (4) Air and climate: smoke contains fine particles (PM2.5 and PM10), carbon monoxide, nitrogen oxides, volatile organic compounds and other pollutants that cause haze, reduce visibility and harm human health (respiratory and eye problems). Burning releases the carbon stored in trees and soil as carbon dioxide, methane and black carbon, adding to global warming, and the burnt forest no longer acts as a carbon sink until it regrows; black carbon deposited on snow and glaciers speeds up melting. (5) Ecosystem processes and services: repeated fires change the structure and succession of the forest, prevent regeneration and can convert forest into scrub or grassland; weakened trees are attacked by bark beetles, pests and diseases; communities lose timber, firewood, non-wood forest products, grazing and the watershed protection and scenic value on which tourism depends. (6) Ecological role: in fire-adapted ecosystems such as chir pine forests, light surface fires can clear litter, release nutrients and help some seeds germinate; but in Bhutan most fires are caused by people (burning of fields and pasture, carelessness, short circuits) during the dry winter and spring, and frequent or intense fires do far more harm than good. Prevention, early detection, fire lines and community-based fire management are therefore essential."),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("1. What is Ecotourism?", 5,
     [("Definition: responsible travel to natural areas that conserves the environment, sustains the well-being of local people and involves interpretation and education (TIES)", 3),
      ("Key elements: nature-based, low impact, benefits conservation and local communities, respects local culture, small scale", 2)],
     "Ecotourism is responsible travel to natural areas that conserves the environment, sustains the well-being of local people and involves interpretation and education (the definition of The International Ecotourism Society). It is nature-based tourism - such as bird watching, trekking and visiting protected areas - that is small in scale and low in impact, that gives part of its income to conservation and to local communities, and that respects local culture while helping visitors to learn about and value nature."),
    ("2. Discuss some characteristics of Ecotourism.", 15,
     [("Nature-based: takes place in relatively undisturbed natural areas, protected areas and cultural landscapes", 2.5),
      ("Minimises negative impacts: small groups, low-impact facilities and transport, waste and energy management, carrying capacity respected", 2.5),
      ("Contributes to conservation: entry fees, permits and donations fund protected areas and wildlife protection", 2.5),
      ("Benefits local communities: employment, homestays, guides, local products; community participation in planning and decisions; fair sharing of income", 2.5),
      ("Environmental and cultural education/ interpretation for visitors and hosts; builds awareness and respect", 2.5),
      ("Respects local culture and traditions; ethical, responsible behaviour of tourists and operators; sustainable over the long term", 2.5)],
     "The main characteristics of ecotourism are: (1) It is nature-based: it takes place in natural areas such as national parks, wildlife sanctuaries, wetlands and mountains, often together with the traditional culture of the people living there. (2) It minimises negative impacts: groups are small, facilities are simple and built with local materials, waste, water and energy are managed carefully, trails and visitor numbers are kept within the carrying capacity of the site. (3) It contributes directly to conservation: entry fees, permits, levies and donations are used to manage protected areas, protect wildlife and restore habitats, giving an economic reason to conserve nature. (4) It benefits local communities: local people are employed as guides, porters, cooks and homestay hosts, sell local food and handicrafts, and take part in planning and managing tourism, so income stays in the area and is shared fairly. (5) It educates: interpretation by guides, visitor centres and information helps visitors and local people to understand and value nature and culture. (6) It respects local culture and traditions, and expects responsible behaviour from tourists and operators, so that tourism can continue in the long term without degrading the resources it depends on - for example community-based trekking and homestays in Bhutan's protected areas."),
    ("3. Discuss the relationship of tourism to Climate Change.", 10,
     [("Tourism contributes to climate change: greenhouse gas emissions mainly from transport (especially air travel), also accommodation (heating, cooling, energy), activities and food; about 5-8% of global emissions by recent estimates", 4),
      ("Climate change affects tourism: glacier and snow loss (mountain and ski tourism), extreme weather, floods and landslides damaging infrastructure, coral bleaching and sea-level rise, changes in seasons and attractiveness, health risks; in Bhutan, GLOFs and landslides affect treks and roads", 4),
      ("Response: mitigation (low-carbon transport, renewable energy, energy-efficient buildings, carbon offsetting, high-value low-volume tourism) and adaptation (diversifying products, risk planning)", 2)],
     "The relationship works in both directions. Tourism contributes to climate change: travel, especially by air and by private car, produces most of tourism's greenhouse gas emissions, while hotels and resorts use energy for heating, cooling, lighting and hot water, and food, activities and construction add more; recent estimates put tourism at roughly 5-8% of global emissions, and the share is growing as travel increases. Climate change in turn affects tourism: rising temperatures shrink glaciers and snow cover, reducing the attraction of mountain and ski destinations; extreme rainfall, floods, landslides and storms damage roads, airports and hotels and disrupt travel; coral reefs bleach and beaches erode as the sea rises; seasons and wildlife migrations shift; heat waves and diseases make some places less attractive. In Bhutan, glacier retreat, GLOF risk, landslides that block roads and changes in flowering seasons and bird migration may affect trekking, festival and nature tourism. The tourism sector therefore needs both mitigation - low-carbon transport, renewable energy, energy-efficient buildings, local food, carbon offsetting and policies such as Bhutan's high-value, low-volume tourism with its Sustainable Development Fee - and adaptation, such as risk planning, climate-proof infrastructure and diversifying tourism products."),
    ("4. Discuss some of the benefits and adverse impacts of tourism in Bhutan.", 20,
     [("Economic benefits: foreign exchange (convertible currency), government revenue (Sustainable Development Fee, taxes), employment (guides, hotels, transport, handicrafts), income for rural communities (homestays, farmhouses), growth of related sectors", 5),
      ("Environmental and social benefits: funds for conservation and social services (SDF), incentive to conserve forests, protected areas and wildlife; revival and promotion of culture, crafts, festivals and architecture; international image and awareness", 5),
      ("Adverse environmental impacts: waste and litter on trekking routes and in towns, pressure on water and energy, pollution from vehicles, trail erosion, disturbance to wildlife, construction of roads and hotels in sensitive areas, uncontrolled campsites", 5),
      ("Adverse socio-cultural/ economic impacts: commercialisation of culture and festivals, changes in values and dress, crowding of religious sites, seasonality and concentration in the west (Paro, Thimphu, Punakha), rising prices, leakage of income, dependence on tourism (e.g. COVID-19 shock); mitigation through high-value low-volume policy and regulations", 5)],
     "Benefits: (1) Economic - tourism is one of Bhutan's main sources of foreign exchange and government revenue through the Sustainable Development Fee and taxes; it creates jobs for guides, drivers, hotel and restaurant staff, cooks and pack-animal owners, and brings income to rural communities through homestays, farmhouses, local food and the sale of textiles and handicrafts; it stimulates related sectors such as transport, agriculture and construction. (2) Environmental and social - revenue helps to fund conservation, health and education; the value of pristine landscapes and wildlife to visitors gives an extra reason to conserve forests and protected areas; tourism helps to revive and promote traditional arts, crafts, architecture and festivals, and builds Bhutan's international image as a green, carbon-negative country. Adverse impacts: (1) Environmental - waste and litter along trekking routes, campsites and in towns; pressure on water supply, energy and sewage systems; air pollution and congestion from tourist vehicles; trail erosion and damage to vegetation at popular sites; disturbance to wildlife such as the black-necked crane; and construction of roads, hotels and resorts in sensitive areas. (2) Socio-cultural - commercialisation of religious festivals and sites, crowding at dzongs and lhakhangs, possible changes in local values, dress and behaviour, and loss of authenticity. (3) Economic - tourism is seasonal and concentrated in the western dzongkhags (Paro, Thimphu, Punakha), so benefits are unevenly shared; prices and land values rise; some income leaks out through imports and foreign operators; and over-dependence makes the economy vulnerable, as the COVID-19 closure showed. Bhutan manages these impacts through its high-value, low-volume (low-impact) tourism policy, the Sustainable Development Fee, rules for guides and operators, and community-based and eco-tourism programmes."),
])
for x in Q:
    if x.get("key") == "M20":
        x["issues"] = ["Expert check: key b (Bhutan Forest Act 1969 as the first environment-related Act of the National Assembly)."]
    if x.get("key") == "M23":
        x["issues"] = ["Key d per National Biodiversity Centre (BAP developed 1997, published 1998): https://nbc.gov.bt/nbsap"]
PATTERN = STANDARD
