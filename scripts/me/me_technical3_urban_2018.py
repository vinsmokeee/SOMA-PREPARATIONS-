"""ME Technical Paper III (Subject Specialisation Paper), Urban Planning, BCSE 2018 (exam 7 October 2018) - real paper
(PDF sent by the founder). Standard pattern, the same as the 2025 Urban Planning paper (the latest): 30 MCQs, 4 short
answers x 5, Case I or II x 50. The 2018 paper has this layout, so it is ADDED to the pattern.
Short answer 1 keeps its four printed parts (2 + 1 + 1 + 1). Case I (20 + 30) is unchanged; its 30-mark Q2 keeps its two
prompts as (i) and (ii).
Fixes: MCQ 4 'Thimphu Structure Plan 2002-2017' -> '2002-2027' (the plan period; short answer 3 of the same paper prints
2002-2027); MCQ 8 'in social order than physical terms' -> 'in social rather than physical terms'; MCQ 16 'German
Geographer Planner conceptualized' -> 'A German geographer conceptualised'.
Repeats (already in the bank; recorded as 2018 appearances, not loaded, not padded): MCQ 18 (first planner/ gridiron,
Hippodamus of Miletus = 2019 'The first known town planner, ______, introduced the principles of straight and wide
streets'), MCQ 21 (advocacy planning = 'Which one of the following planning model emphasizes that the role of the
planner ...'), MCQ 25 (FSI/ FAR definition = 'The formula to calculate FAR is:'), MCQ 28 (urban population share 2017 =
'The percentage of urban population of Bhutan in 2017 was:'), Case II Q1 (explain the principles of New Urbanism =
short answer 'List down five principles of New Urbanism.').
Re-layout of Case II so it still totals 50: Q1 dropped as a repeat; Q2 (relate the principles to a Bhutanese settlement)
15 -> 25 and Q3 (benefits of New Urbanism) 15 -> 25, with deeper key points.
So: 26 MCQs (23 real + 3 new), 4 short answers, Case I and Case II.
Replaced by new MCQs of the same kind (marked new): 3 ('community participation is often mistaken to mean' - the
intended key could not be confirmed; several options are defensible), 5 (date the Land Act of Bhutan 2007 was enacted:
the enacting clause gives 27 June 2007 (FAOLEX record LEX-FAOC155083) and it came into force on 1 January 2008, so none
of the options is clearly the enactment date), 29 (apex ministry for urban human settlement: the Ministry of Works and
Human Settlement was correct in 2018 but the Department of Human Settlement is now under the Ministry of Infrastructure
and Transport - out of date).
Similar topics already in the bank (kept, different questions): MCQ 4 (Thimphu Structure Plan author; the bank asks its
principles), MCQ 10 (Howard's 1898 title; the bank's 2019 question asks the later title), MCQ 11 and 14 (Perry's
neighbourhood: area and basis of size), MCQ 13 (master plan period; the bank asks the Structure Plan time horizon), MCQ 20
(urban sprawl, different definition), MCQ 27 (land pooling as the usual LAP technique), MCQ 30 (GLONASS; the bank asks
what GPS/GLONASS/Galileo are), short answer 1 (zoning, land use and DCR; the bank asks zoning and precincts), short answer 3
(Intelligent Urbanism principles as a short answer; the bank has only MCQs).
Facts checked on the web (2 Dec 2026): urban share 37.8% in PHCB 2017 (NSB, https://nsb.gov.bt/download/5990); Land Act
of Bhutan 2007 dates (FAOLEX https://faolex.fao.org/en/documents/LEX-FAOC155083/land-act-of-bhutan-2007-btn-2007);
Land Compensation Rates 2017 published by the Property Assessment and Valuation Agency, Ministry of Finance (UNEP LEAP
'land-compensation-rates-2017', https://leap.unep.org/en/countries/bt/national-legislation/land-compensation-rates-2017;
copy at https://www.nlcs.gov.bt/wp-content/uploads/2016/09/LCR2017.pdf); Department of Human Settlement under the Ministry
of Infrastructure and Transport (https://www.moit.gov.bt/en/departments/department-of-human-settlement/vision-mission/).
FLAGGED for an urban planner: short answer 4 (criteria for Class A/ Class B Thromdes - the exact thresholds in the Local
Government Act 2009/ Thromde Rules 2011 could not be read here; the model answer gives the criteria and indicative
figures that must be checked); MCQ 8 (Mumford's six stages, Eopolis to Necropolis - Mumford built on Geddes's ideas).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import json, os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1"
GROUP_TAG = "urban2018"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "urban-planning"
ADDS_TO_PAPER = True  # 2025 is the latest Urban Planning paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Urban Planning"

MCQ = json.dumps([
    {"n": 1, "stem": "A comprehensive long-range plan intended to guide the growth and development of a city is a", "opts": ["Master Plan", "Structure Plan", "Five Year Plan", "Detailed Development Plan"]},
    {"n": 2, "stem": "Ekistics is", "opts": ["the study of human relationships.", "the study of human behaviour.", "the science of human settlements.", "the science of sound."]},
    {"n": 4, "stem": "The Thimphu Structure Plan 2002-2027 was prepared by", "opts": ["Paul Rosenan", "Christopher Charles Benninger", "Antoni Rovira i Trias", "Jaime Lerner"]},
    {"n": 6, "stem": "The term 'Ekistics' was coined by", "opts": ["Le Corbusier", "Constantinos Doxiadis", "Lewis Mumford", "Lucio Costa"]},
    {"n": 7, "stem": "The Science of Human Settlements was brought out by", "opts": ["Thomas Paulose", "Patrick Geddes", "Le Corbusier", "Doxiadis"]},
    {"n": 8, "stem": "_________ suggested six stages of town development, from Eopolis to Necropolis, classifying towns in social rather than physical terms.", "opts": ["Lewis Mumford", "Patrick Geddes", "Griffith Taylor", "Christopher Alexander"]},
    {"n": 9, "stem": "The 'Finger Plan' was adopted for the extension of the city of", "opts": ["Copenhagen", "New Delhi", "Moscow", "Brasilia"]},
    {"n": 10, "stem": "Which of the following books did Ebenezer Howard publish in 1898?", "opts": ["Garden Cities of To-morrow", "To-morrow: A Peaceful Path to Real Reform", "Garden Suburb of London", "Model Garden Cities of To-morrow"]},
    {"n": 11, "stem": "According to Clarence Perry, the area of a neighbourhood will be around", "opts": ["860 acres", "660 acres", "360 acres", "160 acres"]},
    {"n": 12, "stem": "Mohenjo-daro represents the", "opts": ["Yellow River Valley Civilisation", "Nile Valley Civilisation", "Indus Valley Civilisation", "Tigris/ Euphrates River Valley Civilisation"]},
    {"n": 13, "stem": "The normal plan period of a city's Master Plan is", "opts": ["100 years", "50 years", "20 years", "5-10 years"]},
    {"n": 14, "stem": "The size of a neighbourhood revolves around the", "opts": ["population required to support an elementary school.", "number of adjacent industries.", "available agricultural land area.", "availability of open spaces."]},
    {"n": 15, "stem": "Chauncy Harris and Edward Ullman created an urban land use model in 1945 known as the", "opts": ["Classical Model", "Linear Model", "Multiple Nuclei Model", "Sector Model"]},
    {"n": 16, "stem": "A German geographer conceptualised which one of the following theories in 1933?", "opts": ["Sector Theory", "Multiple Nuclei Theory", "Neighbourhood Theory", "Central Place Theory"]},
    {"n": 17, "stem": "'Urbanism is a special concept which inherits within itself all the characters connected with urbanisation and the urban way of life.' This concept was given by", "opts": ["Max Weber", "Lewis Mumford", "Louis Wirth", "Manuel Castells"]},
    {"n": 19, "stem": "The phrase used to characterise development that meets the needs of the present generation without compromising the needs of future generations is", "opts": ["Advocacy Planning", "Agricultural Surplus", "Sustainable Development", "Sustainable Land Use Planning"]},
    {"n": 20, "stem": "A 20th-century problem arising from rapid urbanisation of the areas surrounding a city, which eats up the remaining adjacent rural open spaces, is", "opts": ["Advocacy Planning", "Urban Sprawl", "Sustainable Land Use Planning", "Greenbelt"]},
    {"n": 22, "stem": "The survey used to determine the amount of by-passable traffic is the", "opts": ["Volume Count Survey", "Moving-Observer Survey", "Origin-Destination Survey", "Frequency Patrol Survey"]},
    {"n": 23, "stem": "The use of different map symbols to represent spatial features is called", "opts": ["Cartography", "Symbolisation", "Spectroscopy", "Photogrammetry"]},
    {"n": 24, "stem": "The person assigned by the performing organisation to achieve the project objectives is called the", "opts": ["Functional Manager", "Operations Manager", "Project Manager", "Programme Manager"]},
    {"n": 26, "stem": "The Kingdom of Bhutan's Compensation Rate for Land, Structures, Cash Crops and Fruits - 2017 was prepared by the", "opts": ["National Land Commission Secretariat", "Ministry of Works and Human Settlement", "Property Assessment and Valuation Agency", "Ministry of Economic Affairs"]},
    {"n": 27, "stem": "Most of the Local Area Plans in Bhutan are prepared using the _______ technique rather than other planning tools.", "opts": ["Guided Land Development", "Land Pooling", "Land Acquisition", "Cash Payment in lieu of Land Contribution"]},
    {"n": 30, "stem": "The satellite navigation system developed by Russia as an alternative to GPS is", "opts": ["GLONASS", "GAGAN", "Galileo", "Leica"]},
])

KEY = {
    1: ("a", "A master plan is the comprehensive, long-range plan that guides the physical growth and development of a city."),
    2: ("c", "Ekistics is the science of human settlements."),
    4: ("b", "The Thimphu Structure Plan was prepared by Christopher Charles Benninger, based on his principles of Intelligent Urbanism."),
    6: ("b", "The Greek planner Constantinos Doxiadis coined the term Ekistics."),
    7: ("d", "Doxiadis set out Ekistics as the science of human settlements (book 'Ekistics: An Introduction to the Science of Human Settlements', 1968)."),
    8: ("a", "Lewis Mumford ('The Culture of Cities', 1938) described six stages: Eopolis, Polis, Metropolis, Megalopolis, Tyrannopolis and Necropolis."),
    9: ("a", "Copenhagen's 1947 Finger Plan directs growth along rail 'fingers' with green wedges between them."),
    10: ("b", "In 1898 Howard published 'To-morrow: A Peaceful Path to Real Reform'; it was reissued in 1902 as 'Garden Cities of To-morrow'."),
    11: ("d", "Perry's neighbourhood unit covers about 160 acres (a quarter-mile walking radius)."),
    12: ("c", "Mohenjo-daro was a major city of the Indus Valley (Harappan) Civilisation."),
    13: ("c", "A master plan normally looks about 20 years ahead (reviewed at intervals)."),
    14: ("a", "Perry sized the neighbourhood unit by the population needed to support one elementary school."),
    15: ("c", "Harris and Ullman proposed the Multiple Nuclei Model in 1945."),
    16: ("d", "Walter Christaller published Central Place Theory in 1933."),
    17: ("c", "Louis Wirth, 'Urbanism as a Way of Life' (1938)."),
    19: ("c", "This is the Brundtland Report (1987) definition of sustainable development."),
    20: ("b", "Urban sprawl is the low-density outward spread of a city that consumes surrounding rural and open land."),
    22: ("c", "An origin-destination survey shows where trips start and end, so through (by-passable) traffic can be estimated."),
    23: ("b", "Symbolisation is the choice and use of map symbols to represent spatial features (a part of cartography)."),
    24: ("c", "The project manager is the person assigned by the performing organisation to lead the team that achieves the project objectives."),
    26: ("c", "The Land Compensation Rates 2017 were issued by the Property Assessment and Valuation Agency (PAVA), Ministry of Finance."),
    27: ("b", "Land pooling is the main land mobilisation tool used for Local Area Plans in Bhutan."),
    30: ("a", "GLONASS is Russia's global navigation satellite system."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T)
for q in Q:
    if q["key"] == "M8": q["issues"] = ["Mumford set out the six stages in 'The Culture of Cities' (1938), building on Patrick Geddes's ideas: an urban planner should confirm the key."]
Q += [
    new_mcq(1, T, "In Sherry Arnstein's 'Ladder of Citizen Participation' (1969), the highest rung, where citizens hold real decision-making power, is", ["Manipulation", "Consultation", "Placation", "Citizen control"], "d",
            "The ladder rises from non-participation (manipulation, therapy) through tokenism (informing, consultation, placation) to citizen power (partnership, delegated power, citizen control)."),
    new_mcq(2, T, "Under the Land Act of Bhutan 2007, the body responsible for administering land, including the registration of land ownership in the Thram, is the", ["Department of Local Governance", "National Land Commission", "Ministry of Home Affairs", "Royal Audit Authority"], "b",
            "The Land Act 2007 sets up the National Land Commission (with its Secretariat) to administer land and maintain the Thram."),
    new_mcq(3, T, "Since the civil service restructuring of 2022-2023, the Department of Human Settlement, which leads human settlement planning in Bhutan, falls under the", ["Ministry of Infrastructure and Transport", "Ministry of Home Affairs", "Ministry of Energy and Natural Resources", "Ministry of Finance"], "a",
            "The former Ministry of Works and Human Settlement was merged into the Ministry of Infrastructure and Transport, which now houses the Department of Human Settlement."),
]

Q += [
    saq(1, T, """Answer the following on zoning and development control.
