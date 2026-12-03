"""ME Technical Paper III (Subject Specialisation Paper), Urban Planning, BCSE 2015 (exam 11 October 2015) - real paper
(PDF sent by the founder). Standard pattern, the same as the 2025 Urban Planning paper (the latest): 30 MCQs, 4 short
answers x 5, Case I or II x 50.
Re-layout: the 2015 paper prints no marks for the case parts, only "50 marks" per case. Case 1 (Smart Growth or New
Urbanism, parts a-d) is re-marked 8 + 20 + 12 + 10 = 50; Case 2 (Bajo or Khuruthang, parts a-d) is re-marked
8 + 12 + 15 + 15 = 50. The short answer kept (SAQ 3, scale) carries its printed part marks (1+4).
Printed-paper fixes: MCQ 6 option d 'The Road Act 2013 (XXXXXX)' -> 'The Road Act' (the year was a printing placeholder;
the answer, Child Protection Act, is unchanged); 'beatification' -> 'beautification', 'hierarchal' -> 'hierarchical',
MCQ 14 and the other texts are as printed.
Replaced by new MCQs (marked new): 1 and 2 (True/ False 'Bhutan has a Spatial Planning Act/ National
Land-use Plan' with 'Not sure/ I don't know' options - not four real options, and time-dependent), 3 (agency for urban
planning: key MoWHS, now the Ministry of Infrastructure and Transport), 4 (two types of Thromde declared by Parliament -
could not be confirmed against the options), 7 (minimum plot size in potential growth areas, LG Act 2009 - could not be
confirmed), 8 (maximum land pooling contribution under the Land Pooling Rules 2009 - web search (2 Dec 2026) found only
'up to 25%, not exceeding 30%' in an ADB project document and a 2018 Land Pooling and Readjustment Regulation: the rule
could not be confirmed and has changed, so replaced), 9 (a 'Guided Land Development' term - unclear source), 23 (E4
precinct figures of the Thimphu Structure Plan - could not be confirmed), 24 and 27 (photographs of a Bhutanese town and
a street - the identification cannot be verified), 29 (three-level road hierarchy - options ambiguous).
Repeats (already live for Urban Planning; recorded as 2015 appearances, not loaded, not padded): MCQ 15 (Transit Oriented
Development), 18 (City Beautiful, same stem), 19 (Lynch's five elements), 20 (New Urbanism fill-in, same stem), 22
(Thimphu Structure Plan principles), 26 (street definition, same stem), 28 (Universal Design), 30 (urban renewal
definition); short answers 1 (land pooling), 2 (zoning and precincts) and 4 (types of spatial plans).
Kept although a similar topic is live: MCQ 14 (400 m radius; the live one uses 350 m, so the area differs), MCQ 13/16/17
(different questions on Perry, TDR, Howard), Case 1 (Smart Growth or New Urbanism; the live New Urbanism case asks only
for the settlement and the benefits) and Case 2 (Bajo or Khuruthang, maps; the live Bajo case asks for SWOT, vision and
strategies).
So: 20 MCQs (11 real + 9 new), 1 short answer, Case 1 and Case 2. The nine new MCQs (general planning theory) are marked new.
Keys worked out by calculation: MCQ 11 (FAR 1 / coverage 0.5 = 2 storeys), MCQ 14 (area of a circle of 400 m radius =
pi x 400^2 = 502,655 m2 = 50.3 ha = 124 acres).
Figures: MCQ 12 transect (page 4) -> /papers/me/tech3-urban-2015-transect.png (labels read: T1 Natural, T2 Rural, T3
Suburban, T4 General Urban, T5 Urban Center, T6 Urban Core, DA Assigned District); MCQ 21 four-professions diagram
(page 5) -> /papers/me/tech3-urban-2015-professions.png; Case 2 maps (pages 10 and 12, Bajo and Khuruthang, stacked) ->
/papers/me/tech3-urban-2015-bajo-khuruthang-maps.png (legend read as printed; points 7 and 8 on the Khuruthang map are
not in its legend and are not used). The paper's photographs (pages 11 and 13) are stock/ Google images and are not
reproduced; the case text names what they show.
Flagged for a Bhutan urban planner (SAQ 2 c) was dropped as a repeat; this note is kept only as history): development controls near Tashichho Dzong - general principles only, no
rule numbers), and the Case 2 model answers (planning judgement, not rule-based).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import json, os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Urban Planning): BCSE 2015, batch 1"
GROUP_TAG = "urban2015"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "urban-planning"
ADDS_TO_PAPER = True  # 2025 is the latest Urban Planning paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2015 Main Examination, Technical Paper III, Urban Planning", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Urban Planning"

MCQ = json.dumps([
    {"n": 5, "stem": "Which of the following is not urbanization?", "opts": ["The movement of people from rural to urban areas with population growth equating to urban migration.", "The growth of cities into rural areas.", "The growth of cities and the transformation of society from agrarian to urban.", "The decrease in population due to rural-urban migration"]},
    {"n": 6, "stem": "Which amongst the following legislations is least relevant to urban planning?", "opts": ["The Child Protection Act", "The Land Act 2007", "The Local Government Act 2009", "The Road Act"]},
    {"n": 10, "stem": "Floor Area Ratio is the ratio of", "opts": ["Total floor area to Total plot area", "Total plot area to Total floor area", "Plinth area to site area", "Site area to plinth area"]},
    {"n": 11, "stem": "What would be the building height if Floor Area Ratio allowed is 1 with 50% plot coverage?", "opts": ["Four stories", "Two stories", "Three stories", "One storey"]},
    {"n": 12, "stem": "Which urban planning model does the illustration show?", "opts": ["Urban-rural transect model", "City transect model", "Density transect model", "Zoning transect model"]},
    {"n": 13, "stem": "As per Clarence Perry, which of the following is a unit considered to be within a walk-able distance of quarter-mile or 400 m radius?", "opts": ["A Local Area Plan", "A City Unit", "A Zoning Unit", "A Neighborhood Unit"]},
    {"n": 14, "stem": "What would be the area of a neighborhood if it is to be within walk-able distance of 400 m radius?", "opts": ["Approximately 151 acres", "Approximately 224 acres", "Approximately 124 acres", "Approximately 102 acres"]},
    {"n": 16, "stem": "Transfer of Development Rights which is also known as TDRs is a type of flexible zoning used for", "opts": ["Preserving historical areas and open spaces or limiting development in fragile areas", "Enabling economic opportunities and optimizing construction potentialities", "Providing more development rights", "None of the above"]},
    {"n": 17, "stem": "The Garden City Ideal formulated by Ebenezer Howard sought to raise the standard of health and comfort through providing a living environment that combined the best elements of", "opts": ["Nature and Human habitation", "Commercial and agricultural practices", "Gardens, parks and cities", "Town and country life styles"]},
    {"n": 21, "stem": "The missing profession of urban development in the diagram is", "opts": ["Structural Engineering", "Geo-informatics", "Urban Infrastructure Management", "Urban Design"]},
    {"n": 25, "stem": "The Structure Plans are implemented through", "opts": ["Local Area Plans", "Valley Development Plans", "Neighborhood Plans", "Sub-division Plans"]},
], ensure_ascii=False)

KEY = {
    5: ("d", "Urbanization is the growth of towns and the shift of people and society from rural to urban; a fall in population through rural-urban migration describes the rural area losing people, not urbanization."),
    6: ("a", "The Land Act, the Local Government Act and the Road Act all shape land, towns and roads; a child protection law is least relevant to physical planning."),
    10: ("a", "FAR = total floor area of all storeys / total plot area."),
    11: ("b", "FAR 1 means total floor area = plot area; with 50% coverage each floor is half the plot, so 1 / 0.5 = 2 storeys."),
    12: ("a", "The T1 (natural) to T6 (urban core) strip is the urban-rural transect used in SmartCode/ form-based codes."),
    13: ("d", "Clarence Perry's neighbourhood unit has a quarter-mile (about 400 m) radius so that the school and centre are within walking distance of all homes."),
    14: ("c", "Area = pi x 400^2 = 502,655 m2 = 50.3 ha; 1 acre = 4,047 m2, so about 124 acres."),
    16: ("a", "TDR moves development rights from a site to be protected (heritage, open space, fragile land) to a receiving area where more development is allowed."),
    17: ("d", "Howard's garden city combined the advantages of town (jobs, services) and country (nature, health): the 'town-country magnet'."),
    21: ("d", "Urban design is the field that sits between architecture, landscape architecture, city planning and civil engineering."),
    25: ("a", "Structure plans set the broad framework; local area plans carry them out on the ground."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix={12: {"image": "/papers/me/tech3-urban-2015-transect.png"}, 21: {"image": "/papers/me/tech3-urban-2015-professions.png"}}) + [
    new_mcq(1, T, "In the concentric zone model of urban structure, proposed by Ernest Burgess, the central business district lies", ["at the centre, with the zone of transition around it", "at the outer edge of the city", "along one radial transport line only", "in several separate nuclei"], "a",
            "Burgess's 1925 model has rings: the central business district, then the zone of transition, then working-class, residential and commuter zones. Hoyt's sector model and Harris and Ullman's multiple-nuclei model are the alternatives."),
    new_mcq(2, T, "Jane Jacobs' idea of 'eyes on the street' means that", ["streets are safer when they are overlooked by buildings with active frontages and used by many people", "every street should have a police post", "streets should be lit all night", "buildings should have no windows facing the street"], "a",
            "In 'The Death and Life of Great American Cities' (1961) Jacobs argued that mixed uses and active street frontages give natural surveillance and safety."),
    new_mcq(3, T, "Ian McHarg's method of 'design with nature' uses", ["overlaying maps of natural factors such as slope, soil, water and vegetation to find the most suitable land for development", "copying the plan of an earlier city", "a fixed grid for every site", "population forecasts only"], "a",
            "McHarg (1969) used transparent map overlays (the forerunner of GIS suitability analysis) to place development where the land is least sensitive."),
    new_mcq(4, T, "The Radburn layout, planned by Clarence Stein and Henry Wright, is known for", ["separating pedestrians from vehicles using superblocks, cul-de-sacs and a continuous park and footpath system", "a rectangular grid of through streets", "high-rise towers on a podium", "a circular road around a central market"], "a",
            "Radburn, New Jersey (1929) was a 'town for the motor age' with superblocks and homes facing a green back, with pedestrian paths passing under or over the roads."),
    new_mcq(5, T, "Walter Christaller's central place theory explains", ["the size, number and spacing of settlements according to the services they provide to their surroundings", "the design of street patterns", "the growth of suburbs along railways", "the layout of a neighbourhood unit"], "a",
            "Christaller (1933) showed that higher-order central places offering more specialised services are fewer and farther apart than lower-order places."),
    new_mcq(6, T, "Ebenezer Howard's Garden City was planned for a population of about", ["3,200", "32,000", "320,000", "3,200,000"], "b",
            "Howard's 'Garden City' (1898) was for about 32,000 people on 1,000 acres, set in a 5,000-acre agricultural belt."),
    new_mcq(7, T, "A satellite town is", ["a self-contained town built near, but separate from, a large city to take part of its growth", "a town that has lost its population", "a town on a mountain top", "a transit station"], "a",
            "Satellite towns relieve pressure on the main city while keeping their own jobs and services."),
    new_mcq(8, T, "Which of the following best describes the purpose of a bypass road around a town?", ["to take through traffic out of the town centre", "to give access to every plot", "to serve as a footpath", "to increase the traffic in the market"], "a",
            "A bypass diverts through (non-local) traffic away from the built-up area, reducing congestion, noise and danger in the centre."),
    new_mcq(9, T, "Net residential density, as opposed to gross density, is calculated by dividing the number of dwellings by", ["the area of residential plots only", "the total area of the town including roads and open space", "the number of roads", "the area of the whole district"], "a",
            "Net density counts only the land in residential use; gross density includes roads, open space and other uses, so it is lower."),
]

Q += [
    saq(3, T, """Scale in planning.
