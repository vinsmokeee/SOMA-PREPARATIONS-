"""ME Technical Paper III (Subject Specialisation Paper), Urban Planning, BCSE 2021 - real paper (PDF sent by the founder).
Standard pattern, same as the 2025 Urban Planning paper (the latest), so it is ADDED to the pattern. The 2021 layout
already matches it (30 MCQs x 1, 4 short answers x 5, Case I or II x 50 = 15 + 10 + 25): no re-layout needed.
Repeats (already in the bank; recorded as 2021 appearances, not loaded again and not padded): MCQs 5 (Lindblom),
8 (gentrification), 10 (Ville Radieuse), 22 (BBR 2018 rural floors) and 30 (three tiers of spatial plans).
Replaced by new MCQs of the same kind (marked new): 1 (world's largest city - answer depends on the definition and
source and has changed), 4 (smart-city 'eras' classification from one textbook - key not certain), 13 (true/false: only
two options), 18-21 and 23-29 (Bhutan rules, standards and census figures that could not be checked here).
Kept as printed: MCQs 2, 3, 6, 7, 9, 11, 12, 14, 15, 16, 17. Short answer 4 b): 'workability' in the paper is a
misprint for 'walkability' (corrected).
Figures from the paper: MCQ 17 (land use model, public/papers/me/tech3-urban-2021-land-use-model.png), Case I map
(Thimphu Structure Plan, tech3-urban-2021-thimphu-map.png) and Case II map (Lhuentse Structure Plan,
tech3-urban-2021-lhuentse-map.png). The maps are low resolution in the PDF; small labels on the Thimphu map are hard to read.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1"
GROUP_TAG = "urban2021"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "urban-planning"
ADDS_TO_PAPER = True  # 2025 is the latest Urban Planning paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2021 Main Examination, Technical Paper III, Urban Planning", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Urban Planning"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]

MCQ = r"""[
{
"n": 2,
"stem": "Which statement best describes the current urbanization and urban problems?",
"opts": [
"Every major city is similar to each other and faces the same urban problems.",
"To solve emerging urban issues, the existing urban management method focuses on the construction of new infrastructure or adding resources like manpower.",
"The urban population ratio will reach 70 percent by 2050 and explosive urban population growth is expected in European countries.",
"Smart cities cannot collect information on water & sewerage leakage points due to its complex system."
]
},
{
"n": 3,
"stem": "Urban planning emerged as a scholarly discipline in the 1900s and the first academic program was offered at",
"opts": [
"University of Birmingham",
"University of Liverpool",
"Harvard University",
"Massachusetts Institute of Technology"
]
},
{
"n": 6,
"stem": "The normative ethical theory acting to promote the best outcome or ‘the greatest good for the greatest number’ is",
"opts": [
"Virtue ethics",
"Deontology",
"Utilitarianism",
"None of the above"
]
},
{
"n": 7,
"stem": "The ‘McMillan Plan’ redesigning the monumental core of Washington, D.C. is the product of which of the following?",
"opts": [
"City Beautiful movement",
"Radiant City",
"Broadacre City",
"Garden City movement"
]
},
{
"n": 9,
"stem": "Which is NOT a design element of Clarence Perry’s Neighbourhood Unit?",
"opts": [
"Central placement of the school.",
"Keep 5% of the neighbourhood area for low income housing.",
"Place arterial streets along the perimeter.",
"Use curvilinear street design for internal roads."
]
},
{
"n": 11,
"stem": "Jane Jacobs work on ‘The Death and Life of Great American Cities’ is about",
"opts": [
"how to rejuvenate old derelict places.",
"how to beautify American cities.",
"how cities function, evolve and fail.",
"how cities fail to boost the economic interest of the Americans."
]
},
{
"n": 12,
"stem": "Which one of the following is not a map projection, the method of representing the spherical/curved surface on a flat plane?",
"opts": [
"Robinson projection",
"Lambert Conformal Conic",
"Space Oblique Mercator",
"WGS 1984"
]
},
{
"n": 14,
"stem": "Map depicting all legal land objects based on a survey of the boundaries of land parcel is",
"opts": [
"Topographic map",
"Thematic map",
"Cadastral map",
"Physical map"
]
},
{
"n": 15,
"stem": "If a straight road measures ½ km on ground, what would be the distance on a map of scale 1:50,000?",
"opts": [
"1 mm",
"1 cm",
"2 cm",
"5 cm"
]
},
{
"n": 16,
"stem": "What is the plinth area of a TWO storied residential building measuring 10m x 10m on a 10 decimal plot?",
"opts": [
"10 sqm",
"100 sqm",
"200 sqm",
"None of the above"
]
},
{
"n": 17,
"stem": "The figure below illustrates the _____________________ of urban land use theory. Source: https://planningtank.com/settlement- geography",
"opts": [
"Hoyt Model",
"Concentric Zone Model",
"Multiple Nuclei Model",
"Central Place Theory"
]
}
]
"""
FIX = {17: {"stem": "The figure below illustrates the _____________________ of urban land use theory.",
            "image": "/papers/me/tech3-urban-2021-land-use-model.png"}}
KEY = {
    2: ("b", "Conventional urban management answers new problems by building more infrastructure or adding staff (smart cities use data instead). The others are false: cities differ, the UN projects about 68% urban by 2050 with growth mainly in Asia and Africa, and smart sensors can locate leaks."),
    3: ("b", "The University of Liverpool started the first planning course (Department of Civic Design) in 1909."),
    6: ("c", "Utilitarianism (Bentham, Mill) judges actions by their outcomes: the greatest good for the greatest number."),
    7: ("a", "The McMillan Plan (1901-02, Burnham, McKim, Olmsted Jr.) was a City Beautiful plan for the National Mall."),
    9: ("b", "Perry's neighbourhood unit has a central school, arterials on the edge and curving internal streets; a 5% low-income housing share is not one of its elements."),
    11: ("c", "Jacobs (1961) explains how cities really work, grow and decline, criticising modernist planning."),
    12: ("d", "WGS 1984 is a geodetic datum/ coordinate system, not a map projection."),
    14: ("c", "A cadastral map shows surveyed land parcel boundaries and ownership."),
    15: ("b", "0.5 km = 50,000 cm; 50,000 / 50,000 = 1 cm."),
    16: ("b", "Plinth area is the built-up area at plinth (ground floor) level: 10 m x 10 m = 100 m². The number of floors and the plot size do not change it."),
    17: ("c", "Several separate centres (CBD, outlying business district, suburbs, industrial areas) = Harris and Ullman's Multiple Nuclei Model."),
}
T = TOPIC
NEW = [
    ("A city with a population of 10 million or more is commonly called a", ["megacity", "conurbation", "satellite town", "garden city"], "a", "The UN uses 'megacity' for urban agglomerations of 10 million or more people."),
    ("In a smart city, the 'Internet of Things' (IoT) mainly refers to", ["networks of connected sensors and devices that collect and share data", "free public Wi-Fi only", "online shopping platforms", "paper-based records kept in a central office"], "a", "IoT sensors (traffic, water, waste, energy) feed real-time data for managing services."),
    ("Contour lines on a topographic map normally", ["do not cross one another, except where an overhanging cliff is shown", "cross wherever the slope is steep", "join points of equal slope", "are spaced far apart on steep slopes"], "a", "Each contour joins points of one height, so two contours cannot meet except at a vertical or overhanging cliff; close spacing means a steep slope."),
    ("In a hierarchy of spatial plans, the plan that gives the most detailed, plot-level guidance (roads, plots, uses) is the", ["local area (detailed) plan", "national spatial plan", "regional plan", "structure plan"], "a", "Plans become more detailed and shorter-term from national to regional, structure and local level."),
    ("The right of way (ROW) of a road is", ["the total strip of land reserved for the road, including carriageway, shoulders, drains, footpaths and future widening", "the width of the carriageway only", "the priority given to vehicles at a junction", "the distance between two road junctions"], "a", "Buildings are kept out of the ROW so the road can be built, serviced and widened."),
    ("The main purpose of a riparian (river) buffer in a town is to", ["reduce flood damage and erosion, filter runoff and protect river habitats", "provide extra building plots", "widen the road along the river", "increase the speed of river flow"], "a", "Keeping a vegetated strip free of buildings along water bodies protects people and the river."),
    ("A town of 24,000 people covers 8 km². Its gross population density is", ["300 persons/km²", "3,000 persons/km²", "30,000 persons/km²", "192,000 persons/km²"], "b", "24,000 / 8 = 3,000 persons per km²."),
    ("'Rent control' in housing policy means", ["legal limits on the rent, or on rent increases, that a landlord may charge", "a tax on house owners", "government building all houses", "a ban on renting houses"], "a", "It protects tenants but, if too strict, can reduce the supply and upkeep of rental housing."),
    ("In land pooling (land readjustment), landowners normally", ["contribute part of their land for roads and services and get back smaller, regular, serviced plots", "sell all their land to the government at market price", "receive larger plots than they had", "lose their land without any return"], "a", "Owners give a share of land; the scheme provides infrastructure and the returned plots are worth more."),
    ("A parking area has 30 car spaces, each 2.5 m x 5 m. The area of the parking spaces alone is", ["150 m²", "250 m²", "375 m²", "750 m²"], "c", "2.5 x 5 = 12.5 m² per space; 12.5 x 30 = 375 m² (aisles are extra)."),
    ("Keeping polluting factories out of residential areas by law is an example of", ["land use zoning", "gentrification", "land pooling", "infill development"], "a", "Zoning separates incompatible uses to protect health and amenity."),
    ("Design guidelines that control facade materials, colours and roof forms in a historic town mainly aim to", ["protect its visual character and cultural identity", "lower construction costs", "increase building heights", "allow any building style"], "a", "Design control keeps new buildings in harmony with the town's heritage and landscape."),
    ("'Universal design' of buildings and public spaces means", ["designing them to be usable by all people, including persons with disabilities and the elderly, without special adaptation", "using the same design for every building", "designing only for able-bodied adults", "building only single-storey buildings"], "a", "Ramps, level entrances, accessible toilets and clear signs serve everyone."),
    ("To prevent contamination, a septic tank or soak pit should be located", ["at a safe distance from wells and water sources, and downhill from them", "next to the well for easy maintenance", "upstream of the drinking water source", "under the kitchen floor"], "a", "Distance and position away from (below) water sources stop sewage seeping into drinking water."),
]
Q = mcqs(MCQ, KEY, T, fix=FIX) + [new_mcq(i + 1, T, s, o, a, e) for i, (s, o, a, e) in enumerate(NEW)] + [
    saq(1, T, """Answer the following on urban land use models.