a) What is zoning and why is it important? Explain with examples. (2 marks)
b) How is zoning different from land use? (1 mark)
c) What is a Development Control Regulation (DCR) and why is it required? (1 mark)
d) What is the difference between the Bhutan Building Rules and a DCR? (1 mark)""",
        [("a) Zoning: legal division of a town into zones/ precincts with rules on permitted uses, density, height, coverage, setbacks; important to separate incompatible uses, protect health/ safety/ environment, guide infrastructure and orderly growth; example (e.g. industrial zone away from housing, heritage/ green precinct, core/ urban village precincts)", 2),
         ("b) Land use is the actual (or planned) activity on land; zoning is the legal instrument/ regulation that controls which uses and what intensity are allowed", 1),
         ("c) DCR: legal rules attached to a plan controlling plot-level development (use, FAR, coverage, height, setbacks, parking, plot size); required to implement the plan, ensure safety, light/ air, infrastructure capacity and character", 1),
         ("d) Building Rules/ Regulation: national, mainly building-level (structure, safety, permits, design standards) for all buildings; DCR: area/ plan-specific rules for land use and bulk in a particular town or LAP", 1)],
        """a) Zoning is the legal division of a town or planning area into zones (in Bhutan often called precincts), each with its own rules on the uses allowed and on the intensity of development - density, floor area ratio, ground coverage, height and setbacks. It is important because it keeps incompatible uses apart (e.g. a polluting workshop or industrial estate away from houses and schools), protects health, safety and the environment (no building on flood plains or steep, unstable slopes; river buffers), protects heritage and character (e.g. a heritage precinct around a dzong), and allows roads, water and sewerage to be planned for the expected density. Examples: an industrial zone at the edge of town; an urban core precinct with higher density and mixed uses; an environmental/ green precinct along a river where building is not allowed.
