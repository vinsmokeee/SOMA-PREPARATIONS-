"""ME Technical Paper III (Subject Specialisation Paper), Civil Engineering, BCSE 2010 - real paper (RCSC PDF with a text layer;
exam held 24 November 2010; the cover states 11 pages and all 11 are present). Questions were taken from the text layer and
checked against the page images (the text layer of the short answers and Case 2 is garbled; they were read from the images).
Standard pattern, same as the 2025 Civil Engineering paper (the latest): 30 MCQs, 4 short answers x 5, two 50-mark cases
(answer one).
Layout as printed: 30 MCQ x 1, 4 short answers x 5, Section B Question 1 or Question 2 x 50.
Re-layout: Case I (Question 1, building on a sloping site) keeps its printed parts a-i as nine questions with their printed
marks (2+3+3+3+3+3+20+3+10 = 50). Case II (Question 2, hydropower/ gravity dam) printed only 38 marks (a-f 2 each = 12; g(i)-(vi)
3+8+10+10+3+4 = 26); it is re-marked to 50: a-f 3 each (18) and g(i) 3, g(ii) 7, g(iii) 8, g(iv) 8, g(v) 3, g(vi) 3 (32). Each of
g(i)-(vi) is its own question and repeats the dam data. Short answers are one 5-mark question each, as printed.
Repeats (already live for Civil Engineering; recorded as 2010 appearances, NOT loaded and not padded): MCQ 5 (combined footing
is adopted when = live 2023 MCQ 'A combine footing is adopted when', same stem and options); MCQ 24 (target mean strength =
characteristic strength + 1.65 x standard deviation = live 2021 MCQ 'The target mean strength fcm for concrete mix design
obtained from the characteristic strength fck and standard deviation ...'). Part I therefore has 28 MCQs here.
Kept although similar to a live item: MCQ 22 (which principle prevents accumulation of errors: whole to part) is the reverse of
the live 2022 MCQ (why 'whole to part' is recommended); MCQ 13 (camber for drainage, MCQ) differs from the live short-answer
part 'Why are cambers provided in roads? Give three reasons'; Case I g (square isolated footing, 1000 kN, Mz 100, Mx 110 kNm,
450 mm column, Fe 415) differs in data and asks from the live isolated-footing cases (RoID Mongar 300 mm column axial only; six-
storey redesign 2500 kN, Mz 100, Mx 120, 600 mm column, Fe 500); Case II (hydropower assessment and a 75 m gravity dam: FOS,
reactions, base pressure, sliding, seepage) differs from the live 2013 hydropower case (PFR/ DPR/ CDM, cracks, stresses at heel
and toe of a different dam).
Replaced by new MCQs of the same kind (marked new): 1 (dead dog on a bridge: dead load, live load or none - a trick question
with no agreed answer) -> N1; 10 (frames cast monolithically: 'portal' and 'redundant (rigid)' both defensible) -> N2; 12 (main
advantage of steel members: a, b, c and 'all of the above' all defensible) -> N3; 17 (pH after adding bleaching powder: sources
disagree - hypochlorite raises pH, chlorine release lowers it) -> N4; 28 (structures across a canal: cross drainage, cross
regulators and communication works are all built across canals - ambiguous) -> N5.
Fixes (typing): MCQ 3 'Expect ratio' -> 'Aspect ratio'; MCQ 16 'Breaking distance' -> 'Braking distance'; MCQ 27
'g=9.8m/s' -> 'g = 9.8 m/s2'; short answer 1 'cross-section 400 mm2' -> '400 mm x 400 mm' (as in the figure); 'casted' kept.
Case I g: the paper prints 'tau_c = 0.25 f ck' - read as 0.25 x sqrt(fck) (IS 456 punching shear), stated in the question.
Figures (cropped from the paper): short answer 1 column cross-section (tech3-civil-2010-column.png, page 7); short answer 2
girder lifting - front elevation, end elevation, plan (tech3-civil-2010-girder.png, page 7); Case II g dam cross-section
(tech3-civil-2010-dam.png, page 10; labels read: top width 10 m, 15 m vertical upper part, 60 m sloping part, headwater 70 m,
tailwater 5 m, base 60 m, O at the heel, Rx, Ry, x).
FLAGGED for a civil engineer: MCQ 3 (key 'length/ width not more than 3' from IS 4326); MCQ 10 replaced; short answer 2 (answer
4.85 m assumes the cable points on the beam and on the girder are both 5 m apart, as drawn); Case I g (design simplified: maximum
corner pressure used over the whole footing - conservative); Case I i (septic tank: 80% of supply as sewage, 24 h detention,
1-year desludging assumed); Case II g (tailwater wedge on the downstream face included; uplift full, no drains).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Civil Engineering): BCSE 2010, batch 1"
GROUP_TAG = "civil2010"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "civil-engineering"
ADDS_TO_PAPER = True  # 2025 is the latest Civil Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2010 Main Examination, Technical Paper III, Civil Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Civil Engineering"

_M = [
    (1, "The load of dead body of a dog lying in the middle of a bridge is", ["Dead load", "Live load", "Design load", "None of the above"]),
    (2, "The bearing capacity of a water logged soil can be improved by", ["Draining the soil", "Compacting the soil", "Grouting", "Increasing the depth of the foundation"]),
    (3, "Aspect ratio of building plan in seismic resistant design should be", ["Less than two", "Less than or equal to three", "Greater than three", "Equal to one"]),
    (4, "Bearing capacity of soil depends on", ["Kind of load", "Size of the footing", "The nature of load", "All of the above"]),
    (5, "A combine footing is adopted when", ["Number of columns is two and they are spaced close to each other", "Number of columns is two and they are spaced far apart", "Number of columns is more than two and they are spaced far apart", "There is only one column"]),
    (6, "The longitudinal shearing stresses acting on the surface between the steel and concrete are called", ["Compressive stresses", "Tensile stresses", "Bond stresses", "Shear stresses"]),
    (7, "Steel is preferred as reinforcing materials in concrete because", ["It is easily available", "It is the cheapest and good in strength", "The coefficient of thermal expansion of steel and concrete is almost same", "It forms a good bond"]),
    (8, "A reinforced concrete beam is designed for the limit states of collapse in flexure and shear, which of the following limit states of serviceability have to be checked", ["Deflection", "Cracking", "Durability", "Deflection and cracking"]),
    (9, "In a cantilever beam, tensile reinforcement is provided", ["On the bottom of the beam", "In the middle of the beam", "On the top and bottom of the beam", "On the top of the beam"]),
    (10, "The structural frames which are casted monolithically are known as", ["Redundant frames", "Portal frames", "Pre stressed frames", "Intermediate frames"]),
    (11, "Bleeding in concrete can be reduced by using", ["Lesser water", "Finer sand", "Adding finely ground inert materials", "All of the above"]),
    (12, "The main advantage of steel member is that", ["It has high strength and long life", "It can be replaced easily", "It is watertight and gas leak proof", "All of the above"]),
    (13, "Camber in road is provided for", ["Counteracting the centrifugal force", "Effective drainage", "Having proper sight distance", "All of the above"]),
    (14, "Abrasion test is conducted to find", ["Toughness of aggregates", "Hardness of aggregates", "Durability of aggregates", "Strength of aggregates"]),
    (15, "To transfer wheel load at expansion joints from one slab to the other", ["Tie bars are used", "Dowel bars are used", "Hanger bars are used", "Bitumen fillers are used"]),
    (16, "In a hilly road like ours, minimum sight distance required is", ["Stopping sight distance", "Passing sight distance", "Braking distance", "All of the above"]),
    (17, "When bleaching powder is added to water its pH value", ["Increases", "Decreases", "Remains unaffected", "Increases or decreases depending on the characteristics of water"]),
    (18, "Disinfection of swimming pool water is usually done by", ["Alum", "Ultraviolet rays", "Chlorine", "Ozone"]),
    (19, "The salinity of water can be reduced by", ["Filtration", "Flocculation and sedimentation", "Reverse osmosis", "All of the above"]),
    (20, "The waste water from the bathrooms, kitchen, etc. is called", ["Sullage", "Refuse", "Sewage", "Garbage"]),
    (21, "Scale on which three dimensions can be measured is known as", ["Plain scale", "Diagonal scale", "Chord scale", "Vernier scale"]),
    (22, "Principle of surveying followed to prevent accumulation of errors is", ["To work from whole to the part", "To work from part to whole", "To work from part to part", "All of the above"]),
    (23, "The two or three point problems are methods of", ["Orientation", "Resection", "Traversing", "(a) and (b)"]),
    (24, "In a design mix concrete, the target mean strength of concrete should be at least equal to", ["Characteristic strength plus 1.65 times standard deviation", "Characteristic strength plus 1.5 times standard deviation", "Characteristic strength plus 1.7 times standard deviation", "None of the above"]),
    (25, "Which of the following is an activity", ["Concrete cured", "Wall plastered", "Excavation for foundation", "All of the above"]),
    (26, "The most serious type of water loss from a canal is", ["Evaporation", "Absorption", "Percolation", "All of the above"]),
    (27, "A ball of mass 10 kilogram is dropped from a height of 10 meter on to the cantilever beam. The energy is totally converted into kinetic energy. The velocity of the ball at the instant of hitting the cantilever beam is (Take g = 9.8 m/s2)", ["14 m/s", "14.5 m/s", "15 m/s", "None of the above"]),
    (28, "Hydraulic structures constructed across a canal are called", ["Cross drainage", "Cross communication works", "Regulatory works", "All of the above"]),
    (29, "If Ec and Es are the modulus of elasticity of concrete and steel respectively, then the modular ratio can be calculated by", ["Ec/Es", "Es/Ec", "4Ec/Es", "4Es/Ec"]),
    (30, "Although the compressive strength of concrete cube tested in the laboratory is 26 MPa, yet the strength used for the structural design is much less than the above because of", ["Statistical variation of strength of concrete cube", "Size effect", "Partial safety factor for the material", "All of the above"]),
]
import json as _json
MCQ = _json.dumps([{"n": n, "stem": s, "opts": o} for n, s, o in _M])
KEY = {
    2: ("a", "Draining a waterlogged soil lowers the pore water pressure and raises the effective stress, so its shear strength and bearing capacity increase."),
    3: ("b", "IS 4326 and good seismic practice: a building plan should be simple and compact, with length not more than about three times the width."),
    4: ("d", "Bearing capacity depends on the soil and also on the size, shape and depth of the footing and on the type and nature of loading (inclination, eccentricity, rate)."),
    6: ("c", "Bond stress is the longitudinal shear stress along the surface between the reinforcing bar and the surrounding concrete."),
    7: ("c", "Steel and concrete have almost the same coefficient of thermal expansion (about 12 x 10^-6 per degree C), so temperature changes do not break the bond between them."),
    8: ("d", "IS 456 requires checks of the serviceability limit states of deflection and cracking after design for collapse."),
    9: ("d", "A cantilever bends with hogging moment, so tension is at the top and the main reinforcement is placed near the top face."),
    11: ("d", "Bleeding is reduced by a lower water content, finer sand (more fines), and fine inert or pozzolanic materials, all of which hold water in the mix."),
    13: ("b", "Camber (cross slope) is provided mainly to drain rainwater quickly off the carriageway; superelevation counteracts centrifugal force."),
    14: ("b", "The Los Angeles abrasion test measures the hardness (resistance to wear) of aggregates; the impact test measures toughness."),
    15: ("b", "Dowel bars across expansion joints of concrete pavements transfer wheel load from one slab to the next while allowing movement; tie bars are used at longitudinal joints."),
    16: ("a", "On hill roads the minimum sight distance to be provided everywhere is the stopping sight distance; overtaking sight distance is seldom possible."),
    18: ("c", "Swimming pool water is normally disinfected with chlorine (or chlorine compounds) because it leaves a residual that keeps disinfecting."),
    19: ("c", "Dissolved salts pass through filters and are not removed by coagulation; reverse osmosis (a semi-permeable membrane under pressure) removes them."),
    20: ("a", "Sullage is waste water from bathrooms, kitchens and washing, without human excreta; sewage includes excreta."),
    21: ("b", "A diagonal scale reads three units (e.g. metres, decimetres and centimetres) - three successive dimensions."),
    22: ("a", "Working from the whole to the part - establishing a main framework first - localises errors and prevents their accumulation."),
    23: ("d", "In plane tabling, the two-point and three-point problems are used to orient the table and locate its position by resection."),
    25: ("c", "An activity is a task that consumes time and resources (excavation for foundation); 'concrete cured' and 'wall plastered' describe events (completion states)."),
    26: ("c", "Percolation (seepage) into the ground through the bed and sides is the largest canal loss; evaporation is small."),
    27: ("a", "v = sqrt(2gh) = sqrt(2 x 9.8 x 10) = 14.0 m/s."),
    29: ("b", "Modular ratio m = Es/Ec (in working stress design m = 280/(3 x sigma_cbc))."),
    30: ("d", "Design uses the characteristic strength (statistical variation), allows for the difference between small cubes and the structure (size effect) and divides by the partial safety factor (1.5) for concrete."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T)
Q += [
    new_mcq(1, T, "The self-weight of a floor slab together with its permanent floor finishes is classified as", ["Dead load", "Live (imposed) load", "Wind load", "Impact load"], "a",
            "Permanent, fixed loads - self-weight of members, finishes, fixed partitions - are dead loads (IS 875 Part 1); people and movable contents are imposed loads."),
    new_mcq(2, T, "According to IS 456, the effective length of a column that is effectively held in position and restrained against rotation at both ends is", ["0.65 L", "0.80 L", "1.00 L", "2.00 L"], "a",
            "IS 456 Table 28 recommends 0.65 L for a column fixed at both ends (theoretical 0.5 L); 2 L is for a cantilever column."),
    new_mcq(3, T, "Compared with reinforced concrete, a main disadvantage of structural steel members is", ["poor fire resistance and the need for protection against corrosion", "low strength-to-weight ratio", "slow erection at site", "inability to be prefabricated"], "a",
            "Steel loses strength quickly at high temperature and rusts, so it needs fire protection and painting/ galvanising; its strength-to-weight ratio and speed of erection are advantages."),
    new_mcq(4, T, "In breakpoint chlorination, chlorine is added to water", ["until the chlorine demand is met and free residual chlorine starts to appear", "only until the water smells of chlorine", "at a fixed dose of 0.2 mg/L regardless of demand", "before coagulation only, to remove turbidity"], "a",
            "Beyond the breakpoint, chlorine has oxidised ammonia and other demand, and any further dose appears as free residual chlorine, giving reliable disinfection."),
    new_mcq(5, T, "A structure built across a canal to raise the water level upstream and to regulate the flow into off-taking channels is called a", ["Cross regulator", "Aqueduct", "Super passage", "Level crossing"], "a",
            "A cross regulator heads up water in the main canal so that distributaries can draw their share; aqueducts and super passages are cross drainage works."),
]
FIG_COL = "/papers/me/tech3-civil-2010-column.png"
FIG_GIR = "/papers/me/tech3-civil-2010-girder.png"
FIG_DAM = "/papers/me/tech3-civil-2010-dam.png"
Q += [
    saq(1, T, "A reinforced concrete column of length 3.2 m has a square cross-section of 400 mm x 400 mm, as shown in the figure. A steel bar of 25 mm diameter is embedded at each corner. The column is to withstand an axial load of 2500 kN. Assuming strain compatibility between the steel and concrete (no slip), what are the stresses in the steel and concrete when the load is first applied? Determine the axial shortening of the column. Assume the elastic modulus of steel and concrete as 200,000 MPa and 30,000 MPa respectively.",
        [("Areas: As = 4 x (pi/4) x 25^2 = 1963.5 mm2; Ac = 160,000 - 1963.5 = 158,036.5 mm2; modular ratio m = 200,000/30,000 = 6.67", 1),
         ("Compatibility: strain equal, so sigma_s = m x sigma_c; equilibrium P = sigma_c (Ac + m As) = sigma_c x 171,126 mm2", 1),
         ("sigma_c = 2,500,000/171,126 = 14.6 MPa (compression)", 1),
         ("sigma_s = 6.67 x 14.6 = 97.4 MPa (compression)", 1),
         ("Shortening = sigma_c L / Ec = 14.61 x 3200/30,000 = 1.56 mm (same from steel: 97.4 x 3200/200,000)", 1)],
        """Areas: steel As = 4 x (pi/4) x 25^2 = 1963.5 mm2; gross area = 400 x 400 = 160,000 mm2; concrete Ac = 160,000 - 1963.5 = 158,036.5 mm2.
