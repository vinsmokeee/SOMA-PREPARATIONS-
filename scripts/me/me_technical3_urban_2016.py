"""ME Technical Paper III (Subject Specialisation Paper), Urban Planning, BCSE 2016 (exam 2 October 2016) - real paper
(PDF sent by the founder). Standard pattern, the same as the 2025 Urban Planning paper (the latest): 30 MCQs, 4 short
answers x 5, Case I or II x 50. The 2016 paper already has this layout and these marks (Case 1: 15 + 15 + 20; Case 2:
5 + 5 + 20 + 20), so it is ADDED to the pattern with no re-marking. Case parts a), b), c), d) become Q1, Q2, Q3, Q4.
Fixes: MCQ 4 'Lee Curbusier' -> 'Le Corbusier'; MCQ 23 'is currently constructing ... least applicable at the moment'
-> 'In 2016 ... was constructing ... least applicable to this project' (the paper is from 2016); short answer 1 a)
'neighbour shopping area' -> 'neighbourhood shopping area'; Case 2 'Thsongdu'/ 'buidings' -> 'Tshongdu'/ 'buildings'.
Repeats (already in the bank; recorded as 2016 appearances, not loaded, not padded): MCQ 2 (Thimphu Structure Plan based
on Intelligent Urbanism = 'The Thimphu Structure Plan 2004 was based on the principles of'), MCQ 5 (major cause of
urbanisation in Bhutan, rural-urban migration = 'Which factor is mostly attributed to the growth of urban population in
Bhutan?'), MCQ 6 (LAPs mostly by land pooling = 2018 'Most of the Local Area Plans in Bhutan are prepared using the ___
technique'), MCQ 9 (Garden City by Ebenezer Howard = 'The founder of the Garden City Movement is:'), MCQ 14
(neighbourhood unit by Clarence Perry = 'Clarence Perry is best known for the concept of the'), short answer 2 (what is
a DCR and why is it required = 2018 short answer 1 c)).
So: 25 MCQs (16 real + 9 new), 3 short answers, Case 1 and Case 2.
Replaced by new MCQs of the same kind (marked new): 3 (types of towns approved by Parliament in 2010 - could not be
confirmed; the 2010 Thromde delimitation order and later Dzongkhag/ Yenlag Thromde declarations do not match the
options cleanly), 7 and 12 (True/ False items with only two options; the latest layout and the builder need four
options; 7 is also ambiguous - New Urbanism dates only from the 1980s-1990s), 10 (three kinds of roads in Bhutan's urban
road standards - the Department of Roads classification found lists national highways, Dzongkhag, Thromde, farm and
access roads; 'primary, secondary, tertiary' urban roads could not be confirmed), 11 (lift rule of the Bhutan Building
Rules 2002 - out of date, replaced by the Bhutan Building Regulation 2018), 13 (which new Dzongkhag town was limited to
two-storey traditional buildings without external plaster - could not be confirmed), 18 (year traditional architecture
became mandatory - the sources found give a 1998 royal decree, which is not among the options), 19 (first female urban
planner of Bhutan - a personal fact that could not be confirmed), 21 (20% commercial share allowed in mixed-use
residential buildings - the rule could not be confirmed and may have changed).
Kept, with similar topics already in the bank (different questions): MCQ 4 (Le Corbusier and Chandigarh; the bank asks
his books/ Radiant City), MCQ 8 (urban share in the 2005 census; the bank asks 2017), MCQ 27 (aims of urban renewal; the
bank asks the definition), MCQ 30 (which is NOT a cause of rural-urban migration; the bank has a short answer on the
factors), Case 2 (urban renewal of Paro Tshongdu town; the bank's 'Paro Valley Plan' case is a valley-wide plan).
Figure: Case 2 'Paro Local Area Plan Layout' (page 8 of the paper) -> /papers/me/tech3-urban-2016-paro-layout.png (labels
read: Existing Municipal Office, Fuel Station, Road to Museum, Central Plaza with Amphitheatre, Proposed Municipal Office,
Open Space, Children's Park, Weekly Market, Paro Chhu, Existing RBP compound, paddy fields). The paper's photographs
(pages 9-10: bird's-eye views of Paro Tshongdu, the central plaza with a Manidungkhor and amphitheatre, streetscapes with
modern and traditional buildings) are stock/ Google images and are not reproduced; the case text describes them.
Facts checked on the web (2 Dec 2026): urban share 30.9% in PHCB 2005 (NSB projections report, https://nsb.gov.bt/download/5990
and Habitat III Bhutan profile https://habitat3.org/the-new-urban-agenda/preparatory-process/national-participation/bhutan/);
Changlimithang Stadium refurbished 2007-2008 for the Fifth King's coronation and the centenary (Wikipedia
'Changlimithang Stadium', https://en.wikipedia.org/wiki/Changlimithang_Stadium); Changjiji described as a 700-unit
low-cost housing complex (The Bhutanese, 'Changjiji low cost housing complex', https://thebhutanese.bt/?p=28110; NHDCL
figures later give 724 units incl. 48 commercial); traditional architecture by 1998 royal decree (Wikipedia
'Architecture of Bhutan', https://en.wikipedia.org/wiki/Architecture_of_Bhutan); road classes (Department of Roads,
'Guidelines on Road Classification System', https://pt.slideshare.net/BhimUpadhyaya/bhutan-road-guidelines); Paro
Tshongdu two-storey restriction since the first layout (BBS, https://www.bbs.bt/news/?p=99062).
FLAGGED for an urban planner: MCQ 20 (Changjiji, about 700 units - the 43-acre figure could not be confirmed), MCQ 22
(Norzin Lam renewal 'due to economic pressure' - the paper's intended key), short answer 1 (land acquisition process
under the Land Act 2007 and approval of a layout plan - Bhutan-specific procedure; the model answer must be checked
against the current Land Act/ Land Rules and Thromde procedures).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import json, os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1"
GROUP_TAG = "urban2016"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "urban-planning"
ADDS_TO_PAPER = True  # 2025 is the latest Urban Planning paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2016 Main Examination, Technical Paper III, Urban Planning", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Urban Planning"

MCQ = json.dumps([
    {"n": 1, "stem": "The Thromde Act of 2007 set out the prerequisites for declaring Thromdes and the functions and responsibilities of the Thromde Tshogde. Which of the following statements is correct?", "opts": ["It was revised in 2015.", "It is repealed by the Local Government Act of 2009.", "It is replaced by the Land Pooling Rules 2009.", "It is repealed by the Land Act 2007."]},
    {"n": 4, "stem": "Le Corbusier planned the city of", "opts": ["Singapore", "Colombo", "Thimphu", "Chandigarh"]},
    {"n": 8, "stem": "The urban population of Bhutan as per the Population and Housing Census of Bhutan 2005 was", "opts": ["21%", "31%", "50%", "15%"]},
    {"n": 15, "stem": "The first Five Year Plan of Bhutan, which influenced urbanisation and urban development, was started in", "opts": ["1981", "1971", "1961", "1958"]},
    {"n": 16, "stem": "There is a shortage of residential housing in Thimphu for the ________ group.", "opts": ["low income and middle income", "high income", "expert", "None of the above."]},
    {"n": 17, "stem": "The majority of housing finance in Bhutan is provided by", "opts": ["the Finance Ministry", "Financial Institutions", "Personal Finance", "the National Pension and Provident Fund"]},
    {"n": 20, "stem": "The Changjiji Government housing complex in Thimphu has been developed on a 43-acre acquired land that has _______ units (approximately), with a theatre, football and futsal stadium, primary school and a recreational park.", "opts": ["700", "600", "500", "400"]},
    {"n": 22, "stem": "Norzin Lam of Thimphu has gone through an informal renewal phase due to", "opts": ["modernisation of family members of owners.", "pressure from the financial institutions to take loans from them.", "political pressure.", "economic pressure."]},
    {"n": 23, "stem": "In 2016 Thimphu Thromde was constructing a roadside footpath from Babesa to Changlimithang. Which of the following statements is the least applicable to this project?", "opts": ["Constructing an environment-friendly tram line.", "Minimise vehicular and pedestrian conflict.", "Encourage walkers and joggers.", "Reduce the environmental impact in the urban environment."]},
    {"n": 24, "stem": "Changlimithang stadium in Thimphu was redeveloped to", "opts": ["host the SAARC Summit.", "celebrate the Coronation of His Majesty the 5th King of Bhutan.", "host the Asian Cup football.", "celebrate the admission of Bhutan to the United Nations."]},
    {"n": 25, "stem": "The Thromde Tshogde is chaired by", "opts": ["the Executive Secretary", "the Cabinet Secretary", "the Thrompon", "the MoWHS Secretary"]},
    {"n": 26, "stem": "Local area plans are prepared by the urban planning team for discussion with the public in", "opts": ["closed-door meetings.", "the Office of the Executive Secretary.", "the Office of Dasho Dzongdag.", "open consultation meetings."]},
    {"n": 27, "stem": "Urban renewal programmes are initiated by local governments to", "opts": ["improve the physical infrastructure and revive the vibrancy of the area.", "respond to the pressure from the residents of the area.", "increase the property tax.", "promote a uniform size and colour of the buildings."]},
    {"n": 28, "stem": "Construction of buildings around Tashichhodzong is not permitted in order to", "opts": ["retain the sanctity of the national icon.", "reduce the entrance of vehicular traffic.", "reduce the cost of land in the vicinity.", "allow the people to participate in the annual Tshechu."]},
    {"n": 29, "stem": "Bhutanese are migrating to economically active areas mostly from", "opts": ["the Western region", "the Southern region", "the Central region", "the Eastern region"]},
    {"n": 30, "stem": "Which of the following is NOT a significant cause of rural-urban migration in Bhutan?", "opts": ["High income in the urban areas.", "Lack of modern employment in the rural areas.", "Harsh working conditions in the rural areas.", "Low-interest housing loans in the urban areas."]},
])

KEY = {
    1: ("b", "The Local Government Act of Bhutan 2009 repealed the Thromde Act 2007 (and the DYT and GYT Chathrims) and now governs Thromdes."),
    4: ("d", "Le Corbusier prepared the master plan of Chandigarh, the capital of Punjab and Haryana, in the early 1950s."),
    8: ("b", "The 2005 census counted about 30.9% (about 31%) of the population in urban areas; the 2017 census gave 37.8%."),
    15: ("c", "Bhutan's planned development began with the First Five Year Plan in 1961."),
    16: ("a", "Market rents in Thimphu are high; the shortage of affordable housing affects low- and middle-income households, which public housing (NHDCL) targets."),
    17: ("b", "Most housing loans come from financial institutions (banks and other lenders); personal savings and government funding play a smaller role."),
    20: ("a", "Changjiji is described as a roughly 700-unit low-cost housing complex (NHDCL later counted 724 units, including 48 commercial)."),
    22: ("d", "Rising land values and rents in the town centre (economic pressure) drove owners to rebuild or convert old buildings along Norzin Lam."),
    23: ("a", "A footpath separates pedestrians from vehicles, encourages walking and jogging and lowers environmental impact; it has nothing to do with a tram line."),
    24: ("b", "Changlimithang was rebuilt in 2007-2008 for the Coronation of the Fifth King and the centenary of the monarchy (November 2008)."),
    25: ("c", "Under the Local Government Act 2009 the elected Thrompon heads the Thromde and chairs the Thromde Tshogde."),
    26: ("d", "Draft local area plans are presented to landowners and residents in open public consultation meetings."),
    27: ("a", "Urban renewal aims to upgrade the infrastructure and built fabric of a run-down area and bring back its vitality."),
    28: ("a", "Tashichhodzong is a national icon (seat of government and the Central Monk Body); a no-build zone around it keeps its sanctity and setting."),
    29: ("d", "The eastern Dzongkhags (e.g. Trashigang, Mongar, Pemagatshel) have the largest net out-migration, mainly to Thimphu and other western towns."),
    30: ("d", "Higher urban incomes, lack of modern jobs and hard rural work push and pull people to towns; low-interest housing loans are not a significant cause."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T)
for q in Q:
    if q["key"] == "M20": q["issues"] = ["The about-700-unit figure is from The Bhutanese ('Changjiji low cost housing complex', https://thebhutanese.bt/?p=28110); NHDCL later counts 724 units. The 43-acre figure could not be confirmed: an urban planner should check."]
    if q["key"] == "M22": q["issues"] = ["Paper's intended key (economic pressure: rising land values and rents); an urban planner should confirm."]
Q += [
    new_mcq(1, T, "Under the Local Government Act of Bhutan 2009 (as amended in 2014), a Thromde is declared by", ["the Dzongkhag Tshogdu", "Parliament, on the recommendation of the Government", "the Ministry of Home Affairs alone", "the Thromde Tshogde itself"], "b",
            "The amended Act gives Parliament the power to declare (and change) Thromdes on the Government's recommendation."),
    new_mcq(2, T, "Which of the following is a core principle of New Urbanism?", ["Walkable, mixed-use neighbourhoods with a range of housing types", "Strict separation of residential, commercial and industrial uses", "Low-density, car-oriented suburbs with cul-de-sacs", "High-rise towers set far apart in large open spaces"], "a",
            "New Urbanism (Congress for the New Urbanism, 1993) promotes compact, walkable, mixed-use neighbourhoods with diverse housing and good public spaces, as an alternative to sprawl."),
    new_mcq(3, T, "Under an urban zoning plan, a local government mainly", ["plans only the national system of open spaces", "divides the town into zones with rules on permitted uses and the intensity of building", "fixes the price of land in each area", "decides who may own land in the town"], "b",
            "Zoning divides a planning area into zones (precincts) and sets, for each, the permitted uses, density, height, coverage and setbacks."),
    new_mcq(4, T, "Speed humps, raised crossings, kerb extensions and narrowed carriageways on residential streets are measures of", ["traffic calming", "tidal-flow lanes", "ramp metering", "grade separation"], "a",
            "Traffic calming uses physical design to slow vehicles and make local streets safer for pedestrians and residents."),
    new_mcq(5, T, "In the Bhutan Building Regulation 2018, which body grants a building permit for a building within a Thromde?", ["The Thromde (municipal authority)", "The Royal Audit Authority", "The National Land Commission", "The Ministry of Finance"], "a",
            "Building permits within a Thromde are issued by the Thromde as the competent authority; in rural areas the Dzongkhag/ Gewog issue them."),
    new_mcq(6, T, "In Paro Tshongdu town, owners of the traditional two-storey buildings were not allowed to replace them with taller buildings because the restriction", ["was set in the first layout plan to keep the town's traditional character", "was required by the airport's flight path", "came from the Land Pooling Rules", "was imposed by the financial institutions"], "a",
            "The two-storey restriction on Tshongdu's traditional row buildings has applied since the town's first layout plan to protect its traditional streetscape (BBS report, https://www.bbs.bt/news/?p=99062)."),
    new_mcq(7, T, "Bhutanese traditional architectural features (painted wooden frontages, rabsel windows, sloping roofs) are required for new buildings in Bhutan mainly to", ["reduce construction costs", "preserve the country's cultural identity and visual character", "increase the floor area of buildings", "meet the requirements of financial institutions"], "b",
            "Traditional architecture is mandated (royal decree of 1998; now in the building regulations and architectural guidelines) to keep Bhutan's distinct cultural identity."),
    new_mcq(8, T, "The term 'smart growth' in urban planning mainly refers to", ["unlimited expansion of the city along highways", "compact, walkable, mixed-use development that makes use of existing infrastructure and protects open land", "building only high-tech industries in a town", "allowing growth only in the central business district"], "b",
            "Smart growth concentrates growth in compact, walkable, transit-served, mixed-use places and protects farmland and open space."),
    new_mcq(9, T, "Mixed-use zoning in a residential area typically allows", ["only single-family houses", "compatible non-residential uses such as shops and offices alongside housing, within set limits", "any use the owner wishes, without limits", "industries and warehouses next to housing"], "b",
            "Mixed-use zoning permits compatible uses (e.g. shops on the ground floor, housing above) under limits set by the development control regulations."),
]

Q += [
    saq(1, T, """Answer the following on preparing a layout plan for a neighbourhood shopping area.