b) Land use is what the land is actually used for (or planned to be used for) - housing, commerce, agriculture, forest. Zoning is the legal tool that says which uses, and how much building, are permitted in each area. A land use map describes; zoning regulates.
c) A Development Control Regulation is the set of legally binding rules that comes with a structure plan or local area plan and controls development on each plot: permitted uses, minimum plot size, FAR, coverage, number of floors/ height, setbacks, parking, architectural and environmental requirements. It is required so that the plan is actually carried out, development stays within the capacity of infrastructure, buildings get light, air and fire access, and the town keeps its intended form.
d) The Bhutan Building Rules (now the Bhutan Building Regulation) apply nationally and deal mainly with individual buildings: the permit process, structural safety, design and construction standards and traditional architecture. A DCR is specific to a town or planning area and deals with land use and the amount and form of development on each plot under that plan. The building rules say how to build safely; the DCR says what and how much may be built where."""),
    saq(2, T, "Explain what an Intelligent Transport System (ITS) is. Discuss the need for such systems in the context of Bhutan's urban centres.",
        [("Definition: application of ICT (sensors, cameras, GPS, communication, data, software) to transport to manage traffic and improve safety, efficiency and information", 1.5), ("Examples: adaptive traffic signals, CCTV/ incident detection, real-time bus tracking and passenger information, e-ticketing/ smart cards, electronic parking guidance/ payment, speed and red-light enforcement, travel apps", 1.5), ("Need in Bhutan: rapid vehicle growth and congestion in Thimphu/ Phuentsholing on narrow valley roads with little room to widen; parking shortage; road safety; make city bus attractive; emergency response; data for planning; low-carbon goals - manage demand instead of building roads", 2)],
        """An Intelligent Transport System is the use of information and communication technology - sensors, cameras, GPS, wireless communication, data centres and software - in transport, so that traffic and public transport can be monitored and managed in real time and travellers get accurate information. The aim is to make the existing roads safer, more efficient and less polluting without always building new ones.
