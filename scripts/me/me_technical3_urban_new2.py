"""ME Technical Paper III (Subject Specialisation Paper), Urban Planning: NEW questions, batch 2 (non-MCQ).
Written by Claude (not from a real paper). 8 short-answer questions (5 marks, parts a/b/c) and 2 case studies (50 marks each,
the layout of the 2025 paper). Topics differ from the real papers and batch 1: population projection methods, road hierarchy,
solid waste (Waste Prevention and Management Act 2009), FAR and plot coverage, housing approaches, hazard-sensitive planning
(Disaster Management Act 2013), Arnstein's ladder, municipal finance and value capture; cases on urban mobility and on housing
need in an imaginary town. All numbers are produced by python3. Facts checked on the web (search summaries only): Waste Prevention
and Management Act 2009, Disaster Management Act 2013, Arnstein 1969. Towns in the cases are imaginary. Everything is in
Claude's own words. Every item is marked new and flagged for editors. Answer keys: please check.
"""
import os, runpy, math
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, saq_new, case_new = _c["RUBRIC"], _c["STANDARD"], _c["saq_new"], _c["case_new"]

BATCH = "ME Paper III (Technical, Urban Planning): new questions, batch 2"
GROUP_TAG = "urbannew2"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "urban-planning"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Urban Planning"
T = TOPIC

S_WASTE = "Source: Waste Prevention and Management Act of Bhutan 2009 (Chapter II, principle of the 3Rs and waste minimisation hierarchy; National Environment Commission as regulator) https://faolex.fao.org/docs/pdf/bhu97796.pdf ; https://leap.unep.org/en/countries/bt/national-legislation/waste-prevention-and-management-act-bhutan-2009 (search summary only)"
S_DM = "Source: Disaster Management Act of Bhutan 2013 (National Disaster Management Authority, Dzongkhag Disaster Management Committees) https://lpr.adb.org/resource/disaster-management-act-2013-bhutan ; https://leap.unep.org/en/countries/bt/national-legislation/disaster-management-act-bhutan-2013 (search summary only)"
S_ARN = "Source: Arnstein, S. (1969) 'A Ladder of Citizen Participation', Journal of the American Institute of Planners; eight rungs in three groups, as summarised at https://www.open.edu/openlearn/ocw/mod/oucontent/view.php?id=21024&section=4.1 (search summary only)"

Q = []
def kp_ok(kp, m):
    assert abs(sum(x for _, x in kp)-m) < 1e-9, (m, sum(x for _, x in kp), kp[0][0][:40])
def sa(n, stem, kp, model, issues=()):
    kp_ok(kp, 5)
    Q.append(saq_new(n, T, stem, kp, model, marks=5, issues=issues))

