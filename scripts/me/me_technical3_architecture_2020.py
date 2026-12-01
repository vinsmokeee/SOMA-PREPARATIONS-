"""ME Technical Paper III (Subject Specialisation Paper), Architecture, BCSE 2020 - real paper (PDF sent by the founder; exam held 27 Feb 2021).
Standard pattern, same as the 2025 Architecture paper (the latest), so it is ADDED to the pattern. The 2020 paper already
has the latest layout (30 MCQ x 1, 4 short answers x 5, Case I or Case II x 50): no re-layout needed. Case I keeps its
three questions (15 + 20 + 15); Case II is one 50-mark design question (as printed; its four deliverables shown as (i)-(iv)).
Repeats (same question already live for Architecture, recorded as a 2020 appearance, NOT loaded and not padded): MCQ 11
(modular proportion system - Le Corbusier; live as a 2021 new MCQ on the Modulor). So Part I has 29 MCQs here.
Replaced by new MCQs of the same kind (marked new): 6 (Thimphu DCR 2016 definition of an area - the regulation's wording
could not be confirmed and built-up/ carpet/ covered area are close), 8 (function of shades and overhangs - blocking direct
sun, rain protection and 'winter sun in, summer sun out' are all defensible), 13 (largest face for most sun - 'north and
south' vs 'south and east': no single defensible answer; the live bank already has the south-glazing question),
18 (Bhutanese terms Sha-thong and Shari - cannot confirm), 19 (FAR for medium density mixed use in Thimphu DCR 2016 - cannot
confirm), 20 (rural setbacks in the Bhutan Building Regulations 2018 - cannot confirm), 24 (which elements the Bhutanese
Architectural Guidelines call 'secondary' - cannot confirm).
Fixes: MCQ 5 'In the 1907' -> 'In 1907'; MCQ 14 'Trail pit' -> 'Trial pit'; MCQ 17 'complimentary' -> 'complementary';
MCQ 23 'luminance' -> 'illuminance'; MCQ 26 Column I/ II (an image in the PDF) retyped into the stem; MCQ 27 stem made specific (a bare 'Which of the following is TRUE?' is
already live in another bank), names and quotes spelt correctly (Frank Lloyd Wright, Mies van der Rohe, 'less is a bore'); MCQ 30 'Renzo Paino' -> 'Renzo Piano',
'Legorretta' -> 'Legorreta'. Case I Q1 'level all the elements' -> 'label all the elements'.
Short answer 3 (ii) (matching the Dzongkha names Barthok, Taenthok, Gagona, Yotoka, Wothok to the parts of a farmhouse)
was replaced by a question on how the floors of a traditional farmhouse are used - Claude cannot confirm two of the five
matches - so short answer 3 is marked new.
Figures (cropped from the paper): MCQ 30 photo (public/papers/me/tech3-arch-2020-mcq30.png - the Messner Mountain Museum
Corones, by Zaha Hadid); Case II location map and 35 m x 25 m plot sketch (tech3-arch-2020-site.png; road along the east
side, north up). Case II Tables 1 and 2 (Jungzhina LAP regulations) are retyped into the case text.
To check by an architect: Case I Q1 (Payab Gochu - the Dzongkha names of the door elements in the model answer);
Case II reading of the plot as 'UV-2 (MD)' (Table 1 also lists a UV-2 Sub Category I with 4 floors).
Drawing answers are sketched on paper and uploaded as photos.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Architecture): BCSE 2020, batch 1"
GROUP_TAG = "arch2020"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "architecture"
ADDS_TO_PAPER = True  # 2025 is the latest Architecture paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Architecture"

MCQ = r"""[
{
"n": 1,
"stem": "The minimum thickness of a wall where single Flemish bond can be used is",
"opts": [
"Half-brick thick",
"One-brick thick",
"One and half-brick thick",
"Two-brick thick"
]
},
{
"n": 2,
"stem": "A Rock-cut style of architecture is presented by __________________ in India.",
"opts": [
"Shyama Rama Temple, Bishnupur",
"Kandariya Mahadeva Temple, Khajuraho",
"Sanchi Stupa, Sanchi",
"Kailasa Temple, Ellora"
]
},
{
"n": 3,
"stem": "A part of the structure which is in direct contact with the ground to which the loads are transmitted is called",
"opts": [
"Wall",
"Foundation",
"Slab",
"Column"
]
},
{
"n": 4,
"stem": "Following are the theories of proportions followed by architects over ages EXCEPT",
"opts": [
"Romanian Theories",
"Renaissance Theories",
"Golden Section",
"Classical orders"
]
},
{
"n": 5,
"stem": "In the 1907, His Majesty Gongsar Ugyen Wangchuck was crowned as the first Monarch of Bhutan marking the establishment of highly revered Wangchuck dynasty. The first court of Wangchuck dynasty was started in",
"opts": [
"Kuenga Rabten, Trongsa",
"Thruepang Palace, Trongsa",
"Wangduechhoeling Palace, Bumthang",
"Ugyen Pelri Palace, Paro"
]
},
{
"n": 6,
"stem": "As per the Development Control Regulation (DCR) 2016 for Thimphu Thromde, ______________ is the covered area of all floors excluding the area of the walls.",
"opts": [
"Built-up area",
"Carpet area",
"Covered area",
"Plinth area"
]
},
{
"n": 7,
"stem": "In the year 2001, the World Trade Centre in New York was destroyed by a devastating act of terrorism and it has been concluded that collapse of the structure was due to",
"opts": [
"wind load failure.",
"foundation failure.",
"thermal performance failure of reinforcement steel in rcc.",
"thermal performance failure of structural steel."
]
},
{
"n": 8,
"stem": "Which of the following relates to the function of shades over opening or roof over hangs for the building?",
"opts": [
"To block the direct sunlight.",
"To protect the building from rain.",
"To protect building from dust.",
"To allow winter sun and exclude summer sun."
]
},
{
"n": 9,
"stem": "Solar energy is very critical when it comes to sustainable building design and solar energy can be used for lighting a house. Which of the following lamps can be directly connected to solar cell?",
"opts": [
"Incandescent lamp",
"Light Emitting Diode lamp",
"Compact Fluorescent Lamp",
"Metal Halide lamp"
]
},
{
"n": 10,
"stem": "The Neo-classical movement in the 18th century began a reaction against",
"opts": [
"Baroque style",
"Renaissance style",
"Gothic style",
"Romanesque style"
]
},
{
"n": 11,
"stem": "The modular proportion system in design was practiced by which famous architect?",
"opts": [
"Le Corbusier",
"Zaha Hadid",
"Frank O’ Gehry",
"Renzo Piano"
]
},
{
"n": 12,
"stem": "The property of concrete measured by the slump test is",
"opts": [
"Hardness",
"Strength",
"Workability",
"Durability"
]
},
{
"n": 13,
"stem": "To maximize the sun energy to a building, the larger face of the building should be faced to",
"opts": [
"south and east.",
"north and west.",
"north and south.",
"east and west."
]
},
{
"n": 14,
"stem": "Following are the methods for soil testing for the foundation EXCEPT",
"opts": [
"Trail pit",
"Non-destructive test",
"Load test",
"Bore holes"
]
},
{
"n": 15,
"stem": "______________ is the horizontal member of a shutter that subdivides a window.",
"opts": [
"Reveal",
"Purlin",
"Mullion",
"Transom"
]
},
{
"n": 16,
"stem": "Plumbing and sanitary fittings is noted to be an important aspect of building construction. S-trap for WC is designed for outlet through",
"opts": [
"Wall",
"Floor",
"Beam",
"All of the above"
]
},
{
"n": 17,
"stem": "A combination of colours forming an equilateral triangle in colour wheel is called",
"opts": [
"Triad scheme",
"Analogue scheme",
"Split complementary scheme",
"Double complimentary scheme"
]
},
{
"n": 18,
"stem": "Sha-thong and Shari are the Bhutanese architectural terminology used for",
"opts": [
"vertical and horizontal members of the rabsey.",
"components of kachen and zhu.",
"components of roof structure.",
"vertical and horizontal members of door frame."
]
},
{
"n": 19,
"stem": "According to Development Control Regulation 2016 for Thimphu Thromde, the FAR for medium density and mixed use is",
"opts": [
"0.5 - 1.5",
"1.0 - 2.5",
"1.0 - 1.5",
"0.5 - 1.0"
]
},
{
"n": 20,
"stem": "The constructions in rural area in Bhutan has to be carried out as per the Bhutan Building Regulations 2018 and as per this regulation the setback required for 2 floors is",
"opts": [
"3 meters from 3 sides and 5 meters to accommodate septic tank.",
"2 meters from 3 sides and 5 meters to accommodate septic tank.",
"1.5 meters from 3 sides and 4 meters to accommodate septic tank.",
"2 meters from 3 sides and 4 meters to accommodate septic tank."
]
},
{
"n": 21,
"stem": "“Villa Savoye” in Paris is an example of",
"opts": [
"Modernism",
"Post Modernism",
"Deconstructivism",
"Eclecticism"
]
},
{
"n": 22,
"stem": "The Italian Renaissance architects based their theories and practices on",
"opts": [
"Anthropometry",
"Classical Greek",
"Classical Gothic",
"Classical Roman"
]
},
{
"n": 23,
"stem": "What will be the number of lamps, each having 400 lumens, required to obtain an average luminance of 100 lux in a 4m × 3m rectangular room?",
"opts": [
"6",
"3",
"2",
"4"
]
},
{
"n": 24,
"stem": "Which of the following represent the secondary architectural elements by the “Bhutanese Architectural Guidelines”?",
"opts": [
"Chim-thok",
"Rabsey",
"Pem-choetse",
"Cham"
]
},
{
"n": 25,
"stem": "For a two-way RCC slab, the length to width (L/W) ratio should be",
"opts": [
"0.5 ≤ L/W ≤ 2",
"2.0 ≤ L/W ≤ 3",
"2.5 ≤ L/W ≤ 4",
"0.0 ≤ L/W ≤ 0.5"
]
},
{
"n": 26,
"stem": "Match the land use in Column I prime activities in Column II",
"opts": [
"i - Z, ii – X, iii - W, iv – Y",
"i – Y, ii – W, iii – X, iv – Z",
"i – W, ii – Z, iii – Y, iv – X",
"i – Y, ii – W, iii – Z, iv – X"
]
},
{
"n": 27,
"stem": "Which of the following is TRUE?",
"opts": [
"Frank Lloyd – house is machine for living.",
"Meis Van Der Rohe – form follows functions.",
"Le Corbusier – Organic architecture.",
"Robert Venturi – less is bore."
]
},
{
"n": 28,
"stem": "Solar window is an important consideration taken into account while working on sustainable building design and it is framed within certain time during the day from between June 21 st and December 22nd. What is the time frame considered for solar window?",
"opts": [
"10 am to 2 pm",
"9 am to 3 pm",
"10 am to 3 pm",
"11 am to 4 pm"
]
},
{
"n": 29,
"stem": "Simply supported, continuous and cantilevered are method used for structural design of",
"opts": [
"Beam",
"Column",
"Beam and slab",
"Slab"
]
},
{
"n": 30,
"stem": "The structure shown in the below picture is a work of which famous architect?",
"opts": [
"Renzo Paino",
"Zaha Hadid",
"Ricardo Legorretta",
"Santiago Calatrava"
]
}
]"""
FIX = {
    5: {"stem": "In 1907, His Majesty Gongsar Ugyen Wangchuck was crowned as the first Monarch of Bhutan marking the establishment of highly revered Wangchuck dynasty. The first court of Wangchuck dynasty was started in"},
    14: {"opts": ["Trial pit", "Non-destructive test", "Load test", "Bore holes"]},
    17: {"opts": ["Triad scheme", "Analogue scheme", "Split complementary scheme", "Double complementary scheme"]},
    23: {"stem": "What will be the number of lamps, each having 400 lumens, required to obtain an average illuminance of 100 lux in a 4m × 3m rectangular room?"},
    26: {"stem": "Match the land use in Column I with the prime activities in Column II.\n"
                 "Column I: i. Commercial; ii. Public and semi-public; iii. Recreational; iv. Transportation\n"
                 "Column II: W. Crematorium and burial grounds; X. Truck terminals; Y. Hotels; Z. Parks and gardens"},
    27: {"stem": "Which of the following pairs of an architect and a saying or idea is TRUE?", "opts": ["Frank Lloyd Wright – a house is a machine for living.", "Mies van der Rohe – form follows function.", "Le Corbusier – organic architecture.", "Robert Venturi – less is a bore."]},
    30: {"opts": ["Renzo Piano", "Zaha Hadid", "Ricardo Legorreta", "Santiago Calatrava"], "image": "/papers/me/tech3-arch-2020-mcq30.png"},
}
KEY = {
    1: ("c", "Single Flemish bond (Flemish face, English-type backing) needs a wall at least one and a half bricks thick."),
    2: ("d", "The Kailasa Temple at Ellora was carved downwards out of a single rock (8th century)."),
    3: ("b", "The foundation is in direct contact with the ground and transfers the loads to it."),
    4: ("a", "Renaissance theories, the Golden Section and the classical orders are theories of proportion; 'Romanian theories' is not."),
    5: ("c", "Wangduechhoeling Palace in Bumthang was the first palace and seat of the court of the Wangchuck dynasty."),
    7: ("d", "Fire weakened the structural steel of the towers until the floors and columns collapsed."),
    9: ("b", "LEDs run on low-voltage direct current, so they can be powered directly by solar cells/ batteries."),
    10: ("a", "Neoclassicism reacted against the ornate Baroque (and Rococo) styles."),
    12: ("c", "The slump test measures the workability (consistency) of fresh concrete."),
    14: ("b", "Trial pits, bore holes and plate load tests investigate soil; 'non-destructive test' is used on structures, not foundation soil."),
    15: ("d", "A transom is the horizontal bar that divides a window; a mullion is the vertical one."),
    16: ("b", "An S-trap WC discharges vertically through the floor; a P-trap discharges through the wall."),
    17: ("a", "Three hues equally spaced (an equilateral triangle) on the colour wheel form a triad."),
    21: ("a", "Le Corbusier's Villa Savoye (1931) is a landmark of Modernism (his five points of architecture)."),
    22: ("d", "Renaissance architects (Brunelleschi, Alberti, Palladio) studied Roman ruins and Vitruvius."),
    23: ("b", "Lumens needed = 100 lux × 12 m² = 1,200 lm; 1,200 / 400 = 3 lamps (ignoring utilisation and maintenance factors)."),
    25: ("a", "A slab spans two ways when the long/ short span ratio is not more than 2."),
    26: ("d", "Commercial - hotels; public and semi-public - crematorium and burial grounds; recreational - parks and gardens; transportation - truck terminals."),
    27: ("d", "Venturi answered Mies's 'less is more' with 'less is a bore'; the others are mismatched (Le Corbusier, Sullivan, Wright)."),
    28: ("b", "The solar window is the part of the sky between the summer and winter solstice sun paths from 9 am to 3 pm."),
    29: ("c", "Simply supported, continuous and cantilever are support conditions used in designing both beams and slabs."),
    30: ("b", "The photo shows the Messner Mountain Museum Corones (Italy) by Zaha Hadid."),
}
T = TOPIC
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "In building measurement, carpet area means", ["the area of the whole plot", "the usable floor area inside the rooms, excluding the thickness of the walls",
            "the floor area including the thickness of all walls", "the area covered by the roof projection"], "b",
            "Carpet area is the usable (carpetable) floor area; built-up/ plinth area includes the walls."),
    new_mcq(2, T, "In the northern hemisphere, a horizontal overhang (chhajja) is most effective at shading windows that face", ["north", "south", "east", "west"], "b",
            "The sun is high in the south at midday, so a horizontal overhang shades south windows; low east/ west sun needs vertical fins or screens."),
    new_mcq(3, T, "In the northern hemisphere, the sun's altitude at noon is highest on about", ["21 March", "21 June", "23 September", "22 December"], "b",
            "The summer solstice (about 21 June) has the highest noon sun; the winter solstice (about 22 December) the lowest."),
    new_mcq(4, T, "Roofs of traditional Bhutanese houses were commonly covered with", ["wooden shingles held down with stones", "clay tiles fixed with cement mortar", "glass sheets", "reinforced concrete slabs"], "a",
            "Split timber shingles weighted with stones were the traditional roofing before CGI sheets."),
    new_mcq(5, T, "A building on a 500 m² plot has a total floor area of 1,000 m² on all its floors. Its floor area ratio (FAR) is", ["0.5", "1.0", "2.0", "5.0"], "c",
            "FAR = total floor area / plot area = 1,000 / 500 = 2.0."),
    new_mcq(6, T, "In building regulations, a 'setback' is", ["the minimum open distance to be kept between the building and the plot boundary", "the height of the plinth above the road",
            "the depth of the foundation", "the width of the road in front of the plot"], "a",
            "Setbacks keep open space round a building for light, ventilation, access, privacy and fire safety."),
    new_mcq(7, T, "In a traditional Bhutanese farmhouse, the open space between the top floor and the roof is mainly used for", ["drying and storing hay, grain and other produce", "keeping cattle", "the altar room", "the kitchen"], "a",
            "The ventilated attic under the raised roof is used to dry and store fodder, grain, chillies and other produce."),
]
Q += [
    saq(1, T, """Write a short note on the following principles of design.