a) Describe the process of land acquisition from the registered landowners for the preparation of a layout plan for a neighbourhood shopping area. (2 marks)
b) Once the land is acquired, briefly describe the process of preparing a layout plan for seeking approval from higher authorities. (2 marks)
c) Who implements the layout plan and what is the first step of implementing the layout plan? (1 mark)""",
        [("a) Need and site identified; acquisition for public purpose under the Land Act 2007 through the National Land Commission (Secretariat); notification and survey/ verification of plots and Thram; consultation with owners; compensation by substitute land or cash at the approved land compensation rates (PAVA); transfer of title; alternative: land pooling", 2),
         ("b) Surveys (topographic, cadastral, existing services); analysis and requirements (shops, parking, roads, open space, utilities); draft layout and DCR; public/ stakeholder consultation and revision; submission through the Thromde/ Dzongkhag to the competent authority (MoWHS/ now the Department of Human Settlement) for approval", 2),
         ("c) The Thromde (or Dzongkhag for a non-Thromde town) implements; first step: demarcate/ set out the plots and roads on the ground (survey and pegging) - then infrastructure and plot allotment", 1)],
        """a) The local government first identifies the need for a neighbourhood shopping area and a suitable site. Because the land belongs to registered owners, it is acquired for a public purpose under the Land Act of Bhutan 2007 through the National Land Commission (Secretariat): the acquisition is proposed and notified; the plots are surveyed and checked against the Thram; the landowners are consulted; and they are compensated either with substitute land or in cash at the approved land compensation rates (set by the Property Assessment and Valuation Agency), together with compensation for structures and crops. The title is then transferred to the State/ Thromde. (Where owners agree, land pooling can be used instead, so owners keep part of their land as serviced plots.)
