"""ME Technical Paper III (Subject Specialisation Paper), Architecture, BCSE 2019 - real paper (PDF sent by the founder; exam held 13 Oct 2019).
Standard pattern, same as the 2025 Architecture paper (the latest), so it is ADDED to the pattern. The 2019 paper already has the
latest layout (30 MCQ x 1, 4 short answers x 5 (marks printed 2+3, 1+4, 5, 2+3), Section B Case I or Case II x 50): no re-layout of
the Part II marks was needed.
Repeats (same question already live for Architecture; recorded as 2019 appearances, NOT loaded and not padded): MCQ 12 (mason in
Bhutan = dozop), MCQ 15 (factor of safety), Case I Q1 (describe your thesis project = 2021/2022 Case II 'brief description of
your thesis'), Case I Q2 (architect who influenced you = 2021/2022 Case II Q1). Part I therefore has 28 MCQs here.
Re-marked to keep Case I at 50 marks without the two repeats: Case I Q3 (earthquake and traditional buildings) 20 -> 50 marks,
shown as parts (i)-(v). Case II is one 50-mark design question, as printed.
Replaced by new MCQs of the same kind (marked new): 4 (Ma-go in the Bhutanese Architecture Guidelines 2014), 5 (where Langa
Dre-zhu is found), 17 (elements of the Rab category of rabsey), 18 (Shab-khor/ Wok-thok/ Gey-gona: Dzongkha term for the
structures round the utse and dochey), 26 (order of Bhutanese architectural elements) - Bhutanese terms Claude cannot confirm;
22 (covered area), 23 (which statement is NOT true), 29 (parking for restaurants, DCR 2016) - Bhutan Building Rules/ DCR figures
cannot be confirmed; 7 (types of contract EXCEPT 'time bound' - not a standard classification), 13 (purpose of a lamp - 'all of
the above' with three overlapping options), 16 (Florence Cathedral: the dome is Brunelleschi's, the cathedral is Arnolfo di
Cambio's), 19 (purpose of the Mohenjo-Daro platform - not settled), 24 (timber unit - 'all of the above' with unit options).
Fixes: MCQ 10 'Voilet' -> 'Violet'. MCQs 6, 8 and 28 kept (High Renaissance began with Bramante; limit state design is the
standard method; the definition of plinth height is general).
Figure: Case II plot sketch (public/papers/me/tech3-arch-2019-site.png). In the paper the plot label is cut off ('40mx2');
the text gives 40 m x 25 m, so the case text says so. The access road arrow is drawn below the plot (south side); the text says
the slope faces the river to the south - an architect should confirm.
Drawing answers are sketched on paper and uploaded as photos.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Architecture): BCSE 2019, batch 1"
GROUP_TAG = "arch2019"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "architecture"
ADDS_TO_PAPER = True  # 2025 is the latest Architecture paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Technical Paper III, Architecture", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Architecture"

MCQ = r"""[
{
"n": 1,
"stem": "The proportion of base to height for column as 1:6 is followed in",
"opts": [
"Ionic order",
"Corinthian order",
"Doric order",
"Renaissance"
]
},
{
"n": 2,
"stem": "………………… is defined as the ability of a structure member to sustain loads when in service.",
"opts": [
"Stress",
"Strength",
"Strain",
"load"
]
},
{
"n": 3,
"stem": "A building of 3 floors with an area of 160sqm. per floor is to be constructed in a plot of an area of 400sqm. What will be the FAR of the building?",
"opts": [
"1.8",
"0.2",
"1.5",
"1.2"
]
},
{
"n": 4,
"stem": "According to the “Bhutanese Architecture Guidelines 2014”, Ma-go is understood as the",
"opts": [
"main door.",
"opening of the window.",
"component of roof.",
"type of rabsey."
]
},
{
"n": 5,
"stem": "Langa Dre-zhu is one of an elaborated Bhutanese traditional architectural element and it is usually found in",
"opts": [
"kachen.",
"payab window.",
"rabsey.",
"chim-thok."
]
},
{
"n": 6,
"stem": "Work of which of the following Italian architect is noted to be the beginning of “High Renaissance”?",
"opts": [
"Brunelleschi",
"Bramante",
"Alberti",
"Michelangelo"
]
},
{
"n": 7,
"stem": "All of the following are the types of contract, EXCEPT",
"opts": [
"Time bound",
"Lump sum",
"Item rate",
"Labour contract"
]
},
{
"n": 8,
"stem": "Structure and structural elements shall normally be designed using which one of the following methods?",
"opts": [
"Ultimate load method",
"Working load method",
"Factor safety method",
"Limit state method"
]
},
{
"n": 9,
"stem": "Lighting is an important component of architectural design and there are 3 important aspects of lighting to be considered while designing lighting for a space. Which of the following is NOT an aspect of lighting?",
"opts": [
"Accent Lighting",
"Fluorescent Lighting",
"Ambient Lighting",
"Task Lighting"
]
},
{
"n": 10,
"stem": "According to Goethe’s natural colour circle, which of the following represent basic colours?",
"opts": [
"Green – Orange – Voilet",
"Red – Green – Orange",
"Red – Blue – Green",
"Red – Blue – Yellow"
]
},
{
"n": 11,
"stem": "“Dormer window” are located on …………………",
"opts": [
"rear side of the building.",
"porch.",
"roof.",
"walls in the corridor."
]
},
{
"n": 12,
"stem": "Mason is traditionally referred as ………………. in Bhutan.",
"opts": [
"zow",
"lha-rib",
"paap",
"dozop"
]
},
{
"n": 13,
"stem": "The purpose of lamp is to",
"opts": [
"convert electrical power (watt) into luminous power (lumen).",
"increase lighting of a space or area.",
"give light to a space.",
"All of the above."
]
},
{
"n": 14,
"stem": "Rotunda and Portico represent space layout of an important historical building. Which of following have the said spatial layout?",
"opts": [
"Parthenon",
"Pantheon",
"Colosseum",
"Citadel"
]
},
{
"n": 15,
"stem": "Factor of safety is defined as",
"opts": [
"factor which gives safety.",
"ratio of working stress and ultimate stress.",
"ratio of ultimate stress and working stress.",
"factor which determines the rigidity of structure."
]
},
{
"n": 16,
"stem": "Florence Cathedral is work of",
"opts": [
"Leonardo Da Vinci",
"Brunelleschi",
"Bramante",
"Michelangelo"
]
},
{
"n": 17,
"stem": "Traditionally, Rabsey of a building have four categories as Rab, Ding, Tha and Thali-tha depending on number of elements incorporated and accordingly, Rab category is identified with which of the following:",
"opts": [
"Sadung – Pem – Choetse",
"Jangu – Budhen",
"Sadung – Pem",
"Langa – Drezhu – Gyetsa"
]
},
{
"n": 18,
"stem": "Dzongs are the most important historical buildings in Bhutan and generally Dzongs have typical layout with Utse- the central tower, Dochey- the courtyard and structures surrounding Utse and Dochey known as ……………. .",
"opts": [
"Shamar",
"Shab-khor",
"Wok-thok",
"Gey-gona"
]
},
{
"n": 19,
"stem": "Mohenjo-Daro is one of the earliest civilization and known for its fortified citadel and the public bath. What is the purpose of 13m high brick platform in the citadel of Mohenjo-Daro city?",
"opts": [
"Large gathering in the city.",
"Public bath during occasions.",
"Performances during celebrations and events.",
"Refuge in times of flood."
]
},
{
"n": 20,
"stem": "Building services is one of the integral component of building design and MEP is a frequently used abbreviation in building services. What does MEP stands for?",
"opts": [
"Machineries, Electrical and Piping.",
"Machines, Electricity and Plumbing.",
"Mechanical, Electrical and Plumbing.",
"Mechanical, Electronics and Plumbing."
]
},
{
"n": 21,
"stem": "One decimal of land is equal to",
"opts": [
"430.5 sq. ft.",
"435.5 sq. ft.",
"436 sq. ft.",
"435.6 sq. ft."
]
},
{
"n": 22,
"stem": "As per Bhutan Building Rules 2002, “covered area” shall mean",
"opts": [
"the area covered by a building on the ground floor excluding the entry porch.",
"the total area of all the floors.",
"the area covered by building on the ground floor including the entry porch and balcony.",
"None of the above."
]
},
{
"n": 23,
"stem": "Which of the following is NOT TRUE as per the Bhutan Building Rules 2002 and 2018?",
"opts": [
"The roof slope should be maintained 12-15 degree.",
"The cantilever should not exceed 2.5m.",
"For building of 2 floors, the set back on 3 sides should be 2m.",
"The plot coverage should not exceed 45%."
]
},
{
"n": 24,
"stem": "Timber is normally measured using …………(unit).",
"opts": [
"cubic meter",
"cubic centimeter",
"cubic feet",
"All of the above."
]
},
{
"n": 25,
"stem": "Guggenheim Museum in Bilbao is designed by",
"opts": [
"Le Corbusier",
"Frank ‘O’ Gehry",
"F L Wright",
"Ludwig Mies van der Rohe"
]
},
{
"n": 26,
"stem": "Bhutanese architectural elements are always identified in a particular order. Identify the correct order from the following:",
"opts": [
"Kachen – Kadhen – Dhung – Zhu",
"Bho – Cham – Pemchoetse – Dhung",
"Pemchoetse – Bho – Cham – Phana",
"Langa – Drezhu – Norbu bagam – Norbu Horzhu"
]
},
{
"n": 27,
"stem": "Concrete is reinforced to improve",
"opts": [
"compressive strength.",
"tensile strength.",
"ductile strength.",
"compressive and tensile strength."
]
},
{
"n": 28,
"stem": "As per the Bhutan Building Regulation 2002, “The height of the finished floor of the lowest floor level above the ground level” is referred to ……………...",
"opts": [
"Plinth height",
"Floor height",
"Room height",
"Ceiling height"
]
},
{
"n": 29,
"stem": "Thimphu city is developed over the period of time based on different Local Area Plans abbreviated as LAP and it is guided by Development Control Regulation (DCR). According to DCR 2016, parking requirement for restaurant, bars and cafes is",
"opts": [
"1 car per every 10 square meters.",
"1 car per every 20 square meters.",
"1 car per every 12 square meters.",
"1 car per every 15 square meters."
]
},
{
"n": 30,
"stem": "Parthenon has rectangular plan and its construction followed Doric order, classical Greek architecture order and when it comes to number of columns on each side (longer and shorter side), there is specific thumb rule followed mainly based on the shorter side. If the number of columns on shorter side is “x”, what is the number of columns on longer side particularly in the case of Parthenon?",
"opts": [
"x+1",
"3x+1",
"2x+1",
"3x-1"
]
}
]"""

FIX = {
    10: {"opts": ["Green – Orange – Violet", "Red – Green – Orange", "Red – Blue – Green", "Red – Blue – Yellow"]},
}
KEY = {
    1: ("c", "Doric columns are the sturdiest: height about 6 times the base diameter (1:6); Ionic is about 1:9, Corinthian about 1:10."),
    2: ("b", "Strength is the ability of a member to carry load in service; stress and strain are its internal effects."),
    3: ("d", "FAR = total floor area / plot area = (3 × 160) / 400 = 480 / 400 = 1.2."),
    6: ("b", "Bramante's Tempietto (1502) and his plan for St Peter's mark the start of the High Renaissance."),
    8: ("d", "Limit state design is the standard method for structures (IS 456 and modern codes)."),
    9: ("b", "Accent, ambient and task lighting are the aspects of lighting design; fluorescent is a lamp type."),
    10: ("d", "Goethe's colour circle has red, blue and yellow as the basic (primary) colours."),
    11: ("c", "A dormer window projects from a sloping roof."),
    14: ("b", "The Pantheon in Rome has a circular rotunda with a columned portico in front."),
    20: ("c", "MEP = Mechanical, Electrical and Plumbing."),
    21: ("d", "One decimal = 1/100 acre = 435.6 sq ft."),
    25: ("b", "The Guggenheim Museum Bilbao (1997) is by Frank O. Gehry."),
    27: ("b", "Concrete is strong in compression but weak in tension; steel bars supply tensile strength."),
    28: ("a", "The height of the finished floor of the lowest storey above ground level is the plinth height."),
    30: ("c", "The Parthenon has 8 columns on the short side and 17 on the long side: 2x + 1."),
}
T = TOPIC
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "In English bond brickwork, the courses are laid as", ["alternate courses of stretchers and headers", "stretchers only", "headers only", "a header and a stretcher alternately in every course"], "a",
            "English bond alternates whole courses of stretchers and headers; Flemish bond alternates them within each course."),
    new_mcq(2, T, "Which classical Greek order has volutes (scrolls) on its capital?", ["Doric", "Ionic", "Tuscan", "Plain"], "b",
            "The Ionic capital has two spiral scrolls (volutes); the Doric capital is plain."),
    new_mcq(3, T, "In Bhutan, a chorten is a", ["Buddhist stupa (a religious monument)", "type of timber window", "farm storage building", "fortress courtyard"], "a",
            "A chorten is the Bhutanese form of the Buddhist stupa."),
    new_mcq(4, T, "One square metre is approximately equal to", ["10.76 square feet", "3.28 square feet", "9.29 square feet", "1.20 square feet"], "a",
            "1 m = 3.281 ft, so 1 m² = 3.281² = 10.76 sq ft."),
    new_mcq(5, T, "The unit of illuminance is the", ["lumen", "lux", "candela", "watt"], "b",
            "Illuminance (light falling on a surface) is measured in lux = lumen per square metre."),
    new_mcq(6, T, "For a simply supported beam carrying a uniformly distributed load, the shear force is zero at", ["the supports", "the quarter span", "midspan", "nowhere along the beam"], "c",
            "By symmetry the shear force changes sign at midspan, where the bending moment is maximum."),
    new_mcq(7, T, "The stack effect ventilates a building because", ["warm air rises and leaves through high openings, drawing cooler air in through low openings", "cold air rises and leaves through low openings",
            "wind pressure is always highest at the roof", "air is pumped by the foundation"], "a",
            "Buoyancy of warm air drives air out at the top and draws replacement air in at the bottom."),
    new_mcq(8, T, "When quicklime is mixed with water to form slaked lime, the process is called", ["slaking", "seasoning", "curing", "hydration of gypsum"], "a",
            "Slaking is the reaction of quicklime (CaO) with water to form calcium hydroxide, giving off heat."),
    new_mcq(9, T, "The main purpose of a trap (water seal) in a drainage fitting is to", ["prevent foul gases from the drain entering the building", "increase the flow rate", "filter solid waste",
            "reduce water pressure"], "a",
            "The water in the trap forms a seal that blocks sewer gas."),
    new_mcq(10, T, "A fire involving burning wood, paper and cloth is classified as", ["Class A", "Class B", "Class C", "Class D"], "a",
            "Class A fires are ordinary solid combustibles; Class B are flammable liquids."),
    new_mcq(11, T, "The Great Stupa at Sanchi in India is associated with", ["Buddhism", "Jainism", "Islam", "Christianity"], "a",
            "The Great Stupa at Sanchi is a Buddhist monument, built under Emperor Ashoka in the 3rd century BC."),
    new_mcq(12, T, "The Bauhaus school of design and architecture was founded in 1919 by", ["Walter Gropius", "Le Corbusier", "Frank Lloyd Wright", "Antoni Gaudi"], "a",
            "Walter Gropius founded the Bauhaus in Weimar, Germany, in 1919."),
    new_mcq(13, T, "A drawing that shows the building as if cut by a vertical plane is called a", ["section", "plan", "site plan", "perspective"], "a",
            "A section shows the interior as if the building were cut through by a vertical plane; a plan is a horizontal cut."),
]
Q += [
    saq(1, T, "As an emerging technical professional working towards the built environment, what do you think are the three sustainable concepts which can be easily adopted and propagated through your design without having to compromise on the essence of Bhutanese traditional architecture? Support your answer with reasons. (2+3 marks)",
        [("Three sustainable concepts named, e.g. passive solar orientation and shading; local, low-carbon materials (rammed earth, stone, timber); natural ventilation and daylight; rainwater harvesting; energy efficiency/ solar (about 0.67 mark each)", 2),
         ("Reasons for each, showing they fit Bhutanese tradition (traditional houses already use thick walls, south-facing rabsel, local materials, attic ventilation) and do not change its character (1 mark each)", 3)],
        """Three concepts that suit Bhutanese traditional architecture:
