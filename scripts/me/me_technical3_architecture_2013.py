"""ME Technical Paper III (Subject Specialisation Paper), Architecture, BCSE 2013 - real paper (PDF sent by the founder; exam held 14 Oct 2013).
Standard pattern, same as the 2025 Architecture paper (the latest), so it is ADDED to the pattern. The 2013 paper already has the
latest layout (30 MCQ x 1, 4 short answers x 5, Section B Case 1 or Case 2 x 50). Re-layout: short answers 1, 3 and 4 had no
printed sub-marks - shown as parts a) and b) with marks 2 + 3; short answer 2 is one 5-mark question. Case 1 is loaded as its
two printed parts (30 + 20). Case 2 was one 50-mark task - split into four marked questions (approach 10, concept 10,
materials 10, schematic drawings 20). The plot sketch of Case 2 (40 m x 25 m plot, access road on the south side, north up) is
given in words in the case text, so no figure is needed.
Repeats (same question already live for Architecture; recorded as 2013 appearances, NOT loaded and not padded): MCQ 4 ('form
ever follows function' = 2016 MCQ), MCQ 5 (architect of the Guggenheim Museum Bilbao = 2019 MCQ), MCQ 28 (Sabine equation =
2023 MCQ, same stem), MCQ 29 (slump test checks workability = 2020 MCQ 'The property of concrete measured by the slump test
is'). Part I therefore has 26 MCQs here.
Kept although similar to a live item: MCQ 30 (1 square metre in square feet) is similar only to a NEW question Claude wrote
for 2019 (new MCQ 4), so the real RCSC item is kept. Case 2 (family house on a 40 m x 25 m plot on the outskirts of Thimphu)
resembles the live Case II 'Mr. Sonam and his wife Tshering' (same plot size) but the brief, client needs and tasks differ.
Case 1 (effect of new development on traditional architecture; relevance of traditional architecture) differs from the live
short answers on urban sprawl and on regulation and creativity.
Replaced by new MCQs of the same kind (marked new): 1 (golden section 'pertains to' scale, design, aesthetic or built-form -
several defensible), 6 (which classical capital the Bhutanese zhu most resembles - a matter of opinion, no source), 7
(identify the dzong in the small photo - Claude cannot be sure which dzong it shows), 8 (what a ziggurat 'resembles' -
dzong, chorten or lhakhang all arguable), 9 (order of rabsey members Jugshing, Tshegay, Horzing - cannot be confirmed),
11 (feature not permitted on ordinary houses - gyaltshen and jamthog roof are both reserved for religious/important
buildings in the traditional architecture guidelines, so two options look right; the entitlement table could not be read),
12 (which rabsey name is not correct - cannot be confirmed), 15 ('in RCC, cement corresponds to which strength' - flawed
wording: concrete, not cement, gives compressive strength), 18 (curvature of a column with constant diameter ratio - obscure,
no source; also replaced in 2015), 19 (arrow conventions for the direction of rise differ between offices and textbooks),
25 (reducing sound through partitions - 'air gap' and 'all of the above' both defensible).
Web checks (founder rule 1 Dec 2026): MCQ 10 - the gable roof is the most common roof on traditional Bhutanese houses
(Asian Disaster Reduction Center, visiting researcher report 2014 on Bhutanese rural houses,
https://web.adrc.asia/aboutus/vrdata/finalreport/2014B_BTN_fr.pdf). MCQ 11 - the Department of Urban Development and Housing
Traditional Architecture Guidelines list jamthog among roof features and gyaltshen and gungdhar among decorative elements
governed by entitlement (thopthang); the entitlement list itself was not found, hence the replacement
(https://en.wikipedia.org/wiki/Architecture_of_Bhutan; guideline summary on Scribd 'TRADITIONAL ARCHITECTURE').
Fixes: MCQ 3 stem prefixed 'Historic architecture:' (the paper's wording equals the live 2015 photo MCQ (Parthenon) word for word). MCQ 19 options were arrow drawings (the parse had empty options) - text placeholders only, as the MCQ is replaced.
Figures: MCQ 3 photo of Westminster Abbey (public/papers/me/tech3-architecture-2013-westminster.png, cropped from the paper).
The photos of MCQ 6 (zhu) and MCQ 7 (dzong) are not used (questions replaced).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Architecture): BCSE 2013, batch 1"
GROUP_TAG = "arch2013"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "architecture"
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2013 Main Examination, Technical Paper III, Architecture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Architecture"
ADDS_TO_PAPER = True

MCQ = r"""[
{
"n": 1,
"stem": "Golden Section pertains to which aspect of architecture?",
"opts": [
"Scale",
"Design",
"Aesthetic",
"Built-form"
]
},
{
"n": 2,
"stem": "In Classical Architecture, a circular window or opening set in a wall was called:",
"opts": [
"Dormer window",
"Fanlight",
"Oculus",
"Apron"
]
},
{
"n": 3,
"stem": "Identify the structure shown in the image.",
"opts": [
"The Alhambra in Granada, Spain",
"St. Mark's Cathedral in Venice",
"Notre-Dame de Paris",
"Westminster Abbey in London"
]
},
{
"n": 4,
"stem": "Which famous architect said ‘form ever follows function’?",
"opts": [
"Frank Lloyd Wright",
"Walter Gropius",
"Louis Henry Sullivan",
"Oscar Niemeyer"
]
},
{
"n": 5,
"stem": "The architect of the famous Guggenheim Museum in Bilbao, Spain is:",
"opts": [
"I M Pei",
"Antoni Gaudi",
"Frank Gehry",
"Christopher Wren"
]
},
{
"n": 6,
"stem": "Which classical order of 'column capitals' does the Bhutanese traditional zhu (image on the right) most resemble?",
"opts": [
"Doric",
"Corinthian",
"Ionic",
"Tuscun"
]
},
{
"n": 7,
"stem": "The Dzong in the image is:",
"opts": [
"Chhukha Dzong",
"Paro Ta Dzong",
"Gasa Dzong",
"Jakar Dzong"
]
},
{
"n": 8,
"stem": "The physical form of Ziggurat has resemblance to:",
"opts": [
"Dzong",
"Ba-zam",
"Jangchub Chorten",
"Zangdopelri Lhakhang"
]
},
{
"n": 9,
"stem": "In a traditional Bhutanese rabsey, the correct order of the following elements from top to bottom is:",
"opts": [
"Jugshing, Tshegay, Horzing",
"Horzing, Junshing, Tshegay",
"Tshegay, Jugshing, Horzing",
"Horzing, Tshegay, Jugshing"
]
},
{
"n": 10,
"stem": "The most common roof in traditional Bhutanese house was:",
"opts": [
"Gable roof",
"Hipped roof",
"Lean to roof",
"None of the above"
]
},
{
"n": 11,
"stem": "Which of the following features of traditional architecture is not permissible on ordinary houses?",
"opts": [
"Gyaltshen",
"Gungdhar",
"Jamthog roof",
"Gaygo"
]
},
{
"n": 12,
"stem": "Which of the following is not correct?",
"opts": [
"Gomang rabsey",
"Lobur rabsey",
"Drey-zhu rabsey",
"Mago rabsey"
]
},
{
"n": 13,
"stem": "In Bhutan which approach to structural design is used with regard to seismic resistance?",
"opts": [
"Weak column-strong beam",
"Strong column-weak beam",
"Strong column-strong beam",
"None of the above"
]
},
{
"n": 14,
"stem": "Which of the following could have limited the size of rooms in traditional houses?",
"opts": [
"Slope of the site",
"Length of timber available",
"Size of stone available",
"Tensile capacity of rammed earth wall"
]
},
{
"n": 15,
"stem": "In RCC, cement corresponds to which strength?",
"opts": [
"Compressive",
"Tensile",
"Both compressive and tensile",
"None of the above"
]
},
{
"n": 16,
"stem": "What is the appropriate range of slope for laying drainage pipes?",
"opts": [
"1-2.5%",
"4- 6%",
"5-6%",
"8-9%"
]
},
{
"n": 17,
"stem": "What does IC stand for in plumbing works?",
"opts": [
"Internal chamber",
"Inter-connecting chamber",
"Irregular chamber",
"Inspection chamber"
]
},
{
"n": 18,
"stem": "If the ratio of upper to lower diameter of a column is constant, the degree of curvature will be:",
"opts": [
"More pronounced in the shorter column than in the longer.",
"More pronounced in the longer column than in the shorter.",
"Independent of the length of the column.",
"None of the above."
]
},
{
"n": 19,
"stem": "In drawing conventions which of the following arrows represent the ‘direction of RISE of ramp, stair or steps’?",
"opts": [
"arrow a (see the paper)",
"arrow b (see the paper)",
"arrow c (see the paper)",
"arrow d (see the paper)"
]
},
{
"n": 20,
"stem": "Which of the following statements is TRUE in a perspective drawing?",
"opts": [
"Further the picture plane is from the observer, the smaller the drawing will be.",
"Further the picture plane is from the observer, the larger the drawing will be.",
"Distance between the picture plane and the observer has no impact on the size of the drawing.",
"None of the above."
]
},
{
"n": 21,
"stem": "In the colour spectrum red, yellow and blue are:",
"opts": [
"Primary colours.",
"Secondary colours.",
"Tertiary colours.",
"Complementary colours."
]
},
{
"n": 22,
"stem": "A wall built to resist the pressure of earth filling or backing, deposited behind it after it is built is called:",
"opts": [
"Face wall",
"Retaining wall",
"Breast wall",
"None of the above"
]
},
{
"n": 23,
"stem": "The gradient of a slope is generally expressed as a ratio of:",
"opts": [
"Horizontal distance to the diagonal distance",
"Diagonal distance to the vertical distance",
"Vertical distance to horizontal distance",
"Horizontal distance to vertical distance"
]
},
{
"n": 24,
"stem": "The vertical height between the upper surfaces of two successive steps is called:",
"opts": [
"Rise",
"Riser",
"Tread",
"Flier"
]
},
{
"n": 25,
"stem": "Which of the following is a method to reduce sound transmission through partitions:",
"opts": [
"A hard reflecting surface on the outside of the wall",
"An air gap to prevent continuity of structure",
"A layer of insulating material",
"All of the above"
]
},
{
"n": 26,
"stem": "The best location for fixing ventilators is:",
"opts": [
"As far as possible from the ceiling",
"As high as possible under the ceiling",
"Exactly midway between the floor and ceiling",
"Exactly 1.2m from the floor level."
]
},
{
"n": 27,
"stem": "The property of a material to absorb heat is known as its:",
"opts": [
"Thermal resistance",
"Thermal resistivity",
"Thermal conductivity",
"Thermal capacity"
]
},
{
"n": 28,
"stem": "Sabine equation is related to which of the following?",
"opts": [
"Sound",
"Heat",
"Weight",
"Light"
]
},
{
"n": 29,
"stem": "Slump test of concrete checks:",
"opts": [
"Strength of concrete",
"Workability of a fresh concrete",
"Proportions of a dry mix",
"None of the above"
]
},
{
"n": 30,
"stem": "1 square metre is equal to:",
"opts": [
"1.76 square feet",
"17.6 square feet",
"10.76 square feet",
"100.76 square feet"
]
}
]"""

KEY = {
    2: ("c", "An oculus is a round opening or window, as at the top of the Pantheon dome in Rome."),
    3: ("d", "The photo shows the twin-towered west front of Westminster Abbey, London (Gothic, towers completed 1745)."),
    10: ("a", "Traditional Bhutanese houses mostly have a low-pitched gable roof raised above the attic and covered with shingles."),
    13: ("b", "Seismic design (IS 13920, followed in Bhutan) makes columns stronger than beams so that beams yield first and the frame does not collapse."),
    14: ("b", "Floors and roofs span on timber beams, so the length of timber available limited room widths (larger rooms need columns)."),
    16: ("a", "Drain pipes are usually laid at about 1 in 40 to 1 in 100, i.e. roughly 1-2.5%, for self-cleansing flow."),
    17: ("d", "IC = inspection chamber, built at junctions and bends for cleaning drains."),
    20: ("b", "Moving the picture plane further from the observer (towards the object) enlarges the projected perspective."),
    21: ("a", "In the traditional (painter's) colour wheel red, yellow and blue are the primary colours."),
    22: ("b", "A retaining wall holds back earth filled behind it; a breast wall protects a cut face of natural ground."),
    23: ("c", "Gradient = vertical rise / horizontal distance (e.g. 1 in 10)."),
    24: ("a", "The rise is the vertical height between the top surfaces of two successive steps; the riser is the vertical member itself."),
    26: ("b", "Ventilators are placed high, just under the ceiling, to let warm, stale air escape."),
    27: ("d", "Thermal (heat) capacity is the ability of a material to absorb and store heat."),
    30: ("c", "1 m = 3.281 ft, so 1 m² = 10.76 sq ft."),
}
FIX = {3: {"stem": "Historic architecture: identify the structure shown in the image.", "image": "/papers/me/tech3-architecture-2013-westminster.png"}}
T = TOPIC
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "The golden section (golden ratio), used for proportion in architecture, is approximately", ["1 : 1.414", "1 : 1.618", "1 : 1.732", "1 : 2"], "b",
            "The golden ratio is (1 + √5)/2 ≈ 1.618; 1.414 is √2 (the A-paper ratio)."),
    new_mcq(2, T, "Which classical order is the plainest, with an unfluted shaft, a simple base and a plain capital?", ["Corinthian", "Ionic", "Composite", "Tuscan"], "d",
            "The Tuscan order is a simplified Roman form of the Doric with an unfluted shaft and plain capital."),
    new_mcq(3, T, "The Ta Dzong in Paro, the round watchtower above Rinpung Dzong, now houses the", ["National Museum of Bhutan", "National Library of Bhutan", "Supreme Court", "National Assembly"], "a",
            "The Ta Dzong (watchtower) has housed the National Museum of Bhutan since 1968."),
    new_mcq(4, T, "The Great Pyramid of Giza in Egypt was built as a", ["temple for daily worship", "royal palace", "tomb for a pharaoh", "granary"], "c",
            "The Great Pyramid was built as the tomb of the pharaoh Khufu (about 2560 BC)."),
    new_mcq(5, T, "In a traditional Bhutanese house, the room that holds the household altar is called the", ["dochey", "choesham", "utse", "kemar"], "b",
            "The choesham (altar room) is the best room of the house; dochey is a courtyard, utse a dzong's central tower and kemar the red band."),
    new_mcq(6, T, "The gilded roof finial on top of a lhakhang or the central tower of a dzong is called the", ["rabsel", "kachen", "sertog", "bogh"], "c",
            "The sertog (serto) is the golden finial; rabsel is the projecting window bay and kachen the column."),
    new_mcq(7, T, "In the western valleys of Bhutan (Paro, Thimphu, Punakha), the walls of traditional houses were mostly built of", ["bamboo matting", "fired brick", "reinforced concrete", "rammed earth"], "d",
            "Rammed earth (pisé) is typical of the western valleys; stone is common in central and eastern Bhutan."),
    new_mcq(8, T, "Concrete is cured after placing mainly to", ["keep it moist so that the cement hydrates fully and gains strength", "make it set faster", "change its colour", "reduce its weight"], "a",
            "Curing keeps water in the concrete so hydration continues, giving strength and durability and reducing shrinkage cracks."),
    new_mcq(9, T, "The capital of the Corinthian order is decorated mainly with", ["triglyphs", "acanthus leaves", "a plain round cushion", "lotus petals only"], "b",
            "The Corinthian capital is bell-shaped with rows of acanthus leaves and small volutes; triglyphs belong to the Doric frieze."),
    new_mcq(10, T, "On a floor plan, the arrow drawn on a stair and labelled 'UP' points", ["in the direction a person climbs the stair", "towards the lowest step", "towards north", "towards the main entrance"], "a",
            "The arrow starts at the lower level and points in the direction of rise (going up)."),
    new_mcq(11, T, "According to the mass law, the airborne sound insulation of a solid single-leaf wall increases mainly with its", ["colour", "surface smoothness", "mass per unit area", "thermal conductivity"], "c",
            "Mass law: doubling the mass per unit area adds about 6 dB of sound reduction."),
]
Q += [
    saq(1, T, """'As an architect you design for the present, with an awareness of the past, for a future which is essentially unknown.'