b) The planning team surveys the site (topographic and cadastral survey, existing roads, water, drainage and power), studies the catchment population and the demand for shops and services, and fixes requirements: plots for shops, access roads, parking, footpaths, open space and utilities. A draft layout plan with its development control regulations is prepared, presented in public and stakeholder consultation, revised, and then submitted by the Thromde/ Dzongkhag to the competent authority (in 2016 the Ministry of Works and Human Settlement; now the Department of Human Settlement) for approval.
c) The layout plan is implemented by the local government - the Thromde (or the Dzongkhag administration for a town without a Thromde). The first step is to set out the plan on the ground: survey, demarcate and peg the plot boundaries and road alignments, after which infrastructure is built and plots are allotted.""",
        issues=["Bhutan-specific procedure (Land Act 2007 acquisition, layout approval): an urban planner must check the model answer against the current Land Act/ Land Rules and Thromde procedures."]),
    saq(3, T, "Demographic information is a prerequisite for preparing a structure plan. Describe why this is required and how you would obtain such data.",
        [("Why: plan is for people - present population and projected population over the plan period decide land needed for housing, jobs, roads and services; density and distribution; age-sex structure (schools, health, elderly care), household size (number of dwellings), income/ employment (affordability, economic land), migration trends", 3), ("How: Population and Housing Census (NSB), surveys and statistical yearbooks, civil registration/ Thromde and Dzongkhag records, household/ socio-economic surveys, building and utility connection counts, school/ health records; then projections (growth rate, cohort method)", 2)],
        """Why it is needed: a structure plan provides land and services for the people who will live and work in the town over 20 years or more, so the planner must know how many people there are now, how many there will be, and what kind of people they are. The present and projected population decide how much land is needed for housing, commerce, industry and open space, and the capacity of roads, water supply, sewerage and solid waste systems. Its distribution and density show where growth should go. The age and sex structure shows how many schools, health facilities, playgrounds and facilities for the elderly are needed; household size shows the number of dwellings required; income and employment data show the demand for affordable housing and for land for jobs; and migration trends (rural-urban migration in Bhutan) show how fast the town will grow.