Examples: adaptive or coordinated traffic signals; CCTV and incident detection; real-time location of city buses with arrival times on displays or phone apps; electronic ticketing and smart cards; parking guidance and electronic parking payment; automatic speed and red-light enforcement; journey planners; emergency vehicle priority.
Need in Bhutan's urban centres: the number of vehicles has grown much faster than the road network, and towns such as Thimphu and Phuentsholing lie in narrow valleys where roads cannot easily be widened, so peak-hour congestion and parking shortages keep getting worse. ITS helps by managing the existing roads better (signals, parking guidance, enforcement), making the city bus reliable and attractive (tracking, apps, cashless fares), improving road safety and emergency response, and giving planners traffic data for decisions. It also supports Bhutan's carbon-neutral commitment by cutting idling and encouraging public transport, and it fits the country's digital initiatives. Limits to plan for: cost, maintenance skills, power and network reliability, and data privacy."""),
    saq(3, T, "The Thimphu Structure Plan 2002-2027 was prepared using the principles of Intelligent Urbanism. Define Intelligent Urbanism and give four of its principles.",
        [("Definition: a set of principles/ planning approach (Christopher Benninger) for balanced, sustainable, humane urban growth, integrating nature, tradition, technology, people and institutions, used for the Thimphu Structure Plan", 1), ("Any four principles, each named and briefly explained: balance with nature; balance with tradition; appropriate technology; conviviality; efficiency; human scale; opportunity matrix; regional integration; balanced movement; institutional integrity", 4)],
        """Intelligent Urbanism is a set of ten planning principles, set out by the architect-planner Christopher Charles Benninger, for guiding urban growth so that it is balanced, sustainable and humane - in harmony with nature and local culture, efficient in its use of land, energy and infrastructure, and run by accountable institutions. It was applied in the Thimphu Structure Plan.
Four principles (any four of the ten):
1. A balance with nature - protect fragile ecosystems such as river banks, forests and steep slopes; build in suitable areas only.
2. A balance with tradition - respect cultural heritage, sacred sites and traditional architecture and integrate them into new development.
3. Conviviality - create public spaces at every scale (courtyards, streets, plazas, parks) where people can meet and community life can grow.
4. Human scale - walkable streets and buildings sized for people, not cars.
Others: appropriate technology; efficiency; an opportunity matrix (access to jobs, education, health and services for all); regional integration (the city as part of its region); balanced movement (walking, cycling and public transport integrated with roads); institutional integrity (good governance, transparent rules, participation)."""),
    saq(4, T, "According to the Local Government Act 2009 of Bhutan, what are the criteria for the establishment of a Class A Thromde or a Class B Thromde in the country?",
        [("Criteria considered (Act/ Thromde Rules): population size; population density; area; share of the population engaged in non-primary (non-agricultural) economic activities; economic viability - revenue to meet the costs of services/ operations", 2.5), ("Class A (Dzongkhag/ Thromde with own elected Thromde Tshogde; e.g. Thimphu, Phuentsholing, Gelephu, Samdrup Jongkhar): meets the higher thresholds, e.g. population over about 10,000, density around 1,000 persons/ km2 or more, at least 50% non-primary livelihoods, financially self-reliant", 1.5), ("Class B/ Yenlag (smaller towns): lower thresholds; administered by the Dzongkhag (or Gewog) with a Thuemi in the Dzongkhag Tshogdu; declared by Parliament on Government recommendation", 1)],
        """The Local Government Act 2009 (with the Thromde Rules 2011 made under it) sets the criteria that the Government considers before a town is declared a Thromde (since the 2014 amendment, Parliament declares a Thromde on the Government's recommendation). The criteria are:
1. Population - the size of the resident population.
2. Population density - persons per square kilometre.
3. Area - the size of the area to be covered.
4. Economic base - the share of the population that depends on non-primary (non-agricultural) economic activities such as trade, services and industry.
5. Economic viability - the ability to raise enough revenue (taxes, fees, rents) to meet the cost of running the Thromde and its services.
Class A Thromde: a larger urban centre that meets the higher thresholds - indicatively a population of more than about 10,000, a density of around 1,000 persons per square kilometre or more, at least half of the residents in non-primary occupations, and financial self-reliance. It has its own elected Thromde Tshogde headed by a Thrompon (e.g. Thimphu, Phuentsholing, Gelephu and Samdrup Jongkhar).
Class B (Dzongkhag/ Yenlag) Thromde: a smaller town that meets lower thresholds of population, density and area and is not yet financially self-reliant; it is administered by the Dzongkhag (or the Gewog) and is represented by an elected Thuemi in the Dzongkhag Tshogdu.
(The exact numbers should be quoted from the Act and the Thromde Rules 2011.)""",
        issues=["Bhutan-specific law: the exact criteria and thresholds for Class A and Class B Thromdes in the Local Government Act 2009 and the Thromde Rules 2011 could not be read here; an urban planner must check the key points and model answer."]),
]