a) Do you agree with the statement? Give your reasons. (2 marks)
b) How relevant is the statement to you as an architect practising in Bhutan? (3 marks)""",
        [("a) A clear position with reasons: buildings serve today's users and needs, learn from history and tradition, and must be flexible/durable for unknown future needs", 2),
         ("b) Bhutan: rapid change and urbanisation, traditional architecture and identity (past), present needs (housing, services, codes), future (climate change, earthquakes, growth, technology) with examples", 3)],
        """a) Yes. A building is designed for the needs, budget, technology and rules of today; but good design learns from the past (climate-responsive forms, local materials, cultural meaning) and, because a building lasts 50-100 years, it must stay useful in a future we cannot predict - so it should be flexible, adaptable, durable and sustainable.
b) In Bhutan the statement is very relevant. The past is strong: dzongs, lhakhangs and farmhouses give the national identity, and the traditional architecture guidelines ask new buildings to carry rabsel, cornices and traditional roofs. The present brings fast urbanisation, new building types (offices, hotels, apartments, hospitals), RCC construction and new needs such as parking and services. The future is uncertain: climate change, earthquakes, growing towns and new technology. So an architect in Bhutan should reinterpret tradition rather than copy it, meet today's needs and codes, and design adaptable, earthquake-safe, energy-efficient buildings - for example flexible floor plans that can change use, and buildings using local materials with modern structure."""),
    saq(2, T, "List and explain two features of traditional Bhutanese architecture that reflect its response to local climatic conditions. (5 marks)",
        [("Two features correctly named (e.g. thick rammed-earth/stone walls, raised gable roof with ventilated attic and wide eaves, small openings on lower floors and rabsel facing the sun, orientation to the sun, ground floor for animals)", 1),
         ("Each feature explained with how it responds to the climate (cold winters, sun, rain, snow, wind), 2 marks each", 4)],
        """1. Thick rammed-earth or stone walls with small openings on the lower floors - the heavy walls store the day's heat and release it at night (thermal mass), keep out cold winds, and the few small openings reduce heat loss in the cold winters of the inner valleys.
2. Raised, low-pitched gable roof with an open, ventilated attic and wide overhangs - the wide eaves protect the earth walls and timber from rain and summer sun and shed rain and snow; the open attic is ventilated so crops, hay and chillies can be dried, and the stored hay insulates the living floor below.
(Other accepted features: houses oriented towards the sun with the large timber rabsel windows on the sunny upper floor; animals kept on the ground floor so their warmth rises to the living floor; buildings sited on south-facing slopes.)"""),
    saq(3, T, """Answer the following on 'green design' and 'passive solar design'.
a) Explain the similarities between them. (2 marks)
b) Explain the differences between them. (3 marks)""",
        [("a) Both reduce energy use and environmental impact, use climate, orientation, daylight and the building fabric, aim at comfort and lower running cost", 2),
         ("b) Green design is broader (site, water, materials, waste, indoor quality, energy, operation; rating systems); passive solar design is one strategy within it using the sun for heating/lighting (orientation, glazing, thermal mass, insulation, shading) without mechanical systems", 3)],
        """a) Similarities: both aim to reduce the energy a building uses and its harm to the environment; both start from the climate and site (orientation, sun, wind); both use the building itself - form, windows, insulation, thermal mass, daylight - to give comfort; both lower running costs.
b) Differences: green design is a whole approach covering the full life of the building - site selection, energy efficiency and renewables, water saving and rainwater harvesting, low-impact and recycled materials, waste, indoor air quality and operation - often measured by rating systems (e.g. LEED, GRIHA). Passive solar design is one part of it: it uses the sun's energy directly, without pumps or fans, to heat and light the building - south-facing glazing (in the northern hemisphere), thermal mass to store heat, insulation to keep it, and overhangs to shade the summer sun. A building can be passive solar but not fully green (e.g. built of high-embodied-energy materials and wasting water)."""),
    saq(4, T, """Reflect on your architectural education.
a) From the things that you learned in college, what did you find most relevant to Bhutan? (2 marks)
b) How would you use it in your practice? (3 marks)""",
        [("a) A relevant area named with reasons linked to Bhutan's needs (e.g. earthquake-resistant design, climate-responsive/passive design, conservation of heritage, urban planning, low-cost housing)", 2),
         ("b) Practical, specific ways to apply it in projects in Bhutan, with examples", 3)],
        """Any well-reasoned answer is accepted. Example:
a) Climate-responsive and earthquake-resistant design. Bhutan is in a high seismic zone (earthquakes of 2009 and 2011 damaged many buildings) and has cold winters in most towns where heating uses much energy; both topics answer real needs.
b) In practice I would orient buildings to the sun, place living rooms and large windows on the south side, use thermal mass, insulation and shading, and plan cross-ventilation - saving heating costs; I would design regular, symmetrical plans, strong-column-weak-beam frames, proper bands and ties in masonry, and follow the building code; I would also apply these lessons to traditional construction (e.g. improving rammed-earth houses with timber bands) and share them with clients and local builders."""),
]
C1 = """CASE 1
Bhutan is undergoing rapid socio-economic change and progress. These changes often manifest themselves in construction of new houses and other development projects around the country."""
C2 = """CASE 2
Mr. Dorji and his wife Aum Pem are professionals who live in Thimphu. During free time Mr. Dorji likes to paint while Aum Pem enjoys weaving textiles. They have a 12-year-old daughter and a 10-year-old son. Recently they bought a plot of land measuring 40 m x 25 m.
The plot is located on a gentle south-facing slope on the outskirts of Thimphu with a very good view of the river below and the mountains across the valley. It abuts an access road on its south side (north is up on the plot sketch).
The couple wants to build their family house on this plot and they have hired you as an architect. They are quite flexible about the spatial requirements though they have requested you to provide areas for their hobbies and an additional guest bedroom. They would also like to have ample open space around the house both for gardening and outdoor activities for the children. They have also expressed a desire for a traditional outlook of the house, built preferably with traditional materials."""
Q += case(GROUP_TAG, 1, T, C1, issues=DRAW, items=[
    ("Question 1: Using examples and sketches, describe how the new and emerging developments affect the traditional architecture of Bhutan and its cultural landscape.", 30,
     [("Effects on traditional architecture: RCC frames with applied traditional elements, loss of craftsmanship and proportions, new materials (CGI, glass, concrete), abandonment/ demolition of old houses, change of building types", 10),
      ("Effects on the cultural landscape: urban sprawl, roads and hydropower, loss of farmland/ terraces, settlements losing their relation to dzong, lhakhang and landscape, crowded towns, heights and density", 10),
      ("Bhutanese examples (Thimphu, Phuentsholing, Paro, farmhouse conversions, highway towns)", 5), ("Sketches comparing traditional and new (e.g. farmhouse vs. RCC building, village vs. town)", 5)],
     """Effects on architecture: most new buildings are RCC frames with brick infill; traditional features (rabsel, cornices, roofs, paintings) are often added as decoration in concrete or paint rather than built in timber, and the proportions of traditional buildings are lost when buildings become 5-6 storeys. Traditional skills (zowpon, rammed-earth builders) decline; old farmhouses are abandoned, demolished or altered with CGI roofs and concrete extensions; new building types (apartments, hotels, offices, shops) have no traditional model. Positive effects: better services, sanitation and earthquake safety, and the guidelines keep some identity.
Effects on the cultural landscape: towns such as Thimphu and Phuentsholing have grown rapidly and sprawl onto farmland and slopes; roads, hydropower projects and highway towns change valleys; terraced fields and orchards near towns become plots; the dzong or lhakhang is no longer the dominant landmark as new blocks block views; village clusters lose their relation to fields, forests and sacred sites; rural-urban migration leaves empty houses (gungtong).
Examples: Thimphu's Norzin Lam area and Changzamtog, Paro valley along the airport road, farmhouses converted to hotels and homestays.
Sketches: a traditional farmhouse (rammed earth, rabsel, raised roof) next to a concrete apartment with applied features; a village in its landscape versus a dense town."""),
    ("Question 2: Against the backdrop of rapid socio-economic change, argue for or against the relevance of the traditional architecture of Bhutan.", 20,
     [("Clear position stated and kept", 4), ("Arguments: identity and Gross National Happiness/ culture, climate responsiveness, sustainability and local materials, tourism, community and craft; or against - modern needs, cost, seismic weakness, density, new functions", 10),
      ("Counter-arguments answered; examples and a balanced conclusion (adapt and reinterpret tradition)", 6)],
     """A model answer arguing that traditional architecture remains relevant (either side is accepted if well argued):
1. Identity and culture - traditional architecture expresses Bhutanese values and is part of preserving culture, a pillar of Gross National Happiness; it makes Bhutanese towns and villages unique and supports tourism.
2. Climate and sustainability - thick earth and stone walls, raised roofs and sunny orientation suit the climate; local materials have low embodied energy and can be reused, which matters with climate change.
3. Community and skills - building with the community and the zowpon keeps crafts alive and local money in the village.
4. It can adapt - traditional elements, proportions and principles (courtyards, orientation, roof forms) can be used with modern structure and services, as in many new public buildings.
Counter-arguments and answers: traditional buildings are said to be weak in earthquakes and unsuitable for high density and new functions; but they can be strengthened (timber bands, better rammed-earth practice), and the principles - not exact copies - can guide new buildings.
Conclusion: traditional architecture is relevant if it is reinterpreted, not only applied as decoration."""),
])
Q += case(GROUP_TAG, 2, T, C2, issues=DRAW, items=[
    ("Question 1: Describe how you would approach this project to meet the clients' objectives and the site conditions.", 10,
     [("Brief: meet the clients, list needs (family rooms, painting studio, weaving room, guest bedroom, open space, traditional look), budget and rules", 4),
      ("Site study: survey and contours, south slope, views of river and mountains, sun, wind, access road on the south, soil, services, setbacks and rules", 4), ("Process: concept, approvals, drawings, materials and craftsmen", 2)],
     """Approach: meet Mr. Dorji and Aum Pem to understand their lifestyle, needs, budget and time; prepare an area programme (living, dining, kitchen, altar room, three bedrooms plus a guest bedroom, painting studio with good north light, weaving room, toilets, store, open spaces for gardening and play). Study the site: survey with contours of the gentle south-facing slope, sun path, views towards the river and mountains, prevailing wind, access from the road on the south, soil and drainage, water, power and sewer connections, and the local building rules (setbacks, coverage, height, traditional architecture guidelines). Then develop options and a concept with the clients, prepare drawings for approval, choose materials and craftsmen, and supervise construction."""),
    ("Question 2: Propose a design concept and describe why you arrived at it.", 10,
     [("A clear concept (e.g. a traditional house stepping with the slope round a sunny garden court; public spaces near the road, private above; hobby rooms with best light and views)", 5),
      ("Reasons linked to the clients (hobbies, children, guests, gardening, traditional look) and the site (south sun, views, slope, road on the south)", 5)],
     """Concept (example): 'a traditional home in its garden' - a two-storey Bhutanese house set across the slope, facing south to the sun and the view, with the entrance and parking near the road and the house set back up the slope to leave a large garden in front and play areas on the side.
Ground floor: entrance, living and dining opening to a south terrace and garden, kitchen and store, guest bedroom with toilet, and Aum Pem's weaving room with good daylight. First floor: altar room (choesham), three bedrooms and the painting studio with large north-facing windows (even light for painting) and a rabsel on the south for the view. Attic under the raised roof for storage and drying.
Reasons: south orientation gives winter sun and views; stepping with the slope reduces cutting; hobby rooms get the right light; open space for gardening and children; the traditional form meets the clients' wish and the guidelines."""),
    ("Question 3: Specify the main building materials to be used and the reason for doing so.", 10,
     [("Materials named for foundation, walls, floors, openings and rabsel, roof, finishes", 5), ("Reasons: traditional look, local availability, thermal performance, durability, earthquake safety, cost and maintenance", 5)],
     """Foundation and plinth: stone masonry in cement mortar (strong, local, resists moisture). Walls: rammed earth or stone masonry for the traditional look and thermal mass, with timber or RC bands at lintel and floor levels for earthquake safety (or an RCC frame with stone/rammed-earth infill if the clients prefer). Upper floor and openings: timber floors, timber windows, doors and rabsel made by local carpenters (traditional character, light, warm). Roof: timber trusses with a raised traditional roof covered with CGI sheets or shingles (light weight, sheds rain and snow). Finishes: lime/mud plaster and traditional paintings. Reasons: they meet the request for a traditional outlook, are locally available, have low embodied energy, keep the house warm in Thimphu's winter, and with bands and good detailing are safe in earthquakes."""),
    ("Question 4: Provide basic schematic design drawings (site layout, floor plans, elevations and sections). Do not forget to indicate the north direction in your illustrations.", 20,
     [("Site layout: 40 m x 25 m plot, road on the south, house position with setbacks, garden, play area, parking, contours, north point", 5),
      ("Floor plans: all spaces (incl. studio, weaving room, guest bedroom), circulation, furniture, dimensions", 7), ("Elevations: traditional character (rabsel, cornice, roof), materials", 4), ("Sections: levels on the slope, floors, roof/attic, sun angle; overall quality, labels, scale", 4)],
     """Site layout (1:200): the 40 m x 25 m plot with contours, road along the south boundary, gate and parking, house set back up the slope, front garden, vegetable garden and children's play area, trees, septic tank or sewer, north point and scale. Floor plans (1:100): as in the concept, with dimensions, furniture and stairs. Elevations: the south elevation with rabsel, timber windows, cornice and raised roof; other elevations. Section across the slope: plinth and steps, ground and first floor, attic and roof, winter sun angle entering the south rooms. All drawings labelled, with north direction."""),
])
PATTERN = STANDARD
