"""ME Technical Paper III (Subject Specialisation Paper), Architecture, BCSE 2011 - real paper (RCSC PDF with a text layer; exam
held 28 October 2011). Questions were taken from the text layer and checked against the page images (figures of MCQs 10, 24, 25).
Standard pattern, same as the 2025 Architecture paper (the latest), so it is ADDED to the pattern. The 2011 paper already has the
latest layout (30 MCQ x 1, 4 short answers x 5, Section B Question 35 or Question 36 x 50).
Re-layout: the short answers had no marks per part: 31 (passive design) is split a) what it is (2) b) strategies with sketches
(3); 32 (salient features of Bhutanese architecture) a) list (2) b) describe with sketches (3); 33 (green building and mandatory
Bhutanese features) a) your view (2) b) how both can be combined, with sketches (3). Case I (printed Question 35, parts a and b,
25 + 25) is loaded as two questions with the printed marks; the shared earthquake background is the case text. Case II (printed
Question 36, one 50-mark design task with three asks) is loaded as three marked questions: approach (10), design concepts and
why (15), schematic design drawings (25).
Repeats (same question already live for Architecture; recorded as 2011 appearances, NOT loaded and not padded): MCQ 2 (arches,
ribbed vaults, flying buttresses, stained glass = Gothic; live 'Which architectural style is characterized by pointed arches,
ribbed vaults, and flying buttresses?' and 'The pointed arch, ribbed vault, and flying buttress are key features of which
architectural style?'), MCQ 5 (the Roman invention behind arches, domes, aqueducts = concrete; live 'New forms and revolution in
Roman architecture was made possible mainly by the invention and technology of'), MCQ 7 (designer of the Louvre glass pyramid;
live 'The Louvre Museum pyramid (pictured) ... was designed by'), MCQ 19 (strength of Fe500 bars; live "HYSD bars marked 'Fe 500'
have a characteristic yield strength of" - the 2011 stem wrongly says 'compressive strength'), MCQ 17 (cement concrete is a mixture of; live MCQ
with the same stem 'Cement concrete is a mixture of'), MCQ 28 (unit of illuminance = lux; live 'The unit of illuminance is the'), short answer 34 (do architectural guidelines and building rules restrain creative
designs - advantages and disadvantages; live short answer 'Answer the following on building rules and creativity', parts a and
b). Part I therefore has 24 MCQs and Part II 3 short answers here.
Kept although similar to a live item: MCQ 1 (top of the order = entablature) differs from the live 'not a part of the
entablature'; MCQ 14 (NOT an objective of seasoning) differs from the live 'Timber is seasoned ... mainly to'; MCQ 29 (1 metre in
feet) is the reverse of the live 'One feet = ___'; short answer 31 (passive design) differs from the live passive-solar and green
design items; short answer 32 (salient features of Bhutanese architecture) differs from the live 'two features ... that reflect
its response to local climatic conditions'; short answer 33 differs from the live 'green principles for Phuntsholing'; Case I
(views on the move to RCC frames and light frames after the 2011 earthquake; how to keep promoting traditional techniques and
local materials) differs from the live 2009-earthquake case (salient features of a traditional stone house; alternative designs
to improve its earthquake resistance); Case II (duplex for Mr. Dorji's family near Namseling) differs from the live design cases
(green duplex in Bebena, Mr. Karma's UV-2 plot, Mr. Dorji and Aum Pem's house and studio).
Replaced by new MCQs of the same kind (marked new): 13 (stone with maximum water absorption: standard limits give sandstone and
shale both 10%, so two options are right - Testbook, https://testbook.com/question-answer/which-of-the-following-buildings-stones-absorbs-wa--632eae25c6e988ac6cc9ac35)
-> N1; 23 (which walling is NOT practised in Bhutan: whether stone masonry in lime mortar is practised could not be confirmed)
-> N2; 24 (which dzong is in the photo: the photo, a long white dzong on a forested ridge, could not be identified with
confidence) -> N3; 25 (type of choeten in the photo: a small square, roofed choeten with a red band; the type names in the options
could not be confirmed) -> N4; 26 (narrow tall ground-floor windows of a traditional house: sources describe payab as the bigger
and geykar (gyalkar) as the smaller ventilation opening, but none confirms which is the narrow ground-floor window - Mandala
collections, University of Virginia, https://mandala.library.virginia.edu/subjects/4049/audio-video-node/4553/nojs;
Facts and Details, 'Elements in Bhutanese architecture', https://factsanddetails.com/south-asia/Bhutan/Arts_Culture_Sports_Bhutan/entry-7917.html)
-> N5.
Fixes (typing): MCQ 6 'materials that was' -> 'materials that were'; MCQ 8 'Antonio Gaudi' -> 'Antoni Gaudi', 'flat surface' ->
'flat surfaces'; MCQ 9 'in a form of' -> 'in the form of'; MCQ 10 'is called as' -> 'is called'; MCQ 14 'Which is of the
following' -> 'Which of the following'; MCQ 30 'is called as' -> 'is called'.
FLAGGED for an architect: MCQ 16 (gauged mortar used within 1-2 hours of adding cement - the usual textbook rule; web sources
give about 2 to 2.5 hours for mortar in general); MCQ 27 (sertog not permitted on a contemporary house - the guideline rule
that the gilded pinnacle is reserved for religious and dzong buildings should be confirmed); Case I (earthquake facts: 2009
Mongar M6.1 and 18 September 2011 Sikkim M6.9 earthquakes, damage figures given in general terms).
Figures: MCQ 10 galleting sketch (page 3, tech3-architecture-2011-galleting.png). The photos of MCQs 24 and 25 are not kept
because both MCQs are replaced.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Architecture): BCSE 2011, batch 1"
GROUP_TAG = "arch2011"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "architecture"
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Architecture"
ADDS_TO_PAPER = True

GALLET = "/papers/me/tech3-architecture-2011-galleting.png"
_M = [
    (1, "In a typical Greek order, the top of an order which includes the architrave, frieze, and cornice is known as", ["Shaft", "Capital", "Entablature", "Pediment"]),
    (3, "A series of arches is known as", ["Colonnade", "Arcade", "Architrave", "Archivolt"]),
    (4, "A typical Roman arch is often made up of small stones called voussoir and a large central stone called", ["Dry-stone", "Through-stone", "Arch-stone", "Keystone"]),
    (6, "The two construction materials that were predominantly used during the Industrial Revolution were", ["Timber and sun baked bricks", "Timber and stone", "Glass and wrought iron", "Wrought iron and stone"]),
    (8, "The Spanish architect known to avoid straight lines and flat surfaces in his designs is", ["Antoni Gaudi", "Frank Lloyd Wright", "Le Corbusier", "Norman Foster"]),
    (9, "A Buddhist monument laid out in the form of a giant tantric Buddhist mandala is", ["Borobudur", "Mahabodhi temple", "Sanchi Stupa", "Horyuji temple"]),
    (10, "In the sketch below, the use of several slivers of stone or small pebbles to fill in the gaps between rubble masonry stone work is called", ["Diaper", "Galleting", "Trellis", "Mosaic"]),
    (11, "A series of horizontal timbers spanning the space between walls and supporting a floor or a ceiling is called", ["Posts", "Studs", "Joists", "Rafters"]),
    (12, "Brickwork infill panel set in a timber frame is known as", ["Lattice", "Wattle-and-daub", "Stucco", "Nogging"]),
    (13, "Which of the following stone has maximum water absorption by volume?", ["Slate", "Shale", "Sandstone", "Granite"]),
    (14, "Which of the following is NOT an objective of seasoning the timber?", ["Reduction in shrinkage and warping", "Reduction of weight", "Increase in strength and durability", "Reduction of natural defects in timber"]),
    (15, "The drawback of electric seasoning of timber is", ["Checks", "Cracks", "Splitting", "Reduces strength"]),
    (16, "After addition of cement, the gauged mortar should be used within", ["10 minutes", "1 - 2 hours", "8 - 10 hours", "24 hours"]),
    (17, "Cement concrete is a mixture of", ["Water, cement, sand and aggregate", "Water, cement and sand", "Water, cement and aggregate", "Cement, sand and aggregate"]),
    (18, "Higher water cement ratio in concrete results in", ["Stronger mix", "Better workable mix", "Poor workable mix", "Less bleeding"]),
    (20, "A steel beam supporting loads from the floor slabs as well as from wall is termed as", ["Stringer beam", "Lintel beam", "Header beam", "Spandrel beam"]),
    (21, "Some of the structural members when subjected to long time sustained loads deform progressively with time at elevated temperatures. This phenomenon is called", ["Fatigue", "Creep", "Fracture", "Crack"]),
    (22, "When a retaining wall moves away from the back-fill, the pressure exerted on the wall is termed as", ["Passive earth pressure", "Swelling pressure", "Pore pressure", "Active earth pressure"]),
    (23, "Which of the following is NOT practiced with regard to building walls in Bhutan?", ["Stone masonry in mud mortar", "Stone masonry in lime mortar", "Stone masonry in cement mortar", "Brick masonry in cement mortar"]),
    (24, "The Dzong shown in the sketch below is", ["Wangduephodrang Dzong", "Jakar Dzong", "Trashigang Dzong", "Dagana Dzong"]),
    (25, "There are several type of choeten built all over Bhutan. The picture below represents", ["Jangchub choeten", "Jarung-kha-shor choeten", "Khangza choeten", "Khang-nyim choeten"]),
    (26, "In a typical traditional Bhutanese house, the narrow and tall windows usually located on the ground floor of the building is known as", ["Lobur Rabsel", "Gomang Rabsel", "Payab", "Geykar"]),
    (27, "Which of the following architectural element is not permissible in a contemporary Bhutanese house?", ["Dung", "Horzhu", "Sertog", "Bogh"]),
    (29, "1 meter is equivalent to", ["0.3281 feet", "3.281 feet", "32.81 feet", "328.1 feet"]),
    (30, "Design and construction practices that significantly promote energy efficiency and renewable energy, conserve materials and resources and promote indoor environmental quality is called", ["Good building", "Modern building", "Traditional building", "Green building"]),
]
import json as _json
MCQ = _json.dumps([dict({"n": n, "stem": s, "opts": o}, **({"image": GALLET} if n == 10 else {})) for n, s, o in _M])
KEY = {
    1: ("c", "The entablature is the horizontal upper part of a classical order, resting on the columns: architrave (bottom), frieze and cornice (top)."),
    3: ("b", "An arcade is a series of arches carried on columns or piers; a colonnade is a row of columns carrying an entablature."),
    4: ("d", "The keystone is the central, topmost wedge-shaped voussoir that locks the other voussoirs of the arch in place."),
    6: ("c", "Industrially produced iron (cast and wrought) and sheet glass made new buildings such as the Crystal Palace (1851) possible."),
    8: ("a", "Antoni Gaudi of Barcelona (Sagrada Familia, Casa Mila, Casa Batllo) used flowing curves and avoided straight lines and flat surfaces."),
    9: ("a", "Borobudur in Java (9th century) is built as a three-dimensional mandala of square terraces topped by circular terraces and stupas."),
    10: ("b", "Galleting is pressing small stone chips (gallets) or pebbles into the mortar joints of rubble masonry to fill gaps and strengthen the joints."),
    11: ("c", "Joists are the closely spaced horizontal timbers spanning between walls or beams that carry the floor boards or ceiling."),
    12: ("d", "Brick nogging is brickwork used to fill the spaces between the studs of a timber frame."),
    14: ("d", "Seasoning reduces moisture: it lowers shrinkage, warping and weight and raises strength and durability, but it cannot remove natural defects such as knots."),
    15: ("c", "In electric (high-frequency) seasoning the rapid internal heating and drying can make the timber split; it is also costly."),
    16: ("b", "Gauged (cement-lime) mortar begins to set once cement is added, so it should be used within about 1-2 hours; the other times are far too short or long."),
    18: ("b", "More water makes the mix more workable (flowing) but weaker, with more bleeding and shrinkage."),
    20: ("d", "A spandrel beam runs along the outer edge of a floor and carries both the floor slab load and the external wall above it."),
    21: ("b", "Creep is the slow, continuing deformation of a material under a sustained load, which increases at higher temperatures."),
    22: ("d", "When the wall moves away from the soil, the soil expands and exerts the minimum (active) earth pressure; moving into the soil mobilises passive pressure."),
    27: ("c", "The sertog (gilded roof pinnacle) is reserved for dzongs, lhakhangs and other religious buildings; dung (beam), horzhu (bracket) and bogh (corbel/ cantilevered element) are ordinary house elements."),
    29: ("b", "1 foot = 0.3048 m, so 1 m = 1 / 0.3048 = 3.281 feet."),
    30: ("d", "Green building is design and construction that saves energy and water, uses renewable energy and resources carefully and gives good indoor environmental quality."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T)
Q += [
    new_mcq(1, T, "Which of the following building stones is a metamorphic rock?", ["Marble", "Granite", "Sandstone", "Basalt"], "a",
            "Marble forms when limestone is metamorphosed by heat and pressure; granite and basalt are igneous and sandstone is sedimentary."),
    new_mcq(2, T, "In random rubble stone masonry, long stones laid across the full thickness of the wall to tie its two faces together are called", ["Through stones (bond stones)", "Quoins", "Corbels", "Coping stones"], "a",
            "Through stones (bond stones) run through the wall from face to face and stop the two leaves separating - vital for earthquake resistance of stone walls; quoins are corner stones."),
    new_mcq(3, T, "Rinpung Dzong is located in which Dzongkhag?", ["Paro", "Punakha", "Wangdue Phodrang", "Haa"], "a",
            "Rinpung Dzong (Paro Dzong), consecrated in 1646 by Zhabdrung Ngawang Namgyal, stands above the Paro Chhu with the Ta Dzong watchtower above it."),
    new_mcq(4, T, "Chorten Kora in Trashiyangtse is modelled on which stupa?", ["Boudhanath (Jarung Khashor) stupa in Kathmandu", "Swayambhunath stupa in Kathmandu", "Sanchi stupa in India", "Borobudur in Indonesia"], "a",
            "Chorten Kora (built in 1740) was modelled on the Boudhanath stupa of Kathmandu, known in Tibetan and Dzongkha as Jarung Khashor."),
    new_mcq(5, T, "The vertical side members of a door or window frame are called", ["Jambs", "Sills", "Transoms", "Lintels"], "a",
            "Jambs are the vertical sides of an opening or frame; the sill is the bottom member, a transom a horizontal bar dividing the frame and the lintel spans the top of the opening."),
]
Q += [
    saq(31, T, """Answer the following on passive design. Support your answers with sketches.
