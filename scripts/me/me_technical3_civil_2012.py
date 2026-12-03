"""ME Technical Paper III (Subject Specialisation Paper), Civil Engineering, BCSE 2012 - real paper (PDF sent by the founder;
exam held 14 October 2012). The PDF is a scanned image with no text layer: every question, value and figure label was typed
from the page images.
Pattern: the same as the 2025 Civil Engineering paper (the latest: 30 MCQ, 4 short answers x 5, Case 1 or Case 2 x 50), so it
is ADDED to the paper's pattern. Layout as printed: 30 MCQ x 1, 4 short answers x 5, Section B Question 1 or Question 2 x 50.
Re-layout: none needed for marks. Case I is the printed Question 1 with ten marked parts a-j (5, 5, 5, 5, 5, 6, 5, 5, 6, 3 =
50), loaded as ten case questions. Case II is the printed Question 2: Part A a-d (2, 3, 5, 15) and Part B a-b (15, 10) = 50,
loaded as six case questions; the Part B text is given in its two questions. Short answer 4 (printed 2 x 2.5) is shown as parts
a) and b).
Repeats (already live for Civil Engineering; recorded as 2012 appearances, NOT loaded and not padded): MCQ 16 (Poisson's ratio
definition = live 2024 MCQ 'Poisson's ratio is the ratio of:'), MCQ 26 (height of instrument from a staff reading on a B.M =
live 2013 MCQ, same question with RL 1000.000 instead of 100.00). Part I therefore has 28 MCQs here.
Kept although similar to a live item: MCQ 1 (what the plate load test gives) differs from the live 2019 'correct statement
applicable to plate load test' - but it is replaced anyway (see below); MCQ 20 (stresses in the passive state) differs from the
live 2025 'In passive earth pressure, the soil must'; MCQ 22 (blown bitumen 75/15) differs from the live paving-grade MCQ;
MCQ 23 (cement for mass concrete dams) differs from the live low-heat-cement compound MCQ; MCQ 25/29 differ from the live
rolled-steel shear and hydraulic-jump-use MCQs.
Replaced by new MCQs of the same kind (marked new): MCQ 1 (plate load test gives the 'ultimate' or the 'safe' bearing capacity
- textbooks differ, the test gives ultimate capacity and settlement from which the safe value is derived, so two options are
defensible), MCQ 21 (paint cracks through the full film thickness - the causes listed and 'all the above' cannot be keyed with
confidence), MCQ 25 (why rolled I-sections are used as beams - a, b and 'all the above' are all arguable; 'greater lateral
stability' is doubtful).
Typed as printed: MCQ 5 options a) and d) show stray exponents (Σap³/Σa² and Σap⁵/Σa³) - kept as printed as distractors;
the key (b) is clear. Case I part h) says 'which you have calculated in c above' - the depth D is found in part d), corrected
to 'in d) above'.
Figures (cropped from the paper): Case I - Figure 1 signpost elevation, page 8 (public/papers/me/tech3-civil-2012-signpost.png;
labels: plate 4 m x 2 m at the top, total height 8 m above ground, tube, square footing 1.5 m wide, depth D). Case II Part A -
Figure 2 road embankment cross-section (page 10) and Figure 3 IDF curves (page 11) stacked in one picture
(public/papers/me/tech3-civil-2012-culvert-embankment-idf.png; labels: road 12 m wide, side slopes 2 (H) : 1 (V), 4 m from the
road down to the culvert inlet, 5.4 m from the road down to the culvert outlet, 4.1 m between upstream and downstream water
levels, culvert length L; IDF curves for 2-, 10- and 100-year return periods, 0-60 min, 0-225 mm/h). Case II Part B - Figure 4
elevation and plan of the culvert, page 12 (public/papers/me/tech3-civil-2012-culvert-plan.png; labels: roadway 10 m wide,
origin at the centre of the road surface, pipe centreline 3 m below it, skew 20° to the X axis, A and B at the two retaining
walls). Short answer 2's small trapezium sketch (bed width b, depth d) is described in words.
Assumptions in the model answers (FLAGGED for a civil engineer): Case I - plate centre taken 2 m from the tube axis (tube radius
neglected); the wind force acts at the plate centre 7 m above the top of the footing; for the twist the tube is taken as
twisting over the 6 m below the (rigid) plate - answers using 7 m (to the plate centre) or 8 m are accepted; self-weight
moment (in the plane of the plate) and wind moment (normal to it) act about perpendicular axes, so their resultant is used for
the tube; the footing depth comes from moments about the toe at the footing base (D = 2.17 m, adopt 2.2 m; 1.66 m if the wind
moment is taken at the top of the footing). The footing stresses use P/A ± M/Z, which gives tension - the base would lift, so
the footing is inadequate in any case. IDF reading for 100 years and 30 minutes: about 98 mm/h (95-100 accepted). Culvert
length is measured along the sloping pipe (horizontal 30.8 m, fall 1.4 m). Part B: '10% fall' taken as 1 vertical in 10
horizontal, B (right) higher than A as drawn. Short answer 3: the 1.0 m sediment zone is excluded from the flow depth.
Short answer 4 a) uses the IRC hill-road gradients (IRC:52 / IRC SP:48: mountainous terrain ruling 5%, limiting 6%,
exceptional 7%; steep terrain 6%, 7%, 8%) - Bhutan's own road standards may differ.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Civil Engineering): BCSE 2012, batch 1"
GROUP_TAG = "civil2012"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "civil-engineering"
MIN_WORDS = 0
ADDS_TO_PAPER = True  # 2025 is the latest Civil Engineering paper: its layout stays
SOURCE = {"title": "BCSE 2012 Main Examination, Technical Paper III, Civil Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Civil Engineering"

MCQ = r"""[
{"n": 1, "stem": "The plate loading test gives", "opts": ["the ultimate bearing capacity of the soil", "safe bearing capacity of the soil", "the depth of underlying rock", "none of above"]},
{"n": 2, "stem": "A brick masonry could fail due to", "opts": ["rupture along a vertical joint in poorly bonded walls", "shearing along a horizontal plane", "crushing due to overloading", "any of the above"]},
{"n": 3, "stem": "The characteristic strength of a material is defined as the strength below which", "opts": ["not more than 5% of the test results fall", "not less than 5% of the test results fall", "not more than 50% of the test results fall", "not more than 15% of the test results fall"]},
{"n": 4, "stem": "Likelihood of general shear failure of an isolated footing decreases with", "opts": ["decreasing footing depth", "decreasing inter-granular packing of sand", "increasing footing width", "decreasing soil grain compressibility"]},
{"n": 5, "stem": "If \"p\" is the precipitation, \"a\" is the area represented by a raingauge, and \"n\" is the number of raingauges in the catchment, then the weighted mean rainfall is given by", "opts": ["Σap³/Σa²", "Σap/Σa", "Σap/Σn", "Σap⁵/Σa³"]},
{"n": 6, "stem": "The value of specific weight for water in S.I units is equal to", "opts": ["981 N/m³", "1000 N/m³", "9810 N/m³", "98.1 N/m³"]},
{"n": 7, "stem": "The number of members (n) and number of joints (j) in a perfect frame is given by", "opts": ["n = (2j - 3)", "n = (4j - 2)", "j = (2n - 3)", "j = (3n - 2)"]},
{"n": 8, "stem": "The angle of banking provided on the curve roads depend upon", "opts": ["the velocity of vehicle only", "co-efficient of friction between vehicle and road contact point", "the square of vehicle velocity only", "the square of velocity of vehicle and radius of circular path"]},
{"n": 9, "stem": "The centre of gravity of a quadrant of a circle is at a distance of", "opts": ["4r/3π from the axis", "3r/4π from the axis", "3r/8 from the axis", "6r/4 from the axis"]},
{"n": 10, "stem": "The percentage elongation of a material from a direct tensile test indicates", "opts": ["Ductility", "strength", "ultimate strength", "yield stress"]},
{"n": 11, "stem": "A beam is supported over three rollers lying in the same plane. The beam is stable for", "opts": ["loading with no component in the direction of the beam", "any general loading", "loading with no component perpendicular to the direction of beam", "only when no load except self-weight acts"]},
{"n": 12, "stem": "The tensile, shearing and crushing stresses in a riveted joints are computed based on", "opts": ["diameter of the rivet", "diameter of the drilled hole", "average of (a) and (b)", "none of above"]},
{"n": 13, "stem": "The peak ordinate of a 4 h unit hydrograph of a basin is 270 m³/s. Then the peak ordinate of a 8 h unit hydrograph of the same basin will be", "opts": ["equal to 270 m³/s", "less than 270 m³/s", "more than 270 m³/s", "difficult to tell"]},
{"n": 14, "stem": "In the two point method of finding the average velocity using current meter across a vertical in a open channel, the velocity is measured below the free surface at", "opts": ["0.25 and 0.75 depth", "0.40 and 0.65 depth", "0.20 and 0.80 depth", "0.15 and 0.85 depth"]},
{"n": 15, "stem": "A canal carries a discharge of 5 m³/s with the slope of 1/100. For the same depth of flow its discharge carrying capacity will be doubled by increasing its slope to", "opts": ["1/50", "1/25", "1/10", "1/75"]},
{"n": 16, "stem": "The Poisson's ratio is defined as", "opts": ["axial stress/lateral stress", "lateral strain/axial strain", "lateral stress/axial stress", "axial strain/lateral strain"]},
{"n": 17, "stem": "Two bitumen samples \"X\" and \"Y\" have softening points 45°C and 60°C respectively. Consider the following statements.\nI. Viscosity of \"X\" will be higher than \"Y\" at same temperature\nII. Penetration of \"X\" will be lesser than that of \"Y\" under standard condition\nThe CORRECT option evaluating above statement is", "opts": ["both I and II are TRUE", "both I and II are FALSE", "I is FALSE and II is TRUE", "I is TRUE and II is FALSE"]},
{"n": 18, "stem": "Which one of the following is considered as long-term loss of a prestress in a prestressed concrete member?", "opts": ["loss due to elastic shortening", "loss due to friction", "loss due to relaxation of strands", "loss due to anchorage slip"]},
{"n": 19, "stem": "A waste water sample of 2 ml is made up to 300 ml in a BOD bottle with distilled water. Initial D.O of the sample is 8.0 and after 5 days it is 2.0. Therefore its BOD is", "opts": ["600 mg/l", "1800 mg/l", "900 mg/l", "2400 mg/l"]},
{"n": 20, "stem": "In the passive state of earth pressure", "opts": ["vertical stress is constant and horizontal stress decreases", "vertical stress is constant and horizontal stress increases", "vertical stress and horizontal stress decreases", "vertical stress and horizontal stress increases"]},
{"n": 21, "stem": "The cracks in the painted surface extending throughout the thickness of the paint are caused due to", "opts": ["improper seasoning of painted wood", "excessive use of drier", "too many coats of paint resulting in excessive thickness", "all the above"]},
{"n": 22, "stem": "When a bitumen is graded 75/15, the figure 75 represents", "opts": ["viscosity in centipoises", "softening point in °C", "fire point in °C", "flash point in °C"]},
{"n": 23, "stem": "The type of cement preferred in the construction of massive concrete dam is", "opts": ["ordinary portland cement", "rapid hardening cement", "white cement", "low heat cement"]},
{"n": 24, "stem": "Workability of concrete mix having very low water-cement ratio has to be ascertained by", "opts": ["slump test", "bending test", "compaction factor test", "compression test"]},
{"n": 25, "stem": "The rolled steel I-sections are most commonly used as beams because they provide", "opts": ["large moment of inertia with less cross-sectional area", "greater moment of resistance as compared to other sections", "greater lateral stability", "all the above"]},
{"n": 26, "stem": "When the staff is held on B.M of RL 100.00, the staff reading was 2.000. When the staff is held on station P, the reading was 3.000. Hence the height of instrument is", "opts": ["100.000", "102.000", "103.000", "99.000"]},
{"n": 27, "stem": "Which of the following statements is true?", "opts": ["PERT is activity oriented and adopts deterministic approach", "CPM is event oriented and adopts probabilistic approach", "CPM is activity oriented and adopts probabilistic approach", "PERT is event oriented and adopts probabilistic approach"]},
{"n": 28, "stem": "The plan of building is in form of rectangle with centre line dimensions of outer walls as 9.7 m x 14.7 m. The thickness of the wall in super structure is 30 cm. The plinth area is", "opts": ["150 sqm", "147 sqm", "145.5 sqm", "135.36 sqm"]},
{"n": 29, "stem": "Hydraulic jump occurs when the flow changes from", "opts": ["supercritical to subcritical", "subcritical to supercritical", "critical to turbulent", "laminar to turbulent"]},
{"n": 30, "stem": "The distribution system in water supplies is designed on the basis of", "opts": ["average daily demand", "peak hourly demand", "coincident draft", "greater of (b) and (c)"]}
]"""

# Repeats, not loaded: 16, 26. Replaced (left out of KEY): 1, 21, 25.
KEY = {
    2: ("d", "Masonry can fail by rupture along vertical joints where the bond is poor, by shear (sliding) along a bed joint, or by crushing under overload."),
    3: ("a", "IS 456: characteristic strength is the value below which not more than 5% of test results are expected to fall."),
    4: ("b", "General shear failure occurs in dense, incompressible soils with shallow footings; looser packing (lower relative density) leads to local or punching shear instead."),
    5: ("b", "Weighted (Thiessen) mean rainfall = Σ(a·p)/Σa, each gauge's rainfall weighted by the area it represents."),
    6: ("c", "γw = ρg = 1000 kg/m³ × 9.81 m/s² = 9810 N/m³."),
    7: ("a", "A perfect (just rigid, statically determinate) plane truss has n = 2j − 3 members."),
    8: ("d", "Equilibrium banking: tan θ = v²/(gR), so it depends on the square of the speed and the radius of the curve."),
    9: ("a", "The centroid of a quarter circle lies 4r/3π from each of the two straight edges."),
    10: ("a", "Percentage elongation at fracture measures ductility (ability to deform plastically before breaking)."),
    11: ("a", "Rollers give only reactions perpendicular to the beam, so it is stable only if loads have no component along the beam."),
    12: ("b", "Rivets fill the drilled hole when driven, so the gross (hole) diameter is used to compute the stresses (IS 800 working-stress practice)."),
    13: ("b", "An 8 h unit hydrograph spreads the same 1 cm of runoff over a longer time, so its peak is lower than that of the 4 h unit hydrograph."),
    14: ("c", "Two-point method: mean velocity = average of the velocities at 0.2 and 0.8 of the depth below the surface."),
    15: ("b", "Q ∝ √S for the same section (Manning/Chezy); doubling Q needs 4 × the slope: 4/100 = 1/25."),
    17: ("b", "X (lower softening point) is the softer bitumen: lower viscosity and higher penetration than Y, so both statements are false."),
    18: ("c", "Relaxation of the steel (with creep and shrinkage of concrete) is time-dependent; elastic shortening, friction and anchorage slip are immediate losses."),
    19: ("c", "BOD = (DO₁ − DO₅) × dilution = (8.0 − 2.0) × 300/2 = 900 mg/l."),
    20: ("b", "In the passive state the wall pushes into the soil: the vertical (overburden) stress stays the same while the horizontal stress increases to Kp·σv."),
    22: ("b", "Industrial (blown) bitumen grades such as 75/15 or 85/25 give the softening point (°C) followed by the penetration."),
    23: ("d", "Low heat cement limits the heat of hydration and so reduces thermal cracking in mass concrete such as dams."),
    24: ("c", "Very dry mixes give almost zero slump; the compaction factor test (or Vee-Bee test) is used for low-workability concrete."),
    27: ("d", "PERT is event-oriented and probabilistic (three time estimates); CPM is activity-oriented and deterministic."),
    28: ("a", "Outer dimensions = (9.7 + 0.3) × (14.7 + 0.3) = 10.0 × 15.0 = 150 m²."),
    29: ("a", "A hydraulic jump forms where supercritical flow (Fr > 1) changes abruptly to subcritical flow (Fr < 1)."),
    30: ("d", "Distribution mains are designed for the greater of the peak hourly demand and the coincident draft (maximum daily demand plus fire demand)."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "The safe bearing capacity of a soil under a shallow foundation is obtained by", ["multiplying the ultimate bearing capacity by the factor of safety", "dividing the net ultimate bearing capacity by a factor of safety and adding the overburden pressure at foundation level", "taking the load at which the first crack appears in the footing", "measuring the depth of the water table"], "b",
            "q_safe = q_nu/FOS + γDf: the net ultimate capacity is divided by a factor of safety (usually 2.5-3) and the overburden pressure is added back."),
    new_mcq(2, T, "Blistering of paint on a wall or woodwork is mainly caused by", ["moisture or vapour trapped behind the paint film", "using too little drier", "painting in dry, cool weather", "applying a primer coat"], "a",
            "Water or vapour trapped under the film expands (e.g. in sunshine) and lifts the paint into blisters; surfaces must be dry before painting."),
    new_mcq(3, T, "The elastic section modulus Z of a beam cross-section is", ["the moment of inertia multiplied by the extreme fibre distance", "the moment of inertia divided by the distance of the extreme fibre from the neutral axis", "the area divided by the depth", "the radius of gyration squared"], "b",
            "Z = I/y_max, so the bending stress at the extreme fibre is σ = M/Z; a section with large Z for its area (such as an I-section) is efficient in bending."),
]
Q += [
    saq(1, T, "A cantilever of length 3 m carries two point loads of 2 kN at the free end and 4 kN at a distance of 1 m from the free end. Find the deflection at the free end. Take E = 2 × 10⁵ N/mm² and I = 10⁸ mm⁴. (5 marks)",
        [("EI = 2 × 10⁵ × 10⁸ N mm² = 2 × 10⁴ kN m²", 1), ("Deflection from 2 kN at the free end = PL³/3EI = 2 × 27/(3EI) = 18/EI", 1.5),
         ("Deflection at the free end from 4 kN at a = 2 m from the support = Pa²(3L − a)/(6EI) = 4 × 4 × 7/(6EI) = 18.67/EI (or deflection under load + slope × 1 m)", 1.5),
         ("Total = 36.67/EI = 1.83 × 10⁻³ m ≈ 1.83 mm (downwards)", 1)],
        """EI = 2 × 10⁵ N/mm² × 10⁸ mm⁴ = 2 × 10¹³ N mm² = 2 × 10⁴ kN m².