a) What are the five zones of the 'Concentric Zone Model' proposed by Ernest Burgess? (2.5 marks)
b) Which urban land use model would best explain the growth of urban centres in Bhutan? Elaborate on your choice of the alternate land use model. (2.5 marks)""",
        [("a) Five zones (0.5 each): 1 Central Business District (CBD); 2 zone in transition (light industry, deteriorating housing, new migrants); 3 zone of working-class homes; 4 residential zone (better-off/ middle-class housing); 5 commuter zone", 2.5),
         ("b) A reasoned choice: e.g. Multiple Nuclei Model (Harris and Ullman) - towns in narrow valleys grow as several centres (core, satellite nodes, industrial/ institutional areas) linked along the river and highway, not as rings; mention topography and linear/ ribbon growth; an argued alternative (e.g. sector model along roads) also earns marks", 2.5)],
        """a) Burgess (1925, Chicago) described five concentric rings: (1) the Central Business District at the centre; (2) the zone in transition - mixed light industry and run-down housing where new migrants first settle; (3) the zone of working-class (workingmen's) homes; (4) the residential zone of better-quality, middle-class housing; and (5) the commuter zone of suburbs and satellite settlements.
b) The Multiple Nuclei Model of Harris and Ullman fits Bhutan best. Bhutanese towns lie in narrow river valleys and on steep slopes, so they cannot spread evenly in rings. They grow as several separate centres along the river and the highway - for example Thimphu has its core area and nodes such as Babesa, Olakha, Changzamtog, Motithang and Dechencholing, each with its own shops and services, plus institutional and industrial areas. Growth is shaped by topography, roads and government decisions (offices, schools, land pooling schemes) rather than by distance from one CBD, which also gives a linear or ribbon form along the valley."""),
    saq(2, T, """Answer the following on Kevin Lynch's 'The Image of the City'.
