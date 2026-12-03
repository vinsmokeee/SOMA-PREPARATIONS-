"""ME Technical Paper III (Subject Specialisation Paper), Forestry, BCSE 2015 - real paper (PDF sent by the founder; exam date 11 October 2015).
Standard pattern, the same as the latest Forestry paper (2024), so it is ADDED to the pattern: 30 MCQs x 1, four short
answers x 5, two case options x 50 (answer one). Case I is laid out as printed (10/10/10/15/5 = 50).
Repeats (already live; recorded as 2015 appearances, NOT loaded and NOT padded, so this paper loads 25 MCQs):
  MCQ 1 (highest primary productivity = 2022 MCQ 26), MCQ 5 (exotic timber species, teak = 2018 MCQ 25), MCQ 8 (why
  fragmented forests decline in quality = 2022 MCQ), MCQ 11 (the three Ramsar sites = 2024 MCQ), MCQ 30 (evolutionary
  mechanism that leads to adaptation = 2024 MCQ 9) and Case II Q3 ("more trees use more water - take out the timber to
  get more water? justify" = 2018 short answer 1 "more trees mean less water ... should we cut down trees" and 2024
  Case II Q2).
Re-layout: Case II printed 10/15/10/15 = 50; with Q3 dropped as a repeat the remaining questions are re-marked
  15/20/15 = 50 (Q1 10 -> 15, Q2 15 -> 20, Q4 15).
Kept although similar to live items (different question): MCQ 6 (common name of Arceuthobium; the live one asks its
  host), MCQ 21 (family of Daphne bholua; the live one asks which two Thymelaeaceae species make paper), short answer 3
  (define wetland, why protect wetlands, name the Ramsar sites; the live 2018 short answer asks why the sites were
  declared), Case I Q4 (importance of the southern altitudinal forests; the live 2019 case asks importance plus
  long-term measures for a different text).
Replaced by new MCQs (marked new): 7 (why shifting cultivation stopped: it was mainly ended by government policy, none
  of the options is clearly right), 12 (Alnus on road cuts and landslides: primary and secondary succession are both
  defensible), 14 (catchment/ watershed: options a and c are both right), 15 (which zone to protect for monsoon
  water: options overlap), 16 (reasons for integrated watershed management: option c is unclear, so "all of the
  above" is unsafe), 20 (bamboo flowering interval: it differs by species, from about 30 to over 100 years), 25
  (definition of "Forest Officer" in the Forest and Nature Conservation Act: the 1995 Act was repealed by the 2023 Act
  and the current wording could not be confirmed) and 26 (three parks of the "Northern Forest Complex": the term could
  not be confirmed in any official source).
Small fixes: MCQ 3 "reserach", MCQ 4 "lamelosa", MCQ 21 "Myrsinasease" and wording, MCQ 28 "Ceder deodar" -> Cedrus deodara.
Keys flagged for a forester: 3 (applied vs adaptive research), 9 (600th community forest), 24 (leeward basins).
Web checks (founder rule, 1 Dec 2026):
  Phibsoo Reserved Forest 1974, wildlife sanctuary 1993, about 269 km2 - DoFPS "Introduction - Phibsoo Wildlife
  Sanctuary" (https://www.dofps.gov.bt/introduction-phibsoo-wildlife-sanctuary/) and Wikipedia "Phibsoo Wildlife
  Sanctuary" (https://en.wikipedia.org/wiki/Phibsoo_Wildlife_Sanctuary);
  600th community forest = Goenkha, Phangyul Gewog, Wangdue Phodrang, 24 June 2015 - The Bhutanese "Community
  Forests increasingly benefit rural communities" (https://thebhutanese.bt/?p=9414);
  Ramsar sites Bumdeling and Khotokha (2012), Gangtey-Phobji (2014) - Ramsar Sites Information Service
  (https://rsis.ramsar.org/ris/2264) and RSPN (https://rspnbhutan.org/?p=18145);
  1995 Act definition of Forest Officer and its repeal by the 2023 Act - ADB copy of the 1995 Act
  (https://lpr.adb.org/resource/forest-and-nature-conservation-act-bhutan-1995) and UNEP LEAP
  (https://leap.unep.org/en/countries/bt/national-legislation/forest-and-nature-conservation-act-bhutan-2023);
  Wangchuck Centennial National Park the largest protected area (about 4,914 km2) - Wikipedia "Protected areas of
  Bhutan" (https://en.wikipedia.org/wiki/Protected_areas_of_Bhutan).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Forestry): BCSE 2015, batch 1"
GROUP_TAG = "forest2015"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "forestry"
ADDS_TO_PAPER = True  # 2024 is the latest Forestry paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2015 Main Examination, Technical Paper III, Forestry", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Forestry"

MCQ = r"""[
 {
  "n": 1,
  "stem": "The ecosystem with the highest primary productivity belongs to:",
  "opts": [
   "Sub-tropical forest",
   "Tropical wet forest",
   "Boreal forest",
   "Temperate forest"
  ]
 },
 {
  "n": 2,
  "stem": "Phibsoo Wildlife Sanctuary is the smallest protected area in the country and was declared as Phibsoo Reserved Forest in the year:",
  "opts": [
   "1975",
   "1977",
   "1993",
   "1974"
  ]
 },
 {
  "n": 3,
  "stem": "A type of research which is designed to solve practical problems under the researchers’ environment is:",
  "opts": [
   "Basic research",
   "Adaptive research",
   "Applied research",
   "Strategic research"
  ]
 },
 {
  "n": 4,
  "stem": "Some of the main tree species of sub-tropical broad-leaved forest of the Bhutan Himalayas are:",
  "opts": [
   "Shorea robusta, Schima wallichii, Bombax ceiba, Polyalthia simiarum",
   "Dillenia indica, Shorea robusta, Quercus griffithii, Polyalthia simiarum",
   "Shorea robusta, Duabanga grandiflora, Quercus lanata, Symplocos lucida",
   "Shorea robusta, Quercus lamellosa, Talauma hodgsonii, Larix griffithii"
  ]
 },
 {
  "n": 5,
  "stem": "One of the following tree species is an exotic and introduced in Bhutan mainly for its wood quality:",
  "opts": [
   "Quercus oxyodon",
   "Tectona grandis",
   "Pinus excelsa",
   "Picea spicata"
  ]
 },
 {
  "n": 6,
  "stem": "Arceuthobium minutissimum causes a common plant disease of blue pine. It is commonly called:",
  "opts": [
   "Bark beetle",
   "Die-back",
   "Mistletoe",
   "Pine lopper"
  ]
 },
 {
  "n": 7,
  "stem": "Shifting cultivation is an aged old farming practice in the Bhutan Himalaya. However, this practice did not continue mainly because of:",
  "opts": [
   "Limited forest land for shifting cultivation practice",
   "Limited labor force",
   "Human-wildlife conflict",
   "None of the above"
  ]
 },
 {
  "n": 8,
  "stem": "The forest fragmentation as a result of human intervention always resulted in the decline of their quality because of:",
  "opts": [
   "Trees on the edge of the fragments are frequently blown down.",
   "Weedy species from the deforested areas invade the edge.",
   "The edges of the forest are exposed to more sunlight, which increases temperature and decreases humidity",
   "All of the above"
  ]
 },
 {
  "n": 9,
  "stem": "The 600th Community Forest (CF) in Bhutan was handed over to the Community Forest Management Group (CFMG) by His Excellency Lyonpo Yeshey Dorji, Minister for MoAF, on the 24th of June 2015: The name of the community forest is:",
  "opts": [
   "Goenkha Community Forest, Wangdiphodrang Dzongkhag",
   "Kyentshen Community Forest, Haa Dzongkhag",
   "Gayzore Community Forest, Pemagatshel Dzongkhag",
   "Geneykha Community Forest, Thimphu Dzongkhag"
  ]
 },
 {
  "n": 10,
  "stem": "Why does population growth decline as population size approaches carrying capacity?",
  "opts": [
   "Less rainfall and high temperature",
   "Natural calamity like fire, flood",
   "Limited available resources",
   "None of the above"
  ]
 },
 {
  "n": 11,
  "stem": "Bhutan is a member to the convention of wetland and declared three RAMSAR sites in the country. The three sites are:",
  "opts": [
   "Gangtey-Phobji, Bumdeling, Khotokha",
   "Peling-tso, Bumdeling, Khotokha",
   "Gangtey-Phobji, Khotokha, Gyetsa",
   "Gangtey-Phobji, Bumdleling, Nobtsonapata"
  ]
 },
 {
  "n": 12,
  "stem": "Alnus nepalnensis is a pioneer species and colonizes the disturbed sites along the roads and slides. This process of colonization pattern is called;",
  "opts": [
   "Primary succession",
   "Regeneration succession",
   "Secondary succession",
   "Inhibition"
  ]
 },
 {
  "n": 13,
  "stem": "The comparison between the dry and the wet bulb temperatures enables the:",
  "opts": [
   "Calculation of maximum temperature",
   "Calculation of average temperature",
   "Calculation of minimum temperature",
   "None of the above"
  ]
 },
 {
  "n": 14,
  "stem": "The area of land that drains to a common body of water, whether a stream, river, or lake:",
  "opts": [
   "Catchment or watershed",
   "Sub-catchment",
   "Watershed",
   "All of the above"
  ]
 },
 {
  "n": 15,
  "stem": "Significant amount of water originates from the watersheds within the river basins mainly fed by rain during the monsoon. Therefore, the focus of management should be given to protection of the following areas:",
  "opts": [
   "Glaciers in the northern High Himalaya",
   "Alpine and Conifer forest",
   "Cool and warm temperate broad-leaved forests",
   "All of the above"
  ]
 },
 {
  "n": 16,
  "stem": "It is important to consider integrated watershed management (IWM) approach for sustainable management of the water resources because of mainly:",
  "opts": [
   "Interdependence of issues",
   "Avoidance of duplications",
   "Community dependence on external inputs",
   "All of the above"
  ]
 },
 {
  "n": 17,
  "stem": "A land unit comprised of numerous sub watersheds and tributaries draining the entire basin past a single point;",
  "opts": [
   "Watershed",
   "Catchment",
   "River basin",
   "All of the above"
  ]
 },
 {
  "n": 18,
  "stem": "Rainwater that is stored in the soil and that is available for uptake by plants and is the largest fresh water resource on Earth:",
  "opts": [
   "Green water",
   "Blue water",
   "Atmospheric water",
   "None of the above"
  ]
 },
 {
  "n": 19,
  "stem": "A situation in which a species or other taxonomic group is restricted to a particular geographic region, owing to factors such as isolation or in response to soil or climatic conditions:",
  "opts": [
   "Relict species",
   "Primitive species",
   "Endemism",
   "None of the above"
  ]
 },
 {
  "n": 20,
  "stem": "A few years back, several incidences of bamboo flowerings were observed from east to west in the Bhutan Himalayas. Such phenomena occur once in every:",
  "opts": [
   "Decade",
   "50 years",
   "100 years",
   "None of the above"
  ]
 },
 {
  "n": 21,
  "stem": "Deysho, a traditional paper, was produced from the shrub species Daphne bholua. To which family does Daphne bholua belong?",
  "opts": [
   "Myrsinaceae",
   "Thymelaeaceae",
   "Araliaceae",
   "Daphniphyllaceae"
  ]
 },
 {
  "n": 22,
  "stem": "When is a behavioral trait adaptive?",
  "opts": [
   "When it is favored by natural selection.",
   "When it makes individuals more likely to survive, relative to individuals without the trait.",
   "When it helps individuals produce more offspring than individuals without trait",
   "All of the above"
  ]
 },
 {
  "n": 23,
  "stem": "Temperate forests are found in which of the following climate types?",
  "opts": [
   "Wet tropical",
   "Mid-latitude cold and humid",
   "Subtropical dry",
   "Mid-latitude steppe"
  ]
 },
 {
  "n": 24,
  "stem": "The Intra-montane basin of the Bhutan Himalaya lies in the lee ward side resulting in:",
  "opts": [
   "High temperature",
   "Low humidity",
   "Less rainfall",
   "All of the above"
  ]
 },
 {
  "n": 25,
  "stem": "Any person appointed by the Royal Government of Bhutan to carry out any of the provisions of Forest and Nature Conservation Act of Bhutan:",
  "opts": [
   "Chief Forestry Officer",
   "Forest Range Officer",
   "Forest Officer",
   "Forest Beat Officer"
  ]
 },
 {
  "n": 26,
  "stem": "Northern Forest Complex (NFC) of the Bhutan Himalaya mainly consists of three national parks:",
  "opts": [
   "Jigme Dorji National Park, Jigme Singye Wangchuck National Park, Wangchuck Centennial Park",
   "Jigme Dorji National Park, Bumdeling Wildlife Sanctuary, Wangchuck Centennial Park",
   "Wangchuck Centennial Park, Jigme Dorji National Park, Jigme Khesar Strict Nature Reserve",
   "Jigme Khesar Strict Nature Reserve, Bumdeling Wildlife Sanctuary, Wangchuck Centennial Park"
  ]
 },
 {
  "n": 27,
  "stem": "The major feature of this design is its capacity to simultaneously handle two known sources of variation among experimental units:",
  "opts": [
   "Completely Randomized Design (CRD)",
   "Randomized Complete Block Design (RCB)",
   "Latin Square Design (LS)",
   "None of the above"
  ]
 },
 {
  "n": 28,
  "stem": "There are seventeen (17) species of conifer of which five (5) are introduced. Which one of the following species is exotic:",
  "opts": [
   "Abies densa",
   "Juniperus recurva",
   "Cupressus corneyana",
   "Cedrus deodara (deodar)"
  ]
 },
 {
  "n": 29,
  "stem": "What is an adaptation?",
  "opts": [
   "A trait that improves the fitness of its bearer, compared to individuals without the trait.",
   "A trait that changes in response to environmental influence.",
   "A trait that existed a long time in the past.",
   "A trait that is rudimentary, and no longer functions."
  ]
 },
 {
  "n": 30,
  "stem": "What is the only evolutionary mechanism that leads to adaptation?",
  "opts": [
   "Mutation",
   "Migration",
   "Selection",
   "Genetic drift"
  ]
 }
]"""

CHECK = "Answer key not verified: Bhutan-specific fact or textbook classification - a forester must confirm it before publishing."
KEY = {
    2: ("d", "Phibsoo was first declared a reserved forest in 1974 and upgraded to a wildlife sanctuary in 1993 (DoFPS)."),
    3: ("c", "Applied research is designed to solve practical problems and is usually done on research stations (the researchers' environment); adaptive research tests results under farmers' own conditions."),
    4: ("a", "Sal, Schima wallichii, Bombax ceiba and Polyalthia simiarum are all subtropical species; the other options include oaks of warm/ cool broadleaved forest or larch of the conifer zone."),
    6: ("c", "Arceuthobium minutissimum is the dwarf mistletoe, a parasitic flowering plant on blue pine."),
    9: ("a", "The 600th community forest was Goenkha CF, Phangyul Gewog, Wangdue Phodrang, handed over on 24 June 2015 (The Bhutanese)."),
    10: ("c", "As a population nears carrying capacity, food, space and other resources per individual become limited, so births fall and deaths rise."),
    13: ("d", "The difference between dry- and wet-bulb temperatures is used to find relative humidity (and dew point), not maximum, minimum or average temperature."),
    17: ("c", "A river basin is the whole land area drained by a main river and all its tributaries; it is made up of many sub-watersheds."),
    18: ("a", "Green water is rain water held in the soil and used by plants (evapotranspiration); it is the largest freshwater flow on land. Blue water is in rivers, lakes and aquifers."),
    19: ("c", "Endemism is the restriction of a species or group to a particular geographic region."),
    21: ("b", "Daphne bholua belongs to the Thymelaeaceae, the same family as Edgeworthia."),
    22: ("d", "A behavioural trait is adaptive when it is favoured by natural selection because it raises survival and/ or reproduction compared with individuals without it - all three statements."),
    23: ("b", "Temperate forests grow in humid mid-latitude climates with cold or cool winters; steppe and subtropical dry climates are too dry, and wet tropical climates carry tropical forest."),
    24: ("d", "Inner valleys in the rain shadow (leeward side) receive less rain, have lower humidity and are warmer and drier - the dry valleys of Bhutan."),
    27: ("c", "The Latin square design controls two known sources of variation (rows and columns) at the same time; RCBD controls only one (blocks)."),
    28: ("d", "Deodar (Cedrus deodara) is introduced in Bhutan; Abies densa, Juniperus recurva and Cupressus corneyana are native."),
    29: ("a", "An adaptation is a heritable trait that increases the fitness of its bearer compared with individuals without it."),
}
FLAG = {3, 9, 24}
T = TOPIC
Q = mcqs(MCQ, KEY, T)
for q in Q:
    if int(q["key"][1:]) in FLAG: q["issues"] = [CHECK]
Q += [
    new_mcq(1, T, "Raising forest tree seedlings together with agricultural crops on the same land during the first years of a plantation is called the:",
            ["Taungya system", "Coppice system", "Selection system", "Shelterwood system"], "a",
            "In the taungya system farmers grow crops between the young planted trees for the first few years and look after the plantation in return."),
    new_mcq(2, T, "The relatively stable final community of a succession, in balance with the climate and soil of the area, is called the:",
            ["Pioneer community", "Seral community", "Climax community", "Ecotone"], "c",
            "Succession ends in a climax community that stays broadly stable until a major disturbance."),
    new_mcq(3, T, "Which instrument records rainfall continuously over time?",
            ["Tipping-bucket (self-recording) rain gauge", "Anemometer", "Hygrometer", "Barometer"], "a",
            "A self-recording rain gauge such as the tipping-bucket type logs rainfall amount and intensity over time; the others measure wind, humidity and air pressure."),
    new_mcq(4, T, "The ratio of surface runoff to rainfall in a catchment is called the:",
            ["Infiltration rate", "Runoff coefficient", "Aridity index", "Drainage density"], "b",
            "The runoff coefficient is the fraction of rainfall that becomes runoff; it rises when forest cover is removed or the ground is paved."),
    new_mcq(5, T, "In integrated watershed management, the watershed is treated as:",
            ["A single planning unit in which land, water, forests and people are managed together", "An area managed only for hydropower", "A forest area closed to all human use", "A unit managed separately by each sector"], "a",
            "IWM plans for the whole watershed as one unit because upstream land use affects water, soil and people downstream."),
    new_mcq(6, T, "Bamboos belong to the plant family:",
            ["Poaceae (Gramineae)", "Fabaceae", "Arecaceae", "Lauraceae"], "a",
            "Bamboos are woody grasses of the family Poaceae (subfamily Bambusoideae)."),
    new_mcq(7, T, "In Huber's formula for the volume of a log, the volume is found by multiplying the length of the log by:",
            ["The cross-sectional area at the middle of the log", "The average of the two end diameters", "The cross-sectional area at the thick end", "The bark thickness"], "a",
            "Huber's formula: V = mid-length cross-sectional area x length; Smalian's formula uses the mean of the two end areas."),
    new_mcq(8, T, "Which is the largest protected area in Bhutan?",
            ["Jigme Dorji National Park", "Wangchuck Centennial National Park", "Royal Manas National Park", "Jigme Singye Wangchuck National Park"], "b",
            "Wangchuck Centennial National Park (about 4,914 km2, created in 2008) is the largest; Jigme Dorji National Park (about 4,316 km2) is second."),
    saq(1, T, "How does Sokshing (a traditional forest management practice) help in the management of secondary forest? Use the keywords: human-wildlife conflict, biodiversity, conservation, buffer forest.",
        [("Sokshing: patches of forest (often oak or blue pine) traditionally allotted to households to collect leaf litter for farmyard manure; managed by the users, now under state ownership with user rights", 1.5),
         ("Management of secondary forest: litter raking and lopping keep the stand open; users protect it from fire and clearing, so secondary forest is kept rather than converted to farmland", 1.5),
         ("Keywords: acts as a buffer forest between fields and natural forest (less human-wildlife conflict near fields); conserves biodiversity and soil, protects natural forest from extraction; risk of over-raking (nutrient loss, poor regeneration) needs control", 2)],
        """Sokshing are patches of forest, often oak or blue pine stands near villages, that were traditionally allotted to households to collect leaf litter (and some fuelwood) for making farmyard manure. Ownership is now with the state, but households keep use rights and look after these patches.
