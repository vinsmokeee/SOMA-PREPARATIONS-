"""ME Technical Paper III (Subject Specialisation Paper), Urban Planning, BCSE 2019 (exam 13 October 2019) - real paper
(PDF sent by the founder). Standard pattern, the same as the 2025 Urban Planning paper (the latest): 30 MCQs, 4 short
answers x 5, Case I or II x 50. Both cases already total 50 (Case I 15 + 5 + 30; Case II 20 + 20 + 10): marks unchanged.
Short answers are single 5-mark questions as printed. Case I Q2 (one 30-mark question with four prompts) keeps its
marks, with the prompts written as (i)-(iv).
Fixes: MCQ 8 'Diagral' -> 'Diagonal'; MCQ 22 'Model choice/ split/ ...' -> 'Modal ...'; MCQ 3 grammar ('was the ... Act
amended').
Repeats (already in the bank; recorded as 2019 appearances, not loaded, not padded): MCQ 1 (Thimphu Structure Plan
based on Intelligent Urbanism = 'The Thimphu Structure Plan 2004 was based on the principles of'), MCQ 27 (land pooling
contribution ratio cap = 'In Bhutan, the maximum limit of land pooling usually adopted is'). 28 MCQs loaded (19 real + 9 new).
Replaced by new MCQs of the same kind (marked new): 10 (cul-de-sac turning radius in the Bhutan Urban Roads Standard
2002 - could not be confirmed), 11 (National Spatial Plan time horizon in the Spatial Planning Standards 2017 - could
not be confirmed), 15 (most important criterion for locating industries - transport, raw materials, water and land
cost are all textbook answers), 16 ('composite unit' - term and key could not be confirmed), 18 (height and volume
control: 'height zoning' and 'area/ bulk zoning' both defensible), 20 (the drastic treatment of an advanced state of
deterioration is redevelopment, which is not an option), 21 (one-way streets: higher capacity/ speed and pedestrian
safety are both textbook advantages), 26 (the paper itself calls the 2018 instrument both 'Land Pooling and
Readjustment Regulation 2018' (Case II) and 'Land Pooling Regulation' (MCQ 27), and both are options), 28 (section of
the Local Government Act 2009 under which the Bhutan Building Regulation 2018 was made - could not be confirmed;
section 300 is cited by the Thromde Rules 2011 and, per FAOLEX, by the Land Pooling Regulation 2018).
Facts checked on the web (1 Dec 2026): Local Government (Amendment) Act of Bhutan 2014 (UNEP LEAP / FAOLEX record
'local-government-amendment-act-bhutan-2014', https://leap.unep.org/en/countries/bt/national-legislation/local-government-amendment-act-bhutan-2014;
OAG acts list https://www.oag.gov.bt/language/en/resources/acts-2/); Geo-Information Policy 2018 and National Land Use
Zoning Implementation Guidelines 2018 published by the National Land Commission Secretariat
(https://www.nlcs.gov.bt/guidelines/GI_Policy.pdf, https://www.nlcs.gov.bt/guidelines/NLUZ_guidelines.pdf).
Similar topics already in the bank (kept, different questions): Intelligent Urbanism NOT-a-principle (MCQ 2 - the bank's
2020 question has different options), Garden City founder (MCQ 4 asks the book title), urban sprawl, FAR/ coverage
(different numbers), TOD (Case I Q1 asks benefits and the 3V framework), land pooling.
FLAGGED for an urban planner: MCQ 23 (diverging on the left, for Bhutan's left-hand traffic); Case II model answers on the
Land Pooling and Readjustment Regulation 2018 and Land Act 2007 acquisition procedure (described in general terms, no
section numbers).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import json, os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1"
GROUP_TAG = "urban2019"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "urban-planning"
ADDS_TO_PAPER = True  # 2025 is the latest Urban Planning paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Technical Paper III, Urban Planning", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Urban Planning"

MCQ = json.dumps([
    {"n": 2, "stem": "Which of the following is NOT a principle of Intelligent Urbanism?", "opts": ["A balance with nature.", "Transport Oriented Growth.", "A balance with tradition.", "Conviviality."]},
    {"n": 3, "stem": "In which year was the Local Government Act of Bhutan 2009 amended?", "opts": ["2012", "2014", "2016", "2017"]},
    {"n": 4, "stem": "The social reformer Ebenezer Howard published a book titled 'To-morrow: A Peaceful Path to Real Reform' in 1898, which was later republished as", "opts": ["Garden Cities of To-morrow.", "To-morrow: A Peaceful Path to Real Reform.", "Garden Suburb of London.", "Model Garden Cities of To-morrow."]},
    {"n": 5, "stem": "The 'Compact City' or 'City of Short Distances' concept was first coined in 1973 by", "opts": ["Ebenezer Howard", "George Dantzig and Thomas L. Saaty", "Christopher Charles Benninger", "Patrick Geddes"]},
    {"n": 6, "stem": "The 'Compact City' or 'City of Short Distances', coined in 1973, is an urban planning and urban design concept which promotes", "opts": ["low residential density with mixed land uses.", "high residential density with mixed land uses.", "medium residential density with mixed land uses.", "urban sprawl."]},
    {"n": 7, "stem": "The concept of the 'rural-urban fringe' was developed in 1968 by", "opts": ["T.L. Smith", "George Dantzig and Thomas L. Saaty", "Christopher Charles Benninger", "Robin J. Pryor"]},
    {"n": 8, "stem": "The plan of Washington DC was conceived by Pierre Charles L'Enfant and approved by Washington and Jefferson. What pattern of street layout is adopted in Washington DC?", "opts": ["Diagonal and radial streets.", "Diagonal and radial streets, superimposed upon the typical gridiron layout.", "Radial streets.", "Diagonal streets and grid cross streets."]},
    {"n": 9, "stem": "The city should be divided into different ______ so that suitable rules and regulations can be framed for each of them.", "opts": ["planning divisions", "planning units", "sectors", "land use zones"]},
    {"n": 12, "stem": "A single-storey house measuring 15 m x 30 m is proposed to be constructed on a plot measuring 25 m x 40 m. The plot coverage is", "opts": ["40%", "45%", "35%", "50%"]},
    {"n": 13, "stem": "A house plot measures 1200 sq. m and the total floor area of the multi-storey building on the plot comes to 1800 sq. m. The floor space index is", "opts": ["1.2", "1.5", "1.4", "1.8"]},
    {"n": 14, "stem": "The outlying residential districts of a city are termed", "opts": ["Fringe area", "Urban sprawl", "Suburban area", "Urban node"]},
    {"n": 17, "stem": "The haphazard outgrowth of cities, often mixing land uses in unplanned ways, is most precisely known as", "opts": ["Strip cities", "Urban periphery", "Megalopolis", "Urban sprawl"]},
    {"n": 19, "stem": "The first known town planner, ______, introduced the principles of straight and wide streets.", "opts": ["Acropolis", "Hippodamus", "Patrick Geddes", "Le Corbusier"]},
    {"n": 22, "stem": "The share of trips among different modes of transport is called", "opts": ["Modal choice", "Modal split", "Modal inventory", "Modal analysis"]},
    {"n": 23, "stem": "The easiest movement, causing the least problem of traffic conflicts, is", "opts": ["merging from the left.", "merging from the right.", "diverging on the left.", "diverging on the right."]},
    {"n": 24, "stem": "The establishment of regulations limiting the use to which land is put is called", "opts": ["Sectors", "Planning", "Functioning", "Zoning"]},
    {"n": 25, "stem": "A deliberately planned, overall effort to change the urban environment by comprehensive and large-scale adjustment of existing city areas, to secure the present and future needs of city inhabitants, is", "opts": ["Urban redevelopment", "CBD", "Urban renewal", "Urban development"]},
    {"n": 29, "stem": "The Geo-Information Policy 2018 was formulated by the", "opts": ["Ministry of Information and Communication", "National Land Commission Secretariat", "Ministry of Works & Human Settlement", "Department of Local Governance"]},
    {"n": 30, "stem": "The Implementation Guidelines 2018 for National Land Use Zoning were formulated by the", "opts": ["Ministry of Information and Communication", "National Land Commission Secretariat", "Ministry of Works & Human Settlement", "Ministry of Agriculture and Forests"]},
])

KEY = {
    2: ("b", "Benninger's ten principles include a balance with nature, a balance with tradition and conviviality; 'transport oriented growth' is not one of them (the principle is 'balanced movement')."),
    3: ("b", "The Local Government (Amendment) Act of Bhutan was passed in 2014."),
    4: ("a", "The book was reissued in 1902 as 'Garden Cities of To-morrow'."),
    5: ("b", "George Dantzig and Thomas Saaty proposed the compact city in their 1973 book 'Compact City'."),
    6: ("b", "The compact city promotes high residential density with mixed land uses and short travel distances."),
    7: ("d", "R.J. Pryor (1968) defined and developed the rural-urban fringe concept (T.L. Smith first used the term in the 1930s)."),
    8: ("b", "L'Enfant's plan laid diagonal and radial avenues over a gridiron of streets."),
    9: ("d", "Zoning divides the city into land use zones, each with its own regulations."),
    12: ("b", "Coverage = 15 x 30 / (25 x 40) = 450/1000 = 45%."),
    13: ("b", "FSI = total floor area / plot area = 1800/1200 = 1.5."),
    14: ("c", "Outlying residential districts of a city are suburbs (suburban areas)."),
    17: ("d", "Urban sprawl is the haphazard, low-density outward growth of a city with unplanned mixed uses."),
    19: ("b", "Hippodamus of Miletus is regarded as the first town planner (gridiron plan with straight, wide streets)."),
    22: ("b", "Modal split is the share of trips made by each mode of transport."),
    23: ("c", "Diverging is less hazardous than merging, and in left-hand traffic (as in Bhutan) diverging to the left is the simplest movement."),
    24: ("d", "Zoning is the legal regulation of how land and buildings may be used."),
    25: ("c", "Urban renewal is the comprehensive, planned effort to adjust existing city areas (it includes redevelopment, rehabilitation and conservation)."),
    29: ("b", "The Geo-Information Policy 2018 was published by the National Land Commission Secretariat."),
    30: ("b", "The National Land Use Zoning Implementation Guidelines 2018 were issued by the National Land Commission Secretariat."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T)
for q in Q:
    if q["key"] == "M23": q["issues"] = ["Key assumes left-hand traffic (Bhutan): an urban/ transport planner should confirm."]
Q += [
    new_mcq(1, T, "In an urban road hierarchy, the street that mainly gathers traffic from local streets and carries it to the arterial roads is the", ["Expressway", "Collector street", "Cul-de-sac", "Service lane"], "b",
            "Collector streets link local (access) streets with arterial roads."),
    new_mcq(2, T, "Compared with a local area plan, a national spatial plan mainly", ["Fixes the boundaries and uses of individual plots", "Sets a broad, long-term framework for settlements, land use and infrastructure across the country", "Gives building designs for each zone", "Replaces all town plans"], "b",
            "A national spatial plan is strategic and long term; plot-level detail belongs to local area plans."),
    new_mcq(3, T, "Polluting industries in a town are best located", ["In the town centre close to shops", "On the windward side of residential areas", "On the leeward side of residential areas, with good transport access", "Next to schools and hospitals"], "c",
            "Downwind (leeward) of housing, the prevailing wind carries smoke away from homes; transport access serves the industry."),
    new_mcq(4, T, "A green buffer (green belt) between an industrial estate and a residential area is provided mainly to", ["Increase the floor area ratio of the houses", "Reduce noise, air pollution and hazard risk for residents", "Provide extra parking for the industries", "Allow the industries to expand into it later"], "b",
            "A buffer separates incompatible uses and reduces nuisance and risk."),
    new_mcq(5, T, "Zoning that fixes the maximum number of dwelling units or persons per hectare in an area is called", ["Use zoning", "Height zoning", "Density zoning", "Overlay zoning"], "c",
            "Density zoning controls the number of dwellings or persons per unit area."),
    new_mcq(6, T, "When an urban area has reached an advanced state of decay, the drastic treatment of clearing it and rebuilding it to a new plan is called", ["Rehabilitation", "Conservation", "Redevelopment", "Infill development"], "c",
            "Redevelopment (clearance and rebuilding) is the drastic form of urban renewal; rehabilitation and conservation are milder."),
    new_mcq(7, T, "A main disadvantage of one-way streets is that", ["Road capacity decreases", "Conflicts at junctions increase", "Some trips become longer because vehicles must go round the block", "Traffic signals cannot be coordinated"], "c",
            "One-way systems raise capacity and reduce conflicts, but some vehicles travel extra distance."),
    new_mcq(8, T, "Transfer of development rights (TDR) allows", ["A landowner whose development is restricted (e.g. heritage or green area) to sell unused development rights for use in a designated receiving area", "The government to take land without compensation", "Two owners to exchange plots of equal size", "A builder to exceed all height limits anywhere"], "a",
            "TDR moves development potential from protected 'sending' areas to 'receiving' areas where growth is wanted."),
    new_mcq(9, T, "An urban growth boundary is", ["The legal boundary of a municipality", "A line beyond which urban development is not permitted, used to contain sprawl", "The edge of the central business district", "The boundary between two land pooling schemes"], "b",
            "A growth boundary separates land for urban growth from rural/ natural land to contain sprawl."),
]

Q += [
    saq(1, T, "What do you understand by carbon footprint? Define it and give an example.",
        [("Definition: total greenhouse gas emissions (CO2 equivalent) caused directly and indirectly by a person, organisation, product, event or city over a period/ life cycle", 2), ("Explanation: includes energy use, transport, food, goods, construction; measured in tonnes CO2e; direct and indirect", 1.5), ("Relevant example with emission sources (e.g. a car commute, a building, a household) and/ or ways to reduce", 1.5)],
        """Carbon footprint is the total amount of greenhouse gases (carbon dioxide, methane, nitrous oxide and others, expressed as tonnes of CO2 equivalent) released directly and indirectly by an individual, household, organisation, product, event or city over a given period or over the life cycle of the product.
