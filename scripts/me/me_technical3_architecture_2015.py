"""ME Technical Paper III (Subject Specialisation Paper), Architecture, BCSE 2015 - real paper (PDF sent by the founder; exam held 11 Oct 2015).
Standard pattern, same as the 2025 Architecture paper (the latest), so it is ADDED to the pattern. The 2015 paper already has the
latest layout (30 MCQ x 1, 4 short answers x 5, Section B Case 1 or Case 2 x 50): no re-layout of marks was needed. Short answers
with printed sub-marks (3 + 2, 2 + 3, 1 + 4, 2 + 3) are shown as parts a) and b). Case 1 is loaded as its three printed parts
(15 + 25 + 10) and Case 2 as its four printed parts (10 + 10 + 15 + 15).
Repeats (same question already live for Architecture; recorded as 2015 appearances, NOT loaded and not padded): MCQ 23 (first
coat in painting = 2016/2023/2024 MCQ, same stem) and MCQ 26 (in RCC steel gives tensile strength = 2019 MCQ 'Concrete is
reinforced to improve', same options). Part I therefore has 28 MCQs here.
Kept although similar to a live item: short answer 2 (factors in green building design, list + explain three) is close in topic
to the 2025 short answer on five principles of sustainable architecture, but it is a different question (list + 3 explained);
MCQ 10 (which is NOT a work of Le Corbusier - Guggenheim Bilbao) differs from the 2019 MCQ 'Guggenheim Bilbao is designed by';
MCQ 13 (identify the Parthenon from a photo) differs from the live MCQs on the Parthenon's order and column count.
Replaced by new MCQs of the same kind (marked new): 1 ('Thigtshed' - term not found in any source, meaning cannot be confirmed),
2 (which pair of Bhutanese terms is wrong - Kachen~zhu, Boh~phana, Mago~shamig, Pem~chotseg - pairings cannot be confirmed),
3 (order of roof layers Shinglep, Tsim, Dangchung, Gungchung - cannot be confirmed), 4 (wrong translation - 'Gochu' could not be
confirmed as door or window), 6 (identify the dzong in the photo - Claude cannot be sure which dzong the small photo shows),
7 (simplification of form and absence of ornament - fits both 'International style' and 'Modern architecture'), 12 (St Peter's
Basilica - Renaissance in plan and dome but its facade and piazza are Baroque: two options defensible), 16 (curvature of a
column with constant diameter ratio - obscure, no source confirms an answer), 20 (wooden divisions between panes are muntins/
glazing bars; the intended 'mullions' is technically wrong), 25 (failure to test bearing capacity - 'unsafe design' and 'all of
the above' both defensible).
Fixes: MCQ 14 'Bahaus' -> 'Bauhaus'; MCQ 5 'as long as it sacred' -> 'as long as it is a sacred'.
Web checks (founder rule 1 Dec 2026): MCQ 5 - the kemar (red ochre band) runs just below the roof of dzongs, lhakhangs and
chortens and is reserved for religious buildings, so it cannot be placed anywhere (Wikipedia, 'Architecture of Bhutan',
https://en.wikipedia.org/wiki/Architecture_of_Bhutan; Facts and Details, 'Elements in Bhutanese architecture',
https://factsanddetails.com/south-asia/Bhutan/Arts_Culture_Sports_Bhutan/entry-7917.html); option d (framed by bogh) is not
confirmed but c is clearly the false statement. MCQ 17 - the pinwheel of four whole bricks round a square half brick shown in the
figure is the Spanish bond paving pattern (HGTV, 'A Complete Guide to Brick Patterns for Walkways',
https://www.hgtv.com/gardening/landscaping-and-hardscaping/brick-patterns-for-walkways); sources describe it slightly
differently, but none of the other options (herringbone, stack, running) fits. MCQ 8 - Frank Lloyd Wright is credited with the
open floor plan in his Prairie houses (Wikipedia, 'Open plan', https://en.wikipedia.org/wiki/Open_plan).
Figures (cropped from the paper): MCQ 13 Parthenon photo (tech3-architecture-2015-parthenon.png), MCQ 17 paving pattern
(tech3-architecture-2015-paving.png), MCQ 18 timber joint (tech3-architecture-2015-joint.png: a cross-halving, i.e. a lap joint).
The dzong photo of MCQ 6 is not used (question replaced).
Drawing answers are sketched on paper and uploaded as photos.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Architecture): BCSE 2015, batch 1"
GROUP_TAG = "arch2015"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "architecture"
ADDS_TO_PAPER = True  # 2025 is the latest Architecture paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2015 Main Examination, Technical Paper III, Architecture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Architecture"

MCQ = r"""[
{
"n": 1,
"stem": "In traditional Bhutanese architecture, the term ‘Thigtshed’ refers to:",
"opts": [
"Entitlement.",
"Proportion.",
"Measuring tool used by the zowpon.",
"Drawing of the proposed building."
]
},
{
"n": 2,
"stem": "Which of the following combinations is not correct?",
"opts": [
"Kachen~zhu.",
"Boh~phana.",
"Mago~shamig.",
"Pem~chotseg."
]
},
{
"n": 3,
"stem": "In the roof of a Bhutanese house, which of the following is the correct order from top to bottom?",
"opts": [
"Shinglep, Tsim, Dangchung and Gungchung.",
"Shinglep, Dangchung, Tsim and Gungchung.",
"Shinglep, Gungchung, Tsim and Dangchung.",
"Shinglep, Tsim, Gungchung and Dangchung."
]
},
{
"n": 4,
"stem": "Which translation of the Bhutanese architectural elements is not correct?",
"opts": [
"Gochu ~ Window.",
"Dhung ~ Beam.",
"Kachen ~ Column.",
"Zhu ~ Bow."
]
},
{
"n": 5,
"stem": "Which of the following is not true about ‘Keymar’ in Bhutanese architecture?",
"opts": [
"It is generally painted in red colour.",
"It indicates that the structure is a sacred religious place.",
"It can be placed anywhere on the wall as long as it sacred religious structure.",
"It is generally framed by Boh on the upper and lower sides with a timber lintel band."
]
},
{
"n": 6,
"stem": "Identify the Dzong shown in the image.",
"opts": [
"Daga Trashiyangtse Dzong.",
"Trashigang Dzong.",
"Lhuntse Dzong.",
"Simtokha Dzong."
]
},
{
"n": 7,
"stem": "An architectural style generally characterized by simplification of form and absence of ornament is referred to as:",
"opts": [
"International style.",
"Modern architecture.",
"Postmodern architecture.",
"Classical architecture."
]
},
{
"n": 8,
"stem": "Which of the following architects is associated with the creation of the open floor plan?",
"opts": [
"Le Corbusier.",
"Walter Gropius.",
"Eero Saarinen.",
"F L Wright."
]
},
{
"n": 9,
"stem": "Which architect is famous for his design of the Farnsworth House, a minimalist house with only one interior room that was completely enclosed in glass?",
"opts": [
"Philip Johnson.",
"Ludwig Mies van der Rohe.",
"Le Corbusier.",
"Michael Graves."
]
},
{
"n": 10,
"stem": "Which of the following is not a work of Le Corbusier?",
"opts": [
"Esprit Nouveau Pavilion in Paris.",
"Chapel of Notre Dame du Haut in Ronchamp.",
"Guggenheim in Bilbao.",
"Villa Savoye near Paris."
]
},
{
"n": 11,
"stem": "Who said ‘Architecture should speak of its time and place, but yearn for timelessness’?",
"opts": [
"Frank Gehry.",
"Rem Koolhaas",
"Tadao Ando.",
"Buckminster Fuller."
]
},
{
"n": 12,
"stem": "St. Peter’s Basilica in Rome is an example of:",
"opts": [
"Gothic architecture.",
"Baroque architecture.",
"Classical architecture.",
"Renaissance architecture."
]
},
{
"n": 13,
"stem": "Identify the structure shown in the image.",
"opts": [
"Paestum.",
"Colosseum.",
"Parthenon.",
"None of the above."
]
},
{
"n": 14,
"stem": "The correct order of the evolution of the different architectural styles from the earliest to the latest is:",
"opts": [
"Gothic, Baroque, Renaissance and Bahaus.",
"Baroque, Gothic, Renaissance and Bahaus.",
"Renaissance, Baroque, Bahaus and Gothic.",
"Gothic, Renaissance, Baroque and Bahaus."
]
},
{
"n": 15,
"stem": "Which of the following is not a part of the entablature?",
"opts": [
"Cornice.",
"Frieze.",
"Capital.",
"Architrave."
]
},
{
"n": 16,
"stem": "In classical architecture if the ratio of upper to lower diameter of a column is constant, the degree of curvature will be:",
"opts": [
"More pronounced in the longer column than in the shorter.",
"More pronounced in the shorter column than in the longer.",
"Independent of the length of the column.",
"None of the above."
]
},
{
"n": 17,
"stem": "The brick paving pattern shown in the figure is:",
"opts": [
"Herringbone.",
"Stack bond.",
"Spanish bond.",
"Running bond."
]
},
{
"n": 18,
"stem": "The timber joint shown in the image is an example of:",
"opts": [
"Mortise and tenon joint.",
"Dovetail joint.",
"Dowel joint.",
"Lap joint."
]
},
{
"n": 19,
"stem": "In perspective drawing, the picture plane is set _____ to the line of sight.",
"opts": [
"Parallel.",
"At 90º.",
"At 30º.",
"At 15º."
]
},
{
"n": 20,
"stem": "The wooden divisions between panes of glass on windows are known as:",
"opts": [
"Mullions.",
"Moldings.",
"Sash.",
"Lintel."
]
},
{
"n": 21,
"stem": "An open, roofed porch, usually enclosed on the outside by a railing or balustrade and often wrapping around two or more or all of the sides of a building is called:",
"opts": [
"Balcony.",
"Veranda.",
"Patio.",
"Terrace."
]
},
{
"n": 22,
"stem": "Granite is an example of:",
"opts": [
"Igneous rocks.",
"Sedimentary rocks.",
"Metamorphic rocks.",
"None of the above."
]
},
{
"n": 23,
"stem": "In painting a surface, the first coat applied is:",
"opts": [
"Primer.",
"Undercoat.",
"Topcoat.",
"Base."
]
},
{
"n": 24,
"stem": "Tertiary colours are produced by adding:",
"opts": [
"A primary colour to a primary colour.",
"A secondary colour to a secondary colour.",
"A primary colour to a secondary colour.",
"All of the above."
]
},
{
"n": 25,
"stem": "Failure to test and determine the bearing capacity of the soil will lead to:",
"opts": [
"Conservative assumptions of the soil conditions.",
"Adoption of inappropriate/ unsafe design solutions.",
"Over-design of foundation structures.",
"All of the above."
]
},
{
"n": 26,
"stem": "In RCC, steel corresponds to which strength?",
"opts": [
"Compressive.",
"Tensile.",
"Both compressive and tensile.",
"None of the above."
]
},
{
"n": 27,
"stem": "Which of the following conditions need to be fulfilled for soundproofing of constructions?",
"opts": [
"Airtight construction to prevent sound transmission in air.",
"Heavyweight construction to reduce low frequency sound transmission.",
"Lightweight insulation to reduce high frequency sound transmission.",
"All of the above."
]
},
{
"n": 28,
"stem": "The unit used to measure the amount of light given off by a light source is:",
"opts": [
"Luminance.",
"Luminaire.",
"Lumen.",
"Lux."
]
},
{
"n": 29,
"stem": "In house plumbing, the capacity of storage tanks depends on which of the following?",
"opts": [
"Type of buildings such as residential, public or industrial.",
"Whether water supply is continuous or intermittent.",
"Frequency of replenishment of overhead tanks.",
"All of the above."
]
},
{
"n": 30,
"stem": "Which of the following is not true about the passive solar design?",
"opts": [
"Technical measures which use power and fuel to operate.",
"Local climatic considerations.",
"Building orientation.",
"Natural ventilation."
]
}
]"""
IMG = "/papers/me/tech3-architecture-2015-"
FIX = {
    5: {"opts": ["It is generally painted in red colour.", "It indicates that the structure is a sacred religious place.",
                 "It can be placed anywhere on the wall as long as it is a sacred religious structure.",
                 "It is generally framed by Boh on the upper and lower sides with a timber lintel band."]},
    13: {"image": IMG + "parthenon.png"},
    14: {"opts": ["Gothic, Baroque, Renaissance and Bauhaus.", "Baroque, Gothic, Renaissance and Bauhaus.",
                  "Renaissance, Baroque, Bauhaus and Gothic.", "Gothic, Renaissance, Baroque and Bauhaus."]},
    17: {"image": IMG + "paving.png"},
    18: {"image": IMG + "joint.png"},
}
KEY = {
    5: ("c", "The kemar (red ochre band) is reserved for religious buildings and runs just below the roof; it cannot be placed anywhere on the wall."),
    8: ("d", "Frank Lloyd Wright opened up the interior of his Prairie houses into flowing spaces - the open floor plan."),
    9: ("b", "The glass-walled Farnsworth House (Plano, Illinois, 1951) is by Ludwig Mies van der Rohe."),
    10: ("c", "The Guggenheim Museum Bilbao (1997) is by Frank Gehry; the other three are by Le Corbusier."),
    11: ("a", "The words 'Architecture should speak of its time and place, but yearn for timelessness' are Frank Gehry's."),
    13: ("c", "The photo shows the Doric temple on the Acropolis of Athens - the Parthenon."),
    14: ("d", "Gothic (12th-16th c.), Renaissance (15th-16th c.), Baroque (17th-18th c.), Bauhaus (1919-1933)."),
    15: ("c", "The entablature is architrave, frieze and cornice; the capital is the top of the column below it."),
    17: ("c", "Four whole bricks round a square half brick form a pinwheel - the Spanish bond paving pattern."),
    18: ("d", "Both members are cut to half their depth and overlap: a halving (lap) joint."),
    19: ("b", "The picture plane is set perpendicular (90 degrees) to the central line of sight."),
    21: ("b", "A veranda is an open, roofed porch with a railing, often wrapping round the building."),
    22: ("a", "Granite forms by slow cooling of magma underground: an igneous (plutonic) rock."),
    24: ("c", "A tertiary colour is a primary mixed with a neighbouring secondary colour (e.g. red-orange)."),
    27: ("d", "Good sound insulation needs airtightness, mass for low frequencies and absorbent layers for high frequencies."),
    28: ("c", "Luminous flux - the total light given off by a source - is measured in lumens; lux is lumens per square metre."),
    29: ("d", "Storage capacity depends on the type of building, continuity of supply and how often tanks are refilled."),
    30: ("a", "Passive solar design relies on climate, orientation, mass and ventilation, not on powered mechanical systems."),
}
T = TOPIC
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "In traditional Bhutanese construction, the master carpenter who plans the building and leads the carpenters is called the", ["zowpon", "gup", "lopen", "drungtsho"], "a",
            "The zowpon (zopon) is the master carpenter; a gup is a local leader, a lopen a teacher and a drungtsho a traditional physician."),
    new_mcq(2, T, "In a dzong, the tall central tower that usually houses the main temple is called the", ["utse", "dochey", "rabsel", "kemar"], "a",
            "The utse is the central tower; the dochey are the courtyards, the rabsel the projecting window bay and the kemar the red band."),
    new_mcq(3, T, "In a traditional Bhutanese house, the open space between the top ceiling and the raised roof is mainly used for", ["storing and drying hay, grain and food", "the family altar room", "keeping cattle", "the kitchen hearth"], "a",
            "The roof is raised on posts above the top ceiling; the airy attic is used to store and dry hay, grain, meat and chillies."),
    new_mcq(4, T, "In a dzong, the 'dochey' is the", ["courtyard", "central tower", "main entrance door", "roof finial"], "a",
            "Dochey are the paved courtyards round which the administrative and monastic wings are arranged."),
    new_mcq(5, T, "Punakha Dzong stands at the confluence of the", ["Pho Chhu and Mo Chhu", "Wang Chhu and Pa Chhu", "Mangde Chhu and Chamkhar Chhu", "Drangme Chhu and Kuri Chhu"], "a",
            "Punakha Dzong (1637-38) was built where the Pho Chhu (male river) and Mo Chhu (female river) meet."),
    new_mcq(6, T, "The essay 'Ornament and Crime' (1908), which attacked decoration in architecture, was written by", ["Adolf Loos", "Le Corbusier", "Louis Sullivan", "Walter Gropius"], "a",
            "The Viennese architect Adolf Loos wrote 'Ornament and Crime', an early text of modernism."),
    new_mcq(7, T, "Notre-Dame Cathedral in Paris is an example of", ["Gothic architecture", "Baroque architecture", "Renaissance architecture", "Modernist architecture"], "a",
            "Notre-Dame (begun 1163) with its pointed arches, rib vaults and flying buttresses is French Gothic."),
    new_mcq(8, T, "The slight convex swelling given to the shaft of a classical column is called", ["entasis", "fluting", "abacus", "echinus"], "a",
            "Entasis corrects the optical illusion of a straight shaft looking thinner in the middle; fluting is the vertical grooves."),
    new_mcq(9, T, "The vertical member that divides a window opening into two or more lights is called a", ["mullion", "transom", "sill", "jamb"], "a",
            "A mullion is a vertical dividing member; a transom is a horizontal one; the sill is at the bottom and the jambs at the sides."),
    new_mcq(10, T, "A plate load test is carried out on site to find the soil's", ["bearing capacity", "moisture content", "plasticity index", "specific gravity"], "a",
            "Loading a steel plate in a pit and measuring settlement gives the safe bearing capacity of the soil."),
]
Q += [
    saq(1, T, """Answer the following on building rules and creativity.
