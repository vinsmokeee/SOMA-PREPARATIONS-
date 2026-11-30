"""ME Technical Paper III (Subject Specialisation Paper), Urban Planning, BCSE 2023 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2025 Urban Planning paper (the latest), so it is ADDED to the pattern.
Figure from the paper: MCQ 12 (road network map; red = secondary per the legend).
Repeats (already in the bank from 2024/2025; recorded as 2023 appearances, replaced by new MCQs): MCQs 2, 3, 6, 7, 8, 10,
14, 16, 21, 26, 27, 28, 29, 30; short answer 4 a) (land mobilisation techniques) - short answer 4 is a new question
built on its part b) (Garden Cities). MCQs 11, 12, 17 and 19 are kept: same style as earlier questions but different values.
Replaced by new MCQs (marked new): 1, 5, 11, 13, 18, 23, 24, 25 (Bhutan policy wording/ standards values that could not be
confirmed), 9 (the figure shows three buildings, so 'the building' is ambiguous).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Urban Planning): BCSE 2023, batch 1"
GROUP_TAG = "urban2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "urban-planning"
ADDS_TO_PAPER = True  # 2025 is the latest Urban Planning paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, Urban Planning", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Urban Planning"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]

MCQ = r"""[
{
"n": 1,
"stem": "The Vision of the National Human Settlement Policy of Bhutan is",
"opts": [
"development of live-able human settlements.",
"promote different types of settlements.",
"promote affordable housing for all.",
"promote different tiers of spatial planning."
]
},
{
"n": 2,
"stem": "As per the Bhutan Building Regulation 2018, the maximum allowable floor in rural areas is",
"opts": [
"One",
"Two",
"Three",
"Four"
]
},
{
"n": 3,
"stem": "The agency mandated to formulate policies related to housing and function as a Tenancy Authority in Bhutan is the",
"opts": [
"National Housing Development Corporation Limited.",
"Department of Human Settlement.",
"Tenancy unit under each Local Government.",
"National Pension and Provident Fund."
]
},
{
"n": 4,
"stem": "The distance between the plot boundary and building or the distance between the buildings is called",
"opts": [
"Coverage",
"Setback",
"Plinth",
"Floor Area Ratio"
]
},
{
"n": 5,
"stem": "According to the Building Code of Bhutan 2018, the travel distance to the fire exit on each floor in residential buildings should not exceed",
"opts": [
"30 metres",
"45 metres",
"22.5 metres",
"25.5 metres"
]
},
{
"n": 6,
"stem": "The formula for calculating the Indicative Contribution Ratio (ICR) for land pooling is",
"opts": [
"ICR = Infrastructure requirement (IR) +Area of proposed Reserve Plots (ARP) ×100 Area of Contributing Land (ACL)",
"ICR = Infrastructure requirement (IR) + Area of Contributing Land (ACL) ×100 Area of proposed Reserve Plots (ARP)",
"ICR = Area of proposed Reserve Plots (ARP) + Area of Contributing Land (ACL) ×100 Infrastructure requirement (IR)",
"d) ICR = Area of Contributing Land (ACL) - Area of proposed Reserve Plots (ARP) ×100 Infrastructure requirement (IR)"
]
},
{
"n": 7,
"stem": "Under the Spatial Planning Framework, the tiers of spatial plans in Bhutan as per hierarchy are",
"opts": [
"Regional Spatial Plan; National Spatial Plan; Valley Development Plan; and Local Area Plan.",
"Action Area Plan; Structure Plan; Local Area Plan; and National Spatial Plan.",
"National Spatial Plan; Regional Spatial Plan; Local Spatial Plan; and Action Area Plan.",
"National Spatial Plan; Structure Plan; Regional Spatial Plan; and Local Area Plan."
]
},
{
"n": 8,
"stem": "The time horizon for a Structure Plan for implementation and review is",
"opts": [
"30 years and 10 years.",
"20 years, and 10 years.",
"20 years and 5 years.",
"25 years and 5 years."
]
},
{
"n": 9,
"stem": "The FAR and coverage for the building in the figure below will be",
"opts": [
"1 and 25%",
"1 and 50 %",
"1 and 100%",
"1 and 200%"
]
},
{
"n": 10,
"stem": "Buffers of water courses, natural drainage and other sensitive areas shall be categorized as",
"opts": [
"Zones",
"Precincts",
"Overlays",
"Setback"
]
},
{
"n": 11,
"stem": "As per the Spatial Planning Standards 2017 of Bhutan, the population density 300-500 pph is considered as",
"opts": [
"Very high",
"Low",
"Medium",
"High"
]
},
{
"n": 12,
"stem": "In the figure below, the road network in red is classified as",
"opts": [
"Tertiary road",
"Primary road",
"Secondary road",
"Access road"
]
},
{
"n": 13,
"stem": "The minimum distance between development areas and landfill sites as per the Spatial Planning Standards 2017 for Bhutan is",
"opts": [
"2000 m",
"1000 m",
"1500 m",
"1250 m"
]
},
{
"n": 14,
"stem": "The founder of the Garden City Movement is",
"opts": [
"Edward Bellamy",
"Ebenezer Howard",
"Henry George",
"Raymond Unwin"
]
},
{
"n": 15,
"stem": "Who is the author of the seminal book “Towards a New Architecture” where the house is proclaimed as a “machine for living in”?",
"opts": [
"Ann Rand",
"Le Corbusier",
"Jonathan F.P.Rose",
"Ebenezer Howard"
]
},
{
"n": 16,
"stem": "The formula to calculate FAR is",
"opts": [
"Total lot size/ Gross Floor Area",
"Gross Floor Area/Total lot size",
"Total lot size X Gross Floor area",
"Total Plinth Area x Gross Floor Area"
]
},
{
"n": 17,
"stem": "What would be the FAR for a plot measuring 20 mx 25 m, has two floors measuring 10 mx10 m each and no restriction on coverage?",
"opts": [
"1",
"0.5",
"0.4",
"1.5"
]
},
{
"n": 18,
"stem": "The Vision for the National Housing Policy of Bhutan is",
"opts": [
"increased availability of affordable, safe and decent housing.",
"brining about community vitality.",
"enhanced human dignity through safe and affordable housing for all citizens.",
"enhance livability"
]
},
{
"n": 19,
"stem": "“A balance with nature” is a principle of which of the following urban planning theory?",
"opts": [
"Smart Growth",
"Intelligent Urbanism",
"Eco City Model",
"New Urbanism"
]
},
{
"n": 20,
"stem": "Type of urban development that maximizes the amount of residential, business and leisure space within walking distance of public transport is known as",
"opts": [
"Walkability",
"Human Scale",
"Compact cities",
"Transit Oriented Development"
]
},
{
"n": 21,
"stem": "Traditional Neighborhood Development (TND) means being able to walk somewhere within",
"opts": [
"30 minutes",
"45 minutes",
"15 minutes",
"10 minutes"
]
},
{
"n": 22,
"stem": "The Thimphu Structure Plan 2004 was based on the principles of",
"opts": [
"Smart Growth",
"Intelligent Urbanism",
"Eco City Model",
"New Urbanism"
]
},
{
"n": 23,
"stem": "The vision of the Comprehensive National Development Plan for Bhutan 2030 is",
"opts": [
"promote economic development.",
"promote resilient cities.",
"promote regionally balanced development and reduction of disparity between urban and rural areas.",
"promote affordable housing."
]
},
{
"n": 24,
"stem": "The letter N in the GREENIST objective of the Comprehensive National Development Plan for Bhutan 2030 stands for",
"opts": [
"Network society for regional development.",
"Network society for enhanced connectivity.",
"Network society for smart growth.",
"Network society for integrated communication."
]
},
{
"n": 25,
"stem": "The National Capital Region for Bhutan is",
"opts": [
"Thimphu-Paro-Haa",
"Thimphu-Paro-Chhukha",
"Thimphu-Chhukha-Samtse",
"Thimphu-Paro-Wangdue/Punakha"
]
},
{
"n": 26,
"stem": "For the National Land Use Plan for Bhutan, for an urban area the",
"opts": [
"population in primary industry should be less than 50%.",
"population in primary industry should be more than 50%.",
"population in primary industry should be less than 25%.",
"population in primary industry should be more than 25%."
]
},
{
"n": 27,
"stem": "The total land area of Bhutan is",
"opts": [
"37,500 sq.km",
"38,394 sq.km",
"38,485 sq.km",
"37,252 sq.km"
]
},
{
"n": 28,
"stem": "The percentage of urban population of Bhutan in 2017 was",
"opts": [
"42%",
"35.7%",
"37.8%",
"3.9%"
]
},
{
"n": 29,
"stem": "In Bhutan, the maximum limit of land pooling is",
"opts": [
"28%",
"32%",
"25%",
"30%"
]
},
{
"n": 30,
"stem": "Gentrification is a process of urban development in which",
"opts": [
"a city neighborhood changes from low to high value.",
"a neighborhood's residents are often displaced.",
"there will be rising rents and living costs.",
"All of the above."
]
}
]"""
FIX = {12: {"image": "/papers/me/tech3-urban-2023-roads.png"},
       15: {"opts": ["Ayn Rand", "Le Corbusier", "Jonathan F.P. Rose", "Ebenezer Howard"]}}
KEY = {
    4: ("b", "Setback: distance from plot boundary to building (or between buildings)."), 12: ("c", "The legend shows red lines as secondary roads."),
    15: ("b", "Le Corbusier, 'Vers une architecture' (1923)."), 17: ("c", "FAR = total floor area/ plot area = (100 + 100)/500 = 0.4."),
    19: ("b", "'A balance with nature' is the first principle of Intelligent Urbanism (Benninger)."), 20: ("d", "Transit-Oriented Development."),
    22: ("b", "The Thimphu Structure Plan (2002-2027) was based on the principles of Intelligent Urbanism."),
}
T = TOPIC
NEW = [
    ("Mixed-use development in urban planning means", ["combining residential, commercial and other compatible uses in the same building or area", "keeping each land use in a separate zone", "building only high-rise housing", "developing only industrial estates"], "a", "Mixed use brings homes, shops, offices and services close together, reducing travel."),
    ("The '15-minute city' concept aims for residents to reach", ["most daily needs within a 15-minute walk or cycle", "the national capital within 15 minutes", "the airport within 15 minutes by car", "work within 15 minutes by bus only"], "a", "Proposed by Carlos Moreno: proximity of daily services."),
    ("A green belt around a city is mainly intended to", ["contain urban sprawl and protect open land", "increase building heights", "provide land for industry", "reduce road widths"], "a", "Green belts restrict outward growth and keep countryside open."),
    ("The urban heat island effect is mainly caused by", ["replacing vegetation with heat-absorbing hard surfaces and buildings", "too many trees", "high rainfall", "low building density"], "a", "Paved and built surfaces absorb and re-radiate heat; less evapotranspiration."),
    ("Inclusionary zoning requires developers to", ["include a share of affordable housing units in new projects", "build only luxury housing", "exclude commercial uses", "leave all plots vacant"], "a", "It links new development to affordable housing provision."),
    ("A brownfield site is", ["previously developed land, sometimes contaminated, available for reuse", "undeveloped farmland", "a protected forest", "a newly reclaimed river bed"], "a", "Redeveloping brownfields reduces pressure on greenfield land."),
    ("Urban sprawl is characterised by", ["low-density, car-dependent outward expansion of the city", "compact, walkable growth", "high-rise infill", "planned satellite towns only"], "a", "Sprawl consumes land and increases infrastructure costs and travel."),
    ("Gross residential density differs from net density because it also includes", ["roads, open spaces and community facilities within the area", "only the building plots", "only the built floor area", "only commercial plots"], "a", "Net density counts residential plots only; gross includes roads and shared land."),
    ("A conurbation is", ["a continuous urban area formed when several towns grow together", "a single village", "a protected heritage zone", "a farm cluster"], "a", "Example: towns merging along a corridor."),
    ("In a road hierarchy, the road type designed to carry the largest traffic volume over long distances is the", ["arterial (primary) road", "access road", "cul-de-sac", "footpath"], "a", "Arterials move through-traffic; local roads give access to plots."),
    ("Ian McHarg's 'Design with Nature' (1969) is known for", ["the map overlay method of land suitability analysis", "the Garden City", "the Radiant City", "the neighbourhood unit"], "a", "McHarg overlaid environmental layers to find suitable land: a forerunner of GIS analysis."),
    ("Water Sensitive Urban Design (WSUD) mainly aims to", ["manage stormwater close to its source and integrate the water cycle into urban design", "pipe all runoff away as fast as possible", "pave all open spaces", "increase water consumption"], "a", "Swales, rain gardens, harvesting and permeable paving reduce runoff and reuse water."),
    ("A plot of 500 m² with a maximum ground coverage of 40% can have a building footprint of at most", ["100 m²", "200 m²", "300 m²", "400 m²"], "b", "40% × 500 = 200 m²."),
    ("If the permitted FAR on a 400 m² plot is 1.5, the maximum total built-up floor area is", ["267 m²", "400 m²", "600 m²", "1,500 m²"], "c", "1.5 × 400 = 600 m²."),
    ("A town of 10,000 people grows at 2% per year (compound). Its population after two years is about", ["10,200", "10,400", "10,404", "12,000"], "c", "10,000 × 1.02² = 10,404."),
    ("Place-making in urban design focuses on", ["creating public spaces that people use and value, with community involvement", "maximising car parking", "building gated estates", "removing street trees"], "a", "People-centred public spaces strengthen community identity."),
    ("Urban regeneration refers to", ["improving run-down urban areas economically, socially and physically", "building new towns on farmland", "demolishing all old buildings", "zoning land for agriculture"], "a", "Regeneration revitalises declining areas, ideally with existing communities."),
    ("Informal settlements are typically characterised by", ["lack of secure tenure and inadequate basic services", "high-value planned housing", "strict building permits", "large private gardens"], "a", "Upgrading programmes provide tenure security and services."),
    ("The CIAM 'Athens Charter' (1933) promoted cities organised around separated functions of", ["dwelling, work, recreation and circulation", "religion and trade only", "agriculture only", "defence and administration"], "a", "Functional zoning (Le Corbusier/ CIAM) later criticised for car-dependence."),
    ("A cul-de-sac is", ["a dead-end street with a turning area", "a ring road", "a pedestrian bridge", "a highway interchange"], "a", "Cul-de-sacs reduce through-traffic but can lower connectivity."),
    ("A smart city mainly uses", ["digital technology and data to improve urban services and management", "only more roads", "only manual record keeping", "no public participation"], "a", "ICT, sensors and data for transport, utilities and governance."),
    ("Infill development means", ["building on vacant or under-used plots within an existing built-up area", "developing land outside the urban boundary", "filling rivers with soil", "building only on slopes above 45°"], "a", "Infill uses existing infrastructure and limits sprawl."),
    ("The main purpose of a land use plan is to", ["allocate land for different uses to guide orderly development", "fix property prices", "design individual houses", "collect taxes"], "a", "It guides where housing, commerce, industry, open space and infrastructure go."),
]
Q = mcqs(MCQ, KEY, T, fix=FIX) + [new_mcq(i + 1, T, s, o, a, e) for i, (s, o, a, e) in enumerate(NEW)] + [
    saq(1, T, "List down five principles of New Urbanism. (5 marks)",
        [("Five principles (1 each): walkability, connectivity (grid streets), mixed use and diversity, mixed housing, quality architecture and urban design, traditional neighbourhood structure (centre and edge), increased density, green/ smart transportation, sustainability, quality of life", 5)],
        "Any five: (1) walkability - most daily needs within a 5-10 minute walk, pedestrian-friendly streets; (2) connectivity - an interconnected street grid that disperses traffic; (3) mixed use and diversity - shops, offices, homes and services together; (4) mixed housing - a range of types, sizes and prices; (5) quality architecture and urban design with human scale and attractive public spaces; (6) traditional neighbourhood structure with a discernible centre and edge; (7) increased density near centres; (8) smart transportation - transit links and walking/ cycling; (9) sustainability; (10) quality of life."),
    saq(2, T, """a) List down four factors contributing to rural-urban migration in Bhutan. (2 marks)
