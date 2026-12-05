"""ME Technical Paper III (Subject Specialisation Paper), Architecture, BCSE 2010 - real paper (RCSC PDF with a text layer; exam
held 24 November 2010; the cover states 8 pages and all 8 are present). Questions were taken from the text layer and checked
against the page images (MCQ 6 church plan, MCQ 19 church sketch, MCQ 23 brick-bond sketch, MCQ 26 rabsel photograph).
Standard pattern, same as the 2025 Architecture paper (the latest): 30 MCQs, 4 short answers x 5, two 50-mark cases (answer one).
Layout as printed: 30 MCQ x 1, 4 short answers (questions 31-34) x 5, Section B question 35 or 36 x 50 - already the latest
layout. Re-layout: each short answer is one 5-mark question (no parts printed). Each case was printed as one 50-mark essay
without marks per ask; they are split into their printed asks: Case I (question 35, beliefs expressed in architecture):
1. examples in Bhutanese architecture and settlement patterns (25); 2. how their essential features can be used in modern
buildings and urban settlements (25). Case II (question 36, house with textile showroom in Trashiyangtse): 1. approach and the
processes to take the clients through (15); 2. design concept and why (15); 3. schematic design drawings - site layout, plans,
elevations, sections, north point (20).
Repeats (already live for Architecture; recorded as 2010 appearances, NOT loaded and not padded): MCQ 14 (slump test assesses
workability = live 2020 MCQ 'The property of concrete measured by the slump test is'); MCQ 24 (best orientation for passive solar
energy in Bhutan = live 2012 MCQ 'The best orientation of the main living spaces in a building for passive solar energy gain in
Bhutan is'). Part I therefore has 28 MCQs here.
Kept although similar to a live item: MCQ 7 (U-value) and MCQ 17 (Modulor) - the only similar live items are NEW questions
Claude wrote for 2021 (N4, N3), so the real RCSC items are kept; MCQ 11 (NOT TRUE about seasoning) differs from the live 'NOT an
objective of seasoning'; MCQ 19 (Notre Dame sketch) differs from the live 2013 Westminster Abbey photograph; MCQ 23 (English
bond sketch) differs from the live 2023 Flemish bond image; MCQ 21 (picture plane distance) differs from the live perspective
MCQs; short answer 31 (sustainable concepts found in a traditional Bhutanese house) differs from the live 'three sustainable
concepts ... adopted through your design'; Case II (Trashiyangtse house with showroom) differs from the live Case 2 (Mr Dorji
and Aum Pem's family house in Thimphu) - its asks 2 (design concept) and 3 (schematic drawings) are worded like the live Case 2 asks,
but they belong to a different brief and site. N5 (choesham) was written instead of an attic question because a live item already
asks about the attic space.
Replaced by new MCQs of the same kind (marked new): 9 (strength of brickwork mainly depends on the type of mortar or on the
strength of the brick - both are defensible) -> N1; 13 (M15 for RCC works in buildings: out of date - IS 456:2000 requires at
least M20 for reinforced concrete) -> N2; 16 (unit of the Vitruvian orders: Vitruvius used the lower diameter, later writers
the semi-diameter - more than one defensible answer) -> N3; 26 (name of the rabsel type in the photograph: the type names
could not be confirmed on the web and the photograph is unclear) -> N4; 27 (order of choetsi, dhung, pem and bagam from top to
bottom: could not be confirmed) -> N5; 28 (which of gung-chhung, sha-thung, lhiu-chung, zim-chung is not in the roof: could not
be confirmed) -> N6; 29 (Dzongkha name of a rammed-earth house: could not be confirmed) -> N7; 30 (meaning of 'zowo lopen':
sources give zowo/ zow chen for (master) carpenter but the exact meaning of zowo lopen could not be confirmed) -> N8.
Checked on the web: MCQ 18 - Frank Lloyd Wright saw nature as the body of God and all his architecture as sacred (Geva,
'Nature as the Spiritual Foundation of Frank Lloyd Wright's Sacred Architecture', ACS Forum,
https://acsforum.org/wp-content/uploads/2023/08/geva-Nature-as-the-Spiritual-Foundation-of-Frank-Lloyd-Wrights-Sacred-Architecture-Earth-Sky-Light-and-Water.pdf);
the phrase 'a sermon in stone' itself was not found. MCQ 29/ 30 searches: Bhutanese rammed earth building (Wikipedia,
'Architecture of Bhutan', https://en.wikipedia.org/wiki/Architecture_of_Bhutan); master carpenter terms (Druk Asia, 'Thirteen
Arts', https://www.drukasia.com/bhutan-13-traditional-arts-and-crafts/) - not enough to confirm the keys.
Fixes (typing): MCQ 29 'Bhutansese' -> 'Bhutanese'; MCQ 27 'The correct of order of following' -> 'The correct order of the
following'; MCQ 6/ 19/ 23 stems now say 'shown in the figure'.
Figures (cropped from the paper): MCQ 6 church plan with X in the nave (tech3-architecture-2010-church-plan.png, page 3); MCQ 19
sketch of Notre Dame, Paris (tech3-architecture-2010-church.png, page 5); MCQ 23 isometric sketch of a brick corner in English
bond (tech3-architecture-2010-brick-bond.png, page 5). The MCQ 26 photograph is not used (question replaced).
FLAGGED for an architect: MCQ 2 (peristyle vs peripteral - the key follows the usual definition 'continuous colonnade around a
temple or court = peristyle'); MCQ 18 (key Wright from his nature philosophy; quote not confirmed); MCQ 21 (key 'larger' assumes
the picture plane lies between the observer and the object); MCQ 23 (bond read from the sketch: whole courses of headers and of
stretchers = English bond); Case II model answer (Trashiyangtse development rules given only as printed).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Architecture): BCSE 2010, batch 1"
GROUP_TAG = "arch2010"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "architecture"
ADDS_TO_PAPER = True  # 2025 is the latest Architecture paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2010 Main Examination, Technical Paper III, Architecture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Architecture"

_M = [
    (1, "A public square in a Roman city flanked by the principal religious and official buildings is called", ["Agora", "Adytum", "Forum", "Corona"]),
    (2, "A continuous colonnade around a temple is known as", ["Peristyle", "Prostyle", "Peripteral", "Pulvinus"]),
    (3, "A high wall with a band of narrow windows along the very top which usually rises above adjoining roofs is called", ["Dormer", "Clerestory", "Aisles", "Oculus"]),
    (4, "The sides of doors and windows are known as", ["Sills", "Jambs", "Lintels", "Stiles"]),
    (5, "Rusticated masonry blocks placed to give emphasis to the corner of a building is known as", ["Headers", "Stretchers", "Closers", "Quoins"]),
    (6, "In the sketch of a typical church plan shown in the figure, the area marked by the letter X is referred to as", ["Apse", "Nave", "Aisles", "Transept"]),
    (7, "U-value of a material is a measure of its", ["Thermal resistance", "Thermal conductivity", "Thermal resistivity", "Thermal transmittance"]),
    (8, "All of the following defects in timber are due to seasoning EXCEPT", ["Warp", "Bow", "Burls", "Cup"]),
    (9, "The strength of brickwork mainly depends on", ["Type of mortar used", "Individual strength of the brick", "Quality of water used", "Type of cement used"]),
    (10, "Small pieces of stones, glass, etc (generally of different colours) laid in cement mortar to form artistic patterns for flooring, dados, etc is called", ["Mat-finish", "Mastic", "Mosaic", "Parquet"]),
    (11, "Which of the following is NOT TRUE about seasoning of timber?", ["Removes all the moisture from the timber", "A certain amount of moisture is allowed to remain", "Increases the durability of timber", "Increases the strength of timber"]),
    (12, "In a stone wall, individual stones should be placed with", ["Natural beds horizontal", "Natural beds vertical", "Natural beds radial", "Natural beds always perpendicular to that of the previous course"]),
    (13, "A concrete of M15 grade would generally be recommended for", ["Water retaining structures", "Heavily loaded RCC columns", "RCC works in buildings", "RCC arches of long span"]),
    (14, "In concrete mixes, slump test is used to assess", ["Workability of concrete", "Variations in the uniformity of a mix", "Proportions of a dry mix", "Strength of concrete"]),
    (15, "In masonry walls the terms 'butt', 'rebated' and 'cramped' refers to kinds of", ["Joints", "Dressing", "Courses", "Copings"]),
    (16, "Which of the following did the Vitruvian proportion of classical orders use as a unit of measurement?", ["Height of a column", "Diameter at the top of a column", "Diameter at the base of a column", "Semi-diameter of a column"]),
    (17, "Which famous architect developed the Modulor, a system of measurement based on the Golden Section and Fibonacci numbers, tailored to the average human body?", ["Le Corbusier", "Frank Lloyd Wright", "I M Pei", "Oscar Niemeyer"]),
    (18, "Which famous architect believed that there was a realm of the divine within nature and all architecture was 'a sermon in stone'?", ["Le Corbusier", "Frank Lloyd Wright", "Louis Sullivan", "Alvar Aalto"]),
    (19, "The sketch in the figure shows one of the well-known churches. Name it.", ["Westminster Abbey, London", "St Paul's Cathedral, London", "St. Peter's Basilica, Rome", "Notre Dame Cathedral, Paris"]),
    (20, "The generally accepted sequence in the evolution of the classical orders is", ["Ionic, Doric, Corinthian", "Doric, Corinthian, Ionic", "Doric, Ionic, Corinthian", "Ionic, Corinthian, Doric"]),
    (21, "In perspective drawing, the further the picture plane is from the Observer, the drawing will be", ["Smaller", "Larger", "Same", "All of the above"]),
    (22, "In designing for cross ventilation, for a given elevational area and a given total wind force, the largest air velocity will be obtained", ["Through a large inlet opening with a small outlet", "Through a small inlet opening with a large outlet", "By maintaining same area for both the openings", "By having only one opening"]),
    (23, "Name the type of masonry bond shown in the sketch of brick work in the figure.", ["Header Bond", "Stretcher Bond", "Flemish Bond", "English Bond"]),
    (24, "For the maximum use of passive solar energy, the best orientation for buildings in Bhutan is facing", ["East", "South", "West", "North"]),
    (25, "When designing and planning on slopes, it is best to place building/ street", ["Along the contour", "Across the contour", "Diagonal to the contour", "On a leveled ground"]),
    (26, "Rabsel on the Bhutanese houses are one of the most characteristic features of traditional architecture. Name the rabsel shown below.", ["Boedgo Rabsel", "Gyesargo Rabsel", "Lobur Rabsel", "Gomang Rabsel"]),
    (27, "The correct order of the following elements of Bhutanese architecture from top to bottom is", ["Choetsi - Dhung - Pem - Bagam", "Dhung - Bagam - Pem - Choetsi", "Choetsi - Pem - Bagam - Dhung", "Pem - Choetsi - Bagam - Dhung"]),
    (28, "All of the following are found in the roof structure EXCEPT", ["Gung-chhung", "Sha-thung", "Lhiu-chung", "Zim-chung"]),
    (29, "In Bhutanese architecture, a house constructed with rammed earth is called", ["Shing khim", "Tsig khim", "Jang khim", "Dring khim"]),
    (30, "In traditional Bhutanese architecture, zowo lopen refers to", ["The master carpenter", "The teacher from whom a carpenter learned his trade", "The spiritual master of a carpenter", "An important carpentry tool"]),
]
import json as _json
MCQ = _json.dumps([{"n": n, "stem": s, "opts": o} for n, s, o in _M])
FIX = {6: {"image": "/papers/me/tech3-architecture-2010-church-plan.png"},
       19: {"image": "/papers/me/tech3-architecture-2010-church.png"},
       23: {"image": "/papers/me/tech3-architecture-2010-brick-bond.png"}}
KEY = {
    1: ("c", "The forum was the central public square of a Roman town, lined by temples, the basilica and other official buildings; the agora is its Greek equivalent."),
    2: ("a", "A peristyle is a continuous row of columns surrounding a building or a court; a temple with such a colonnade is described as peripteral."),
    3: ("b", "A clerestory is the upper part of a wall, above the adjoining roofs, pierced by a row of windows to light the interior (e.g. the nave of a church)."),
    4: ("b", "Jambs are the vertical sides of a door or window opening; the sill is at the bottom and the lintel at the top."),
    5: ("d", "Quoins are large, often rusticated, dressed stones laid at the corners of a building to strengthen and emphasise them."),
    6: ("b", "X lies in the long western arm between the two rows of columns: the nave. The cross arms are the transepts and the rounded east end is the apse."),
    7: ("d", "The U-value (W/m2K) is the thermal transmittance - the rate of heat flow through one square metre of an element per degree of temperature difference."),
    8: ("c", "Warp, bow and cup are distortions caused by uneven shrinkage during seasoning; burls are natural growth defects (abnormal swellings) of the tree."),
    10: ("c", "Mosaic is made of small coloured pieces of stone, marble or glass set in cement mortar to form patterns on floors and dados."),
    11: ("a", "Seasoning reduces the moisture content to about the equilibrium value for use (around 10-15%); it does not remove all moisture."),
    12: ("a", "In walls the load is vertical, so stones are laid with their natural beds horizontal (perpendicular to the pressure) for maximum strength and weather resistance."),
    15: ("a", "Butt, rebated, joggled, cramped and dowelled are kinds of joints in stone masonry."),
    17: ("a", "Le Corbusier developed the Modulor (published 1948), a scale of proportions based on the human body and the golden ratio."),
    18: ("b", "Frank Lloyd Wright saw nature as the body of God and believed all his architecture was sacred; his organic architecture follows nature."),
    19: ("d", "The twin western towers, rose window, slender central spire and flying buttresses identify Notre Dame Cathedral, Paris (Gothic)."),
    20: ("c", "The Greek orders developed in the sequence Doric, then Ionic, then Corinthian."),
    21: ("b", "With the picture plane between observer and object, moving it further from the observer (nearer the object) enlarges the projected drawing."),
    22: ("b", "Air speed inside is greatest when the inlet is small and the outlet large: the air accelerates through the small inlet."),
    23: ("d", "Each course is either all headers or all stretchers, with alternate courses of headers and stretchers: English bond. (Flemish bond alternates headers and stretchers within each course.)"),
    25: ("a", "Placing buildings and streets along the contours keeps gradients gentle and reduces cutting, filling, retaining walls and erosion."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX)
Q += [
    new_mcq(1, T, "A brick is usually laid with its frog facing upwards mainly so that the frog", ["fills with mortar and forms a key that bonds the bricks", "reduces the strength of the wall", "drains rainwater out of the wall", "makes the brick lighter to fire"], "a",
            "The frog filled with mortar forms a key with the course above, improving bond and resistance to shear; it also reduces weight and marks the maker."),
    new_mcq(2, T, "Under IS 456:2000, the minimum grade of concrete permitted for reinforced concrete work under 'mild' exposure is", ["M20", "M10", "M15", "M30"], "a",
            "IS 456:2000 Table 5 sets M20 as the minimum grade for reinforced concrete (mild exposure); M15 is allowed only for plain concrete."),
    new_mcq(3, T, "According to Vitruvius, good architecture must have three qualities. They are", ["firmness, commodity and delight", "form, function and cost", "light, space and order", "mass, rhythm and colour"], "a",
            "Vitruvius' 'De Architectura' names firmitas (firmness/ durability), utilitas (commodity/ usefulness) and venustas (delight/ beauty)."),
    new_mcq(4, T, "The broad band of red-ochre paint running below the roof of dzongs, lhakhangs and goendeys in Bhutan, marking them as religious buildings, is called", ["Kemar", "Rabsel", "Bhangkhim", "Jabtho"], "a",
            "The kemar (khemar) is the red-ochre band below the roof that marks religious and important buildings; ordinary houses do not use it."),
    new_mcq(5, T, "In a traditional Bhutanese farmhouse, the family shrine room (choesham) is usually placed", ["on the upper living floor, in the best and cleanest room", "on the ground floor next to the cattle shed", "in a separate hut outside the house", "beside the kitchen hearth"], "a",
            "The choesham, the most sacred room, is placed on the upper living floor in the best room; the ground floor is used for animals and storage, reflecting the hierarchy of purity."),
    new_mcq(6, T, "In a pitched roof, the horizontal members that rest on the principal rafters or trusses and support the common rafters or roof sheeting are called", ["Purlins", "Wall plates", "Struts", "Ties"], "a",
            "Purlins span between trusses (or gable walls) and carry the common rafters or sheeting; the wall plate is the timber on top of the wall."),
    new_mcq(7, T, "Which soil is most suitable for rammed-earth walls?", ["A well-graded sandy-gravelly soil with some clay as binder", "Pure fat clay", "Organic top soil rich in humus", "Clean, single-sized sand"], "a",
            "A well-graded soil with gravel, sand and a moderate clay content compacts densely and shrinks little; pure clay shrinks and cracks, sand has no binder and topsoil rots."),
    new_mcq(8, T, "Traditional Bhutanese timber construction, such as the rabsel and roof frames, is assembled mainly by", ["interlocking joints and wooden pegs, without nails", "steel nails and bolts", "welded steel connectors", "glue and screws"], "a",
            "Bhutanese carpenters use mortise-and-tenon and other interlocking joints held with wooden pegs; no nails or iron are used, so buildings can be dismantled and repaired."),
]
Q += [
    saq(31, T, "List three 'sustainable' concepts found in a traditional Bhutanese house and describe them briefly. You may use illustrations and sketches to aid your description.",
        [("Three concepts named (1 mark for three): e.g. local natural materials; passive climate design (thermal mass, orientation, compact form); multi-use attic and ventilated roof; mixed use with animals below; flexible, repairable, demountable timber construction; siting on slopes without loss of farmland", 2),
         ("Each concept described with how it saves energy/ resources or fits the environment (1 mark each), sketches where useful", 3)],
        """1. Local, natural and low-energy materials: walls of rammed earth or stone with mud mortar, timber frames, bamboo mats and (formerly) wooden shingle roofs are taken from the site or nearby forests. They need little processing energy, are recyclable and return to the earth when the house is abandoned.