Load 1 (2 kN at the free end, L = 3 m): δ1 = PL³/(3EI) = 2 × 3³/(3EI) = 18/EI.
Load 2 (4 kN at a = 3 − 1 = 2 m from the fixed end): deflection under the load = Pa³/(3EI) = 4 × 8/(3EI) = 10.67/EI; slope there = Pa²/(2EI) = 4 × 4/(2EI) = 8/EI; deflection at the free end = 10.67/EI + 8/EI × 1 = 18.67/EI. (Same as Pa²(3L − a)/(6EI) = 4 × 4 × 7/6EI.)
Total deflection = (18 + 18.67)/EI = 36.67/(2 × 10⁴) = 1.83 × 10⁻³ m ≈ 1.83 mm downwards."""),
    saq(2, T, "A trapezoidal channel with side slope of 1 to 1 (bed width b, flow depth d) has to be designed to convey 10 m³/s at a velocity of 2 m/s so that the amount of concrete lining for the bed and sides is the minimum (i.e. most economical trapezoidal section). Calculate the area of lining required for one metre length of canal. (5 marks)",
        [("Area A = Q/V = 10/2 = 5 m²", 1), ("Most economical section (n = 1): half top width = sloping side, b + 2d = 2d√2, so b = 0.828 d (R = d/2)", 1.5),
         ("A = (b + d)d = 1.828 d² = 5 → d = 1.654 m, b = 1.370 m", 1.5), ("Wetted perimeter P = b + 2d√2 = 6.05 m → lining ≈ 6.05 m² per metre length", 1)],
        """Required flow area A = Q/V = 10/2 = 5 m².