C1 = """Case I
Answer the following on urban planning practice and the Master Plan."""
C2 = """Case II
New Urbanism is a planning and development approach based on principles developed to offer alternatives to the sprawling, single-use, low-density patterns typical of post-World War II development, which have been shown to inflict negative economic, health and environmental impacts on communities. It is the most important planning movement of this century and is about creating a better future for all of us."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("Q1. 'Urban planning' is considered a multidisciplinary field. Discuss in detail the different professionals who should be part of an urban planning exercise, explaining the ways in which they can contribute to the process.", 20,
       [("Urban planner (team lead): vision, land use, coordination, plan and regulations, participation", 3), ("Architect/ urban designer: built form, public spaces, heritage and traditional architecture, design codes", 2.5), ("Engineers - civil/ transport/ water and sanitation/ electrical: roads, traffic, water supply, drainage, sewerage, solid waste, power; geotechnical/ structural safety", 3.5), ("Surveyor/ GIS expert/ land administrator: topographic and cadastral survey, mapping, land records, land pooling/ acquisition", 2.5), ("Environmental scientist/ geologist/ hydrologist/ disaster risk expert: hazards (landslide, flood, seismic), EIA, buffers, ecology", 2.5), ("Economist/ financial and real estate expert; sociologist/ community development; lawyer; public health and others (landscape architect, heritage/ culture expert)", 4), ("Explains how they work together (integrated team, stages of plan making, stakeholder roles)", 2)],
       """Urban planning deals at the same time with land, people, the economy, the environment, infrastructure and the law, so no single profession can do it. A good planning team includes:
