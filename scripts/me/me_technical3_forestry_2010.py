"""ME Technical Paper III (Subject Specialisation Paper), Forestry, BCSE 2010 - real paper (RCSC PDF with a text layer; exam
date 24 November 2010, read on the cover). All 10 of 10 pages present (instructions, MCQs on pages 2-8, short answers on
page 8, cases on pages 9-10); questions taken from the text layer and checked against the page images. No figures.
Layout: the 2010 paper matches the latest (2024, STANDARD) layout - 30 MCQs x 1, four short answers x 5 and two 50-mark
case studies (answer one). Case I marks as printed (25 + 25). Case II was printed 20 + 20 + 10; its question 2 is a repeat
(below), so the two remaining questions are re-marked to keep the case at 50: question 1 (silvicultural system and why it
must suit the forest type) 20 -> 30, split (i) 10 + (ii) 20; question 3 (environmental benefits of cable cranes) 10 -> 20.
Short answers are single 5-mark questions as printed.
Repeats (already live for Forestry; recorded as 2010 appearances, NOT loaded and NOT padded): MCQ 10 (year of the first
forestry training school - the live 2012 MCQ 'In which of the following places was the first forestry school of Bhutan
established in 1971?' is about the same school and states the year asked here), MCQ 17 (silvicultural system for
commercial harvesting in conifer forests = live 2012 'The silvicultural system presently being applied in mixed conifer
forests in Bhutan is:'), MCQ 22 (conifer that sheds its leaves in winter = larch; live 2011 'The deciduous conifer of
Bhutan is:'), MCQ 25 (instrument to estimate tree height = live 2018 'The basic instrument used in measuring tree height
during the forest inventory is'), MCQ 26 (a hectare = 10,000 m2; live 2012 'The equivalent of 1 hectare is:'), short answer
1 (why thinning is necessary = live 2024 'What is forest thinning and why is it important in forest management?'), Case II
question 2 (silvicultural considerations for adopting group selection in mixed conifer = live 2012 short answer 'The
selection system was the old silvicultural system ... Justify the advantages of a group felling system over a selection
system from the point of view of the silvicultural requirements of conifer species ...'). So Part I has 25 MCQs (19 real
+ 6 new) and Part II three short answers.
Kept although similar: MCQ 21 (scientific name of the takin) - the only similar live item is a NEW question Claude wrote
(2012 N7), so the real RCSC item is kept; MCQ 14 (year RSPN was set up) - one live stem mentions 1987 in passing but asks
why RSPN protects the White-bellied Heron; MCQ 18 (year cordyceps collection was legalised - the live MCQ asks what
cordyceps is); MCQ 28 (definition of basal area - live items are basal-area calculations); short answer 3 (why keeping
forest cover is important - the live 2024 short answer asks whether the 60% mandate is feasible with development);
short answer 4 (are all forest fires bad - live items ask fire lines and fire-prone forest types); Case I question 2
(people-friendliness of conservation policy and human-wildlife conflict - live items ask strategies and electric fencing);
Case II question 3 (environmental benefits of cable cranes - the live short answer asks the silvicultural and
economic/ environmental advantages of group felling over selection; the 2010 question is about cable harvesting and
transport only).
Replaced by new MCQs of the same kind (marked new):
- 5 (rainforests are found only near the equator - True/ False: the builder needs four options) -> N1 (rainforests).
- 8 (number of community forests in the Prime Minister's 2010 annual report - the figure could not be confirmed on the
  web) -> N2 (community forestry).
- 9 (first Bhutanese Director of the Department of Forests - could not be confirmed on the web; the 2012 module replaced
  the same fact for the same reason) -> N3 (year the Department of Forests was set up, 1952 - Wikipedia, 'Department of
  Forests and Park Services of Bhutan', https://en.wikipedia.org/wiki/Department_of_Forests_and_Park_Services_of_Bhutan).
- 13 (year BTFEC was established - the Fund was set up in 1991 (not an option) and received its Royal Charter in 1996, so
  the intended key is unclear) -> N4 (how a conservation trust fund works).
- 20 (RNR RD Centre with the national forestry mandate - Yusipang was meant, but the RNR RD Centres have been renamed and
  reorganised since 2010, so the options are out of date) -> N5 (permanent sample plots).
- 24 (DBH is measured at ... m: the standard height, 1.3 m, is not among the options 1.0/ 1.2/ 1.5/ 1.7 m - no correct
  option) -> N6 (form factor).
Checked on the web (my own words): MCQ 7 - the 23rd session of the Asia-Pacific Forestry Commission was held in Thimphu,
Bhutan, 9-11 June 2010 (FAO, 'Report of the twenty-third session of the Asia-Pacific Forestry Commission',
https://openknowledge.fao.org/server/api/core/bitstreams/5e025693-a634-4b39-88b0-cc49e7098b8e/content/i1701e00.pdf); key c.
MCQ 15 - FDCL was restructured as NRDCL in November 2007 by executive order (DHI, 'NRDCL', https://dhi.bt/nrdcl); key c.
MCQ 10 (dropped) - Forestry School at Kalikhola 1971 (Wikipedia, 'Forestry in Bhutan',
https://en.wikipedia.org/wiki/Forestry_in_Bhutan).
Keyed from standard sources: MCQs 2-4 from FAO Global Forest Resources Assessment 2010 (31% of land area; net
deforestation about 13 million ha a year in 2000-2010, down from 16 million in the 1990s; 289 Gt of carbon in forest
biomass) - figures of that report, as the stems say; MCQ 11 (Flora of Bhutan Vol. 1 Part 1, Grierson and Long, 1983);
MCQ 12 (The Orchids of Bhutan, Pearce and Cribb, Vol. 3 Part 3, 2002); MCQ 18 (cordyceps collection legalised in 2004).
To check by a forester: MCQ 18 (2004), MCQ 29 (dendrometer keyed 'measure tree diameter'; some dendrometers also measure
height, and volume is calculated from such measurements), and the Case I and II model answers (opinion questions - the keys
give balanced points).
Small fixes: MCQ 21 'latin name for' -> 'Latin name of'; MCQ 30 'Disease inhabited' -> 'Disease-infested'; MCQ 15 'Forest Development' -> 'Forestry Development' (the company's name, DHI).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Forestry): BCSE 2010, batch 1"
GROUP_TAG = "forest2010"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "forestry"
ADDS_TO_PAPER = True  # 2024 is the latest Forestry paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2010 Main Examination, Technical Paper III, Forestry", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Forestry"

MCQ = r"""[
{"n": 1, "stem": "The UN General Assembly in 2006 declared which year as the International Year of Forests?", "opts": ["2010", "2011", "2012", "2013"]},
{"n": 2, "stem": "According to the FAO Global Forest Resources Assessment 2010 (FRA 2010), what percentage of the world's land area is under forest cover?", "opts": ["15%", "25%", "31%", "40%"]},
{"n": 3, "stem": "According to FAO FRA 2010, the average rate of global deforestation was 16 million hectares per year in the 1990s. The average rate of global deforestation in the 2000s was:", "opts": ["20 million ha per year", "25 million ha per year", "13 million ha per year", "10 million ha per year"]},
{"n": 4, "stem": "Forests store a vast amount of carbon. What, according to FAO FRA 2010, is the total carbon storage in the world's forests?", "opts": ["100 gigatonnes (Gt) of carbon", "150 gigatonnes (Gt) of carbon", "289 gigatonnes (Gt) of carbon", "500 gigatonnes (Gt) of carbon"]},
{"n": 6, "stem": "Rainforests play a significant role in maintaining which of the following?", "opts": ["Weather patterns", "The Earth's limited supply of drinking and fresh water", "More species of plants and animals than any other ecosystem on Earth", "All of the above"]},
{"n": 7, "stem": "Bhutan in 2010 hosted an important international forestry meeting. Which of the following was it?", "opts": ["Commonwealth Forestry Conference", "Third REDD Readiness Field Dialogue", "23rd Session of the Asia-Pacific Forestry Commission", "Expert Meeting on National Forest GHG Inventories - a stock taking"]},
{"n": 11, "stem": "In which year was the Flora of Bhutan Volume 1 Part 1 published?", "opts": ["1952", "1974", "1983", "1990"]},
{"n": 12, "stem": "In which year was the concluding part of the Flora of Bhutan, The Orchids of Bhutan (Vol. 3 Part 3), published?", "opts": ["1987", "1991", "1999", "2002"]},
{"n": 14, "stem": "In which year was the Royal Society for Protection of Nature (RSPN) established?", "opts": ["1987", "1990", "1995", "2000"]},
{"n": 15, "stem": "In which year was the Forestry Development Corporation Limited (FDCL) renamed as the Natural Resources Development Corporation Limited (NRDCL), with Druk Holding and Investments (DHI) taking over its ownership?", "opts": ["1984", "1996", "2007", "2008"]},
{"n": 16, "stem": "The Natural Resources Development Corporation Limited (NRDCL) carries out which of the following activities?", "opts": ["Harvesting and marketing of timber", "Extraction and marketing of sand", "Afforestation and reforestation", "All of the above"]},
{"n": 18, "stem": "In which year was the collection of Cordyceps sinensis legalised for the high-altitude communities in the north?", "opts": ["2000", "2001", "2002", "2004"]},
{"n": 19, "stem": "Matsutake is an important wild mushroom exported to Japan. What is its name in Dzongkha?", "opts": ["Goli shamu", "Jitchu Kangru shamu", "Dungshing shamu", "Sangay shamu"]},
{"n": 21, "stem": "The Latin name of the national animal, the takin, is", "opts": ["Moschus chrysogaster", "Budorcas taxicolor", "Neofelis nebulosa", "Capricornis sumatraensis"]},
{"n": 23, "stem": "Plants that have 'naked' seeds and do not protect their seeds inside fruits are called", "opts": ["Vascular plants", "Deciduous", "Angiosperms", "Gymnosperms"]},
{"n": 27, "stem": "Aspect is", "opts": ["The direction a slope faces", "The direction of the sun", "A tree's sun-facing position", "None of the above"]},
{"n": 28, "stem": "Basal area is", "opts": ["The cross-sectional area of a tree", "A patch of wild, herbaceous material", "The butt log portion of a tree", "None of the above"]},
{"n": 29, "stem": "A dendrometer is", "opts": ["An instrument used to measure tree volume", "An instrument used to measure tree diameter", "An instrument used to measure photosynthesis", "All of the above"]},
{"n": 30, "stem": "Epicormic branching is", "opts": ["Disease-infested branches", "Shoots growing rapidly from main stem buds", "Branching patterns formed by shade", "None of the above"]}
]"""

KEY = {
    1: ("b", "UN General Assembly resolution 61/193 (2006) declared 2011 the International Year of Forests."),
    2: ("c", "FRA 2010: forests covered just over 4 billion ha, 31% of the world's land area."),
    3: ("c", "FRA 2010: deforestation fell from about 16 million ha a year in the 1990s to about 13 million ha a year in 2000-2010."),
    4: ("c", "FRA 2010 estimated that the world's forests store 289 Gt of carbon in their biomass alone."),
    6: ("d", "Rainforests influence regional and global weather, regulate fresh-water supply and hold more species than any other land ecosystem."),
    7: ("c", "The 23rd session of the FAO Asia-Pacific Forestry Commission was held in Thimphu on 9-11 June 2010."),
    11: ("c", "Flora of Bhutan Vol. 1 Part 1 (Grierson and Long, Royal Botanic Garden Edinburgh) was published in 1983."),
    12: ("d", "The Orchids of Bhutan (Pearce and Cribb), Vol. 3 Part 3, the last part of the Flora of Bhutan, was published in 2002."),
    14: ("a", "RSPN, Bhutan's first environmental NGO, was established in 1987."),
    15: ("c", "In November 2007 FDCL was restructured as NRDCL by executive order and placed under DHI."),
    16: ("d", "NRDCL harvests and markets timber, extracts and sells sand and stone, and carries out plantation (afforestation/ reforestation) work."),
    18: ("d", "Collection of cordyceps by highland communities was legalised in 2004, under rules for collection and sale through auctions."),
    19: ("d", "Matsutake (Tricholoma matsutake) is called Sangay shamu in Dzongkha; it is collected mainly in Bumthang and Genekha and exported to Japan."),
    21: ("b", "The takin is Budorcas taxicolor; Moschus is musk deer, Neofelis clouded leopard and Capricornis serow."),
    23: ("d", "Gymnosperms (conifers, cycads, Ginkgo) carry naked seeds on cone scales; angiosperms enclose seeds in fruits."),
    27: ("a", "Aspect is the compass direction a slope faces (e.g. north-facing); it affects sunlight, moisture and vegetation."),
    28: ("a", "Basal area is the cross-sectional area of a tree stem at breast height (1.3 m), usually summed per hectare (m2/ha)."),
    29: ("b", "A dendrometer measures tree dimensions, chiefly stem diameter (and in some designs height); volume is calculated from these, and photosynthesis is not measured."),
    30: ("b", "Epicormic shoots grow from dormant buds under the bark of the main stem, often after sudden exposure to light, thinning or damage."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T)
Q += [
    new_mcq(1, T, "Which of the following statements about rainforests is correct?",
            ["Rainforests occur in temperate as well as tropical regions wherever rainfall is high throughout the year", "Rainforests are found only within 5 degrees of the equator", "Rainforests have low plant and animal diversity", "Rainforests usually have deep soils very rich in nutrients"], "a",
            "Besides tropical rainforests there are temperate rainforests (e.g. the Pacific north-west of North America, southern Chile, New Zealand); rainforests are very diverse but their soils are often poor, with nutrients held in the vegetation."),
    new_mcq(2, T, "In community forestry, the forest is managed mainly by",
            ["A local community group following an approved management plan", "A private logging company holding a long lease", "An international organisation on behalf of the government", "Individual households, each owning a share of the land"], "a",
            "Community forestry hands over the management of a defined area of government forest to a local community group, which uses and protects it under an approved management plan and by-laws."),
    new_mcq(3, T, "The Department of Forests of Bhutan (now the Department of Forests and Park Services) was first set up in",
            ["1952", "1961", "1969", "1974"], "a",
            "The Department of Forests was established in 1952; the first Forest Act followed in 1969."),
    new_mcq(4, T, "A conservation trust fund such as the Bhutan Trust Fund for Environmental Conservation mainly",
            ["Invests an endowment and uses the income to pay for conservation work over the long term", "Sells timber from protected areas to raise money", "Lends money to industries at low interest", "Collects fines from people who break forest rules"], "a",
            "A conservation trust fund keeps its capital invested and spends the returns on long-term conservation (protected areas, training, research), giving steady funding that does not depend on yearly budgets."),
    new_mcq(5, T, "In forest research, permanent sample plots are mainly used to",
            ["Remeasure the same trees over many years to study growth, mortality and regeneration", "Mark the boundary of a forest management unit", "Store seeds of rare tree species", "Grow seedlings for planting"], "a",
            "Permanent sample plots are marked and remeasured at intervals, giving data on increment, yield, mortality and regeneration for growth models and management plans."),
    new_mcq(6, T, "The form factor of a tree is the ratio of",
            ["Tree volume to the volume of a cylinder with the same basal area and height", "Tree height to stem diameter", "Crown width to tree height", "Bark thickness to stem diameter"], "a",
            "Form factor = stem volume / (basal area x height); multiplying basal area, height and form factor gives the tree's volume."),
]

SA = [
    ("What is the greenhouse effect, and why does an increased greenhouse effect lead to climate change?",
     [("Greenhouse effect: short-wave solar radiation passes through the atmosphere and warms the Earth; the Earth gives off long-wave (infrared) radiation, part of which is absorbed and re-emitted back by greenhouse gases (CO2, CH4, N2O, water vapour, CFCs), keeping the Earth about 33 C warmer (about 15 C instead of -18 C)", 2),
      ("Increased (enhanced) greenhouse effect: human activities (burning fossil fuels, deforestation, agriculture, industry) raise greenhouse gas concentrations; more heat is trapped -> global warming", 1.5),
      ("Leads to climate change: rise in temperature changes rainfall patterns, more extreme events (floods, droughts, storms), melting glaciers (GLOFs in Bhutan), sea-level rise, shifts of species and forest zones, pests and fires", 1.5)],
     """The greenhouse effect is a natural process that keeps the Earth warm. Short-wave radiation from the sun passes through the atmosphere and heats the Earth's surface. The warm surface gives off long-wave (infrared) radiation. Greenhouse gases in the atmosphere - water vapour, carbon dioxide (CO2), methane (CH4), nitrous oxide (N2O) and CFCs - absorb much of this infrared radiation and send part of it back to the surface, like the glass of a greenhouse. Without it the average surface temperature would be about -18 C instead of about +15 C.