# 1 population projection
yrs = [2005, 2015, 2025]; pop = [20000, 26000, 33800]
inc = [pop[1]-pop[0], pop[2]-pop[1]]; x = sum(inc)/2; y = inc[1]-inc[0]
arith = pop[2]+x
g = [pop[1]/pop[0]-1, pop[2]/pop[1]-1]; gm = (g[0]+g[1])/2  # arithmetic mean of rates (simple), here equal 0.30
geo = pop[2]*(1+gm)
incr = pop[2]+x+y*1*2/2
assert abs(gm-0.3) < 1e-9
sa(1, f"""Answer the following on population projection.
The census populations of a town were {pop[0]:,} in {yrs[0]}, {pop[1]:,} in {yrs[1]} and {pop[2]:,} in {yrs[2]}.
a) Project the population for 2035 by (i) the arithmetic increase method and (ii) the geometric increase method. (2 marks)
b) Project it by the incremental increase method. (2 marks)
c) State one reason why the three answers differ and one limitation of mathematical projection. (1 mark)""",
  [(f"a) Arithmetic: increase per decade = ({inc[0]:,} + {inc[1]:,})/2 = {x:,.0f}; P2035 = {pop[2]:,} + {x:,.0f} = {arith:,.0f}; geometric: growth rate per decade = {gm*100:.0f}%, P2035 = {pop[2]:,} x 1.30 = {geo:,.0f} (2 marks)", 2),
   (f"b) Incremental: x = {x:,.0f}; increments {inc[0]:,}, {inc[1]:,} give y = {y:,}; P = {pop[2]:,} + {x:,.0f} + (1 x 2/2) x {y:,} = {incr:,.0f} (2 marks)", 2),
   ("c) Methods assume different growth patterns (constant increase, constant rate, rising increase); limitation: ignores migration, economic change, policy and planning events, so should be combined with cohort/ economic base methods and checked (1 mark)", 1)],
  f"a) Increase in the two decades: {inc[0]:,} and {inc[1]:,}. Arithmetic increase method: the average increase per decade is {x:,.0f}, so P(2035) = {pop[2]:,} + {x:,.0f} = {arith:,.0f}. Geometric increase method: growth in each decade was {g[0]*100:.0f}% and {g[1]*100:.0f}%, so the average rate is {gm*100:.0f}% per decade and P(2035) = {pop[2]:,} x 1.30 = {geo:,.0f}.\nb) Incremental increase method: the average increase x = {x:,.0f}; the increase itself grew by y = {inc[1]:,} - {inc[0]:,} = {y:,} per decade, so for n = 1 decade P = P0 + n x + n(n+1)/2 x y = {pop[2]:,} + {x:,.0f} + {y:,} = {incr:,.0f}.\nc) The answers differ because each method assumes a different growth pattern: a fixed number added each decade, a fixed percentage rate, or an increase that itself grows. Mathematical methods only extend past trends; they do not consider migration, a new industry or institution, a road or a policy change, so planners compare them with cohort-component or economic base projections and adopt a range.")
# 2 road hierarchy
sa(2, """Answer the following on the road hierarchy of a town.
a) Name the functional classes of urban roads and state the main function of each. (3 marks)
b) Explain the trade-off between mobility and access that underlies the classification. (1 mark)
c) State one planning use of the hierarchy. (1 mark)""",
  [("a) Arterial: long, through and inter-area movement, high capacity, limited access; sub-arterial/ collector: collects traffic from local streets and feeds arterials, serves access to neighbourhood facilities; local street: direct access to plots, low speed, low volume (cul-de-sacs, lanes) (3 marks)", 3),
   ("b) Roads giving high mobility (speed, flow) need few direct accesses; roads giving access to property must be slow; a single road cannot do both well (1 mark)", 1),
   ("c) Used to set right-of-way width, design speed, access control, junction type, building frontage rules and traffic management (1 mark)", 1)],
  "a) Urban roads are normally grouped into arterials, collectors (sub-arterials) and local streets. Arterials carry long and through trips between parts of the town at higher speed and capacity, with few junctions and limited direct access from plots. Collector roads gather traffic from local streets and deliver it to arterials, and also serve schools, markets and other neighbourhood facilities. Local streets give direct access to houses and shops; traffic is light and slow and priority is given to walking, play and parking.\nb) Mobility and access conflict: every driveway and junction on a road slows traffic and creates conflict points, so a road made for high flows should have few accesses, while a road made for access to property must keep speeds low. The hierarchy puts each function on the road type best suited to it.\nc) The class of a road decides its right-of-way, design speed, junction type, whether direct plot access is allowed, building setbacks and the traffic management and parking rules; it guides where land uses that generate much traffic are allowed.")