a) It is often said that building rules and guidelines limit the creativity and innovation in architectural design. Argue 'for' or 'against' this statement in the context of Bhutan. (3 marks)
b) Use examples to illustrate your answer. (2 marks)""",
        [("a) A clear position (for or against) with at least three reasoned arguments (e.g. against: rules set a framework, creativity works within limits, protect identity, safety and context; for: rigid traditional features, uniform facades, little room for new materials/ forms)", 3),
         ("b) Bhutanese examples supporting the argument (e.g. buildings with traditional rabsel and roof on modern frames, Thimphu town facades, the Supreme Court or Tashichho Dzong extension, new institutional buildings)", 2)],
        """a) A model answer arguing 'against' (either side is accepted if well argued):
Rules and guidelines do not kill creativity; they give it a frame. The Bhutanese architecture guidelines and building rules set a few things - traditional roof, rabsel and cornice, colours, heights, setbacks and safety - to keep the national identity, protect the townscape and make buildings safe in an earthquake zone. Within these limits the architect is still free to plan spaces, use new materials and structure, respond to the site, climate and users, and reinterpret traditional elements. Good design has always worked within limits (budget, site, climate, codes); limits often push designers to find new solutions. Where rules are applied too rigidly (copy-paste facades, false traditional elements stuck on concrete boxes), the problem is often the way they are used, and the answer is to review the rules, not to drop them.
(Arguing 'for': rules fix many visual elements, so towns look uniform; new materials, forms and modern functions are forced into a traditional image; approvals discourage experiments.)
b) Examples: new institutional buildings in Thimphu (e.g. the Supreme Court complex) that use traditional elements with modern planning and structure; hotels and resorts that reinterpret rabsel, cornices and roofs in steel, glass and stone; on the other hand, rows of similar concrete buildings in Thimphu and Phuentsholing with applied timber-look details show how rules can lead to repetition."""),
    saq(2, T, """Answer the following on green building design.