How sokshing helps manage secondary forest: the users need a steady supply of leaf litter, so they protect the stand from fire, clearing and heavy felling, and the land stays under trees instead of being converted to fields. Regular litter collection and lopping keep the stand open and favour useful species, so sokshing works as a managed secondary forest.
Buffer forest and human-wildlife conflict: sokshing lie between the fields and the natural forest. Because people work in them regularly and keep the undergrowth low, they act as a buffer zone that gives wild animals less cover near the fields.
Biodiversity and conservation: by meeting the village's need for litter and wood close to home, sokshing reduce pressure on the natural forest, keep tree cover, protect soil and water sources and support plants and animals. However, too much litter raking removes nutrients and prevents regeneration, so it should follow a management plan (rotation of areas, leaving some litter)."""),
    saq(2, T, "Which is the smallest protected area in Bhutan? When and where was it established? Why is this protected area important?",
        [("Phibsoo Wildlife Sanctuary (about 269 km2)", 1),
         ("Established as Phibsoo Reserved Forest in 1974 and upgraded to a wildlife sanctuary in 1993; in Sarpang Dzongkhag, southern Bhutan, on the border with India", 1.5),
         ("Importance: natural sal (Shorea robusta) forest and other subtropical forest; habitat of spotted deer (chital), elephant, gaur, tiger, hornbills and other lowland species; part of the protected-area network linked by corridors and to Indian reserves; watershed protection", 2.5)],
        """The smallest protected area in Bhutan is Phibsoo Wildlife Sanctuary, about 269 km2.
It was first declared Phibsoo Reserved Forest in 1974 and was upgraded to a wildlife sanctuary in 1993. It lies in Sarpang Dzongkhag in the southern foothills, along the border with India.
It is important because it protects subtropical lowland forest, including natural stands of sal (Shorea robusta), which are rare in Bhutan. It is home to lowland animals such as spotted deer (chital), Asian elephant, gaur, tiger and hornbills, many of which live in only a small part of the country. It is part of Bhutan's protected-area network, connected by biological corridors and lying next to protected forests in India, so animals can move across the border. It also protects watersheds and soils in the southern foothills."""),
    saq(3, T, "Answer the following on wetlands.\na) Define wetland. (1.5 marks)\nb) Why do we need to protect wetlands? (2 marks)\nc) How many Ramsar sites are there in Bhutan? Name them. (1.5 marks)",
        [("a) Areas of marsh, fen, peatland or water, natural or artificial, permanent or temporary, with still or flowing, fresh, brackish or salt water, including marine water up to 6 m deep at low tide (Ramsar)", 1.5),
         ("b) Store and regulate water (flood control, dry-season flow, groundwater recharge), filter pollutants, store carbon, rich biodiversity and habitat for birds such as the black-necked crane, livelihoods, culture and tourism", 2),
         ("c) Three: Gangtey-Phobji (Phobjikha), Khotokha (both Wangdue Phodrang) and Bumdeling (Trashiyangtse)", 1.5)],
        """a) Under the Ramsar Convention, wetlands are areas of marsh, fen, peatland or water, whether natural or artificial, permanent or temporary, with water that is still or flowing, fresh, brackish or salt, including areas of marine water whose depth at low tide does not exceed six metres.
b) Wetlands must be protected because they store water and release it slowly, reducing floods and keeping springs and streams flowing in the dry season; they recharge groundwater; they filter sediment and pollutants and so keep water clean; peat and wetland soils store large amounts of carbon; they are home to many plants, fish, amphibians and birds, including the vulnerable black-necked crane that winters in Bhutan; and they support local livelihoods (grazing, water, ecotourism) and culture. Wetlands are easily drained or polluted, and once lost they are hard to restore.
c) Bhutan has three Ramsar sites: Bumdeling (Trashiyangtse) and Khotokha (Wangdue Phodrang), designated in 2012, and Gangtey-Phobji (Phobjikha, Wangdue Phodrang), designated in 2014."""),
    saq(4, T, "What do you understand by the term ecological footprint? Discuss.",
        [("Definition: the area of biologically productive land and water needed to produce the resources a person, country or activity uses and to absorb its wastes (mainly CO2), in global hectares", 2),
         ("Discussion: compared with biocapacity; footprint > biocapacity = ecological deficit/ overshoot; components (cropland, grazing, forest, fishing grounds, built-up land, carbon); rich countries high footprints; ways to reduce it; Bhutan's forest gives a large biocapacity (carbon negative) but rising consumption, vehicles and imports increase the footprint", 3)],
        """The ecological footprint is a measure of human demand on nature. It is the area of biologically productive land and water needed to produce all the resources that a person, a population or an activity consumes (food, timber, fibre, energy, space for buildings) and to absorb the wastes it produces, mainly carbon dioxide from burning fossil fuels. It is expressed in global hectares.
The footprint is compared with biocapacity, the ability of the available productive area to supply resources and absorb wastes. If the footprint is larger than biocapacity there is an ecological deficit (overshoot): resources are being used faster than nature can renew them, for example by cutting forests faster than they grow or adding CO2 faster than it can be absorbed. Humanity as a whole now uses more than one Earth's worth of biocapacity.
The footprint is made up of cropland, grazing land, forest land, fishing grounds, built-up land and the carbon footprint (usually the largest part). Rich countries have much larger footprints per person than poor ones.
Bhutan has a high biocapacity because of its large forest cover and is carbon negative, but its footprint is rising with more vehicles, fuel, imported goods and urban growth. It can be kept low by using renewable hydropower, efficient transport, less waste, sustainable forest and farm use and conserving forests."""),
]
C1 = """CASE STUDY I: Conservation of sub-tropical broad-leaved forest of the Bhutan Himalayas
Broad-leaved forests of the Bhutan Himalayas constitute about 52% of the country's total forest area. Sub-tropical broad-leaved forest zones stretch from Samdrup Jongkhar in the east to Samtse in the west along southern Bhutan. These forests are under severe human threats and require attention for their protection.
The study along three series (Gomtu, Pasakha and Dechiling) revealed a total of 168 species. Schima wallichii, a sub-tropical element belonging to the evergreen broad-leaved species, appeared as the most common dominant in all three series of Pasakha, Gomtu and Dechiling. The Gomtu series was mainly dominated by Shorea robusta on relatively shallow soil, while the other sites were dominated by diverse tree species. The dominants along the Pasakha series were Aphanamixis polystachya and Duabanga grandiflora, while the Dechiling series was mainly dominated by Syzygium cumini, Persea minutiflora and Altingia excelsa. A dendrogram showed 6 different forest types of the sub-tropical belt: 1) Riverine, 2) True Oak-Laurel, 3) Schima-Castanopsis (evergreen broad-leaved forest), 4) Shorea robusta (sub-tropical deciduous forest), 5) Salix tetrasperma (deciduous wetland forest) and 6) Altingia excelsa (refuge relic evergreen broad-leaved forest).
The information generated from this study serves as important baseline data for the development of a good management plan for the subtropical broad-leaved forest in the Bhutan Himalayas."""
C2 = """CASE STUDY II: Water Resources of the Bhutan Himalayas
It is believed that nature is composed of four elements (jung-wa-zhi) which are revered: soil (sa), water (chu), fire (mey) and air (luung). As a revered, abundant renewable resource, water has not only helped to sustain the country's cultural heritage but has also helped in earning much-needed capital for nation building, a true lifeline for Bhutan. Water has an explicit significance to the ecological, social, cultural, economic and political spheres of Bhutan. With development, besides agriculture, the economy is largely dependent on hydropower generation, and the hydropower plants contribute significantly to the overall GDP growth (17.61%) of the economy.
The per capita availability of water per annum is more than 100,000 m3. The total hydropower generation potential of the country is estimated at 23,765 megawatts (MW). The sustainable harvesting of these resources depends a lot on the health and quality of the country's watersheds.
However, with the construction of networks of roads, hydropower dams, logging and many more developmental activities taking place in the country, there is a risk that watersheds may degrade. Land-use change, pollution and fragmentation of agricultural land are some of the risks associated with human activities that lead to low water retention capacity, low soil fertility, landslides and floods. Therefore, the development of watershed management plans becomes vital for proper management of the watersheds in the country."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("Q1. Human-wildlife conflict is a major problem in the southern foothills of Bhutan, yet we still insist on protecting and conserving the habitats of wildlife. Using your skills and knowledge, how would you justify the conservation of sub-tropical broad-leaved forest while human-wildlife conflict is a serious issue?", 10,
       [("Conflict is worse when habitat is lost or fragmented: animals enter fields when forest food, water and cover decline; intact habitat and corridors keep wildlife in the forest", 3),
        ("Ecological value: richest biodiversity (168 species in the study, relic Altingia forest, sal), elephants, tigers, hornbills; watershed, soil, flood and climate protection for the foothills and plains", 3),
        ("Legal/ national commitments (Constitution 60% forest, protected areas, corridors, international conventions); livelihoods (NWFPs, ecotourism, PES)", 2),
        ("Conflict is managed by other means alongside conservation: zoning, fencing, insurance/ compensation, crop choice - conservation and conflict management go together", 2)],
       """Conserving the subtropical broadleaved forest is justified even where conflict is serious.
