"""ME Technical Paper III (Subject Specialisation Paper), Mining, BCSE 2013 - real paper (exam held 14 October 2013; PDF
sent by the founder). Re-laid to the 2025 Mining layout (the latest): 30 MCQs, five short answers x 5 (2013: four - one
new short answer added for the layout, marked new: S5 secondary blasting), two case options x 45 (2013: 50 each).
Case I (printed 15/10/10/10/5): Q1 (mine-lease formalities under the MMMA 1995 and MMMR) and Q3 (ideal dump yard with
dumping design) repeat the live 2022 Case I Q1 and Q3 (the 2022 case re-uses this 2013 quarry), so they are left out; the
remaining Q2 (plan layout, cross-section and working plan), Q4 (machinery for 3000 MT/day and life of the quarry) and Q5
(overburden and stripping ratio), printed 10/10/5 = 25, are re-marked 18/18/9 = 45 and renumbered 1-3.
Case II (printed 10/10/10/10/5/5): Q1 (systematic working order till excavation) repeats the live 2021 Case II Q3 ('What
are various activity you need to carry before you actually start excavation of the material/mineral?'); Q4 (restoration/
reclamation plan after the lease) repeats the live 2018 Case II Q6 ('How will you plan for the restoration of the plant and
mining area after the project life is over?'); Q6 (what OHS is, its importance, and how to ensure it) repeats the live 2018
Case II Q5 ('What is OHS and why is it important in mining as well as in cement plants?'). They are left out; the remaining
Q2 (winning method and machines with cycle time), Q3 (environment-friendly operation, dust and noise complaint) and Q5
(problems and solutions), printed 10/10/5 = 25, are re-marked 18/18/9 = 45 and renumbered 1-3. The Case II text ('Consider
the same quarry in case 1') now repeats the Case I quarry details so it stands alone.
Repeats (already in the bank; recorded as 2013 appearances, not loaded again and not padded, so Part I has 22 MCQs and
Part II has 3 real short answers + 1 new for the layout): MCQ 3 (machinery best suited for mining in Bhutan - back-hoe =
live 2022 'In Bhutan, which one of the following machines is mostly used to excavate material from mines/quarries?');
MCQ 9 (softest mineral, talc = live 2023 'Which one of the following is softest mineral?'); MCQ 10 (streak = live 2022, same
stem and options); MCQ 12 (coal seam under 100 m overburden = live 2022, same); MCQ 14 (ultimate pit slope = live 2023/2025
'Ultimate Pit slope is the angle made by the imaginary line joining the'); MCQ 23 (dumper trips in 8 hours = live 2022,
same); MCQ 27 (not part of production drilling - circular = live 2022 'not a drilling method to drill blast hole', same
options); MCQ 29 (not a rock - gypsum = live 2022, same); short answer 4 (why shallow minerals are mined opencast = live
2020 short answer 'What are some of the advantages of doing open cast mining?'); Case I Q1 and Q3; Case II Q1, Q4 and Q6.
Kept although similar: MCQ 2 (first step after a fuse-blasting misfire - the live 2021 short answer asks how misfires are
treated; the live MCQ on misfires is a new (Claude) item); MCQ 6 (specific gravity of quartz - the live 2018 MCQ asks
quartzite, other options); short answer 1 (geometry of a blast hole - the only similar live items, burden/spacing/
stemming terms and the 76 mm blast-hole calculation, are new (Claude) short answers); short answer 3 (disadvantages of
surface mining - the live 2020 short answer asks advantages; the live 2018 Case I Q1 asks advantages and disadvantages of a
surface quarry in a case); Case I Q2 (plan and section with 5 m benches - the live 2022 Case I Q2 asks for an FMFS-type
operating plan for ballast); Case II Q2 and Q3 (live items ask mining method, machines, or environmental impacts in other
settings).
Replaced by new MCQs (marked new): 1 (check dam - (a) is the definition but (b) and (c) are also used loosely in mines, so
'All of the above' is defensible); 11 (machine for a large sand deposit - bucket-wheel excavator (textbook) and back-hoe/
loader (Bhutan practice) both defensible); 13 (statements on Rishore, underground mines and Khothakpa gypsum mine - could not
be confirmed for 2013 or now); 17 (underground mining 'all of the above' - (b) and (c) are arguable, block caving is about a
century old); 18 (ANFO - classed as a secondary explosive in some texts and a tertiary explosive/ blasting agent in others);
21 (royalty Nu 2.20 and mineral rent Nu 0.55 on construction materials - out of date, rates and policy have changed since
the Mineral Development Policy 2017); 22 (shallow deposit at a summit - 'open pit' and 'benching' both defensible); 25 (MMMR
2002 slope limit in soft ground) and 26 (MMMR haul-road gradient) - the figures could not be confirmed in the MMMR 2002 text
and the MMMR 2002 was repealed by the Mines and Minerals Management Regulations 2022 (InforMEA, 'Mines and Minerals
Management Regulations 2022', https://www.informea.org/en/content/legislation/mines-and-minerals-management-regulations-2022);
30 (definition of stripping ratio - volume:tonne, volume:volume and tonne:tonne are all in use).
MCQ 24 quotes Section 116 of the MMMR 2002 (now repealed); the key (detonators are sensitive, so keeping them in their
container until use reduces accidents) is general explosives safety, so it is kept. MCQ 2 key: keep everyone away from a
misfired fuse shot for the waiting period (30 minutes is the usual rule for safety-fuse misfires) - the general principle
is certain, the exact time in Bhutan's current rules is not.
Case answers assume quartzite specific gravity 2.7 (as in the 2018 module), swell factor 1.5, 300 working days a year and
the machine data stated; other stated assumptions are accepted. Printed wording fixed: MCQ 8 '450' -> 45°, MCQ 24
'Decorators' -> detonators, 'wining' -> winning. No figures in this paper (the drawing questions are answered in words).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Mining): BCSE 2013, batch 1"
GROUP_TAG = "mining2013"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "mining"
ADDS_TO_PAPER = True  # 2025 is the latest Mining paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2013 Main Examination, Technical Paper III, Mining", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Mining"
ASSUME = "No density, swell or machine data are given: the model answer states its assumptions (quartzite SG 2.7, swell factor 1.5) - other stated, reasonable assumptions are accepted."

MCQ = r"""[
{"n": 1, "stem": "Which of the following is correct?", "opts": ["Check dam is a small dam constructed across a minor channel, swale or a ditch to reduce the flow of water and control soil erosion", "Check dam is the wall constructed in the mine to arrest the loose material from rolling down the slope", "Check dam is used to retain the overburden waste dumped in the dump yard", "All of the above"]},
{"n": 2, "stem": "Suppose you are an engineer in a mine. When there is a misfire occurring out of fuse blasting, the first step you will do is:", "opts": ["Make sure no person enters the place of blasting for 30 minutes", "Inform the mines manager", "As an engineer, immediately inspect the site and verify the situation", "Fire a relieving hole immediately"]},
{"n": 4, "stem": "Amongst the many methods of winning materials in surface mining, the one commonly used in Bhutan is:", "opts": ["Manual mining", "Drilling and blasting", "Sluicing", "Placer mining"]},
{"n": 5, "stem": "The term ‘lead distance’ in mining is best defined by:", "opts": ["It is the one sided distance travelled by dumper in the process of dumping ore body from working face to the processing plant/stack yard", "It is the to-and-fro distance travelled by dumper in the process of dumping ore body from working face to the processing plant/stack yard", "It is the distance travelled by the dumper in a day", "It is the distance between mine and the office for an engineer to travel"]},
{"n": 6, "stem": "The specific gravity of quartz mineral is about:", "opts": ["1.7", "2.0", "2.75", "4.9"]},
{"n": 7, "stem": "The selection of method of mining is dependent on number of factors. Which one of the following is the least important factor?", "opts": ["Depth of the ore body", "Shape and dimension of the ore body", "Topography and the environment", "Market"]},
{"n": 8, "stem": "The ultimate slope angle in an opencast mine is designed to be 45°. The reason for this is:", "opts": ["Stability of the slope", "To get maximum recovery of mineral", "It is mandated by mining Act and its regulations", "None of the above"]},
{"n": 11, "stem": "Suppose you have explored massive deposit of sand at Trongsa and got a contract to supply huge quantity of sand to the major hydropower projects of the country. You have the following machineries available with you. Which machine will you choose to deploy to extract the sand efficiently?", "opts": ["Back-hoe Shovel", "Bull dozer", "Bucket wheel excavator", "Loader"]},
{"n": 13, "stem": "Which of the following statement is correct?", "opts": ["Dragline is used in Rishore coal mine", "There is not a single underground mine in Bhutan", "Surface miner is used in Khotakpa Gypsum Mine", "Limestone is the raw material for ferrosilicon plant"]},
{"n": 15, "stem": "The mine plan showing details of the mine workings and every surface features will be the best if prepared in scale:", "opts": ["1: 1000", "1: 5000", "1:10000", "1:50000"]},
{"n": 16, "stem": "The bench height of the mine will depend on:", "opts": ["Physical characteristics of the deposit", "The degree of selectivity required in separating the ore and the waste with loading equipment", "Climatic condition", "All of the above"]},
{"n": 17, "stem": "Which one of the following is true with regards to underground mining?", "opts": ["Bord-and-pillar is the oldest underground mining technique", "Longwall mining revolutionized the underground mining as it is safer, cost effective and manages large scale extraction", "Block-caving is the newer technique in the underground mining", "All of the above"]},
{"n": 18, "stem": "ANFO is:", "opts": ["A primary explosive", "A secondary explosive", "A tertiary explosive", "A detonator"]},
{"n": 19, "stem": "The following are all entrance to mine, except:", "opts": ["Shaft", "Abutment", "Adit", "Box cut"]},
{"n": 20, "stem": "Which of the following is not mining equipment?", "opts": ["Drill", "Tiller", "Conveyor", "Pump"]},
{"n": 21, "stem": "The government has established the Royalty and Mineral Rent payable for construction material very low comparing to other minerals, i.e Nu. 2.20 and Nu. 0.55 respectively as domestic rate. Which of the following could be the main reason?", "opts": ["There is not much profit from construction materials", "It is government policy to make available the construction materials at affordable price", "There are lots of stone quarries in the country and we can collect substantial revenue even though the Royalty and Mineral Rent is low", "None of the above"]},
{"n": 22, "stem": "A deposit at a shallow depth in a summit can be mined using:", "opts": ["Open pit method", "benching method", "Slicing method", "None of the above"]},
{"n": 24, "stem": "Section 116 of the Mines and Minerals Management Regulations, 2002 states “a detonator may only be taken out from its container when it is required for immediate use”. This is because:", "opts": ["Detonators are very sensitive to air and may not function properly if exposed to air for long", "Detonators exposed to air for long may self-ignite", "Detonators are very sensitive to ignition and such rules reduce the risk of accident", "The container of the detonator contains chemicals to keep it fresh and new"]},
{"n": 25, "stem": "As per the MMMR 2002, in opencast working in soft rocks such as alluvial soil, clay debris, gravel or similar ground, the sides shall be sloped at an angle not exceeding", "opts": ["45 degrees from the horizontal", "50 degrees from the horizontal", "55 degrees from the horizontal", "60 degrees from the horizontal"]},
{"n": 26, "stem": "The permissible gradient of road for trucks and dumpers in the mine is _____ except for small stretch where the gradient can be 1 in 10:", "opts": ["1 in 12", "1 in 14", "1 in 16", "1 in 18"]},
{"n": 28, "stem": "A dumper in a mine has a volumetric capacity of 270 cft. The specific gravity of the mineral is 2.4. Considering a void loss of 20% the weight of mineral it can carry is:", "opts": ["15.3 MT", "14.7 MT", "13.1 MT", "12.7 MT"]},
{"n": 30, "stem": "Stripping ratio is defined as a ratio of:", "opts": ["Volume of overburden removed to tonnage of mineral extracted", "Volume of overburden removed to volume of mineral extracted", "Tonnage of overburden removed to volume of mineral extracted", "Tonnage of overburden removed to tonnage of mineral extracted"]}
]"""

KEY = {
    2: ("a", "After a misfire the first duty is to keep everyone away from the site for the prescribed waiting period (usually at least 30 minutes for safety-fuse shots), because a hang-fire may still explode; only then is it inspected and dealt with."),
    4: ("b", "Most stone quarries and limestone/ dolomite mines in Bhutan break rock by drilling and blasting, then load it with excavators."),
    5: ("a", "Lead is the one-way haul distance from the working face to the plant or stack yard (the basis for haulage rates)."),
    6: ("c", "Quartz has a specific gravity of about 2.65, closest to 2.75 among the options."),
    7: ("d", "The mining method is chosen mainly from the deposit's depth, shape, size, ground conditions, topography and environment; the market affects whether, not how, to mine."),
    8: ("a", "The overall slope angle is limited mainly to keep the pit walls stable (safety)."),
    15: ("a", "A detailed working plan needs a large scale: 1:1000 shows mine workings and surface features best among these."),
    16: ("d", "Bench height depends on the physical character of the deposit, the selectivity needed between ore and waste, the size of loading equipment, production rate and climatic conditions."),
    19: ("b", "An abutment is a support (e.g. of a dam or bridge), not a mine entrance; shafts, adits and box cuts are entries."),
    20: ("b", "A tiller is a farm machine; drills, conveyors and pumps are used in mines."),
    24: ("c", "Detonators are very sensitive to heat, shock and friction, so they are kept in their container until needed to reduce the risk of accidental initiation."),
    28: ("b", "270 cft × 0.02832 = 7.65 m³; × 2.4 = 18.35 t; less 20% voids = 14.7 t."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "A small barrier of stones, logs or gabions built across a gully or drain in a quarry area to slow runoff and trap sediment is called a", ["Check dam", "Tailings dam", "Haul road berm", "Demarcation pillar"], "a",
            "A check dam is a small dam across a minor channel or ditch that reduces water velocity and controls erosion and silting."),
    new_mcq(2, T, "Which machine digs continuously with a rotating wheel of buckets and suits very large outputs of soft material such as sand, clay or lignite?", ["Dragline", "Bucket-wheel excavator", "Shearer", "Motor grader"], "b",
            "A bucket-wheel excavator is a continuous digging machine for soft, unconsolidated material at very high output."),
    new_mcq(3, T, "Which of the following statements about mining terms is correct?", ["Overburden is the waste material lying over a mineral deposit", "Ore is any rock whatever its value", "A berm is a vertical mine shaft", "Royalty is the cost of hiring mine machinery"], "a",
            "Overburden is the soil and rock covering the deposit that must be removed before the mineral can be worked."),
    new_mcq(4, T, "In room-and-pillar (bord-and-pillar) mining, the pillars of coal or ore left in place mainly serve to", ["support the roof", "store explosives", "carry the ventilation fans", "drain mine water"], "a",
            "Pillars are left to hold up the roof between the rooms (bords); they may be partly extracted later."),
    new_mcq(5, T, "In ANFO, the proportion of fuel oil mixed with ammonium nitrate is about", ["1% by weight", "6% by weight", "25% by weight", "50% by weight"], "b",
            "ANFO is about 94% ammonium nitrate and 6% fuel oil (oxygen balanced)."),
    new_mcq(6, T, "A royalty charged as a fixed amount for every tonne (or cubic metre) of mineral removed is called a", ["specific royalty", "ad valorem royalty", "profit-based royalty", "dead rent"], "a",
            "A specific (unit-based) royalty depends on quantity; an ad valorem royalty is a percentage of value."),
    new_mcq(7, T, "A hill-top deposit with little overburden is usually worked", ["from the top downwards in benches (hillside quarrying)", "by sinking a vertical shaft from the summit", "by longwall mining", "by block caving"], "a",
            "A summit deposit is opened from the top and worked downwards in benches, keeping the slopes stable and the roads short."),
    new_mcq(8, T, "Compared with a face in hard, competent rock, a quarry face in loose ground such as gravel, clay or debris should be cut", ["at a flatter slope", "at a steeper slope", "vertically", "with an overhang"], "a",
            "Loose, weak material has low shear strength, so it must stand at a flatter angle to stay stable."),
    new_mcq(9, T, "A haul road rises 5 m over a horizontal distance of 80 m. Its gradient is", ["1 in 8", "1 in 16", "1 in 40", "1 in 400"], "b",
            "Gradient = rise : run = 5 : 80 = 1 in 16 (about 6.25%)."),
    new_mcq(10, T, "A quarry has 400 000 m³ of overburden over 1 000 000 t of stone. The stripping ratio in cubic metres of overburden per tonne of stone is", ["0.04", "0.4", "2.5", "4.0"], "b",
            "400 000 / 1 000 000 = 0.4 m³ of overburden per tonne of stone."),
    saq(1, T, "Draw a diagram to explain the geometry of a blast hole.",
        [("Labelled section through a bench: bench height, crest, toe, free face, hole diameter, hole depth (bench height + sub-drilling), inclination", 2), ("Burden, spacing (plan), stemming, charge column, primer/ booster at the bottom, sub-drilling", 2), ("Typical ratios: burden 25-40 × diameter; spacing 1-1.5 × burden; stemming 0.7-1 × burden; sub-drill 0.2-0.3 × burden; bench height 2-4 × burden", 1)],
        """Diagram (a vertical section through a bench, and a plan of the holes) labelled with:
- Bench: crest (top edge), toe (bottom edge), free face, bench height (H), bench floor.
- Blast hole: diameter (D), vertical or inclined (often 10-20° from vertical, parallel to the face), drilled to the bench height plus sub-drilling, so hole depth L = H + J.
- Burden (B): distance from the hole to the free face (or between rows), measured at right angles to the face.
- Spacing (S): distance between neighbouring holes in a row (shown in the plan).
- Sub-drilling (J): extra depth below the floor level to break the toe and leave a level floor.
- Charge column: explosive in the lower part of the hole, with the primer/booster and detonator near the bottom.
- Stemming (T): inert material (drill cuttings or crushed stone) filling the top of the hole to confine the gases and prevent fly rock and air blast.
Typical relationships used in design: B = 25-40 D; S = 1.0-1.5 B (staggered pattern common); T = 0.7-1.0 B; J = 0.2-0.3 B; H at least 2-4 B; charge length = L - T. These dimensions control fragmentation, throw, back-break, toe formation and fly rock."""),
    saq(2, T, "What are the factors affecting blasting in mining?",
        [("Rock mass factors: strength/ hardness, density, elasticity, joints, bedding, faults and their orientation, water in the ground", 1.5), ("Explosive factors: type, density, velocity of detonation, energy, water resistance; priming and initiation system", 1.5), ("Blast design factors: hole diameter, depth, inclination, burden, spacing, stemming, sub-drilling, bench height, number of free faces, pattern, delay timing/ firing sequence, powder factor, drilling accuracy; environmental limits (vibration, fly rock, nearby structures)", 2)],
        """Blasting results (fragmentation, throw, back-break, vibration, fly rock) depend on three groups of factors:
1. Rock (geological) factors - strength, hardness and density of the rock; its elasticity and abrasiveness; discontinuities - joints, bedding planes, faults, cavities - and their spacing and orientation relative to the face; weathering; presence of water in the ground and in the holes.
2. Explosive factors - type of explosive (ANFO, emulsion, slurry, gelatine), its density, velocity of detonation, energy and gas volume, water resistance and sensitivity; quality of priming (primer/booster) and the initiation system (safety fuse, electric, detonating cord, shock tube).
3. Blast design and operational factors - hole diameter, depth and inclination; bench height; burden and spacing and the drilling pattern (square or staggered); stemming length and material; sub-drilling; number of free faces; charge per hole and per delay; delay interval and firing sequence; powder factor; accuracy of drilling and charging; and site limits such as nearby houses, roads and structures (vibration, air blast and fly-rock control)."""),
    saq(3, T, "Write at least 5 disadvantages of surface mining.",
        [("Five or more valid disadvantages, 1 mark each: large land disturbance/ deforestation and loss of habitat; landscape scars; dust, noise, vibration and fly rock; overburden dumps, erosion, landslides and siltation/ pollution of streams; loss of topsoil and farmland; weather-dependent (monsoon); uneconomic at depth (high stripping ratio); high reclamation cost; community impacts", 5)],
        """1. It disturbs a large area of land: forests, vegetation and topsoil are removed and wildlife habitat is lost.