a) What is passive design? (2 marks)
b) Describe, with sketches, three passive design strategies. (3 marks)""",
        [("a) Designing a building to use the natural climate - sun, wind, daylight, thermal mass - through siting, orientation, form, envelope and openings to give comfort (heating, cooling, lighting, ventilation) with little or no mechanical systems or energy", 2),
         ("b) Any three with sketches, 1 each: orientation and glazing towards the south (in Bhutan) for winter sun; overhangs/ shading sized to block high summer sun and admit low winter sun; thermal mass (stone, rammed earth walls) and insulation; cross and stack ventilation; daylighting (clerestories, light shelves); trombe wall/ sunspace; compact form and windbreaks", 3)],
        """a) Passive design is designing a building so that its siting, orientation, shape, layout, envelope (walls, roof, insulation, glazing) and openings use the local climate - sun, wind, daylight and thermal mass - to keep it warm, cool, well lit and ventilated, with little or no use of mechanical heating, cooling or artificial lighting and therefore little energy.
b) Strategies (each shown with a simple section or plan sketch):
1. Orientation and solar gain: long axis east-west, main living rooms and larger windows facing south (in Bhutan) to collect low winter sun; sketch the sun path and sun rays entering.
2. Shading: roof overhangs or horizontal shades sized so that the high summer sun is blocked and the low winter sun enters; sketch the sun angles.
3. Thermal mass and insulation: thick stone or rammed earth walls and floors store daytime heat and release it at night, with an insulated roof and double glazing to cut heat loss.
Other accepted strategies: cross-ventilation and stack ventilation, daylighting with clerestories, trombe walls or sunspaces, compact form and windbreaks."""),
    saq(32, T, """Answer the following on Bhutanese architecture. Support your descriptions with sketches.