1. Conflict comes mainly from habitat loss: when forests are cleared, fragmented or degraded, elephants, wild pigs and deer lose food, water and cover and move into fields. Keeping intact forest, with fruiting trees, water holes and biological corridors, holds animals in their habitat and so reduces conflict in the long run; destroying the forest would make it worse.
2. Ecological value: this belt is the richest in Bhutan for species (168 tree species in the three series studied), with rare forest types such as the relic Altingia excelsa forest and sal forest, and animals such as elephant, tiger, gaur and hornbills. It protects steep, erodible foothills from landslides and floods, regulates water for towns and farms and the plains below, and stores carbon.
3. Commitments and livelihoods: the Constitution requires at least 60% forest cover for all time, and Bhutan has protected areas, corridors and international commitments. The forest also gives people fuelwood, fodder, cane, bamboo, medicinal plants, ecotourism and payments for ecosystem services.
4. Conflict is solved alongside conservation, not by clearing forest: land-use zoning, electric and bio-fences, guarding, crop and livestock insurance or compensation, less palatable crops, and community involvement. So conservation and conflict management must go together."""),
    it("Q2. Some researchers state that grazing is an integral part of broad-leaved forest management. Using your ecological knowledge, discuss whether grazing and subtle human interventions are a threat to broad-leaved forest management.", 10,
       [("Positive at low intensity: controlled grazing reduces grass and fuel (fire risk), opens ground for some seedlings, keeps diversity of open patches; traditional use and livelihoods", 3),
        ("Threat when heavy/ uncontrolled: browsing and trampling of seedlings - poor regeneration, soil compaction and erosion, spread of weeds (e.g. Eupatorium, Lantana), changes species composition, fires lit for fresh grass", 4),
        ("Subtle interventions (lopping, litter and fuelwood collection, selective felling) add up - degrade structure, nutrient loss; need for carrying capacity, rotation, stall feeding, fodder trees, zoning", 3)],
       """Grazing and small human interventions can be part of broadleaved forest management only when they are light and controlled; beyond that they become a threat.