2. It leaves visible scars on the landscape (benches, pits, dumps) unless properly restored.
3. It produces dust, noise, ground vibration, air blast and fly rock that affect workers and nearby communities.
4. Large quantities of overburden must be removed and dumped; dumps and cut slopes can cause erosion, landslides and siltation and pollution of streams and rivers.
5. Agricultural land and water sources may be lost or damaged.
6. Operations depend on the weather - heavy monsoon rain stops work and causes slope failures.
7. It is economic only to a limited depth: as the pit deepens the stripping ratio and cost rise sharply.
8. Reclamation and restoration are costly and must be planned and funded (environmental restoration bond).
9. It may displace people or affect their livelihoods, causing social conflict."""),
    dict(saq(5, T, """Large boulders produced by a primary blast often cannot be handled by the loading equipment or crusher. Answer the following.
a) What is secondary breaking (secondary blasting), and why is it needed? (1 mark)
b) Describe the two explosive methods of secondary blasting, with one drawback of each. (2 marks)
c) Describe one non-explosive method and give two ways of reducing the need for secondary breaking. (2 marks)""",
        [("a) Breaking oversize boulders (and toes) left by the primary blast so that they fit the loader/ crusher and are safe to handle", 1), ("b) Pop (block-hole) shooting - small hole drilled into the boulder, small charge, stemmed; plaster (mud-cap) shooting - charge placed on the boulder and covered with clay; drawbacks: drilling cost/ fly rock for pop shooting; much more explosive, loud air blast and noise for plaster shooting", 2), ("c) Hydraulic rock breaker (hammer) on an excavator, drop ball, expansive grout; reduce oversize by better primary blast design (correct burden/ spacing, smaller hole spacing, sub-drilling, delays, suitable powder factor) and accurate drilling", 2)],
        """a) Secondary breaking (secondary blasting) is the breaking of oversize boulders, and sometimes toes, left after the primary blast. It is needed because large blocks cannot be loaded by the excavator, carried safely by trucks or accepted by the crusher opening, and they slow production.