Modular ratio m = Es/Ec = 200,000/30,000 = 6.667.
Strain compatibility (no slip): strain in steel = strain in concrete, so sigma_s/Es = sigma_c/Ec, i.e. sigma_s = m x sigma_c.
Equilibrium: P = sigma_c Ac + sigma_s As = sigma_c (Ac + m As) = sigma_c (158,036.5 + 6.667 x 1963.5) = sigma_c x 171,126 mm2.
sigma_c = 2,500,000 N / 171,126 mm2 = 14.6 MPa (compressive).
sigma_s = 6.667 x 14.61 = 97.4 MPa (compressive).
Strain = 14.61/30,000 = 4.87 x 10^-4.
Axial shortening = strain x L = 4.87 x 10^-4 x 3200 mm = 1.56 mm.""", image=FIG_COL),
    saq(2, T, "A heavy concrete bridge girder is being lifted by two cables suspended from a steel I-beam such that the vertical separation z between the two is 6 m, as shown in the figure. If the concrete girder is rotated 90 degrees relative to the steel beam, what now is the vertical separation z between the concrete girder and the steel beam?",
        [("Cable length = 6 m (vertical cables, attachment points 5 m apart on both beam and girder, i.e. 2.5 m from the centre)", 1),
         ("After 90 degree rotation in plan, each cable runs from a beam point (2.5, 0) to a girder point (0, 2.5): horizontal projection = sqrt(2.5^2 + 2.5^2) = 3.54 m", 2),
         ("z = sqrt(6^2 - 3.54^2) = sqrt(36 - 12.5) = sqrt(23.5) = 4.85 m (girder rises by about 1.15 m)", 2)],
        """Before rotation the two cables hang vertically, so each cable is 6 m long. The cables are attached to the steel beam and to the girder at points 5 m apart, i.e. 2.5 m on either side of the centre (as drawn).