Possible benefits at low intensity: grazing reduces grass and undergrowth, which lowers fuel loads and fire risk; light disturbance opens small gaps where some light-demanding species can regenerate and keeps a mix of open and closed habitats; and grazing in forest is a long-standing part of rural livelihoods.
Threats when grazing is heavy or uncontrolled: cattle browse and trample seedlings and saplings, so the forest fails to regenerate and becomes an old, open stand with few young trees; hooves compact and loosen soil on slopes, causing erosion; palatable species are removed and unpalatable weeds such as Eupatorium and Lantana spread; and herders sometimes burn the forest floor to get fresh grass.
Subtle interventions such as lopping branches for fodder, removing leaf litter and fuelwood and selective felling of the best trees each look small, but together they thin the canopy, remove nutrients, change species composition and lower forest quality.
So grazing should be managed: estimate the carrying capacity, use rotational grazing and close regeneration areas, encourage improved breeds and stall feeding, plant fodder trees and grass on private land, and zone the forest for protection and use."""),
    it("Q3. In managing the broad-leaved forest, what silvicultural system would you apply for sustainable management?", 10,
       [("Choice: selection system (single-tree or group selection) - keeps continuous cover, uneven-aged, mixed species; suits steep slopes, high diversity and watershed protection", 4),
        ("Details: cutting cycle and diameter limits, felling below increment, mark trees, retain seed trees and rare species, reduced-impact logging, cable/ skyline, protect regeneration", 3),
        ("Supporting: enrichment planting of valuable species (e.g. sal, Michelia) in gaps, coppice for fuelwood near villages, protection from grazing and fire; no clear felling on steep slopes; mention group/ irregular shelterwood for sal where suitable", 3)],
       """For the subtropical broadleaved forest I would use a selection system - single-tree selection with small group selection.