The increased (enhanced) greenhouse effect: since the industrial revolution, burning of coal, oil and gas, deforestation and forest degradation, cement making, rice paddies, livestock and fertilisers have raised the concentrations of CO2 (from about 280 to over 400 ppm), methane and nitrous oxide. More infrared radiation is trapped, so the lower atmosphere and the oceans warm (global warming).
Why this leads to climate change: the extra heat changes the whole climate system - average temperatures rise; rainfall patterns and monsoons shift; droughts, heavy rain, floods and storms become more frequent and intense; glaciers and snow melt (in Bhutan, glacial lakes grow and the risk of glacial lake outburst floods rises); sea level rises; and species and forest types move upward, with more pests, diseases and forest fires. Forests matter in both directions: deforestation adds CO2, while growing forests store carbon and help reduce the effect."""),
    ("The Constitution requires the Royal Government to maintain a minimum of sixty percent of the country's total land under forest cover for all time. Why is maintaining forest cover important?",
     [("Environmental services: protect watersheds and regulate water flow (springs, rivers for drinking water, irrigation and hydropower), prevent soil erosion, landslides and floods on steep slopes", 1.5),
      ("Biodiversity: habitat for plants and wildlife; Bhutan is in the Eastern Himalaya biodiversity hotspot; protected areas and corridors", 1),
      ("Climate: carbon sink - Bhutan's carbon-neutral/ negative commitment; regulate local climate", 1),
      ("Livelihoods and economy: timber, firewood, fodder, leaf litter, NWFPs (cordyceps, mushrooms, medicinal plants), ecotourism; cultural and spiritual values (GNH, environmental conservation pillar); future generations", 1.5)],
     """Maintaining forest cover is important for Bhutan because:
1. Water and hydropower: forests in the catchments regulate the flow of water, keep springs and streams flowing in the dry season and reduce peak floods. Clean, steady water is needed for drinking, irrigation and especially for hydropower, the country's largest source of revenue.
2. Soil and slope protection: Bhutan is steep and young geologically; tree roots and forest cover reduce soil erosion, landslides and sedimentation of rivers and reservoirs.
3. Biodiversity: Bhutan lies in the Eastern Himalaya biodiversity hotspot; forests are the habitat of species such as the tiger, takin, red panda and White-bellied Heron and of thousands of plants, protected through the network of protected areas and biological corridors.
4. Climate: forests store and absorb carbon, allowing Bhutan to remain carbon negative and to meet its commitment to stay carbon neutral; they also moderate the local climate.
5. Livelihoods and economy: rural people depend on forests for timber, firewood, fodder, leaf litter for manure and non-wood forest products (cordyceps, mushrooms, medicinal plants, bamboo, cane); forests also support ecotourism.
6. Culture and GNH: forests have spiritual and cultural value (sacred groves, abodes of local deities), and environmental conservation is one of the four pillars of Gross National Happiness. The 60% minimum protects these benefits for future generations as development (roads, hydropower, urban areas) increases."""),
    ("A forest fire is seen as a disaster to be prevented. Are all forest fires bad? Please discuss.",
     [("Not all fires are bad: fire is a natural ecological process in some forests (e.g. chir pine, grasslands); fire-adapted species (thick bark, serotinous cones, sprouting), fire helps regeneration (bare mineral soil, seed release), recycles nutrients, reduces fuel load and so prevents bigger fires, controls pests/ diseases, maintains habitats (grasslands for wildlife)", 2),
      ("Controlled/ prescribed burning: planned, low-intensity fire under set conditions used as a management tool (fuel reduction, site preparation, pasture, fire lines)", 1),
      ("Harmful fires: uncontrolled, frequent or intense wildfires (most in Bhutan are human-caused) kill seedlings and trees, destroy regeneration and habitats, cause erosion, landslides and loss of water, release CO2 and smoke, damage property/ lives, especially in broadleaf and fir forests not adapted to fire", 1.5),
      ("Balanced conclusion: depends on forest type, frequency, intensity and season; prevent uncontrolled fires and manage fire where it is ecologically useful", 0.5)],
     """Not all forest fires are bad; whether a fire harms or helps depends on the forest type and on the frequency, intensity and season of burning.