When the girder is rotated through 90 degrees in plan about the vertical axis through the centre, each cable now runs from a point on the beam (x = 2.5 m, y = 0) to a point on the girder (x = 0, y = 2.5 m).
Horizontal projection of each cable = sqrt(2.5^2 + 2.5^2) = 2.5 x sqrt(2) = 3.54 m.
The cable length is unchanged (6 m), so the vertical separation is
z = sqrt(6^2 - 3.54^2) = sqrt(36 - 12.5) = sqrt(23.5) = 4.85 m.
The girder therefore rises by about 6 - 4.85 = 1.15 m (and the cables now pull inward, twisting the girder back unless it is held).""",
        issues=["Assumes the cable points on the beam and on the girder are both 5 m apart, as drawn."], image=FIG_GIR),
    saq(3, T, "Water flows in a 1 m wide open channel which has a horizontal bed except for a short section where it rises by 0.5 m over a distance of 10 m and then falls again over a distance of 10 m. The flow in the channel is 10 m3/s and the depth is 3.33 m. Calculate the depth and velocity at the crest of the bed rise. Sketch the profile of the water surface along the channel.",
        [("Upstream: q = 10 m3/s/m, V1 = 10/3.33 = 3.00 m/s, E1 = 3.33 + 3.00^2/(2 x 9.81) = 3.79 m; Fr1 = 0.53 (subcritical)", 1),
         ("Critical depth yc = (q^2/g)^(1/3) = 2.17 m, Emin = 1.5 yc = 3.25 m; E at crest = 3.79 - 0.5 = 3.29 m > Emin, so no choking", 1),
         ("Solve y + q^2/(2g y^2) = 3.29 on the subcritical branch: y2 = 2.42 m", 1.5),
         ("V2 = 10/2.42 = 4.14 m/s", 0.5),
         ("Sketch: subcritical flow - water surface dips over the hump (surface level 0.5 + 2.42 = 2.92 m, about 0.41 m below upstream level) and recovers to 3.33 m downstream", 1)],
        """Discharge per unit width q = 10 m3/s per 1 m = 10 m2/s.