a) What is 'scale'? (1 mark)
b) How is scale important in urban planning? (4 marks)""",
        [("a) Scale: the ratio of a distance on a map/ drawing to the real distance (or the size of an element/ area planned relative to people or its surroundings)", 1),
         ("b) Importance: plans at different scales (national, regional, town, local area, site) show different levels of detail; the scale chosen decides what can be shown; ensures accurate measurement of land, roads, plots; human scale of streets and buildings affects comfort and character; consistency between plans; scale matches the type of decision", 4)],
        """a) Scale has two common meanings. On a map or drawing it is the ratio between a distance on the drawing and the real distance on the ground (for example 1:1000). In design it is the size of a building, street or space in relation to people and to its surroundings.
b) Scale is important in urban planning because: (1) different planning levels need different map scales - a national or regional plan uses small scales (for example 1:50,000 or smaller) to show broad patterns, a structure plan a medium scale, and a local area plan or layout a large scale (for example 1:1,000 or 1:500) to show plots, roads and services; (2) the scale decides how much detail can be shown and so what decisions can be made from the plan; (3) correct scale allows accurate measurement of areas, distances, plot sizes and road widths for design, land pooling and cost estimates; (4) the human scale of streets, buildings and public spaces (height-to-width ratio, plot sizes) decides whether a place is comfortable, walkable and in harmony with its setting and heritage; (5) keeping plans at consistent scales lets them be overlaid and linked from one level to the next."""),
]

C1 = """Case 1
The principles of Smart Growth and New Urbanism are widely used in the preparation of urban development plans. Choose either Smart Growth or New Urbanism and answer the questions below."""
C2 = """Case 2
Bajo Town of Wangdue Phodrang and Khuruthang Town of Punakha have often been criticised and discussed as towns not to be copied elsewhere in Bhutan. Imagine that you have been hired as an urban planner to study the towns, analyse the problems and recommend interventions. Choose either Bajo Town or Khuruthang Town and, using the maps and pictures attached, answer the questions below.
(The maps show Bajo Town as a regular block of buildings on a terrace above the Punatsangchu river, with Bajo HSS, Bajo village, the temporary Dzong, the Tencholing army training centre, the RBP colony, Wangduephodrang Dzong, Wangdue bridge and Rinchengang village around it; and Khuruthang Town on the river bank at the confluence of the rivers, with a vegetable market, the Khuru bridge, a resort, paddy fields and a lhakhang. The paper's photographs show street and aerial views of both towns.)"""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("a) Outline the principles of the approach you have chosen (Smart Growth or New Urbanism).", 8,
       [("Name the chosen approach and its idea (1)", 1), ("At least six principles correctly stated (1 each; e.g. New Urbanism: walkability, connectivity, mixed use and diversity, mixed housing, quality architecture and urban design, traditional neighbourhood structure, increased density, smart transportation, sustainability, quality of life)", 6), ("Clear, organised outline", 1)],
       """I choose New Urbanism, a movement from the 1980s-90s that aims to restore compact, walkable, mixed-use communities. Its main principles (from the Charter of the New Urbanism) are: (1) Walkability - most daily needs within a 10-minute walk, with pedestrian-friendly streets; (2) Connectivity - an interconnected street network, short blocks and a hierarchy of streets and paths; (3) Mixed use and diversity - shops, homes, offices and civic buildings in the same area; (4) Mixed housing - a range of types and prices; (5) Quality architecture and urban design - beauty, human scale, public spaces and a sense of place; (6) Traditional neighbourhood structure - a clear centre and edge, with public space at the centre; (7) Increased density - for efficient land and transport; (8) Smart transportation - public transport and cycling linking neighbourhoods; (9) Sustainability - minimal environmental impact, energy efficiency and open space; (10) Quality of life - all of the above together make better places to live."""),
    it("b) Critically evaluate at least five of the principles for their effectiveness in raising the quality of life.", 20,
       [("Five principles each evaluated (4 marks each: how it raises quality of life (2), a limitation or condition (1), an example or evidence (1))", 20)],
       """(i) Walkability: walking for daily needs saves time and money, improves health and reduces car pollution and accidents. It works only if the distances, slopes and weather are suitable and if shops and jobs are really nearby; in hilly towns walking is harder. (ii) Connectivity: a connected grid shortens trips, spreads traffic and gives emergency services more routes, but it can bring through traffic into residential streets unless the street hierarchy is respected. (iii) Mixed use: homes near shops and workplaces keep streets lively and safe through the day and cut travel; it needs good control to avoid noise and conflict between uses. (iv) Mixed housing: different incomes and ages live together, which reduces segregation and supports a community; it is weakened if land and housing prices push low-income people out. (v) Quality design and public space: attractive streets, plazas and parks give identity, social meeting places and pride; good design costs money and needs strong design codes. (vi) Density: more people near services makes transport, water and sewerage cheaper and saves farmland, but too much density without open space and parking lowers comfort. Overall the principles raise quality of life when applied together and adapted to local climate, terrain and culture; critics note that design alone cannot create community and that the results can be costly and exclusive."""),
    it("c) Relate the principles to an existing settlement in Bhutan (a town you are familiar with).", 12,
       [("Settlement named and briefly described (location, size, setting)", 2), ("At least four principles matched with real features of the town (2 each)", 8), ("Specific, correct examples (streets, plaza, market, mix of uses)", 2)],
       """Example: Thimphu (answers may use any Bhutanese town the candidate knows well). Walkability: the town centre around Norzin Lam, the clock tower square and Changlimithang is compact and many shops, offices and services are within a short walk; footpaths and pedestrian zones have been added. Mixed use: shops and restaurants on the ground floors with offices and homes above is the usual building form, which keeps the centre active. Quality design: building rules require traditional Bhutanese architecture, giving a strong sense of place. Public space: the clock tower square, Changlimithang grounds and riverside paths act as civic places. Connectivity and transport: a city bus service links the neighbourhoods and local area plans provide road networks. Mixed housing: the housing colonies and local area plans include different plot sizes. A candidate should name the town, say which principle is met by which real feature, and be consistent."""),
    it("d) In the town you have chosen, discuss the shortcomings in relation to the principles and propose improvements.", 10,
       [("At least three shortcomings tied to principles (e.g. traffic congestion/ lack of parking vs walkability; slope and few footpaths; segregation by income; poor public space; heights)", 5), ("Matching proposals (1.5 each, three or more)", 5)],
       """Shortcomings (Thimphu example): (1) Growing car use and shortage of parking crowd the core streets and discourage walking - propose parking at the edges, park-and-ride, more frequent buses and pedestrian priority streets. (2) Steep slopes and narrow or broken footpaths make walking between neighbourhoods hard - propose continuous, covered footpaths, stairs and ramps and universal design. (3) Housing is expensive for low- and middle-income households, so the town is not truly mixed - propose affordable housing, rules for a share of low-cost units in local area plans. (4) Some newer areas are mainly residential with few local shops and open spaces - propose local centres and neighbourhood parks. (5) Tall buildings and weak control in places spoil the human scale - propose firm height and design rules. Each proposal should link to a principle (walkability, mixed use, mixed housing, quality design) and be practical."""),
])
Q += case(GROUP_TAG, 2, T, C2, image="/papers/me/tech3-urban-2015-bajo-khuruthang-maps.png", items=[
    it("a) Outline the methodology or process of carrying out the study of the town you have chosen (Bajo or Khuruthang).", 8,
       [("Set the aim, scope and team; collect plans, maps and regulations (2)", 2), ("Survey: site survey of land use, building use/ condition, roads, parking, services, open space, river, hazards; photographs (2)", 2), ("Consultation with residents, shopkeepers, Thromde/ Dzongkhag and agencies (2)", 2), ("Analysis (SWOT, problems and causes), proposals, report and timeline (2)", 2)],
       """1. Define the aim, boundary and work plan; form a team (planner, urban designer, engineers, GIS surveyor).
2. Desk study: collect the town plan, base maps and satellite images, the building and planning rules, and earlier reports.
3. Field survey: map land use, building types, heights and condition, roads and traffic, parking, footpaths, water, sewerage, drainage and waste, open spaces, the river edge, flood and slope hazards, and surrounding villages; take photographs.
4. Consultation: meet residents, shopkeepers, owners, the Thromde or Dzongkhag, and agencies such as the police and tourism.
5. Analysis: identify strengths, weaknesses, opportunities and threats and the causes of the main problems.
6. Proposals, draft report, review with stakeholders, and an implementation plan with costs and a timeline."""),
    it("b) List issues and problems related to the town.", 12,
       [("Any six issues, 2 marks each (issue + why it is a problem)", 12)],
       """Example for Khuruthang (a candidate may choose Bajo): (1) Site on the flood-prone river bank and valuable paddy land - risk of flooding and loss of farmland. (2) Cramped, rectangular blocks with small plots and narrow lanes - poor ventilation, light and fire access. (3) Very little open space, no plaza or park; the town looks like rows of buildings. (4) Monotonous, uniform buildings without the character of the valley's traditional settlements. (5) Poor road hierarchy: the through road passes through the commercial core, with congestion and conflict with pedestrians; limited parking. (6) The vegetable market and bus facilities are poorly placed or not integrated; weak links to the bridge and riverfront. (7) Services (drainage, sewerage, solid-waste) not matched to a fast-growing population. (8) The town is cut off from the surrounding villages and the lhakhang, and lacks public facilities. For Bajo: the town is a large, regular grid of identical blocks on a terrace far from the Dzong and the old village, with a long distance to jobs and services, and dependence on private cars."""),
    it("c) Illustrate with sketches how the town would have been if those issues, problems and deficiencies had been known and included in the plan.", 15,
       [("Sketch plan showing improved layout: road hierarchy and main street, central plaza/ open spaces, riverside buffer (4)", 4), ("Plot and block design: varied block sizes, mixed use, setbacks, building height control (3)", 3), ("Link with surroundings: paddy land and village retained, lhakhang/ heritage and views protected, bridge and market integrated (3)", 3), ("Services and parking planned (2)", 2), ("Labels, scale/ north point, brief explanation (3)", 3)],
       """Sketch plan (described): a main street with shops on the ground floor leads to a central plaza and a public market near the bridge; a landscaped flood buffer and promenade is kept along the river, with no building in the flood zone; blocks are of different sizes with lanes, plots of varied size for housing, shops and offices; parking areas at the entrance and behind the main street; schools, clinic and community facilities within walking distance; paddy fields and the lhakhang kept as open and cultural landmarks with their views protected; footpaths and stairs follow the slope; drainage and sewer lines in the road reserves. A section sketch shows buildings of two to four storeys with traditional roofs and windows, set back from the street with a continuous footpath. Marks are given for a clear, labelled sketch and a short explanation of how each feature solves a problem listed in (b)."""),
    it("d) Now that the town plan is implemented, suggest your proposals to improve the outlook of the town. Use as many sketches as possible to explain your ideas.", 15,
       [("At least five practical proposals, 2 marks each (e.g. facade and signboard control, street trees and landscaping, plaza/ park creation by redeveloping vacant land, parking and traffic management, riverfront improvement, pedestrian paths, lighting, public toilets)", 10), ("Sketches or sketch descriptions for them", 3), ("Phasing and who implements (Thromde, owners, community)", 2)],
       """Proposals for the built town: (1) Facade improvement - paint and traditional details (rabsel windows, roofs) and uniform signboards. (2) Street trees, planting and street furniture to soften the hard blocks. (3) Create a plaza and small parks on vacant or leftover land, or by converting a block, as meeting places. (4) Traffic and parking management - one-way streets, parking at the edges, safe crossings, covered footpaths. (5) Riverfront improvement - a promenade with a flood-safe edge and viewing areas. (6) Link the town with the surrounding villages, the lhakhang and the bridge by pedestrian paths. (7) Better lighting, public toilets, waste bins and drainage. (8) Allow infill, uses and extra floors on selected plots with design rules to bring activity. Sketches: a before-and-after street elevation showing the facade changes and trees; a plan of the plaza; a section of the riverfront promenade. Implementation is phased, led by the Thromde with owners' and community's help, starting with low-cost, quick improvements (facades, planting, lighting)."""),
])

PATTERN = STANDARD