# 3 waste
sa(3, """Answer the following on solid waste management.
a) State the waste minimisation hierarchy (from most to least preferred) and give one example of each step in a town. (3 marks)
b) Which Bhutanese law sets the principle of the 3Rs, and which agency regulates it? (1 mark)
c) Name two functions in solid waste management that a thromde must plan for. (1 mark)""",
  [("a) Avoid/ reduce (e.g. refuse plastic bags, bring own bag) > reuse (bottles, containers) > recycle (paper, metal, glass, plastic collected separately) > recover energy/ resources (composting, biogas) > safe disposal (engineered landfill) as the last option (3 marks)", 3),
   ("b) Waste Prevention and Management Act of Bhutan 2009 (Section 11 3Rs and waste minimisation hierarchy); the National Environment Commission is the regulatory authority (1 mark)", 1),
   ("c) e.g. household segregation and door-to-door collection, transfer and transport, composting/ recycling facility, landfill siting and management, awareness, bins and street sweeping (any two) (1 mark)", 1)],
  "a) The hierarchy ranks options from the most to the least desirable: first avoid or reduce waste at the source (for example, shops and households stop using single-use plastic bags); then reuse (refilling bottles, using containers again); then recycle (paper, metal, glass and plastic separated and sent to recyclers); then recover value (composting of kitchen waste, biogas); and finally dispose of the remaining residue safely in an engineered landfill.\nb) The principle of the 3Rs and the waste minimisation hierarchy is set in the Waste Prevention and Management Act of Bhutan 2009, and the National Environment Commission is the regulatory authority that coordinates its implementation.\nc) A thromde must plan, for example, segregation at source with door-to-door collection, transfer and transport vehicles, a composting or recycling facility, a landfill site with leachate control, street sweeping and public bins, and public awareness.", [S_WASTE])
# 4 FAR
plot = 800; far = 2.0; cov = 0.5; fh = 3.2
gfa = plot*far; foot = plot*cov; floors = gfa/foot
sa(4, f"""Answer the following on development control.
A plot of {plot} m2 is in a zone where the permitted floor area ratio (FAR) is {far} and the maximum ground coverage is {int(cov*100)}%.
a) Calculate the maximum total floor area and the maximum footprint of a building on this plot. (2 marks)
b) How many full storeys of the maximum footprint can be built, and what is the approximate building height if each storey is {fh} m? (2 marks)
c) State one reason for limiting FAR and one for limiting ground coverage. (1 mark)""",
  [(f"a) Total floor area = FAR x plot = {far} x {plot} = {gfa:,.0f} m2; footprint = {cov} x {plot} = {foot:,.0f} m2 (2 marks)", 2),
   (f"b) Storeys = {gfa:,.0f}/{foot:,.0f} = {floors:.0f}; height = {floors:.0f} x {fh} = {floors*fh:.1f} m (check against the height limit) (2 marks)", 2),
   ("c) FAR controls density/ intensity of use and the load on roads, water and sewerage; ground coverage keeps open space, light, ventilation, drainage (permeable area) and setbacks (1 mark)", 1)],
  f"a) Floor area ratio = total floor area of all storeys / plot area. Maximum total floor area = {far} x {plot} = {gfa:,.0f} m2. Maximum footprint (ground coverage) = {int(cov*100)}% of {plot} = {foot:,.0f} m2.\nb) Number of storeys = {gfa:,.0f}/{foot:,.0f} = {floors:.0f}. Height is about {floors:.0f} x {fh} = {floors*fh:.1f} m, which must also be checked against the height limit and setback rules of the zone.\nc) FAR limits the intensity of development, and so the population and traffic on the plot and the load on water supply, sewerage and roads. Ground coverage limits how much of the plot is built, so that open space, light, air, tree planting and ground for rainwater infiltration remain.")