b) Do you think building height should be restricted in Bhutan? Justify your answer. (3 marks)""",
        [("a) Any four (0.5 each): employment opportunities, better education, health and services in towns, higher incomes, farm labour shortage/ human-wildlife conflict/ low farm returns, modern lifestyle/ youth aspirations, small and fragmented landholdings", 2),
         ("b) Reasoned stand with justification - e.g. yes: preserve skyline/ cultural landscape, seismic risk (zone IV-V), slope stability, infrastructure/ fire-fighting capacity, human scale; or balanced: allow higher in designated nodes to curb sprawl", 3)],
        """a) Better job opportunities and higher incomes in towns; access to better schools, colleges and health services; low farm incomes, labour shortages, human-wildlife conflict and small, fragmented landholdings in villages; and young people's aspirations for a modern urban lifestyle (also family reunification and government postings).
b) Yes, with planned flexibility: Bhutan lies in a high seismic zone, towns are on steep slopes with limited fire-fighting and rescue capacity, tall buildings would dominate the traditional cultural landscape and skyline (dzongs, lhakhangs), strain water, sewer and road infrastructure, and reduce sunlight on narrow streets. However, completely low heights cause sprawl onto farmland and forests, so moderate increases can be allowed in designated urban nodes with good infrastructure, following structural safety and design guidelines."""),
    saq(3, T, "List down five ways to improve the process of urban planning in Bhutan. (5 marks)",
        [("Five ways (1 each): meaningful public participation, enacting a Spatial Planning Act/ clear legal basis, coordination among agencies (integrated planning), data/ GIS-based evidence and monitoring, capacity building of planners, phased implementation with financing, regular plan review, enforcement of regulations, transparency", 5)],
        "(1) A clear legal basis - adopt and implement a Spatial Planning Act so plans are binding and consistent; (2) meaningful public participation from the start, not only at approval; (3) better coordination between ministries, thromdes, dzongkhags and utility agencies to integrate land use, transport and infrastructure; (4) evidence-based planning using up-to-date GIS data, population projections and monitoring indicators; (5) linking plans to budgets and phased implementation, with regular review and strict, transparent enforcement of rules; also capacity building of planners and local governments."),
    dict(saq(4, T, """a) What do you understand by the concept of Garden Cities? (2 marks)