a) List the salient features of Bhutanese architecture. (2 marks)
b) Describe them briefly. (3 marks)""",
        [("a) A list of main features (at least four): thick tapering (battered) rammed earth or stone walls; timber upper storeys with rabsel (projecting bay windows) and traditional windows (payab, geykar); multi-tiered cornices of timber (bogh, cantilevered elements); pitched roof with open attic (jabtho) and shingles/ wooden planks held by stones; kachen (column) and zhu (bracket capital) and dung (beam); khemar (red band) on religious buildings; painted motifs and colours; built without nails or drawings by zopon", 2),
         ("b) Brief description with sketches of the listed features: function, material and position (e.g. battered walls for stability, rabsel for light and status, raised roof and attic for drying and storage, timber joinery without nails, colour and motifs with symbolic meaning)", 3)],
        """a) Salient features: battered (tapering) rammed earth or stone walls; a timber upper storey with rabsel (projecting bay windows) and traditional windows (payab, geykar); timber cornices and bracketing (bogh, horzhu); a raised, pitched roof with an open attic floor (jabtho) once covered with wooden shingles weighted with stones; the kachen (column), zhu (bracket capital) and dung (beam) system; the khemar (red band) on religious buildings; painted motifs and symbolic colours; joinery without nails, built by master builders (zopon) without drawings.