a) List the main factors to be considered in green building design. (2 marks)
b) Explain any three of them briefly. (3 marks)""",
        [("a) Site selection and planning; energy efficiency/ passive design and renewables; water efficiency; materials and resources (local, low embodied energy, recycled); indoor environmental quality; waste management; operation and maintenance", 2),
         ("b) Three factors explained correctly with how they are achieved, 1 mark each", 3)],
        """a) Main factors: sustainable site selection and planning; energy efficiency (passive solar design, orientation, insulation, daylight, efficient equipment, renewable energy); water efficiency (rainwater harvesting, low-flow fittings, waste-water reuse); materials and resources (local, durable, low-embodied-energy, recycled and non-toxic materials); indoor environmental quality (daylight, fresh air, thermal and acoustic comfort); waste reduction during construction and use; and operation, maintenance and monitoring.
b) Three explained:
1. Energy efficiency - orient the building to the sun, use thermal mass and insulation, shade windows in summer, use daylight and efficient lighting, and add solar water heating or PV so that less energy is bought.
2. Water efficiency - collect rainwater from roofs, use low-flow taps and dual-flush cisterns, reuse grey water for gardens and flushing, and use permeable paving so storm water soaks into the ground.
3. Materials - use local stone, timber, rammed earth and bamboo with low embodied energy and transport, recycled or recyclable materials, and avoid toxic paints and finishes."""),
    saq(3, T, """Answer the following on traditional Bhutanese houses.