b) List three key features of Ebenezer Howard's Garden City model. (3 marks)""",
        [("a) Ebenezer Howard (1898, 'To-morrow'): planned self-contained towns combining advantages of town and country, surrounded by green belts, to relieve overcrowded industrial cities", 2),
         ("b) Any three: limited population (~32,000) on ~6,000 acres with central town of 1,000 acres; concentric plan with central park/ civic buildings and radial boulevards; permanent green/ agricultural belt; community ownership of land (land value capture); balanced jobs and housing; satellite cluster linked by rail ('social city')", 3)],
        """a) The Garden City, proposed by Ebenezer Howard in 1898 ('To-morrow: A Peaceful Path to Real Reform'), is a planned, self-contained town of limited size that combines the advantages of town (jobs, services, culture) and country (fresh air, nature), surrounded by a permanent green belt, as an alternative to overcrowded industrial cities.
b) A limited population of about 32,000 on about 6,000 acres; a concentric plan with a central garden and civic buildings, radial boulevards and a 'Grand Avenue' park; a permanent agricultural/ green belt around the town; community ownership of land so rising land values benefit residents; balanced industry, housing and services; and a cluster of garden cities linked by rail to a central city (the 'social city'). Examples: Letchworth and Welwyn Garden City."""), real=False, new=True),
]
C1 = """CASE I
Thimphu Thromde has been facing issues of storm water management for years now. In addition, many areas in the Thromde lack adequate drinking water supply. You have been recruited as the lead Planner to come up with an implementable plan to address the above-mentioned issues. Using Water Sensitive Urban Design (WSUD) or Low Impact Development (LID) concept, prepare a proposal to address the problems for both storm water management and drinking water supply."""
C2 = """CASE II
Bajo town is considered as a bad example of urban planning even though it has all the necessary elements of a livable town such as roads, open spaces, mixed uses and so on. You have been asked to review the plan and come up with strategies to improve the image of the town. Describe some of the strategies/interventions you would propose."""
Q += case("urban2023", 1, T, C1, issues=DRAW, items=[
    ("1. Analyses: study of existing scenario; identification of issues; and SWOT analysis.", 15,
     [("Existing scenario: Thimphu's growth, topography (steep slopes, Wang Chhu valley), monsoon rainfall, impervious surfaces, drains and culverts, water sources (streams/ springs), supply network, demand vs supply, losses", 5), ("Issues: flash flooding, blocked drains (solid waste), erosion/ landslides, water shortages in dry season/ peak, intermittent supply, non-revenue water, drying springs, pollution", 5),
      ("SWOT: strengths (abundant rainfall, rivers, forests), weaknesses (old network, impervious cover, limited storage), opportunities (WSUD, rainwater harvesting, green spaces, Structure Plan revision, funding), threats (climate change extremes, rapid urbanisation, landslides)", 5)],
     "Existing scenario: Thimphu (about 115,000 people) lies in the narrow Wang Chhu valley with steep side slopes; monsoon rains are intense; rapid construction has increased impervious surfaces; drains and culverts are often undersized or blocked by waste; drinking water comes from streams and springs in the catchments (e.g. Dodena, Chamgang, Jungshina) and the river, with treatment plants and a network that has high losses and intermittent supply in some zones. Issues: localised flooding and drain overflow in heavy rain, erosion and slope failures, sediment and garbage in drains and rivers; water shortages in the dry season and in upper/ newly developed areas, high non-revenue water, drying springs and catchment degradation. SWOT - Strengths: high rainfall, rivers and forested catchments, existing plans and agencies; Weaknesses: ageing pipes, limited storage, fragmented management, impervious development; Opportunities: WSUD/ LID, rainwater harvesting, green spaces and wetlands, the revised Thimphu Structure Plan, climate finance; Threats: climate-driven extreme rain and drought, rapid unplanned growth, landslides and pollution."),
    ("2. Visioning exercise and planning principles to be adopted.", 10,
     [("Vision statement (e.g. 'a water-sensitive, resilient Thimphu where every drop is valued') developed with stakeholders", 3), ("Principles: treat stormwater as a resource, manage runoff at source, mimic natural hydrology, integrated water cycle management, protect catchments/ riparian buffers, multifunctional green-blue infrastructure, community participation, climate resilience, equity in supply", 7)],
     "Vision (developed through stakeholder workshops with residents, Thromde, NEC and water agencies): 'A water-sensitive and resilient Thimphu where rainwater is managed as a resource, every household has safe and reliable drinking water, and green-blue spaces make the city liveable.' Principles: manage stormwater close to where it falls and slow it down; mimic natural hydrology and keep streams and wetlands; treat rainwater and stormwater as resources (harvest, infiltrate, reuse); integrated management of water supply, stormwater and wastewater; protect source catchments and riparian buffers; multifunctional green-blue infrastructure that also provides parks and habitats; design for climate resilience; equitable and efficient water use; and community participation and maintenance."),
    ("3. Proposals to address the problems. Lay out at least five strategies with simple sketches to illustrate your ideas.", 25,
     [("At least five strategies with sketches: rooftop rainwater harvesting (mandatory for new buildings), rain gardens/ bioswales along roads, permeable paving in parking/ footpaths, detention/ retention ponds and constructed wetlands in parks, protection/ restoration of stream buffers and catchment forests, green roofs, stepped terraces/ check dams on slopes", 15),
      ("Drinking water: catchment protection, reducing leakage/ NRW (metering, zoning), storage reservoirs, recharge of springs, greywater reuse, demand management/ tariffs", 6), ("Implementation: regulations/ incentives, phasing, costs, maintenance, community awareness, monitoring", 4)],
     "Strategies (each with a simple sketch): (1) Mandatory rooftop rainwater harvesting with storage tanks for new and large buildings, used for toilets, gardens and as emergency supply, with overflow to soakpits. (2) Bioswales and rain gardens along roads and in medians that slow, filter and infiltrate runoff. (3) Permeable paving for parking lots, footpaths and plazas. (4) Detention and retention ponds/ constructed wetlands in parks and open spaces (e.g. along the Wang Chhu and its tributaries) that store peak flows and clean water. (5) Restoration and protection of stream corridors and riparian buffers, with check dams and vegetated terraces on slopes to reduce erosion. (6) Green roofs on public buildings. Drinking water: protect and reforest source catchments and recharge springs; reduce non-revenue water through district metering, leak detection and pipe replacement; add storage reservoirs and new sources; promote greywater reuse and water-efficient fittings with fair tariffs. Implementation: update building rules and the Structure Plan to require WSUD, provide incentives, phase works (pilot neighbourhood first), estimate costs and funding, assign maintenance responsibilities, run public awareness and monitor flooding and supply indicators."),
])
Q += case("urban2023", 2, T, C2, issues=DRAW, items=[
    ("1. Analyses: study of existing scenario; identification of issues; and SWOT analysis.", 15,
     [("Existing scenario: Bajo (Wangdue) - new town relocated after old Wangdue town, planned layout, roads, open spaces, mixed uses, hydropower-driven growth, climate (hot, windy)", 5), ("Issues: poor image/ identity - monotonous blocks, weak street life and public realm, under-used open spaces, car-dominated wide roads, lack of trees/ shade, incomplete plots and vacant buildings, poor architecture/ maintenance, weak connection to river and landscape", 5),
      ("SWOT: strengths (planned infrastructure, land, river setting, location on highway), weaknesses (bland design, low vibrancy), opportunities (tourism, hydropower-linked economy, green spaces, events), threats (outmigration, poor maintenance, unplanned additions, wind/ heat)", 5)],
     "Existing scenario: Bajo is a new planned town in Wangdue Phodrang that grew with the Punatsangchhu hydropower projects and replaced the old Wangdue bazaar; it has a grid of wide roads, plots with mixed uses, designated open spaces, a riverside setting and a warm, windy climate. Issues: weak identity and image - repetitive, bland building blocks; poor public realm with under-used or unfinished open spaces; wide car-dominated roads with little shade, trees or seating; inactive frontages and vacant plots; poor building maintenance and signage; weak links to the river and landscape; limited community and cultural focal points. SWOT - Strengths: planned infrastructure, available land, river and valley setting, highway location; Weaknesses: monotonous design, low street life; Opportunities: tourism linked to Wangdue Dzong and Punakha, hydropower-driven economy, landscaping, festivals and markets; Threats: decline after hydropower construction ends, poor maintenance, unplanned changes, harsh wind and heat."),
    ("2. Visioning exercise and planning principles to be adopted.", 10,
     [("Vision with stakeholders (e.g. 'a vibrant, green riverside town with Bhutanese character')", 3), ("Principles: place-making and identity, human scale/ walkability, active frontages and mixed use, green-blue infrastructure, local architecture/ cultural expression, community participation, climate-responsive design, economic vitality", 7)],
     "Vision (from workshops with residents, businesses, the Dzongkhag and planners): 'Bajo - a vibrant, green and walkable riverside town that expresses Bhutanese character and welcomes residents and visitors.' Principles: place-making and a clear identity; walkability and human scale; active ground floors and mixed uses; green-blue network linking the river and open spaces; climate-responsive design (shade, wind shelter); expression of local architecture and culture; community participation and stewardship; and support for the local economy and tourism."),
    ("3. Proposals to address the problems. Lay out at least five strategies with simple sketches to illustrate your ideas.", 25,
     [("At least five strategies with sketches: street redesign (narrower carriageway, wide shaded footpaths, trees, seating), activate central square/ market and open spaces (events, kiosks), riverside promenade and parks, façade improvement and design guidelines (Bhutanese elements, colours, signage), landmarks/ gateways and public art, infill of vacant plots/ incentives, pedestrian links and cycle paths, community facilities", 18),
      ("Implementation: phasing, partnerships (Dzongkhag, businesses, residents), funding, maintenance, monitoring", 7)],
     "Strategies (with sketches): (1) Street redesign - narrow the carriageway, widen footpaths, plant shade trees, add seating, lighting and pedestrian crossings to make the main streets walkable. (2) Activate a central town square and market with kiosks, weekend markets and cultural events, so the town has a heart. (3) Riverside promenade and linear park along the Punatsang Chhu linking open spaces, with play areas and viewpoints. (4) Façade and signage guidelines - traditional cornices, rabsel, colours and uniform signboards; a façade-improvement grant for owners. (5) Gateways, landmarks and public art (chorten, prayer wheel plaza, murals) to give a memorable image. (6) Infill of vacant plots and incentives for active ground-floor uses (cafés, shops). (7) Wind- and sun-sensitive landscaping and shelters. Implementation: phased action plan, partnership between the Dzongkhag, business community and residents, budget and possible public-private funding, a maintenance plan, and monitoring of footfall and satisfaction."),
])
PATTERN = STANDARD
