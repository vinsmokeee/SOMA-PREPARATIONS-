"""ME Technical Paper III (Subject Specialisation Paper), Architecture, BCSE 2016 - real paper (PDF sent by the founder; exam held 2 Oct 2016).
Standard pattern, same as the 2025 Architecture paper (the latest), so it is ADDED to the pattern. The 2016 paper already has the
latest layout (30 MCQ x 1, 4 short answers x 5, Section B Case 1 or Case 2 x 50): no re-layout of marks was needed. Case 1 is
loaded as two case questions (20 + 30) and Case 2 as its five printed deliverables (2 + 4 + 2 + 12 + 30); short answer 2 is shown
as two parts (definition 2 + calculation 3).
Repeats (same question already live for Architecture; recorded as 2016 appearances, NOT loaded and not padded): MCQ 3 (MEP =
2019 MCQ), MCQ 16 (1:2:4 concrete ratio = 2021 MCQ), MCQ 20 (one decimal = 2019 MCQ), MCQ 27 (first coat in painting = 2023
and 2024 MCQ). Part I therefore has 26 MCQs here. Short answer 3 (factors in site analysis) is close to the 2024 Case question on
site analysis but is a 5-mark list, not the same question: kept.
Replaced by new MCQs of the same kind (marked new): 4 (minimum habitable room height in low altitude, 'Bhutan Building Rules
2012' - no such rules found and the figure cannot be confirmed; the 2002 rules were replaced by the Bhutan Building Regulation
2018), 8 (Building Colour Code 2014 for Thimphu - text not found; five options), 10 (roof slope in the Bhutanese Architecture
Guidelines - guideline text not found; secondary sources give about 12-15 degrees, which matches no option uniquely), 11 (hotel
design approval by the Tourism Council of Bhutan - out of date: the TCB was replaced by the Department of Tourism in 2022), 19
(registration of architects - body has changed since 2016 and cannot be confirmed), 21 (unit used by sawmills - cubic feet and
cubic metres both in use), 28 (stair element X - the arrow in the sketch could mean the baseboard (skirting) or the stringer),
30 (mortar working time - standards differ: 30 min to 2.5 h).
Short answer 4 (label the 10 numbered rabsey cornice elements) is replaced by a new short answer of the same kind (marked new):
the list of elements to label is missing from the paper and the names of the ten numbered layers cannot be confirmed
(new: king post truss members and labelled sketch; rammed earth was avoided as it is already a live MCQ).
Web checks (founder rule 1 Dec 2026): MCQ 6 - right of way 50 ft from the centreline for national highways under the Road Act
2013 (The Bhutanese, 'Road right of way rules under scrutiny...', https://thebhutanese.bt/road-right-of-way-rules-under-scrutiny-as-mps-raise-issues-of-inconsistency-renovation-limits-and-lack-of-compensation/).
MCQ 23 - Bogh (Bho) is supported by Pem and Choetse with Dhung (Zumchu) below, and Choetse is above Pem, so bottom to top Dung,
Pem, Chotsi, Bho (MoWHS Bhutanese architecture guidelines text as quoted on Facts and Details, 'Elements in Bhutanese
architecture', https://factsanddetails.com/south-asia/Bhutan/Arts_Culture_Sports_Bhutan/entry-7917.html) - order inferred
from the text: an architect should confirm. MCQ 14 - the Supreme Court of Bhutan complex was designed by Christopher Charles
Benninger Architects (CCBA).
Figures (cropped from the paper): MCQ 9 scaffolding photo (tech3-architecture-2016-scaffolding.png), MCQ 13 Fallingwater photo
(tech3-architecture-2016-photo.png), MCQ 24 water-closet table (tech3-architecture-2016-wc-table.png), MCQ 25 hinge detail
(tech3-architecture-2016-hinge.png), MCQ 29 three brick walls a-c (tech3-architecture-2016-brick-walls.png).
MCQ 24 assumes the 4,000 seats are half men and half women (2,000 women), as the table is per sex.
Drawing answers are sketched on paper and uploaded as photos.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Architecture): BCSE 2016, batch 1"
GROUP_TAG = "arch2016"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "architecture"
ADDS_TO_PAPER = True  # 2025 is the latest Architecture paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2016 Main Examination, Technical Paper III, Architecture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Architecture"

MCQ = r"""[
{
"n": 1,
"stem": "In Architectural floor plans, the broken line that appears approximately 1200mm outside the exterior wall represents ____________.",
"opts": [
"Sidewalk",
"Roof Overhang",
"Household drain",
"None of the above."
]
},
{
"n": 2,
"stem": "The architectural drafter begins a set of drawings by drawing the _________ first.",
"opts": [
"Foundation Plan",
"Floor Plan",
"Elevations",
"Building Sections"
]
},
{
"n": 3,
"stem": "With reference to building services, an abbreviation MEP stands for",
"opts": [
"Mechanical, Electrical, Plumbing",
"Machine, Electrical, Piping",
"Machines, Electronics, Piping",
"Machineries, Electrical, Plumbing"
]
},
{
"n": 4,
"stem": "As per Bhutan Building Rules 2012, the minimum height of habitable room in low altitude is _________.",
"opts": [
"2750mm",
"2800mm",
"2540mm",
"2700mm"
]
},
{
"n": 5,
"stem": "M20 concrete mixing ratio refers to",
"opts": [
"1:1.5:3",
"1:2:3",
"1:2:4",
"None of the above."
]
},
{
"n": 6,
"stem": "As per Bhutan Road Act 2013, the right of way for building construction along National High Way on either side is _____________from the centreline of road.",
"opts": [
"30 feet",
"25 feet",
"20 feet",
"50 feet"
]
},
{
"n": 7,
"stem": "The plinth area of a building is 10,000 square feet, has 5 stories, and the site is 100,000 square feet. What is the FAR for the site in this instance?",
"opts": [
"0.45",
"0.40",
"0.10",
"0.50"
]
},
{
"n": 8,
"stem": "As per Building Color Code of Bhutan 2014, which is NOT the color of exterior walls of buildings in Thimphu Thromde?",
"opts": [
"White",
"Mud Color",
"Pink",
"Light Brown",
"Exposed Stone Masonry with its natural color depending on the stone and masonry type without any plaster"
]
},
{
"n": 9,
"stem": "The temporary structural members used in construction of building as seen in picture beside is called as _______________.",
"opts": [
"Bamboo Member",
"Supporting Structure",
"Scaffolding",
"Supporting Post"
]
},
{
"n": 10,
"stem": "As per the Bhutanese Architectural Guidelines 2015, the recommended roof angle of slope___________.",
"opts": [
"11 deg-18 deg",
"12 deg-18 deg",
"10 deg-15 deg",
"10 deg-18 deg"
]
},
{
"n": 11,
"stem": "For classification of hotels, the proposed architectural design of hotel needs to be approved by __________________________.",
"opts": [
"Tourism Council of Bhutan",
"Hoteliers Association of Bhutan",
"Thimphu Thromdey",
"Bhutanese Institute of Architects"
]
},
{
"n": 12,
"stem": "Which Architect said, “form ever follows functions”?",
"opts": [
"Frank Lloyd Wright",
"Louis Sullivan",
"Walter Gropious",
"B.V. Doshi"
]
},
{
"n": 13,
"stem": "The photograph shown beside is the one of the best known works of renowned Architect called",
"opts": [
"Frank Lloyd Wright",
"Le Corbusier",
"Louis Sullivan",
"None of the above"
]
},
{
"n": 14,
"stem": "The Architectural firm who did planning and design of the Royal Supreme Court Complex of Bhutan is",
"opts": [
"Gandhara Consultancy Firm",
"United Consultancy Firm",
"Christopher Charles Benninger Architects",
"None of the above."
]
},
{
"n": 15,
"stem": "_________________ first used the term “organic architecture” in an Architectural Record.",
"opts": [
"D.V. Doshi",
"Le Corbusier",
"Frank Lloyd Wright",
"Walter Gropious"
]
},
{
"n": 16,
"stem": "The concrete mixing ratio of 1:2:4 is to be understood as",
"opts": [
"1 sand :2 cement: 4 aggregates",
"1 cement : 2 sand : 4 aggregates",
"1 cement : 2 aggregates : 4 sand",
"None of the above."
]
},
{
"n": 17,
"stem": "The oldest Dzong of Zhabdrung era in the country is",
"opts": [
"Pungthang Dechen Phodrang Dzong in Punakha.",
"Semtokha Dzong in Thimphu.",
"Trashichodzong in Thimphu.",
"Jakar Dzong in Bumthang."
]
},
{
"n": 18,
"stem": "The first Buddhist temples built in the country are",
"opts": [
"Jampa Lakhang in Bumthang & Kyichu Lakhang in Paro.",
"Jampa Lakhang in Bumthang & Taktshang in Paro.",
"Kyichu Lakhang in Paro & Tharpaling Monastery in Bumthang.",
"None of the above."
]
},
{
"n": 19,
"stem": "To practice architecture in the Bhutan, Architects need to register with the",
"opts": [
"Construction Development Board.",
"Bhutanese Institute of Architects.",
"Thimphu Thromde.",
"Ministry of Works & Human Settlement."
]
},
{
"n": 20,
"stem": "In land measurement, one decimal is equal to",
"opts": [
"435.60 sq. ft",
"560.00 sq. ft",
"435.00 sq. ft",
"560.50 sq. ft"
]
},
{
"n": 21,
"stem": "Normally, the Sawmill use _______________ (unit) to measure the quantity of sawn timber:",
"opts": [
"Cubic Meter.",
"Cubic Centimeter.",
"Cubic Feet.",
"None of the above."
]
},
{
"n": 22,
"stem": "For solar energy gain, the maximum window opening is to face",
"opts": [
"South",
"North",
"East",
"West"
]
},
{
"n": 23,
"stem": "In traditional Bhutanese Rabsey, the correct order of elements from bottom to top is",
"opts": [
"Dung, Bho, Pem, Chotsi.",
"Dung, Pem, Chotsi, Bho",
"Pem, Bho, Chotsi, Dung",
"Pem, Chotsi, Dung, Bho"
]
},
{
"n": 24,
"stem": "Based on the table alongside, the minimum numbers of water closets required for women in a theatre with a seating capacity of 4,000 is",
"opts": [
"25",
"29",
"28",
"27"
]
},
{
"n": 25,
"stem": "The type of door hinge in the construction drawing beside is a",
"opts": [
"Full mortise",
"Full surface",
"Half mortise",
"Half surface"
]
},
{
"n": 26,
"stem": "Which of the following methods of bidding is used on most Government projects?",
"opts": [
"Direct Contract",
"Negotiated directly",
"Invited from short listed contractors",
"Public invitation"
]
},
{
"n": 27,
"stem": "In painting a wall surface, the first coat applied on fresh wall is called",
"opts": [
"Base coat",
"Under coat",
"Primer",
"None of the above."
]
},
{
"n": 28,
"stem": "What is the term for staircase element indicated at X in the sketch beside?",
"opts": [
"Riser",
"Stringer",
"Baseboard",
"Handrail"
]
},
{
"n": 29,
"stem": "The architect has specified that the contractor build a sample brick wall using a English Bond. Which of the following walls satisfies the specifications?",
"opts": [
"Wall a",
"Wall b",
"Wall c",
"None of the above"
]
},
{
"n": 30,
"stem": "What is the maximum time period that mortar can be used before hydration has damaged effect on its final strength?",
"opts": [
"½ to 1 ½ hours.",
"2 to 3 ½ hours.",
"3 ½ to 4 ½ hours.",
"4 to 6 hours."
]
}
]"""

IMG = "/papers/me/tech3-architecture-2016-"
FIX = {
    9: {"stem": "The temporary structural members used in the construction of the building seen in the picture are called", "image": IMG + "scaffolding.png"},
    13: {"stem": "The building in the photograph is one of the best-known works of which renowned architect?", "image": IMG + "photo.png"},
    15: {"stem": "Which architect first used the term \"organic architecture\" in the Architectural Record?", "opts": ["B.V. Doshi", "Le Corbusier", "Frank Lloyd Wright", "Walter Gropius"]},
    24: {"stem": "Based on the table shown, what is the minimum number of water closets required for women in a theatre with a seating capacity of 4,000 (half men, half women)?", "image": IMG + "wc-table.png"},
    25: {"stem": "The type of door hinge in the construction drawing shown is a", "image": IMG + "hinge.png"},
    29: {"stem": "The architect has specified that the contractor build a sample brick wall using English bond. Which of the walls shown (a, b, c) satisfies the specification?", "image": IMG + "brick-walls.png"},
}
KEY = {
    1: ("b", "On a floor plan a dashed line about 1.2 m (2-4 ft) outside the exterior wall shows the roof overhang (eaves) above the cutting plane."),
    2: ("b", "The floor plan is drawn first; foundation plan, elevations and sections are developed from it."),
    5: ("a", "M20 nominal mix is 1 cement : 1.5 sand : 3 coarse aggregate."),
    6: ("d", "Under the Road Act 2013 the right of way is 50 ft from the centreline for national highways (30 ft dzongkhag roads, 20 ft farm roads)."),
    7: ("d", "FAR = total floor area / site area = (10,000 x 5) / 100,000 = 0.50."),
    9: ("c", "Temporary platforms and frames (here bamboo) erected for working at height are scaffolding."),
    12: ("b", "Louis Sullivan wrote 'form ever follows function' (1896)."),
    13: ("a", "The photo is Fallingwater (Pennsylvania, 1936-39) by Frank Lloyd Wright."),
    14: ("c", "The Supreme Court complex in Thimphu was designed by Christopher Charles Benninger Architects (CCBA)."),
    15: ("c", "Frank Lloyd Wright used 'organic architecture' in his 1908 Architectural Record essay 'In the Cause of Architecture'."),
    17: ("b", "Semtokha Dzong (1629) is the oldest dzong built by Zhabdrung Ngawang Namgyal."),
    18: ("a", "Jampa Lhakhang (Bumthang) and Kyichu Lhakhang (Paro) were built in the 7th century by King Songtsen Gampo."),
    22: ("a", "In the northern hemisphere the sun is in the southern sky, so south-facing windows gain most solar heat."),
    23: ("b", "Bottom to top: Dung (Zumchu), Pem, Chotsi (Choetse), Bho (Bogh) - the bho cornice is supported by pem and chotsi above the dung."),
    24: ("b", "2,000 women: 13 for the first 400, plus (2,000 - 400)/100 = 16 more, so 29."),
    25: ("a", "Both hinge leaves are set into the door edge and the jamb, only the knuckle shows: a full mortise hinge."),
    26: ("d", "Most government works are procured by open (public) tender."),
    29: ("b", "Wall b has alternate whole courses of stretchers and headers: English bond (a is stretcher bond, c is Flemish bond)."),
}
T = TOPIC
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "In a load-bearing wall, the damp-proof course (DPC) is normally laid at", ["plinth level", "lintel level", "sill level", "roof level"], "a",
            "The DPC is laid at plinth level to stop ground moisture rising up the wall by capillary action."),
    new_mcq(2, T, "A colour scheme that uses two colours lying directly opposite each other on the colour wheel (for example red and green) is called", ["complementary", "analogous", "monochromatic", "triadic"], "a",
            "Complementary colours are opposite each other on the colour wheel; analogous colours are next to each other."),
    new_mcq(3, T, "A roof that rises 1 m over a horizontal run of 4 m has a slope of about", ["14 degrees", "25 degrees", "45 degrees", "4 degrees"], "a",
            "tan θ = 1/4 = 0.25, so θ ≈ 14°."),
    new_mcq(4, T, "A door on a fire escape route should normally open", ["in the direction of escape (outwards from the room)", "inwards into the room", "only by sliding", "only by revolving"], "a",
            "Escape doors open in the direction of travel so that people pressing against them can get out quickly."),
    new_mcq(5, T, "A bill of quantities (BOQ) is", ["a document listing each item of work with its quantity, used by contractors to price a tender", "the architect's schedule of fees", "the list of drawings in a set",
            "the contractor's insurance policy"], "a", "The BOQ itemises the work with measured quantities so that all bidders price the same work."),
    new_mcq(6, T, "One cubic metre is approximately equal to", ["35.3 cubic feet", "10.8 cubic feet", "3.3 cubic feet", "27.0 cubic feet"], "a",
            "1 m = 3.281 ft, so 1 m³ = 3.281³ ≈ 35.3 ft³."),
    new_mcq(7, T, "In a staircase, the vertical face of a step between two treads is called the", ["riser", "tread", "nosing", "baluster"], "a",
            "The riser is the vertical part of a step; the tread is the horizontal part and the nosing its projecting edge."),
    new_mcq(8, T, "According to the Indian Standard for ordinary Portland cement, the initial setting time should be not less than", ["30 minutes", "10 minutes", "600 minutes", "24 hours"], "a",
            "OPC initial setting time is at least 30 minutes, final setting time at most 600 minutes (IS 269/ IS 4031)."),
]
Q += [
    saq(1, T, "List down the rules/codes/regulations you may refer to while doing hotel design in a core municipal area. (5 marks)",
        [("Planning: Structure Plan/ Local Area Plan and Development Control Regulations of the Thromde (precinct use, FAR, coverage, height, setbacks, parking)", 1.5),
         ("Building: Bhutan Building Regulation (formerly Bhutan Building Rules 2002), Bhutanese Architecture Guidelines (traditional features, roof, colour), Bhutan Building Code/ structural and seismic codes (IS 1893, IS 456)", 1.5),
         ("Services and safety: fire safety rules, plumbing/ sanitation and water supply rules, electrical rules, accessibility guidelines for persons with disabilities", 1),
         ("Sector and environment: hotel classification standards of the tourism authority (Department of Tourism), environmental clearance (Environmental Assessment Act), Road Act right of way", 1)],
        """Rules/ codes to refer to for a hotel in a core municipal area:
1. The Thromde's Structure Plan and Local Area Plan (LAP) of the precinct and its Development Control Regulations - permitted use, FAR, ground coverage, number of storeys/ height, setbacks, parking and access.
2. The Bhutan Building Regulation (replaced the Bhutan Building Rules 2002) and the building permit procedure of the Thromde.
3. The Bhutanese Architecture Guidelines (traditional elements, rabsel, roof, cornices) and the building colour code.
4. Structural codes - Bhutan Building Code/ standards, IS 456 (concrete), IS 1893 (earthquake design), IS 875 (loads).
5. Fire safety rules (escape routes, fire exits, fire-fighting equipment), plumbing, sanitation and water-supply rules, electrical rules.
6. Accessibility guidelines for persons with disabilities.
7. Hotel classification standards of the tourism authority (now the Department of Tourism) - room sizes, facilities, star rating requirements.
8. Environmental clearance under the Environmental Assessment Act, and the Road Act (right of way) if the site is along a highway.""", issues=["Bhutan rules and their current names change: the examiner should accept the version in force."]),
    saq(2, T, """Answer the following on site coverage.
a) In relation to plot size and proposed building plinth area, what is meant by site coverage? (2 marks)
b) Calculate the site coverage, in percentage, for a plot of 0.1150 acres and a building plinth area of 2,500 square feet. (3 marks)""",
        [("a) Site (ground) coverage = plinth (ground floor built-up) area / plot area x 100%; regulated by the precinct to keep open space", 2),
         ("b) 0.1150 acre x 43,560 sq ft = 5,009.4 sq ft; coverage = 2,500 / 5,009.4 x 100 = 49.9% (about 50%)", 3)],
        """a) Site coverage (ground coverage) is the part of the plot covered by the building at plinth level, expressed as a percentage of the plot area: site coverage = (plinth area / plot area) x 100%. Regulations limit it (e.g. 40-50% in residential precincts) to keep open space, light, ventilation and drainage.