a) List three important actors in the design and construction of traditional Bhutanese houses. (1 mark)
b) Explain the roles of the three actors. (4 marks)""",
        [("a) Three actors, e.g. the zowpon (master carpenter), the mason/ wall builder, and the house owner with the community (or the lama/ astrologer)", 1),
         ("b) Roles: zowpon designs without drawings, sets out and proportions, makes timber work; mason/ rammed-earth or stone builders build walls; owner provides materials, labour and decides needs; community labour and the lama/ astrologer choose site and date and perform rituals", 4)],
        """a) The zowpon (master carpenter), the masons (stone masons or rammed-earth wall builders) and the house owner with the village community (the lama or astrologer is also accepted).
b) 1. Zowpon - the traditional 'architect': there are no drawings; he plans the house with the owner, decides its size and proportions with his measuring tools and experience, sets out the plan, makes all the timber work (windows, rabsel, columns, beams, floors, roof) and directs the other workers.
2. Masons and wall builders - build the stone foundations and walls or the rammed-earth walls (layer by layer in timber formwork), following the zowpon's layout.
3. Owner and community - the owner states the needs, provides timber, stone and food, and arranges labour; neighbours help in turns (labour exchange), especially for rammed-earth walls and roofing. The lama or astrologer chooses an auspicious site and dates and performs rituals at the foundation and on completion; painters (lha-rip) decorate the timber."""),
    saq(4, T, """Answer the following about a building you admire.