1. Passive solar design and natural ventilation - orient the main rooms and the rabsel towards the sun, use thick walls (rammed earth/ stone) for thermal mass, deep eaves for shade and a ventilated attic. Reason: traditional houses already follow this, so it saves heating energy without changing the look.
2. Local, low-carbon and renewable materials - stone, rammed earth, timber from managed sources, bamboo. Reason: lower embodied energy and transport, supports local craftsmen, and these materials are the traditional language of the architecture.
3. Water and energy saving services - rainwater harvesting, solar water heaters, efficient lighting hidden within traditional forms (solar panels on the rear roof slope). Reason: reduces running costs and pressure on water and electricity while the traditional facade, roof form and decoration stay intact."""),
    saq(2, T, "Sketch the foundation details of a load bearing 230 mm thick brick wall with proper labelling. The details should also include dimensions. (1+4 marks)",
        [("Correct arrangement: excavated trench, base concrete bed, stepped brick footings (offsets), wall above ground with plinth", 1),
         ("Dimensions and labels: concrete bed e.g. 600-750 mm wide x 150-300 mm thick; footing steps (offsets 50-75 mm each side per course, width 230 mm + offsets) down to 230 mm wall; depth of foundation (e.g. 900 mm); DPC 20-25 mm at plinth level; plinth height; filling and ground level", 4)],
        """Sketch (section through the wall and foundation, e.g. scale 1:10 or 1:20):
