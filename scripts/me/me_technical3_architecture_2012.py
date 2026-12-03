"""ME Technical Paper III (Subject Specialisation Paper), Architecture, BCSE 2012 - real paper (PDF sent by the founder; exam held
14 October 2012). The PDF is a scanned image with no text layer: every question was typed from the page images.
Standard pattern, same as the 2025 Architecture paper (the latest), so it is ADDED to the pattern. The 2012 paper already has the
latest layout (30 MCQ x 1, 4 short answers x 5, Section B Question 35 or Question 36 x 50).
Re-layout: short answers 31 and 32 had no printed sub-marks - shown as parts a) and b) with marks 2 + 3; short answers 33 and 34
are one 5-mark question each. Case I (printed Question 35, parts a and b without marks) is loaded as two questions (30 + 20).
Case II (printed Question 36, four unmarked tasks) is loaded as four marked questions (approach 10, concept 10, schematic
drawings 20, phases of services and deliverables 10). The plot sketch of Question 36 (a 25 m x 18 m rectangle, north up) is
given in words in the case text, so no figure is needed.
Repeats (same question already live for Architecture; recorded as 2012 appearances, NOT loaded and not padded): MCQ 1 (style
with stained glass, flying buttresses and ribbed vaults = Gothic; live 2024 and 2025 MCQs), MCQ 14 (ductility of a material =
2024 MCQ 'In the context of structural materials, what does the term ductility refer to?'), MCQ 23 (what the zhu under a kachen
does = 2023 MCQ 'The main structural function of Zhu'), MCQ 28 (stone mason in traditional construction = 2023 MCQ 'In Bhutan,
mason is traditionally referred to as', same options). Part I therefore has 26 MCQs here.
Kept although similar to a live item: MCQ 3 (Farnsworth House - the live 2015 MCQ asks for its architect; this one asks for its
style). MCQ 17 (best orientation of living spaces for passive solar gain in Bhutan - the live 2024 MCQ asks which building
axis is best in a temperate climate, with different options). Case I a) (traditional guidelines and building regulations versus
creativity) is a 30-mark essay that also asks for advantages, disadvantages and proposed changes; the live short answers on
'building rules and creativity' are 5-mark for/against arguments. Case I b) (design philosophies that influence you, after
Niemeyer's quote) differs from the live case question on which architects influenced you. Short answer 31 (lessons of your
5th-year thesis) differs from the live case questions that ask for a description of the thesis.
Replaced by new MCQs of the same kind (marked new): 7 (rammed earth 'more' or 'equally' environmentally friendly than stone
walls - both are local natural materials, so two options are defensible), 21 (maximum number of floors in the core of Thimphu
- a 2012 regulation value that could not be confirmed and may have changed), 22 (minimum plinth height under the Thimphu
Municipal Development Control Regulations 2004 - value could not be confirmed; the 2004 rules have since been replaced),
24 ('jamthog' roof described as a raised gable roof over another roof or a square roof - the guideline definition could not be
confirmed), 25 (where the 'norbu bagam' sits in the thobthag relative to pem, choetseg and dhung - could not be confirmed),
26 ('khemar' found in dzongs, lhakhangs, chortens or all - whether chortens carry the khemar could not be confirmed, so 'all of
the above' cannot be keyed with confidence), 27 (wattle and daub called 'Shami' or 'Ekra' - the live 2021 MCQ uses 'Shamig
(Ekra)' for the same technique, so two options are right).
Fixes: MCQs 15 and 19 were printed with only three options (a-c); a fourth wrong option was added as d) so they can be loaded
(15: 'worse than a U-shaped building'; 19: 'about twice as much as an active solar home').
Web checks (founder rule 1 Dec 2026): MCQ 29 - dhung is the main horizontal timber beam carried on the kachen (column) and zhu
(bracket capital) (Facts and Details, 'Elements in Bhutanese architecture',
https://factsanddetails.com/south-asia/Bhutan/Arts_Culture_Sports_Bhutan/entry-7917.html; Wikipedia 'Architecture of Bhutan',
https://en.wikipedia.org/wiki/Architecture_of_Bhutan). MCQ 26 - sources confirm the red band on dzongs and lhakhangs but not on
chortens (Wikipedia 'Architecture of Bhutan'; DUDH Traditional Architecture Guidelines contents, Scribd
https://www.scribd.com/document/425816604/TRADITIONAL-ARCHITECTURE1-pdf), hence the replacement.
Figures: none needed.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Architecture): BCSE 2012, batch 1"
GROUP_TAG = "arch2012"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "architecture"
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Architecture"
ADDS_TO_PAPER = True

MCQ = r"""[
{"n": 1, "stem": "The architectural style that features skeletal type stone structures with large expanses of stained glass, external flying buttresses and ribbed stone vaults is known as", "opts": ["Medieval architecture", "Neo Greek architecture", "Gothic architecture", "Classical architecture"]},
{"n": 2, "stem": "New forms and revolution in Roman architecture was made possible mainly by the invention and technology of", "opts": ["high bridge spans and metal bars", "the arch and concrete", "leaner engineered timber beams and columns", "thinner and taller buttress forms"]},
{"n": 3, "stem": "The Farnsworth house by Mies van der Rohe is a famous architectural expression of the", "opts": ["Environmental Style", "Metal Structural style", "International Style", "Minimalistic Style"]},
{"n": 4, "stem": "The Cathedral of the Sagrada Familia in Barcelona was designed by the Architect", "opts": ["Christopher Wren", "Walter Gropius", "Alvar Aalto", "Antoni Gaudi"]},
{"n": 5, "stem": "Rem Koolhaas, one of the most prominent contemporary architects, is famous for the design of", "opts": ["the CNN Headquarters in London", "the CCTV Headquarters in Beijing", "the Chinese Government Offices in Beijing", "the CNN towers in Shanghai"]},
{"n": 6, "stem": "Adobe walls are constructed with", "opts": ["stone bricks", "mud bricks", "cement bricks", "lime bricks"]},
{"n": 7, "stem": "Rammed earth walls constructed from local earth are", "opts": ["more environmentally friendly than stone walls", "less environmentally friendly than stone walls", "equally environmentally friendly compared to stone walls", "none of the above"]},
{"n": 8, "stem": "Natural stone is", "opts": ["strong in compression", "weak in compression", "malleable in compression", "ductile in compression"]},
{"n": 9, "stem": "Tensile Stress is present when a material", "opts": ["Compresses or contracts", "Stretches or elongates", "Deforms in a perpendicular", "Shortens"]},
{"n": 10, "stem": "The average Shear Stress is calculated by", "opts": ["dividing an internal force by an area parallel to that force", "subtracting an internal force by an area parallel to that force", "multiplying an internal force by area", "adding an internal force with an area"]},
{"n": 11, "stem": "Dead Loads are normally exerted in a", "opts": ["horizontal plane", "vertical plane", "perpendicular plane", "diagonal plane"]},
{"n": 12, "stem": "Strain is the term applied to", "opts": ["deformation (or change of shape) of an object when brittle and frozen", "deformation (or change of shape) of an object when a load is placed on it", "shortening of an object when malleable", "all of the above"]},
{"n": 13, "stem": "\"Strength\" is the mechanical property of a material that normally indicates the", "opts": ["resistance to the load that will just cause fracture", "resistance to the ability to shorten along a plane", "resistance to the load that will cause slippage", "resistance to the load that will cause malleability"]},
{"n": 14, "stem": "Ductility of a material is the property which", "opts": ["enables a material to be drawn out in the direction of its length", "enables a material to break off under force", "enables a material to shorten under force", "enables a material to resist lengthening"]},
{"n": 15, "stem": "During earthquakes, a regular square shaped building performs", "opts": ["worse than an L-shaped building", "better than an L shaped building", "worse than a rectangular shaped building", "worse than a U-shaped building"]},
{"n": 16, "stem": "The R-value of a material is a measure of", "opts": ["thermal allocation", "thermal resistance", "strength resistance", "thermal transmission"]},
{"n": 17, "stem": "The best orientation of the main living spaces in a building for passive solar energy gain in Bhutan is", "opts": ["West", "North", "South", "East"]},
{"n": 18, "stem": "The process of supplying and removing air through an indoor space without using mechanical systems is known as", "opts": ["Mechanized ventilation", "Tangent ventilation", "Natural ventilation", "Active ventilation"]},
{"n": 19, "stem": "A passive solar home normally costs", "opts": ["more than an active solar home", "less than an active solar home", "same as an active solar home", "about twice as much as an active solar home"]},
{"n": 20, "stem": "LED light bulbs are usually", "opts": ["more energy efficient than standard incandescent lights", "less energy efficient than standard incandescent lights", "equal in energy efficiency to standard incandescent lights", "All of the above"]},
{"n": 21, "stem": "The maximum permissible number of floors for a building in the core of Thimphu city is", "opts": ["5 floors", "4 floors", "6 floors", "7 floors"]},
{"n": 22, "stem": "The minimum plinth height of a building from ground level requirement according to the \"Thimphu Municipal Development Control Regulations 2004\" is", "opts": ["100 mm", "300 mm", "400 mm", "600 mm"]},
{"n": 23, "stem": "In traditional Bhutanese architecture, a \"zhu\" under a \"kachen\" helps to", "opts": ["increase the length of a beam to decrease load bearing capability", "decrease the length of a beam to increase load bearing capability", "shorten the load bearing capability of the kachen", "increase the kachen length along the sides"]},
{"n": 24, "stem": "A \"jamthog\" roof in traditional Bhutanese architecture is a", "opts": ["raised gable roof over walls", "raised shed roof over columns", "raised gable roof over another roof", "square roof over walls"]},
{"n": 25, "stem": "In traditional Bhutanese architecture thobthag, the \"norbu bagam\" is placed", "opts": ["on top of pem, choetseg and dhung", "under pem, choetseg and dhung", "besides the pem, choetseg and dhung", "inside the pem, choetseg and dhung"]},
{"n": 26, "stem": "\"Khemar\" in traditional Bhutanese architecture is found in", "opts": ["Dzongs", "Lhakhangs", "Chortens", "All of the above"]},
{"n": 27, "stem": "The wattle and daub type of wall construction in vernacular Bhutanese buildings is known as", "opts": ["Shami", "Ekra", "Shamley", "None of the above"]},
{"n": 28, "stem": "In the traditional construction practice of Bhutan, the stone mason is known as", "opts": ["Parp", "Zow", "Dozow", "Lhadrip"]},
{"n": 29, "stem": "The main timber beam in traditional Bhutanese architecture is called", "opts": ["Kachen", "Dhung", "Phana", "Loshop"]},
{"n": 30, "stem": "Rammed earth walls in traditional Bhutanese architecture tapers and becomes narrower as the height of walls increases to mainly", "opts": ["improve the aesthetics of the façade", "improve the width of the building", "provide structural stability to the walls", "save on the costs of the construction"]}
]"""

# Repeats, not loaded: 1, 14, 23, 28. Replaced (left out of KEY): 7, 21, 22, 24, 25, 26, 27.
KEY = {
    2: ("b", "The Romans developed the round arch (and the vault and dome from it) together with Roman concrete, which allowed large spans such as the Pantheon."),
    3: ("c", "The glass-and-steel Farnsworth House (1951) is a classic work of the International Style (Mies van der Rohe, 'less is more')."),
    4: ("d", "The Sagrada Familia in Barcelona is the masterpiece of Antoni Gaudí (work began in 1882)."),
    5: ("b", "Rem Koolhaas and OMA designed the CCTV Headquarters in Beijing (completed 2012), with its looped 'bent' form."),
    6: ("b", "Adobe is sun-dried mud brick (earth, water and often straw)."),
    8: ("a", "Natural stone has high compressive strength but low tensile strength."),
    9: ("b", "Tensile stress arises when a member is pulled, i.e. stretched or elongated."),
    10: ("a", "Average shear stress = shear force / area parallel to the force (τ = V/A)."),
    11: ("b", "Dead loads are the self-weight of the building and act vertically downwards (gravity)."),
    12: ("b", "Strain is the deformation (change in length per unit length) produced when a load is applied."),
    13: ("a", "Strength is the ability to resist load without failure; ultimate strength is the stress that just causes fracture."),
    15: ("b", "A compact, symmetrical square plan has no re-entrant corners, so it avoids the torsion and stress concentration of L-shaped plans."),
    16: ("b", "The R-value is thermal resistance (m²K/W); the higher the R-value, the better the insulation."),
    17: ("c", "Bhutan is in the northern hemisphere, so the sun is in the south; living spaces facing south receive the most winter sun."),
    18: ("c", "Supplying and removing air by wind and stack effect, without fans, is natural ventilation."),
    19: ("b", "Passive solar design uses the building itself (orientation, glazing, mass) and needs no collectors, pumps or controls, so it normally costs less than an active system."),
    20: ("a", "LED bulbs give the same light with far less power than incandescent bulbs (roughly 75-80% less)."),
    29: ("b", "The dhung (dung) is the main horizontal timber beam; the kachen is the column and the zhu the bracket capital between them."),
    30: ("c", "Thick bases tapering upwards lower the centre of gravity and spread the load, making rammed-earth walls more stable."),
}
T = TOPIC
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "Compared with fired clay bricks, rammed-earth walls built with soil dug on site have", ["much higher embodied energy", "much lower embodied energy", "the same embodied energy", "no thermal mass"], "b",
            "Rammed earth is only compacted, not fired, and is not transported far, so its embodied energy is very low; it also has high thermal mass."),
    new_mcq(2, T, "In a set of drawings submitted for a building permit, the drawing that shows the plot boundary, the footprint of the building, setbacks, access road and parking is the", ["site plan", "floor plan", "elevation", "section"], "a",
            "The site plan shows the whole plot with the building's position, setbacks, access, parking and services; floor plans show the rooms of each floor."),
    new_mcq(3, T, "The main purpose of raising the plinth of a building above the surrounding ground is to", ["keep surface water and dampness out of the building", "reduce the cost of the foundation", "increase the floor area", "reduce the wind load"], "a",
            "A raised plinth keeps rain and surface water from entering and reduces rising damp; it also protects the base of the walls."),
    new_mcq(4, T, "A roof that slopes down to the eaves on all four sides is called a", ["gable roof", "lean-to roof", "hipped roof", "flat roof"], "c",
            "A hipped roof slopes on all four sides; a gable roof has two slopes with triangular gable walls at the ends; a lean-to has one slope."),
    new_mcq(5, T, "The projecting moulding that crowns the top of a wall or building, just below the roof eaves, is called the", ["plinth", "cornice", "dado", "sill"], "b",
            "A cornice is the projecting crowning moulding at the top of a wall; the plinth is at the base, the dado on the lower part of an inside wall and the sill under a window."),
    new_mcq(6, T, "A traditional Bhutanese dzong typically houses", ["only a royal palace", "both the monastic body and the district administration", "only a market and shops", "only a military garrison"], "b",
            "Dzongs combine religious and civil functions: the monk body (dratshang) and the district (dzongkhag) administration share the fortress, usually in separate courtyards."),
    new_mcq(7, T, "Wattle and daub walls are made of", ["rammed layers of moist earth between shutters", "a woven lattice of thin timber strips or bamboo plastered with mud, clay or dung", "sun-dried mud bricks", "dressed stone laid in mud mortar"], "b",
            "The wattle is the woven lattice (timber strips, reeds or bamboo) and the daub is the mud or clay mix plastered on it."),
]
Q += [
    saq(1, T, """Reflect on your final-year (5th year) thesis.