b) Description (with sketches of an elevation and a section of a farmhouse):
1. Walls: thick rammed earth or stone walls that taper inwards as they rise, giving stability on slopes and in earthquakes and storing heat.
2. Rabsel and windows: projecting timber bay windows on the upper floor, the most decorated part of the facade, letting in light and showing status; window frames have a trefoil-shaped head.
3. Timber frame: columns (kachen) with carved capitals (zhu) carry the beams (dung); timber pieces are joined without nails, so they can flex.
4. Roof: a lightly pitched roof raised on posts above the top floor, leaving an open, airy space to dry chillies, fodder and grain; traditionally shingles held by stones, now CGI sheets.
5. Decoration: painted cornices, auspicious symbols and colours that carry religious meaning; the khemar marks dzongs and lhakhangs."""),
    saq(33, T, """If you are to promote green building in Bhutan, do you think that this would require compromising Bhutanese architectural features that are currently mandatory while constructing a building in Bhutan?
a) State your view and give reasons. (2 marks)
b) Explain, with examples and sketches, how green building principles and the mandatory traditional features can be combined. (3 marks)""",
        [("a) A clear position (usually: no major compromise is needed, as traditional architecture is largely climate-responsive and uses local materials; some features such as small windows or large timber use may need adaptation) with reasons", 2),
         ("b) Examples with sketches, any three: rabsel used as a solar sunspace/ double-glazed bay facing south; thick walls as thermal mass with insulation; raised roof and attic as a ventilated buffer, roof for solar panels/ rainwater harvesting; local materials (stone, rammed earth, timber from sustainable sources, low-carbon materials); overhangs of the roof for shading; traditional windows with double glazing; possible adaptations where features conflict (e.g. glazing area, timber quantity)", 3)],
        """a) My view: promoting green building does not need a major compromise of the mandatory Bhutanese features, because traditional Bhutanese architecture is itself largely climate-responsive and built from local, low-energy materials. Only some details may need careful adaptation (for example window sizes and glazing, the amount of timber used, insulation of thin infill walls).