b) 1 acre = 43,560 sq ft, so the plot = 0.1150 x 43,560 = 5,009.4 sq ft.
Site coverage = 2,500 / 5,009.4 x 100 = 49.9%, i.e. about 50% of the plot is covered."""),
    saq(3, T, "List down the important factors you need to consider while doing site analysis. (5 marks)",
        [("Physical: location, size and shape, topography/ slope and contours, soil and geology, hydrology/ drainage, vegetation", 1.5),
         ("Climate: sun path and orientation, wind, rainfall, temperature, microclimate", 1),
         ("Context and access: roads, access and circulation, neighbouring buildings, views, noise, landmarks", 1),
         ("Services and legal: water, sewer, electricity, telecom; zoning/ precinct rules, FAR, setbacks, height, right of way, ownership", 1),
         ("Cultural/ social and hazards: heritage and sacred sites, community, landslide/ flood/ earthquake risk", 0.5)],
        """Factors in site analysis:
1. Location, plot size, shape and boundaries.
2. Topography - slope, contours, levels.
3. Soil and geology - bearing capacity, rock, stability, landslide risk.
4. Hydrology - drainage, streams, flood risk, water table.
5. Climate - sun path and orientation, prevailing wind, rainfall, temperature, microclimate.
6. Vegetation and existing trees, wildlife.
7. Access and circulation - roads, entrances, pedestrian and vehicle movement, parking.
8. Context - neighbouring buildings and their heights, views to and from the site, noise and pollution sources.
9. Utilities - water supply, sewerage, storm drains, electricity, telecommunication.
10. Legal and planning controls - land use/ precinct, FAR, coverage, setbacks, height, right of way, ownership and easements.
11. Cultural and social factors - heritage or sacred sites, local traditions, community needs.
12. Natural hazards - earthquake zone, landslides, floods."""),
    dict(saq(4, T, """A king post truss is a common timber roof truss for spans of about 5-8 m.