Fires that can be useful:
- In some ecosystems fire is a natural process. Chir pine (Pinus roxburghii) forests and many grasslands are fire-adapted: the trees have thick bark, and low ground fires remove grass and litter, expose mineral soil for seed germination and favour pine regeneration over competing species.
- Low-intensity fires recycle nutrients locked in litter, reduce the build-up of fuel and so prevent later, much more destructive crown fires, and can control some pests and diseases.
- Controlled (prescribed) burning - planned, low-intensity fire under chosen weather conditions - is used as a management tool for fuel reduction, fire lines, site preparation and maintaining grazing land and wildlife habitats such as grasslands.
Fires that are harmful:
- Most forest fires in Bhutan are caused by people (escaped agricultural burning, carelessness, cigarettes, burning for fresh grass) and occur in the dry winter and spring. Frequent or intense uncontrolled fires kill seedlings and young trees, destroy regeneration, wildlife and habitats, and change forests into degraded scrub or grassland.
- They leave soils bare, leading to erosion, landslides and reduced water from springs; they release carbon dioxide and smoke; and they threaten villages, dzongs and lives. Broadleaf, mixed conifer and fir forests are not adapted to fire and recover slowly.
Conclusion: fire should not be seen only as a disaster. Uncontrolled wildfires must be prevented through awareness, fire lines, early detection and quick response, while in fire-adapted ecosystems fire can be managed carefully as a natural and useful tool."""),
]
for i, (s, kp, m) in enumerate(SA):
    Q.append(saq(i + 1, T, s, kp, m))

C1 = """CASE STUDY I: Changing Perceptions and Attitudes to Conservation
"Our approach to the environment has traditionally been anchored in our Buddhist beliefs and values. We not only respect nature, we also confer upon it a living mysticism. Places are identified with deities, divinities and spirits, and a large part of the landscape is mapped in such terms in our minds.
We must recognize that some of the measures that we have taken to protect and preserve the environment and biodiversity may also have contributed to its erosion. The establishment of nature reserves and protected areas has introduced lines of demarcation between humans and nature that formerly never existed. The introduction of rules and regulations that must be respected have stripped some locations of their mysticism and prevented the communion with nature that was once common. Our belief that we should manage our biodiversity and environment in accordance with international standards may have unwittingly contributed to a hardening of traditional attitudes, perceptions and values."
(An extract from Bhutan 2020: A Vision for Peace, Prosperity and Happiness. Royal Government of Bhutan, Thimphu.)"""
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("1. What do you understand by the above extract? Please discuss.", 25,
     [("Meaning of the extract: traditional conservation in Bhutan rests on Buddhist values and beliefs - respect for all life, nature as sacred (deities, spirits, sacred lakes, mountains, groves, ri-gya/ la-dam); people lived with nature, not apart from it", 6),
      ("Paradox: modern, formal conservation (protected areas, boundaries, permits, rules, international standards) separated people from nature, turned a sacred relationship into a legal one; people may now see conservation as the government's job and the rules as restrictions -> weakening of traditional values and sense of ownership", 7),
      ("Discussion with examples: protected areas (over half of the country with corridors), restrictions on grazing, collection, hunting; benefits of formal conservation (biodiversity protected, forest cover kept) vs costs to communities; loss of local institutions", 6),
      ("Way forward: combine traditional beliefs and community stewardship with scientific management - community forestry, ICDPs, participatory management, benefit sharing, awareness, respect for sacred sites; Bhutan's conservation success depends on people's values", 6)],
     """The extract, from Bhutan 2020, reflects on how Bhutan's approach to conservation has changed and warns of an unintended effect of modern conservation measures.