For the most economical trapezoidal section with side slope n = 1 (1 H : 1 V): half the top width equals the length of a sloping side, (b + 2nd)/2 = d√(1 + n²) → b + 2d = 2√2 d → b = 2d(√2 − 1) = 0.828 d (and R = d/2).
A = (b + nd)d = (0.828d + d)d = 1.828 d² = 5 → d² = 2.735 → d = 1.654 m; b = 0.828 × 1.654 = 1.370 m.
Wetted perimeter P = b + 2d√(1 + n²) = 1.370 + 2 × 1.654 × 1.414 = 1.370 + 4.677 = 6.05 m (check R = A/P = 5/6.05 = 0.83 m ≈ d/2).
Area of lining (bed and sides) for 1 m length = P × 1 = 6.05 m² per metre (freeboard lining not included)."""),
    saq(3, T, "A rectangular settling tank is to treat 1.8 million litres per day of raw water. Using a sedimentation period of 4 hours, velocity of flow as 8 cm/minute, depth of water and sediment as 4.0 m and depth of sediment as 1.0 m, find the length and width of the sedimentation tank. (5 marks)",
        [("Quantity in 4 h = 1.8 × 10⁶ L/day × 4/24 = 300 m³ (tank capacity)", 1.5), ("Length = velocity × detention time = 0.08 m/min × 240 min = 19.2 m", 1.5),
         ("Effective depth = 4.0 − 1.0 = 3.0 m; cross-section = 300/19.2 = 15.63 m²", 1), ("Width = 15.63/3.0 = 5.2 m (tank about 19.2 m × 5.2 m × 4.0 m)", 1)],
        """Flow = 1.8 × 10⁶ L/day = 1,800 m³/day. Capacity for a detention period of 4 h = 1,800 × 4/24 = 300 m³.