# 5 housing
sa(5, """Answer the following on housing in a growing town.
a) Explain three approaches that a government can use to improve housing for low-income families. (3 marks)
b) What is the difference between housing need and effective housing demand? (1 mark)
c) Why is rental housing important for a town with many young civil servants and migrants? (1 mark)""",
  [("a) Any three with explanation: in-situ upgrading of poorly serviced settlements; sites-and-services (serviced plots that families build on); government/ social/ subsidised rental housing; affordable housing programmes with finance support (low-interest loans, cooperatives); land pooling to supply serviced plots; inclusionary rules (3 marks)", 3),
   ("b) Need = number of dwellings required for adequate housing for all households; effective demand = need backed by ability to pay (1 mark)", 1),
   ("c) Newcomers and young staff cannot afford to buy or have no land; rental gives flexible, near-job housing, supports labour mobility and reduces overcrowding/ informal rental (1 mark)", 1)],
  "a) (i) In-situ upgrading improves services (water, drains, access, tenure) of existing poor settlements without moving people. (ii) Sites and services: the authority prepares plots with roads, water and drains, and families build their houses gradually, which lowers costs. (iii) Social or subsidised rental housing and housing finance schemes: public bodies build rental units or give low-interest loans or cooperative schemes to people who cannot buy at market prices. Land pooling and inclusionary rules (a share of units for low-income households) are other tools.\nb) Housing need is the number of adequate dwellings required for all households, including those who are overcrowded or poorly housed; effective demand is only that part of the need that families can pay for.\nc) Young civil servants, students and migrants often do not own land and may stay only a few years; rental housing close to work gives them flexible and affordable options, reduces overcrowding and keeps workers in the town.")
# 6 hazard
sa(6, """Answer the following on hazard-sensitive urban planning.
a) Name four natural hazards that can affect a hill town in Bhutan and, for each, give one land-use planning measure. (3 marks)
b) Which Act establishes the National Disaster Management Authority, and what is the role of the Dzongkhag Disaster Management Committee? (1 mark)
c) What is meant by a 'no-build zone'? (1 mark)""",
  [("a) Four hazards with measures (3 marks): flood/ flash flood - river setbacks, floodplain kept open; landslide/ unstable slope - no building on steep or unstable slopes, slope drainage and geotechnical study; earthquake - seismic building code, open spaces for assembly, retrofitting; fire - fire access roads, hydrants, separation distances; (also glacial lake outburst flood, windstorm)", 3),
   ("b) Disaster Management Act of Bhutan 2013; the Dzongkhag committee coordinates disaster preparedness and response at dzongkhag level (1 mark)", 1),
   ("c) An area where construction is prohibited because of hazard, risk or protection (river bank, steep slope, heritage/ buffer) (1 mark)", 1)],
  "a) Flood and flash flood: keep river banks and floodplains free of buildings through setbacks and use them as parks. Landslide on steep or unstable slopes: avoid building on them, require geotechnical studies, retaining structures and slope drainage. Earthquake: enforce seismic building codes, keep open spaces for assembly and safe routes, retrofit key buildings. Fire: provide fire access roads and hydrants and keep separation between closely built timber houses. Glacial lake outburst floods and windstorms matter in some valleys.\nb) The National Disaster Management Authority is established by the Disaster Management Act of Bhutan 2013; the Dzongkhag Disaster Management Committee coordinates preparedness and response at the dzongkhag level.\nc) A no-build zone is land on which construction is not permitted, for example river banks, unstable slopes or land needed as a buffer, because of the danger to people and property or the need to protect it.", [S_DM])
# 7 Arnstein
sa(7, """Answer the following on public participation in planning.
a) List the eight rungs of Arnstein's ladder of citizen participation from the bottom to the top and name the three groups into which they fall. (3 marks)
b) Which rung would a one-day public hearing in which officials only announce a finished plan reach? Give a reason. (1 mark)
c) State one benefit of real participation in preparing a local area plan. (1 mark)""",
  [("a) Bottom to top: manipulation, therapy (non-participation); informing, consultation, placation (tokenism); partnership, delegated power, citizen control (citizen power) (3 marks)", 3),
   ("b) Informing (tokenism): one-way flow of information, no chance to influence the plan (1 mark)", 1),
   ("c) Better local knowledge, acceptance and ownership, fewer objections/ conflicts, easier implementation (1 mark)", 1)],
  "a) Arnstein (1969) described eight rungs. The lowest two, manipulation and therapy, are non-participation. The middle three, informing, consultation and placation, are degrees of tokenism, where people may hear and be heard but have no power to ensure that their views are used. The top three, partnership, delegated power and citizen control, are degrees of citizen power.\nb) A hearing where officials only announce a finished plan is informing: information flows one way, and citizens have no chance to change the decision.\nc) Real participation brings in local knowledge of land, hazards and needs and builds acceptance and ownership of the plan, so that there are fewer conflicts and implementation is easier.", [S_ARN])
