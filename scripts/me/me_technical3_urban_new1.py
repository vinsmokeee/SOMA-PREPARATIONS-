"""ME Technical Paper III (Subject Specialisation Paper), Urban Planning: NEW questions, batch 1.
Written by Claude (not from a real paper). 69 MCQs on topics the existing Urban Planning questions cover least:
demography and projections, urban economics and models, planning history and theory, transport engineering,
infrastructure (water, sewage, drainage, waste), housing, land and finance, GIS and surveying, project methods,
sustainability and a few Bhutan facts. Calculations were run with python3. Facts checked on the web (search summaries only,
pages were not opened): Constitution of Bhutan Article 5 (60% forest), Gelephu Mindfulness City announcement, Land Act 2007,
Land Pooling and Readjustment Regulation 2018, four pillars of GNH, New Urban Agenda (Habitat III). Sources are recorded in
ai_review.issues. Everything is in Claude's own words. Answer keys: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, new_mcq = _c["RUBRIC"], _c["STANDARD"], _c["new_mcq"]

BATCH = "ME Paper III (Technical, Urban Planning): new questions, batch 1"
GROUP_TAG = "urbannew1"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "urban-planning"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Urban Planning"
T = TOPIC

S_CON = "Source: Constitution of the Kingdom of Bhutan 2008, Article 5 (minimum 60% forest cover for all time) https://lpr.adb.org/resource/constitution-kingdom-bhutan ; CBD country profile Bhutan https://cbd.int/countries/profile?country=bt"
S_GMC = "Source: Gelephu Mindfulness City official site https://gmc.bt/ ; The Bhutanese, 'His Majesty announces Gelephu Mindfulness City SAR project of 1,000 sq km' https://thebhutanese.bt/?p=34293 (announced on National Day, 17 Dec 2023; Royal Charter Dec 2024)"
S_LAND = "Source: Land Act of Bhutan 2007, FAOLEX https://faolex.fao.org/en/documents/LEX-FAOC155083/land-act-of-bhutan-2007-btn-2007 (in force 1 Jan 2008, repeals Land Act 1979)"
S_POOL = "Source: Land Pooling and Readjustment Regulation 2018 (made under section 300 of the Local Government Act 2009), FAOLEX https://faolex.fao.org/en/documents/LEX-FAOC237527/land-pooling-readjustment-regulation-2018-btn-2018"
S_GNH = "Source: Centre for Bhutan Studies, Gross National Happiness https://bhutanstudies.org.bt/gross-national-happiness (four pillars); search summaries only"
S_NUA = "Source: UN-Habitat, New Urban Agenda https://unhabitat.org/who-we-are/new-urban-agenda ; UN General Assembly resolution 71/256 (adopted at Habitat III, Quito, Oct 2016)"

# (stem, options [correct first], explanation, issues)
_M = [
 ("A town had 40,000 people in 2010 and 52,000 in 2020. Using the arithmetic increase method, its projected population in 2030 is:", ["64,000", "67,600", "62,400", "60,000"],
  "The increase is 12,000 per decade, so 2030 = 52,000 + 12,000 = 64,000.", []),
 ("A village of 8,000 residents grows by 5% a year, compounded. After 2 years its population is:", ["8,820", "8,800", "8,400", "9,000"],
  "8,000 x 1.05 x 1.05 = 8,820; simple growth would give 8,800.", []),
 ("By the 'rule of 70', a city growing at 3.5% a year doubles its population in about:", ["20 years", "35 years", "10 years", "70 years"],
  "Doubling time is approximately 70 divided by the growth rate in per cent: 70/3.5 = 20 years.", []),
 ("A town has 30,000 persons aged 0-14, 64,000 aged 15-64 and 6,000 aged 65 and above. Its total dependency ratio is about:", ["56%", "47%", "36%", "156%"],
  "Dependants = 30,000 + 6,000 = 36,000; 36,000/64,000 = 0.5625, about 56 per 100 working-age persons.", []),
 ("A ward has 500 males and 480 females. Its sex ratio (females per 1000 males) is:", ["960", "1042", "480", "980"],
  "480/500 x 1000 = 960 females per 1000 males.", []),
 ("A town of 30,000 persons records 600 live births in a year. Its crude birth rate is:", ["20 per 1000", "2 per 1000", "50 per 1000", "200 per 1000"],
  "Crude birth rate = births / mid-year population x 1000 = 600/30,000 x 1000 = 20.", []),
 ("If the crude birth rate is 22 per 1000 and the crude death rate is 7 per 1000, the natural rate of increase (ignoring migration) is:", ["1.5% a year", "15% a year", "29% a year", "0.15% a year"],
  "Natural increase = 22 - 7 = 15 per 1000 = 1.5% a year.", []),
 ("A city that is more than twice as large as the next largest city in a country, and dominates its economic and cultural life, is called a:", ["primate city", "satellite city", "twin city", "central place"],
  "This is Mark Jefferson's 'law of the primate city'.", []),
 ("By the rank-size rule, if the largest city of a country has 1,200,000 people, the third-largest should have about:", ["400,000", "600,000", "300,000", "900,000"],
  "Population of rank n is the largest city divided by n: 1,200,000/3 = 400,000.", []),
 ("A town has 30% of its jobs in tourism while tourism makes up 10% of jobs nationally. The location quotient for tourism is:", ["3.0", "0.33", "20", "1.0"],
  "LQ = local share / national share = 30/10 = 3.0, showing a strong local specialisation.", []),
 ("In economic base theory the ratio of basic to non-basic employment in a town is 1:2. If basic employment is 5,000, total employment is:", ["15,000", "10,000", "7,500", "5,000"],
  "Total = basic + non-basic = 5,000 + 10,000 = 15,000 (multiplier of 3).", []),
 ("In von Thunen's model of agricultural land use around a market town, the ring nearest the town is used for:", ["market gardening and dairying", "extensive ranching", "forestry for fuel only", "grain with long fallow"],
  "Perishable and heavy products with high transport costs are grown closest to the market.", []),
 ("Homer Hoyt's sector theory of urban structure explains that:", ["high-rent residential areas grow outward in wedges along main transport routes", "land use forms concentric rings around the centre", "a city grows around several independent nuclei", "land use is random"],
  "Hoyt (1939) saw land uses extending in sectors along radial routes from the centre.", []),
 ("Patrick Geddes summarised the basis of regional survey in the triad:", ["place, work, folk", "land, labour, capital", "sun, air, water", "road, rail, river"],
  "Geddes' formula of geography, economy and society guided the survey stage of planning.", []),
 ("Who wrote 'The City in History' (1961), tracing the development of cities from early settlements?", ["Lewis Mumford", "Ebenezer Howard", "Kevin Lynch", "Lloyd Wright"],
  "'The City in History' is Lewis Mumford's major historical work on urban form.", []),
 ("The 1909 Plan of Chicago, a major example of the City Beautiful movement, was prepared by:", ["Daniel Burnham and Edward Bennett", "Patrick Abercrombie", "Ebenezer Howard", "Clarence Stein"],
  "Burnham and Bennett produced the Plan of Chicago.", []),
 ("The Australian capital Canberra was designed by:", ["Walter Burley Griffin", "Le Corbusier", "Lucio Costa", "Edwin Lutyens"],
  "Griffin won the 1912 competition for Canberra; Costa planned Brasilia and Lutyens New Delhi.", []),
 ("Paul Davidoff's 1965 paper 'Advocacy and Pluralism in Planning' proposed that planners should:", ["represent the interests of particular groups, especially the poor, in plan-making", "act only as neutral technical experts", "avoid all public hearings", "prepare plans without goals"],
  "Advocacy planning lets planners speak for groups that are otherwise unheard.", []),
 ("In the rational comprehensive planning process, the first step is normally:", ["defining the problem and setting goals", "implementing the plan", "monitoring results", "choosing the final plan"],
  "Goals and problem definition come first, then alternatives, evaluation, choice, implementation and monitoring.", []),
 ("In a SWOT analysis of a town, 'strengths' and 'weaknesses' refer to:", ["internal factors of the town", "external factors only", "future threats only", "national policies only"],
  "Strengths and weaknesses are internal; opportunities and threats are external.", []),
 ("The Delphi technique collects views by:", ["repeated rounds of anonymous questionnaires to a panel of experts", "a single public meeting", "random sampling of households", "satellite images"],
  "Feedback between rounds lets the experts revise their views until a consensus emerges.", []),
 ("In the Environmental Impact Assessment process, 'screening' is the step that:", ["decides whether a project needs a full assessment", "writes the final monitoring report", "compensates the affected persons", "approves the budget"],
  "Screening sorts projects by likely significance; scoping then fixes what the assessment will cover.", []),
 ("The carrying capacity of an area means:", ["the maximum population or use it can support without long-term damage to its resources", "the weight a bridge can carry", "the number of buildings per hectare", "the total area of the town"],
  "It links growth to the limits of land, water and ecosystems.", []),
 ("The 'ecological footprint' of a city measures:", ["the land and water area needed to supply its consumption and absorb its waste", "the building footprint on the ground", "the length of its road network", "the area of its parks"],
  "It expresses resource demand as an area of biologically productive land.", []),
 ("The Constitution of Bhutan requires that, for all time, the area under forest cover must be at least:", ["60% of the total land", "40% of the total land", "50% of the total land", "72% of the total land"],
  "Article 5 sets a minimum of 60%; the actual cover is higher.", [S_CON]),
 ("The Gelephu Mindfulness City, a special administrative region in southern Bhutan, was first announced by His Majesty the King in:", ["December 2023", "December 2008", "December 2015", "December 2019"],
  "It was announced in the National Day address of 17 December 2023.", [S_GMC]),
 ("The Land Act of Bhutan 2007 came into force in January 2008 and replaced the earlier Land Act of:", ["1979", "1965", "1991", "1999"],
  "The 2007 Act repealed the Land Act of 1979.", [S_LAND]),
 ("The Land Pooling and Readjustment Regulation 2018 of Bhutan was made under powers given by the:", ["Local Government Act 2009", "Road Act 2013", "Forest and Nature Conservation Act 1995", "Tourism Act"],
  "The regulation rests on section 300 of the Local Government Act 2009.", [S_POOL]),
 ("Which of the following is NOT one of the four pillars of Gross National Happiness in Bhutan?", ["Rapid industrial expansion", "Good governance", "Environmental conservation", "Preservation and promotion of culture"],
  "The pillars are sustainable and equitable socio-economic development, environmental conservation, cultural preservation and good governance.", [S_GNH]),
 ("The New Urban Agenda, a global framework for sustainable urban development, was adopted at the Habitat III conference held in:", ["Quito", "Istanbul", "Vancouver", "Nairobi"],
  "Habitat III met in Quito, Ecuador, in October 2016 (Istanbul hosted Habitat II and Vancouver Habitat I).", [S_NUA]),
 ("On a road, 600 cars and 100 buses pass in an hour. If one bus equals 3 passenger car units (PCU), the flow is:", ["900 PCU/h", "700 PCU/h", "1,800 PCU/h", "1,200 PCU/h"],
  "600 x 1 + 100 x 3 = 900 PCU per hour.", []),
 ("A road carries 1,200 vehicles per hour at a space-mean speed of 40 km/h. The traffic density is:", ["30 vehicles/km", "48,000 vehicles/km", "0.033 vehicles/km", "1,160 vehicles/km"],
  "Density = flow / speed = 1,200/40 = 30 vehicles per km.", []),
 ("On a level road, a driver travelling at 36 km/h has a reaction time of 2.5 s and the coefficient of friction is 0.35 (g = 9.81 m/s2). The stopping sight distance is about:", ["39.6 m", "25.0 m", "14.6 m", "64.6 m"],
  "v = 10 m/s; reaction distance 25 m + braking distance 10^2/(2 x 9.81 x 0.35) = 14.6 m, total 39.6 m.", []),
 ("The traffic in the busiest 15 minutes of an hour is 300 vehicles, and the whole hour carries 900 vehicles. The peak hour factor is:", ["0.75", "0.33", "1.33", "0.25"],
  "PHF = hourly volume / (4 x peak 15-minute volume) = 900/1,200 = 0.75.", []),
 ("A lane carries 900 vehicles per hour. The average time headway between vehicles is:", ["4 seconds", "9 seconds", "40 seconds", "0.25 seconds"],
  "3,600 s / 900 vehicles = 4 s per vehicle.", []),
 ("The four stages of the classical urban transport planning model, in order, are:", ["trip generation, trip distribution, mode choice, traffic assignment", "mode choice, trip generation, assignment, distribution", "assignment, generation, choice, distribution", "distribution, assignment, generation, choice"],
  "How many trips start and end in each zone, where they go, by which mode, and by which route.", []),
 ("The gravity model in transport planning is used for:", ["trip distribution between zones", "estimating pavement thickness", "choosing a bus colour", "counting traffic"],
  "Trips between two zones rise with their size and fall with the travel cost between them.", []),
 ("Bus Rapid Transit (BRT) gets its speed and reliability mainly from:", ["dedicated lanes and priority at junctions", "very large buses only", "free fares", "shorter routes only"],
  "Segregated bus ways avoid mixed traffic delay.", []),
 ("Travel Demand Management (TDM) measures such as car-pooling, staggered office hours and parking pricing aim to:", ["reduce or spread the demand for road space", "increase vehicle ownership", "build new roads", "remove public transport"],
  "TDM manages demand instead of only adding supply.", []),
 ("A car park has 20 bays and 120 different vehicles use it in a day. Its parking turnover is:", ["6 vehicles per bay per day", "0.17 vehicles per bay per day", "100 vehicles per bay per day", "2,400 vehicles per bay per day"],
  "Turnover = number of vehicles parked / number of bays = 120/20 = 6.", []),
 ("Under a design norm of 135 litres per capita per day, a town of 20,000 people needs water of about:", ["2.7 million litres per day", "270,000 litres per day", "27 million litres per day", "0.27 million litres per day"],
  "135 x 20,000 = 2,700,000 litres per day.", []),
 ("If 80% of the water supplied becomes sewage, a town supplied with 2.7 million litres a day produces about:", ["2.16 million litres of sewage a day", "3.4 million litres a day", "0.54 million litres a day", "2.7 million litres a day"],
  "0.8 x 2.7 = 2.16 million litres per day.", []),
 ("The solid waste management hierarchy ranks the most preferred option as:", ["waste prevention and reduction", "landfilling", "incineration", "open dumping"],
  "The order is reduce, reuse, recycle, recover, and only last dispose.", []),
 ("A sanitary landfill differs from an open dump mainly because it has:", ["liners, leachate collection and daily soil cover", "no cover at all", "a location inside the town centre", "burning of waste in the open"],
  "These controls protect groundwater and reduce smell, pests and fire.", []),
 ("By the rational method Q = C i A / 360 (Q in m3/s, i in mm/h, A in hectares), a 12 ha catchment with C = 0.6 and rainfall intensity 100 mm/h yields a peak runoff of:", ["2.0 m3/s", "0.72 m3/s", "20 m3/s", "7.2 m3/s"],
  "0.6 x 100 x 12 / 360 = 2.0 m3/s.", []),
 ("When more of a catchment is covered by roofs and roads, the runoff coefficient:", ["increases and peak flows rise", "decreases", "stays unchanged", "becomes negative"],
  "Impervious surfaces stop infiltration and send more water into drains faster.", []),
 ("The main purpose of a detention (retention) pond in an urban drainage system is to:", ["store storm water temporarily and release it slowly", "supply drinking water", "dispose of solid waste", "increase the peak flow"],
  "It reduces downstream flooding by flattening the peak.", []),
 ("A looped (grid-iron) water distribution layout is preferred over a dead-end layout because it:", ["gives water from more than one direction and avoids stagnant ends", "uses less pipe in every case", "needs no valves", "gives lower pressure"],
  "Circulation keeps water fresh and allows repair without cutting off a whole area.", []),
 ("Slum upgrading 'in situ' means:", ["improving services and tenure where the households already live", "moving all families to distant sites", "demolishing and building luxury housing", "ignoring the area"],
  "It avoids displacement and builds on existing community networks.", []),
 ("A 'sites and services' scheme provides:", ["serviced plots on which families build their own homes", "fully built flats for sale", "only rent subsidies", "hotel rooms"],
  "The agency supplies plots, water, sanitation and roads, and households build progressively.", []),
 ("If housing is considered affordable when it costs at most 30% of household income, a family earning Nu 40,000 a month should spend no more than:", ["Nu 12,000", "Nu 30,000", "Nu 1,200", "Nu 13,333"],
  "30% of 40,000 = 12,000.", []),
 ("A town has 5,200 households but only 4,700 dwelling units. The housing shortage is:", ["500 units", "5,200 units", "4,700 units", "9,900 units"],
  "Shortage = households - dwellings = 500.", []),
 ("600 people live on 4 hectares of residential land (net of roads and open space). The net residential density is:", ["150 persons per hectare", "2,400 persons per hectare", "15 persons per hectare", "0.0067 persons per hectare"],
  "600/4 = 150 persons per hectare.", []),
 ("A town of 24,000 people has an average household size of 4.8. The number of households is:", ["5,000", "4,800", "115,200", "500"],
  "24,000/4.8 = 5,000.", []),
 ("'Land value capture' means:", ["recovering for the public part of the land value increase created by public works and planning", "taking land without compensation", "freezing all land prices", "selling all public land"],
  "Betterment levies and land pooling are examples.", []),
 ("Compulsory acquisition of private land by the state is lawful in most countries only for:", ["a public purpose, with fair compensation", "any purpose without payment", "private profit", "personal use by officials"],
  "Public purpose and compensation are the standard legal tests.", []),
 ("The most common local source of recurring revenue for municipalities is:", ["property tax", "income tax", "customs duty", "foreign aid"],
  "Property tax is stable, local and tied to land and buildings.", []),
 ("In a Build-Operate-Transfer (BOT) public-private partnership the private partner:", ["builds and runs the facility for a period and then hands it to the public body", "only supplies materials", "owns it for ever", "has no investment"],
  "The partner recovers its investment from the facility's revenues during the operating period.", []),
 ("A project has benefits of Nu 12 million and costs of Nu 10 million (both in present value). Its benefit-cost ratio is:", ["1.2", "0.83", "2.0", "22"],
  "12/10 = 1.2; a ratio above 1 means benefits exceed costs.", []),
 ("In a GIS, a road centre line is normally stored as a:", ["vector line feature", "raster pixel only", "polygon", "point"],
  "Roads are lines, plots are polygons and wells are points in vector data.", []),
 ("The NDVI index used in remote sensing to map green vegetation is calculated from the:", ["near-infrared and red bands", "blue and green bands", "thermal and radar bands", "audio bands"],
  "NDVI = (NIR - Red)/(NIR + Red); healthy plants reflect strongly in near-infrared.", []),
 ("On a plan of scale 1:1000, a rectangular plot measures 5 cm by 4 cm. Its real area is:", ["2,000 m2", "20 m2", "200 m2", "20,000 m2"],
  "50 m x 40 m = 2,000 m2.", []),
 ("In a project, activity A (3 days) is followed by B (4 days) and C (6 days) in parallel, and D (2 days) starts after both B and C. The critical path length is:", ["11 days", "9 days", "15 days", "6 days"],
  "The longest route is A-C-D = 3 + 6 + 2 = 11 days.", []),
 ("Floodplain zoning in a river town aims mainly to:", ["keep vulnerable buildings and people out of areas likely to flood", "attract more building along the river", "increase runoff", "remove all open space"],
  "It reduces exposure to hazard, a core part of disaster risk reduction.", []),
 ("'Adaptive reuse' of a heritage building means:", ["giving the old building a new use while keeping its character", "demolishing it", "leaving it empty", "copying it elsewhere"],
  "Reuse keeps historic fabric alive and economically useful.", []),
 ("A Nolli map is a plan that shows:", ["public space, inside and outside buildings, against the solid private built mass", "only rivers", "only property boundaries", "contours"],
  "It is a figure-ground drawing (Giambattista Nolli, Rome, 1748).", []),
 ("A green roof helps a city mainly by:", ["reducing storm water runoff and heat gain", "raising the temperature", "increasing runoff", "blocking all daylight"],
  "Vegetation and soil absorb rainfall and cool the building and its surroundings.", []),
 ("Sustainable Development Goal 11 aims to make cities and human settlements:", ["inclusive, safe, resilient and sustainable", "larger and denser only", "free from all vehicles", "all new towns"],
  "That is the wording of SDG 11, which the New Urban Agenda supports.", [S_NUA]),
 ("Under the 'polluter pays' principle in environmental planning, the cost of pollution control is borne by:", ["the party causing the pollution", "the nearest neighbour", "the national government only", "the persons harmed"],
  "The principle makes the producer of pollution pay for prevention, control or clean-up.", []),
]
assert len(_M) == 69, len(_M)


def _rot(i, o, l=None):
    k = (i * 3 + i // 4) % 4
    ok = o[0]; rest = o[1:]
    return rest[:k] + [ok] + rest[k:], "abcd"[k]


Q = []
for i, (s, o, e, iss) in enumerate(_M):
    o2, l2 = _rot(i, list(o))
    Q.append(new_mcq(i + 1, T, s, o2, l2, e, issues=iss))
PATTERN = STANDARD