Length = velocity of flow × detention time = 8 cm/min × 240 min = 1,920 cm = 19.2 m.
Cross-sectional area of flow = 300/19.2 = 15.63 m².
Effective (water) depth = 4.0 − 1.0 (sediment zone) = 3.0 m, so width = 15.63/3.0 = 5.21 m ≈ 5.2 m.
Tank: about 19.2 m long × 5.2 m wide × 4.0 m deep overall (3.0 m water + 1.0 m sludge zone); a little free board is added in practice."""),
    saq(4, T, """Explain the following terms.
a) Ruling and limiting road gradients (2.5 marks)
b) B.O.D and C.O.D (2.5 marks)""",
        [("a) Ruling gradient: the maximum gradient to which the road is normally designed in a terrain (e.g. IRC hills: 5% in mountainous, 6% in steep terrain)", 1.25),
         ("a) Limiting gradient: a steeper gradient allowed for short lengths where the ruling gradient would add much cost or length (e.g. 6% mountainous, 7% steep), with exceptional gradients beyond it", 1.25),
         ("b) BOD: oxygen used by microorganisms to decompose the biodegradable organic matter (5 days at 20 °C), mg/L", 1.25),
         ("b) COD: oxygen equivalent of all organic matter oxidised chemically by a strong oxidant (potassium dichromate in acid); COD ≥ BOD, quick test (about 2-3 h)", 1.25)],
        """a) Ruling gradient is the maximum gradient within which the designer tries to keep the road profile in a given terrain - vehicles can climb it at reasonable speed; for hill roads IRC gives 5% for mountainous terrain and 6% for steep terrain. Limiting gradient is a steeper gradient permitted only over short lengths where keeping to the ruling gradient would greatly increase cost or length (IRC: 6% mountainous, 7% steep), with limits on the length of such stretches; exceptional gradients (7% and 8%) are used only in very difficult places.