a) Name a historical, traditional or contemporary building that you like the most and say why you like it. (2 marks)
b) Explain its main design features, with sketches. (3 marks)""",
        [("a) A real building correctly named and located, with clear reasons for liking it (form, setting, function, meaning)", 2),
         ("b) Main design features explained correctly (plan, form, structure, materials, light, relation to site) with labelled sketches", 3)],
        """Any real building is accepted if the facts are correct. Example:
a) Punakha Dzong (1637-38), at the confluence of the Pho Chhu and Mo Chhu. I like it because it sits perfectly in its setting, it is both a fortress and a monastery, and it shows the skill of Bhutanese builders who built it without drawings.
b) Design features: a long, narrow plan following the strip of land between the two rivers; massive, battered whitewashed walls with small openings below and timber rabsels above; three courtyards (dochey) - administrative and monastic - with the tall utse tower between them; a cantilever bridge as the approach; layered roofs with shingles and a golden finial; rich timber work, cornices and paintings. Sketches: a plan showing the courtyards and utse along the river confluence, and an elevation showing battered walls, rabsels and roofs - labelled.""", issues=DRAW),
]
C1 = """Case 1
The traditional architecture of Bhutan is widely accepted to be derivative of and influenced by the culture of the people of Bhutan, topography of the land, geographic location, local building materials, skills of the local craftsmen, etc."""
C2 = """Case 2
The Department of Culture has hired you as an architect to design a Dzong for one of the Dzongkhags. The Department has issued a design brief which states that the proposed Dzong has to provide (i) office spaces for 100 Dzongkhag Administration staff, two meeting halls and other ancillary spaces and (ii) prayer hall and residential quarters with ancillary spaces for 100 monks. The brief also states that the architect will advise and assist the Department to select an appropriate site for the proposed Dzong construction."""
Q += case(GROUP_TAG, 1, T, C1, issues=DRAW, items=[
    ("Question 1: List five different examples of Bhutanese architecture and describe how they contribute to giving a unique identity to a place. Use illustrations to support your answer.", 15,
     [("Five examples named (e.g. dzong, lhakhang/ goenpa, chorten, traditional farmhouse, cantilever/ chain bridge; also mani wall, lhakhang in town)", 5),
      ("How each gives identity to its place (landmark, setting, cultural/ religious meaning, regional character)", 5), ("Illustrations of each example", 5)],
     """Five examples: 1. Dzong (e.g. Punakha, Trongsa) - the fortress-monastery is the landmark of each dzongkhag, seen from far away, and marks the centre of religious and civil life. 2. Lhakhang and goenpa (e.g. Kyichu Lhakhang, Taktshang) - temples and monasteries mark sacred sites; their kemar, golden roofs and prayer flags make a village or cliff recognisable. 3. Chorten (e.g. Chendebji, the Memorial Chorten) - built at passes, crossings and junctions to protect the place; they mark routes and entrances. 4. Traditional farmhouse - rammed-earth houses in the west, stone in the centre and east, bamboo or timber houses in the south: their materials, form and decoration show the region and climate. 5. Traditional cantilever bridge (e.g. at Punakha or Paro Rinpung Dzong) or chain bridge - a crossing that gives identity to the river and the approach to a dzong.