1. Traditional basis of conservation: for centuries the Bhutanese protected nature because of Buddhist values - respect for all sentient beings, non-violence, interdependence - and because the landscape was seen as alive and sacred. Mountains, lakes, rocks, forests and springs are the abodes of deities (such as nyes and tsen) and spirits; disturbing them was believed to bring misfortune. Seasonal bans on entering sacred areas (ri-gya, la-dam), the sacredness of some peaks and lakes and protected groves around temples and villages conserved nature without any law. People lived within nature and felt responsible for it.
2. The paradox: as Bhutan adopted modern conservation - the Forest Act of 1969, the nationalisation of forests, protected areas and biological corridors covering about half of the country, permits, fines and management according to international standards - lines were drawn between people and nature. Areas that were once sacred commons became government property under rules. The relationship of reverence was replaced by a relationship of regulation. People may feel that conservation is the government's job, see rules as restrictions on their livelihoods, and lose the sense of ownership and the mystical respect that once protected these places. The extract says this may have 'hardened' traditional attitudes - the very values that made Bhutan's conservation succeed could be weakened.
3. Discussion: formal conservation has clear benefits - Bhutan has kept over 70% forest cover, a constitutional 60% minimum and rich biodiversity. But it has costs for local people: restrictions on grazing, collection of forest products, shifting cultivation and hunting, crop loss to protected wildlife, and little say in management. If people see no benefit and no ownership, compliance depends only on enforcement, which is costly and weak in remote areas.
4. Way forward: the lesson is to combine the two approaches. Scientific management and laws are needed, but they should build on traditional values and local institutions: community forestry and community-based NWFP management; integrated conservation and development programmes in and around protected areas with benefit sharing (ecotourism, PES); participation of communities in planning and zoning; respect and protection for sacred sites; and awareness that links conservation to Buddhist values and Gross National Happiness. Conservation then remains a shared, living value and not only a set of rules."""),
    ("2. Wildlife-people conflict is a serious policy and social issue in the country. Farmers perceive that forest conservation policies are not people-friendly. Do you agree? Please discuss.", 25,
     [("Position stated and justified (agree, disagree or partly agree) with a balanced discussion", 3),
      ("Why farmers feel this: crop damage by wild pigs, deer, monkeys, porcupines, elephants; livestock killed by tigers, leopards, wild dogs, bears; fields left fallow, night guarding, rural-urban migration; strict rules - killing wildlife illegal, permits for timber and other products, limits on grazing/ collection/ land use; slow or small compensation", 8),
      ("People-friendly elements of policy: rural timber at subsidised rates, community forests and NWFP groups, rights to firewood/ leaf litter, ICDPs, compensation/ insurance schemes (e.g. livestock endowment funds), electric fencing support, benefit-sharing, PES, ecotourism; conservation protects water, soil and long-term livelihoods", 8),
      ("Suggestions: better compensation and insurance, community-managed electric/ solar fencing, crop guarding and changing crops, land-use planning and habitat management, participatory management, quicker permits, more benefits to local people, research and awareness", 6)],
     """I partly agree. Bhutan's conservation policies have many people-friendly features, but for farmers living next to forests and protected areas the costs of wildlife are real and the policies are often felt to favour animals over people.