- Excavate a trench to the foundation depth (about 900 mm below ground level in good soil).
- At the bottom a bed of plain cement concrete (e.g. 1:3:6 or 1:4:8) about 750 mm wide and 200 mm thick, projecting about 260 mm on each side of the 230 mm wall.
- Above the concrete, stepped brick footings: the first footing course about 460 mm wide (2 bricks), the next course reduced by 50-60 mm on each side (an offset not more than a quarter-brick per course), so that the steps narrow to the 230 mm wall.
- The wall continues up to ground level and above it to the plinth; a damp-proof course (DPC, about 20-25 mm cement mortar/ concrete with waterproofing) at plinth level, with the plinth about 450 mm above ground.
- Backfill and compact the soil on both sides; floor filling inside.
Label: ground level, trench, concrete bed, footings, offsets, 230 mm wall, DPC, plinth level; give all dimensions.""", issues=DRAW),
    saq(3, T, "Bhutan is known to be one of the fastest developing countries in South Asia. The urban sprawling due to rapid urbanization is one of the developmental challenges faced by Bhutan. As an upcoming architect venturing into professional practice, what are your thoughts on the situation? (5 marks)",
        [("Understanding the problem: rural-urban migration, sprawl onto farmland and steep slopes, pressure on roads, water, sewerage, loss of agricultural land and traditional character, landslide risk", 2),
         ("Architect's response: compact, higher-density and mixed-use design, vertical growth within height limits, planned satellite towns and rural development, public transport/ walkable design, green space, working with Thromde plans and regulations", 2),
         ("Professional role and conclusion: advise clients, use sustainable and traditional design, community participation", 1)],
        """Urban sprawl in Bhutan is mainly driven by migration from villages to towns such as Thimphu and Phuentsholing for jobs, education and services. Towns spread over farmland and steep slopes, which increases pressure on roads, water supply, sewerage and electricity, raises the risk of landslides and erosion, loses fertile land and weakens the traditional character of the landscape.