Each uses local materials and craft and shares common elements (rabsel, cornices, roof, colours), so together they give Bhutanese places a unique, recognisable character. Illustrations: a simple sketch of each."""),
    ("Question 2: Describe each of the examples above in terms of siting, design considerations, use of materials, distinguishing architectural elements, cultural significance, etc.", 25,
     [("Dzong: ridge/ confluence siting for defence, courtyards and utse, battered walls, rabsel, kemar, dual system", 5), ("Lhakhang/ goenpa: sacred site, orientation, assembly hall and altar, kemar, golden finial, murals", 5),
      ("Chorten: at passes/ bridges/ junctions, types (Bhutanese, Tibetan, Nepali stupa), stone and mud, kemar, relics, circumambulation", 5), ("Farmhouse: slope and sun, ground floor cattle/ store, living upper floor, attic, rammed earth/ stone/ timber, rabsel, altar room (choesham)", 5),
      ("Bridge (or other fifth example): siting at narrow crossing, cantilevered timber beams from stone abutments/ chains, covered gateway, religious meaning", 5)],
     """1. Dzong - sited on ridges, spurs or river confluences for defence and visibility (Punakha at a confluence, Trongsa on a spur). Planned round courtyards (dochey) with the utse in the middle; administrative and monastic wings reflect the dual system. Massive battered stone or rammed-earth walls, small openings below and timber rabsels above, kemar on the religious parts, layered shingle or metal roofs with a gyaltshen. Seat of the dzongkhag administration and monastic body - symbol of unity and identity.