Why farmers feel the policies are not people-friendly:
- Crop damage: wild pigs, sambar and barking deer, monkeys, porcupines, bears and, in the south, elephants destroy maize, rice, potatoes and fruit. Farmers spend nights guarding fields; many fields are left fallow (gungtong households and rural-urban migration are partly linked to this).
- Livestock losses: tigers, leopards, wild dogs, Himalayan black bears and snow leopards kill cattle, yaks and horses.
- Restrictions: killing wildlife, even pests, is illegal under the Forest and Nature Conservation Act; timber, firewood, stones and other products need permits; grazing, collection and land use are restricted in protected areas; tseri (shifting cultivation) was phased out.
- Compensation is limited, slow, or not available for crops, and paperwork is difficult.
- Growing forest cover and successful protection mean wildlife numbers near villages have increased.
Why policies are also people-friendly:
- Rural households receive timber at concessional rates for houses, and rights to firewood, leaf litter, fodder and some NWFPs.
- Community forestry and community NWFP groups give legal ownership and income to communities.
- Integrated conservation and development programmes, benefit-sharing from protected areas, ecotourism and payment for environmental services support local livelihoods.
- The government supports electric fencing (with good results in many places), crop and livestock insurance and compensation schemes (e.g. community livestock endowment funds), and rehabilitation of fallow land.
- Conservation of forests protects water, soil, climate and hydropower, on which farmers also depend.
Suggestions to make policy more people-friendly: fair and timely compensation or insurance for crop and livestock losses; support for community-managed electric and solar fencing and its maintenance; land-use planning that keeps farms and wildlife corridors apart; habitat improvement inside forests; changing to less vulnerable crops; allowing controlled removal of problem animals under clear rules; faster permits; involving communities in protected-area management and sharing more benefits with them; and research and awareness. With these, conservation will be seen as a partnership rather than a burden."""),
])

C2 = """CASE STUDY II: Silvicultural System in Mixed Conifer Forests in Bhutan
"The silvicultural system practised in the mixed conifer forests is the group selection system. The harvesting is done with fixed skyline and gravity line systems. With the use of this system, the impact from road construction is minimised. Cable harvesting also causes far less damage to soils than other harvesting systems. Cable lines can reach up to 1000 m maximum. The minimum inter-spacing of cable lines is 60 m. This system has been introduced in preference to a single tree selection system as an effective way of regenerating the mixed conifer forest type in Bhutan. Small groups are created in the stand, allowing light to reach the forest floor and creating conducive microclimate conditions for seed germination and establishment of seedlings. These small group openings mimic the natural disturbances in the forest ecosystem for the regeneration of shade-tolerant species. The forest managers consider this system appropriate for encouraging natural regeneration.
The group openings alternate on either side of the cable lines. The distance between the groups along the extraction lines is approximately 50 m. The shape and size of the groups can vary, mostly irregular, depending on the site and terrain conditions. The extraction corridors must be as narrow as possible and must not be wider than 4 m, and the maximum size of an opening must be less than 0.2 ha (i.e. one and a half tree lengths in diameter).
The silvicultural system which encourages natural regeneration is considered the most suitable method for sustainable forest management. The size of the group opening was found to exert a marked influence on natural regeneration survival and establishment. In order to meet new silvicultural, ecological and social management objectives, silvicultural systems have evolved beyond their traditional emphasis on timber production to include the broader objectives of protecting sensitive species and sustaining ecosystem functions. Similarly, the goal of a forest management unit has evolved to manage forests on a multiple-use and sustained-yield basis while maintaining the diversity of tree species."
(An extract from 'Natural regeneration at cable crane logged sites in the mixed conifer belt of Gidakom Forest Management Unit, Thimphu, Bhutan', Shacha Dorji, MSc Thesis 2004, BOKU, Vienna.)"""
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("1. (i) What is a silvicultural system? (10 marks) (ii) Why must we determine an appropriate silvicultural system for a particular forest type? (20 marks)", 30,
     [("(i) Definition: the planned process (programme) by which a forest crop is tended, harvested (removed) and replaced by a new crop, giving a forest of distinctive form; covers regeneration method, tending and harvesting pattern (clear felling, shelterwood, selection, group selection, coppice)", 10),
      ("(ii) Because forest types differ in: species' light requirements/ shade tolerance and regeneration ecology (seed, sprouting), site and terrain (slope, soil, erosion risk), stand structure (even/ uneven-aged); the system must secure regeneration and sustained yield", 8),
      ("(ii) Management objectives and constraints: timber and NWFP production, watershed and soil protection, biodiversity and wildlife habitat, scenic/ cultural values, local needs; harvesting technology and costs (cable cranes, roads); legal/ policy rules (e.g. FMU plans)", 7),
      ("(ii) Consequences of a wrong system: regeneration failure, species shift, erosion and landslides, pest/ disease or fire problems, degradation - so the system is chosen per forest type (e.g. group selection in mixed conifer, shelterwood/ clear-strip in blue pine, selection in broadleaf, coppice for firewood)", 5)],
     """(i) A silvicultural system is the planned process by which a forest stand is tended, harvested and replaced by a new crop, resulting in a forest of a distinctive form. It covers the whole cycle: the method of regeneration (natural from seed or sprouts, or artificial planting), the pattern and timing of fellings, and the tending operations (weeding, cleaning, thinning). Examples are clear felling, shelterwood (uniform, group or strip), selection (single-tree or group selection) and coppice systems.