a) List the five physical elements elaborated by Kevin Lynch that contribute to the mental image of a city. (2.5 marks)
b) Using the elements put forth by Kevin Lynch, identify the various elements with regard to Thimphu City. (2.5 marks)""",
        [("a) Paths, edges, districts, nodes and landmarks (0.5 each)", 2.5),
         ("b) One correct Thimphu example for each element (0.5 each): paths - Norzin Lam, the Expressway, Chang Lam; edges - Wang Chhu river, forested ridges; districts - core area/ city centre, Motithang, Changzamtog, Dzong precinct; nodes - Clock Tower Square, the Norzin Lam traffic circle, Centenary Farmers' Market; landmarks - Tashichho Dzong, Buddha Dordenma, National Memorial Chorten, Changangkha Lhakhang", 2.5)],
        """a) Lynch (1960) found that people form a mental image of a city from five elements: paths (streets, walkways along which people move), edges (linear boundaries such as rivers, walls or highways), districts (areas with a recognisable common character), nodes (strategic points such as junctions and squares where people gather) and landmarks (distinctive reference objects seen from a distance).
b) Thimphu: paths - Norzin Lam, Chang Lam, the Thimphu Expressway and the riverside walkways; edges - the Wang Chhu river and the forested ridges that enclose the valley (the Expressway also acts as an edge); districts - the core commercial area, the Dzong precinct, Motithang, Changzamtog and Babesa; nodes - the Clock Tower Square, the traffic circle on Norzin Lam and the Centenary Farmers' Market area; landmarks - Tashichho Dzong, the Buddha Dordenma statue at Kuensel Phodrang, the National Memorial Chorten and Changangkha Lhakhang."""),
    saq(3, T, """Answer the following on urbanisation in Bhutan.
a) What is urbanisation? (1 mark)
b) List down four factors responsible for urban growth in western Bhutan. (2 marks)
c) Should Bhutanese planners encourage or temper urban growth? Elaborate on your choice. (2 marks)""",
        [("a) Increase in the share of a population living in urban areas (and the growth of towns) through rural-urban migration, natural increase and reclassification, with a shift to non-farm jobs and urban ways of life", 1),
         ("b) Any four (0.5 each): capital city and government/ head offices in Thimphu; jobs in business, services, construction; trade and industry in Phuentsholing/ Pasakha (border gateway); international airport and tourism in Paro; better schools, colleges, hospitals and services; better road connectivity and infrastructure; private sector concentration", 2),
         ("c) A reasoned stand: e.g. manage/ guide growth - encourage planned, compact growth in designated towns and regional centres (balanced regional development) while tempering unplanned growth in Thimphu; justify with jobs/ efficiency vs congestion, land, environment, rural depopulation", 2)],
        """a) Urbanisation is the increase in the proportion of a country's population living in urban areas, and the related growth of towns, through rural-urban migration, natural increase and the reclassification of rural areas as urban. It goes with a shift from farm to non-farm jobs and urban ways of life.
b) Thimphu is the capital, with government ministries, head offices and most institutions; jobs in business, services and construction are concentrated there; Phuentsholing and Pasakha are the main trade, border and industrial gateway; Paro has the international airport and tourism; western towns have better schools, colleges, hospitals and services; and better road and infrastructure connectivity attracts people and investment.
c) Planners should guide growth rather than simply encourage or stop it. Urban growth brings jobs, efficient services and economic growth, so it should be encouraged in a planned, compact way - especially in regional centres and smaller towns (balanced regional development) to reduce pressure on Thimphu. At the same time unplanned growth in Thimphu must be tempered, because it causes congestion, housing shortages, high land prices, building on steep and hazardous slopes, loss of farmland and empty rural villages (gungtong). Good planning, land pooling and services in other towns can balance both."""),
    saq(4, T, """Answer the following on walkability.
a) Define walkability. (1 mark)
b) List down four strategies to improve the walkability of Thimphu Thromde. (4 marks)""",
        [("a) How friendly an area is to walking: safe, continuous, comfortable and attractive pedestrian routes with daily destinations within walking distance", 1),
         ("b) Any four (1 each, with a brief explanation): continuous, wide, level footpaths with ramps (universal access); safe crossings, traffic calming, lower speeds; pedestrian-only streets/ zones (e.g. Norzin Lam at set times); mixed-use, compact neighbourhoods with services within 5-10 minutes; shade trees, street lighting, seating, shelters; stairways/ shortcuts linking terraces on slopes; removing encroachment and parked cars from footpaths; covered walkways for rain/ snow; wayfinding signs", 4)],
        """a) Walkability is how friendly an area is to walking - the degree to which safe, continuous, comfortable and attractive pedestrian routes connect people to the places they need to reach, such as shops, schools, offices and bus stops, within a short walk.
b) (1) Build continuous, wide and level footpaths with kerb ramps, and keep them free of parked cars, shop goods and other encroachments, so that everyone, including wheelchair users and the elderly, can walk safely. (2) Make crossings safe with zebra crossings, raised tables, refuges and lower speed limits (traffic calming) in the core area. (3) Create pedestrian-priority or car-free streets and plazas in the city centre, at least at set times, and improve public transport so fewer people need cars. (4) Plan compact, mixed-use neighbourhoods so daily needs are within a 5-10 minute walk, and add stairways and short-cut paths that link roads on the steep slopes. Also: shade trees, lighting, benches, covered walkways and clear signs for comfort and safety."""),
]
C1 = """CASE I: Thimphu Thromde
Thimphu, the capital city of Bhutan, must rise to the challenges and opportunities of the 21st century digital age. You, as the chief planner hired to revamp the current city plan, must pave the way forward to envision a new city model. Using the principles of 'Smart City Planning', elaborate on the proposal to make Thimphu a smart city for its 100,000 plus residents. (The map shows the Thimphu Thromde boundary; source: Thimphu Structure Plan, DHS.)"""
C2 = """CASE II: Lhuentse Town
Lhuentse Dzongkhag, renowned as the ancestral home of the Wangchuck Dynasty, is located in the eastern part of Bhutan. Though urbanisation in Bhutan is picking up rapidly, Lhuentse Town is witnessing sluggish urban growth. You are hired to make Lhuentse Town, the administrative capital of Lhuentse Dzongkhag, a model small town to promote regional development and curb the current east-west migration trend. Your proposal should be based on the locational advantage and potential of the place, taking into consideration the topographic constraints and other ground realities. (The map shows the town area; source: Lhuentse Structure Plan, DHS.)"""
Q += case("urban2021", 1, T, C1, issues=DRAW, image="/papers/me/tech3-urban-2021-thimphu-map.png", items=[
    ("a) Analysis: (i) study of the existing situation; (ii) identification of issues; (iii) opportunities and constraints.", 15,
     [("(i) Existing situation: long, narrow Wang Chhu valley city from Babesa/ Simtokha to Dechencholing (map), core area and satellite neighbourhoods, over 100,000 people, rapid migration, steep slopes, Expressway as spine, land use, services, existing digital base (mobile/ internet coverage, e-services)", 5),
      ("(ii) Issues: traffic congestion and parking, weak public transport, housing shortage/ high rents, water supply shortages, solid waste, drainage/ flooding, air quality, sprawl up slopes, unemployment, disaster risk, fragmented data across agencies, limited e-governance", 5),
      ("(iii) Opportunities (national digital drive/ digital ID, good mobile coverage, young educated population, hydropower/ clean energy, compact linear form for transit, structure plan revision) and constraints (topography, limited land, cost and funding, technical capacity, data privacy/ cyber security, digital divide, seismic risk)", 5)],
     """(i) Existing situation: Thimphu is a long, narrow city stretched along the Wang Chhu valley from Simtokha and Babesa in the south to Dechencholing and Pangri Zampa in the north (as the map shows), with a dense core area around Norzin Lam and neighbourhoods such as Motithang, Changangkha, Changzamtog, Olakha, Langjophakha and Taba spreading up the slopes. It has over 100,000 residents and grows through rural-urban migration. The Expressway and the river form a linear spine; land is scarce and steep; services include piped water, a sewerage network in parts, city buses and taxis; and mobile and internet coverage is good, with some online government services.
(ii) Issues: traffic congestion and shortage of parking in the core; limited, infrequent public transport; housing shortages and high rents; seasonal water shortages and leaks; solid waste collection and disposal problems; drainage and flash flooding; dust and vehicle air pollution; development creeping up hazardous slopes; youth unemployment; earthquake and landslide risk; and data that is scattered across agencies, so decisions are slow and services are not integrated.
(iii) Opportunities: strong national push for digital services, good mobile and fibre coverage, a young and educated population, clean hydropower for electric transport, a linear city form that suits a public transport corridor, and the revision of the structure plan. Constraints: steep topography and little flat land, high costs and limited funds, limited technical skills, data privacy and cyber-security risks, a digital divide for elderly and low-income residents, and seismic risk."""),
    ("b) Goal setting: (i) visioning or theme; (ii) planning principles to be adopted.", 10,
     [("(i) A clear vision/ theme developed with citizens and agencies, e.g. 'A smart, green and happy capital: technology serving GNH and its people'", 3),
      ("(ii) Principles: citizen-centred and inclusive (GNH), data-driven integrated management, sustainable/ low-carbon, resilient, efficient infrastructure and mobility, compact and walkable growth, open and transparent governance (e-governance), privacy and security by design, phased and affordable, protect culture and environment", 7)],
     """(i) Vision, prepared with residents, the Thromde, ministries and the private sector: "Thimphu - a smart, green and happy capital where technology serves people and Gross National Happiness." The theme is people first: technology is a tool to make the city liveable, efficient and resilient, not an end in itself.
(ii) Planning principles: citizen-centred and inclusive services that reach everyone (no digital divide); integrated, data-driven management - one shared city data platform used by all agencies; sustainable, low-carbon development using clean hydropower; resilience to earthquakes, floods and landslides through early warning; efficient infrastructure and mobility; compact, mixed-use and walkable growth along the valley spine; open, transparent and participatory e-governance; privacy and cyber security by design; phased, affordable projects with clear maintenance plans; and protecting Bhutanese culture, architecture and the natural setting."""),
    ("c) Plan proposals: lay out at least five strategies and use sketches to illustrate your ideas.", 25,
     [("At least five smart-city strategies explained (about 4 marks each), e.g.: smart mobility (bus rapid transit/ e-buses along the valley spine, real-time bus information, smart parking, adaptive traffic signals, walking/ cycling); smart utilities (water metering and leak detection, smart grid/ street lights); smart waste (sensor bins, route optimisation, recycling); integrated city operations/ data platform and e-governance (online permits, GIS land records, citizen app/ feedback); smart environment and disaster resilience (air quality sensors, flood and landslide early warning, CCTV/ emergency response); smart housing/ land use (compact transit-oriented nodes, digital building permits); digital literacy and inclusion", 20),
      ("Sketches: e.g. linear transit corridor with nodes on the valley map, street section with bus lane, sensors and footpath, city data platform diagram; plus phasing/ funding/ capacity notes", 5)],
     """(1) Smart mobility: a high-quality electric bus (or bus rapid transit) corridor along the valley from Babesa to Dechencholing with feeder buses to the slopes; real-time bus information through an app and stop displays; cashless fares; smart parking with sensors and dynamic pricing in the core; adaptive traffic signals; and continuous footpaths and cycle lanes. Sketch: the valley map with the transit spine and nodes, and a street section with a bus lane, cycle lane and shaded footpath.
(2) Smart water and energy: smart water meters, district metering and pressure sensors to find leaks and cut losses; real-time monitoring of reservoirs and treatment plants; LED street lights with sensors; and a smart grid with rooftop solar where suitable.
(3) Smart waste management: sensor-fitted bins that report when full, GPS-tracked trucks on optimised routes, waste segregation at source supported by an app, and recycling and composting centres.
(4) Integrated city operations centre and e-governance: one data platform joining traffic, utilities, CCTV and emergency services; GIS-based land and building records; online building permits, tax and service payments; and a citizen app for complaints and feedback, with open data and strong data protection. Sketch: a diagram of sensors and agencies feeding one platform.
(5) Smart environment and resilience: air quality and noise sensors; rain gauges and river-level sensors with flood and landslide early warning; earthquake-safe building checks; and emergency alert messages.
(6) Smart land use and housing: compact, mixed-use, transit-oriented nodes along the spine, affordable housing near transit, protecting slopes and green areas, using GIS and 3D models to test plans.
(7) Smart people: digital literacy programmes, public Wi-Fi in public spaces and help desks so elderly and low-income residents are included.
Implementation: phase pilots first (e.g. core area), partner with the private sector and development partners, train Thromde staff, set maintenance budgets and monitor indicators such as travel time, water losses and citizen satisfaction."""),
])
Q += case("urban2021", 2, T, C2, issues=DRAW, image="/papers/me/tech3-urban-2021-lhuentse-map.png", items=[
    ("a) Analysis: (i) study of the existing situation; (ii) identification of issues; (iii) opportunities and constraints.", 15,
     [("(i) Existing situation (from the map and context): small dzongkhag headquarters on steep terrain above the Kurichhu; Dzong, district court, NHDCL colonies, primary school, Royal Guest House on the upper area; Phalling town; higher secondary school and district hospital to the south; national highway to Mongar and road to Dungkar; large unsurveyed forest in the middle; mostly government employees, small trade, farming, weaving", 5),
      ("(ii) Issues: sluggish growth and out-migration to the west, few jobs/ private sector, small market, steep slopes and landslides, scattered settlement, limited flat land (forest), remoteness and long travel, weak services/ infrastructure, housing shortage or vacancy, limited tourism facilities", 5),
      ("(iii) Opportunities: ancestral home of the Wangchuck dynasty (Dungkar) and heritage/ pilgrimage tourism, Dzong, textile weaving (kishuthara), Kurichhu river, agriculture and horticulture, regional centre role, scenic landscape; constraints: topography, landslides/ seismic risk, unsurveyed forest/ land tenure, small population, distance and road access, limited funds", 5)],
     """(i) Existing situation: Lhuentse town is the small administrative headquarters of Lhuentse Dzongkhag in north-eastern Bhutan, reached by the national highway from Mongar along the Kurichhu valley. The map shows a scattered town on steep slopes: the Dzong on a ridge with the District Court, NHDCL colonies (old and new), the primary school and the Royal Guest House above it; Phalling town (the small commercial area) on the slope to the east; the higher secondary school, the BPC office and the district hospital in the south towards the road to Dungkar; and a large unsurveyed forest occupying the central area. The economy is mainly government employment, small shops, farming and traditional textile weaving.
(ii) Issues: very slow growth and out-migration of young people to western towns; few jobs and little private sector; a small market and weak demand; steep, landslide-prone slopes and little flat land; a scattered, disconnected settlement with long walking distances between the Dzong, Phalling town, schools and hospital; remoteness and long travel times; limited water, drainage, waste and recreation facilities; and limited tourist facilities.
(iii) Opportunities: the national heritage value as the ancestral home of the Wangchuck dynasty (Dungkar) and its lhakhangs and the Dzong - pilgrimage and cultural tourism; famous kishuthara weaving (e.g. Khoma); the Kurichhu river and scenic landscape for eco-tourism; agriculture and horticulture products; and a role as a service centre for surrounding gewogs. Constraints: steep topography, landslide and seismic risk, land in unsurveyed forest and tenure questions, a small population base, distance from markets and limited funding."""),
    ("b) Goal setting: (i) visioning or theme; (ii) planning principles to be adopted.", 10,
     [("(i) Vision/ theme developed with residents, dzongkhag, gewogs and business, e.g. 'Lhuentse - a vibrant heritage town and service hub for the north-east'", 3),
      ("(ii) Principles: balanced regional development/ growth centre, local economic development and jobs, heritage and cultural identity, sensitive development on slopes (minimal cut and fill, hazard avoidance), compact and connected town, quality services to attract people, environmental protection, community participation, phased/ realistic implementation", 7)],
     """(i) Vision, agreed with residents, the Dzongkhag administration, gewog leaders, businesses and youth: "Lhuentse - a vibrant heritage town and service hub for the north-east, where people find good jobs, services and a high quality of life close to home." Theme: heritage, weaving and nature-based growth.
(ii) Principles: balanced regional development - make Lhuentse a growth centre that serves its region; local economic development and jobs as the first goal; protect and celebrate heritage and cultural identity; build with the terrain - avoid hazardous slopes and minimise cut and fill; a compact, well-connected town that links its scattered parts; good-quality services (education, health, recreation, internet) so people want to stay; protect forests, rivers and farmland; community participation; and realistic, phased implementation within the available budget."""),
    ("c) Plan proposals: use sketches to illustrate your ideas.", 25,
     [("Relevant proposals explained (about 4 marks each, at least five), e.g.: land use/ structure plan consolidating a compact town core around Phalling and the Dzong with mixed use; heritage and tourism circuit (Dzong, Dungkar, lhakhangs, weaving centre) with homestays and visitor facilities; local economy - weaving/ textile centre and market, agro-processing, small industry, youth enterprise; connectivity - link roads, footpaths and stairways between Dzong, town, schools and hospital, bus services, better highway access; housing and infrastructure on suitable terrain (land pooling/ terraced platforms, water, drainage, waste, internet); public spaces and services; hazard management and forest protection; incentives to attract investment and residents", 20),
      ("Sketches: e.g. land use plan on the map, terraced development section, heritage/ tourism circuit; plus phasing and governance notes", 5)],
     """(1) Land use and structure: consolidate a compact town core around Phalling town and the Dzong area with mixed-use buildings (shops below, homes above), a small town square and market; keep the hazardous slopes and the central forest as protected green areas; and reserve suitable gentle land for future housing, institutions and small industry. Sketch: the map with the town core, growth areas and protected forest.
(2) Heritage and tourism: develop a heritage circuit linking the Dzong, Dungkar (the ancestral home of the Wangchuck dynasty), lhakhangs and weaving villages, with a visitor centre, signs, viewpoints, homestays, guides and small hotels; protect the setting of the Dzong with height and design controls.
(3) Local economy and jobs: a textile and weaving centre with a showroom, training and online sales of kishuthara; agro-processing and cold storage for local farm products; space for small workshops; and support for youth and women's enterprises.
(4) Connectivity: footpaths, stairways and short link roads joining the Dzong, Phalling town, the schools, the hospital and the colonies; a regular town bus or shuttle; improvements to the highway approach; and good mobile and broadband coverage so people can work and study online.
(5) Housing and infrastructure on suitable terrain: land pooling or planned terraces that follow the contours (minimal cut and fill, retaining structures and drainage); affordable rental housing for civil servants and young families; reliable water supply, drainage, sewage and solid waste systems. Sketch: section of stepped terraces on the slope.
(6) Services and public spaces: upgraded schools and the hospital as a regional referral point, a sports ground, park and community hall, and cultural events and festivals that bring life to the town.
(7) Hazard management and environment: avoid landslide zones, plant slopes, protect streams and the Kurichhu, and plan for earthquakes.
Implementation: a phased action plan, incentives for investors (land lease, tax breaks), coordination between the Dzongkhag, central agencies and the private sector, community participation, and monitoring of population, jobs and visitor numbers."""),
])
PATTERN = STANDARD