a) Name the main members of a king post truss and state the function of each. (3 marks)
b) Draw a labelled elevation of a king post truss resting on the walls. (2 marks)""",
        [("a) Principal rafters (inclined, carry roof load in compression), tie beam (horizontal, holds the feet of the rafters together in tension), king post (central vertical, hangs the tie beam - tension), struts (support the rafters at mid-length - compression); also purlins, ridge, common rafters, wall plate, straps/ bolts", 3),
         ("b) Sketch: triangle of two principal rafters and tie beam, central king post, two struts, ridge at apex, purlins on rafters, wall plates on the walls; labelled", 2)],
        """a) Members and functions: tie beam - the horizontal bottom member joining the feet of the principal rafters; it resists their outward thrust (tension) and may carry a ceiling. Principal rafters - the two inclined members carrying the purlins and roof load to the supports (compression). King post - the central vertical member from the apex to the tie beam; it holds up the middle of the tie beam (tension) and gives the struts a base. Struts - inclined members from the foot of the king post to the middle of the rafters, reducing their span and bending (compression). Other parts: ridge piece at the apex, purlins across the trusses carrying the common rafters/ roofing, wall plates on which the truss sits, and iron straps and bolts at the joints.
b) Sketch: elevation of the truss on two walls - tie beam on wall plates, two principal rafters meeting at the ridge, king post down the centre, a strut on each side from the king post foot to the rafter, purlins shown in section on the rafters and the joints strapped; each member labelled and the span marked.""", issues=DRAW), real=False, new=True),
]
C1 = """Case 1
In Bhutanese traditional architecture, the roof is one of the main architectural elements, climatically as well as aesthetically. According to the Bhutanese Architectural Guidelines, there are four main types of roof design in traditional Bhutanese architecture: (a) Jabzhi roof; (b) Jamthok roof; (c) Drangim roof; (d) Chenkhep roof."""
C2 = """Case 2
Mr. Karma and his family have a plot of 22.75 m x 17.40 m within Thimphu urban area in the UV-2 precinct. The permissible site coverage in this precinct is 50 percent, and the permissible height is 2 storeys. Mr. Karma has approached you for consultancy services, and you are providing complete architectural and engineering services for the design of a family residential house with the following space requirements:
a) Living area
b) Family room cum dining area
c) Kitchen
d) Toilet and store
e) Guest room with attached toilet
f) Master bedroom with attached toilet
g) Choeshom
h) At least 2 additional bedrooms for the children with a common toilet.
Fulfilling the above requirements, provide a schematic design and drawings (site plan, floor plans, elevations and sections) showing a functional layout of spaces, in line with the questions below. Do not forget to indicate the north direction in your drawings."""
Q += case("arch2016", 1, T, C1, issues=DRAW + ["Roof types checked on the web (chenkhep = lean-to at a gable end; jamthok = monitor roof; jabzhi with sertog on temples; drangim = common rural roof - least documented); sources incl. A Study on the Wind Resisting Capacity of Traditional Roofing System, https://publication.cst.edu.bt/index.php/zm/article/view/80 . An architect should confirm against the Bhutanese Architecture Guidelines."], items=[
    ("Question 1: Explain the significance, importance and climatic impact of using/adopting the above types of roof, with sketches/drawings.", 20,
     [("Jabzhi: four-sided (hipped) roof with a raised centre, reserved for dzongs, lhakhangs and important religious buildings; status and sacredness; sheds rain and snow on all sides", 5),
      ("Jamthok: raised 'monitor' roof (a smaller roof over the main roof, with a gap for light and air) on rural houses and temples; ventilation, light, hierarchy", 5),
      ("Drangim: simple gable/ pitched roof of ordinary houses (traditionally shingles on a timber frame with open attic); economical; ventilated attic for storage and drying", 5),
      ("Chenkhep: lean-to (single slope) roof, usually at a gable end, protecting the wall from rain; climatic impacts - wide eaves protect earth walls, low slope (about 15°) suits rain and wind, attic insulation; with sketches of each", 5)],
     """Roofs in Bhutan protect the rammed-earth and stone walls from heavy monsoon rain and snow, provide a ventilated attic for drying and storing crops and hay, and show the rank of the building.