a) Axis (1 mark)
b) Symmetry (1 mark)
c) Rhythm (1 mark)
d) Hierarchy (1 mark)
e) Harmony (1 mark)""",
        [("a) Axis: an imaginary line through space or a building about which forms and spaces are arranged; organises movement and views (e.g. Mughal gardens, a dzong's central axis)", 1),
         ("b) Symmetry: balanced, mirror-image arrangement of equal forms about an axis or centre (bilateral or radial); gives order and formality (e.g. Taj Mahal)", 1),
         ("c) Rhythm: regular or patterned repetition of elements (columns, windows, bays) that creates movement and continuity", 1),
         ("d) Hierarchy: making an element important by size, shape or position (e.g. the main entrance, the utse/ central tower of a dzong)", 1),
         ("e) Harmony: pleasing agreement of the parts - consistent form, scale, materials and colours - so that the whole looks unified", 1)],
        """a) Axis: a line, usually imaginary, between two points in space about which forms and spaces are arranged regularly or irregularly. It is the most elementary means of organising a design; it guides movement and frames views - for example the main axis of a formal garden or a processional route to a temple.
b) Symmetry: the balanced distribution of equal forms and spaces about a common line (bilateral symmetry) or a centre point (radial symmetry). It creates order, stability and formality - for example the Taj Mahal.
c) Rhythm: the regular or harmonious repetition of lines, shapes, forms or colours - such as columns, windows or bays along a facade - which gives a sense of movement and continuity.
d) Hierarchy: the articulation of the importance of a form or space by its size, unique shape or strategic location, so that it stands out from the rest - for example the main entrance, a dome, or the central tower (utse) of a dzong.
e) Harmony: the pleasing agreement and consistency of all parts - in form, proportion, scale, materials, texture and colour - so that the building reads as a unified whole and fits its setting."""),
    saq(2, T, "List down five climatic elements affecting the built environment. (5 marks)",
        [("Any five, 1 mark each, with effect: solar radiation (sunshine); air temperature; humidity; wind/ air movement; precipitation (rain, snow, hail); also sky condition/ cloud cover", 5)],
        """(1) Solar radiation - heat gain through roofs, walls and windows, daylight; affects orientation and shading. (2) Air temperature (and its daily and seasonal range) - sets heating and cooling needs, insulation and thermal mass. (3) Humidity - affects comfort, condensation, mould and the need for ventilation. (4) Wind (air movement) - natural ventilation and cooling, but also heat loss and wind loads; affects openings and siting. (5) Precipitation - rain, snow and hail affect roof pitch, overhangs, drainage and waterproofing. Sky condition (cloud cover) also affects daylight and radiation."""),
    dict(saq(3, T, """Answer both parts:
a) Write down two salient features of Roman urban planning and describe them briefly. (2.5 marks)
b) Describe how the different floors of a traditional Bhutanese farmhouse are used, from the ground floor to the attic. (2.5 marks)""",
        [("a) Any two, described: grid-iron plan from the military camp (castrum); two main streets - cardo (north-south) and decumanus (east-west) - crossing at the forum; forum and public buildings at the centre (basilica, temples, baths, amphitheatre); city walls and gates; infrastructure (aqueducts, sewers, paved roads)", 2.5),
         ("b) Ground floor: animals (cattle), storage of tools, fodder and firewood; upper (living) floor: kitchen with hearth, sleeping/ sitting rooms and the choesham (altar room) in the best position, rabsel on the front; attic: open, ventilated space under the raised roof for drying and storing hay, grain and produce", 2.5)],
        """a) (1) Grid-iron (orthogonal) plan derived from the Roman military camp (castrum): streets cross at right angles, dividing the town into regular blocks (insulae). (2) Two main streets - the cardo running north-south and the decumanus running east-west - cross at the centre, where the forum (main public square) stands with the basilica, temples and other public buildings. Other features: defensive walls with gates at the ends of the main streets, and public infrastructure such as aqueducts, sewers, paved roads, baths and amphitheatres.
b) Ground floor: traditionally used to keep cattle and other animals and to store tools, fodder and firewood; it has few, small openings. Upper (living) floor or floors: the kitchen with the hearth, family sitting and sleeping rooms, and the choesham (altar room) in the most important position; the rabsel (projecting timber window) is on the front of this floor. Attic: the open, airy space between the top floor and the raised roof, used for drying and storing hay, grain, chillies and other produce; the gap under the roof ventilates it.""", issues=["Part b replaces the paper's matching of Dzongkha floor names (Barthok, Taenthok, Gagona, Yotoka, Wothok), which Claude could not confirm."]),
         real=False, new=True),
    saq(4, T, "A comprehensive Development Control Regulation has been prescribed for Thimphu Thromde and similarly for other Thromdes also. You as an upcoming practitioner in the field of construction, list down two advantages and two disadvantages of the regulation and discuss each of them briefly. (5 marks)",
        [("Advantage 1 discussed, e.g. orderly planned growth: land use zoning, coverage, setbacks, height and FAR control density and keep light, ventilation, access and services adequate", 1.25),
         ("Advantage 2 discussed, e.g. safety and identity: fire access, seismic/ structural safety, parking, protection of traditional architecture and heritage, open spaces; transparent, equal rules for all", 1.25),
         ("Disadvantage 1 discussed, e.g. rigidity: uniform rules limit design creativity and site-specific solutions; may not suit odd or sloping plots", 1.25),
         ("Disadvantage 2 discussed, e.g. cost and delay: more paperwork and approval time, higher construction cost, smaller buildable area for owners; rules can lag behind needs or be enforced unevenly", 1.25)],
        """Advantages: (1) Orderly, planned development - zoning by precinct, maximum plot coverage, setbacks, building height and floor area ratio keep density in line with roads, water, sewerage and other services, and ensure every building gets light, ventilation and access; this prevents congested, unplanned growth. (2) Safety, liveability and identity - rules on fire access, parking, open space, structural/ seismic safety and the use of traditional Bhutanese architectural elements protect residents and keep the character of the town; the same written rules apply to everyone, which makes approvals transparent.