(ii) An appropriate system must be chosen for each forest type because:
1. Ecology of the species: species differ in light needs and shade tolerance, seed production and dispersal, and ability to sprout. Light-demanding species (e.g. blue pine, chir pine) need large openings; shade-tolerant species (fir, hemlock, many broadleaves) regenerate under cover or in small gaps. A system that does not match the species' regeneration ecology causes regeneration failure or a change of species.
2. Site and terrain: on steep slopes, shallow soils and high rainfall areas, large clear fellings cause erosion, landslides and loss of water quality, so small openings or selection fellings are safer; gentle, stable sites allow larger openings.
3. Stand structure: even-aged stands suit clear felling or shelterwood; uneven-aged, mixed stands suit selection or group selection.
4. Management objectives: today forests are managed for multiple uses - timber, firewood, NWFPs, watershed protection, biodiversity, wildlife habitat, carbon, scenery and cultural sites - and for sustained yield. The system must meet these objectives, not only timber production.
5. Economic and technical factors: harvesting technology (cable cranes, roads), costs, markets and the needs of local people (rural timber, firewood) influence which system is practical.
6. Policy and law: Bhutan's forest policy and FMU management plans require sustainable management and the maintenance of forest cover.
A wrong system leads to poor or no regeneration, species shifts, soil erosion, pest and fire problems and degraded forests. That is why Bhutan applies, for example, group selection with cable logging in mixed conifer forests, shelterwood or strip systems in blue pine, and selection fellings in broadleaf forests."""),
    ("2. Please discuss the environmental benefits of timber harvesting and transport by cable cranes.", 20,
     [("Fewer and shorter roads: logs carried along skylines to roadside landings, so fewer forest roads and skid trails are built - less cutting into steep slopes, less erosion, landslides and sediment in streams", 6),
      ("Less soil damage: logs lifted/ partly suspended, no tractors or dragging on the slope - little soil compaction, rutting, disturbance; keeps soil structure, litter and seedbed", 5),
      ("Less damage to the remaining stand and regeneration: narrow corridors (max 4 m), small group openings (<0.2 ha), less injury to residual trees and seedlings; supports natural regeneration and the group selection system", 5),
      ("Other: protects water quality and watersheds, wildlife habitat and biodiversity (forest cover kept), works on steep terrain where other methods would be destructive, lower fuel use than long road networks; limitation - needs skilled crews and planning (credit for balanced points)", 4)],
     """Cable crane (skyline and gravity line) systems carry logs through the air or partly suspended along a cable from the felling site to a landing on a road. Their environmental benefits are:
1. Fewer forest roads: because a cable line can reach up to about 1000 m, a large area can be logged from one road, so far fewer roads and skid trails are needed. Road construction on steep Himalayan slopes is the main cause of erosion, landslides, sedimentation of streams and loss of forest cover in logging; reducing it is the biggest benefit.
2. Less soil damage: logs are lifted and do not need to be dragged by tractors or animals across the slope. Soil compaction, rutting, gullying and disturbance of the litter layer are much reduced, so the soil keeps its structure, water infiltration and fertility, and the seedbed for natural regeneration is protected.
3. Less damage to the remaining stand: narrow extraction corridors (not wider than 4 m) and small group openings (less than 0.2 ha) mean that residual trees, advance regeneration and seedlings are less injured, which helps the group selection system and natural regeneration succeed.
4. Watershed and water protection: with less erosion and fewer roads, streams stay clearer and the water regulating function of the forest is kept - important for drinking water, irrigation and hydropower downstream.
5. Biodiversity and landscape: the forest remains a continuous cover with small, scattered openings that imitate natural gaps, so wildlife habitats, sensitive species and the landscape are maintained.
6. Access to steep terrain with low impact: cable systems allow sustainable harvesting on slopes where ground-based methods would be very destructive.
(Limitations: high equipment cost and the need for skilled crews and careful planning of lines; these are economic rather than environmental drawbacks.)"""),
])

PATTERN = STANDARD