2. Passive climate design: thick earth or stone walls give thermal mass that stores the day's heat and releases it at night; houses are compact, face the sun (south or east) with small windows on the cold sides, and the living floor is upstairs above the ground floor used for animals and storage, which rises warm air into the living area.
3. Ventilated attic and roof: the raised roof with an open attic (sketch: roof on short posts above the top floor) protects the walls from rain, lets air flow to dry hay, grain and chillies, and keeps the living rooms dry.
4. Repairable, demountable construction: timber parts are joined with interlocking joints and pegs, without nails, so they can be taken apart, repaired and reused.
5. Siting: houses are built on less fertile slopes near the fields, leaving flat land for crops, and are clustered to share resources.
(Any three, each with a short description and sketch, earn full marks.)"""),
    saq(32, T, "The great French architect Le Corbusier famously stated that 'the building is a machine for living in'. Do you agree with the statement? Give reasons for your views.",
        [("Meaning explained: from 'Vers une architecture' (1923) - a house should be designed rationally and efficiently like a machine (ship, car, aeroplane), function-driven, standardised, using modern technology and mass production", 2),
         ("Clear position with reasons: for - efficiency, function, hygiene, light and air, affordability, industrialised construction; against/ limits - buildings also carry culture, identity, spirituality, emotion, place, climate and context (e.g. Bhutanese architecture, GNH); risk of soulless, uniform buildings", 2),
         ("Example(s) and a balanced conclusion", 1)],
        """Le Corbusier wrote this in 'Towards a New Architecture' (1923). He admired ships, cars and aeroplanes, which are designed rationally for their purpose without decoration, and argued that houses should likewise be designed efficiently around the needs of their users, use standard components and modern technology (reinforced concrete, mass production) and provide light, air and hygiene for everyone. His Villa Savoye and Unite d'Habitation show this approach.