Upstream: V1 = q/y1 = 10/3.33 = 3.00 m/s; velocity head = 3.00^2/(2 x 9.81) = 0.459 m; specific energy E1 = 3.33 + 0.459 = 3.79 m.
Froude number Fr1 = 3.00/sqrt(9.81 x 3.33) = 0.53 < 1: subcritical flow.
Critical depth yc = (q^2/g)^(1/3) = (100/9.81)^(1/3) = 2.17 m; minimum specific energy Emin = 1.5 x 2.17 = 3.25 m.
At the crest (neglecting losses): E2 = E1 - dz = 3.79 - 0.50 = 3.29 m. Since E2 > Emin the hump does not choke the flow and the upstream depth is not affected.
Depth at the crest from y + q^2/(2g y^2) = 3.29, i.e. y + 5.097/y^2 = 3.29, on the subcritical branch (y > 2.17 m): y = 2.42 m (check: 2.42 + 5.097/5.85 = 2.42 + 0.87 = 3.29).
Velocity at the crest V2 = 10/2.42 = 4.14 m/s.
Water surface profile: because the flow is subcritical, the water surface drops over the hump. Above the datum, the surface at the crest is 0.5 + 2.42 = 2.92 m, compared with 3.33 m upstream - a dip of about 0.41 m. The surface falls gradually over the 10 m rise, is lowest at the crest, and rises again over the 10 m fall back to 3.33 m downstream (sketch: horizontal bed, trapezoidal hump, water surface with a smooth depression above it)."""),
    saq(4, T, "In a deep deposit of clay the water table lies 3 m below the soil surface. Assuming that the soil remains fully saturated above the water table, and that the saturated unit weight of the soil is 16.5 kN/m3, what is the effective stress at depths of 2 m, 3 m and 5 m below the surface? What is the pore pressure (suction) developed at the ground surface due to the presence of the water table at 3 m depth?",
        [("Method: sigma = gamma_sat z; u = gamma_w (z - 3) (negative above the water table - capillary suction); sigma' = sigma - u", 1),
         ("z = 2 m: sigma = 33.0 kPa, u = -9.81 kPa, sigma' = 42.8 kPa", 1),
         ("z = 3 m: sigma = 49.5 kPa, u = 0, sigma' = 49.5 kPa", 1),
         ("z = 5 m: sigma = 82.5 kPa, u = +19.6 kPa, sigma' = 62.9 kPa", 1),
         ("Surface: u = -3 x 9.81 = -29.4 kPa (suction of about 29.4 kPa); (gamma_w = 10 gives 43.0, 49.5, 62.5 kPa and -30 kPa - also accepted)", 1)],
        """Total stress sigma = gamma_sat x z (soil saturated throughout). Pore pressure u = gamma_w (z - 3): positive below the water table and negative (suction, held by capillarity) above it. Effective stress sigma' = sigma - u. Take gamma_w = 9.81 kN/m3.