Reasons: these forests are mixed and uneven-aged, very rich in species and on steep, erodible slopes with heavy monsoon rain. The selection system keeps a continuous forest cover, so soil, water and wildlife habitat are protected, and it keeps the forest's natural uneven-aged, mixed structure.
How: in the management plan, fix a cutting cycle and minimum felling diameters for each species group, and remove less than the annual increment. Mark mature, defective and over-mature trees for felling, while leaving good seed trees, rare species and wildlife trees (fruit and nest trees). Use reduced-impact logging (directional felling, cable or skyline yarding, few skid trails) to protect regeneration and soil.
Support measures: enrichment planting of valuable native species in gaps where natural regeneration is poor; tending and climber cutting; protection from grazing and fire; coppice management of fuelwood species near villages; and an irregular shelterwood or group system may suit sal stands. Clear felling should be avoided on steep slopes and near water sources."""),
    it("Q4. Altitudinal forests along the southern hills are found to be ecologically critical. However, several strong human interventions are taking place in these areas. Why are these forests important?", 15,
       [("Biodiversity: highest species richness in Bhutan, many forest types along a short altitude gradient (riverine, sal, Schima-Castanopsis, oak-laurel, relic Altingia, wetland Salix), habitat of elephant, tiger, gaur, hornbills; corridors to India and to the north", 4),
        ("Watershed and hazard protection: steep, young, fragile geology and very high monsoon rain; forests reduce landslides, erosion, flash floods and sediment in rivers and hydropower reservoirs; recharge springs", 4),
        ("Climate: first barrier to monsoon clouds, local rainfall and moisture recycling, carbon storage; migration route for species as climate warms along the altitude gradient", 3),
        ("Economic and social: timber, NWFPs (cane, bamboo, broom grass, medicinal plants), fodder, water for towns, industries and farms; ecotourism; baseline/ research value", 4)],
       """The forests on the southern hills are ecologically critical for several reasons.