b) Combining them:
1. Rabsel as a solar collector: the projecting bay window, placed on the south facade and double glazed, works as a sunspace that captures winter heat (sketch: section with sun rays into the rabsel).
2. Thick walls of stone or rammed earth act as thermal mass; adding insulation inside or using insulated timber panels for the upper storey reduces heat loss.
3. The raised roof with an open attic is a ventilated buffer that keeps rooms cool in summer; the roof can carry solar water heaters or PV and collect rainwater (sketch: section through the jabtho).
4. Wide roof overhangs and cornices shade walls and windows from high summer sun.
5. Local and recycled materials (stone, earth, sustainably sourced timber, bamboo) have low embodied energy and support local craftsmen.
Where a rule conflicts with performance (for example maximum window sizes), the guidelines can be interpreted to allow better glazing and insulation while keeping the traditional appearance."""),
]
C1 = """Case I
The damages brought about by the recent earthquakes in Bhutan have raised many questions on the earthquake resistance of traditional Bhutanese buildings. There is a possibility that many Bhutanese might resort to either building their homes with R.C.C framed structure or opt for single floor houses using light frame structure. These risk mitigation measures in the field of construction would eventually contribute towards changing the overall architectural landscape in Bhutan. Architecture is one of the tangible aspects of Bhutanese culture."""
C2 = """Case II
Mr. Dorji and his wife Mrs. Dema live in Thimphu with their 10 year old daughter and a 6 year old son. They have recently bought a plot of land measuring 50 m x 25 m near Namseling in Thimphu. This plot is located 50 m above the main highway and it already has a comfortable access way from the main highway.
The couple wants to build a duplex house on this plot of land, so that in future both the children can inherit a house of their own from their parents. For the time being, Mr. Dorji wants one part of the duplex to be their residence and the other to be leased out so that the income from the rent can help them pay off their mortgage. Since the family has several relatives staying with them for short durations, they have specifically asked you to include a guest room in addition to the bedrooms for the parents and each of the children. Furthermore, as the couple wants to engage their children in outdoor activities, they want you to be creative about designing the outdoor spaces in addition to including parking and gardening spaces."""
EQ = ["Earthquake facts (2009 Mongar M6.1 and 18 September 2011 Sikkim M6.9 earthquakes; damage to thousands of rural houses) are given in general terms: an architect should check them. Either view earns full marks if well argued."]
DES = ["A design question: mark the approach, concepts and drawings for meeting the brief (two separate units, guest room, outdoor spaces, parking, gardening, slope, orientation); many solutions are valid."]
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. What are your views and recommendations regarding this situation, in which risk mitigation (R.C.C framed structures or single-floor light frame houses) may change the overall architectural landscape in Bhutan?", 25,
       [("Views on the causes: damage mostly to non-engineered rural stone/ rammed earth houses - poor workmanship, no bands, weak corners and wall-floor connections, heavy roofs, poor mortar, ageing buildings; traditional buildings can be safe if built well", 7),
        ("Views on RCC/ light frame: RCC is safe only if engineered (poor RCC is dangerous - soft storeys), costly, high embodied carbon, needs cement and skills, alien to the landscape; light frames are safe but may lose identity, comfort and durability", 6),
        ("Effect on the landscape and culture: loss of traditional character, uniform concrete boxes, loss of crafts and zopons; tension between safety and identity", 4),
        ("Recommendations: seismic codes and guidelines for traditional buildings; retrofitting (timber/ RC bands, through-stones, corner reinforcement, light roof ties); training of zopons and masons; engineered RCC with traditional facades and proportions; hybrid systems; research and pilot houses; subsidies, inspection and awareness", 8)],
       """Views:
1. The recent earthquakes (Mongar, 21 September 2009, M6.1, and the Sikkim earthquake of 18 September 2011, M6.9) damaged thousands of rural houses. Most damage was to non-engineered, owner- or artisan-built stone masonry and rammed earth houses: poorly bonded rubble walls without through-stones, weak mud mortar, no horizontal bands, poor corner connections, heavy roofs and floors not tied to the walls, large openings near corners and ageing, poorly maintained buildings. The problem is often the workmanship and detailing, not the traditional system itself.
2. A shift to R.C.C frames is safe only if they are designed and built properly. Poorly built R.C.C buildings (weak concrete, soft storeys, poor detailing) can be more dangerous than masonry. R.C.C is also costly, depends on imported cement and steel, has high embodied energy and, if done without care, produces anonymous concrete boxes. Single-floor light frame houses are safer, but use more land and may not suit the cold climate or the traditional way of life.
3. If people abandon traditional construction, Bhutan will lose the unique character of its villages and the skills of its zopons and masons, which are part of its cultural identity and of Gross National Happiness.
Recommendations:
1. Prepare and enforce simple seismic guidelines for traditional stone and rammed earth houses (horizontal timber or R.C bands at plinth, lintel and roof levels, through-stones, corner stitching, limits on openings and height, light roofs tied to the walls).
2. Retrofit existing traditional buildings and repair damaged ones with these measures.
3. Train zopons, masons and carpenters and certify them; give engineers training on traditional systems.
4. Where R.C.C is used, require engineering design and inspection and keep the traditional appearance (proportions, rabsel, roof, colours).
5. Develop and test hybrid systems (confined masonry, timber-laced masonry) and pilot houses; give subsidies and awareness programmes so that safe construction is affordable."""),
    it("2. For a country that values and promotes culture as one of the guiding principles of development, how would you recommend continuing to promote traditional Bhutanese construction techniques and local materials in light of the earthquake risks in Bhutan?", 25,
       [("Improve traditional techniques: earthquake-resistant rammed earth and stone masonry details - bands/ ring beams, through-stones, corner reinforcement, buttressing, limited height and openings, good mortar (cement-stabilised earth), light roofs tied down; timber-laced/ confined masonry", 9),
        ("Policy and regulation: include traditional systems in building codes with engineered guidance; incentives, subsidies and timber/ material supply; quality control and inspection; use in public buildings as models", 6),
        ("Skills, research and awareness: train and certify zopons and masons, research with CST/ engineering colleges and international partners, testing, documentation, demonstration houses, awareness campaigns", 6),
        ("Cultural argument: local materials are low-carbon, climate-suited and part of identity and GNH; keeping crafts alive; with sketches/ examples", 4)],
       """Recommendations:
1. Make traditional techniques safer rather than abandon them: develop earthquake-resistant details for rammed earth and stone masonry - timber or reinforced concrete bands at plinth, sill, lintel and roof levels; through-stones and good bonding; corner and junction reinforcement (timber or steel stitches); limits on wall height, length and openings; stabilised earth and better mortar; buttresses; light roofs and floors properly tied to the walls; timber-laced or confined masonry.
2. Put them into the rules: include traditional construction in the national building codes and guidelines with simple, engineered design guidance, so that a well-built traditional house is approved and supported.
3. Train people: train and certify zopons, masons and carpenters in the improved methods; include traditional construction in the courses of engineering and architecture colleges.
4. Research and demonstration: test rammed earth and stone walls with research institutions and international partners, document traditional knowledge, and build demonstration houses and public buildings (schools, offices, lhakhangs) as models.
5. Incentives and supply: give subsidies, soft loans and timber allotments for safe traditional houses and make good materials (stabilisers, treated timber) available.
6. Awareness: show communities that well-built traditional houses performed better than poor ones, and explain the cultural and environmental value.
Why: local materials are low-carbon, cheap, suited to the cold climate and available in villages; traditional construction keeps crafts alive and keeps Bhutan's unique cultural landscape, which supports tourism and Gross National Happiness."""),
], issues=EQ)
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. Describe how you would approach this project to meet the client's objectives.", 10,
       [("Brief and client study: needs of the family now and in future (two independent units, rentable unit, guest room, bedrooms for parents and each child, outdoor play, parking, garden); budget, mortgage and phasing", 4),
        ("Site analysis: slope (plot 50 m above the highway), access way, orientation and sun path, views, wind, soil, drainage, utilities, vegetation; Thimphu rules (setbacks, coverage, height, traditional architecture guidelines)", 4),
        ("Process: zoning and options, discussion with the client, approvals, design development, cost control", 2)],
       """Approach:
1. Brief: meet the family to understand their needs now and in future - two independent, equal units that the children can later inherit; one unit for the family and one to rent; bedrooms for the parents and each child plus a guest room; creative outdoor spaces for the children; parking and gardening; budget and mortgage.
2. Site study: survey the 50 m x 25 m plot - contours and slope (it is 50 m above the highway), the existing access way, orientation and sun path, views over the Thimphu valley, winds, soil and drainage, existing trees and services (water, power, sewer).
3. Rules: check the Thimphu structure plan and development control regulations for setbacks, site coverage, height and number of floors, and the traditional architecture guidelines.
4. Design process: prepare zoning diagrams and two or three options, discuss them with the client, then develop the chosen scheme, estimate costs and obtain approval."""),
    it("2. Propose design concepts and describe why you have arrived at them.", 15,
       [("Concept for the duplex: two mirror-image or side-by-side units with separate entrances, privacy and equal value; each unit can be inherited; sound separation", 4),
        ("Planning concept: house placed along the contours, long axis east-west, living rooms and bedrooms facing south for sun and views; guest room with its own bath near the entrance; flexible spaces", 4),
        ("Outdoor concept: terraced landscape - play terrace, lawn, kitchen garden, sitting areas; safe from parking and the slope; parking near the access way", 4),
        ("Sustainability and identity: passive solar design, local materials, rainwater harvesting, traditional Bhutanese architectural character; reasons linked to the brief", 3)],
       """Concepts and reasons:
1. Two equal, independent units: a side-by-side (semi-detached) duplex with a shared central wall, each unit with its own entrance, parking and garden, so that the rented unit gives privacy to both households now and each child can inherit an equal house later. A sound-insulated party wall separates them.
2. Working with the slope: the building is placed along the contours on a cut-and-fill terrace near the access way to limit excavation; the plot is stepped into terraces, which also suits Bhutanese hillside tradition.
3. Orientation: long axis east-west, so living rooms, the children's rooms and the master bedroom face south for winter sun and valley views; kitchen, stairs and bathrooms are on the north side as a buffer.
4. Planning of each unit: ground floor - entrance, living-dining, kitchen, guest room with a bathroom near the entrance so guests are independent; first floor - master bedroom with bathroom, two children's bedrooms, a family bathroom and a small study.
5. Outdoor spaces: terraced gardens - a safe lawn and play terrace for the children, a kitchen garden on a sunny terrace, a sitting deck, and paths that link the terraces; parking at the top of the access way, away from the play areas.
6. Sustainability and identity: passive solar design (rabsel facing south), thick insulated walls, local stone and timber, rainwater harvesting and solar water heating, in a traditional Bhutanese form that meets the guidelines."""),
    it("3. Provide basic schematic design drawings: site layout with the necessary landscaping details, floor plans, elevations and sections. Do not forget to indicate the north direction.", 25,
       [("Site layout: plot 50 m x 25 m with boundaries, setbacks, access way from the highway, contours/ terraces, both units, separate parking for each unit, play area, gardens, paths, trees, north point and scale", 8),
        ("Floor plans of both units: ground and first floors with living, dining, kitchen, guest room, master bedroom and two children's bedrooms, bathrooms, stairs, separate entrances; labels and approximate dimensions", 8),
        ("Elevations: at least two (south and one side) in Bhutanese style - rabsel, windows, roof, cornice", 5),
        ("Sections: at least one through the slope and building showing floor levels, roof/ attic, cut and fill, terraces; clarity, labels and scale", 4)],
       """Drawings expected (freehand to an approximate scale, with a north point on the site plan and plans):
1. Site layout (about 1:200): the 50 m x 25 m plot with setbacks; the access way from the highway entering on one side; the duplex placed on a terrace along the contours with the long side facing south; separate parking (two cars each) and entrances for the two units; terraced lawns and play area with a sandpit or swings, kitchen gardens, paths, steps, retaining walls, trees and a rainwater tank; north point and contours.
2. Floor plans (about 1:100): for each unit, ground floor - entrance porch, living-dining facing south, kitchen and store to the north, guest room with bathroom, stair; first floor - master bedroom with bathroom, daughter's and son's bedrooms, family bathroom, small study or family lounge; the party wall between the units; room names and dimensions.
3. Elevations (about 1:100): the south elevation showing both units, rabsel and windows, cornice and raised roof in Bhutanese style; one side elevation showing the slope.
4. Section (about 1:100): through the slope and one unit, showing the terraces, cut and fill, retaining walls, floor levels, the attic under the roof and the south sun angles.
(Marks for clear, labelled, consistent drawings that meet the brief.)"""),
], issues=DES)
PATTERN = STANDARD