(a) Jabzhi roof - a four-sided (hipped/ pyramidal) roof, often crowned by a gilded pinnacle (sertog), used on dzongs, lhakhangs and important religious or royal buildings. Its significance is religious and symbolic (status, hierarchy); climatically it sheds water on all four sides and its wide eaves shade and protect the walls all round.
(b) Jamthok roof - a raised 'monitor' roof: a smaller roof lifted above the ridge of the main roof with an open band between them; found on many rural houses as well as on temples (often as the second tier under a jabzhi). The gap gives daylight and ventilation to the attic while keeping rain out, and on religious buildings it adds height and hierarchy.
(c) Drangim roof - the common pitched (gable) roof of houses: a timber frame with a low slope (about 15°), traditionally covered with wooden shingles held down by stones (now CGI sheets), raised above the flat mud-and-timber ceiling to leave an open attic. It is economical, sheds rain, and the open attic is ventilated for drying chillies, hay and grain and insulates the rooms below.
(d) Chenkhep roof - a lean-to (single-slope) roof, usually built at a gable end (and over extensions or stairs) to protect the gable wall and the structure from rain; in dzongs it may be topped by a jabzhi or sertog. It keeps driving rain off the earth walls and links additions to the main building.
Sketches: an elevation/ isometric of each type, showing slope, eaves, ridge and (for jamthok) the raised upper roof."""),
    ("Question 2: Describe 5 different Bhutanese traditional architectural elements, with sketches/drawings, which contribute uniqueness to our lifestyle and culture and exhibit our architectural identity.", 30,
     [("Five elements correctly named and described (e.g. rabsel, kachen and zhu (column and capital), bogh/ cornices (pem-choetse), traditional roof with open attic, payab/ gemtsi windows, choesham (altar room), kemar band, dochey courtyard, utse, traditional door (go)) - 3 marks each", 15),
      ("Link of each element to lifestyle, culture, climate and identity", 8), ("Labelled sketches of each element", 7)],
     """Five elements (any well-explained five are accepted):