# 8 finance
sa(8, """Answer the following on urban finance.
a) List four sources of revenue of a municipal authority (thromde) and explain why own-source revenue is important. (3 marks)
b) What is 'land value capture'? Give one example of a tool. (2 marks)""",
  [("a) Four sources (e.g. property/ land and building taxes, fees and user charges for water/ waste, licences and trade fees, rents on municipal property, central government grants, loans); own-source revenue gives autonomy, predictability and ability to maintain services (3 marks)", 3),
   ("b) Recovering for the public some of the increase in land value caused by public investment or planning decisions; tools: betterment levy, land pooling and readjustment (contribution of land), sale/ lease of reserved plots, development charges, auctioning extra FAR (2 marks)", 2)],
  "a) Revenue sources of a municipality include property taxes on land and buildings, fees and user charges for services such as water and waste collection, licence and trade fees, income from renting municipal land and buildings, grants from the central government, and borrowing for capital projects. Own-source revenue is important because it gives the municipality independence in decisions, a steady income to operate and maintain services, and the ability to plan and borrow for investments.\nb) Land value capture means that the public recovers part of the rise in land value created by public investment (new roads, water, a station) or by planning permission to build more. Tools include betterment levies, development charges, selling or leasing reserved plots, and land pooling and readjustment, in which owners give a share of land that is used for infrastructure and for sale to recover costs.")

# ------------------------------------------------------------- cases
CASEL = []
def it(q, m, kp, mod): kp_ok(kp, m); return (q, m, kp, mod)
# ---- Case 1: mobility in an imaginary border town
pop1 = 60000; trips_pp = 2.4; peak_share = 0.10
trips = pop1*trips_pp; peak = trips*peak_share
modes = {"Walking": 0.40, "Two-wheeler and car": 0.30, "Taxi": 0.10, "Bus": 0.12, "Bicycle and other": 0.08}
assert abs(sum(modes.values())-1) < 1e-9
bus_trips = peak*modes["Bus"]; cap = 40; ld = 0.8; rt = 1.0   # 40 seats+standing capacity effective, round trip 1 h
eff = cap*ld; buses = math.ceil(bus_trips/eff)
tgt = 0.25; bus_t2 = peak*tgt; buses2 = math.ceil(bus_t2/eff)
cars = peak*modes["Two-wheeler and car"]; occ = 1.4; veh = cars/occ
park_veh = veh*0.5; park_area = park_veh*25/10000
c1 = ("CASE I: Planning movement in Town P\nTown P is an imaginary border town of %s people that is growing quickly. People make an average of %s trips per person per day and %d%% of daily trips fall in the busiest hour (peak hour). The modal split is: " % (f"{pop1:,}", trips_pp, peak_share*100)
      + ", ".join(f"{k} {int(v*100)}%" for k, v in modes.items()) + ". Buses have an effective capacity of %d passengers, are on average %d%% full over the peak hour, and each bus makes one trip per hour on the main route. Cars and two-wheelers carry %s persons per vehicle on average. The thromde wants to raise the bus share to %d%% and to reduce the demand for roadside parking. You are the planner." % (cap, int(ld*100), occ, tgt*100))