2. Lhakhang/ goenpa - sited on sacred or hidden places (cliffs, hilltops, valley centres); simple plan of an assembly hall (dukhang) with the altar opposite the entrance, sometimes a courtyard and circumambulation path; stone or rammed-earth walls with kemar, golden finial (serto), carved and painted timber, murals inside. Centre of village religious life and festivals.
3. Chorten - sited at passes, river crossings, junctions and village entrances to subdue harmful spirits; Bhutanese (square with red band), Tibetan (stupa) and Nepali (Chendebji) types; stone and mud, whitewashed, with relics and texts inside; walked round clockwise.
4. Farmhouse - on slopes facing the sun, near fields and water; ground floor for cattle and storage, upper floor for living, altar room (choesham) and kitchen, open attic under a raised roof for drying and storage; rammed earth (west), stone (centre/east), timber and bamboo (south); rabsel, cornices, painted symbols; houses the extended family and shows status.
5. Cantilever bridge - at a narrow point of the river; stacked timber beams cantilevered from stone abutments with covered gatehouses at both ends (or iron chains as in Thangtong Gyalpo's bridges); prayer flags and the gateway give the crossing religious meaning and make it a landmark."""),
    ("Question 3: In describing each of the examples above, use sketches to illustrate your points.", 10,
     [("Five clear sketches, one for each example, 2 marks each: correct form and proportions, key elements labelled (e.g. utse, dochey, rabsel, kemar, roof, attic, abutment)", 10)],
     """Five labelled sketches: 1. Dzong - plan with outer walls, courtyards and utse, plus elevation with battered walls, rabsels, kemar and roof. 2. Lhakhang - elevation with kemar, roof and finial, and a plan of the assembly hall and altar. 3. Chorten - elevation of a Bhutanese chorten with base, body, red band and roof/ finial. 4. Farmhouse - section showing cattle/ store floor, living floor, attic and raised roof, and elevation with rabsel. 5. Cantilever bridge - elevation showing stone abutments, cantilevered beams and gatehouses. Marks go to correct form and labels, not artistic skill."""),
])
Q += case(GROUP_TAG, 2, T, C2, issues=DRAW, items=[
    ("Question 1: Describe how you would approach this project and what factors would be considered for the selection of the site.", 10,
     [("Approach: understand the brief and users (administration and monastic body), consult the Department, Dzongkhag, clergy and community, study existing dzongs and guidelines, site options, programme and area schedule, concept, approvals, drawings and cost", 5),
      ("Site factors: size and slope, ground stability and soil (bearing, landslide, seismic), access and location to town, water and services, drainage and flooding, sun and climate, views/ visibility as a landmark, religious and astrological suitability, land ownership, environment and heritage", 5)],
     """Approach: study the brief and the two user groups (Dzongkhag administration and monk body); meet the Department of Culture, Dzongkhag, the clergy and the community; study existing dzongs, the traditional architecture guidelines and relevant rules; prepare an area programme; with the Department visit and assess possible sites; carry out site surveys (topography, soil investigation); develop concept options, discuss and agree; then detailed design, structural and services design, cost estimate, approvals and tender drawings, with traditional craftsmen (zowpon) involved.
Site selection factors: enough flat or gently sloping land for courtyards and future growth; stable ground (soil bearing capacity, no landslide or flood risk, seismic considerations); good access from the road and town centre for the public; water supply, power, drainage and sewer; a prominent, dignified location (ridge, spur or confluence) visible as a landmark; good sun and protection from cold winds; religious and astrological suitability (consulting lamas/ astrologers); land ownership and cost; environmental impact and existing heritage nearby."""),
    ("Question 2: What traditional design considerations would still be relevant, and what new elements need to be introduced and why?", 10,
     [("Traditional considerations still relevant: dzong form and massing, courtyards (dochey) and utse, separation of administrative and monastic wings (dual system), battered walls, rabsel, kemar, roof, orientation, proportions, traditional craftsmanship and symbolism", 5),
      ("New elements and reasons: earthquake-resistant structure, fire safety (detection, hydrants, compartments, escape), modern services (electricity, ICT, plumbing, heating), accessibility (ramps, lifts), parking and security, meeting halls with AV, energy efficiency", 5)],
     """Traditional considerations: the dzong as a fortress-like mass with inward-looking courtyards; separate courtyards for the administration and the monk body with the utse (central tower and main lhakhang) between them, reflecting the dual system; battered walls, small openings low down and rabsels above; kemar on the religious parts; traditional roofs and gyaltshen; correct proportions, symbolism and religious orientation of the lhakhang; use of traditional craft (timber carving, painting).
New elements and why: an earthquake-resistant structure (RCC or steel frame or reinforced masonry hidden within traditional forms) because Bhutan is in a high seismic zone; fire safety (detection and alarms, hydrants, compartments, non-combustible materials, escape routes) after fires such as Wangduephodrang Dzong in 2012; modern services - electricity, ICT networks, plumbing, toilets, heating; accessibility for disabled people (ramps, lifts); meeting halls with audio-visual systems; parking, security and public service areas; energy-efficient lighting and solar heating."""),
    ("Question 3: Propose a design concept and describe why you arrived at it. Specify the main building materials to be used and the reason for doing so.", 15,
     [("A clear design concept (e.g. two courtyards - administrative and monastic - linked by the utse, following the slope; public front, sacred core)", 5),
      ("Reasons for the concept (dual system, function, site, climate, symbolism)", 5), ("Main materials with reasons (stone/ rammed earth or RCC frame with stone cladding, timber for rabsel/ cornices/ roof structure, CGI/ shingles roof, local and fire-safe)", 5)],
     """Concept (example): 'two courtyards, one heart' - an outer administrative courtyard near the entrance for the 100 staff, meeting halls and public services, and an inner monastic courtyard with the prayer hall (kuenra) and monks' quarters, both linked by the utse with the main lhakhang at the centre. The building follows the contours, with the monastic part on the higher, quieter side and the public part near the road.
Reasons: it expresses the dual system of administration and religion as in historic dzongs; it separates public and monastic life for function, security and peace; the courtyards give sun, light and space for festivals (tshechu); the stepped mass fits the slope and makes a landmark.
Materials: stone masonry or rammed earth for the battered outer walls (local, durable, traditional appearance and thermal mass), with a reinforced concrete or steel frame inside for earthquake safety; timber for rabsels, cornices, columns, doors and roof structure (traditional craft and character, treated for fire); roof of CGI or traditional shingles on timber trusses; stone paving in courtyards; lime or mud plaster and natural paints. Local materials reduce cost and transport and keep the traditional character."""),
    ("Question 4: Provide schematic drawings (site layout, floor plans, elevations, sections and views) adequate to exhibit a sense of the functional layout of spaces, massing, proportion and aesthetics. Do not forget to indicate the north direction in your drawings.", 15,
     [("Site layout and floor plans: courtyards, utse, office wing for 100 staff, two meeting halls, prayer hall, monks' quarters, ancillary spaces, entrance, circulation, north point", 5),
      ("Elevations and sections: battered walls, rabsel, kemar, roofs, levels, proportions", 5), ("Views/ massing sketch and overall drawing quality, labels and scale", 5)],
     """Drawings should show: a site layout with access road, entrance, the two courtyards, utse, parking and landscape on the contours, with a north point and scale; floor plans of the administrative wing (offices for 100 staff, two meeting halls, records, toilets, stairs) and monastic wing (prayer hall, monks' quarters, kitchen, dining, store, toilets) round the courtyards; elevations showing battered whitewashed walls, small openings below, rabsels above, kemar on the religious block and layered roofs; a section through the courtyards and utse showing floor levels and roof; a perspective or bird's-eye view showing massing and proportion. Marks go to function, massing and proportion, labels and north direction rather than artistic skill."""),
])
PATTERN = STANDARD