1. Biodiversity: over a short distance the altitude changes quickly, so many forest types occur close together - riverine forest, sal (Shorea robusta) deciduous forest, Schima-Castanopsis evergreen forest, oak-laurel forest, Salix wetland forest and the relic Altingia excelsa forest. This is the most species-rich part of Bhutan (168 tree species in the three series studied) and the habitat of elephant, tiger, gaur, clouded leopard and hornbills. The forests also form corridors between protected areas in Bhutan and India and between lowland and higher forests.
2. Watershed and hazard protection: the southern hills are steep, with young and fragile rocks, and receive the heaviest monsoon rain in the country. Forest cover holds the soil, lets rain soak in and recharges springs, and reduces landslides, flash floods and the sediment that reaches rivers, roads, towns and hydropower reservoirs.
3. Climate: these hills are the first barrier to the monsoon; forests recycle moisture, keep local climate cooler and more humid, and store large amounts of carbon. Along the altitude gradient, species can move upwards as the climate warms.
4. Economic and social value: they supply timber, fuelwood, fodder and non-wood products such as cane, bamboo, broom grass and medicinal plants; they provide water for towns, industries and farms; and they offer ecotourism and research opportunities.
Because roads, industries, mining, settlements and grazing are increasing here, these forests need careful planning, protection and sustainable management."""),
    it("Q5. Write three importance of broad-leaved forest other than timber.", 5,
       [("Any three, well explained (about 1.7 marks each): water and soil protection (springs, erosion, landslides); biodiversity habitat; non-wood forest products (fodder, leaf litter, fuelwood, cane, bamboo, mushrooms, medicinal plants); carbon storage and climate regulation; cultural/ religious and recreation values", 5)],
       """1. Soil and water protection: the dense canopy and deep litter layer of broadleaved forests absorb rain, recharge springs and streams and prevent erosion and landslides on steep slopes.