1. Urban planner - leads and coordinates the exercise: studies the existing situation, forecasts population and land needs, prepares the vision, land use plan, zoning and development control regulations, and runs public consultation.
2. Architect and urban designer - shape the three-dimensional form of the town: street character, public spaces, building heights and massing, heritage and traditional architecture, design guidelines.
3. Engineers - civil and transport engineers plan the road hierarchy, junctions, parking, public transport and pedestrian networks; water and sanitation engineers plan water supply, drainage, storm water, sewerage and solid waste; electrical engineers plan power and street lighting; geotechnical and structural engineers assess slope stability and building safety.
4. Surveyor, GIS specialist and land administrator - prepare topographic and cadastral maps, keep land records, analyse data in GIS and carry out land pooling or acquisition with the land authority.
5. Environmental scientist, geologist, hydrologist and disaster risk expert - map hazards (landslides, floods, GLOFs, earthquakes), sensitive areas, river buffers and forests; carry out environmental assessment.
6. Economist and financial expert - study the economic base, employment and land markets, estimate costs and revenue, and plan how the plan will be financed (taxes, land value capture, reserve plots).
7. Sociologist/ community development specialist - assesses social needs, housing, vulnerable groups and displacement; organises participation so that residents' voices shape the plan.
8. Lawyer/ legal expert - makes sure the plan and its regulations follow the Land Act, Local Government Act and other laws, and are enforceable.
9. Others: landscape architect (parks, green networks), public health specialist, heritage and culture experts, and the local government and utility agencies who will implement the plan.
These professionals work as one integrated team at every stage - surveys, analysis, options, the draft plan, consultation, approval and implementation - so that the plan is technically sound, affordable, legal, socially acceptable and environmentally safe."""),
    it("""Q2. Answer the following on the Master Plan.