1. Rabsel - the projecting timber bay window on the upper floor, framed and carved, with layered cornices above. It brings light and views into the main room, shows the status of the household and is the most recognisable feature of Bhutanese buildings.
2. Kachen (timber column) with zhu (bracket capital) - the tapering, often octagonal timber pillar with carved and painted capitals and brackets, supporting the beams in the main rooms and lhakhangs; its decoration expresses religious symbolism and craftsmanship.
3. Cornice (bogh with pem and choetse) - the layered timber cornice above windows and doors and at the top of walls, painted in traditional colours; it protects openings and gives the characteristic layered look.
4. Traditional roof with open attic - a low-pitched, wide-eaved roof raised above the top ceiling; the attic is used to dry and store food and fodder, reflecting the farming lifestyle and the climate.
5. Choesham (altar room) - the most important room of the house, usually on the top floor, with the altar, paintings and carved woodwork; it reflects the place of Buddhism in daily life.
Other possible elements: kemar (red ochre band on religious buildings), traditional doors (go) with lintel decoration, dochey (courtyard) and utse (central tower) of dzongs, chorten, paintings (e.g. auspicious symbols).
Sketches: elevation of a rabsel with cornice; a kachen with zhu; a section showing the roof and attic; a plan location of the choesham - labelled."""),
])
Q += case("arch2016", 2, T, C2, issues=DRAW + ["Thimphu UV-2 rules are taken from the case text (50% coverage, 2 storeys); setbacks are not given in the paper."], items=[
    ("Question (i): List the relevant references/ codes/ rules you would refer to.", 2,
     [("Thimphu Structure Plan/ LAP and Development Control Regulations (UV-2), Bhutan Building Regulation, Bhutanese Architecture Guidelines, structural/ seismic codes, plumbing/ sanitation and electrical rules (any four, half mark each)", 2)],
     """Thimphu Structure Plan and the Local Area Plan/ Development Control Regulations for the UV-2 precinct (use, 50% coverage, 2 storeys, setbacks, parking); Bhutan Building Regulation and Thimphu Thromde building permit rules; Bhutanese Architecture Guidelines (traditional features, roof, colours); structural codes (Bhutan Building Code, IS 456, IS 1893 seismic zone); water supply, sewerage and electrical rules."""),
    ("Question (ii): Carry out a site analysis (briefly mention the relevant factors).", 4,
     [("Plot area 22.75 x 17.40 = 395.85 m2; maximum ground coverage 50% = about 198 m2; 2 storeys - total about 396 m2", 1.5), ("Factors: orientation/ sun, slope, access road, views, wind, neighbours, services, soil, drainage, setbacks", 2.5)],
     """Plot area = 22.75 x 17.40 = 395.85 m2, so the maximum ground coverage is 50% = about 198 m2 and the 2-storey limit allows about 396 m2 of floor area. Factors: orientation and sun path (living spaces to the south), slope and levels, access road and entrance, views, prevailing wind, neighbouring buildings and privacy, noise, soil and drainage, existing services (water, sewer, electricity), setbacks and parking requirements."""),
    ("Question (iii): List the other consultants/ professionals you may involve in this project.", 2,
     [("Structural engineer, electrical engineer, plumbing/ sanitary engineer, surveyor/ geotechnical, quantity surveyor/ estimator, landscape and interior designer, traditional carpenter/ artisans (any four, half mark each)", 2)],
     """Structural (civil) engineer; electrical engineer; plumbing and sanitary engineer; land surveyor and geotechnical engineer (soil test); quantity surveyor/ estimator; landscape designer; interior designer; traditional carpenters and painters (lhadrip) for traditional elements."""),
    ("Question (iv): Explain your design principles/ concepts briefly and appropriately.", 12,
     [("Zoning: public (living, family-dining, kitchen, guest room) on ground floor; private (master and children's bedrooms) above; choeshom in a quiet, respected position (top floor)", 4),
      ("Orientation and climate: main rooms facing south for sun, compact plan, insulation, natural light and ventilation", 3), ("Bhutanese character: rabsel, cornices, traditional roof, colours as per guidelines", 2.5), ("Compliance: coverage within 198 m2, 2 storeys, setbacks, parking, garden/ open space", 2.5)],
     """Concept: a compact two-storey house within the 50% coverage (about 198 m2 footprint). Zoning - public and service spaces (entrance, living area, family room cum dining, kitchen with store, common toilet and the guest room with attached toilet) on the ground floor near the entrance; private spaces (master bedroom with attached toilet, two children's bedrooms with a common toilet) and the choeshom on the upper floor, the choeshom in the quietest, highest-respect position with no toilet above or beside it. Orientation - living, family room and bedrooms face south for winter sun and the views; kitchen and toilets to the north; cross ventilation and daylight in every room; good insulation for Thimphu winters. Character - traditional Bhutanese elements as required by the guidelines: stone or plastered base, rabsel windows, timber cornices, a traditional pitched roof with wide eaves and an attic, approved colours. Open space - the uncovered half of the plot is used for parking, a garden and an outdoor sitting area; rainwater harvesting and solar water heating for sustainability."""),
    ("Question (v): Deliver the final design/ drawings: site plan, floor plans, elevations and sections.", 30,
     [("Site plan with plot dimensions, setbacks, building footprint, access, parking, north point, scale", 6), ("Ground and first floor plans meeting the full programme with sensible room sizes, furniture, dimensions, circulation and stair", 12), ("At least one section through the stair showing levels, roof and attic", 6), ("Elevations showing Bhutanese character; drawing quality, labels and scale", 6)],
     """Site plan (1:200): the 22.75 m x 17.40 m plot, setbacks, footprint of about 190-198 m2, road and entrance, parking, garden, septic/ sewer connection, north point.
Floor plans (1:100): ground floor - entrance and lobby, living area (about 20 m2), family room cum dining (about 20 m2), kitchen (about 10 m2) with store, common toilet, guest room (about 12 m2) with attached toilet, stair; first floor - master bedroom (about 14-16 m2) with attached toilet, two children's bedrooms (about 11-12 m2 each) with a common toilet, choeshom (about 12-15 m2), family lobby/ balcony. Furniture, doors, windows, dimensions and levels shown.
Section (1:100) through the stair and main rooms: floor-to-floor heights (about 3.0 m), foundation, slab/ timber floors, roof structure and attic.
Elevations (front and one side): traditional base, rabsel windows, cornices, pitched roof with wide eaves; materials and colours noted."""),
])
PATTERN = STANDARD