2. Biodiversity: they are the richest forests in species and provide food and shelter for many animals and birds, such as elephants, primates, hornbills and pheasants.
3. Non-wood products and livelihoods: they give fodder, leaf litter for manure, fuelwood, cane, bamboo, mushrooms, wild vegetables, fruits and medicinal plants for rural households.
(Also accepted: carbon storage and climate regulation; cultural and religious values; ecotourism and recreation.)"""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("Q1. Why is it important to use an integrated watershed management approach to protect the watersheds for sustainable water resources in the country?", 15,
       [("Watershed as a single system: upstream land use (forest, roads, farms, settlements) affects water quantity, quality and timing downstream; problems are interlinked (erosion, landslides, floods, springs drying, sediment in dams)", 4),
        ("Many sectors and users: forestry, agriculture, roads, hydropower, urban water, local communities - integration avoids conflicts and duplication, shares costs and benefits (PES between upstream and downstream)", 4),
        ("Combines measures: forest protection and restoration, soil and water conservation, spring-shed management, land-use planning, EIA for roads and dams, pollution control, climate adaptation", 4),
        ("Participation and governance: watershed management plans, community involvement, data and monitoring - sustains hydropower and water supply for the economy", 3)],
       """An integrated watershed management (IWM) approach is needed because a watershed works as one connected system.