(i) What is a Master Plan, and why is it required (what are its objectives)?
(ii) Briefly outline the methodology used in the preparation of a Master Plan, using flowcharts or sketches.""", 30,
       [("(i) Definition: comprehensive, long-range (about 20 years), legally approved plan for the physical development of a whole city - land use, transport, infrastructure, services, environment - with phasing and regulations", 4), ("(i) Objectives/ need: guide orderly growth and avoid sprawl; efficient land use and separation of incompatible uses; plan infrastructure and services ahead; protect environment/ heritage/ hazard areas; provide housing, jobs, open space; coordinate agencies and investment; legal basis for development control", 6), ("(ii) Steps: decision/ objectives and study area; surveys and data collection (physical, demographic, economic, land use, transport, infrastructure, environment, hazards)", 5), ("(ii) Analysis and projections (population, employment, land and infrastructure needs; issues; SWOT); vision, goals and alternative concepts; stakeholder consultation", 5), ("(ii) Draft plan: land use/ zoning, transport, infrastructure, social facilities, environment; DCR; phasing, costing and financing; public objections, revision and approval; implementation, monitoring and periodic review", 6), ("(ii) Clear flowchart/ sketch showing the sequence and feedback", 4)],
       """(i) A Master Plan is a comprehensive, long-range plan - usually for about 20 years - that sets out how a whole city should grow and develop. It is legally approved and shows the proposed land use (residential, commercial, industrial, institutional, green and open areas), the road and transport network, water, sewerage, drainage, power and solid waste systems, social facilities (schools, hospitals, markets, parks), areas to be protected, the phasing of development and the regulations that control it.
It is required to:
- guide orderly, planned growth and prevent haphazard development and sprawl;
- use scarce land efficiently and separate incompatible uses;
- plan roads, utilities and services ahead of demand and coordinate investment by different agencies;
- protect the natural environment, heritage, farmland and hazard-prone areas;
- provide enough land for housing, jobs, recreation and community facilities;
- give a legal basis for development control, land pooling and acquisition, and a clear framework for private investors;
- improve the quality of life, health and safety of residents.
(ii) Methodology:
1. Preliminary stage - decide to prepare the plan, define the planning area, objectives and time horizon; form the team.
2. Surveys and data collection - base maps (topographic, cadastral, satellite/ GIS); physical features, geology and hazards; existing land use and buildings; population and households; economy and employment; housing; traffic and transport; water, sewerage, drainage, power, solid waste; social facilities; environment and heritage; land ownership.
3. Analysis - identify problems, potentials and constraints (SWOT); land suitability; projections of population, employment, housing, land and infrastructure needs for the plan period.
4. Goals and alternatives - set the vision and goals with stakeholders; prepare and evaluate alternative growth concepts; choose the preferred one.
5. Draft Master Plan - land use and zoning plan; transport plan; infrastructure plans; social facilities and open space; environmental and heritage protection; development control regulations; phasing, cost estimates and financing.
6. Public consultation - publish the draft, invite objections and suggestions, hold hearings, revise.
7. Approval and notification by the competent authority.
8. Implementation, monitoring and review - local area plans, projects and development control; monitor progress and review the plan every five years or so.
Flowchart: Objectives and study area -> Surveys and data collection -> Analysis and projections -> Vision, goals, alternative concepts -> Draft Master Plan (land use, transport, infrastructure, DCR, phasing, finance) -> Public consultation and revision -> Approval -> Implementation (LAPs, projects) -> Monitoring and review (feedback to surveys/ analysis)."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("""Q1. Relate the principles of New Urbanism to an existing urban settlement in Bhutan.
(i) Choose a settlement and describe how far it already follows the principles.
(ii) Show where it departs from them and what should be done.""", 25,
       [("Settlement named and described (e.g. Thimphu core, Paro, Phuentsholing, Gelephu, a satellite town or LAP)", 3), ("(i) Principles already present, with local evidence: walkability/ compact core (Norzin Lam), mixed use (shops below, housing above), traditional architecture and character, civic spaces (clock tower square, dzong, chortens), connectivity of street grid in core", 9), ("(ii) Departures, with evidence: car dependence and parking, sprawl along valley/ highways, single-use or low-density fringe, poor footpaths/ slopes, limited public transport, loss of green space and paddy land, affordability", 7), ("(ii) Proposals linked to principles: pedestrian streets and footpaths, mixed-use compact LAPs/ urban villages, transit (bus, TOD), quality public space, housing diversity/ affordability, green and river corridors, design codes for traditional character", 6)],
       """Example settlement: Thimphu (the same method can be used for Paro, Phuentsholing or Gelephu).