I agree only partly. The statement is right that a building must work well: good planning, efficient circulation, comfort, daylight, ventilation, energy efficiency and economy are essential, and standardisation helps provide affordable housing.
But a building is more than a machine. It expresses culture, beliefs and identity, responds to its place and climate, and affects people's emotions and well-being. In Bhutan, a house includes a choesham (shrine room), traditional proportions, painted motifs and the rabsel, which have meanings beyond function, and the government protects these values through architectural guidelines. Purely 'machine-like' design has also produced monotonous, placeless buildings in many cities.
So I would say a building should work as efficiently as a machine, but it is a home for living people and a part of their culture, and must also give delight and meaning."""),
    saq(33, T, "In Bhutanese architecture there is a term called 'thobthang' that determines the entitlement of various architectural elements. How relevant is such a system to the present context? Use examples to illustrate your answer.",
        [("Meaning: thobthang = entitlement/ privilege - who may use which architectural elements (e.g. kemar red band, golden roof/ serto finial, certain rabsel types, paintings, roof forms) according to the building's status - religious, government, royal or private", 1.5),
         ("Relevance (for): keeps the hierarchy and meaning of religious and state buildings (dzongs, lhakhangs), protects identity and heritage, part of Driglam Namzhag and traditional architecture guidelines", 1.5),
         ("Limits/ against: modern building types (hotels, offices, apartments, schools) and owners do not fit the old categories; elements copied for decoration lose meaning; equality and cost issues; needs clear, updated rules", 1),
         ("Examples and a balanced conclusion", 1)],
        """Thobthang means entitlement: the traditional system that decides which architectural elements a building - and its owner - may use according to its status. For example, the kemar (red-ochre band below the roof) and the golden serto (roof finial) are reserved for religious buildings, dzongs and royal residences; certain painted motifs, roof forms and elaborate rabsel types are reserved for buildings of higher rank, while ordinary houses use simpler forms.