It includes direct emissions (e.g. burning petrol in a car, LPG or firewood for cooking) and indirect emissions (e.g. the energy used to make cement and steel for a building, to grow and transport food, or to produce imported goods).
Example: a civil servant who drives a petrol car 20 km a day in Thimphu emits roughly 3-4 kg of CO2 per day from fuel alone; walking, using the city bus or an electric car charged with hydropower would cut this footprint. At city scale, the footprint of Thimphu includes vehicle fuel, construction materials (cement, steel), waste in the landfill (methane) and imported goods; compact, walkable planning reduces it."""),
    saq(2, T, "As an urban planner, how will you integrate energy and emission issues into the plan in a sustainable way?",
        [("Land use and transport: compact, mixed-use, transit-oriented growth; walking/ cycling, public transport, parking management, reduce trip lengths", 2), ("Buildings and energy: orientation/ passive solar design, insulation, energy codes, renewable energy (solar, hydro-electric heating/ cooking, EVs), efficient street lighting", 1.5), ("Infrastructure, green and governance: green spaces/ trees as sinks, waste-to-energy/ composting, emission baseline and targets, monitoring, incentives, participation", 1.5)],
        """1. Land use and transport: plan compact, mixed-use neighbourhoods and growth along transport corridors so daily needs are within walking distance; give priority to footpaths, cycle lanes and reliable public transport; manage parking; support electric vehicles and charging points (Bhutan's hydropower is clean).
2. Buildings: require energy-efficient design through regulations - solar orientation, insulation and double glazing for cold climates, natural lighting and ventilation; promote solar water heaters and efficient lighting; reduce firewood and diesel heating; use local, low-carbon materials where possible.
3. Infrastructure and services: efficient street lighting (LED), waste segregation, composting and landfill gas capture, water and sewage systems that use less energy; district energy where feasible.
4. Green and blue network: protect forests, rivers and open spaces and plant street trees as carbon sinks and to cool the city.
5. Plan process: prepare an energy and emissions baseline for the town, set targets, assess plan options for their emissions, use incentives (e.g. extra FAR for green buildings), monitor progress and involve residents - in line with Bhutan's commitment to remain carbon neutral."""),
    saq(3, T, "What are the specific differences between redevelopment, revitalisation and renewal?",
        [("Renewal: broad, comprehensive umbrella term/ programme for improving deteriorated urban areas (includes redevelopment, rehabilitation, conservation)", 1.5), ("Redevelopment: drastic - demolition/ clearance of badly deteriorated areas and rebuilding to a new plan, often with new uses/ layout", 1.5), ("Revitalisation: bringing new economic and social life to a declining but structurally sound area, mostly keeping existing fabric (reuse, public spaces, business, events)", 1.5), ("Contrast/ example", 0.5)],
        """Urban renewal is the broad, comprehensive term for all planned efforts to improve deteriorating parts of an existing city to meet present and future needs. It is an umbrella that includes redevelopment, rehabilitation and conservation, and it covers physical, social and economic improvement.
Redevelopment is the most drastic part of renewal: where an area has reached an advanced state of decay (unsafe buildings, slums, poor layout), it is cleared - wholly or largely demolished - and rebuilt to a new plan, often with new roads, plot sizes, densities and uses. Example: replacing old shacks and sheds with a planned mixed-use block.
Revitalisation means giving new life - economic, social and cultural - to an area that is declining but whose buildings and structure are still usable. It works mainly with the existing fabric: adaptive reuse of buildings, improved streets and public spaces, new businesses, markets and events, to attract people and investment back. Example: pedestrianising and upgrading an old town core with shops and cafés.
In short: renewal = the overall programme; redevelopment = demolish and rebuild; revitalisation = re-energise what exists."""),
    saq(4, T, "A development company is planning to build a two-storey building on a rectangular parcel that has 100 feet of street frontage and 200 feet of depth. The first storey measures 50 feet by 200 feet, and the second storey measures 50 feet by 200 feet. There are no public rights-of-way or other exceptional development limitations on the parcel. Calculate the Floor Area Ratio and show the detailed calculation.",
        [("Plot area = 100 x 200 = 20,000 sq ft", 1.5), ("Total floor area = 2 x (50 x 200) = 20,000 sq ft", 2), ("FAR = 20,000/20,000 = 1.0 (with formula stated)", 1.5)],
        """FAR = total built-up (gross) floor area of all floors / area of the plot.
Plot area = 100 ft x 200 ft = 20,000 sq ft (no rights-of-way or other deductions).
Floor area: first storey = 50 x 200 = 10,000 sq ft; second storey = 50 x 200 = 10,000 sq ft; total = 20,000 sq ft.
FAR = 20,000 / 20,000 = 1.0.
(The ground coverage is 10,000/20,000 = 50%: the building covers half the plot and, with two storeys, its floor area equals the plot area.)"""),
]