CASEL.append((c1, [
 it("a) Calculate the total daily trips and the peak-hour trips, and the number of persons travelling in the peak hour by each mode. Comment on what the modal split tells you about the town.", 15,
    [(f"Daily trips = {pop1:,} x {trips_pp} = {trips:,.0f}; peak-hour trips = {peak:,.0f}", 4), ("Peak-hour persons by mode: " + "; ".join(f"{k} {peak*v:,.0f}" for k, v in modes.items()), 5), ("Comment: 40% walking and bicycle/ other 8% show a compact town and need for safe footpaths; private vehicles 30% of trips take most road space; bus only 12% - weak public transport; walking is the base to protect", 6)],
    f"Daily trips = population x trips per person = {pop1:,} x {trips_pp} = {trips:,.0f}. Peak-hour trips = {int(peak_share*100)}% of this = {peak:,.0f}. By mode in the peak hour: " + "; ".join(f"{k} {int(v*100)}% = {peak*v:,.0f}" for k, v in modes.items()) + ". Comment: nearly half of the trips are on foot or by bicycle, so the town is compact and the pedestrian network must be safe, continuous and well lit; yet the 30% of trips in cars and two-wheelers use most of the road space and parking, while the bus carries only 12%. Public transport is weak, so the town is exposed to congestion as it grows. The planning aim is to protect walking and cycling and shift car trips to buses."),
 it("b) Calculate the number of buses needed in the peak hour now and at the target share, and explain how the thromde can make buses more attractive.", 15,
    [(f"Bus passengers now = {bus_trips:,.0f}; effective capacity per bus-hour = {cap} x {ld} = {eff:.0f}; buses = {bus_trips:,.0f}/{eff:.0f}, i.e. {buses}", 5), (f"At {int(tgt*100)}%: passengers = {bus_t2:,.0f}; buses = {bus_t2:,.0f}/{eff:.0f}, i.e. {buses2} (an increase of {buses2-buses})", 4), ("Measures: reliable timetable and frequency, bus stops and shelters near homes, route network feeding the centre, bus priority/ lanes at peak, fare integration, information, safe walking links, parking management/ charges to discourage cars, park-and-ride", 6)],
    f"Bus passengers in the peak hour now = {peak:,.0f} x 12% = {bus_trips:,.0f}. Effective capacity per bus per hour = {cap} x {int(ld*100)}% = {eff:.0f} passengers. Buses needed = {bus_trips:,.0f}/{eff:.0f} = {bus_trips/eff:.1f}, so {buses} buses. At a {int(tgt*100)}% share, passengers = {bus_t2:,.0f} and buses = {bus_t2:,.0f}/{eff:.0f} = {bus_t2/eff:.1f}, so {buses2} buses, which is {buses2-buses} more. To attract riders the thromde should run reliable, frequent buses on a timetable, put stops and shelters within a short walk of homes, design routes that feed the centre and the main markets, give buses priority at junctions or on a lane in the peak, provide information and a simple fare system (integrated tickets), improve the footpaths to the stops, and make driving less attractive through parking charges and park-and-ride sites at the edge."),
 it("c) Calculate the number of vehicles that travel in the peak hour by private vehicles and the parking space that would be needed if half of them park in the centre, taking 25 m2 per vehicle including aisles. Suggest a parking policy for the town centre.", 15,
    [(f"Private trips = {cars:,.0f}; vehicles = {cars:,.0f}/{occ} = {veh:,.0f}", 4), (f"Half park in the centre: {park_veh:,.0f} vehicles x 25 m2 = {park_veh*25:,.0f} m2 = {park_area:.1f} ha", 4), ("Policy: price parking by location and time, limit long stay in the core, stand-alone and shared parking, park-and-ride/ edge parking, enforcement, no free parking on main streets, disabled and bicycle parking, maximum (not minimum) standards near bus stops, link revenue to transport improvements", 7)],
    f"Persons by car and two-wheeler in the peak hour = {cars:,.0f}; at {occ} persons per vehicle this is {veh:,.0f} vehicles. If half of them park in the centre: {park_veh:,.0f} vehicles x 25 m2 = {park_veh*25:,.0f} m2, which is about {park_area:.1f} hectares of the town centre, an expensive use of land that could otherwise be used for housing, shops or open space. A sensible policy: charge for parking and make the price higher in the core and at peak times so that short-stay users and shoppers get space; limit long-stay parking in the core; build shared or multi-level parking only if needed and place larger car parks at the edge with a bus link (park and ride); enforce rules so that footpaths and bus stops are not blocked; set maximum rather than minimum parking standards near bus stops; reserve spaces for the disabled and bicycle racks; use the revenue for buses and footpaths."),
 it("d) Suggest three measures to improve safety for pedestrians in the town centre.", 5,
    [("Any three with a reason (about 1.5 marks each): continuous, wide, unobstructed footpaths; safe crossings (zebra crossings, refuge islands, signals) at desire lines; traffic calming (speed humps, narrowed carriageway) and 30 km/h zones; street lighting; separation from parked vehicles; pedestrian-only streets at market hours", 5)],
    "Three useful measures are: continuous, wide footpaths free of parked vehicles and shop displays so that people need not walk on the carriageway; marked crossings with refuge islands or signals where people really cross (near schools, markets and bus stops); and traffic calming such as narrowed lanes, raised crossings and a 30 km/h limit in the centre. Good lighting, and closing the busiest market street to vehicles at peak hours, also make walking safer and more pleasant."),
]))
# ---- Case 2: housing in imaginary town
P0 = 24000; g = 0.035; yrs_n = 15; hh = 4.2
P15 = P0*(1+g)**yrs_n; hh_now = P0/hh; hh_f = P15/hh; new_hh = hh_f-hh_now
backlog = 600; units = new_hh+backlog
dens = 60; land = units/dens
mix = {"Affordable (below Nu 2.5 million)": 0.40, "Middle-income": 0.45, "Higher-income": 0.15}
dens_alt = 100; land_alt = units/dens_alt
c2 = (f"CASE II: Housing need in Town Q\nTown Q is an imaginary town with {P0:,} people. It is growing at {g*100}% per year, compounded, and is expected to continue so for {yrs_n} years. The average household has {hh} persons. At present {backlog} households live in overcrowded or unsafe dwellings and must be rehoused. The thromde wants to provide housing for all additional households and the backlog. A gross residential density of {dens} dwellings per hectare is proposed (including roads and open space). Most new households are young and have low or middle incomes, and many own no land.")
CASEL.append((c2, [
 it("a) Estimate the population after 15 years, the number of households now and then, and the total number of new dwellings required including the backlog.", 10,
    [(f"Future population = {P0:,} x (1.035)^{yrs_n} = {P15:,.0f}", 3), (f"Households: now {hh_now:,.0f}; future {hh_f:,.0f}; increase {new_hh:,.0f}", 4), (f"Total need = {new_hh:,.0f} + {backlog} = {units:,.0f} dwellings", 3)],
    f"Future population = {P0:,} x (1 + 0.035)^{yrs_n} = {P0:,} x {(1+g)**yrs_n:.3f} = {P15:,.0f}. Households now = {P0:,}/{hh} = {hh_now:,.0f}; households after 15 years = {P15:,.0f}/{hh} = {hh_f:,.0f}; the increase is {new_hh:,.0f} households. Adding the backlog of {backlog}, the town needs about {units:,.0f} new dwellings (about {units/yrs_n:,.0f} per year)."),
 it("b) Calculate the land required at the proposed density, and compare it with the land needed at a higher density of 100 dwellings per hectare. Discuss the advantages and disadvantages of the higher density for this hill town.", 15,
    [(f"Land at {dens} dwellings/ha = {units:,.0f}/{dens} = {land:,.1f} ha", 4), (f"Land at {dens_alt}/ha = {units:,.0f}/{dens_alt} = {land_alt:,.1f} ha; saving {land-land_alt:,.1f} ha", 4), ("Advantages: saves farmland/ forest/ steep slopes, shorter infrastructure, walkable, supports public transport, lower cost per unit", 3.5), ("Disadvantages: taller buildings and need for lifts/ structural control on slopes, pressure on services, loss of privacy/ open space/ traditional character, fire and seismic safety, social acceptance", 3.5)],
    f"Land at {dens} dwellings per hectare = {units:,.0f}/{dens} = {land:,.1f} ha. At {dens_alt} per hectare the land is {units:,.0f}/{dens_alt} = {land_alt:,.1f} ha, a saving of {land-land_alt:,.1f} ha. Advantages of the higher density: less farmland, forest and steep slope is taken for building; roads, water pipes and sewers are shorter and cheaper per dwelling; more people live within walking distance of services and bus stops; and the cost per unit is lower. Disadvantages: taller buildings on hill slopes need stronger structure and care for earthquakes and fire; water, sewer and school capacity must be raised; there is less open space and privacy and the traditional character of low-rise Bhutanese settlements may be lost; and people may not accept apartment living. A medium density near the centre and bus routes, with lower density at the edge, is a good compromise."),
 it("c) The thromde proposes the following mix of the new dwellings: " + ", ".join(f"{k} {int(v*100)}%" for k, v in mix.items()) + ". Calculate the number of dwellings in each category and recommend four measures to make the affordable dwellings really affordable and well located.", 15,
    [("Numbers: " + "; ".join(f"{k} {units*v:,.0f}" for k, v in mix.items()), 4), ("Measures (any four with a reason, about 2.75 marks each): land pooling to supply serviced plots with a reserved share for affordable use; rental housing and cooperatives; subsidised or long-term low-interest housing finance; standard small plots with core houses that grow; inclusionary rule (share of units in every large scheme); locate near jobs and bus routes; use of local materials and low-cost designs; transfer of FAR", 11)],
    "Numbers of dwellings: " + "; ".join(f"{k} {int(v*100)}% = {units*v:,.0f}" for k, v in mix.items()) + ". To keep the affordable dwellings affordable and well located the thromde can: (1) use land pooling to create serviced plots and reserve a share of the pooled land for affordable housing, so that land cost does not push prices up; (2) provide rental housing and support housing cooperatives for people who cannot buy; (3) work with banks on long-term, low-interest finance and subsidy for first-time owners; (4) allow small core houses on standard plots that families extend as their incomes grow, built with local materials and simple designs; and (5) require a share of affordable units in every large scheme and place them close to jobs, schools and bus routes so that low transport cost adds to affordability."),
 it("d) Describe how the thromde should involve the residents in preparing the housing plan and how it can finance the plan.", 10,
    [("Participation: community meetings, household survey, representatives of low-income groups, women, youth; real influence (partnership rather than information only); feedback on draft", 5), ("Finance: central government grants, thromde own revenue and land value capture (sale of reserved plots), housing finance institutions/ banks, cooperatives, PPP and beneficiary contribution", 5)],
    "Participation: the thromde should survey the households, hold meetings in each ward, invite representatives of low-income families, women, youth and renters, show the draft plan and record how comments changed it, so that people are partners and not only informed. Finance: a mix of central government support, the thromde's own revenue, income from selling or leasing the plots reserved in land pooling schemes (land value capture), loans from banks and housing finance institutions, contributions from cooperatives and the families themselves, and private developers under agreed rules for affordable units."),
]))
for c, (intro, items) in enumerate(CASEL, 1):
    assert sum(i[1] for i in items) == 50, sum(i[1] for i in items)
    Q += case_new(GROUP_TAG, c, T, intro, items, issues=[])
PATTERN = STANDARD