Relevance today:
1. It is still relevant because it keeps the visual hierarchy of Bhutanese settlements: anyone can recognise a lhakhang or dzong from its kemar and roof, and sacred symbols are not trivialised. It supports Bhutanese identity and heritage, which the government protects through its traditional architecture guidelines.
2. However, modern building types (hotels, offices, banks, apartment blocks, schools) did not exist when the system developed, so its rules must be interpreted. Commercial buildings sometimes use elaborate rabsels or religious motifs as decoration, which can confuse meanings. Strict class-based entitlement can also conflict with modern ideas of equality and adds cost to ordinary builders.
Conclusion: the principle remains relevant for religious and national buildings and for the sacred symbols, but it needs to be written into clear, updated guidelines that suit new building types instead of being applied by status alone."""),
    saq(34, T, "In your opinion which design factors should have the most influence on the building form? You may use drawings or sketches to illustrate your answer.",
        [("Factors named and explained (any 4-5): function/ user needs (programme); site and context - topography, slope, views, access; climate - sun, wind, rainfall, snow, orientation, passive design; culture, beliefs and regulations (traditional architecture guidelines, bylaws, setbacks, height); structure, materials and seismic safety; economy/ budget; aesthetics", 3),
         ("Opinion on which should have most influence, with reasons and examples (e.g. pitched roofs and compact forms for Bhutan's climate and earthquakes)", 2)],
        """Several factors shape a building's form; in my opinion the most important are:
1. Function and users: the activities and spaces needed (the programme) and how people move between them set the basic size, layout and relationships of the form.
2. Site and context: slope, soil, views, access and neighbouring buildings. On Bhutan's steep sites, forms that step along the contours reduce cutting and retaining walls.
3. Climate: sun path, wind, rainfall and snow. In Bhutan's cold climate, compact forms facing south or east with heavy walls and pitched, overhanging roofs that shed rain and snow are appropriate; in hot, humid southern towns, open forms with deep verandahs and cross ventilation suit better.
4. Structure, materials and safety: Bhutan lies in a high seismic zone, so simple, symmetrical, regular plans and elevations and suitable materials shape the form.
5. Culture and regulations: traditional architecture guidelines (pitched roof, rabsel, proportions), height limits and setbacks give Bhutanese buildings their identity.
6. Budget and aesthetics complete the decision.
Function, site and climate should have the most influence, because a form that fits its purpose, site and climate is comfortable, safe and economical; culture and regulations then give it identity. (A sketch of a stepped house on a slope with a south-facing front and pitched roof illustrates this.)"""),
]

C1 = """Case I (question 35)
Architecture is often stated to be an outward expression of inwardly held beliefs."""
C2 = """Case II (question 36)
Ms Choki and her husband Mr Penjore are a middle-aged Bhutanese couple with a 23-year-old daughter who still lives with them. They recently moved to Trashiyangtse, their hometown, after Mr Penjore resigned from his job in Thimphu to work on his own as a freelance research consultant. Ms Choki is an expert in traditional textiles and she also weaves as a hobby. In Trashiyangtse the couple owns a plot of land measuring 40 m x 50 m just outside Trashiyangtse town. The plot is on a gentle slope on top of a small hill and has a beautiful view of the town to its east and the famous Chorten Kora (stupa) and the Kholong Chhu (river) to its south. There is already an access road to the plot at its lower end.
The couple wants to build a house with three bedrooms, two toilets, a kitchen, a living room, a dining room and a study which Mr Penjore intends to use as his office as well. They have learnt that Trashiyangtse is being promoted as a tourist town and a large number of tourists are expected to visit the town. Ms Choki sees this as an opportunity to make a business out of her weaving hobby. Therefore, the couple wants to include a textile showroom with a weaving area within the house for tourists. They are flexible about the design but have informed you of the special conditions set for construction of buildings in and around the town: only locally available stone and timber are to be used, at least for the building exterior, and the maximum number of floors permitted is two. They have also asked you to include any other facilities, like parking areas and toilets, that may be necessary to cater to the tourists."""
F2 = ["Design answers vary: any well-reasoned concept that meets the brief, the two-floor limit and the local stone/ timber rule earns marks. Drawings cannot be shown on screen - describe them or upload a photo of the sketch."]
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. Giving specific examples, state how such 'expressions' are observed in Bhutanese architecture and settlement patterns. Use illustrations and sketches as necessary.", 25,
       [("Religious buildings: dzongs (combined religious and civil seat - utse tower at the centre, dual system), lhakhangs, goendeys, chortens, mani walls, prayer flags; siting on ridges/ confluences, sacred geography, geomancy (sa-chog, site rituals)", 7),
        ("Houses: choesham (shrine room) on the top/ best floor, hierarchy of floors (animals below, people and shrine above), protective symbols - phallus paintings, wooden phallus at eaves, auspicious signs (tashi tagye), kemar only for sacred buildings, thobthang; consecration rituals at construction stages", 7),
        ("Settlement patterns: villages around a lhakhang, houses below and not above the temple, clustering on slopes leaving flat land for fields, respect for deities of place (lu, tsen) - streams, trees, rocks left undisturbed; circumambulation paths, prayer wheels at water", 6),
        ("Use of sketches/ examples (named dzongs, villages), organisation and clarity", 5)],
       """Bhutanese architecture expresses Buddhist and older animist beliefs at every scale:
1. Sacred and civil buildings: the dzong combines the monastic body and the civil administration in one fortress, expressing the dual system of governance. The central utse tower holds the main lhakhangs, the highest and most sacred point; courtyards for the monks and for the administration are on either side. Dzongs, lhakhangs and chortens are sited on ridges, spurs and river confluences chosen with astrological and geomantic rituals.
2. Symbols and hierarchy: the kemar band and golden serto mark sacred buildings; thobthang (entitlement) reserves certain elements for religious and high-status buildings. Chortens, mani walls, prayer flags and water-driven prayer wheels mark paths and bridges, so the whole landscape expresses faith.
3. Houses: each farmhouse has a choesham (shrine room), placed on the top floor in the best position; the vertical order - animals on the ground floor, people and grain above, the shrine at the top - reflects the hierarchy of purity. Paintings of the phallus and auspicious symbols (tashi tagye), carved wooden phalluses at the corners of the eaves and prayer flags on the roof protect the household from evil. Every stage of construction is started with rituals on auspicious days.
4. Settlement patterns: villages grow around and below a lhakhang (houses are not built above it), are clustered on slopes leaving flat land for paddy, and respect local deities (lu, tsen, zhidag): springs, large trees, rocks and cliffs are left undisturbed and marked with small shrines (lhabab). Paths circle sacred sites so people can circumambulate them.
(Sketches: a section of a farmhouse showing the floors and shrine; a plan of a dzong with the utse; a village around a lhakhang.)"""),
    it("2. Explain how the essential features of these 'expressions' could be used in the context of modern buildings and urban settlements in Bhutan. Use illustrations and sketches as necessary.", 25,
       [("Principles, not copying: respect for nature and sacred sites, hierarchy, harmony with landscape, community focus, moderation - expressed with modern materials, functions and codes (traditional architecture guidelines)", 7),
        ("Buildings: shrine rooms/ quiet spaces in homes and offices, appropriate use of rabsel, pitched roofs, proportions, colours and motifs according to building type (thobthang respected - kemar only on religious buildings), consecration rituals, human scale and height limits", 7),
        ("Urban settlements: plan towns around religious/ civic centres and open spaces (e.g. Thimphu structure plan, chorten/ lhakhang as focal points), protect sacred sites, rivers, trees as green buffers; follow contours; pedestrian and circumambulation routes; mixed-use clusters; views to dzongs not blocked", 7),
        ("Examples, sketches, critical view (avoid facade-only traditional decoration on concrete boxes), organisation", 4)],
       """The essence of these expressions is respect for the sacred and for nature, harmony with the landscape, a clear hierarchy and community life. These can guide modern design without simply copying old forms:
1. Buildings: design modern houses and apartments with a choesham or a quiet space for prayer; keep human scale, two to five storeys, pitched roofs with an open attic, rabsel and traditional proportions as required by the traditional architecture guidelines; use motifs, colours and the kemar only where entitled, so that religious buildings keep their distinction. Combine this with modern needs: seismic design, insulation, daylight and services. Avoid simply putting traditional decoration on top of concrete boxes; let the principles of proportion, solid and void and roof form shape the design.
2. Rituals and community: continue site rituals and consecration, provide community halls, lhakhangs and spaces for festivals in new neighbourhoods.
3. Urban settlements: make dzongs, lhakhangs and chortens focal points of town plans and keep view corridors to them; protect sacred sites, springs, rivers and old trees as green and blue corridors (e.g. river buffers in Thimphu); plan streets and buildings along contours; create clustered, walkable neighbourhoods around a centre, with circumambulation paths and open spaces; limit building heights so towns stay below the ridges and in harmony with the landscape.
4. Sustainability: the traditional respect for nature translates into green buildings - local materials, passive solar design, rainwater harvesting and waste management - in line with GNH.
(Sketches: a modern apartment block with traditional proportions and roof; a neighbourhood plan around a lhakhang and open space with protected stream.)"""),
], issues=["Answers vary: credit well-explained examples and sensible applications; sketches cannot be shown on screen."])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. Describe how you as an architect would approach the project and the different processes you would have to take your clients through to ensure that the project meets both the clients' objectives and the overall development policies set for Trashiyangtse town.", 15,
       [("Brief and programme: meetings with the clients - needs of family, office, weaving showroom, tourists, budget, time; space programme with areas and relationships; future needs", 3),
        ("Site analysis: survey (contours, boundaries), access road at the lower end, views east (town) and south (Chorten Kora, river), sun, wind, soil, drainage, services (water, power, sewer/ septic), trees; neighbours", 3),
        ("Regulations and approvals: Trashiyangtse development plan/ local area rules - two floors, local stone and timber exterior, traditional architecture guidelines, setbacks, coverage, parking; land documents; Dzongkhag/ municipal approval; environmental clearance if needed; commercial (trade) licence for showroom", 4),
        ("Design stages with client approvals: concept, schematic design, design development, working drawings, estimates and BOQ, tender/ contractor selection, construction supervision, completion and occupancy certificate", 5)],
       """1. Client brief: meet the couple to understand the family's needs (three bedrooms, two toilets, kitchen, living, dining, study/ office), the showroom and weaving business (expected visitors, display, storage, sales counter), budget, time frame and preferences; prepare a written programme with areas and relationships, and get it agreed.