a) Outline the conclusions and lessons you learned in your 5th year thesis submission. (2 marks)
b) Briefly explain how you will use them in your work as an architect in Bhutan. (3 marks)""",
        [("a) Clear statement of the thesis topic, its main conclusions and two or more lessons learned (design, research, process)", 2),
         ("b) Specific, practical ways to apply the lessons in projects in Bhutan, with examples (building types, sites, regulations, users, climate)", 3)],
        """Any well-reasoned personal answer is accepted. Example:
a) Thesis: a climate-responsive community centre in a cold valley town. Conclusions: a compact form oriented to the south with thermal mass and insulation can keep spaces comfortable with little heating; local materials (stone, rammed earth, timber) and traditional proportions fit the setting and the guidelines. Lessons: start every design from the site and the users; test ideas with sun-path and section studies; keep the brief realistic in cost; consult engineers early.
b) In practice in Bhutan I would study each site's sun, slope, views and hazards before planning; orient main rooms to the south, use double glazing, insulation and thermal mass to cut heating; use local materials and craftsmen where possible; meet the building rules and traditional architecture guidelines while reinterpreting traditional elements; and work with structural engineers for earthquake safety. I would also share these lessons with clients and colleagues."""),
    saq(2, T, """Rapid urbanization is taking place in many areas in Bhutan and reinforced concrete buildings are replacing our vernacular architecture.
a) As an emerging architect, what are your thoughts on this trend in Bhutan? (2 marks)
b) Support your answer with brief explanations. (3 marks)""",
        [("a) A clear, balanced position on the trend (benefits and concerns)", 2),
         ("b) Explanations: why RCC spreads (density, speed, cost, multi-storey, services); losses (identity, craftsmanship, climate response, embodied energy, applied decoration); way forward (reinterpret tradition, guidelines, local materials, conservation, quality RCC design)", 3)],
        """a) The trend is understandable but needs to be guided. RCC frames allow multi-storey, fast and relatively safe buildings that urban growth needs, but the uncritical replacement of vernacular buildings risks losing Bhutan's identity, skills and climate-responsive wisdom.
b) Reasons for RCC: land in towns is scarce and expensive, so taller buildings are needed; RCC is quick to build, engineers and contractors know it, and it can be designed for earthquakes. Concerns: traditional elements are often only applied as concrete or painted decoration; craft skills (zow, shingle makers) decline; RCC and brick buildings are cold in winter and have high embodied energy; old houses are demolished and townscapes lose character. Way forward: design good RCC buildings that respect traditional proportions, roofs and openings; use local stone, timber and earth where possible; insulate and orient for the climate; conserve important vernacular houses and settlements; and keep improving the guidelines so they encourage creative reinterpretation rather than imitation."""),
    saq(3, T, """It is said that "an architectural style is a specific method of construction, characterized by the features that make it notable. A style may include such elements as form, method of construction, materials, and character".
List the 2 key design elements that you feel characterize traditional Bhutanese architecture. Support your answer with basic sketches. (5 marks)""",
        [("Two key design elements correctly named (e.g. the raised roof (jamthog/ gable roof with open attic); the rabsel (projecting timber window bay); tapering whitewashed walls; the cornice of timber members (bogh, cham); kachen-zhu column system)", 1),
         ("Each element explained: form, construction, materials and why it characterises the style", 2),
         ("Basic labelled sketches of both elements", 2)],
        """Model answer (other well-argued pairs are accepted):
1. The raised roof: a low-pitched gable roof raised on short timber posts above the flat earthen attic floor, leaving an open, ventilated space under wide overhanging eaves; traditionally covered with timber shingles held by stones, now CGI sheets. It protects the earth walls from rain and snow and gives the attic for drying and storage, and it gives Bhutanese buildings their typical silhouette. Sketch: section through the top floor showing walls, attic floor, posts, purlins and the raised roof with deep eaves.
2. The rabsel: the projecting timber window bay on the upper floors, built of a framework of posts and rails with carved panels, small openings above and the traditional trefoil (horzhing) window shape, resting on timber cantilevers. It contrasts the light, decorated timber upper storey with the heavy masonry or rammed-earth base. Sketch: elevation of a rabsel with its sill, frames, carved panels and cornice.""", issues=DRAW),
    saq(4, T, """Environmentally sensitive "green" architecture is emerging in significance in the policies of the Government of Bhutan and the Bhutan Green Buildings Guidelines are being drafted.
List 2 key environmentally sensitive principles you would employ in the design of buildings in Phuntsholing and briefly explain how you would incorporate them in your design. Use sketches to support your answer where applicable. (5 marks)""",
        [("Two relevant principles for Phuntsholing's hot-humid subtropical climate (e.g. passive cooling/ natural ventilation; solar shading and heat-gain control; rainwater harvesting and drainage; energy and water efficiency; local and low-embodied-energy materials)", 1),
         ("How each is put into the design, with specific measures (orientation, cross-ventilation, stack effect, overhangs, louvres, light roofs, insulation, courtyards, trees, rainwater tanks)", 3),
         ("Supporting sketch (e.g. section showing cross-ventilation and shading)", 1)],
        """Phuntsholing is hot and humid with heavy monsoon rain, so the principles differ from the cold valleys:
1. Passive cooling and natural ventilation: orient the long sides north and south and open them to the prevailing breeze; use narrow plans for cross-ventilation, high ventilators or a stair shaft for stack ventilation, high ceilings, courtyards and shaded verandahs; ceiling fans instead of air-conditioning where possible. Sketch: section with arrows showing air entering low on the windward side and leaving high on the leeward side.
2. Shading and control of heat gain: deep roof overhangs, chhajjas and louvres over windows, especially on the east and west; light-coloured, reflective and insulated roofs; planting of trees and green areas around the building; avoid large unshaded glazing.
(Other accepted principles: rainwater harvesting and good storm drainage for the monsoon; energy-efficient lighting and appliances; water-saving fittings; local, low-embodied-energy materials.)""", issues=DRAW),
]
C1 = """CASE I
Answer both parts of this case."""
C2 = """CASE II
Mr. Tenzin and his wife Dorji Yangzom are professionals in their 40s. They have studied and travelled widely around the world. They have 2 children in their early teens. The couple recently bought a plot of land on a gentle mountain slope just outside of Thimphu (on the way to Paro). They would like to have their dream house designed for their family.
The budget for the project is not a big restriction but it must be cost efficient. The couple would like an environmentally friendly and energy efficient house built mainly with natural materials wherever feasible. They would like a design that is creative and they are flexible about the spatial requirements and layouts (which they will leave up to the recommendations of the Architect). Besides the other spaces, they would like a home office space for 2 people with a view that faces the valley below to work on their projects during the weekends.
The plot is 25 m x 18 m and is rectangular in shape. The longer side faces South and the valley below. The best views are to the East. The road access to the plot is from the West. (Plot sketch: a 25 m x 18 m rectangle with the 25 m sides running east-west; north is up.)"""
Q += case(GROUP_TAG, 1, T, C1, issues=DRAW, items=[
    ("""Question 1: Some practising architects in Bhutan claim that the "Traditional Guidelines" and Building Regulations in Bhutan compromise and restrict their creativity, while others argue that these guidelines and regulations are necessary for a country like Bhutan.
What is your take as an emerging architect on the "Traditional Guidelines" and Building Regulations in Bhutan? List some of the advantages and disadvantages, and specify any necessary changes you would propose for the development of architecture in Bhutan. Support your answer with explanations, examples and sketches.""", 30,
     [("A clear, reasoned position on the guidelines and regulations", 5),
      ("Advantages: national identity and harmony of townscapes, preservation of culture (GNH), safety and quality (structure, fire, access), orderly urban development (setbacks, heights, coverage), protection of heritage settings", 8),
      ("Disadvantages: elements applied as decoration on RCC, standard solutions and copying, limits on new building types and materials, cost, slow approvals, less innovation", 7),
      ("Proposed changes: performance- and principle-based guidelines, zones with different rules, design review panels, guidance on reinterpretation, energy and seismic rules, training and regular updating", 6),
      ("Bhutanese examples and sketches (e.g. good reinterpretations vs. applied decoration)", 4)],
     """Position (example): the guidelines and regulations are necessary in Bhutan, but they should guide principles rather than prescribe decoration, so that creativity is channelled, not stopped.
Advantages: they protect Bhutan's distinct identity and the harmony of towns and villages, an expression of the culture pillar of Gross National Happiness; they keep traditional elements (roof, cornice, rabsel, window shapes, proportions) and so keep craft skills alive; building regulations make buildings safer (structure, seismic design, fire escape, access), control density, height, setbacks and coverage, and protect heritage sites, views and sacred places.
Disadvantages: the rules are often applied mechanically - traditional elements are added to RCC boxes as concrete or paint; architects copy standard solutions; new building types (hospitals, malls, apartments, airports, industry) have no traditional model and are forced into unsuitable forms; new materials and sustainable technologies (large glazing for solar gain, green roofs) may be discouraged; approvals can be slow and costly.
Proposed changes: base the guidelines on principles (proportion, roof form, base-middle-top, materials, colours, relation to landscape) with room for contemporary interpretation; apply different levels of control in heritage zones, town centres and new areas; set up design review panels of experienced architects to approve innovative designs; add energy-efficiency, accessibility and seismic requirements; update the guidelines regularly and train architects, engineers and craftsmen.
Examples and sketches: a new public building that uses the traditional roof, base and proportions with modern structure and glazing, compared with an RCC block carrying painted 'traditional' details."""),
    ("""Question 2: The celebrated Brazilian architect Oscar Niemeyer made this famous comment on his design philosophy:
"I am not attracted to straight angles or to the straight line, hard and inflexible, created by man. I am attracted to free-flowing, sensual curves. The curves that I find in the mountains of my country, in the sinuousness of its rivers, in the waves of the ocean, and on the body of the beloved woman. Curves make up the entire Universe, the curved Universe of Einstein."
What are the foremost design philosophies or theories that influence you as an emerging architect? Support your answer with explanations and examples. You may use illustrations where necessary.""", 20,
     [("One or more design philosophies/ theories clearly named and explained (e.g. functionalism, organic architecture, critical regionalism, sustainable/ green design, contextualism, minimalism, phenomenology)", 8),
      ("Examples of architects and buildings that show them", 6),
      ("Personal link: how the philosophy shapes the candidate's own design approach, especially in Bhutan; illustrations", 6)],
     """Any well-explained answer is accepted. Example:
1. Critical regionalism (Kenneth Frampton): modern architecture that responds to the local place - climate, topography, light, materials and culture - instead of a universal style. Examples: Geoffrey Bawa's buildings in Sri Lanka, Balkrishna Doshi's Sangath in Ahmedabad. It suits Bhutan: new buildings can use modern structure while learning from dzongs and farmhouses (sloping sites, courtyards, raised roofs, thick walls).
2. Organic architecture (Frank Lloyd Wright): buildings in harmony with nature and the site, using natural materials and flowing spaces; Fallingwater sits on its waterfall. Like Niemeyer's curves drawn from mountains and rivers, it encourages designs that follow the land - important on Bhutan's steep slopes.
3. Sustainable design: reduce energy and resource use through passive solar design, local materials and long life.
How they influence me: I start from the site and its landscape, design with the climate, use local materials, and interpret tradition in a contemporary way rather than copy it. Illustration: a section of a house stepping down a slope with a raised roof and south-facing glazing."""),
])
Q += case(GROUP_TAG, 2, T, C2, issues=DRAW, items=[
    ("Question 1: Explain how you would approach this project to meet the clients' objectives and dreams while being creative as an architect and abiding by local regulations for construction.", 10,
     [("Brief: meet the clients, understand their lifestyle, travel experience and dreams; list spaces (incl. home office for 2 with valley view), budget and cost efficiency, green and energy-efficient goals, natural materials", 4),
      ("Site study and rules: survey and contours, south slope and valley, east views, west road access, sun, wind, soil, services; building rules (setbacks, coverage, height, traditional guidelines) and approvals", 4),
      ("Creative process: options, concept, client feedback, consultants, cost checks", 2)],
     """Approach: hold briefing meetings with Mr. Tenzin and Dorji Yangzom to understand their lifestyle, the ideas they collected while travelling, the children's needs and their wish for a creative, green and cost-efficient house. Prepare a space programme (living, dining, kitchen, altar room, master bedroom, two children's bedrooms, guest room, home office for two facing the valley, toilets, store, utility, parking, garden).
Study the 25 m x 18 m site: contour survey of the gentle slope, sun path (south sun), views to the east and the valley to the south, road access from the west, prevailing wind, soil and drainage, and water, power and sewer connections. Check the local rules: setbacks, plot coverage, height and number of storeys, parking, the traditional architecture guidelines and the approval procedure.
Then develop alternative design options, test them against the brief, the budget and the rules, choose a concept with the clients, and coordinate with structural and services engineers."""),
    ("Question 2: Propose a design concept with explanations of why and how you have arrived at the concept.", 10,
     [("A clear concept (e.g. a linear house along the east-west axis, stepping with the slope, opening south to the sun and valley, with the home office at the east end for the views)", 5),
      ("Reasons from the brief (green, energy-efficient, natural materials, creative, family needs, office view) and the site (south slope, east views, west access)", 5)],
     """Concept (example): 'a sun-catching house that steps with the slope'. A long, narrow house laid along the east-west axis so the long side faces south to the winter sun and the valley; it steps down the gentle slope in two levels to reduce cutting. Entrance, parking and service spaces at the west end next to the road access act as a buffer; living and dining in the middle open onto a south terrace and garden; the home office for two sits at the east end on the upper level with a large corner window towards the eastern views and the valley; bedrooms are on the upper level on the south side; stores, toilets and stair are on the north side as a thermal buffer.
Why: south orientation gives free heat and light in Thimphu's cold winters; a compact, well-insulated form with thermal mass (rammed earth or stone) saves energy; local natural materials meet the clients' wish; the creative form comes from the site's slope and views, while the roof, proportions and timber windows respect the traditional guidelines."""),
    ("Question 3: Support your design concept with basic schematic design illustrations: site layout with access road, parking and landscaping details, floor plans, elevations and sections. Please do not forget to indicate the north direction in your illustrations.", 20,
     [("Site layout: 25 m x 18 m plot, road and access from the west, parking, house position with setbacks, contours, garden and landscaping, north point", 6),
      ("Floor plans: all spaces including the home office for 2 facing the valley/ east, circulation, furniture, dimensions", 7),
      ("Elevations showing the creative but contextual character and materials", 3),
      ("Sections: levels on the slope, roof, sun angles; labels, scale and overall quality", 4)],
     """Site layout (1:200): the 25 m x 18 m plot with contours falling to the south; access drive and parking for two cars from the road on the west; the house set along the east-west axis with setbacks; south-facing terraced garden and lawn; vegetable garden; trees on the west for afternoon shade and on the north as a windbreak; rainwater tank and septic tank/ sewer connection; north point and scale.
Floor plans (1:100): lower level - entrance, living, dining, kitchen, guest room and toilet, store; upper level - master bedroom, two children's bedrooms, altar room, family toilet and the home office for two at the east end with windows to the east and south; furniture, dimensions and stairs.
Elevations: south elevation with large glazing and timber windows, overhangs and the raised roof; east elevation with the office window; materials (rammed earth or stone, timber, shingles or CGI).
Section across the slope: split levels, attic and roof, the winter sun (low angle) entering and the summer sun shaded by the overhang."""),
    ("Question 4: List and briefly explain the standard phases of services and the deliverables for each phase of work that you as an architect will provide to the clients during the design phase and also during the construction phase of the project.", 10,
     [("Design phase stages: briefing/ inception, concept or schematic design, design development, approval drawings, working (construction) drawings, tender documents", 5),
      ("Deliverables for each (programme, site analysis, concept sketches and options, developed plans and 3D views, approval set, working drawings, specifications, BOQ and estimate, tender documents)", 2),
      ("Construction phase: tender evaluation and contract, site supervision and inspections, clarifications and variations, certificates of payment, completion and handing-over, as-built drawings, defects liability", 3)],
     """Design phase:
1. Inception/ briefing - meet the clients, agree the scope and fees; deliverables: brief and space programme, site survey and analysis, preliminary budget.
2. Concept (schematic) design - deliverables: concept sketches and options, site plan, outline plans, sections and 3D sketches, rough cost estimate.
3. Design development - deliverables: developed plans, elevations and sections, outline specification of materials, coordination with structural and services engineers, updated estimate.
4. Statutory approval - deliverables: drawings and forms for building permit approval by the municipality or dzongkhag.
5. Working (construction) drawings and tender - deliverables: detailed architectural drawings and details, structural, electrical and plumbing drawings, specifications, bill of quantities and detailed estimate, tender documents.
Construction phase:
6. Tendering and contract - invite and evaluate bids, recommend the contractor, prepare the contract.
7. Construction supervision - periodic site visits and inspections, clarifications and additional drawings, approval of materials and samples, handling variations, checking the contractor's bills and issuing payment certificates, minutes of site meetings.
8. Completion and handing over - snag list, completion certificate, as-built drawings, occupancy approval, and inspection at the end of the defects liability period."""),
])
PATTERN = STANDARD