(i) Principles already followed:
- Walkability and a compact core: the central area around Norzin Lam, the Clock Tower Square and the main market has short blocks, shops opening onto the street, and most daily needs within a 5-10 minute walk; parts of Norzin Lam have been made pedestrian-friendly.
- Mixed use: buildings typically have shops and offices on the ground floor and flats above, so people live, work and shop in the same area.
- Traditional architecture and quality design: the Bhutanese architectural guidelines keep a strong local character (painted windows, roofs, cornices) and the dzong, chortens and monasteries are civic landmarks.
- Civic and public space: the Clock Tower Square, the Centenary Farmers' Market, the riverside parks and the Changlimithang ground serve as gathering places.
- Planned urban villages: the Thimphu Structure Plan divides the valley into urban villages, each meant to have its own centre, which matches the New Urbanism idea of complete neighbourhoods.
(ii) Departures and remedies:
- Car dependence: vehicles have grown rapidly; streets are congested and much space is given to parking; footpaths are discontinuous and many areas are steep. Remedy: continuous, safe footpaths and stairways, more pedestrian streets, frequent city buses, parking management.
- Sprawl and single use: growth spreads along the valley and the expressway, with low-density housing on the fringe and loss of paddy fields and forest. Remedy: compact, mixed-use local area plans and urban village centres, protection of green belts and river corridors, infill of vacant plots.
- Housing affordability and diversity: rents are high and housing types are limited. Remedy: a mix of housing types and prices in each neighbourhood, affordable/ public housing.
- Public transport: weak links between neighbourhoods. Remedy: transit-oriented nodes along the main corridor.
- Design quality: some new blocks ignore the street and slope. Remedy: form-based design codes that keep human scale and traditional character.
Applying these principles would make Thimphu more walkable, liveable and sustainable."""),
    it("Q2. Mention and explain the benefits of New Urbanism, with examples.", 25,
       [("Social benefits: walkable, complete neighbourhoods; sense of community and safety ('eyes on the street'); access for the young, elderly, poor and people without cars; housing diversity and mixed incomes", 6), ("Health benefits: more walking/ cycling, less obesity and chronic disease, cleaner air, fewer road crashes", 4), ("Economic benefits: higher property values and business activity, lower infrastructure cost per person, lower household transport costs, efficient use of land and public money, tourism/ local business", 6), ("Environmental benefits: less sprawl and land consumption, protection of farmland/ forests, fewer car trips and lower emissions/ energy use, green infrastructure", 6), ("Examples/ relevance (e.g. Seaside, Celebration, Poundbury, Thimphu urban villages) and balanced note on limits", 3)],
       """Social benefits:
- Complete, walkable neighbourhoods put homes, shops, schools, clinics and parks within a short walk, so children, the elderly, people with disabilities and people without cars can reach daily needs independently.
- Front porches, active ground floors and lively streets create a sense of community and natural surveillance ('eyes on the street'), making places safer.
- A mix of housing types and prices brings different incomes and ages together and improves affordability.
Health benefits:
- More walking and cycling as part of daily life reduces obesity, heart disease and diabetes; fewer car trips mean cleaner air and fewer road crashes.
Economic benefits:
- Compact development uses roads, pipes and services more efficiently, lowering infrastructure cost per person for local governments.
- Households spend less on cars and fuel.
- Walkable, attractive places attract shoppers, businesses and tourists and command higher property values and tax revenue; small local businesses thrive on street life.
Environmental benefits:
- Less sprawl means less loss of farmland, forest and watersheds.
- Fewer and shorter car trips reduce fuel use, greenhouse gas emissions and noise.
- Compact form allows green networks, parks and efficient district services.
Examples: Seaside (Florida) and Kentlands (Maryland) in the USA and Poundbury in England are well-known New Urbanist towns; in Bhutan the urban village concept of the Thimphu Structure Plan and the emphasis on walkable, mixed-use local area plans reflect the same ideas.
Limits to keep in mind: new projects can become expensive (gentrification) if affordable housing is not built in, and the benefits depend on good public transport and real mixed use, not just traditional-looking design."""),
], issues=["Case II Q1 (explain the principles of New Urbanism, 20 marks) was dropped as a repeat; Q2 and Q3 were re-marked 15 -> 25 each so the case still totals 50."])

PATTERN = STANDARD
