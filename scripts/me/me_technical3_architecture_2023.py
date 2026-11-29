"""ME Technical Paper III (Subject Specialisation Paper), Architecture, BCSE 2023 - real paper (PDF sent by the founder, 29 Nov 2026).
Standard pattern, same as the 2025 Architecture paper (the latest), so it is ADDED to the pattern.
Figures cropped from the paper: MCQ 10 (joint), MCQ 27 (brick bond), MCQ 29 (building), Case II site plan.
Fixed: MCQ 25 listed 'Frank Lloyd Wright' twice (option d is now Louis Kahn).
Replaced by new MCQs (marked new): 2 (meaning of a Zhu carving element), 9 (colour psychology: more than one option is
defensible), 11 (current rebar grade rule could not be confirmed), 12 (daylight factor: unclear wording), 21 (order of
kachen parts), 22 (heritage site categories) and 23 (rabsel typology) - keys could not be confirmed.
Repeats (already in the bank; recorded as 2023 appearances): MCQ 15 (feet to cm), MCQ 30 (first coat of paint).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Architecture): BCSE 2023, batch 1"
GROUP_TAG = "arch2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "architecture"
ADDS_TO_PAPER = True  # 2025 is the latest Architecture paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, Architecture", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Architecture"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]

MCQ = r"""[
{
"n": 1,
"stem": "Which building material have high Seismic resistance and flexibility of nailed joints?",
"opts": [
"Bamboo",
"Timber",
"Ply",
"Husk"
]
},
{
"n": 2,
"stem": "In the following sketch (carving of the Zhu), what is the meaning of the element marked in the sketch?",
"opts": [
"King sitting on the throne",
"Queen in prostration",
"Water running from mountain",
"Snake entering the hole"
]
},
{
"n": 3,
"stem": "The very ornate architectural style developed in the later renaissance period:",
"opts": [
"Baroque",
"Neoclassicism",
"Flamboyant",
"Rayonnant"
]
},
{
"n": 4,
"stem": "Sabine equation is related to which of the following?",
"opts": [
"Thermal conductivity",
"Ventilation",
"Illumination",
"Acoustics"
]
},
{
"n": 5,
"stem": "In which of the following, the strength of stone is maximum?",
"opts": [
"Parallel to the nature to bed.",
"45° to the nature of bed.",
"Perpendicular to the nature of bed.",
"Same in all the direction."
]
},
{
"n": 6,
"stem": "The vertical member which is fixed between string and handrail to give support to the handrail is:",
"opts": [
"Flight",
"Newel Post",
"Scotia",
"Baluster"
]
},
{
"n": 7,
"stem": "Ancient Egyptian architecture is characterized by",
"opts": [
"Massiveness and ornamentation",
"Human-centric & trabeated",
"Highly decorative",
"Very ornate"
]
},
{
"n": 8,
"stem": "In architecture and decoration, what is a swag?",
"opts": [
"A support",
"A metalworking tool",
"A carved decoration",
"A type of bridge"
]
},
{
"n": 9,
"stem": "What is the psychological effect of the colour Yellow?",
"opts": [
"Helps alleviate anxiety",
"Aids intuition",
"Increases enthusiasm",
"Activates memory"
]
},
{
"n": 10,
"stem": "The name of the joinery detail shown in the figure is",
"opts": [
"Mortise and Tenon joint",
"Mitered Butt joint",
"Half lap joint",
"None of the above"
]
},
{
"n": 11,
"stem": "The yield strength of steel rebars used for building construction or renovation in Bhutan is:",
"opts": [
"250 MPa or higher (HYSD)",
"415 MPa or higher (HYSD)",
"500 MPa or higher (HYSD)",
"550 MPa or higher (HYSD)"
]
},
{
"n": 12,
"stem": "The daylight factor is maximum for",
"opts": [
"dome-structure building",
"a vertical window",
"an inclined window",
"none of these"
]
},
{
"n": 13,
"stem": "Stages of project formulation includes all of the following EXCEPT",
"opts": [
"Financial Analysis",
"Cost-Benefit Analysis",
"Design analysis",
"Pre-Investment Analysis"
]
},
{
"n": 14,
"stem": "The continuous beam is;",
"opts": [
"fixed at both ends",
"fixed at one end and free at the other end",
"supported on more than two supports",
"extending beyond the supports"
]
},
{
"n": 15,
"stem": "1 feet = _____________",
"opts": [
"30.48 cm",
"30.84 cm",
"31.48 cm",
"31.84 cm"
]
},
{
"n": 16,
"stem": "“Moderately compact internal planning of houses will be of benefit for most of the year. Courtyard type buildings are very suitable”. Which climatic conditions support this design recommendation for shelters?",
"opts": [
"Hot-dry climate",
"Warm-humid climate",
"Composite climate",
"Tropical upland climate"
]
},
{
"n": 17,
"stem": "In Bhutan, mason is traditionally referred to as _____________.",
"opts": [
"Zow",
"Lha-rib",
"Paap",
"Dozow"
]
},
{
"n": 18,
"stem": "The theory which deals with finding stresses at a section due to pure moment is called",
"opts": [
"Bending stress theory",
"Shearing stress theory",
"Simple bending theory",
"Simple shearing theory"
]
},
{
"n": 19,
"stem": "Cement concrete is a mixture of",
"opts": [
"water, cement, sand and aggregate.",
"water, cement and sand.",
"water, cement and aggregate.",
"cement, sand and aggregate."
]
},
{
"n": 20,
"stem": "The main structural function of Zhu in traditional Bhutanese architecture is",
"opts": [
"to increase the thickness of the timber flooring.",
"to decrease the thickness of the timber flooring.",
"to decrease the length and increase the load bearing capacity of dung.",
"to increase the length and decrease the load bearing capacity of dung."
]
},
{
"n": 21,
"stem": "The architectural order from the base to top of kachen is:",
"opts": [
"Phue-Raep-Chem-Drey-Zhu-Kaden",
"Kadhen-Raep-Chem-Drey-Phue-Zhu",
"Kadhen-Chem-Raep-Drey-Zhu-Phue",
"Kadhen-Chem-Drey-Zhu-Phue-Raep"
]
},
{
"n": 22,
"stem": "Which of the following is not the category of heritage sites?",
"opts": [
"Cultural heritage sites",
"Heritage building",
"Cultural site",
"Archaeological sites"
]
},
{
"n": 23,
"stem": "Which of the following is not the typology of rabsey in traditional Bhutanese architecture?",
"opts": [
"Gomang Gocham",
"Parop Rabsey",
"Gyesargo Rabsey",
"Zhubor rabsel"
]
},
{
"n": 24,
"stem": "Which of these architectural styles began in the United States?",
"opts": [
"Regency",
"Tudor",
"Prairie",
"Stuart"
]
},
{
"n": 25,
"stem": "Who designed the city of Chandigarh in India?",
"opts": [
"Ludwig Mies van der Rohe",
"Frank Lloyd Wright",
"Le Corbusier",
"Frank Lloyd Wright"
]
},
{
"n": 26,
"stem": "In perspective drawing, what is the purpose of using vanishing points?",
"opts": [
"To create realistic colors and shading in the drawing.",
"To accurately measure the dimensions of the objects.",
"To create the illusion of depth and three-dimensionality.",
"To add decorative elements and patterns to the artwork."
]
},
{
"n": 27,
"stem": "The type of brick bond shown in the image is _________",
"opts": [
"English bond",
"Flemish bond",
"Common bond",
"Running bond"
]
},
{
"n": 28,
"stem": "In topographic surveying, which instrument is commonly used to measure horizontal angles between two points?",
"opts": [
"Measuring tape",
"Theodolite",
"Clinometer",
"Plumb bob"
]
},
{
"n": 29,
"stem": "Who designed the building shown in the picture?",
"opts": [
"Jørn Utzon",
"Fariborz Sahba",
"Gunnar Asplund",
"Christopher Benninger"
]
},
{
"n": 30,
"stem": "In painting a surface, the first coat applied is:",
"opts": [
"Primer",
"Undercoat",
"Topcoat",
"Base"
]
}
]"""
FIX = {
    1: {"stem": "Which building material has high seismic resistance and flexibility of nailed joints?"},
    10: {"image": "/papers/me/tech3-arch-2023-joint.png"},
    25: {"opts": ["Ludwig Mies van der Rohe", "Frank Lloyd Wright", "Le Corbusier", "Louis Kahn"]},
    27: {"image": "/papers/me/tech3-arch-2023-bond.png"},
    29: {"image": "/papers/me/tech3-arch-2023-building.jpg"},
}
KEY = {
    1: ("b", "Timber is light and its nailed joints are flexible, giving good earthquake resistance."), 3: ("a", "Baroque: the highly ornate style of the late Renaissance."),
    4: ("d", "Sabine's formula gives reverberation time (acoustics)."), 5: ("c", "Stone is strongest when loaded perpendicular to its natural bed."),
    6: ("d", "Balusters support the handrail between string and handrail."), 7: ("a", "Egyptian architecture: massive, monumental and richly carved/ painted."),
    8: ("c", "A swag is a carved (or painted) festoon of drapery, flowers or fruit."),
    10: ("d", "The figure shows a dovetail joint, which is not among the options."), 13: ("c", "Design analysis is not a stage of project formulation."),
    14: ("c", "A continuous beam rests on more than two supports."),
    16: ("c", "Koenigsberger's recommendation for the composite climate."), 17: ("d", "Dozow (do = stone): the traditional mason."),
    18: ("c", "Simple bending theory (pure moment)."), 19: ("a", "Concrete = cement, sand, coarse aggregate and water."),
    20: ("c", "Zhu (brackets) shorten the clear span of the dung (beam), raising its load capacity."), 24: ("c", "The Prairie style began in the USA (Frank Lloyd Wright)."),
    25: ("c", "Le Corbusier planned Chandigarh."), 26: ("c", "Vanishing points create depth."),
    27: ("b", "Every course alternates headers and stretchers: Flemish bond."), 28: ("b", "A theodolite measures horizontal and vertical angles."),
    29: ("a", "The Sydney Opera House was designed by Jørn Utzon."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "In traditional Bhutanese architecture, the 'zhu' is a", ["roof shingle", "carved timber bracket (capital) above a column", "rammed earth wall", "window shutter"], "b",
            "Zhu are the carved bracket capitals between the kachen (column) and the dung (beam)."),
    new_mcq(2, T, "Colours such as blue and green are generally described in colour psychology as", ["warm and stimulating", "cool and calming", "aggressive", "neutral and dull"], "b",
            "Cool colours (blue, green) are perceived as calming and make spaces feel larger."),
    new_mcq(3, T, "HYSD bars marked 'Fe 500' have a characteristic yield strength of", ["250 MPa", "415 MPa", "500 MPa", "550 MPa"], "c",
            "The number in the grade is the characteristic yield strength in N/mm² (MPa)."),
    new_mcq(4, T, "The daylight factor is the ratio of", ["indoor illuminance to the simultaneous outdoor illuminance under an overcast sky, as a percentage", "window area to floor area", "artificial light to daylight indoors", "sunlight hours to daylight hours"], "a",
            "DF = (indoor illuminance / outdoor illuminance under an unobstructed overcast sky) × 100%."),
    new_mcq(5, T, "In traditional Bhutanese architecture, the vertical timber column is called", ["dung", "kachen", "rabsel", "jamthog"], "b",
            "The kachen is the column; the dung is the beam it supports."),
    new_mcq(6, T, "The UNESCO World Heritage Convention (1972) protects heritage that is", ["only cultural", "only natural", "cultural and natural", "only intangible"], "c",
            "The 1972 Convention covers cultural and natural heritage; intangible heritage has a separate 2003 convention."),
    new_mcq(7, T, "The projecting timber window bay on the upper storey of a Bhutanese house is called", ["rabsel", "chhoesham", "gochhen", "kachen"], "a",
            "The rabsel is the projecting window bay that lights the main upper-floor rooms."),
    new_mcq(8, T, "A building plot measures 30 m × 20 m. Its area in square feet is about", ["2 000 sq ft", "6 458 sq ft", "19 680 sq ft", "64 580 sq ft"], "b",
            "600 m² × 10.764 sq ft/m² ≈ 6 458 sq ft."),
    new_mcq(9, T, "The thin first coat of plaster or render applied to a masonry wall to give a key for later coats is the", ["finishing coat", "scratch (base) coat", "skim coat", "seal coat"], "b",
            "The scratch coat is scored so the next coat bonds to it."),
    saq(1, T, """a) What is biophilic design? (2 marks)
