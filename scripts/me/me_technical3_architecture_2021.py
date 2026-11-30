"""ME Technical Paper III (Subject Specialisation Paper), Architecture, BCSE 2021 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2025 Architecture paper (the latest), so it is ADDED to the pattern. The 2021 paper already
has the latest layout (30 MCQ x 1, 4 short answers x 5, Case I or Case II x 50): no re-layout needed. Case I parts a) and
b) are kept as Questions 1 and 2 (30 + 20); Case II keeps 15 + 15 + 20 (Question 2 parts a-d shown as (i)-(iv)).
Figures (cropped from the paper): MCQ 20 masonry wall (public/papers/me/tech3-arch-2021-masonry.png), MCQ 27 timber joint
(tech3-arch-2021-joint.png), MCQ 30 Louvre pyramid photo (tech3-arch-2021-louvre.png).
Repeats: none found against the live Architecture questions (the toilet-plan short answer is a different brief - 4.5 m2
residential toilet with shower - from the live 2.8 m2 low-income toilet and the 2.5 m2 powder room; the thesis question
differs from 2023's).
Replaced by new MCQs of the same kind (marked new): 3 (rabsel typology in the figure - Claude cannot confirm the
Dzongkha type names), 9 (Dzongkha name of the roof timber in the sketch - cannot confirm), 15 (1:1.618 - Golden Section
and Golden ratio both right, "Fibonacci series" is a sequence, so "All of the above" is not defensible), 19 (high thermal
mass - water, concrete and clay bricks are all high), 22 (timber good in tension/ compression - "Both" and "All of the
above" both defensible), 25 (purpose of a topographical survey - no option states it properly).
Fixed: MCQ 30 option b spelling (I.M. Pei); MCQ 8 "ancient Greece"; MCQ 11 wording.
Short answer 1: the Dzongkha names of the kachen parts in the model answer should be checked by an architect.
Drawing answers are sketched on paper and uploaded as photos.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Architecture): BCSE 2021, batch 1"
GROUP_TAG = "arch2021"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "architecture"
ADDS_TO_PAPER = True  # 2025 is the latest Architecture paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2021 Main Examination, Technical Paper III, Architecture", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Architecture"

MCQ = r"""[
{
"n": 1,
"stem": "Which of the following traditional arts and crafts (Zorig chusum) of Bhutan is not related to architecture and building construction?",
"opts": [
"Shingzo",
"Dozo",
"Paapzo",
"Thagzo"
]
},
{
"n": 2,
"stem": "The architectural term for post and lintel construction is",
"opts": [
"Barrel vault",
"Nubian vault",
"Trabeation",
"Cupola"
]
},
{
"n": 3,
"stem": "The adjacent figure is an example of",
"opts": [
"Lobur Rabsel",
"Gomang Rabsel",
"Nyimchu Rabsel",
"Byelgo Rabsel"
]
},
{
"n": 4,
"stem": "1 acre = _____________",
"opts": [
"43560 square feet",
"4046 square meters",
"100 decimals",
"All of the above"
]
},
{
"n": 5,
"stem": "Which one of the following is TRUE?",
"opts": [
"Window openings facing north in the northern hemisphere receive more sunlight.",
"Window openings facing south in the northern hemisphere receive more sunlight.",
"The sun angle is low in summer in the northern hemisphere.",
"The sun angle is high in winter in the northern hemisphere."
]
},
{
"n": 6,
"stem": "Ancient Romans transported water from a great distance. What Roman engineering aspect could have achieved this?",
"opts": [
"Cobble stone roads",
"Aqueduct",
"Amphi-theater",
"Colosseum"
]
},
{
"n": 7,
"stem": "“Usonian Houses” is associated with which one of the following Architects?",
"opts": [
"Frank Owen Gehry",
"Hassan Fathy",
"Frank Lloyd Wright",
"Le Corbusier"
]
},
{
"n": 8,
"stem": "A public open space used for assemblies and markets in ancient Greek is known as",
"opts": [
"Skene",
"Agora",
"Logeion",
"Proscenium"
]
},
{
"n": 9,
"stem": "In the sketch below, the timber element in question is known as",
"opts": [
"Dhingri Langna",
"Shatung",
"Shari",
"Tsim"
]
},
{
"n": 10,
"stem": "“Order” or “Order of architecture” in Classical and Neo-classical style refers to which one of the following architectural elements?",
"opts": [
"Proportion of façade",
"Roof Column and entablature",
"Window",
"Column and entablature"
]
},
{
"n": 11,
"stem": "Which of the following architect designed New Delhi?",
"opts": [
"Christopher Wren",
"Edwin Lutyens",
"Laurie Baker",
"Charles Correa"
]
},
{
"n": 12,
"stem": "Shamig (Ekra) is a traditional Bhutanese construction technique which is similar to",
"opts": [
"Fresco",
"Dado",
"Wattle and daub",
"Veneered wall"
]
},
{
"n": 13,
"stem": "Ponding, a method to cure concrete works, is typically used to cure",
"opts": [
"Beam",
"Column",
"Slab",
"Foundation"
]
},
{
"n": 14,
"stem": "“Optical illusion in architecture” is best represented by",
"opts": [
"Parthenon",
"Pantheon",
"St. Peter’s Basilica",
"Leaning tower of Pisa"
]
},
{
"n": 15,
"stem": "The ratio 1:1.618 used by artists and architects is also known as",
"opts": [
"Golden Section",
"Fibonacci series",
"Golden ratio",
"All of the above"
]
},
{
"n": 16,
"stem": "All of the following are wall construction techniques using mud/dirt, EXCEPT",
"opts": [
"Rammed earth",
"Cob",
"Stud",
"Adobe"
]
},
{
"n": 17,
"stem": "Which one of the following is an eco-friendly and sustainable building construction material?",
"opts": [
"Concrete",
"Steel",
"Autoclaved aerated concrete",
"None of the above"
]
},
{
"n": 18,
"stem": "Which of the following is NOT TRUE?",
"opts": [
"Antoni Gaudí – Sagrada Família",
"Norman Foster – Bird’s Nest Stadium",
"Fariborz Sahba – Lotus Temple",
"Jørn Utzon – Sydney Opera House"
]
},
{
"n": 19,
"stem": "Which of the following material has high thermal mass?",
"opts": [
"Water",
"Air",
"Concrete",
"Clay bricks"
]
},
{
"n": 20,
"stem": "The picture below is an elevation of a stone masonry wall. What type of masonry is reflected below?",
"opts": [
"Coursed ashlar",
"Random Rubble",
"Coursed rubble",
"Random Ashlar"
]
},
{
"n": 21,
"stem": "The ratio of Reinforced Cement Concrete 1:2:4 means",
"opts": [
"1 aggregate, 2 sand and 4 cement",
"1 sand, 2 cement and 4 aggregates",
"1 cement, 2 sand, 4 aggregates",
"1 cement, 2 aggregates and 4 sand"
]
},
{
"n": 22,
"stem": "Timber as a construction material is good in",
"opts": [
"Tensile strength",
"Compressive strength",
"Both in tensile and compressive strength",
"All of the above."
]
},
{
"n": 23,
"stem": "Which of the following window glazing system has the highest thermal performance?",
"opts": [
"Single glazed clear glass window",
"Single glazed toughened glass window",
"Triple glazed clear glass window",
"Double glazed toughened glass window"
]
},
{
"n": 24,
"stem": "A timber floor board measures 1 ft x 12 ft x 1 inch. What is its volume in cubic feet?",
"opts": [
"12",
"1",
"10",
"None of the above."
]
},
{
"n": 25,
"stem": "Topographical survey of a plot is required for an architect",
"opts": [
"to assess the plot height from the mean sea level.",
"to study the solar path.",
"to assess the height of the proposed building.",
"None of the above."
]
},
{
"n": 26,
"stem": "LED (LED bulb) stands for",
"opts": [
"Light Efficient Design",
"Light Emitting Diode",
"Low Electric Design",
"Long Energy Diode"
]
},
{
"n": 27,
"stem": "What is the name of Timber Joinery shown in the figure below?",
"opts": [
"Dovetailed joint",
"House Joint",
"Scarf Joint",
"Mortise and Tenon joint"
]
},
{
"n": 28,
"stem": "A horizontal structural member over a door or a window opening is called",
"opts": [
"Beam",
"Lintel",
"Sill",
"Jamb"
]
},
{
"n": 29,
"stem": "A red band around the external walls of a building that marks the structure as a sacred religious place is called",
"opts": [
"Norbu bagam",
"Keymar",
"Gyetsa",
"Gyeltshen"
]
},
{
"n": 30,
"stem": "Louvre Museum (adjacent picture – pyramid shaped) in Paris, France is designed by which of the following architect?",
"opts": [
"Norman Foster",
"I.M.Pie",
"Daniel Libeskind",
"James Stirling"
]
}
]
"""
FIX = {
    5: {"stem": "Which one of the following statements about sunlight on buildings is TRUE?"},
    8: {"stem": "A public open space used for assemblies and markets in ancient Greece is known as"},
    11: {"stem": "Which of the following architects designed New Delhi?"},
    20: {"image": "/papers/me/tech3-arch-2021-masonry.png"},
    27: {"image": "/papers/me/tech3-arch-2021-joint.png"},
    30: {"stem": "The Louvre Museum pyramid (pictured) in Paris, France was designed by which of the following architects?",
         "opts": ["Norman Foster", "I.M. Pei", "Daniel Libeskind", "James Stirling"], "image": "/papers/me/tech3-arch-2021-louvre.png"},
}
KEY = {
    1: ("d", "Thagzo is weaving (textiles); shingzo (carpentry), dozo (masonry) and parzo (carving) are used in building."),
    2: ("c", "Trabeation is post-and-lintel (column-and-beam) construction."),
    4: ("d", "1 acre = 43,560 sq ft = about 4,046.86 m² = 100 decimals."),
    5: ("b", "In the northern hemisphere the sun is in the southern sky, so south-facing openings get more sunlight; the sun is high in summer and low in winter."),
    6: ("b", "Roman aqueducts carried water over long distances by gravity."),
    7: ("c", "Frank Lloyd Wright designed the Usonian houses - modest, affordable homes for middle-class Americans."),
    8: ("b", "The agora was the open public space for assemblies and markets in ancient Greek cities."),
    10: ("d", "A classical order is the column (base, shaft, capital) with its entablature, in set proportions."),
    11: ("b", "Sir Edwin Lutyens (with Herbert Baker) planned and designed New Delhi."),
    12: ("c", "Shamig/ ekra is woven bamboo or reed plastered with mud - like wattle and daub."),
    13: ("c", "Ponding (a shallow pool of water held by small bunds) is used to cure flat slabs and floors."),
    14: ("a", "The Parthenon uses optical refinements - entasis, curved stylobate, inclined columns - to correct optical illusions."),
    16: ("c", "Stud walls are timber (or metal) frames; rammed earth, cob and adobe are earth walls."),
    17: ("c", "Of the options, autoclaved aerated concrete (AAC) is light, insulating and often made with fly ash - promoted as a greener material."),
    18: ("b", "The Bird's Nest (Beijing National Stadium) is by Herzog & de Meuron, not Norman Foster."),
    20: ("a", "Dressed rectangular stones laid in courses of equal height with fine joints - coursed ashlar masonry."),
    21: ("c", "A nominal mix 1:2:4 = 1 cement : 2 sand (fine aggregate) : 4 coarse aggregate by volume."),
    23: ("c", "Triple glazing has the lowest U-value (best insulation) of the options."),
    24: ("b", "1 ft × 12 ft × (1/12) ft = 1 cubic foot."),
    26: ("b", "LED = light-emitting diode."),
    27: ("c", "Two members joined end to end with sloping, keyed (wedged) halves - a scarf joint, used to lengthen timbers."),
    28: ("b", "A lintel spans the top of a door or window opening; the sill is at the bottom, jambs at the sides."),
    29: ("b", "The kemar (keymar) is the red ochre band below the roof that marks a dzong, lhakhang or other sacred building."),
    30: ("b", "The glass pyramid at the Louvre (1989) was designed by I.M. Pei."),
}
T = TOPIC
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "Traditional Bhutanese rammed earth walls are built by", ["stacking sun-dried mud blocks in mortar", "compacting moist earth in layers inside timber formwork", "weaving bamboo and plastering it with mud", "pouring wet mud into a trench"], "b",
            "Rammed earth: moist soil is placed in layers inside wooden shuttering and pounded hard; the shuttering is then moved up."),
    new_mcq(2, T, "In a pitched roof, the horizontal member at the apex on which the upper ends of the rafters rest is the", ["purlin", "ridge beam", "wall plate", "collar tie"], "b",
            "The ridge beam runs along the apex; purlins run parallel to it lower down and the wall plate sits on the wall."),
    new_mcq(3, T, "The Modulor, a scale of proportions based on the human body and the golden ratio, was developed by", ["Le Corbusier", "Frank Lloyd Wright", "Walter Gropius", "Louis Kahn"], "a",
            "Le Corbusier published the Modulor (1948), combining human measurements with the golden ratio."),
    new_mcq(4, T, "The U-value of a wall or window is a measure of", ["its weight per square metre", "the rate of heat flow through it per square metre per degree of temperature difference", "the amount of daylight it lets in", "its sound insulation"], "b",
            "U-value (W/m²K): the lower the U-value, the better the insulation."),
    new_mcq(5, T, "Timber is seasoned before use in construction mainly to", ["increase its moisture content", "reduce its moisture content so that it is stable, stronger and resists decay", "change its colour", "make it easier to paint only"], "b",
            "Seasoning dries timber to about its service moisture content, reducing shrinkage, warping and fungal decay."),
    new_mcq(6, T, "On a contour map, contour lines that are very close together indicate", ["a flat area", "a steep slope", "a river", "a gentle slope"], "b",
            "Closely spaced contours mean a large change in level over a short distance - a steep slope."),
    saq(1, T, "Sketch and label the different components of a kachen (traditional Bhutanese timber column). (5 marks)",
        [("Clear elevation sketch of the column assembly from base to beam, in correct order", 2),
         ("Labels: stone base/ plinth; column shaft (often tapered, with faceted/ fluted edges); capital block; carved and painted bracket capital (zhu) spreading the load; main beam (dung) above; decoration/ painting", 3)],
        """The sketch should be an elevation of the whole column assembly, drawn in order from the floor up and labelled: (1) the stone base or plinth on which the column stands, keeping it off the damp floor; (2) the kachen shaft - a timber post, usually square or with faceted/ fluted (chamfered) edges, slightly tapering towards the top; (3) the capital block at the head of the shaft; (4) the carved and painted bracket capital (zhu) above it, which widens the bearing and spreads the beam load; (5) the main beam (dung) resting on the bracket, with the joists above. The painted motifs (lotus, cloud and jewel patterns) on the capital and bracket may be shown. Dzongkha names of each layer (as taught in Bhutanese traditional architecture) earn the labelling marks.""",
        issues=DRAW + ["Expert check: the Dzongkha names of the individual kachen parts."]),
    saq(2, T, "If you were to design a passive solar efficient building in Phuntsholing, Bhutan, which aspects of the design would you work on to produce the desired result? Provide illustrations where necessary. (5 marks)",
        [("Climate: Phuntsholing is low-lying (about 200-300 m), hot and humid with a heavy monsoon - the aim is mainly to keep out solar heat and promote cooling", 1),
         ("Orientation and form: long axis east-west, main openings north and south, minimal east/ west glazing, narrow plan for cross-ventilation", 1),
         ("Shading: deep roof overhangs, chhajjas, verandahs, louvres, trees and vegetation; light-coloured, reflective roof and walls", 1),
         ("Ventilation: cross and stack ventilation, high ceilings, operable windows facing prevailing winds, ventilated roof/ attic, raised floor", 1),
         ("Envelope and materials: roof insulation, lightweight or shaded walls, rain protection; illustrations (sun path/ shading section)", 1)],
        """Phuntsholing lies in the southern foothills at low altitude (about 200-300 m) with a hot, humid subtropical climate and very heavy monsoon rain, so a passive solar design there is mainly about controlling solar gain and promoting cooling (with a little winter sun). Design aspects: (1) Orientation and form - elongate the building east-west so the long facades face north and south, which are easy to shade; keep east and west walls with few, small openings; use a narrow plan to allow cross-ventilation. (2) Shading - deep roof overhangs, chhajjas and verandahs on the south, vertical fins or louvres on east/ west, shade trees and creepers; size south overhangs so the high summer sun is blocked and the low winter sun can enter. (3) Ventilation - windows on opposite walls facing the prevailing breeze, high ceilings, clerestory or roof vents for stack ventilation, ventilated attic and raised floors to remove heat and humidity. (4) Envelope - insulated, light-coloured or reflective roof (the roof gets most sun), lightweight or well-shaded walls, low thermal mass that cools quickly at night, and large overhangs and drip details to protect walls from monsoon rain. (5) Landscaping and daylight - vegetation and water to cool the surroundings, and daylighting without glare. Illustrations: a section showing overhang angles for summer and winter sun and cross/ stack ventilation arrows, and a plan showing orientation and openings.""",
        issues=DRAW),
    saq(3, T, "In building tradition there are many influences which impact the form and spatial function of a building, viz. climate, environment, socio-economic aspects, culture and tradition, geography etc. Which factor or factors do you think impact most in building traditions? (5 marks)",
        [("Clear position (e.g. culture/ way of life as primary, climate and geography as modifying - or a reasoned alternative)", 1),
         ("Climate and geography/ environment: materials available, roof form, orientation, wall thickness, siting on slopes", 1.5),
         ("Culture, religion, tradition and socio-economic factors: spatial order (choesham at the top, animals below), household structure, rituals, status, economy (farming storage, attic)", 1.5),
         ("Bhutanese examples across regions and a reasoned conclusion", 1)],
        """Building traditions come from several interacting forces, but in my view culture and tradition (way of life, religion, values) shape the form and spatial organisation most, while climate, geography and available materials modify how that form is built (as Amos Rapoport argued in 'House Form and Culture'). In Bhutan, climate and geography clearly matter: thick rammed-earth walls in the western valleys, stone houses in Bumthang and the east, bamboo and timber houses on stilts in the hot, wet south, and low stone houses with small windows in the cold north; houses sit on slopes facing the sun, and roofs and attics are designed for rain, snow and drying crops. Socio-economic factors also count - farming households keep animals and stores on the ground floor and hay and grain in the attic, and the size and decoration of the house show the family's status. Yet across all these climates the same cultural order appears: the choesham (altar room) is placed in the best, highest position, rooms follow a sacred and social hierarchy, rabsels, cornices and painted motifs follow traditional rules, and sites and construction are chosen with astrological and religious rites. So culture and tradition give the building its meaning and spatial order, while climate, environment and geography decide the materials and technical details; a good answer gives reasons and examples for whichever factor is chosen."""),
    saq(4, T, "Design/sketch (plan only) a residential building toilet measuring 4.50 square metres (maximum) in plan and clearly label the following fixtures: water closet, wash basin, shower, towel rail, toilet paper holder, floor traps etc. Assign proper dimensions in plan, including the wall-to-wall dimensions and the relative dimensions of the toilet fixtures from the internal walls. (5 marks)",
        [("Room size within 4.5 m² with internal wall-to-wall dimensions (e.g. 1.5 m × 3.0 m or 1.8 m × 2.4 m) and door (about 0.75 m) shown", 1),
         ("WC: centre about 0.40-0.45 m from the side wall, at least 0.60 m clear in front; toilet paper holder beside it", 1),
         ("Wash basin: about 0.50-0.60 m wide, centre at least 0.40 m from the side wall, 0.60-0.70 m clear in front", 1),
         ("Shower area about 0.90 m × 0.90 m (or larger) at the far end with floor trap and slope; towel rail near shower; second floor trap for the dry area", 1),
         ("Labels, dimensions of fixtures from internal walls, logical wet/ dry zoning, scale", 1)],
        """Example plan, internal size 1.5 m × 3.0 m = 4.5 m². Door 0.75 m wide in one short wall, opening inwards against the side wall (or outward). Dry zone near the door: wash basin on the long wall, its centre about 0.45 m from the door-side wall, with a mirror above and 0.70 m clear space in front; the WC beyond it on the same long wall, its centre-line about 0.45 m from the side wall it is near, with at least 0.60 m clear in front and the toilet paper holder on the side wall about 0.20 m in front of the WC seat. Wet zone at the far end: shower area about 1.0 m × 1.5 m (full width of the room) with the shower rose on the end wall, a floor trap in the shower floor sloping to it, and a towel rail on the wall just outside the shower. A second floor trap in the dry zone near the WC/ basin. The plan shows all wall-to-wall dimensions, each fixture's distance from the internal walls, labels and a scale (e.g. 1:20 or 1:50).""",
        issues=DRAW),
]
C1 = """CASE I
Bhutan is located in seismically active regions in the Himalayas. The unfortunate event of the earthquake of 21 September, 2009, claimed 12 lives and damaged more than 5,000 traditional structures. The 6.1 magnitude (M) earthquake, with its epicentre in the remote village of Narang in Eastern Bhutan, affected mostly the non-engineered - artisan or owner built - traditional stone masonry structures. These buildings in the rural areas were mostly built within the framework of traditional building typologies and construction techniques."""
C2 = "CASE II (your influences, your thesis and your role as an architect)"
Q += case("arch2021", 1, T, C1, issues=DRAW, items=[
    ("Question 1. List the salient features of a traditional two-storey stone masonry house, highlighting the architectural features and methods of construction that may or may not be resistant to earthquakes. Provide as many illustrations and sketches as possible to support your answer.", 30,
     [("Salient features: rectangular plan, ground floor for animals/ storage and first floor living with choesham; thick random-rubble stone walls in mud mortar, tapering/ battered; timber floors (joists, planks) and timber upper elements - rabsel, window frames; open attic with gable/ pitched roof of shingles or CGI held by stones; timber staircase/ ladder", 8),
      ("Features that are weak in earthquakes: rounded/ irregular stones in mud mortar with little bond, no through-stones, walls delaminate into two wythes; heavy walls and mud floors/ roofs (large inertia); poor corner and wall-to-wall connections; no horizontal bands; floors and roof not tied to walls (joists simply rest); large openings close to corners and between storeys; gable walls tall and unrestrained; poor foundations on slopes; poor maintenance", 12),
      ("Features that help: regular, symmetric box plan, low height (two storeys), timber elements that are light and flexible, timber frames of rabsel/ windows, buttressing cross walls, good corner stones where used", 4),
      ("Sketches: plan, section and elevation showing walls, openings, floors, roof and the weak points/ failure modes (corner cracks, out-of-plane collapse, delamination)", 6)],
     """Salient features: the typical rural two-storey stone house (common in eastern and central Bhutan) has a simple rectangular plan. The ground floor is used for animals, storage of grain and tools; the first floor holds the living room, kitchen with hearth, bedrooms and the choesham (altar room), often with a rabsel (timber bay window) on the front. An open attic under a pitched (gable) roof is used for drying and storing hay and crops; roofs were of wooden shingles weighted with stones, now mostly CGI sheets. Walls are thick (often 0.5-0.75 m) random rubble masonry of irregular stones in mud mortar, often tapering upwards; floors are timber joists and planks, sometimes covered with mud; openings are small on the ground floor and larger, timber-framed on the upper floor; access is by a timber staircase or ladder. They are built by local masons and carpenters following tradition, without engineering design.
Features that are NOT earthquake resistant: (1) rounded or irregular stones in weak mud mortar with poor interlocking; no through-stones (bond stones), so walls split into two leaves (delamination) and bulge; (2) heavy walls, mud floors and stone-weighted roofs give large inertia forces; (3) weak connections at corners and T-junctions, so walls separate and fall outwards (out-of-plane collapse); (4) no horizontal timber or concrete bands at plinth, sill, lintel or eaves level to tie the walls together; (5) floor joists and roof members simply rest on walls without anchorage, so they do not act as diaphragms and can be pulled off; (6) large openings close to corners or one above another weaken piers; (7) tall, unrestrained gable walls in the attic collapse easily; (8) poor foundations, slopes and lack of maintenance (mud mortar washed out) - many of the 2009 failures were of this kind.
Features that help: a compact, symmetrical box plan and only two storeys; timber upper parts and floors that are light and flexible; timber frames of windows and rabsels; cross walls dividing the plan; and where large, well-dressed corner stones were used, corners perform better.
Sketches: plan and section of the house, an elevation with openings, and diagrams of failure modes - diagonal cracks in piers, corner separation, out-of-plane collapse of walls and gables, and delamination of the wall leaves."""),
    ("Question 2. Suggest alternative designs and/or construction techniques to improve the earthquake resistance of the traditional stone masonry house using traditional/ sustainable construction materials. Provide as many illustrations and sketches as possible to support your answer.", 20,
     [("Horizontal bands (timber ladder bands or RC bands) at plinth, sill, lintel and eaves/ roof level tying all walls together; corner stitches/ timber dowels", 6),
      ("Better masonry: through-stones/ bond stones at about 0.6 m spacing, flat dressed stones, better mortar (cement- or lime-stabilised mud, cement mortar), reduced wall thickness/ height ratio, buttresses", 5),
      ("Openings and plan: openings small and away from corners (at least 0.6 m), symmetric plan, cross walls, limited height; lightweight roof (CGI/ shingles nailed) and gable walls replaced by timber/ braced gables", 5),
      ("Tie floors and roof to walls (anchored joists, wall plates, diaphragms); good foundations and site; sketches of details", 4)],
     """(1) Horizontal seismic bands: continuous timber (ladder-type, two runners with cross pieces nailed) or reinforced concrete bands at plinth, sill, lintel and eaves/ roof level, running round all walls, tie the walls into a box so they act together; vertical steel bars or timber posts at corners and junctions help further. (2) Better masonry: use flatter, dressed stones laid in courses; place through-stones (or long bond stones, or 'S' shaped steel/ timber links) at about 0.6 m horizontally and vertically so the two wall leaves act together; use better mortar - cement- or lime-stabilised mud or cement-sand mortar; keep walls of limited height and length, with cross walls or buttresses. (3) Corners and junctions: interlock corner stones, add timber corner stitches/ dowels or steel mesh at corners. (4) Openings: keep openings small, not too many, at least about 0.6 m from corners and with stiff timber frames and lintels that extend into the wall; avoid openings directly one above another. (5) Lighter roof and gables: replace stone-weighted roofs and heavy mud layers with light CGI or nailed shingles, use timber-framed (braced) gables instead of tall masonry gables, and tie rafters and wall plates to the bands. (6) Floors and roof as diaphragms: anchor joists to the walls/ bands, add diagonal bracing or boarding so floors tie the walls. (7) Foundations and site: avoid steep or unstable slopes, use a proper stone foundation with a plinth band, provide drainage. (8) Alternatives with sustainable materials: timber-frame (dhajji-type) walls with stone/ mud infill, confined masonry, compressed stabilised earth blocks with bands, or rammed earth with timber bands - all following the Bhutanese guidelines for earthquake-safe rural construction. Sketches: isometric view of a house with bands, section through a wall with through-stones, corner detail and band detail."""),
])
Q += case("arch2021", 2, T, C2, issues=["Personal answers: marked on reasoning, examples and sketches.", DRAW[0]], items=[
    ("Question 1. Which architect or architects influenced you most during your undergraduate studies and why? Support your answer with his/ her famous works that inspired you in developing your thought process and ideologies. Provide illustrations/ sketches to support your answer.", 15,
     [("Names the architect(s) and explains clearly why they influenced the candidate (ideas, philosophy)", 5),
      ("Discusses specific famous works with correct facts and the design ideas they show", 5),
      ("Links to the candidate's own thinking/ design work and relevance to Bhutan; sketches", 5)],
     """A personal answer. Example: Laurie Baker influenced me because he showed that architecture can be low-cost, sustainable and rooted in local craft. His buildings in Kerala - the Centre for Development Studies in Thiruvananthapuram and many houses - use exposed brick, rat-trap bond walls that save bricks, filler slabs, brick jalis for ventilation and light, and curved walls that respond to the site, cutting cost and embodied energy. From him I learnt to start from the climate, local materials and the needs of ordinary people. I was also inspired by Geoffrey Bawa's tropical modernism (Kandalama Hotel, his Lunuganga garden), where buildings merge with landscape and open verandahs and courtyards bring nature inside. These ideas shaped my approach: designing with the slope, local stone, timber and rammed earth, passive design, and keeping Bhutanese identity in modern buildings. Sketches: a rat-trap bond wall and a jali, a section of a courtyard house showing ventilation."""),
    ("Question 2. Provide a brief description of your thesis project. It should include the following: (i) project title and site location (why did you choose these?); (ii) site analysis; (iii) design concepts; (iv) sketches (plans, elevations, sections, perspectives).", 15,
     [("(i) Title and site with clear reasons (need, context, personal interest)", 3),
      ("(ii) Site analysis: location, access, topography, climate (sun, wind, rain), views, surroundings, services, regulations, SWOT", 4),
      ("(iii) Design concept: main idea and how it responds to the brief and site; zoning, form, materials, sustainability", 4),
      ("(iv) Sketches: plans, elevations, sections, perspectives - clear and labelled", 4)],
     """A personal answer. A good answer states the thesis title and site (e.g. a community cultural centre on a sloping site in a growing town) and why they were chosen - a real need, the site's character and personal interest. Site analysis covers location and access, topography and slope, climate (sun path, prevailing wind, rainfall), views, vegetation, surrounding buildings and land use, services and building regulations, often summarised in a SWOT. The design concept explains the main idea - for example a series of terraces following the contours around a central courtyard, using local stone and timber with Bhutanese architectural elements and passive solar design - and shows how zoning, circulation, form and materials respond to the brief and the site. Sketches: site plan, floor plans, a section along the slope, main elevations and a perspective, all labelled."""),
    ("Question 3. As an architect you have been hired by a client in need of your services for a building design. The client also requested you to support in fulfilling other requirements such as engineering design, drawings, bills of quantities etc. so that it is easy for the client to get approval from the concerned Municipality/ Authority. The client wants to outsource the construction to a builder and expects you to oversee the quality of construction. Basically, the client wants to rely on you from the design inception to the completion of the building. What role will you play as the lead architect of this project in fulfilling the needs of the client? List and explain all the activities, co-ordination, procedures, process, expertise, contractual agreement etc. required to successfully complete the construction.", 20,
     [("Appointment and brief: agreement/ contract with the client (scope of services, fees, stages, responsibilities); understanding needs, budget and programme; site visit, survey and documents (land ownership/ thram, plot details, regulations)", 4),
      ("Design stages: concept, design development with client approval, cost estimates; leading and coordinating the consultant team - structural, electrical, plumbing/ sanitary, fire, geotechnical as needed", 4),
      ("Approval: working drawings, specifications, BOQ and estimate; drawings meeting the building rules and development control of the municipality/ Thromde or Dzongkhag; submission, responding to comments, obtaining the building permit", 4),
      ("Tender and contract: tender documents, inviting bids, evaluation and recommending a contractor, contract agreement between client and builder (scope, price, time, quality, payment terms, retention, defects liability, penalties)", 4),
      ("Construction stage and completion: site supervision and quality control (materials testing, inspections at key stages), coordination meetings, instructions and variations, certifying payments, programme and cost control, safety; final inspection, snag list, as-built drawings, occupancy certificate from the authority, handover and defects liability period", 4)],
     """As lead architect I act as the client's main adviser and coordinator from inception to completion.
(1) Appointment and brief: sign a consultancy agreement with the client stating the scope of services, stages, fees, timelines and responsibilities; meet the client to understand needs, budget and programme; collect the land documents (thram, plot and site plan) and planning rules; visit the site and arrange a topographic survey and, where needed, a soil test.
(2) Design: prepare concept options and, after the client's approval, develop the design with plans, sections and elevations and a preliminary cost estimate; appoint and coordinate the engineering consultants - structural (including seismic design), electrical, water supply and sanitation, fire safety and others - so that all designs fit together.
(3) Approval: prepare working drawings, specifications, structural and services drawings, bills of quantities and a detailed estimate; check compliance with the building rules and development control regulations of the municipality (Thromde) or Dzongkhag (setbacks, height, floor area, traditional architecture requirements); submit the application and respond to comments until the building permit is obtained.
(4) Tendering and contract: prepare tender documents (drawings, specifications, BOQ, conditions of contract); invite and evaluate bids and recommend a qualified builder; help draft the contract agreement between client and builder covering scope, contract sum, programme, quality standards, payment terms, retention money, variations, defects liability period, penalties for delay and dispute resolution.
(5) Construction: supervise the work regularly and at key stages (setting out, foundations, reinforcement before concreting, roofing, finishing); check materials and require tests (cube tests, steel); hold site meetings, issue instructions and drawings, manage variations and approve changes with the client; check measurements and certify the contractor's running bills; monitor time, cost, quality and site safety; liaise with the authority for stage inspections.
(6) Completion and handover: final inspection and snag list; ensure defects are corrected; prepare as-built drawings; obtain the occupancy/ completion certificate from the authority; hand over the building with manuals and warranties; inspect again during the defects liability period before release of retention.
Throughout, the architect needs design and technical knowledge, knowledge of rules and contracts, cost control, communication and leadership, and professional ethics - acting fairly between client and contractor."""),
])
PATTERN = STANDARD