b) Pop (block-hole) shooting: a short hole is drilled into the boulder (with a jackhammer), charged with a small amount of explosive, stemmed and fired; it uses little explosive but needs drilling and can throw fly rock. Plaster (mud-cap) shooting: the charge is placed on the surface of the boulder, covered with clay or mud and fired; no drilling is needed, but it uses several times more explosive and causes loud noise, air blast and fly rock, so it is avoided near houses.
c) Non-explosive method: a hydraulic rock breaker (hammer) fitted to an excavator breaks the boulder without explosives, with less noise and no fly rock (other methods: drop ball, expansive grout or hydraulic splitters). Ways to reduce secondary breaking: improve the primary blast design - correct burden and spacing for the rock, a suitable powder factor, adequate sub-drilling, good delay timing and stemming; drill holes accurately; and adapt the design to joints and hard bands."""), real=False, new=True),
]
DETAILS = """The site was assessed to be feasible for operation and has the following details.
- Mineable reserve of the quartzite deposit is 5 million MT.
- Average thickness of overburden is 10 m, distributed over an area of 300 m x 100 m.
- The site is accessible by a farm road up to its base; an additional access road of 1 km must be built to reach the top of the deposit.
- The proposed site is a gently sloping, protruding ridge with a dry depression on both sides."""
C1 = """Case I
Assume that you are a mining engineer working for Druk Satair Corporation Limited. The company intends to operate a stone quarry located at Kamichu, Wangdue. """ + DETAILS + """
You are assigned the work to process and prepare a preliminary plan. Explain your work based on the following questions."""
C2 = """Case II
A company intends to operate a quartzite stone quarry at Kamichu, Wangdue. """ + DETAILS + """
All the processing formalities of the quarry are complete and the work order to start operation of the quarry has been issued. The company has all the manpower and machinery ready to commence operation. You are appointed as the mines manager by the company and will have to start the operation of the new quarry. Answer the following questions related to the operation of the quarry."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, issues=[ASSUME], items=[
    it("1. Draw a plan layout and a cross-section, and explain the working plan (the height of the benches should be 5 m and the width no less than the height).", 18,
       [("Plan layout: lease boundary with demarcation pillars, 1 km access road (gradient about 1 in 16) to the top, benches/ working faces, haul roads and ramps, dump yards in the dry depressions, topsoil stockpile, garland drains, settling pond, crusher/ stockpile, magazine at a safe distance, site office, weighbridge, north arrow, scale, legend", 6), ("Cross-section: ridge profile with overburden 10 m on top, benches 5 m high and at least 5 m wide (e.g. 6-8 m working benches), bench face angle about 60-70°, overall slope about 45° or less, final pit limit", 6), ("Working plan explained: top-down development from the summit after removing topsoil and overburden; drilling and blasting, loading and haulage; bench advance sequence; drainage; safety berms; progressive reclamation of worked-out benches; year-wise plan", 6)],
       """Plan layout (drawn to scale, e.g. 1:1000, with north arrow, legend and contours): the lease boundary marked by demarcation pillars; the existing farm road up to the base and the new 1 km access road winding up the ridge (width about 7-8 m, gradient not steeper than about 1 in 16, with drains and passing places) to the top of the deposit; the quarry area on the ridge top with the working benches and ramps; overburden dumps in the dry depressions on either side of the ridge, with toe walls/ check dams; a separate topsoil stockpile; garland drains around the quarry and dumps leading to settling ponds; the crusher and product stockpiles near the base; the explosives magazine well away from the working area and buildings; site office, workshop, store, first-aid room and weighbridge at the entrance.
Cross-section (through the ridge): the original ground profile with the 10 m overburden layer on top of the quartzite; benches 5 m high and at least 5 m wide (6-8 m working width, so the excavator and tippers can work safely), bench face angle about 60-70°, safety berms at the edge, and an overall slope of the final wall about 45° or less for stability; the floor of each bench graded slightly outwards for drainage; the final pit limit and the position of the dumps in the depressions.
Working plan: (1) clear vegetation in stages and store the topsoil; (2) build the access road and drains; (3) remove the overburden from the top of the ridge with an excavator and dozer and place it in the designated dump; (4) develop the first bench at the summit and work top-down, opening each new bench only after the one above has advanced enough to keep the required bench width; (5) drill and blast each bench with a planned pattern, load the broken rock by excavator into tippers and haul it to the crusher/ stockpile; (6) keep haul roads, berms and drains maintained; (7) reclaim worked-out upper benches progressively (backfill, topsoil, planting); (8) prepare year-wise development plans and update the mine plan regularly; observe all safety rules (blasting zone, warning signals, PPE)."""),
    it("2. You have Punatsangchhu I and II as the potential markets, which need a supply of at least 3000 MT of materials per day from your quarry. Explain the number and kind of machinery you are going to deploy to operate the quarry efficiently and supply the materials. How long do you need to operate the quarry approximately? Show your work. Make your own assumptions where necessary.", 18,
       [("Assumptions stated: SG 2.7, swell 1.5, 300 working days a year, one 8-h shift (7 effective hours), machine sizes", 3), ("Drilling and blasting: e.g. 76 mm crawler drill, burden 2.5 m x spacing 3 m x 5 m bench = 37.5 m³ = about 100 t per hole; about 30 holes and 165 m of drilling a day - 1 crawler drill + 1 standby with compressor; explosives about 0.3-0.4 kg/m³", 4), ("Loading: excavator 1.2 m³ bucket, fill 0.85, 25 s cycle, 75% efficiency - about 110 m³ loose = 200 t per hour = about 1400 t per shift; 3 excavators (one as reserve capacity)", 4), ("Haulage and support: about 188 loads of 16 t a day - number of tippers from cycle time (e.g. 9 in-pit tippers; more if delivering to the projects); dozer, wheel loader, rock breaker, water tanker, crusher/ screen if aggregate needed", 4), ("Life: 5,000,000 / 3000 = about 1667 working days; / 300 = about 5.6 years (about 6 years)", 3)],
       """Assumptions: quartzite SG 2.7 t/m³; swell factor 1.5 (loose density 1.8 t/m³); 300 working days a year; one 8-hour shift with 7 effective hours; 16 t tippers.
Daily output: 3000 t = 3000 / 2.7 = 1111 m³ in place = about 1667 m³ loose.
Drilling and blasting: crawler (wagon) drill with 76 mm holes; burden 2.5 m, spacing 3 m, bench 5 m, sub-drilling 0.5 m. Rock per hole = 2.5 x 3 x 5 = 37.5 m³ x 2.7 = about 100 t. Holes a day = 3000 / 100 = 30; drilling = 30 x 5.5 m = 165 m a day. At about 20-25 m per hour a crawler drill does this in one shift, so deploy 1 crawler drill with compressor plus 1 standby (or a few jackhammers for secondary and small work). Explosive at a powder factor of about 0.3-0.4 kg/m³ = about 330-450 kg a day (ANFO with cartridged emulsion primers, shock-tube or electric initiation).
Loading: hydraulic excavator with a 1.2 m³ bucket, fill factor 0.85, cycle 25 s, efficiency 75%: output = (3600 / 25) x 1.2 x 0.85 x 0.75 = about 110 m³ loose per hour = about 200 t per hour = about 1400 t per 7-hour shift. Excavators needed = 3000 / 1400 = 2.2, so deploy 3 excavators (the third gives margin for breakdowns), one fitted or kept with a rock breaker.
Haulage: loads a day = 3000 / 16 = about 188. For in-pit haulage to the crusher/ stockpile (cycle about 12 minutes, about 5 trips an hour, i.e. about 34 trips per tipper per shift) about 6 tippers are enough; deploy 9 (3 per excavator) to match the loaders. If the company itself delivers to the project sites (assume a 30 km round trip, about 80 minutes a cycle, 5 trips per tipper a day), about 38 tippers plus spares would be needed - usually the projects' contractors lift from the stockpile, served by 1-2 wheel loaders.
Support: 1 bulldozer (benches, roads, overburden, dump spreading); 1-2 wheel loaders (stockpile); 1 water tanker (dust suppression); a mobile crushing and screening plant (about 250-300 t per hour) if aggregate and sand are required; service vehicle, fuel bowser and workshop.
Life of the quarry: 5,000,000 t / 3000 t a day = about 1667 working days; / 300 days a year = about 5.6 years, i.e. about 6 years (less if the projects take more, more if demand falls)."""),
    it("3. Calculate the quantity of overburden and the stripping ratio.", 9,
       [("Overburden = 300 x 100 x 10 = 300,000 m³ (in place); about 390,000 m³ loose (swell about 1.3) to be dumped", 3), ("Mineral volume = 5,000,000 / 2.7 = about 1,851,850 m³", 2), ("Stripping ratio: 300,000 / 1,851,850 = about 0.16 : 1 (m³ : m³), or 300,000 / 5,000,000 = 0.06 m³ per tonne; low - favourable for opencast", 4)],
       """Overburden volume = area x thickness = 300 m x 100 m x 10 m = 300,000 m³ (bank, in place). After excavation it swells (assume about 30% for soil and weathered rock), so about 390,000 m³ loose must be dumped; at an assumed density of 2.0 t/m³ the overburden weighs about 600,000 t.
Mineral volume = 5,000,000 t / 2.7 t/m³ = about 1,851,850 m³.
Stripping ratio (overburden : mineral):
- by volume: 300,000 / 1,851,850 = about 0.16 : 1;
- in cubic metres per tonne: 300,000 / 5,000,000 = 0.06 m³ of overburden per tonne of quartzite (about 0.12 t per tonne by weight).
The ratio is very low, so the deposit is well suited to opencast quarrying."""),
])
Q += case(GROUP_TAG, 2, T, C2, issues=[ASSUME], items=[
    it("1. Explain the material winning method and the machines you are going to deploy to extract the materials. You may also include the machine cycle time and design the work accordingly. You can make your own assumptions if necessary.", 18,
       [("Method: opencast, top-down benching (5 m benches), drilling and blasting, loading by excavator, haulage by tippers to crusher/ stockpile; secondary breaking by rock breaker", 5), ("Machines: crawler drill + compressor, explosives, hydraulic excavators, tippers, dozer, wheel loader, rock breaker, water tanker, crusher", 4), ("Cycle time worked out: e.g. excavator 25 s cycle, about 9 passes (3.75 min) to fill a 16 t tipper; tipper cycle = load + haul + dump + return + spot (about 12 min); trips per hour and output per tipper", 5), ("Matching: excavator about 200 t/h, tipper about 78 t/h - about 3 tippers per excavator; numbers for 3000 t/day (3 excavators, 9 tippers)", 4)],
       """Winning method: opencast, top-down benching of the quartzite ridge with 5 m high benches at least 5 m wide. After topsoil and overburden removal, each bench is drilled and blasted (crawler drill, 76 mm holes, burden 2.5 m x spacing 3 m, ANFO with emulsion primers and non-electric delays); the broken rock is loaded by hydraulic excavators into tippers and hauled to the crusher or stockpile; oversize boulders are broken by a hydraulic rock breaker, not by plaster shooting.
Machines: 1 crawler drill with compressor (+1 standby); 3 hydraulic excavators (1.2 m³); tippers (16 t); 1 bulldozer; 1-2 wheel loaders at the stockpile; 1 rock breaker; 1 water tanker; crushing and screening plant if aggregate is required.
Cycle-time design (assumptions: SG 2.7, loose density 1.8 t/m³, haul 1 km to the crusher):
- Excavator: bucket load = 1.2 x 0.85 = 1.02 m³ loose = about 1.84 t; passes to fill a 16 t tipper = 16 / 1.84 = about 9; loading time = 9 x 25 s = about 3.75 min. Excavator output = (3600 / 25) x 1.02 x 0.75 x 1.8 = about 200 t per hour.
- Tipper cycle: spotting 0.5 min + loading 3.75 min + loaded haul 1 km (15 km/h) 4 min + dumping 1 min + empty return (20 km/h) 3 min = about 12.25 min, i.e. about 4.9 trips an hour = about 78 t per hour per tipper.
- Matching: tippers per excavator = 200 / 78 = about 2.6, so 3 tippers per excavator keep it busy.
- Production: target 3000 t in 7 effective hours = about 430 t per hour; excavators = 430 / 200 = 2.15, so 3 excavators with 9 tippers (3 each); drilling about 30 holes a day. Work is organised so that while one bench is being loaded, the next bench is drilled and charged, and blasting is done at a fixed time (e.g. at the lunch break) when everyone is clear."""),
    it("2. Bhutan is a country of GNH and environmental conservation is one of its underpinning principles. Explain how you are going to make the quarry operation environment-friendly and what plan you are going to implement. Assume there is a public complaint about dust generation and noise pollution. How are you going to address this? Use appropriate diagrams if necessary.", 18,
       [("Environment-friendly plan: follow the EC/ EMP conditions; clear vegetation in stages; save topsoil; stable dumps in the depressions with toe walls/ check dams; garland drains and settling ponds; protect streams; progressive reclamation and plantation; green belt; waste and oil management; monitoring and reporting", 6), ("Dust control: water sprinkling of haul roads, faces and stockpiles; wet drilling or dust collectors; water sprays/ enclosures at the crusher and transfer points; covered (tarpaulin) trucks, speed limits, paved road near houses; green belt; PPE for workers", 5), ("Noise and vibration control: controlled blasting (proper design, delays/ shock tube, limited charge per delay, good stemming), fixed daytime blasting with warning, rock breaker instead of plaster shooting, maintained machines with silencers, crusher enclosure, no night work near settlements, earth berms/ barriers", 4), ("Addressing the complaint: meet the community, explain measures, grievance system, monitor dust/ noise/ vibration and share results, comply with NEC standards, compensate damage", 3)],
       """Environment-friendly operation (Environmental Management Plan): work strictly within the lease area and the conditions of the environmental clearance; clear vegetation only as needed, in stages; strip and stockpile topsoil separately for later use; place overburden in the designated dry depressions in layers, compacted, with toe walls, gabion/ check dams and terraces, and revegetate them; build garland drains around the quarry and dumps leading to settling ponds so that silt does not reach streams or the river; keep oil, fuel and waste in bunded areas and dispose of them properly; plant a green belt along the boundary and road; reclaim worked-out benches progressively (backfill, topsoil, native plants); monitor air, water, noise and vibration and report to the authorities; keep the restoration bond and closure plan up to date. (Diagram: plan showing garland drain, settling pond, dumps with toe wall, green belt and sprinkler points.)
Dust control: regular water sprinkling of haul roads, working faces and stockpiles by a water tanker (more often in the dry season); wet drilling or drills with dust collectors; water sprays and enclosures at the crusher, screens and conveyor transfer points; tarpaulin covers on loaded trucks and speed limits; gravel or blacktop surfacing of the road near houses; wheel washing at the exit; a green belt of trees as a dust barrier; masks for workers.
Noise and vibration control: controlled blasting - correct burden, spacing and stemming, the minimum charge per delay, delay/ shock-tube initiation, no overcharging, muffling mats where needed; blasting only at fixed daytime hours with warning sirens and guards; a rock breaker instead of plaster shooting for boulders; well-maintained machines with silencers; enclosed or barrier-screened crusher; no night operation near settlements; earth bunds or berms as noise barriers.
Addressing the complaint: meet the affected households and local leaders promptly, listen and explain the measures; set up a grievance redress system and a contact person; monitor dust, noise and ground vibration at the nearest houses and share the results; keep levels within the National Environment Commission standards; repair or compensate any damage; and review the measures if complaints continue. This shows respect for the community and the GNH principle of conservation."""),
    it("3. What are the problems you are likely to face in operating the quarry? How will you overcome such problems?", 9,
       [("Problems (at least four): slope/ bench instability, rockfall and landslides in the monsoon; runoff and siltation; dust/ noise complaints; machine breakdowns and spare parts; shortage of skilled operators/ blasters; explosives supply and storage; water shortage on the ridge; accidents/ fly rock; market or payment delays; access road damage", 4.5), ("Solutions matched: proper bench design, scaling, drains; preventive maintenance and spares stock, standby machines; training and certified blasters; planned explosive orders and licensed magazine; water storage/ tanker; safety rules, PPE; stockpiling and contracts; road maintenance", 4.5)],
       """Likely problems and remedies:
- Bench and slope failure, rockfalls and landslides, especially in the monsoon - design benches and overall slopes correctly, scale loose rock after each blast, keep berms and drains, monitor cracks, stop work in heavy rain.
- Surface runoff, erosion and siltation of streams - garland drains, settling ponds, check dams, stable dumps, quick revegetation.
- Community complaints about dust, noise, vibration and fly rock - controlled blasting, water sprinkling, green belt, grievance system.
- Machine breakdowns and delays in spare parts - preventive maintenance schedules, a stock of critical spares, standby machines, a trained mechanic.
- Shortage of skilled operators, blasters and supervisors - recruit and train local youth, certified blasters, refresher training.
- Supply, transport and storage of explosives - plan orders in advance, a licensed magazine with proper records and security.
- Water shortage on the ridge for dust suppression and drilling - water tanker, storage tanks, rainwater harvesting.
- Accidents (falls, vehicle accidents, misfires) - safety rules, PPE, traffic plan, first aid and training.
- Market and payment risks (demand changes, delays by the projects) - written supply contracts, stockpiling, diversify buyers.
- Damage to the access road by heavy trucks - regular maintenance, drainage, load limits."""),
])
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 5, "marks_each": 5, "answer_any": None},
    {"title": "Section B: Case study (answer either Option I or Option II)", "type": "passage", "count": 2, "marks_each": 45, "answer_any": 1},
]