How to obtain it: the Population and Housing Census of Bhutan and the statistical yearbooks of the National Statistics Bureau; Dzongkhag and Thromde records (civil registration, census/ household registers, building permits, tax and utility connection records); school enrolment and health records; and, where data are missing, the planner's own household and socio-economic surveys of the planning area. From these the population is projected for the plan period (e.g. by growth-rate or cohort-component methods, adjusted for migration)."""),
    saq(4, T, "A geographic information system (GIS) is an important tool for the preparation of urban development plans. Give a short description of two important features of GIS that planners use in preparing a local area plan in our hilly areas.",
        [("Feature 1 described: spatial data layers and overlay analysis - topography/ slope (from DEM/ contours), geology, landslide/ flood hazard, drainage, cadastral plots, existing land use and buildings overlaid to find suitable and unsuitable land (e.g. slopes above the buildable limit, river buffers)", 2.5), ("Feature 2 described: e.g. terrain/ 3D analysis (slope, aspect, cut-and-fill, road gradients and alignment, visibility), or linking maps with attribute databases (land records/ Thram, ownership, plot areas for land pooling) and producing accurate maps/ queries/ buffers; applied to hilly LAPs", 2.5)],
        """1. Overlay of spatial data layers (suitability analysis). GIS stores each kind of information as a layer - contours/ digital elevation model, slope classes, geology and soils, landslide and flood hazard zones, rivers and drainage, forest, cadastral plots and existing buildings and roads. By overlaying these layers and applying rules (for example excluding land steeper than the buildable limit, river buffers and hazard zones) the planner quickly finds which land is safe and suitable for development and which must be protected - essential in Bhutan's steep, landslide-prone valleys.
2. Terrain (3D) analysis linked to an attribute database. From the elevation model GIS calculates slope, aspect, cut-and-fill and road gradients, so road alignments, plot layouts and drainage can follow the contours, and views of landmarks can be tested. Each map feature is linked to data (owner, Thram number, plot area, land use), so the planner can query plots, calculate land contributions for land pooling, measure areas and distances, create buffers and produce accurate plan maps for consultation and approval."""),
]