Disadvantages: (1) Rigidity - uniform rules (fixed setbacks, heights, prescribed roof forms and elements) can limit creative and site-specific design, and may not suit small, odd-shaped or steep plots, leading to wasted land or awkward buildings. (2) Cost and delay - meeting the requirements and getting approvals takes time and money; reduced coverage or height lowers the owner's returns; and if the regulation is not updated or is enforced unevenly it can lag behind the needs of a growing town."""),
]
C1 = "CASE I"
C2 = """CASE II
You have been hired as an architect to carry out the design and drawings for a building to be constructed in the Jungzhina LAP under Thimphu Thromde. The plot falls under UV-2 precinct and measures 35m x 25m as shown in the figure (road along the east side; north is up).

Development Control Regulation for Jungzhina LAP:
Table 1 (plot area in sq. m - maximum plot coverage - setbacks - maximum height):
1. UV-1 Urban Village Core: 1,000-2,500 - 50%; 2,501-5,000 - 45%; >5,000 - 40%. Setbacks: 2 m in the front, 3 & 5 m in the side, 3 or 5 m at the rear. Height: 6 floors.
2. UV-2 (MD) Urban Village Periphery: 371.6-1,000 - 40%; 1,001-2,500 - 45%; >2,500 - 50%. Setbacks: 3 m on three sides and 5 m on the side accommodating the septic tank. Height: 5 floors.
3. UV-2 Sub Category I, Urban Village Periphery Sub-I: 371.6-1,000 - 40%; 1,001-2,500 - 45%; >2,500 - 50%. Setbacks: 3 m on three sides and 5 m on the side accommodating the septic tank. Height: 4 floors.
4. UH Urban Hub: >371.6 - 60%. Setbacks: 3 m on three sides and 5 m on the side accommodating the septic tank. Height: 3 + mezzanine or 4 without mezzanine.
5. WS Workshop Precinct: >371.6 - 60%. Setbacks: as for UH. Height: 3 + mezzanine.
6. I Institutional: >1,000 - 30%. Setbacks: as for UH. Height: 6 floors.
7. H Heritage Precincts: as per the guideline of Heritage Precinct.

Table 2 - UV-2 (MD) Urban Village Periphery (also UV-2 Sub-Category I and II):
Uses permissible (Medium Density Mixed Use Precinct): Apartments and group housing are permitted. Residential, local level retail shops and services, household economic activity and cottage industries not involving use of, or installation of, total machinery driven by more than 10 kW power and which do not create noise, vibrations, fumes, dust, etc. only in independent dwelling units (not in tenement dwellings or flats). Commercial uses like local level retail shops with or internet browsing centre, fast food outlets, canteens, snack bars will be permitted only on the ground floor or maximum of two floors interconnected with the ground floor. Educational institutional buildings, daycare centers, dispensaries, clinics, public facilities and utilities, local community halls and service apartments and TCB standard hotels with boarding and lodging are allowed. Bars, discotheque, pool rooms and any other night time recreational centers and activities contradicting with residential uses would not be permitted. 2% extra coverage may be permitted if lift is provided for G+4 building.
Special conditions and restrictions: Resorts in a minimum of 2,500 sqm plot may be permitted. Sports complexes and public utility facilities in a minimum plot area of 4,000 sqm. Cinema halls may be permitted in a minimum plot size of 1,000 sqm. Side and rear setback spaces, below natural ground level or abutting high natural slope, where there is no adjacent neighbors, spaces may be developed for public amenities or storage facilities only; this shall not come into the calculation of coverage. Entry porch may be allowed but it should not compromise the adequacy of parking and it will not be included in the coverage. Basement construction will be permitted subject to the following conditions: (1) parking fulfillment subject to design check and site visit; dead space may be used for low income housing or storage subject to lighting, ventilation and safety fulfillment as per BBR; (2) to bring the habitable space to natural ground or road level, for this case it may be used for low income housing or storage subject to lighting, ventilation and safety fulfillment as per BBR. Parking slab may be allowed subject to site condition and site visit; no structures shall be erected on parking slab; parking slab may extend from the building to the plot boundary to facilitate parking only; spaces beneath the parking slab may be used for storage, commercial and habitable space provided it fulfills the BBR requirements."""
Q += case("arch2020", 1, T, C1, issues=DRAW, items=[
    ("Question 1. Sketch the detail elevation of a Payab Gochu and label all the elements.", 15,
     [("Clear, proportioned front elevation of the traditional timber door assembly, drawn to a stated scale, from threshold to the top of the frame", 4),
      ("Main elements labelled: raised timber threshold/ sill; door posts (jambs) with stepped/ shouldered ends; lintel; layered timber courses above the lintel (projecting blocks/ cornice bands); double-leaf panelled door shutters", 6),
      ("Decorative details shown and labelled: carved and painted bands and motifs, projecting lintel ends, top frieze; traditional colours", 3),
      ("Neatness, proportion and correct traditional terminology", 2)],
     """The answer is a sketch: a neat front elevation, to scale (e.g. 1:20), of a traditional Bhutanese timber door assembly (gochu, the door of a dzong, lhakhang or house) with all its parts labelled. Working upwards it should show: (1) the raised timber threshold (sill) set on the stone or masonry base; (2) the two door posts (jambs) framing the opening, with stepped and shouldered profiles; (3) the double-leaf door shutters, panelled and often studded or carved, hinged on pivots; (4) the lintel spanning the opening, its ends projecting beyond the posts; (5) above the lintel, layered timber courses - a band of small projecting blocks (like dentils) and stepped cornice bands that widen upwards; (6) the carved and painted frieze at the top with traditional motifs and colours. Labels should use the traditional Dzongkha names of the parts with their English equivalents, and the sketch should show the proportions and the stepped outline typical of Bhutanese door and window frames.""",
     ),
    ("Question 2. Compare or contrast different types of vernacular architecture in Bhutan.", 20,
     [("Rammed earth houses (west and central valleys - Paro, Thimphu, Punakha, Wangdue): thick pounded-earth walls, timber upper storey, rabsel, open attic; thermal mass", 5),
      ("Stone masonry houses (central and eastern Bhutan, highlands): random rubble in mud mortar, smaller openings; local stone; seismic weaknesses", 5),
      ("Timber/ bamboo and wattle-and-daub houses (southern and eastern lowlands): light frames, ekra (bamboo woven and plastered), raised floors/ stilts, steep roofs for heavy rain; nomadic yak-hair tents (highlanders)", 4),
      ("Comparison: materials, climate response, form and spatial organisation (animals below, living above, choesham, attic), construction method and skills, durability and seismic behaviour; common features (sloping roof, rabsel, painted timber)", 6)],
     """Bhutan's vernacular houses share a common logic - animals and storage below, living quarters and the choesham above, an open attic under a raised pitched roof, and decorated timber windows - but differ by region, climate and the materials at hand.
Rammed earth houses dominate the western and central valleys (Paro, Thimphu, Punakha, Wangdue, Haa): walls of moist earth pounded in timber formwork, 0.6-0.9 m thick, giving high thermal mass that evens out day-night temperatures; the upper storey often has timber frame walls with rabsel, and the attic is open for drying produce. They are built by village communities with simple tools but are weak at corners and when wet.
Stone masonry houses are common in central and eastern Bhutan and at higher altitudes where stone is plentiful: random rubble walls in mud mortar, smaller openings and compact plans for warmth; they are durable but, without through-stones and bands, vulnerable to earthquakes (as in 2009 and 2011).
In the warm, wet south and parts of the east, houses are lighter: timber or bamboo frames, ekra walls (woven bamboo plastered with mud), raised floors or stilts against damp and pests, and steep roofs (thatch, bamboo, later CGI) with deep eaves for heavy rain. Highland herders use yak-hair tents and simple stone huts.
Comparison: rammed earth and stone houses are heavy, thermally massive, two-to-three storeys and suit cold, dry climates; timber and bamboo houses are light, ventilated and suit hot, humid climates; heavy houses perform worse in earthquakes than light timber ones; all use local, low-energy materials and community labour, and all share the traditional form, roof and decorative language that gives Bhutan its architectural identity."""),
    ("Question 3. Discuss the importance of sustainability in modern Bhutanese architecture.", 15,
     [("Why it matters: GNH and the constitutional commitment to environment, climate change, rapid urbanisation, energy and imported materials, cultural continuity", 4),
      ("Environmental strategies: passive solar design and orientation, insulation, daylight and ventilation, energy efficiency and renewables, rainwater harvesting, waste and water management, protecting slopes and green spaces", 5),
      ("Materials and culture: local, low-carbon materials (rammed earth, stone, timber, bamboo, CSEB), lessons from vernacular houses, adapting traditional architecture to modern needs, seismic safety", 4),
      ("Social/ economic aspects and conclusion: lower running costs, healthy indoor environment, local jobs and crafts; examples", 2)],
     """Sustainability is central to modern Bhutanese architecture because Gross National Happiness and the Constitution give priority to environmental conservation and culture, while rapid urbanisation (Thimphu, Phuentsholing, Gelephu) is increasing energy use, imported materials (cement, steel, glass) and pressure on land and water. Many new concrete buildings are cold in winter and rely on electric heating; poor drainage and slope cutting cause landslides.
Environmental strategies: orient buildings to use the winter sun (south-facing glazing, thermal mass, insulation of roofs and walls, double glazing), use daylight and natural ventilation, efficient lighting and appliances and solar water heating, harvest rainwater and treat wastewater, manage solid waste, and respect slopes, streams and green open spaces.
Materials and culture: use local, low-embodied-energy materials - stone, timber, rammed earth, bamboo, compressed stabilised earth blocks - and learn from vernacular houses that responded to climate and site; adapt traditional forms (pitched roofs, rabsel, attics) to modern needs rather than applying them as decoration, and make buildings earthquake safe.
Benefits: lower running costs and dependence on imports, healthier and more comfortable buildings, local jobs and the survival of traditional crafts, and a built environment that keeps Bhutan's identity while meeting the needs of future generations."""),
])
Q += case("arch2020", 2, T, C2, image="/papers/me/tech3-arch-2020-site.png", issues=DRAW + ["Plot read as UV-2 (MD) (5 floors); an expert should check this reading of the precinct."], items=[
    ("Referring to the tables above (Table 1 and Table 2), design a building which best suits the land use and regulations applied for the particular area. Provide the following details as part of your designing process: (i) a brief write-up on the concept (100-200 words); (ii) sketches to support the concept; (iii) basic drawings - site plan clearly showing the site and building dimensions, floor plans, sections (minimum 2) and elevations (minimum 4); (iv) descriptions of any other features.", 50,
     [("Regulation analysis shown: plot 35 x 25 = 875 m2 -> UV-2 (MD) band 371.6-1,000 m2: coverage 40% = 350 m2 (42% = 367.5 m2 with a lift for G+4), setbacks 3 m on three sides and 5 m on the septic-tank side, maximum 5 floors; permissible use chosen (e.g. apartments with local retail on the ground floor)", 10),
      ("(i) Concept write-up (100-200 words): clear idea, use, response to site (slope, sun, road on the east, views), traditional Bhutanese architecture and sustainability", 8),
      ("(ii) Concept sketches: zoning, massing, sun and wind, circulation", 6),
      ("(iii) Site plan with plot and building dimensions, setbacks, road access, parking, septic tank/ services; floor plans with dimensions, rooms, stairs/ lift, fire escape", 12),
      ("(iii) At least two sections and four elevations, with levels, roof form and traditional elements (rabsel, cornice, painted bands)", 8),
      ("(iv) Other features: parking, landscaping, rainwater harvesting, energy efficiency, accessibility, materials, structure (seismic)", 6)],
     """A full answer is a set of drawings with notes. An example scheme:
Regulations: plot 35 m x 25 m = 875 m2, in the UV-2 (MD) band 371.6-1,000 m2. Maximum coverage 40% = 350 m2 (42% = 367.5 m2 if a lift is provided for a G+4 building). Setbacks: 3 m on three sides and 5 m on the side with the septic tank. Maximum height 5 floors (G+4). With the road along the east side, keep 3 m to the east (road), north and west and 5 m on the south side for the septic tank: the buildable zone is 19 m x 27 m, but the footprint is limited to about 350 m2, e.g. 14 m x 25 m (or an L-shape) placed against the north setback to leave the south open for sun and parking. Maximum total floor area about 5 x 350 = 1,750 m2.
(i) Concept: a medium-density mixed-use apartment block suited to the residential character of Jungzhina - local shops (grocery, pharmacy, cafe) on the ground floor facing the road, and family apartments above (e.g. two 3-bedroom flats per floor on the first to fourth floors). The long facades face south and north to capture winter sun in the living rooms; services, stair and lift sit on the north side as a buffer. The form follows traditional Bhutanese architecture - a white masonry base, timber rabsel on the upper floors, cornice bands and a pitched, ventilated roof - so that it fits the valley and the Dechen Phodrang setting, while using modern construction.
(ii) Sketches: zoning diagram (commercial/ public at ground level near the road, private above), massing with the roof, sun path and wind, access and parking.
(iii) Drawings: site plan showing the 35 x 25 m plot, setbacks, the building footprint with dimensions, the entry from the east road, parking on the south/ east side, septic tank and soak pit in the 5 m setback, drains and landscaping; floor plans of the ground floor (shops, entrance lobby, stair and lift, parking/ porch) and a typical floor (apartments with living, kitchen, bedrooms, toilets, balconies/ rabsel); two sections (through the stair and through the apartments) with floor levels (about 3 m floor to floor) and roof; four elevations showing the traditional elements.
(iv) Other features: required parking spaces; a lift for G+4 and barrier-free access to the ground floor; fire safety (stair, extinguishers); RCC frame designed for seismic zone loads; insulation and double glazing; solar water heaters; rainwater harvesting and storm-water drainage; waste collection point; landscaping with trees and play space in the setbacks."""),
])
PATTERN = STANDARD