C1 = """Case I
Answer the following on transit-oriented development and shrinking cities."""
C2 = """Case II
The Department of Human Settlement under the Ministry of Works and Human Settlement has identified an area of 200 acres under the Mongar Dzongkhag Throm, of which 15% is already developed. Of the 200 acres, 50 acres are owned by the Government. You have been hired as an urban planner to prepare a Local Area Plan for the identified area. The planning tools or techniques at your disposal are Land Pooling and Land Acquisition."""
def it(q, m, kp, mod): return (q, m, kp, mod)
LP_ISSUE = ["Bhutan-specific procedure: an urban planner should check the model answer against the Land Pooling and Readjustment Regulation 2018, the Land Act 2007 and current land rules."]
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("Q1 a) What is Transit-Oriented Development (TOD)? Define it and explain its benefits in environmental, fiscal and social terms.", 15,
       [("Definition: compact, mixed-use, walkable, higher-density development within about 400-800 m (5-10 min walk) of a public transport station/ stop, designed around transit", 3), ("Environmental benefits: fewer car trips, lower emissions and air pollution, less energy, less sprawl/ land take, protects farmland and forests", 4), ("Fiscal benefits: efficient use of infrastructure, higher ridership and fare revenue, land value capture, lower per-capita service costs, property values and tax base", 4), ("Social benefits: access to jobs and services for all incl. non-drivers/ poor, affordable housing options, health (walking), safety, community life, lower household transport costs", 4)],
       """Transit-Oriented Development is the planning of compact, mixed-use, pedestrian-friendly neighbourhoods with relatively high densities of housing, jobs, shops and services within easy walking distance (about 400-800 m, 5-10 minutes) of a public transport station or stop, so that public transport, walking and cycling become the natural choice for daily trips.
Environmental benefits: fewer and shorter car trips, so lower fuel use, greenhouse gas emissions, air pollution and noise; compact growth uses less land, limits sprawl and protects farmland, forests and watersheds.
Fiscal benefits: infrastructure (roads, water, sewers) serves more people per kilometre, lowering cost per head; higher ridership improves the finances of public transport; rising land values near stations can be captured (betterment levies, land pooling, joint development) to fund infrastructure; a stronger tax and business base.
Social benefits: better access to jobs, schools and services for people without cars (the young, elderly, poor, disabled); lower household transport costs; mixed housing types support affordability; walking improves health; lively streets are safer and build community."""),
    it("Q1 b) The World Bank has proposed a framework for guiding TOD plans by assessing together the 'three values' (3V) of transit stations and their surrounding areas. What are these three values? Define them.", 5,
       [("Node value: importance of the station in the transport network (connectivity, ridership, centrality, frequency, intermodality)", 2), ("Place value: quality of the area around the station as a place (density/ mix of jobs, housing, services, walkability, public spaces)", 2), ("Market value: potential market/ economic value of land around the station (unmet demand, developable land, land prices) that can be captured", 1)],
       """1. Node value - the importance of the station within the public transport network: how well connected it is (lines, frequency, transfers, centrality) and how many passengers it serves.
2. Place value - the quality of the station area as an urban place: the density and mix of homes, jobs and services within walking distance, street connectivity, walkability and public spaces.
3. Market value - the economic potential of land around the station: unmet market demand, developable land, land prices and the potential for development that can be unlocked and captured to fund the system.
Comparing the three values helps decide where to intensify development, improve the transit node or improve the place."""),
    it("""Q2. Explain the phenomenon of 'shrinking cities'.
(i) What is it?
(ii) What are its causes and consequences?
(iii) What urban planning strategies and measures are adopted to reduce its negative impacts?
(iv) Present some cases.""", 30,
       [("(i) Definition: cities/ urban areas with sustained, significant population loss (and often economic decline) over years", 4), ("(ii) Causes: deindustrialisation/ economic restructuring, suburbanisation/ sprawl, demographic change (low fertility, ageing), out-migration, political change (post-socialist), disasters/ resource depletion", 7), ("(ii) Consequences: vacant/ abandoned buildings and land, falling property values and tax base, under-used and costly infrastructure, service cuts, unemployment, poverty, crime, social segregation, ageing", 7), ("(iii) Strategies: right-sizing/ 'smart decline', demolition of surplus housing, greening vacant land (urban agriculture, parks), land banks, concentrating services, economic diversification, reuse of heritage, regional cooperation, attracting newcomers", 8), ("(iv) Cases: e.g. Detroit and Youngstown (USA), Leipzig and East German cities (Stadtumbau Ost), Ruhr cities, Japan's rural towns, rural Bhutan villages/ gungtong", 4)],
       """(i) Shrinking cities are cities or urban regions that lose a significant share of their population over a sustained period (often decades), usually with economic decline - the opposite of the usual assumption that cities grow.
(ii) Causes: deindustrialisation and loss of the main industries or mines; globalisation and economic restructuring; suburbanisation and sprawl that move residents to the outskirts; demographic change - low birth rates and ageing; out-migration of young people to bigger cities or abroad; political and economic transitions (e.g. after German reunification); disasters, war or depletion of resources.
Consequences: vacant houses, shops and factories and abandoned land; falling property values; a shrinking tax base while the cost of maintaining oversized roads, pipes and schools stays high; closure of schools, hospitals and shops; unemployment, poverty and social problems; an ageing population; a poor city image that drives further decline.
(iii) Planning strategies: accept shrinkage and plan for it ('right-sizing' or 'smart decline') rather than planning for growth that will not come; demolish surplus or derelict housing and consolidate population in viable neighbourhoods; turn vacant land into parks, green corridors, urban farms and storm-water areas; set up land banks to manage abandoned property; decommission or downsize infrastructure and concentrate services; reuse heritage and industrial buildings for culture, education and new businesses; diversify the economy (services, knowledge, tourism); improve quality of life to attract and keep residents; regional cooperation and community participation.
(iv) Cases: Detroit, USA - lost more than half its population after the decline of the car industry; responded with demolition programmes, land bank, urban agriculture and the 'Detroit Future City' framework. Youngstown, Ohio - its 2010 plan openly planned for a smaller city. Leipzig and other East German cities - after 1990 lost residents to the West; the federal 'Stadtumbau Ost' programme demolished surplus flats and upgraded centres, and Leipzig has since grown again. Many towns in Japan and rural Europe are shrinking because of ageing. In Bhutan, rural-urban migration has left empty houses (gungtong) in many villages - a rural form of the same process."""),
], issues=())
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("Q1. Define land pooling and explain the processes involved in applying land pooling as per the Land Pooling and Readjustment Regulation 2018. Use a flow chart if required.", 20,
       [("Definition: land readjustment - owners pool fragmented plots, area replanned, each owner contributes a share (contribution ratio) for roads, utilities, open space and reserve plots, and receives a smaller reconfigured, serviced plot; no cash compensation", 4), ("Preparatory steps: identify area (consistent with structure/ local area plan), surveys (cadastral, topographic, ownership, existing development - here 15% built, 50 acres government land), feasibility and consultation/ consent of landowners, declaration of the land pooling area/ freeze on transactions", 6), ("Planning steps: prepare local area plan and readjustment plan, valuation, compute contribution ratio, plot reconfiguration/ allocation, public notice, grievance redress/ objections, approval", 6), ("Implementation: demarcation, issue of new lagthrams/ titles (NLCS), infrastructure construction, sale/ use of reserve plots, monitoring; flow chart", 4)],
       """Land pooling (land readjustment) is a planning tool in which the owners of many small, irregular plots in an area pool their land; the authority replans the whole area, each owner contributes a share of his or her land (the contribution ratio) for roads, drains, utilities, open spaces, public facilities and reserve plots, and each owner gets back a smaller but regular, serviced and more valuable plot - without cash compensation and without forced eviction.
Process (in outline; the Regulation 2018 sets the detailed steps):
1. Identification: select the area in line with the structure plan; decide that land pooling is suitable (here: 200 acres, only 15% (30 acres) developed, 50 acres government land that can be pooled too).
2. Surveys and data: cadastral and ownership records (with the National Land Commission), topographic survey, existing buildings and infrastructure, environmental constraints.
3. Consultation: meetings with landowners and residents to explain the scheme, the expected contribution and benefits; obtain the required owner support and agree on principles.
4. Declaration: notify the land pooling area; freeze land transactions and subdivision during the scheme.
5. Planning: prepare the local area plan (land use, road network, plot layout, open spaces, facilities, reserve plots); value land before and after; work out the contribution ratio for each owner; prepare the readjustment (reconfiguration) plan allocating new plots close to the original locations.
6. Public notice and grievance redress: display the draft plan, hear objections and settle disputes; final approval by the competent authority.
7. Implementation: demarcate new plots on the ground; the National Land Commission issues new titles (lagthrams); build roads, drains, water, sewer and power; sell or lease reserve plots to recover costs; monitor and hand over infrastructure to the thromde.
Flow chart: Identify area -> Surveys and records -> Owner consultation -> Declare LP area/ freeze -> Prepare LAP and readjustment plan (valuation, contribution ratio) -> Public notice and objections -> Approval -> Demarcation and new titles -> Infrastructure construction -> Reserve plots sold/ used -> Completion and handover.""", ),
    it("Q2. Define land acquisition and explain the processes involved in applying land acquisition as per the Land Act 2007 and the Land Rules and Regulations 2007. In addition to these, which rules shall be applied in the process?", 20,
       [("Definition: compulsory taking of private land by the Government for a public interest purpose, with compensation (substitute land or cash) to owners", 4), ("Process: need/ proposal by the agency, approval for acquisition, notification to owners and local authorities, joint verification survey and demarcation with NLCS/ dzongkhag/ gewog, valuation", 6), ("Compensation: land substitute or cash at government compensation rates, plus structures/ trees/ crops; agreement, payment, appeal/ grievance; transfer of title (thram) to Government", 6), ("Other rules applied: Land Compensation Rate (PAVA rates/ property assessment and valuation rules), and related guidelines - e.g. rules for structures, crops and trees; for a thromde also local area plan/ development control", 4)],
       """Land acquisition is the compulsory taking of private (registered) land by the Government for a public purpose - such as roads, schools, hospitals or planned urban development - with compensation paid to the owners, either as substitute land or in cash.
Process (in outline, per the Land Act 2007 and Land Rules and Regulations 2007):
1. Proposal: the requiring agency (here the Department of Human Settlement/ Dzongkhag Throm) identifies the land needed and the public purpose, and applies through the proper channel to the National Land Commission.
2. Approval: the Commission examines and approves the acquisition (in principle).
3. Notification: the owners and local authorities are informed of the intended acquisition; owners may raise objections.
4. Joint verification: a team (NLCS, dzongkhag/ throm, gewog, the agency and owners) surveys and demarcates the land and records structures, trees and crops.
5. Valuation and compensation: compensation is assessed - substitute land where available, or cash at the government compensation rates - together with compensation for structures, trees and crops.
6. Payment and transfer: compensation is paid/ substitute land is allotted; the land is transferred to Government land in the thram, and the agency takes possession.
7. Grievance redress: owners can appeal against the compensation decision.
Other rules applied: the Government land compensation rates (Property Assessment and Valuation Agency (PAVA) rates and the Land Compensation Rate issued by the Ministry of Finance), the related rules for valuing structures, trees and crops, and the planning and development control regulations that apply to the throm area.""", ),
    it("Q3. In your opinion, which of the two tools will be preferred, and why? Justify.", 10,
       [("Choice clearly stated (land pooling preferred for this area)", 2), ("Justification: 85% undeveloped/ fragmented private land, cost - no large compensation budget, owners stay and share benefits/ betterment, equity, less conflict and displacement, infrastructure and reserve plots financed, faster", 6), ("Limits/ combination: acquisition for specific public facilities or holdouts; 50 acres government land included; capacity and consensus needed", 2)],
       """Land pooling is preferred for this Local Area Plan. Reasons: 85% (170 acres) of the area is still undeveloped, so plots can be reconfigured without large demolition; acquiring most of the 150 acres of private land would need a very large compensation budget that the Government may not have; with land pooling, owners keep land in the same area and share the increase in land value from the new roads and services, so it is fairer and causes less displacement, conflict and court cases; the contributed land provides roads, drains, open spaces, public facilities and reserve plots whose sale helps pay for infrastructure; and it is the approach used successfully in Thimphu's local area plans. The 50 acres of government land can be pooled to provide public facilities and reduce owners' contributions. Land acquisition should be kept for specific needs - for example a major public facility or arterial road, or where owners in a small part refuse to join - so in practice a combination, led by land pooling, works best."""),
], issues=LP_ISSUE)
PATTERN = STANDARD