b) BOD (biochemical oxygen demand) is the amount of dissolved oxygen used by microorganisms to decompose the biodegradable organic matter in water under aerobic conditions, normally measured over 5 days at 20 °C (BOD₅, mg/L). COD (chemical oxygen demand) is the amount of oxygen needed to oxidise chemically all the organic matter (biodegradable and non-biodegradable) using a strong oxidant such as potassium dichromate in acid; it takes about 2-3 hours and COD is always higher than BOD. Both measure the strength of organic pollution of wastewater."""),
]
C1 = """CASE I
As a municipal civil engineer, you have been entrusted with the task of designing the signpost at the periphery of the municipal area. To avoid obstruction and to reduce the material, you came up with the signpost configuration shown in Figure 1. The signpost consists of a 4 m by 2 m steel plate 10 mm thick, welded to a steel tube with an outside diameter of 200 mm and a wall thickness of 4 mm. The steel tube is rigidly fixed into a concrete footing (square, 1.5 m x 1.5 m, depth D). The top of the plate is 8 m above the ground. The unit weight of steel is 77 kN/m³ and the unit weight of concrete is 25 kN/m³. Take the elastic modulus of steel as 2 × 10⁵ MPa and the shear modulus of steel as 76,920 MPa. Note I = π(Do⁴ − Di⁴)/64 for a circular hollow section.
Answer the following as part of your design calculations."""
SIGN = "/papers/me/tech3-civil-2012-signpost.png"
Q += case(GROUP_TAG, 1, T, C1, image=SIGN, items=[
    ("Question 1: Determine the axial load and bending moment at the base of the signpost due to its self-weight.", 5,
     [("Plate weight = 4 × 2 × 0.01 × 77 = 6.16 kN", 1), ("Tube area = π(200² − 192²)/4 = 2,463 mm²; tube weight = 0.002463 × 8 × 77 = 1.52 kN", 1.5),
      ("Axial load = 6.16 + 1.52 ≈ 7.68 kN", 1), ("Moment from the plate's eccentric weight = 6.16 × 2.0 = 12.3 kNm (in the plane of the plate)", 1.5)],
     """Plate: volume = 4 × 2 × 0.010 = 0.08 m³; weight = 0.08 × 77 = 6.16 kN.