C1 = """Case 1
The concept of the neighbourhood unit has been widely followed since the twentieth century. Examine this concept."""
C2 = """Case 2
The layout plan for Tshongdu town in Paro has been prepared in three phases. The town is almost built up and is economically active. It has a combination of traditional two-storeyed buildings and modern buildings of more than four storeys. Study the layout plan below and give your critical comments so that the local government can prepare itself to make interventions.
(The layout plan shows the town as a narrow strip between the Paro Chhu and the paddy fields, with the main road along the river, the existing RBP compound, a central plaza with an amphitheatre, a children's park, a weekly market, an open space, a fuel station, the road to the museum, and the existing and proposed municipal offices. The paper's photographs showed the town set in the paddy fields of the valley, the central plaza with a Manidungkhor and an amphitheatre, and streets lined with traditional two-storey row buildings next to taller modern buildings, with cars parked along the streets.)"""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("Q1. Give at least three principles of the neighbourhood unit that will enhance the quality of life.", 15,
       [("Principle 1 explained with how it improves life: size based on population served by one elementary school; walking distance (about 400 m/ quarter mile, 5-10 minutes) to the school at the centre", 5), ("Principle 2: boundaries formed by arterial roads; internal streets for local traffic only, discouraging through traffic - safety, quiet, children walk to school", 5), ("Principle 3: open space/ parks (about 10% of area), community institutions grouped at the centre, local shops at the edges/ corners at traffic junctions - social interaction, convenience, sense of community", 5)],
       """The neighbourhood unit was set out by Clarence Perry (1929) for the New York Regional Plan. Its main principles and how they enhance the quality of life:
1. Size and the school at the centre - the unit houses the population needed to support one elementary school (about 5,000-9,000 people on about 160 acres), and the school and community buildings stand at the centre within about a quarter-mile (400 m, 5-10 minutes) walk of every home. Children can walk to school safely, and daily needs are close by, saving time and travel.
2. Arterial roads as boundaries and a local internal street system - main roads run around the unit, not through it; internal streets are designed only for local traffic and discourage through traffic. This gives quiet, safe streets with less noise, pollution and accidents.
3. Open spaces - about a tenth of the area is set aside for small parks and playgrounds spread through the unit, giving recreation, health and green relief.
4. Institutions and local shops - community buildings are grouped around a central place, and local shops are placed at the edge of the unit near traffic junctions (and next to neighbouring units). Residents meet at the centre, which builds a sense of community and identity, while commercial traffic stays at the edges."""),
    it("Q2. Discuss the shortcomings of the principles you have chosen.", 15,
       [("School-based size: rigid, depends on one school; school catchments change; small/ older households have no children; does not suit varied densities", 4), ("Inward-looking, arterial boundaries: isolates units, social segregation/ homogeneous 'enclaves', boundaries become barriers to walking; depends on cars for anything outside; traffic concentrated on arterials", 4), ("Shops at edges/ institutions: small shops may not be viable at that population; modern retail serves larger catchments; mixed use limited (mainly residential)", 4), ("General: physical determinism - design alone does not create community; hard to apply to existing/ hilly towns; land-hungry, low density", 3)],
       """1. Size tied to one elementary school: the population a school needs varies with birth rates and school policy, and many households (young adults, the elderly) have no school-age children, so a plan built around one school can become outdated; it also assumes a fairly uniform, low density.
2. Arterial roads as boundaries and inward-looking streets: units become isolated 'islands'; the busy arterials around them act as barriers to walking and cycling between neighbourhoods, and all traffic is pushed onto those roads, causing congestion. Units can also become socially uniform, encouraging segregation by income or group.
3. Open space and central institutions: the open space standard and the central grouping use a lot of land and give a low density, which raises infrastructure costs and encourages car use for work and larger shopping trips.
4. Local shops at the edges: a few thousand people may not support viable shops, and modern retail serves much larger catchments, so local shops struggle; the concept is mainly residential, with little room for jobs (limited mixed use).
5. In general the idea assumes that physical design alone creates community (physical determinism); social ties depend also on culture, income, tenure and time. It is easier to apply on flat green-field sites than in existing or hilly towns."""),
    it("Q3. Articulate whether such a concept is applicable in the context of Bhutan.", 20,
       [("Position stated: applicable with adaptation", 2), ("Supporting points: compact walkable units suit small towns; Thimphu Structure Plan urban villages/ urban village nodes, LAPs with schools, shops, open space; reduces car dependence and congestion; child safety; community and social cohesion (GNH)", 6), ("Constraints: steep terrain makes 400 m walking radius and regular layouts hard; small/ low populations; land ownership/ land pooling; mixed-use tradition (shops below houses); car growth; hazards and river buffers; limited budget", 6), ("Adaptations: size by terrain and walking time, not radius; mixed use and local centres; footpaths, stairs, public transport links; schools/ facilities shared; use land pooling to get open space and facilities; respect traditional settlement patterns and farmland", 4), ("Bhutanese examples (Thimphu urban villages, Changjiji, LAPs such as Babesa, Langjophakha, Gelephu/ Phuentsholing plans) and conclusion", 2)],
       """The concept is applicable in Bhutan, but only in an adapted form.
Why it fits: Bhutanese towns are small and compact, and most people still walk for daily needs. The Thimphu Structure Plan (2002-2027) already organises the valley into 'urban villages', each with a local centre with a school, shops, open space and services within walking distance - a neighbourhood-unit idea. Local area plans prepared through land pooling set aside land for schools, playgrounds, community buildings and local markets. Planning walkable units reduces car use and congestion, keeps children safe on the way to school, strengthens community life and social cohesion in line with Gross National Happiness, and uses land and infrastructure efficiently.
Constraints: much urban land is steep, so a uniform 400 m walking radius and regular layouts are hard to achieve; slopes, landslide and flood zones and river buffers break up the land. Many towns are too small to fill a full unit with its own school. Bhutanese towns traditionally mix uses (shops below, homes above), unlike Perry's mainly residential unit. Land is privately owned in small plots, and car ownership is rising quickly.
Adaptations: size units by walking time and terrain rather than a fixed radius; provide footpaths, stairs and city-bus links between units; allow mixed use and a local centre in each unit; share schools and facilities between adjoining units in small towns; obtain land for open space and facilities through land pooling; protect paddy land and traditional settlement patterns; keep through traffic on the main roads.
Examples: the urban villages and local area plans of Thimphu (e.g. Babesa, Langjophakha), the Changjiji housing area with its school, playgrounds and park, and planned neighbourhoods in Phuentsholing and Gelephu.
Conclusion: the neighbourhood unit is a useful framework for Bhutan if it is adjusted to hilly terrain, mixed-use traditions, small populations and local land tenure."""),
])
Q += case(GROUP_TAG, 2, T, C2, image="/papers/me/tech3-urban-2016-paro-layout.png", items=[
    it("Q1. How would you organise yourself in carrying out such a study?", 5,
       [("Team/ stakeholders: planner, architect/ urban designer, engineers, surveyor/ GIS, heritage expert; Thromde/ Dzongkhag, building owners, shopkeepers, residents", 1.5), ("Data: review earlier layout plans and DCR; base map; site survey of land use, building heights/ condition/ style, roads, parking, footpaths, drainage, open spaces, river; photographs", 2), ("Consultation, analysis (issues/ SWOT), proposals and work plan/ timeline", 1.5)],
       """1. Form a team: an urban planner (leader), an architect/ urban designer and a heritage specialist, civil/ traffic and water/ drainage engineers, a surveyor/ GIS officer, working with the Thromde/ Dzongkhag.
2. Desk study: collect and review the three phases of the layout plan, the development control regulations, the cadastral map and earlier reports.
3. Field survey: map the existing land use; building heights, condition, age and architectural style; traffic, parking and footpaths; drainage, water, sewerage and solid waste; open spaces, the plaza and the riverbank; photographs.
4. Consultation: meet building owners, shopkeepers, residents, the Thromde/ Dzongkhag and agencies (police, tourism).
5. Analysis and report: identify issues, opportunities and constraints, prepare proposals and a work plan with a timeline."""),
    it("Q2. What are the shortcomings of this plan? List at least five of them, giving reasons.", 5,
       [("Any five with reasons, 1 mark each: linear strip squeezed between river and paddy fields - long distances, no room to grow; main road/ highway through the town - through traffic and pedestrian conflict; parking shortage - cars on streets; mixed heights (two-storey traditional next to 4-5 storey modern) - broken skyline, loss of character; inadequate footpaths/ pedestrian space; facilities scattered (municipal office at one end, market at the other); riverbank/ flood risk and limited river buffer; little green/ open space in the built-up core; drainage/ services; encroachment on paddy land", 5)],
       """1. Linear strip development: the town is a long, narrow strip squeezed between the Paro Chhu and the paddy fields, so distances along it are long and there is little room for growth without taking farmland.
2. Through traffic on the main street: the main road along the river carries through traffic (to Thimphu, the airport and the museum) through the commercial core, causing congestion and conflict with pedestrians.
3. Inadequate parking: there is no planned parking area; cars line the streets and reduce space for walking and the view of the buildings.
4. Mixed building heights and loss of character: taller modern buildings stand next to traditional two-storey rows, breaking the skyline and harming the town's heritage character, and creating unfairness among owners.
5. Poor pedestrian facilities: narrow or missing footpaths and few pedestrian-only spaces.
6. Scattered public facilities: the existing and proposed municipal offices are at one end and the weekly market at the other, so services are spread along the strip.
7. Limited green space and a weak relationship with the river: the riverbank is not developed as a public space, and buildings close to the river are exposed to flood risk."""),
    it("Q3. If you were to prepare an urban renewal programme for this area, what are the major changes that you would suggest? Support your justification with sketches if necessary.", 20,
       [("Traffic and movement: bypass/ divert through traffic, one-way or traffic-calming on the main street, pedestrianise the core street/ plaza (shared street), continuous footpaths, cycle routes", 4), ("Parking: off-street/ peripheral parking (e.g. near the weekly market or entry), parking charges, remove on-street parking from the core", 3), ("Heritage and built form: conservation of the traditional two-storey rows; height control/ design codes for new buildings; facade improvement of modern buildings to traditional style; uniform roofs/ colours", 4), ("Public spaces and river: riverside promenade/ park with flood buffer, improved central plaza, green links to the children's park and open space, street trees and furniture", 4), ("Infrastructure and services: drainage, underground utilities/ cables, sewerage, solid waste, street lighting; disaster safety", 3), ("Land use/ economy and process: mixed use, tourism-oriented shops/ hotels, weekly market upgrade, protect paddy fields/ growth boundary; sketch/ phasing; participation", 2)],
       """Major changes for an urban renewal programme:
1. Traffic and movement: divert through traffic (to Thimphu, the airport and the museum) to a bypass or the opposite bank; make the main shopping street a slow, shared or pedestrian-priority street, at least at weekends and festivals; add continuous footpaths, safe crossings and cycle lanes; plan service hours for deliveries.
2. Parking: build off-street parking at the entrances of the town (for example next to the weekly market and near the fuel station) and remove most on-street parking from the core; introduce parking fees and time limits.
3. Heritage and built form: declare the traditional two-storey rows a heritage precinct and help owners repair them; set design codes and height limits for new buildings so that they step down towards the heritage rows; require modern buildings to improve their facades with traditional elements (rabsel windows, roofs, colours); control signboards.
4. Public spaces and the river: develop a riverside promenade and park along the Paro Chhu with a flood buffer; improve the central plaza with the Manidungkhor and amphitheatre as the town's civic heart for events; link the plaza, children's park and open spaces with green pedestrian routes; plant street trees and add benches, lighting and public toilets.
5. Infrastructure: upgrade drainage and sewerage, move power and telecom cables underground, improve solid waste collection and street lighting, and plan for fire access and earthquake safety.
6. Land use and economy: encourage mixed use with shops, cafes, crafts and tourist services on ground floors; upgrade the weekly market; set an urban growth boundary to protect the paddy fields that give Paro its character.
Sketch (described): a plan of the strip showing a bypass on the outer side, a pedestrian core between the plaza and the market, parking at both ends, a riverside promenade, and green links to the park and open space; a section showing two-storey heritage rows with new buildings stepping up behind.
These changes would make the town safer, more attractive and better for both residents and tourists while keeping its heritage."""),
    it("Q4. Prioritise two of your proposals, with justification, to enable the Chief Executive Officer of the town to discuss them in the Thromde meeting and mobilise resources for implementation.", 20,
       [("Proposal 1 named (e.g. traffic and parking management: off-street parking + pedestrian-priority core)", 2), ("Justification 1: most urgent problem, safety, benefits everyone/ businesses/ tourists, makes other proposals possible; quick wins", 5), ("Implementation/ resources 1: land (Thromde/ pooling), cost estimate, phasing, funding (Thromde budget, government grant, parking fees, PPP), stakeholders", 3), ("Proposal 2 named (e.g. heritage conservation and facade/ design code, or riverside promenade and plaza)", 2), ("Justification 2: identity, tourism economy, prevents further loss, fairness between owners", 5), ("Implementation/ resources 2: DCR amendment, incentives/ grants to owners, donors/ heritage funds, phasing; how presented to the Thromde (cost, benefit, timeline)", 3)],
       """Priority 1 - Traffic and parking management with a pedestrian-priority core.
Justification: congestion and on-street parking are the most visible daily problems; they endanger pedestrians, hurt business and spoil the view of the heritage street. Solving them is a precondition for the other proposals (a promenade or plaza cannot work while the street is a car park). It benefits residents, shopkeepers and tourists at once and can show quick results.
Implementation and resources: identify land for two off-street parking areas at the town entrances (Thromde/ government land or through land pooling); prepare a cost estimate and design; phase it - first parking rules, signs and fees, then the parking areas, then the pedestrian-priority street and footpaths. Funding: the Thromde/ Dzongkhag budget and government capital grants, revenue from parking fees, and possibly a public-private partnership for operating the parking. Consult shopkeepers and the police (traffic) before the Thromde meeting.
Priority 2 - Conservation of the traditional streetscape with a design code for new buildings.
Justification: the traditional two-storey rows and the plaza are what make Tshongdu distinct and attractive to tourists; uncontrolled tall buildings are steadily destroying this character, and owners of traditional buildings feel treated unfairly. Acting now prevents irreversible loss, supports the tourism economy and gives clear, fair rules to all owners.
Implementation and resources: amend the development control regulations to declare a heritage precinct with height and design rules; offer owners incentives (repair grants or soft loans, tax relief, transfer of development rights or extra height elsewhere, technical help from the heritage authority); seek support from the Department of Culture/ heritage funds and development partners; carry out facade improvement in phases street by street.
For the Thromde meeting the CEO should present for each proposal the problem, the benefits, the cost estimate, the funding sources, the phasing and timeline, and the stakeholders' views, so that the Tshogde can approve the budget and the regulations."""),
])

PATTERN = STANDARD