1. Interlinked problems: what happens upstream - deforestation, road cutting, farming on steep slopes, settlements, mining - changes the amount, quality and timing of water downstream. Erosion, landslides, flash floods, drying springs and sediment in hydropower reservoirs are linked and cannot be solved one at a time.
2. Many sectors and users: forestry, agriculture, roads, hydropower, municipal water supply, industry and local communities all use or affect the same watershed. Managing them together avoids conflicts and duplication, shares costs and benefits, and allows schemes such as payments for environmental services in which downstream users (hydropower, towns) pay upstream communities to protect forests.
3. A package of measures: IWM combines forest protection and restoration, soil and water conservation (terraces, check dams, contour trenches), spring-shed management, land-use planning, EIA and safeguards for roads and dams, pollution control and adaptation to climate change.
4. Participation and long-term planning: watershed management plans prepared with the communities, backed by data on rainfall, flow and land use and regular monitoring, give sustainable water for drinking, irrigation and hydropower - the backbone of Bhutan's economy (hydropower potential of 23,765 MW)."""),
    it("Q2. Sub-watersheds are found to play an important role in securing water resources. Discuss how forests play an important role in conserving and recharging groundwater.", 20,
       [("Canopy and litter: intercept rain and reduce raindrop impact; litter and humus protect the soil surface, prevent sealing and slow runoff", 4),
        ("Infiltration and storage: roots, soil fauna and organic matter make porous soil with macropores and root channels, high infiltration and water-holding capacity; water percolates to groundwater and feeds springs and base flow in the dry season", 6),
        ("Less runoff and erosion: forest slows overland flow, reduces flash floods, landslides and sediment; keeps water clean", 4),
        ("Other: fog/ cloud interception in montane forests, shade lowers soil evaporation; wetlands and riparian forest store water; consequences of deforestation (springs drying); management - protect spring-shed forests, plant native species, recharge pits", 6)],
       """Forests play a key role in conserving and recharging groundwater in sub-watersheds.
1. Canopy and litter: the canopy intercepts part of the rain and breaks the force of raindrops, so they do not compact the soil surface. The litter and humus layer acts like a sponge, protecting the soil and slowing water so that it has time to soak in.
2. Infiltration and storage: tree roots, soil animals and organic matter make forest soils porous, with many large pores and old root channels. Infiltration rates are therefore much higher than in bare or compacted land, and the soil stores a lot of water. Water that percolates below the root zone recharges the groundwater and is released slowly to springs and streams, keeping them flowing in the dry winter (base flow).
3. Less runoff and erosion: because more water soaks in, less runs off the surface; flash floods, gullies, landslides and sediment are reduced, and the water that reaches streams is clean.
4. Other effects: montane cloud forests capture fog and cloud water; shade reduces evaporation from the soil; wetlands and riparian forests store water and release it slowly.
When forests in a spring-shed are cleared, burned or heavily grazed, rain runs off quickly, groundwater recharge falls and springs dry up - as reported in many Bhutanese villages. So forests in sub-watersheds should be protected and restored with native species, combined with recharge pits, contour trenches and ponds, and grazing and fire control around water sources."""),
    it("Q4. How sustainable is our hydropower considering the increasing pressure from all sides, such as roads and dams, in addition to increasing temperature that leads to the receding of glaciers?", 15,
       [("Strengths: renewable, large potential (23,765 MW), high forest cover (constitutional 60%), mostly run-of-river; main export and revenue", 3),
        ("Threats from development: roads, dams, tunnels, quarrying and settlements cause landslides, erosion and sediment that wear turbines and fill reservoirs; land-use change reduces water retention; river fragmentation and ecological flow issues", 4),
        ("Climate change: glaciers retreat - more flow in the short term, less dry-season flow later; GLOF risk; erratic monsoon, floods and droughts; changes in snow", 4),
        ("Conclusion and measures: sustainable only with IWM, forest and catchment protection, EIA and safeguards, sediment management, climate-resilient design, GLOF early warning, diversifying energy (solar, wind) and the economy", 4)],
       """Hydropower in Bhutan is sustainable only if its watersheds are protected and climate risks are managed.
Strengths: it is renewable and the potential is large (23,765 MW); about 70% forest cover and the constitutional 60% minimum protect catchments; most plants are run-of-river with small reservoirs; hydropower earns most of the export revenue and much of GDP.
Pressures from development: roads, dams, tunnels, transmission lines, quarries and settlements disturb steep slopes, causing landslides, erosion and heavy sediment that wear turbines, fill desilting chambers and reservoirs and force shutdowns in the monsoon. Land-use change lowers the water-holding capacity of watersheds, and dams fragment rivers and affect fish and ecological flow.
Climate change: rising temperatures make glaciers retreat. In the short term melt water may raise flow, but in the long term dry-season flow will fall as glaciers shrink. Glacial lakes grow and the risk of glacial lake outburst floods (GLOFs) rises, which threaten plants and towns downstream. The monsoon is becoming more erratic, with heavier floods and longer dry spells. Most river flow, however, comes from monsoon rain on forested watersheds, so protecting those watersheds is critical.
Conclusion: hydropower can stay sustainable if Bhutan applies integrated watershed management and catchment protection, strict EIA and environmental safeguards for roads and projects, sediment management, climate-resilient design based on hydrological data, GLOF monitoring and early warning, and diversifies into solar, wind and other sectors instead of relying on hydropower alone."""),
])
PATTERN = STANDARD