Tube: Di = 200 − 2 × 4 = 192 mm; A = π(200² − 192²)/4 = 2,463 mm² = 0.002463 m²; weight = 0.002463 × 8 × 77 = 1.52 kN.
Axial load at the base P = 6.16 + 1.52 = 7.68 kN (compression).
The tube is concentric, but the plate's centre of gravity is 2 m from the tube axis (half the 4 m width, tube radius neglected), so the bending moment at the base = 6.16 × 2.0 = 12.32 kNm (in the plane of the plate; about 12.9 kNm if the 0.1 m tube radius is added)."""),
    ("Question 2: If a uniform wind pressure of 1.25 kPa (kN/m²) acts over the surface of the steel plate, what is the moment and torsion generated at the base of the signpost?", 5,
     [("Wind force F = 1.25 × 4 × 2 = 10 kN acting at the plate centre", 1.5), ("Lever arm to the base = 8 − 1 = 7 m; bending moment = 10 × 7 = 70 kNm", 2),
      ("Eccentricity from the tube axis = 2 m; torsion T = 10 × 2 = 20 kNm", 1.5)],
     """Wind force on the plate F = p × A = 1.25 × (4 × 2) = 10 kN, acting at the centroid of the plate.
Height of the plate centre above the base = 8 − 2/2 = 7 m, so the bending moment at the base M = 10 × 7 = 70 kNm (about the axis in the plane of the plate).
The force acts 2 m from the tube axis, so the torque at the base T = 10 × 2 = 20 kNm."""),
    ("Question 3: By how much would the signpost twist as a result of the wind pressure acting over the plate surface? What is the deflection at the centre of the plate due to the twist if the plate is assumed to be rigid? Hint: T = JGθ/L and J = π(Ro⁴ − Ri⁴)/2 for hollow circular sections. (Since torsion is comparatively small, it can be neglected in the subsequent calculations.)", 5,
     [("J = π(100⁴ − 96⁴)/2 = 2.366 × 10⁷ mm⁴", 1.5), ("GJ = 76,920 × 2.366 × 10⁷ = 1.82 × 10¹² N mm²", 0.5),
      ("θ = TL/GJ with L = 6 m to the bottom of the rigid plate: 20 × 10⁶ × 6,000/1.82 × 10¹² = 0.066 rad ≈ 3.8° (7 m: 0.077 rad, 4.4°; accepted)", 2),
      ("Deflection at the plate centre = θ × 2 m ≈ 0.132 m (132 mm; about 154 mm with L = 7 m)", 1)],
     """Ro = 100 mm, Ri = 96 mm: J = π(100⁴ − 96⁴)/2 = π × 15.07 × 10⁶/2 = 2.366 × 10⁷ mm⁴.
GJ = 76,920 × 2.366 × 10⁷ = 1.820 × 10¹² N mm².
The torque of 20 kNm is carried by the tube between the base and the plate. Taking the rigid plate as fixed to the tube over its 2 m height, the twisting length is the 6 m below the plate:
θ = TL/(GJ) = 20 × 10⁶ × 6,000/(1.820 × 10¹²) = 0.066 rad ≈ 3.8°.
(If the length is taken to the plate centre, L = 7 m: θ = 0.077 rad ≈ 4.4°.)
Deflection (horizontal movement) of the plate centre, 2 m from the axis: Δ = θ × r = 0.066 × 2,000 ≈ 132 mm (about 154 mm with L = 7 m)."""),
    ("Question 4: Determine the minimum depth D of the concrete footing to just prevent overturning due to wind pressure. Ignore the self-weight contribution from the signpost.", 5,
     [("Weight of footing W = 25 × 1.5 × 1.5 × D = 56.25 D kN, acting 0.75 m from the toe", 1.5),
      ("Overturning moment about the toe at the footing base = 10 × (7 + D)", 1.5),
      ("56.25D × 0.75 = 10(7 + D) → 42.19D − 10D = 70 → D = 2.17 m; adopt D ≈ 2.2 m (1.66 m if the moment is taken at the top of the footing)", 2)],
     """Weight of the footing W = 25 × 1.5 × 1.5 × D = 56.25 D kN, acting at the centre, 0.75 m from the edge (toe) about which it would tip.
Overturning moment of the wind about the toe at the base of the footing = 10 × (7 + D) kNm.
Just preventing overturning: 56.25 D × 0.75 = 10 (7 + D) → 42.19 D − 10 D = 70 → D = 70/32.19 = 2.17 m.
Adopt D = 2.2 m. (If the wind moment is taken only at the top of the footing, 70 kNm, D = 70/42.19 = 1.66 m; passive soil resistance, which helps, is ignored.)"""),
    ("Question 5: If the coefficient of friction between soil and concrete footing is 0.35, will the footing dimension be safe against sliding force due to wind pressure?", 5,
     [("Vertical load: footing 25 × 1.5 × 1.5 × 2.2 = 123.75 kN (+ 7.68 kN signpost = 131.4 kN)", 2),
      ("Friction resistance = 0.35 × 123.75 = 43.3 kN (46.0 kN with the signpost)", 1.5), ("Sliding force 10 kN; FOS = 43.3/10 ≈ 4.3 > 1.5: safe", 1.5)],
     """Weight of the footing (D = 2.2 m) = 25 × 1.5 × 1.5 × 2.2 = 123.75 kN; with the signpost 123.75 + 7.68 = 131.4 kN.
Frictional resistance = μW = 0.35 × 123.75 = 43.3 kN (46.0 kN including the signpost).
Sliding force = wind force = 10 kN.
Factor of safety against sliding = 43.3/10 ≈ 4.3 > 1.5, so the footing is safe against sliding (passive pressure on the footing gives extra margin)."""),
    ("Question 6: Calculate the maximum and minimum stresses at the base of the signpost generated by the combined action of wind pressure and self-weight of the signpost. Is the given steel tube section adequate if the yield stress of steel is 600 MPa?", 6,
     [("I = π(200⁴ − 192⁴)/64 = 1.183 × 10⁷ mm⁴; Z = I/100 = 1.183 × 10⁵ mm³", 1.5),
      ("Axial stress = 7,680/2,463 = 3.1 MPa", 1), ("Moments act about perpendicular axes: resultant √(70² + 12.32²) = 71.1 kNm; bending stress = 71.1 × 10⁶/1.183 × 10⁵ ≈ 601 MPa", 1.5),
      ("σmax ≈ 604 MPa (compression), σmin ≈ −598 MPa (tension)", 1), ("Not adequate: stress reaches/exceeds 600 MPa with no factor of safety (and torsion adds shear); use a larger diameter or thicker tube", 1)],
     """Section: I = π(200⁴ − 192⁴)/64 = 1.183 × 10⁷ mm⁴; Z = I/(D/2) = 1.183 × 10⁷/100 = 1.183 × 10⁵ mm³; A = 2,463 mm².
Axial stress = P/A = 7,680/2,463 = 3.1 MPa (compression).
Bending: the wind moment (70 kNm) acts normal to the plate and the self-weight moment (12.32 kNm) in the plane of the plate, i.e. about perpendicular axes. For a circular tube the resultant is M = √(70² + 12.32²) = 71.1 kNm. Bending stress = 71.1 × 10⁶/1.183 × 10⁵ = 601 MPa.
σmax = 3.1 + 601 ≈ 604 MPa (compression); σmin = 3.1 − 601 ≈ −598 MPa (tension).
(Wind moment alone: 592 MPa, σ = 595 / −589 MPa; adding the moments directly gives 696 MPa.)
The maximum stress reaches the yield stress of 600 MPa with no factor of safety, and the torsional shear (about 85 MPa) increases the combined stress further, so the tube is NOT adequate. A larger or thicker tube (e.g. 250-300 mm diameter, 6-8 mm wall) should be used."""),
    ("Question 7: Calculate the maximum and minimum stresses exerted on the footing by the combined action of bending due to wind pressure and self-weight of the signpost.", 5,
     [("P = 7.68 + 123.75 = 131.4 kN; P/A = 131.4/2.25 = 58.4 kN/m²", 1.5),
      ("M about the footing base = 10 × (7 + 2.2) = 92 kNm; Z = 1.5³/6 = 0.5625 m³; M/Z = 163.6 kN/m² (self-weight moment 12.32/0.5625 = 21.9 kN/m² about the other axis)", 2),
      ("σmax = 58.4 + 163.6 + 21.9 ≈ 244 kN/m²; σmin ≈ −127 kN/m² (tension - the base would lift; e = 0.70 m > B/6)", 1.5)],
     """Vertical load P = signpost 7.68 + footing 123.75 = 131.4 kN; base area A = 1.5 × 1.5 = 2.25 m²; P/A = 58.4 kN/m².
Wind moment at the base of the footing M = 10 × (7 + 2.2) = 92 kNm; Z = b d²/6 = 1.5 × 1.5²/6 = 0.5625 m³; M/Z = 163.6 kN/m².
Self-weight moment of the plate 12.32 kNm about the other axis: 12.32/0.5625 = 21.9 kN/m².
σmax (corner) = 58.4 + 163.6 + 21.9 ≈ 244 kN/m²; σmin = 58.4 − 163.6 − 21.9 ≈ −127 kN/m².
(Considering the wind only: 222 and −105 kN/m².) The negative value means tension, which soil cannot take: the eccentricity e = 92/131.4 = 0.70 m is far beyond B/6 = 0.25 m, so part of the base lifts off and the true edge pressure is even higher."""),
    ("Question 8: If the allowable bearing capacity of the soil is 150 kN/m², would the foundation size of 1.5 m x 1.5 m x D (which you have calculated in Question 4 above) be adequate? What solution would you suggest to improve the foundation?", 5,
     [("Not adequate: σmax ≈ 244 kN/m² > 150 kN/m², and tension (lift-off) at the other edge", 2),
      ("Solution: widen the footing (e.g. 3.0 m x 3.0 m x 1.5 m: σ ≈ 60 / 17 kN/m², FOS overturning ≈ 6), and/or use passive resistance, a pedestal, a smaller or lower plate", 3)],
     """No. The maximum pressure (about 244 kN/m²) exceeds the allowable 150 kN/m², and the minimum is tensile, i.e. the footing would lift on one side; a footing designed to 'just' prevent overturning has no factor of safety.
Improvement: increase the plan size rather than the depth, which spreads the load and increases the lever arm of the weight. For example 3.0 m × 3.0 m × 1.5 m: W = 25 × 9 × 1.5 = 337.5 kN, P = 345.2 kN, P/A = 38.4 kN/m²; M = 10 × 8.5 = 85 kNm, Z = 3³/6 = 4.5 m³, M/Z = 18.9 kN/m² (+ 2.7 for the self-weight moment) → σmax ≈ 60 kN/m² < 150, σmin ≈ 17 kN/m² (no tension); FOS against overturning ≈ 345 × 1.5/85 ≈ 6. Other options: count the passive resistance of well-compacted backfill, use a pedestal with a wider base slab, reduce the plate area or its height, or support the plate on two posts."""),
    ("Question 9: What would be the passive force (due to passive pressure) per metre length generated in the soil due to wind pressure on the steel plate? The soil is sandy with a unit weight of 16 kN/m³ and an internal friction angle of 30°.", 6,
     [("Kp = (1 + sin 30°)/(1 − sin 30°) = 3", 2), ("Pp = ½ Kp γ D² per metre run", 2),
      ("With D = 2.2 m: Pp = 0.5 × 3 × 16 × 2.2² ≈ 116 kN/m, acting at D/3 (0.73 m) above the base (113.5 kN/m with D = 2.17 m)", 2)],
     """Rankine passive coefficient: Kp = (1 + sin φ)/(1 − sin φ) = (1 + 0.5)/(1 − 0.5) = 3.
When the wind pushes the footing sideways, the soil in front of it is compressed and develops passive pressure, increasing linearly from zero at ground level to Kp γ D at the base.
Passive force per metre length: Pp = ½ Kp γ D² = 0.5 × 3 × 16 × 2.2² = 116.2 kN/m (113.5 kN/m with D = 2.17 m), acting at D/3 = 0.73 m above the base of the footing.
Over the 1.5 m width of the footing this is about 174 kN - much larger than the 10 kN wind force, so passive resistance gives a large reserve against sliding (it needs some movement to develop, so it is usually ignored or reduced in design)."""),
    ("Question 10: List 3 possible modes of failure of the steel tube section.", 3,
     [("Any three: yielding/ plastic hinge in bending at the base; local buckling (crippling) of the thin wall on the compression side; torsional shear yielding or twisting; fatigue cracking at the base weld or plate weld from wind vibration; failure of the base connection/ anchorage; corrosion loss of section", 3)],
     """1. Flexural yielding at the base: the bending stress reaches yield and a plastic hinge forms, so the post bends over.
2. Local buckling of the thin tube wall (D/t = 200/4 = 50) on the compression side near the base, followed by collapse.
3. Torsional (shear) failure or excessive twisting under the eccentric wind load.
(Also accepted: fatigue cracking at the welds from repeated wind gusts and vibration; failure of the base connection or anchorage in the footing; loss of section by corrosion.)"""),
])
C2 = """CASE II
Part A. A culvert in the form of a circular concrete pipe is to be constructed under a main access road leading to a large residential housing colony. The culvert is to drain the storm water from the 28 acres housing area. The culvert is to be designed for the average recurrence interval (return period) of the storm of 100 years. Under flood conditions the culvert can operate under a maximum head (difference in water levels) of 4.1 m. The cross-section of the road embankment is shown in Figure 2 (road 12 m wide at the top, side slopes 2 horizontal : 1 vertical; 4 m from the road surface down to the culvert inlet and 5.4 m down to the outlet). The head loss in the culvert is related to the flow rate Q by:
H = K_ent V²/2g + f L V²/(2gD) + K_exit V²/2g
where H = hydraulic head (difference in water level) (m); K_ent = entrance loss coefficient (= 0.5 in this case); K_exit = exit loss coefficient (= 1.0 in this case); V = flow velocity in culvert (m/s); D = culvert diameter (m); f = friction factor (= 0.02 for concrete); L = length of culvert (m); g = acceleration due to gravity (9.81 m/s²); Q = VA (product of flow velocity and cross-sectional area of culvert).
The Intensity-Duration-Frequency (IDF) curves for this area, showing the relationship of intensity, duration and return period of the storm event, are given in Figure 3. The peak flow rate (m³/s) of the runoff after the storm event is given by Qp = 0.00278 C i Ad, where C = weighted rational coefficient for the drainage area (= 0.4 in this case), i = rainfall intensity (mm/hr) and Ad = drainage area (acres).
As a design engineer, you are to determine the size of concrete culvert required to drain the storm water from the housing area."""
PARTB = """Part B. A pipe culvert is to be laid under a roadway as shown in Figure 4 to allow water to pass under the road. The roadway is 10 m wide between two embankments that have vertical faces formed by concrete retaining walls; the origin of the X, Y, Z axes is at the centre of the road surface (X across the road, Y along it, Z up). The centreline of the pipe culvert is 3 m below the centre of the roadway and is laid at a skew of 20° (to the X axis in plan). The pipe culvert has a fall of 10% (1 in 10); in the elevation end B is higher than end A."""
FIGA = "/papers/me/tech3-civil-2012-culvert-embankment-idf.png"
FIGB = "/papers/me/tech3-civil-2012-culvert-plan.png"
C2Q = case(GROUP_TAG, 2, T, C2, image=FIGA, items=[
    ("Question 1 (Part A): Identify the different head losses that are possible for the culvert in general.", 2,
     [("Entrance (inlet) loss, friction loss along the barrel, exit (outlet) loss", 1.5), ("Others: losses at bends, junctions, changes of section, trash racks/ debris; velocity head", 0.5)],
     """1. Entrance loss at the inlet (K_ent V²/2g) - from contraction of flow entering the pipe; it depends on the inlet shape (headwall, bevelled, projecting).
2. Friction loss along the barrel (f L V²/2gD) - from the roughness of the pipe over its length.
3. Exit loss at the outlet (K_exit V²/2g) - the velocity head lost when the jet enters the downstream pool.
Other possible losses: bends or changes of direction, junctions, changes of cross-section, gratings or trash racks, and blockage by debris or sediment."""),
    ("Question 2 (Part A): Determine the rainfall intensity from the IDF curve of Figure 3 considering a rainfall duration of 30 minutes, and compute the peak flow rate for the housing area.", 3,
     [("From the 100-year curve at 30 min: i ≈ 98 mm/h (95-100 accepted)", 1.5), ("Qp = 0.00278 × 0.4 × 98 × 28 ≈ 3.05 m³/s", 1.5)],
     """The culvert is designed for a 100-year storm, so read the 100-year curve at 30 minutes: i ≈ 98 mm/h (just under 100 mm/h).
Qp = 0.00278 C i Ad = 0.00278 × 0.4 × 98 × 28 = 3.05 m³/s (about 3.0-3.1 m³/s for readings of 95-100 mm/h)."""),
    ("Question 3 (Part A): Determine the length of the concrete pipe from the given geometry of the embankment cross-section of Figure 2.", 5,
     [("Horizontal length of each slope = 2 × height: upstream 2 × 4 = 8 m, downstream 2 × 5.4 = 10.8 m", 2),
      ("Horizontal length = 8 + 12 + 10.8 = 30.8 m", 1.5), ("Fall = 5.4 − 4 = 1.4 m; length along the pipe = √(30.8² + 1.4²) ≈ 30.83 m ≈ 30.8 m", 1.5)],
     """The side slopes are 2 horizontal : 1 vertical.
Upstream: the culvert inlet is 4 m below the road, so the slope extends 2 × 4 = 8 m horizontally.
Downstream: the outlet is 5.4 m below the road, so the slope extends 2 × 5.4 = 10.8 m.
Horizontal length = 8 + 12 + 10.8 = 30.8 m. The pipe falls 5.4 − 4.0 = 1.4 m, so its true length L = √(30.8² + 1.4²) = 30.83 m ≈ 30.8 m."""),
    ("Question 4 (Part A): Using the peak flow rate from Question 2, solve the head loss equation for D, the culvert diameter, using the trial and check method. Obtain a value of D to the nearest 0.01 m.", 15,
     [("Equation set up: H = (V²/2g)(0.5 + 1.0 + 0.02 L/D) = 4.1 m with V = 4Q/(πD²), Q ≈ 3.05 m³/s, L ≈ 30.8 m", 4),
      ("Trials shown, e.g. D = 1.0 m: V = 3.89 m/s, H = 1.63 m (too small); D = 0.80 m: V = 6.07 m/s, H = 4.27 m > 4.1", 5),
      ("D = 0.81 m: V = 5.92 m/s, V²/2g = 1.787, factor 2.261, H = 4.04 m ≤ 4.1 m", 4),
      ("Answer: D = 0.81 m (adopt the next standard pipe size, e.g. 900 mm)", 2)],
     """H = K_ent V²/2g + f L V²/(2gD) + K_exit V²/2g = (V²/2g)(1.5 + 0.02 × 30.83/D) = 4.1 m, with V = Q/(πD²/4) and Q = 3.05 m³/s.
Trials:
D = 1.00 m: A = 0.785 m², V = 3.89 m/s, V²/2g = 0.769, factor = 1.5 + 0.617 = 2.117, H = 1.63 m < 4.1 (pipe larger than needed).
D = 0.90 m: V = 4.80 m/s, V²/2g = 1.173, factor = 2.185, H = 2.56 m < 4.1.
D = 0.80 m: V = 6.07 m/s, V²/2g = 1.878, factor = 2.271, H = 4.27 m > 4.1 (too small).
D = 0.81 m: V = 5.92 m/s, V²/2g = 1.787, factor = 2.261, H = 4.04 m ≈ 4.1 (just within the head available).
So D = 0.81 m (the exact solution is about 0.807 m; with i = 95-100 mm/h, D = 0.80-0.82 m). In practice the next standard size, e.g. a 900 mm pipe, would be used."""),
])
C2Q += case(GROUP_TAG, 2, T, C2, image=FIGB, items=[
    (PARTB + "\nQuestion 5 (Part B): Find the intersections (x, y, z coordinates of A and B) of the pipe culvert centreline with the two roadway embankments.", 15,
     [("Embankment faces at x = −5 m and x = +5 m; centre of the pipe at (0, 0, −3)", 3),
      ("Plan: y = x tan 20° → y = ±5 × 0.364 = ±1.82 m", 4), ("Horizontal distance from the centre to each wall along the pipe = 5/cos 20° = 5.32 m; rise/fall = 5.32/10 = 0.53 m", 4),
      ("A = (−5.00, −1.82, −3.53); B = (5.00, 1.82, −2.47)", 4)],
     """Take the origin at the centre of the road surface; the retaining-wall faces are at x = −5 m and x = +5 m; the pipe centreline passes through (0, 0, −3).
Plan: the pipe is skewed at 20° to the X axis, so y = x tan 20° = 0.364x. At x = ±5: y = ±1.82 m.
Horizontal distance along the pipe from the centre to each wall = 5/cos 20° = 5.321 m. With a gradient of 1 in 10 the level changes by 5.321/10 = 0.532 m; B (right) is higher and A (left) lower, as drawn.
A = (−5.00, −1.82, −3.53) m; B = (+5.00, +1.82, −2.47) m."""),
    (PARTB + "\nQuestion 6 (Part B): Find the length of the pipe culvert needed.", 10,
     [("Horizontal (plan) length = 10/cos 20° = 10.64 m", 4), ("Vertical difference between A and B = 1.064 m", 2),
      ("True length = √(10² + 3.64² + 1.064²) = √(10.64² + 1.064²) ≈ 10.70 m", 4)],
     """Using the coordinates: Δx = 10.00 m, Δy = 3.64 m, Δz = 1.064 m.
Plan length = √(10² + 3.64²) = 10.64 m (= 10/cos 20°).
True length = √(10.64² + 1.064²) = √(113.2 + 1.13) = 10.69 m ≈ 10.7 m.
(If the 10% fall is taken along the pipe, the length is 10.64/√(1 − 0.01) ≈ 10.70 m - practically the same.) A little extra is added for the pipe ends cut to the skew at the walls."""),
])
for i, x in enumerate(C2Q):  # one case: Part B questions continue the numbering
    x["key"] = f"C2Q{i + 1}"; x["pos"] = i + 1
Q += C2Q
PATTERN = STANDARD