b) Provide a description of three features commonly found in biophilic design and provide illustrations where necessary. (3 marks)""",
        [("a) Design that connects people with nature in buildings, improving health, well-being and productivity", 2),
         ("b) Any three: daylight and views; indoor plants/ green walls; natural materials, textures and colours; water features; natural ventilation; organic forms/ patterns; prospect and refuge; with sketches", 3)],
        """a) Biophilic design is an approach that brings nature and natural patterns into buildings and cities, because contact with nature lowers stress and improves health, well-being and productivity.
b) (1) Direct nature - daylight, views of greenery, indoor plants, green walls and roofs, water features. (2) Natural materials and analogues - timber, stone, earth, natural colours and textures, organic shapes and fractal patterns. (3) Space and place - courtyards, prospect (open views) and refuge (sheltered corners), natural ventilation and changing light. Sketches may show a courtyard with planting or a green wall.""", issues=DRAW),
    saq(2, T, "\"In Bhutan, architectural creativity is limited by regulation that mandates the integration of traditional architectural elements into modern designs.\" Present your argument supporting either the statement \"For\" or \"Against,\" and provide relevant examples to substantiate your stance. (5 marks)",
        [("Clear stance with reasoned argument (rules such as traditional architecture guidelines; identity vs innovation; contemporary interpretation)", 3.5),
         ("Relevant Bhutanese examples (e.g. buildings in Thimphu, Gelephu Mindfulness City, hotels/ airports, cosmetic 'pasted-on' elements)", 1.5)],
        """Either side earns marks if well argued. 'For': rules requiring traditional elements (rabsel, cornices, roof form, colours) lead to repetitive buildings in which elements are added as decoration on concrete frames, so architects focus on compliance rather than new solutions; examples are look-alike apartment blocks in Thimphu. 'Against': the guidelines protect national identity and townscape while leaving freedom in planning, materials, structure and sustainability; good architects reinterpret tradition creatively - e.g. Paro airport terminal, some hotels and the designs for Gelephu Mindfulness City - showing that creativity is about interpretation, not lack of rules."""),
    saq(3, T, "Dzongs in Bhutan have historically played a crucial role in unifying the country, and they continue to serve their purpose in the present. Explore some typical design characteristics found in dzongs, and bolster your explanation with relevant illustrations. (5 marks)",
        [("Characteristics: strategic site (ridge/ confluence), massive battered walls, few windows below and rabsel above, dochey courtyards, utse central tower, separate monastic and administrative wings, kemar red band, roofs", 3),
         ("Labelled sketches (plan/ elevation)", 2)],
        """Dzongs are built on strategic ridges or river confluences (e.g. Punakha Dzong). They have massive tapering (battered) walls of stone or rammed earth, whitewashed, with a red kemar band on sacred parts; small openings low down and timber rabsel windows above; inward-facing courtyards (dochey) - one for the monastic body and one for administration - separated by the tall central tower (utse) housing the main temple; galleries, carved kachen and zhu; and wide-eaved roofs with a golden jamthog on the utse. Sketches: a plan showing the courtyards and utse, and an elevation showing the battered walls and rabsel.""", issues=DRAW),
    saq(4, T, "Design/sketch (only plan) a modular kitchen cum dining room in a duplex with a maximum area of 18 square meters. Clearly label all fixtures and furniture, and provide accurate dimensions, including wall-to-wall measurements and relative dimensions of the fixtures and furniture from the internal wall. (5 marks)",
        [("Area within 18 m² (e.g. 4.5 m × 4.0 m) with wall-to-wall dimensions", 1.5), ("Kitchen: L- or U-shaped counter 600 mm deep, sink, hob, fridge, work triangle; dining table for 4-6 with chairs", 1.5),
         ("Clearances: 1.0-1.2 m between counters, 0.9 m behind chairs, door/ window positions; dimensions from internal walls", 1.5), ("Labels, scale, north/ ventilation (chimney/ exhaust)", 0.5)],
        """Example: a 4.5 m × 4.0 m room (18 m²). Kitchen on one end as an L-shaped counter 600 mm deep along two walls: fridge at the end, sink under the window, hob with exhaust hood on the other leg, keeping the sink-hob-fridge work triangle within about 4-6 m; tall unit for storage. Dining area at the other end with a 1.2 m × 0.8 m table and four chairs, at least 0.9 m clear behind chairs and 1.0-1.2 m clear in front of counters. Show door positions, window, all dimensions from internal walls, labels and scale.""", issues=DRAW),
]
C1 = """CASE I"""
C1Q1 = """Vernacular houses are scattered across the picturesque landscape of Bhutan, creating a shared cultural panorama with their natural surroundings. Research has revealed that there are two broad categories of vernacular houses in Bhutan: rammed earth houses are prevalent in the western and central parts of Bhutan, while stone masonry houses dominate the central and eastern regions. Beyond their cultural significance, these vernacular houses are revered for their sustainable characteristics, attributed to their harmonious integration with the environment and the utilization of locally sourced materials. Unfortunately, the escalating pace of urbanization, rural-to-urban migration, and recent calamities have placed these traditional houses in jeopardy."""
C2 = """CASE II
You have been commissioned to design a cultural centre within the premises of the Royal Bhutanese Consulate Office in Perth, Australia. The primary aim of this cultural centre is to serve as a hub for the Bhutanese community in Perth and throughout Australia, fostering a connection to Bhutan through national festivities and cultural engagements. The designated site for the cultural centre is within the adjacent open park, as illustrated in the provided site plan. The interior of the centre will encompass essential spaces such as a reception area, display room, auditorium, worship facility, libraries, and a café. Furthermore, you have the creative liberty to suggest additional functions that complement the purpose of the centre.
The structure's height must not exceed three stories, and it should seamlessly integrate with the surrounding open park. Although there are no constraints on design form or facade aesthetics, the cultural centre is required to encapsulate the essence of the Bhutanese culture and resonate with the identity of its people.
Referring to the site plan (plot 170 m × 108 m; existing open park about 79 m wide, east of the consulate office) and the design brief, your task involves designing a cultural centre that aligns with the client's vision and integrates your design ingenuity."""
Q += case("arch2023", 1, T, C1, issues=DRAW, items=[
    (f"Question 1\n{C1Q1}\na) Describe a standard vernacular house in Bhutan and emphasize its spatial utilization and incorporation of sustainable design principles.", 10,
     [("Description: 2-3 storeys; ground floor for animals/ storage, first floor living, kitchen, choesham (altar room), open attic for drying/ storage; rammed earth or stone walls, timber upper floors, rabsel, shingle roof", 5),
      ("Sustainable principles: local materials, thick walls (thermal mass), orientation to sun, attic ventilation, recyclable materials, community labour, low embodied energy", 5)],
     "A typical rural house is two or three storeys. The ground floor (rammed earth or stone) houses cattle and stores; the first floor holds the living room, kitchen and bedrooms; the best room is the choesham (altar room); an open attic under a raised roof dries hay, chillies and grain and ventilates the house. Thick rammed-earth or stone walls on the lower floors, timber frame and rabsel windows above, and a pitched shingle (now often CGI) roof on trusses. Sustainable features: local earth, stone and timber with very low embodied energy; thick walls store heat (thermal mass); south-facing living spaces and small openings below; heat from animals and the kitchen hearth; ventilated attic; materials reusable or returned to the earth; built by community labour."),
    ("Question 1\nb) Illustrate a comprehensive visual representation (including plan, section, and elevation) of a familiar vernacular house, accompanied by annotations delineating the interior components. Emphasize the evolution of spatial utilization within the vernacular house over time, elucidating the resultant modifications made to the structure.", 15,
     [("Plan, section and elevation drawn and labelled (ground floor animals/ store, living, kitchen, choesham, attic, rabsel, roof)", 9),
      ("Evolution: animals moved out of ground floor, toilets/ bathrooms added, ground floor converted to rooms/ shops, CGI roofs replacing shingles, concrete additions, homestays", 6)],
     "Drawings: plan of the ground and first floors showing the store, animal area, staircase, living room, kitchen with hearth, choesham and bedrooms; a section showing thick lower walls, timber floors, the open attic and roof; an elevation showing battered walls, rabsel, cornice and roof, all annotated. Evolution: animals have moved to separate sheds and the ground floor is now living rooms, stores or shops; attached toilets and bathrooms, piped water and electricity have been added; shingle roofs have been replaced by CGI sheets; smoke kitchens by gas or electric stoves and chimneys; concrete extensions and larger glazed windows appear; some houses have become homestays - altering structure, light and the house's thermal behaviour."),
    ("Question 2\nProvide a concise description of your thesis, outlining your design concept and the novel elements you introduced. Accompany your narrative with relevant illustrations to enhance clarity and comprehension. In the subsequent part, allocate equal consideration to appraising your thesis's potential areas of improvement. Delve into a critical examination of the strengths and weaknesses of your work. (5+5)", 10,
     [("Concise description: topic, site, problem, concept and novel elements with illustrations", 5), ("Critical appraisal: honest strengths and weaknesses, specific improvements", 5)],
     "A personal answer. A good answer states the thesis title, site and problem, explains the concept clearly (e.g. a community centre using rammed earth in a modern way) and its novel elements with sketches, then critically appraises it: strengths (research, response to context, sustainability) and weaknesses (e.g. structure not fully resolved, cost, user consultation), with specific improvements."),
    ("Question 3\nYou have been appointed as a conservation architect entrusted with formulating the conservation plan for Changangkha Lhakhang in Thimphu. Expound upon the key responsibilities that you will assume and outline the step-by-step process you will execute to develop the comprehensive conservation plan.", 15,
     [("Responsibilities: protect significance/ authenticity, coordinate with DoCH (heritage authority), dratshang, community; documentation; guide craftsmen; follow charters (Venice, Burra) and Bhutan heritage law", 5),
      ("Process: research history, documentation and measured drawings, assessment of significance, condition survey, risk (fire, earthquake), conservation policies, action plan/ phasing/ cost, consultation, implementation, maintenance and monitoring", 10)],
     "Responsibilities: protect the historic, religious and architectural significance and authenticity of the 12th-century lhakhang; work with the heritage authority (Department of Culture and Dzongkha Development), the monastic body and the community; follow Bhutan's heritage laws and international charters (Venice, Burra); lead documentation; guide traditional craftsmen; ensure safety. Process: (1) research history, rituals and earlier repairs; (2) measured drawings, photographs and 3-D scans; (3) assess significance; (4) condition survey of walls, timber, roof, murals and settlement; (5) assess risks - fire, earthquake, water, visitors; (6) set policies - minimal intervention, traditional materials, reversibility; (7) action plan with priorities, phasing and costs; (8) consult stakeholders; (9) implement with supervision and records; (10) maintenance plan and monitoring."),
])
Q += case("arch2023", 2, T, C2, image="/papers/me/tech3-arch-2023-site-plan.png", issues=DRAW, items=[
    ("Provide a brief description on the concept (100-200 words) and sketches to support the concept.", 15,
     [("Clear concept expressing Bhutanese culture and community (e.g. dzong-like courtyard, mandala, journey), integration with the park", 8), ("Supporting concept sketches and zoning", 4), ("Within word limit, clear writing", 3)],
     "A strong answer gives one clear idea - for example a modern 'dzong in the park': a courtyard building around a central festival courtyard used for tshechu and national day events, with the worship hall as a tower-like focus (like an utse), stepped down to two-three storeys to blend with the park's trees. Sketches show zoning (public reception, café and display at the entrance from the consulate road; auditorium and courtyard at the centre; library and worship facility in quieter parts) and movement from the park."),
    ("Provide basic drawings: site plan clearly showing the site and building dimensions, and floor plans.", 20,
     [("Site plan: building within the open park, dimensions, access from consulate road/ parking, setbacks, landscape, north, wind", 8), ("Floor plans with all spaces (reception, display, auditorium, worship, library, café, toilets, stores, offices), sizes, circulation, accessibility", 12)],
     "Site plan: the centre placed in the open park (about 79 m wide), linked to the consulate and parking, with dimensions, entrances, courtyard, landscaping keeping the park character, north point and prevailing wind noted. Floor plans: reception and display near the entrance; auditorium of suitable size with stage and green rooms; worship hall in a quiet area; library and reading rooms; café opening to the park; offices, toilets (accessible), stores; lifts and stairs; furniture and dimensions."),
    ("Provide sections (min. 2), elevations (min. 4), and descriptions of any other features.", 15,
     [("Two sections: levels (max 3 storeys), structure, roof, double-height auditorium/ worship hall", 6), ("Four elevations expressing Bhutanese identity in a contemporary way (proportions, rabsel, cornice, roof, colours)", 6), ("Other features: sustainability (solar, water, ventilation for Perth climate), additional functions (Dzongkha classes, archery range, craft workshop)", 3)],
     "Sections through the auditorium and the worship hall showing levels within three storeys, structure, roof and lighting. Four elevations with a modern interpretation of Bhutanese elements - battered base, timber rabsel-like windows, layered cornice, traditional roof form and colours. Other features: passive design for Perth's hot dry summers (shading, cross-ventilation), solar panels, rainwater use; extra functions such as Dzongkha classes, an archery range, a handicraft shop or workshop, and a children's play area."),
])
PATTERN = STANDARD