At 2 m: sigma = 16.5 x 2 = 33.0 kPa; u = 9.81 x (2 - 3) = -9.81 kPa; sigma' = 33.0 - (-9.81) = 42.8 kPa.
At 3 m (water table): sigma = 16.5 x 3 = 49.5 kPa; u = 0; sigma' = 49.5 kPa.
At 5 m: sigma = 16.5 x 5 = 82.5 kPa; u = 9.81 x 2 = 19.6 kPa; sigma' = 82.5 - 19.6 = 62.9 kPa.
At the ground surface: u = 9.81 x (0 - 3) = -29.4 kPa, i.e. a suction of about 29.4 kPa (with gamma_w = 10 kN/m3: -30 kPa). The suction increases the effective stress above the water table."""),
]

C1 = """Case I (Question 1)
A four-storeyed residential building was designed incorporating all seismic resistant features and in accordance with the latest design codes. The design was carried out assuming a flat ground surface, and the columns were designed as short columns. However, during construction it was found that the land profile is not flat as assumed in the initial design but slopes. Some of the footings needed to be placed at different levels, and in doing so some of the columns became slender. Moreover, the septic tank design and drawings for the building were not included in the initial design. The owner of the building has asked about the possible impact on the structure of the change in land profile and has asked for the additional design."""
C2 = """Case II (Question 2)
Since the early 1980s the Government of Bhutan has undertaken several major hydropower projects, notably at Chukha, Basochu, Kurichu and Tala. At present (2010), the Punatsangchhu hydropower project is underway, and many such projects will be initiated in due course to meet the target of supplying over 10,000 megawatts of power by 2020. As a civil engineer you are involved in one of the hydropower projects in the near future, and you have been asked to provide a comprehensive technical report on the establishment of such a project at one particular location in Bhutan. As part of your report you are required to answer the following."""
DAM = """Dam analysis. Suppose you proposed to provide a concrete gravity dam for the project, as shown in the figure: upstream face vertical; top width 10 m; the downstream face is vertical for the top 15 m and then slopes to the toe over the lower 60 m (total height 75 m); base width 60 m; headwater depth 70 m; tailwater depth 5 m; O is the heel; Rx and Ry are the base reactions and x the distance of Ry from O. The possible forces acting on the dam are due to the concrete, the water, the foundation pressure and the hydrostatic uplift. For simplicity, hydrodynamic pressure, earthquake loading, earth pressure, etc. are ignored. Assume unit weight of concrete = 24 kN/m3 and unit weight of water = 9.8 kN/m3. Consider a unit length of dam."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. How do you determine short and long columns?", 2,
       [("Slenderness ratio = effective length / least lateral dimension (lex/D, ley/b); IS 456: short if both ratios < 12, long (slender) if either is 12 or more", 1.5),
        ("Effective length from end conditions (IS 456 Table 28); slender columns need additional moments", 0.5)],
       """By the slenderness ratio: the effective length (from the unsupported length and end restraint, IS 456 Table 28) divided by the least lateral dimension. Under IS 456, a column is short when both lex/D and ley/b are less than 12, and long (slender) when either ratio is 12 or more. Slender columns must be designed for additional moments due to buckling (IS 456 cl. 39.7)."""),
    it("2. What is the possible mode of failure of long columns other than material failure?", 3,
       [("Buckling (elastic instability) - lateral deflection under axial load at a load lower than the crushing load", 2),
        ("Explanation: Euler critical load Pcr = pi^2 EI / le^2; P-delta (additional moment) effect; failure by combined bending and compression", 1)],
       """Long columns fail mainly by buckling - elastic instability. Under axial load they deflect sideways and the deflection creates additional bending moments (P-delta effect), so they fail at a load well below the crushing strength of the material. The critical (Euler) load is Pcr = pi^2 EI / le^2, so the longer the effective length, the lower the buckling load. In RC, the failure is by combined compression and the extra bending from lateral deflection."""),
    it("3. As a civil engineer, what solution would you propose at site to avoid slender columns?", 3,
       [("Reduce effective length: provide plinth/ tie beams at the level of the higher footings (stepped tie beams), bracing between columns", 1.5),
        ("Or increase column size; or lower the higher footings/ step the foundation, retaining walls and fill; or redesign as slender columns with additional moments; check with designer", 1.5)],
       """1. Provide tie (plinth) beams connecting the columns at the level of the upper footings and, where the columns are tall, intermediate tie beams, so that the unsupported (effective) length is reduced and the columns become short again.
2. Alternatively increase the column cross-section so that le/D is below 12, or step the foundations and use retaining walls and compacted fill to bring the footings up to a common level where possible.
3. If none of these is possible, redesign the affected columns as slender columns with additional moments, and check the frame for the short-column effect on sloping ground (uneven stiffness under earthquake loads)."""),
    it("4. For footings placed at different levels, how do you determine whether or not the upper-level footing will impose additional load on the lower-level footing?", 3,
       [("Draw the line of load spread from the base edge of the upper footing (e.g. 45 degrees, 2V:1H or the angle of repose/ internal friction); if the lower footing lies inside this zone (pressure bulb) it carries extra load", 1.5),
        ("Rule: clear horizontal distance between footings at least equal to the difference in levels (or as per IS 1904); otherwise compute the stress increase (2:1 method or Boussinesq) and design for it, or provide a retaining wall/ step", 1.5)],
       """Draw a line from the lower edge of the upper footing spreading downward at the angle of load dispersion (commonly 45 degrees, or 2 vertical : 1 horizontal, and not steeper than the angle of repose of the soil). If the lower footing falls inside this zone - within the pressure bulb of the upper footing - it receives additional stress. Good practice (IS 1904) is to keep the clear horizontal distance between the footings at least equal to the difference in their founding levels. If this cannot be achieved, calculate the stress increase on the lower footing (2:1 method or Boussinesq) and design it for the extra load, or deepen the upper footing or build a retaining wall between them."""),
    it("5. Suppose an edge column falls next to the property line. How would you provide the footing for the column? Sketch the plan view as well as the elevation of the footing.", 3,
       [("Strap (cantilever) footing: eccentric footing at the edge column connected by a rigid strap beam to the footing of the adjacent interior column; or a combined (rectangular/ trapezoidal) footing with the interior column", 2),
        ("Sketches: plan - two footings and strap beam, property line; elevation - strap beam not bearing on soil, footings, columns", 1)],
       """The footing cannot project beyond the property line, so a concentric footing is not possible. I would provide a strap (cantilever) footing: an eccentric footing under the edge column, flush with the property line, connected by a rigid strap beam to the footing of the nearest interior column. The strap beam carries the moment from the eccentricity and keeps the soil pressure under both footings uniform. If the columns are close, a combined rectangular or trapezoidal footing under both columns is an alternative.
Sketch: plan showing the property line, the edge footing (longer along the boundary), the interior footing and the strap beam between them; elevation showing both columns, both footings and the strap beam above the soil (not bearing on it)."""),
    it("6. What is the most likely mode of failure of the above footing?", 3,
       [("Eccentric edge footing: rotation/ tilting and differential settlement from non-uniform soil pressure (high pressure at the property-line edge), overturning of the column", 1.5),
        ("In a strap footing: flexural/ shear failure of the strap beam or uplift of the interior footing if not designed; bearing failure at the loaded edge", 1.5)],
       """Because the load acts eccentrically on the edge footing, the most likely failure is rotation (tilting) of the footing with excessive pressure and settlement at the property-line edge, i.e. differential settlement and bearing failure at that edge, which tilts the column. In a strap footing this is prevented only if the strap beam is stiff and strong enough, so the other likely failure is bending or shear failure of the strap beam (or uplift/ reduced pressure under the interior footing if the loads are not balanced)."""),
    it("7. Design a square isolated footing to carry a serviceable axial load of 1000 kN, a moment about the z-axis Mz = 100 kNm and a moment about the x-axis Mx = 110 kNm. The load factor for ultimate strength is 1.5. The column is 450 mm x 450 mm square. The safe bearing capacity of the soil is 150 kN/m2. The base of the footing is 1500 mm below ground level. Unit weight of soil = 18 kN/m3. Use fck = 20 MPa and fy = 415 MPa. Shear strength of concrete in punching tau_c = 0.25 sqrt(fck). Design shear strength of concrete (100As/bd : tau_c in MPa): 0.15 : 0.28; 0.25 : 0.36; 0.50 : 0.48; 0.75 : 0.56; 1.00 : 0.62; 1.25 : 0.67; 1.50 : 0.72; 1.75 : 0.75; 2.00 : 0.79; 2.25 : 0.81; 2.50 : 0.82.", 20,
       [("Size: footing + soil weight about 1.5 x 18 = 27 kN/m2; q_max = P/B^2 + 27 + 6(Mz + Mx)/B^3 <= 150 gives B = 3.4 m (q_max = 145.6, q_min = 81.4 kPa > 0)", 5),
        ("Factored net pressure: Pu = 1500 kN, Muz = 150, Mux = 165 kNm; qu_max = 1500/11.56 + 6 x 315/39.3 = 177.8 kPa (used conservatively); cantilever 1.475 m; Mu = 177.8 x 1.475^2/2 = 193.5 kNm/m", 4),
        ("Depth: bending d >= sqrt(193.5e6/(0.138 x 20 x 1000)) = 265 mm; shear governs - adopt D = 600 mm, d = 540 mm; punching at d/2: Vu = 177.8 x (11.56 - 0.99^2) = 1882 kN < 0.25 sqrt20 x 4 x 990 x 540 = 2391 kN OK", 4),
        ("Steel: pt = 0.19% - Ast = 1034 mm2/m (> 0.12% min); provide 16 mm @ 180 c/c both ways (1117 mm2/m, pt 0.21%)", 3),
        ("One-way shear at d from face: Vu = 177.8 x 3.4 x 0.935 = 565 kN, tau_v = 0.31 MPa < tau_c = 0.33 MPa (pt 0.21%) OK; development length 47 phi = 752 mm < 1425 mm available; sketch", 4)],
       """1. Size of footing (service loads): weight of footing and soil above it about 1.5 m x 18 kN/m3 = 27 kN/m2.
q_max = P/B^2 + 27 + 6Mz/B^3 + 6Mx/B^3 <= 150 kN/m2, i.e. 1000/B^2 + 1260/B^3 <= 123.
B = 3.3 m: 91.8 + 35.1 = 126.9 > 123 (not OK); B = 3.4 m: 86.5 + 32.1 = 118.6 <= 123 (OK).
Adopt a 3.4 m x 3.4 m footing: q_max = 145.6 kN/m2 < 150; q_min = 86.5 + 27 - 32.1 = 81.4 kN/m2 > 0 (no tension).
2. Factored net upward pressure: Pu = 1.5 x 1000 = 1500 kN; Muz = 150 kNm; Mux = 165 kNm.
qu = 1500/11.56 +/- 6 x (150 + 165)/3.4^3 = 129.8 +/- 48.1 = 177.8 (max) and 81.7 (min) kN/m2. Use qu = 177.8 kN/m2 over the footing (conservative).
3. Bending at the face of the column: cantilever = (3.4 - 0.45)/2 = 1.475 m.
Mu = 177.8 x 1.475^2 / 2 = 193.5 kNm per metre width.
Depth for bending: d = sqrt(193.5 x 10^6 / (0.138 x 20 x 1000)) = 265 mm. Shear will govern, so try overall depth D = 600 mm, effective depth d = 540 mm (cover 50 mm, 16 mm bars).
4. Punching (two-way) shear at d/2 from the column face: perimeter side = 450 + 540 = 990 mm.
Vu = 177.8 x (3.4^2 - 0.99^2) = 177.8 x 10.58 = 1882 kN.
Resistance = 0.25 x sqrt(20) x 4 x 990 x 540 = 1.118 x 2,138,400 = 2391 kN > 1882 kN - OK.
5. Reinforcement: Mu/bd^2 = 193.5 x 10^6 / (1000 x 540^2) = 0.66 N/mm2.
pt = 100 x (fck/2fy)[1 - sqrt(1 - 4.6 Mu/(fck b d^2))] = 0.19%; Ast = 0.0019 x 1000 x 540 = 1034 mm2/m (> minimum 0.12% x 1000 x 600 = 720 mm2/m).
Provide 16 mm bars at 180 mm c/c both ways (1117 mm2/m; pt = 0.21%), i.e. 19 bars each way across 3.4 m.
6. One-way shear at d from the column face: distance = 1.475 - 0.54 = 0.935 m.
Vu = 177.8 x 3.4 x 0.935 = 565 kN; tau_v = 565,000/(3400 x 540) = 0.31 N/mm2.
For pt = 0.21%, tau_c = 0.28 + (0.21 - 0.15)/(0.25 - 0.15) x (0.36 - 0.28) = 0.33 N/mm2 > 0.31 - OK.
7. Development length: Ld = 0.87 x 415 x 16 / (4 x 1.92) = 752 mm < available 1475 - 50 = 1425 mm - OK.
8. Bearing at the column base is adequate (footing area much larger than column area). Result: 3.4 m x 3.4 m x 600 mm footing at 1.5 m depth, M20, 16 mm @ 180 c/c both ways at the bottom, 50 mm clear cover (sketch plan and section with bars)."""),
    it("8. List the modes of failure of the footing slab.", 3,
       [("Flexure (bending) failure at the face of the column", 0.75), ("One-way (beam) shear at d from the column face", 0.75),
        ("Two-way (punching) shear at d/2 from the column face", 0.75), ("Bond/ anchorage (development length) failure; bearing failure at the column-footing interface", 0.75)],
       """1. Flexural failure - bending of the slab as a cantilever about the face of the column.
2. One-way (beam) shear failure on a section at distance d from the column face.
3. Two-way (punching) shear failure on a perimeter at d/2 around the column.
4. Bond (anchorage) failure of the bars if the development length is not enough, and bearing failure of the concrete at the column-footing junction.
(Soil failures - bearing capacity failure and excessive settlement - concern the foundation rather than the slab itself.)"""),
    it("9. Design a septic tank for a population of 150 persons. The rate of water supply is 135 litres/person/day. Also sketch the septic tank you have designed.", 10,
       [("Sewage flow: 80% of supply = 0.8 x 135 x 150 = 16,200 L/day = 16.2 m3/day; detention 24 h gives 16.2 m3", 3),
        ("Sludge storage: about 30 L/person/year x 150 x 1 year = 4.5 m3 (desludging interval stated); total capacity about 20.7 m3", 3),
        ("Dimensions: liquid depth about 1.5 m, area 13.8 m2, L:B about 3:1 - 6.5 m x 2.15 m x 1.5 m + 0.3 m freeboard = 1.8 m total; two compartments (2/3 and 1/3); inlet and outlet tees, vent pipe, manholes, soak pit/ dispersion trench", 2),
        ("Sketch: plan and section showing compartments, baffle/ partition wall, inlet and outlet levels (outlet about 50-75 mm below inlet), scum and sludge zones, vent, cover slabs, dimensions", 2)],
       """Data: 150 persons, water supply 135 L/person/day.
1. Sewage flow: assume 80% of the supply reaches the tank: Q = 0.8 x 135 x 150 = 16,200 L/day = 16.2 m3/day.
2. Liquid (settling) capacity: detention time 24 hours: 16.2 m3.
3. Sludge and scum storage: rate about 30 L/person/year; desludging once a year: 0.03 x 150 x 1 = 4.5 m3.
4. Total capacity = 16.2 + 4.5 = 20.7 m3.
5. Dimensions: take liquid depth 1.5 m: plan area = 20.7/1.5 = 13.8 m2; with length about three times width: B = sqrt(13.8/3) = 2.15 m, L = 6.4 m - adopt 6.5 m x 2.15 m, liquid depth 1.5 m, freeboard 0.3 m, total internal depth 1.8 m.
6. Details: two compartments - first 2/3 of the length (about 4.3 m), second 1/3 (about 2.2 m) - separated by a partition wall with openings at mid-depth; inlet and outlet through T-pipes (100-150 mm), the outlet invert about 50-75 mm below the inlet; ventilating pipe about 2 m above the roof; manholes in the cover slab over each compartment; RCC or masonry walls with waterproof plaster and a sloping floor towards the inlet. Effluent goes to a soak pit or dispersion trench at least about 18 m away from any water source.
Sketch: plan (two compartments, inlet, outlet, manholes, dimensions 6.5 m x 2.15 m) and longitudinal section (liquid depth 1.5 m, freeboard 0.3 m, scum and sludge zones, tees, baffle wall, vent pipe).""",
       ),
], issues=["Septic tank answer assumes 80% of supply as sewage, 24-hour detention and yearly desludging; other reasonable code-based assumptions earn full marks."])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. What sorts of assessments would you need to undertake at the proposed project site before the commencement of the project?", 3,
       [("Technical: topographic survey; hydrological (flow records, design flood, sediment); geological and geotechnical investigations (drilling, seismic, rock quality, faults); seismic hazard; GLOF risk", 1.5),
        ("Environmental and social impact assessment (EIA/ SIA, clearance from NEC), land acquisition and resettlement; economic/ financial feasibility (PFR, DPR); access, construction materials, power evacuation", 1.5)],
       """Before starting, the following assessments are needed: (1) topographic surveys of the dam, tunnel and powerhouse areas; (2) hydrological studies - river flow records, design flood, sediment load and GLOF risk; (3) geological and geotechnical investigations - surface mapping, drill holes, rock mass quality, faults and shear zones, seismic hazard; (4) environmental and social impact assessment (EIA) with clearance from the National Environment Commission, impact on fish, forests, communities and sacred sites, land acquisition; (5) technical and economic feasibility - pre-feasibility report, detailed project report, cost, power market and transmission; (6) availability of construction materials, access roads and power."""),
    it("2. List three major construction activities of a hydropower project.", 3,
       [("Any three, 1 each: river diversion (diversion tunnel and cofferdams); construction of the dam/ barrage and spillway; desilting arrangements; headrace tunnel and surge shaft; pressure shafts/ penstocks; underground powerhouse and transformer cavern; tailrace tunnel; installation of turbines/ generators; access roads and switchyard/ transmission lines", 3)],
       """Major construction activities: (1) river diversion through a diversion tunnel with upstream and downstream cofferdams, followed by construction of the concrete dam (or barrage) and spillway with intake and desilting chambers; (2) excavation and lining of the headrace tunnel, surge shaft and pressure shafts/ penstocks; (3) excavation of the underground powerhouse and transformer caverns and the tailrace tunnel, followed by installation of the turbines, generators and switchyard. (Infrastructure such as access roads, bridges, colonies and transmission lines is also built.)"""),
    it("3. Sketch a few possible types of dam that you might propose.", 3,
       [("Sketches (cross-sections) of at least three types, 1 each: concrete gravity dam; arch dam (plan curved in a narrow rocky gorge); buttress dam; earth/ rockfill embankment dam with clay core; barrage/ diversion weir with gates (run-of-river, e.g. Tala, Chukha)", 3)],
       """Possible types (sketch cross-sections): (1) concrete gravity dam - triangular section with vertical upstream face, resists water pressure by its weight (e.g. Tala, Punatsangchhu); (2) concrete arch dam - curved in plan, suited to narrow gorges with strong abutments; (3) earth or rockfill embankment dam - trapezoidal section with an impervious clay core or concrete face, suited to wide valleys and weaker foundations; (4) barrage/ diversion weir with radial gates for run-of-river schemes (e.g. Chukha diversion). Buttress dams are another option."""),
    it("4. Apart from the dam, other major structures of hydropower projects are in most cases constructed beneath the surface of the earth. What could be the possible reasons?", 3,
       [("Topography: steep, narrow valleys - no space for surface powerhouses/ penstocks; tunnels shorten the water route and gain head across river bends", 1),
        ("Safety: protection from landslides, rockfall, floods/ GLOFs, earthquakes (underground structures shake less), avalanches, sabotage", 1),
        ("Environment and economy: less land acquisition and forest clearing, less visual impact, sound rock gives support, stable year-round conditions", 1)],
       """Reasons: (1) Bhutan's valleys are steep and narrow, with little flat land for large surface structures, and headrace tunnels can cut across river bends to gain a large head over a short distance; (2) underground structures are protected from landslides, rockfall, floods and GLOFs, snow and avalanches, and are less affected by earthquake shaking and by sabotage; (3) they need less land acquisition and forest clearing and have little visual impact, which protects the environment; (4) competent rock provides natural support and stable temperature for equipment."""),
    it("5. How can the construction of a dam be achieved right in the middle of a fast-flowing river?", 3,
       [("River diversion: diversion tunnel(s) or channel through the abutment, built in the dry season", 1),
        ("Upstream and downstream cofferdams to dewater the dam site; pumping; construct foundation and dam in the dry pit", 1),
        ("Or staged diversion (part of river closed at a time, through sluices/ openings in the dam); plugging the tunnel at the end; scheduling in lean season, flood protection", 1)],
       """By diverting the river. First a diversion tunnel (or open channel) is excavated through one abutment during the lean season. Then an upstream cofferdam is built to push the river into the tunnel, and a downstream cofferdam prevents backflow; the area between them is pumped dry. The foundation is excavated and the dam is built in the dry. In wide rivers, staged diversion is used: one part of the riverbed is enclosed and built while the river flows through the other part, then flow passes through openings left in the completed part. When the dam is complete, the diversion tunnel is plugged with concrete and the reservoir is filled."""),
    it("6. What other benefits are expected from the dam once constructed, besides the generation of electricity?", 3,
       [("Any three: flood control/ regulation; irrigation and drinking water supply; recreation and tourism; fisheries; roads/ bridges across the dam, local infrastructure (roads, schools, hospitals) and employment; navigation (elsewhere); revenue/ export earnings; carbon-free energy - climate benefit", 3)],
       """Besides electricity, a dam can provide: flood control and regulation of river flow; water for irrigation and drinking supply; a crossing (road over the dam) and better local infrastructure (access roads, schools, health centres) built for the project; employment and business opportunities; tourism, recreation and fisheries in the reservoir; and, for Bhutan, revenue from power export to India and clean, renewable energy that avoids carbon emissions."""),
    it(DAM + "\n\n7. Part (i): Sketch the profile of hydrostatic pressure and uplift for the dam, assuming that the hydrostatic uplift beneath the dam varies linearly between the upstream edge and the downstream edge of the dam.", 3,
       [("Upstream hydrostatic pressure: triangle from 0 at the water surface to 9.8 x 70 = 686 kPa at the heel; tailwater triangle 0 to 49 kPa at the toe", 1.5),
        ("Uplift: trapezoid under the base from 686 kPa at the heel to 49 kPa at the toe (linear)", 1.5)],
       """Upstream face: hydrostatic pressure increases linearly from zero at the headwater surface to gamma_w x 70 = 9.8 x 70 = 686 kN/m2 at the heel (a triangle).
Downstream: tailwater pressure increases from zero at the tailwater surface to 9.8 x 5 = 49 kN/m2 at the toe (small triangle on the sloping face).
Uplift: under the base it varies linearly from 686 kN/m2 at the heel (O) to 49 kN/m2 at the toe - a trapezoid of width 60 m (total uplift U = (686 + 49)/2 x 60 = 22,050 kN/m, acting 21.33 m from the heel)."""),
    it(DAM + "\n\n8. Part (ii): Calculate the factor of safety against overturning of the dam.", 7,
       [("Weights: W1 (10 x 75 x 24) = 18,000 kN at 5 m from heel; W2 (0.5 x 50 x 60 x 24) = 36,000 kN at 26.67 m", 2),
        ("Water: H1 = 0.5 x 9.8 x 70^2 = 24,010 kN at 23.33 m height; uplift U = 22,050 kN at 21.33 m from heel (38.67 m from toe); tailwater H2 = 122.5 kN, wedge weight about 102 kN", 2),
        ("Moments about the toe: overturning = 24,010 x 23.33 + 22,050 x 38.67 = 1,412,800 kNm; resisting = 18,000 x 55 + 36,000 x 33.33 (+ tailwater) = 2,190,000 kNm", 2),
        ("FOS = 2,190,000/1,412,800 = 1.55 (> 1.5, safe)", 1)],
       """Forces per metre length (x measured from the heel O):
Concrete: W1 = 10 x 75 x 24 = 18,000 kN at x = 5 m; W2 = 0.5 x 50 x 60 x 24 = 36,000 kN at x = 10 + 50/3 = 26.67 m.
Headwater thrust H1 = 0.5 x 9.8 x 70^2 = 24,010 kN, acting 70/3 = 23.33 m above the base.
Tailwater thrust H2 = 0.5 x 9.8 x 5^2 = 122.5 kN at 1.67 m; weight of tailwater on the sloping face Ww = 0.5 x 4.17 x 5 x 9.8 = 102 kN at x = 58.6 m.
Uplift U = (686 + 49)/2 x 60 = 22,050 kN at x = 21.33 m (38.67 m from the toe).
Moments about the toe (x = 60 m):
Overturning: H1 x 23.33 = 560,230 kNm; U x 38.67 = 852,600 kNm; total = 1,412,830 kNm.
Resisting: W1 x 55 = 990,000; W2 x 33.33 = 1,200,000; H2 x 1.67 = 204; Ww x 1.39 = 142; total = 2,190,350 kNm.
FOS against overturning = 2,190,350/1,412,830 = 1.55 (> 1.5): safe against overturning."""),
    it(DAM + "\n\n9. Part (iii): Calculate the reactions Rx and Ry and the position x of Ry.", 8,
       [("Rx = H1 - H2 = 24,010 - 122.5 = 23,887.5 kN (acting upstream at the base)", 2),
        ("Ry = W1 + W2 + Ww - U = 18,000 + 36,000 + 102 - 22,050 = 32,052 kN (upward)", 2),
        ("Moments about O: Ry x = 18,000 x 5 + 36,000 x 26.67 + 102 x 58.6 + 24,010 x 23.33 - 22,050 x 21.33 - 122.5 x 1.67 = 1,145,600 kNm", 3),
        ("x = 1,145,600/32,052 = 35.7 m from the heel (eccentricity 5.74 m, within the middle third 20-40 m)", 1)],
       """Horizontal equilibrium: Rx = H1 - H2 = 24,010 - 122.5 = 23,887.5 kN, acting at the base towards upstream (friction/ shear resistance).
Vertical equilibrium: Ry = W1 + W2 + Ww - U = 18,000 + 36,000 + 102 - 22,050 = 32,052 kN (upward).
Moments about the heel O (clockwise positive):
Ry x = 18,000 x 5 + 36,000 x 26.67 + 102 x 58.6 + 24,010 x 23.33 - 22,050 x 21.33 - 122.5 x 1.67
= 90,000 + 960,000 + 5,980 + 560,230 - 470,400 - 204 = 1,145,600 kNm.
x = 1,145,600/32,052 = 35.7 m from the heel.
Eccentricity from the centre of the base e = 35.74 - 30 = 5.74 m; the middle third extends from 20 m to 40 m, so the resultant lies within it."""),
    it(DAM + "\n\n10. Part (iv): Although the pressure distribution beneath the foundation is complex in real life, it is customary to assume that the foundation pressure varies linearly under the base of the dam, with minimum foundation pressure under the upstream edge and maximum foundation pressure under the downstream edge. Assuming that the pressure is a trapezoid with a volume equal to the reaction Ry, determine the minimum and maximum foundation pressure. If the allowable bearing capacity of the underlying stratum is 1000 kPa, will your dam fail in subsidence (bearing pressure)? Will there be tension at the upstream edge of the dam?", 8,
       [("p = (Ry/B)(1 +/- 6e/B), Ry/B = 32,052/60 = 534.2 kPa, 6e/B = 6 x 5.74/60 = 0.574", 3),
        ("p_max (toe) = 534.2 x 1.574 = 841 kPa; p_min (heel) = 534.2 x 0.426 = 227 kPa", 3),
        ("841 kPa < 1000 kPa - no bearing failure; p_min positive (e < B/6 = 10 m) - no tension at the upstream edge", 2)],
       """Linear (trapezoidal) pressure: p = (Ry/B)(1 +/- 6e/B), with Ry = 32,052 kN, B = 60 m, e = 5.74 m (towards the toe).
Ry/B = 534.2 kN/m2; 6e/B = 6 x 5.74/60 = 0.574.
Maximum pressure (downstream edge, toe): p_max = 534.2 x (1 + 0.574) = 841 kPa.
Minimum pressure (upstream edge, heel): p_min = 534.2 x (1 - 0.574) = 227 kPa.
Check: (841 + 227)/2 x 60 = 32,040 kN = Ry.
Since 841 kPa < 1000 kPa, the dam will not fail in bearing (subsidence). Since p_min is positive (e = 5.74 m < B/6 = 10 m), there is no tension at the upstream edge."""),
    it(DAM + "\n\n11. Part (v): If the coefficient of friction between the concrete and the riverbed is 0.55, will your proposed dam slide? If it slides, what possible solutions would you recommend to prevent it from sliding?", 3,
       [("Friction resistance = 0.55 x 32,052 = 17,630 kN < Rx = 23,888 kN; FOS = 0.74 < 1 - the dam slides", 1.5),
        ("Remedies (any three): shear key/ keying the base into rock, inclined or stepped foundation; drainage gallery and drain holes, grout curtain to reduce uplift; increase weight/ base width; anchors/ prestressed tendons; rely on shear friction (cohesion of rock-concrete bond)", 1.5)],
       """Frictional resistance = mu x Ry = 0.55 x 32,052 = 17,630 kN, while the horizontal force Rx = 23,888 kN. Factor of safety against sliding = 17,630/23,888 = 0.74 < 1, so the dam would slide on friction alone.
Remedies: (1) reduce uplift with a grout curtain near the heel and a drainage gallery with drain holes - this increases Ry substantially; (2) provide a shear key or key the base into sound rock, or make the foundation stepped or sloping upward towards the downstream side; (3) increase the weight or base width of the dam; (4) use the shear strength (cohesion) of the rock-concrete bond (shear friction factor) by good foundation preparation, or rock anchors."""),
    it(DAM + "\n\n12. Part (vi): From your site assessment you found that the stratum beneath the dam is permeable and that you need to minimise the seepage loss. Suggest the structural modifications required or other structural components to be attached to the dam (with sketches) to minimise seepage loss. Roughly sketch the flow net beneath the dam after incorporating the modification.", 3,
       [("Modifications: cut-off wall/ sheet pile or diaphragm wall at the heel (and toe); grout curtain; upstream impervious blanket; longer creep length - drains and filters downstream", 1.5),
        ("Sketch: dam with cut-off at heel; flow net of curvilinear squares - flow lines passing under the cut-off, equipotential lines at right angles, longer flow path", 1.5)],
       """To reduce seepage through a permeable foundation: (1) provide a cut-off at the upstream heel - a sheet pile, concrete diaphragm wall or cut-off trench extending into impervious strata, or a grout curtain if the rock is fissured; (2) add an upstream impervious blanket (clay or concrete apron) to lengthen the seepage path; (3) a downstream cut-off or sheet pile and inverted filters with relief drains at the toe control exit gradients and piping.
Sketch: dam cross-section with a vertical cut-off below the heel; the flow net shows flow lines starting from the upstream bed, passing down and around the tip of the cut-off and under the base to emerge downstream, with equipotential lines crossing them at right angles to form curvilinear squares - the longer path and more equipotential drops reduce seepage and uplift."""),
], issues=["Case II printed 38 marks; re-marked to 50. Numerical answers assume full uplift (no drains) and include the small tailwater forces."])
for x in Q:
    if x.get("group", "").endswith("case2") and x.get("pos", 0) >= 7:
        x["image"] = FIG_DAM
PATTERN = STANDARD