2. Site study: get a survey of the plot (40 m x 50 m) with contours and boundaries; study access (road at the lower end), views (town to the east, Chorten Kora and the Kholong Chhu to the south), sun path, prevailing wind, soil and drainage, existing trees, and services (water, electricity, sewerage or septic tank).
3. Regulations: study the Trashiyangtse town plan and building rules - maximum two floors, local stone and timber for the exterior, the traditional architecture guidelines, setbacks, plot coverage and parking norms - and the rules for a commercial use (showroom) in a residential plot; check the land title and plot use.
4. Design process with the clients: concept options -> agreed concept -> schematic design -> design development (structure, services, seismic safety, materials) -> cost estimate; each stage explained with sketches/ models and approved by the clients.
5. Approvals and construction: submit drawings to the Dzongkhag/ municipal authority for building permit; prepare working drawings, specifications and BOQ; help select a contractor; supervise construction for quality, cost and time; obtain the occupancy certificate and the trade licence for the showroom."""),
    it("2. Propose a design concept and describe why you have arrived at it.", 15,
       [("Zoning concept: public (showroom, weaving area, visitor toilets, parking) near the access road at the lower end; private (family) uphill/ upstairs with separate entrance; office with own access for clients", 5),
        ("Response to site: building along the contours on the gentle slope, main rooms and verandah/ rabsel facing south and east to views of Chorten Kora and town and to the sun; landscaped courtyard/ garden for display and outdoor weaving", 5),
        ("Response to rules and identity: two floors, local stone walls and timber rabsel/ windows, pitched roof, traditional proportions; textile theme; sustainability (passive solar, rainwater, local materials); reasons stated", 5)],
       """Concept: 'a weaver's house on the hill' - a traditional two-storey Bhutanese house laid along the contours, with a public lower zone for visitors and a private upper zone for the family, both oriented to the views of Chorten Kora and the town.
1. Zoning: the textile showroom and weaving area are on the lower (ground) floor near the access road, with a separate visitor entrance, visitor toilets (male/ female, one accessible) and a parking area for cars and a small bus at the lower end of the plot. The weaving area opens onto a paved courtyard so tourists can watch Ms Choki weave and textiles can be displayed outdoors. Mr Penjore's study/ office is also near the entrance so clients do not pass through the house.
2. The family's living, dining and kitchen are on the ground floor at the upper (back) part of the plot or on the first floor, and the three bedrooms on the first floor, reached by a private entrance and stair from the uphill side, so family life is separated from the business.
3. Site response: the long side of the building follows the contours to reduce cutting; the living room, the main bedroom and a large rabsel face south towards Chorten Kora and the river and east to the town, which also gives morning and winter sun (passive solar gain). Garden terraces step down the slope.
4. Rules and identity: two floors only; stone masonry ground floor and timber-framed upper floor with rabsel and traditional windows; pitched roof with an open attic; colours and motifs inspired by textiles.
Why: this concept meets the clients' needs (home, office and business without conflict), uses the views as an attraction for tourists, respects the town's rules and character and is climatically sound."""),
    it("3. Provide basic schematic design drawings (site layout, plans, elevations and sections). Do not forget to indicate the north direction. (Describe or upload your sketches.)", 20,
       [("Site layout: plot 40 m x 50 m, contours, access road at lower end, parking, visitor path and entrance, private entrance, building footprint along contours, courtyard, garden terraces, septic tank/ soak pit, views to east and south, north point, scale", 6),
        ("Floor plans: ground - showroom, weaving area, visitor toilets, office, (kitchen/ dining/ living); first - bedrooms, toilets, family areas; stair, circulation, dimensions/ areas reasonable", 6),
        ("Elevations: traditional two-storey form, stone ground floor, timber upper floor with rabsel, pitched roof with attic, proportions", 4),
        ("Section through the slope showing floor levels, stepping/ retaining, roof and attic; clarity, labels, north arrow", 4)],
       """Expected drawings (schematic, to scale, e.g. 1:200 site and 1:100 plans):
1. Site layout: the 40 m x 50 m plot with contours falling towards the access road at the lower end; parking for about 4-6 cars and a small bus near the road; a paved visitor path to the showroom entrance and courtyard; the building placed along the contours in the middle of the plot with garden terraces in front (south) and the private entrance on the uphill side; septic tank and soak pit downhill away from the house; arrows marking views to Chorten Kora and the Kholong Chhu (south) and the town (east); north point and scale.
2. Ground floor plan: showroom (about 40-50 m2) with display walls, sales counter and storage; weaving area opening onto the courtyard; visitor toilets; office/ study with its own door; family kitchen, dining and living at the back or upper level; stair to the first floor.
3. First floor plan: three bedrooms (one with attached toilet), a second toilet, family sitting area with the rabsel facing south; altar room if desired.
4. Elevations (south and east): stone masonry ground floor with small timber windows, timber upper floor with a large rabsel, traditional cornice and pitched roof with an open attic; overall two floors.
5. Section through the slope: stepped floor levels following the ground, retaining walls where cut, ceiling heights, roof structure and attic.
Marks go to clear, labelled drawings that match the concept, meet the brief and the town rules, and show the north direction."""),
], issues=F2)
PATTERN = STANDARD