As an architect I would respond by (1) designing compact, mixed-use buildings and neighbourhoods so that more people can live close to work and services within the allowed height and density; (2) supporting the Thromde's local area plans and zoning, and using infill and redevelopment rather than expanding onto new land; (3) designing walkable streets, public spaces and green areas and promoting public transport; (4) avoiding unstable and steep land and using sustainable, local materials; (5) supporting rural development and well-planned satellite towns so that fewer people need to migrate; and (6) advising clients and communities about the long-term costs of sprawl. In this way growth can be accommodated without losing the environment and culture of Bhutan."""),
    saq(4, T, "Bhutanese architecture is characterized by few important features. List three features and explain how each characterizes a building to stand out as a traditional Bhutanese building. Explain your answer with sketches and reasons. (2+3 marks)",
        [("Three features listed, e.g. rabsel (decorated timber windows), sloping roof with wide eaves, battered/ whitewashed rammed-earth or stone walls, painted woodwork and cornice bands (about 0.67 mark each)", 2),
         ("Explanation of how each makes the building identifiably Bhutanese, with reasons (climate, materials, culture) (about 1 mark each, sketch included)", 3)],
        """Three features:
1. Rabsel (decorated timber windows) - the projecting or flush timber windows with several layers of carved and painted cornices and brackets, usually on the upper floors. They give the facade its rhythm and are the first thing that identifies a Bhutanese house; they also provide light and ventilation.
2. Sloping roof with wide eaves - traditionally of shingles held down by stones (now often CGI sheets), with deep overhangs that shed rain and snow and shade the walls; the roof form is a clear identity of Bhutanese buildings.
3. Thick whitewashed walls of rammed earth or stone, often slightly battered, with painted timber bands (kemar red band for sacred buildings) and a base of stone. They give thermal mass for the cold climate and the characteristic solid look.
Sketch: a three-storey elevation showing the thick wall, the rabsel windows with layered cornice, and the pitched roof with wide eaves, each feature labelled.""", issues=DRAW),
]
C1 = "CASE I"
C2 = """CASE II
Mr. Sonam and his wife Tshering are from Mongar and have been living in Thimphu over 25 years. They have two children, a 16 years old daughter and a 12 years old son. The family has been living in the core urban area of Thimphu in a rented apartment. Now they have managed to buy a plot of land measuring 40 m x 25 m in the outskirts of Thimphu. The family wanted to build a house in the plot to move away from the chaotic urban environment. The plot is located on a gentle slope facing the river down in the valley (towards south) as indicated in the figure (access road shown below the plot; north is up). The area is regulated with the following regulation:
i. Ground coverage - 40%
ii. Set back - 3 m on three sides and 5 m on the side for septic tank
iii. No. of floors - 3 floors.

Mr. Sonam and his wife have hired you as the consultant to prepare the design and drawings for construction of the house and you have been provided with the following basic requirement for the family:
a) Bed rooms with attached toilet and bathroom (one for each family member)
b) Kitchen
c) Dining
d) Living room
e) Family room
f) Choeshom
The family has relatives from their village visiting them regularly and needs to accommodate them. Further, Ms. Tshering prefers open spaces in the house and she loves to do gardening whenever she gets time. The family likes to spend time sitting and eating out together during holidays. Mr. Sonam has not been able to visit his village on regular basis due to his work commitment and thus, admires traditional vernacular houses as this makes him feel closer to his village. On the contrary, his children have very modern thought and preferences whereby they like to live in a modern house."""
Q += case("arch2019", 1, T, C1, issues=["Q1 and Q2 of the paper (thesis description; architect who influenced you) repeat live questions and are not loaded; Q3 re-marked 20 -> 50."] + DRAW, items=[
    ("Question 3. Bhutan is stated to be vulnerable to earthquakes and, with three consecutive episodes of earthquakes in 2009, 2011 and 2015, buildings have suffered damage. Statistics show that damaged traditional buildings have outnumbered the modern reinforced concrete buildings. Subsequently, there is a growing scepticism among the general public, including the decision makers, that traditional buildings are structurally not strong enough to resist the damage caused by earthquakes. Therefore, reinforced concrete buildings have become the most preferred option. However, there are concerns that this kind of trend would result in reducing the stock of traditional buildings, eventually changing the architectural landscape of the country. What are your views and recommendations on the above? Support your views with proper reasons and justifications. Answer in the following parts: (i) your views on why traditional buildings were damaged and whether they are really weak; (ii) the strengths and weaknesses of traditional and of RCC buildings in earthquakes; (iii) recommendations to improve the earthquake performance of traditional buildings; (iv) policy and regulatory measures to keep traditional architecture alive; (v) a labelled sketch of one strengthening detail.", 50,
     [("(i) Views: damage was mostly to old, poorly maintained and non-engineered stone/ rammed-earth houses (heavy mud-roof and floors, loose stone, no bands, openings near corners, decay of timber, unplanned alterations); the number of old buildings is far greater, so a count of damaged buildings does not prove the system is weak; well-built timber-laced buildings and dzongs have survived centuries of earthquakes", 12),
      ("(ii) Strengths/ weaknesses: traditional - light timber floors and roof, flexible timber frames and joints, thick walls with thermal mass, local material, repairable; weak in tension, corner/ wall junctions, out-of-plane failure, deterioration. RCC - ductility only if designed and detailed properly; non-engineered RCC frames with poor concrete, weak columns/ soft storeys also fail; heavy, costly, high embodied energy", 10),
      ("(iii) Recommendations: retrofitting with timber or steel bands at sill, lintel and eaves levels, corner stitching, through-stones, wire mesh/ ferrocement jackets, roof ties and anchorage, lighter roofs, repair of decay and proper drainage, small openings away from corners, damp-proofing; training masons and carpenters; guidelines and technical manuals", 12),
      ("(iv) Policy: building code/ guidelines for traditional and hybrid construction, inspection, incentives/ subsidies for repair, heritage listing, awareness and education to change public perception, hybrid design (RCC frame with traditional finish) and traditional architectural guidelines", 10),
      ("(v) Labelled sketch of a strengthening detail (e.g. timber band and corner tie in a stone wall, or RCC band with traditional facade)", 6)],
     """(i) My view: the damage in 2009, 2011 and 2015 shows that many traditional buildings were vulnerable, but it does not prove that the traditional system is weak. Most damaged houses were old, non-engineered stone or rammed-earth houses that had lost their original strength: decayed timber, leaking roofs wetting the walls, heavy mud on floors and roofs, loose stone without proper bonding, large openings close to corners and unplanned additions. They also form the bulk of the building stock, so the count of damaged traditional buildings will be larger than that of RCC buildings that are fewer and newer. The original system - timber-laced walls, light timber floors and roofs and flexible joints - has allowed dzongs and lhakhangs to survive many earthquakes.
(ii) Traditional buildings: strengths - light roof and floors, flexibility of timber frames and joints, good thermal performance, local and renewable materials, easy to repair by local craftsmen. Weaknesses - low tensile and shear strength of earth and stone masonry, weak corners and wall junctions, out-of-plane failure of walls, deterioration, lack of standards. RCC buildings: strengths - can be ductile and strong when engineered and detailed according to the code. Weaknesses - many are non-engineered with poor concrete, weak beam-column joints and soft storeys; they are heavy, costly, use imported cement and steel and change the landscape. RCC is not automatically safe.
(iii) Recommendations: strengthen existing buildings by retrofitting - timber or reinforced concrete bands at plinth, sill, lintel and eaves levels; corner stitching and through-stones; wire mesh with plaster; ties between walls, floors and roof; lighter roof and repair of damaged timber; improve drainage and damp-proofing; keep openings small and away from corners. Train masons, carpenters and owners in earthquake-resistant construction and publish simple technical guidelines.
(iv) Policy: set up a building code and guidelines for traditional and hybrid construction, with inspection and approval by Thromdes and Dzongkhags; give incentives or technical support for repairing and retrofitting traditional houses; list and protect heritage buildings; run awareness programmes to change the belief that only RCC is safe; promote hybrid designs (RCC or steel frame with infill and traditional facades) and continue to require traditional architectural elements in new buildings.
(v) Sketch: a section through a stone/ rammed-earth wall showing a continuous timber or RCC band at plinth and eaves level, a corner tie and through-stones, with the anchor of the roof members; label materials and dimensions."""),
])
Q += case("arch2019", 2, T, C2, image="/papers/me/tech3-arch-2019-site.png", issues=DRAW + ["Figure: plot label cut off in the PDF ('40mx2'); read as 40 m x 25 m from the text. Road direction should be checked."], items=[
    ("Describe how you would approach the project, list the technical expertise required for the project and describe at what stage each of the technical expertise is required. Provide basic schematic drawings (plans, sections and elevations) to explain your design. Further, your design concept should also consider the preferences and liking of the family and their needs. The concept explanation should also include some crucial material specifications. The sketches are to be drawn in a suitable scale and show the north point in your drawings. Answer in the following parts: (i) your approach to the project; (ii) the technical expertise required and the stage at which each is needed; (iii) the design concept, responding to the family's needs and preferences; (iv) schematic drawings - site plan, floor plans, sections and elevations; (v) crucial material specifications.", 50,
     [("(i) Approach: client brief and needs, site visit and analysis (slope, sun, river view, access road, soil, services), regulation check (40% coverage, setbacks 3 m on three sides and 5 m on the septic tank side, 3 floors), concept, design development, approvals, construction drawings, estimates, tender, supervision, handover", 8),
      ("(ii) Expertise and stage: architect (all stages), structural/ civil engineer (design development to construction), geotechnical/ survey (early), MEP - electrical and plumbing/ sanitary engineers (design development), landscape designer, quantity surveyor (estimate and BOQ before tender), contractor/ site engineer (construction), environmental/ interior and, if needed, a traditional carpenter/ artisan", 8),
      ("(iii) Concept: calculation of coverage (40% of 1,000 m2 = 400 m2, maximum 3 floors); south orientation (river view, winter sun), guest/ relatives' room, courtyard and garden for Ms Tshering, outdoor sitting/ dining space, choeshom in a quiet and respected position; bedrooms with attached toilets for four family members; blend of traditional vernacular elements (rabsel, pitched roof, stone/ rammed-earth base) with a modern open plan and large windows for the children", 12),
      ("(iv) Schematic drawings: site plan with north point, setbacks and septic tank, floor plans (3 floors max), at least one section and main elevations, in a stated scale, with dimensions", 12),
      ("(v) Material specifications: foundation and structure (RCC frame or load-bearing stone/ rammed earth with seismic bands), walls, insulation, timber for windows and doors, roofing (CGI/ shingles) with insulation, floors, plumbing, rainwater harvesting and septic tank; sustainability and cost", 10)],
     """(i) Approach: meet the family to confirm the brief, budget and priorities; visit the plot and analyse it - 40 m x 25 m (1,000 m2) on a gentle slope facing the river to the south, the access road, sun and wind, trees, soil/ bearing capacity and available services; check the regulations: ground coverage 40% (maximum 400 m2), 3 m setback on three sides and 5 m on the side of the septic tank, three floors maximum. Then prepare the concept, develop schematic drawings and get the family's feedback, prepare the design and construction drawings, apply for approval, prepare specifications, estimates and the bill of quantities, assist in tendering, supervise construction and hand over.
(ii) Expertise and stages: architect - leads from brief to handover; surveyor - topographic survey and soil investigation at the start; structural/ civil engineer - structural design and foundation during design development, site checks during construction; electrical engineer and plumbing/ sanitary engineer - services design with the drawings, before approval and tender; quantity surveyor - estimate and bill of quantities before tender; landscape designer - garden and open spaces at design development; contractor/ site engineer and traditional carpenters - construction; the Thromde/ Dzongkhag engineers - approval and inspection.
(iii) Concept: the main living, dining, family room and the choeshom face south over the river with a large veranda and terrace for sitting and eating out; a courtyard and garden give Ms Tshering open space and grow with the family; the choeshom is placed in a quiet, respected position (e.g. top floor or south-east) with a clean approach; the four bedrooms with attached bathrooms are in the upper floors, with a guest bedroom with its own toilet for visiting relatives; the kitchen is next to the dining area with access to the garden. Design: a simple modern plan (open, bright, sliding doors) with traditional vernacular character - stone or rammed-earth base, timber rabsel windows, a pitched roof with wide eaves - so that Mr Sonam feels close to his village and the children have a modern interior. Ground floor footprint is kept within 400 m2.
(iv) Drawings: a site plan showing the 40 m x 25 m plot, setbacks, house footprint, access road, septic tank in the 5 m setback, garden, north point; plans of each floor with room sizes; a section through the stair and main rooms showing floor levels and roof; elevations (south and one more) showing traditional elements; stated scale (e.g. 1:100).
(v) Material specifications: RCC (or timber-laced load-bearing masonry) with seismic bands and a strong foundation on the slope; walls of stone or brick with insulation or rammed earth; timber windows and doors with double glazing; pitched roof with timber trusses, insulated and covered with CGI or shingles; flooring of timber or tiles; plumbing with septic tank and soak pit, rainwater harvesting and solar water heater."""),
])
PATTERN = STANDARD
