"""ME Technical Paper III (Subject Specialisation Paper), Mechanical Engineering, BCSE 2015 - real paper (RCSC PDF; exam
held 11 October 2015). Same layout as the 2025 Mechanical Engineering paper (the latest: 30 MCQs, 4 short answers x 5,
two 50-mark cases, answer one), so it is ADDED to the pattern.
The automatic parse lost the formula and symbol options of MCQs 11, 16, 17 and 19; they were typed again from the PDF
(11: 2, 2 pi, 1, 1/2; 16: N = n(n-1)/2, n(n+1)/2, n(n-1)/2n, (n+1)/2n; 17: #, a U-shape, an inverted U-shape, two
vertical bars crossed by a horizontal bar; 19: maximum/ yield point/ ultimate/ buckling stress over working or design
stress). Tidy-ups: MCQ 13 stray theta removed from option d; MCQ 17 'Thermblig' -> 'Therblig'; MCQ 26 '120o' -> 120°.
Repeats (already live for Mechanical Engineering; not loaded again, recorded as 2015 appearances, not padded):
- MCQ 22 (screw self-locking if its efficiency is less than 50%) = live 2025 MCQ 'Efficiency of self-locking or
  overhauling screw is'.
- MCQ 23 (flywheel arms subjected to ... due to centrifugal force) = live 2020 MCQ 'Centrifugal force acting on the rim
  causes ... on the flywheel arms.'
- MCQ 30 (shaft at 120 rpm, angular velocity) = live 2025 MCQ 'If a shaft revolves at 120rpm, its angular velocity is'.
So Part I has 27 MCQs here (22 real + 5 new).
Kept although similar to a live item: MCQ 18 (rod diameter for 50 kN at 100 N/mm2) and MCQ 27 (four-stroke engine needs
two crankshaft revolutions per cycle) - the only similar live items are NEW questions Claude wrote (2020 N6; 2022 N4 and
2024 N3), so the real RCSC items are kept. MCQ 19 (factor of safety for brittle materials; a live MCQ asks the basis for
ductile materials), MCQ 16 (number of instantaneous centres; the live MCQ asks Kennedy's theorem), MCQ 14 (name of the
angle of heel; a live motorcycle question is a numerical on the gyroscopic couple), short answer 2 (functions and
requirements of couplings; the live 2016 case designs a flanged coupling), short answer 3 (four-stroke petrol engine
cycle; live MCQs ask about ignition point and power strokes) - similar topics, different questions.
Replaced by new MCQs (marked new):
- 5 (torch in the right hand and filler rod in the left: this holds in both leftward (= forehand) and rightward welding,
  so a, c and d can all be argued) -> N1;
- 9 (stethoscope/ hammer test of welds: c 'defect-free welds give a ringing note' and d 'defective welds give a flat
  note' are both true) -> N2;
- 11 (velocity ratio of a 500/250 mm belt drive: '2' if velocity ratio = N2/N1, '1/2' if N1/N2 - textbooks use both
  conventions and both options are printed) -> N3;
- 25 (backlash 'depends upon' module, tooth profile, pressure angle or tooth thickness: backlash is produced by thinning
  the teeth, while standard tables give it by module/ centre distance - more than one option is defensible) -> N4;
- 28 (machinability 'expressed in terms of': none of the printed options is the usual measure - machinability index
  based on cutting speed for a given tool life; 'change in cutting speed' is only a loose fit) -> N5.
Kept with a note: MCQ 4 ('standing balance' = static balance); MCQ 8 (Scotch yoke usually described as converting rotary
into reciprocating (linear) motion); MCQ 17 - the therblig for grasp is drawn as an inverted U (a hand open to grasp an
object; Wikipedia, 'Therblig', https://en.wikipedia.org/wiki/Therblig) - FLAGGED for an expert to confirm against a
motion-study textbook.
Re-layout: short answers keep the printed marks (2 + 3; 2 + 3; 5; 1 + 1 + 1 + 2 - the printed i-iv are written a-d).
Section B printed no marks per part: each case is a proposal with listed contents; each listed item is one case question.
Case 1 (six items): 8 + 10 + 10 + 8 + 8 + 6 = 50. Case 2 (ten items): 5 + 5 + 5 + 5 + 8 + 5 + 4 + 4 + 4 + 5 = 50.
Figure from the paper: MCQ 14 (scooter wheel leaning on a left turn, angle theta between the wheel plane and the
vertical) - public/papers/me/tech3-mechanical-2015-heel.png (label theta read clearly).
Facts checked on the web (founder rule, 1 Dec 2026): Waste Prevention and Management Act of Bhutan 2009
(https://leap.unep.org/en/countries/bt/national-legislation/waste-prevention-and-management-act-bhutan-2009) and its
Regulation 2012 (https://www.informea.org/en/waste-prevention-and-management-regulation-2012); National Waste Management
Strategy 2019 'Zero Waste Bhutan' and the Waste Management Flagship Programme (NEC, https://nec.gov.bt/faq/waste-management;
UNCRD 3R country papers, https://uncrd.un.org/sites/default/files/10th-3r_cp_bhutan.pdf).
FLAGGED for a Mechanical Engineering expert: Case 2 model answers name Bhutan's waste bodies and laws as of 2015 and the
later strategy; the environment agency was reorganised in 2023 (Department of Environment and Climate Change), so the
marker should accept the current bodies; Bhutan's Basel Convention status is given from memory (party since 2002) -
please confirm. Short answer 4 d) uses the exact slip product (0.98 x 0.98); the textbook short cut (4% total) gives
304.76 mm - accept both.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Mechanical Engineering): BCSE 2015, batch 1"
GROUP_TAG = "mech2015"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "mechanical-engineering"
ADDS_TO_PAPER = True  # 2025 is the latest Mechanical Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2015 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Mechanical Engineering"

MCQ = r"""[
{
"n": 1,
"stem": "In concurrent engineering approach:",
"opts": [
"Most changes take place at every stage of product development",
"Most changes take place at the initial stage of product development",
"Most changes take place at the final stage of product development",
"No changes take place in the product development process"
]
},
{
"n": 2,
"stem": "What type of load is imposed upon the work material during a punching operation?",
"opts": [
"Shear load",
"Tensile load",
"Compressive load",
"Fluctuating load"
]
},
{
"n": 3,
"stem": "Sorting of manufactured components into different groups as per their sizes, and then assembling the components of one group to corresponding components of a matching group is called:",
"opts": [
"Matched assembly",
"Sorted assembly",
"Selective assembly",
"Preferred assembly"
]
},
{
"n": 4,
"stem": "When the center of gravity of a rotating body coincides with the axis upon which it revolves, the body is said to be in:",
"opts": [
"Standing balance",
"Dynamic balance",
"Circular balance",
"Revolving balance"
]
},
{
"n": 5,
"stem": "The welder holds welding torch in the right hand and filler rod in the left hand in:",
"opts": [
"Leftward welding technique",
"Rightward welding technique",
"Forehand welding method",
"In all above techniques."
]
},
{
"n": 6,
"stem": "In ..........., the rate of deformation is directly proportional to the applied shear stress:",
"opts": [
"Newtonian Fluid",
"Non-Newtonian Fluid",
"Ideal Fluid",
"Static Fluid"
]
},
{
"n": 7,
"stem": "A gear used between a driver and follower gear to maintain the direction of rotation is called:",
"opts": [
"Ring gear",
"Idler",
"Pinion",
"Sun gear"
]
},
{
"n": 8,
"stem": "Scotch Yoke Mechanism converts:",
"opts": [
"One rotary motion to another rotary motion",
"Linear motion into rotary motion",
"Rotary motion into linear motion",
"Sliding motion into rotary motion"
]
},
{
"n": 9,
"stem": "The use of stethoscope for inspection and testing of weld welds works on the principle:",
"opts": [
"Defective weld metals give good ringing note while striking",
"Defect-free meld metals give flat note while striking",
"Defect-free weld metals give good ringing note while striking",
"Defective weld metals give flat not while striking"
]
},
{
"n": 10,
"stem": "Which of the following statement is true regarding sheet metal blanking and punching:",
"opts": [
"Material cut from stock is the scrap in both blanking and punching.",
"Material cut from stock is the work piece in both blanking and punching.",
"Material cut from stock is the scrap in blanking while it is the work piece in case of punching",
"Material cut from stock is the work piece in blanking while it is the scrap in case of punching"
]
},
{
"n": 11,
"stem": "If diameters of driving and driven pulley of a belt drive are 500mm and 250mm respectively, the velocity ratio is:",
"opts": [
"2",
"2π",
"1 D.",
""
]
},
{
"n": 12,
"stem": "Acceleration of a moving body acts:",
"opts": [
"Opposite to the direction of the change in velocity",
"In the direction of the change in velocity",
"Perpendicular to the direction of change in velocity",
"Independent of the change in velocity"
]
},
{
"n": 13,
"stem": "In plant and equipment maintenance, MTBF stands for:",
"opts": [
"Mean Time Between Failures",
"Minimum Time Between Failures",
"Minimum Time Before Failures",
"Mean Time Before Failures ɵ"
]
},
{
"n": 14,
"stem": "In the adjacent diagram showing one of the wheels of a scooter taking a left turn for equilibrium, \"ɵ\" is known as:",
"opts": [
"Steering angle",
"Gyroscopic angle",
"Angle of turn",
"Angle of heel"
]
},
{
"n": 15,
"stem": "In automobile, total gyroscopic couple is positive:",
"opts": [
"When engine parts and wheels rotate in opposite direction",
"When engine parts and wheels rotate in the same direction",
"When engine parts and wheels rotate in directions perpendicular to each other",
"When the automobile comes to rest."
]
},
{
"n": 16,
"stem": "If \"N\" is the number of instantaneous centres and \"n\" is the number of bodies or links:",
"opts": [
"B.",
"",
"D.",
""
]
},
{
"n": 17,
"stem": "The Thermblig symbol for \"Grasp\" is:",
"opts": [
"#",
"C. D.",
"",
""
]
},
{
"n": 18,
"stem": "If the stress in the round mild steel rod supporting a tensile load of 50kN is limited to 100N/mm2, the diameter (d) of the rod is:",
"opts": [
"25.23mm",
"23.25mm",
"22.53mm",
"20mm"
]
},
{
"n": 19,
"stem": "For brittle materials, factor of safety is given by:",
"opts": [
"B.",
"",
"D.",
""
]
},
{
"n": 20,
"stem": "Keyway cut into the shaft",
"opts": [
"Improves the load carrying capacity of the shaft",
"Reduces the load carrying capacity of the shaft",
"Doubles the load carrying capacity of the shaft",
"Does not affect the load carrying capacity of the shaft"
]
},
{
"n": 21,
"stem": "The branch of engineering concerned with the designs, improvement and installation of integrated systems of people, materials, equipment and energy is called:",
"opts": [
"Concurrent engineering",
"Production engineering",
"Team engineering",
"Industrial Engineering"
]
},
{
"n": 22,
"stem": "A screw is said to be self locking if its efficiency is:",
"opts": [
"Less than 25%",
"Less than 50%",
"Less than 75%",
"Less than 5%"
]
},
{
"n": 23,
"stem": "The flywheel arms will be subjected to ______ due to the centrifugal force acting on it.",
"opts": [
"Shear stress",
"Compressive stress",
"Tensile stress",
"Hoop stress"
]
},
{
"n": 24,
"stem": "A leaf spring in automobiles is used.",
"opts": [
"To apply forces",
"To measure forces",
"To absorb shocks",
"To store energy"
]
},
{
"n": 25,
"stem": "The backlash for spur gears depends upon:",
"opts": [
"Module",
"Tooth profile",
"Pressure angle",
"Tooth thickness"
]
},
{
"n": 26,
"stem": "The angle of contact of the bearing with the journal in a full journal bearing is:",
"opts": [
"120o",
"180o",
"270o",
"360o"
]
},
{
"n": 27,
"stem": "Four stroke engine requires:",
"opts": [
"One crankshaft revolution per cycle",
"Two crankshaft revolutions per cycle",
"Three crankshaft revolutions per cycle",
"Four crankshaft revolutions per cycle"
]
},
{
"n": 28,
"stem": "In metal cutting, machinability is expressed in terms of:",
"opts": [
"Chip thickness ratio",
"Change in cutting speed",
"Frequency of tool breakage",
"Work completion rate"
]
},
{
"n": 29,
"stem": "Oldham's coupling is used to connect two parallel shafts:",
"opts": [
"When the distance between their axes is small",
"When the distance between their axes is large",
"When the shafts are of equal size",
"When the shafts are of different size"
]
},
{
"n": 30,
"stem": "A shaft revolving at a speed of 120rpm has an angular velocity of:",
"opts": [
"12.57 m/s",
"12.57 rpm",
"12.57 rad/s",
"12.57 degrees"
]
}
]
"""

FIX = {
    13: {"opts": ["Mean Time Between Failures", "Minimum Time Between Failures", "Minimum Time Before Failures", "Mean Time Before Failures"]},
    14: {"stem": "The diagram shows one of the wheels of a scooter taking a left turn, leaning for equilibrium. The angle θ is known as:",
         "image": "/papers/me/tech3-mechanical-2015-heel.png"},
    16: {"stem": "If N is the number of instantaneous centres in a mechanism and n is the number of bodies or links, then:",
         "opts": ["N = n(n − 1)/2", "N = n(n + 1)/2", "N = n(n − 1)/2n", "N = (n + 1)/2n"]},
    17: {"stem": "The therblig symbol for \"Grasp\" is:",
         "opts": ["#", "∪ (a U-shape)", "∩ (an inverted U-shape)", "╫ (two vertical bars crossed by a horizontal bar)"]},
    19: {"opts": ["Maximum stress / Working or design stress", "Yield point stress / Working or design stress",
                  "Ultimate stress / Working or design stress", "Buckling stress / Working or design stress"]},
    26: {"opts": ["120°", "180°", "270°", "360°"]},
}
KEY = {
    1: ("b", "In concurrent engineering design, manufacturing, quality and other functions work together from the start, so most design changes are made early (at the concept/ initial design stage), when they are cheap, instead of late in production."),
    2: ("a", "In punching (and blanking) the punch shears the sheet along the cut edge: the work material is loaded in shear (force = perimeter x thickness x ultimate shear strength)."),
    3: ("c", "Selective assembly: parts are measured and sorted into size groups, and parts from matching groups are assembled, giving close fits without very tight manufacturing tolerances."),
    4: ("a", "If the centre of gravity lies on the axis of rotation the body is in static ('standing') balance - it stays at rest in any position. Dynamic balance also needs the couples (products of inertia) to cancel."),
    6: ("a", "A Newtonian fluid obeys Newton's law of viscosity: shear stress = viscosity x rate of shear strain (velocity gradient), so the rate of deformation is directly proportional to shear stress (e.g. water, air)."),
    7: ("b", "An idler gear placed between the driver and the follower reverses the direction once more, so the follower turns in the same direction as the driver; it does not change the velocity ratio."),
    8: ("c", "The Scotch yoke (an inversion of the double slider-crank chain) converts rotary motion of the crank into reciprocating (linear) simple harmonic motion of the yoke."),
    10: ("d", "In blanking the piece punched out is the required blank (the strip left is scrap); in punching (piercing) a hole is made and the slug punched out is scrap."),
    12: ("b", "Acceleration = rate of change of velocity (a vector), so it acts in the direction of the change in velocity (e.g. towards the centre in uniform circular motion)."),
    13: ("a", "MTBF = Mean Time Between Failures = total operating time / number of failures, a measure of the reliability of repairable equipment."),
    14: ("d", "When a two-wheeler takes a turn it leans inwards; the angle θ between the wheel plane and the vertical is the angle of heel, chosen so that the gyroscopic and centrifugal couples are balanced by the weight couple."),
    15: ("b", "The total gyroscopic couple of a two-wheeler is (I_wheels x G ± I_engine) x ω x ωp: it is positive (the two add) when the engine parts rotate in the same direction as the wheels, and is reduced when they rotate in opposite directions."),
    16: ("a", "Each pair of links has one instantaneous centre, so the number of instantaneous centres N = number of pairs = n(n − 1)/2 (e.g. 6 for a four-bar chain)."),
    17: ("c", "Gilbreth's symbol for grasp is an inverted U (∩), the picture of a hand open to grasp an object. '#' is assemble, and the symbols differ for transport empty, hold and release load."),
    18: ("a", "Area A = P/σ = 50 000 N / 100 N/mm² = 500 mm²; d = √(4A/π) = √(636.6) = 25.23 mm."),
    19: ("c", "Brittle materials have no clear yield point, so the factor of safety is based on the ultimate stress: FOS = ultimate stress / working (design) stress. For ductile materials it is based on the yield stress."),
    20: ("b", "A keyway removes material and causes stress concentration, so it weakens the shaft (Moore's formula gives a shaft strength factor e = 1 − 0.2w/d − 1.1h/d, less than 1)."),
    21: ("d", "Industrial engineering is concerned with the design, improvement and installation of integrated systems of people, materials, equipment (information) and energy (definition of the Institute of Industrial Engineers)."),
    24: ("c", "Leaf (laminated) springs in vehicles absorb shocks and vibration from the road. Springs that apply forces are used in brakes and clutches, measure forces in spring balances and store energy in clocks."),
    26: ("d", "In a full journal bearing the bearing surrounds the journal completely: the angle of contact is 360°. A partial bearing has less than 180° (often 120°)."),
    27: ("b", "A four-stroke cycle (suction, compression, power, exhaust) is completed in four strokes of the piston, that is, two revolutions of the crankshaft."),
    29: ("a", "Oldham's coupling (an inversion of the double slider-crank chain) connects two parallel shafts whose axes are a small distance apart (slightly misaligned)."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "In oxy-acetylene gas welding, a neutral flame is obtained when oxygen and acetylene are supplied in the ratio of about", [
        "1 : 1", "1 : 2", "2 : 1", "3 : 1"], "a",
            "A neutral flame uses about equal volumes of oxygen and acetylene (1:1 from the cylinders; the rest of the oxygen for complete combustion comes from the air). It has a sharp inner cone and is used for most steels. Excess acetylene gives a carburising flame; excess oxygen an oxidising flame (used for brass)."),
    new_mcq(2, T, "Which non-destructive test is most suitable for finding internal defects such as porosity and slag inclusions inside a butt weld?", [
        "Dye penetrant test", "Magnetic particle test", "Radiographic (X-ray or gamma-ray) test", "Visual inspection"], "c",
            "Radiography passes X-rays or gamma rays through the weld; voids and slag show as dark areas on the film, so internal defects are found and recorded. Dye penetrant finds only surface-breaking cracks; magnetic particle testing finds surface and near-surface defects in ferromagnetic metals; ultrasonic testing is the other main volumetric method."),
    new_mcq(3, T, "A driving pulley 500 mm in diameter runs at 200 rpm and drives a pulley 250 mm in diameter by an open belt. Neglecting slip and belt thickness, the speed of the driven pulley is", [
        "100 rpm", "200 rpm", "400 rpm", "800 rpm"], "c",
            "Belt speed is the same on both pulleys: π d1 N1 = π d2 N2, so N2 = N1 x d1/d2 = 200 x 500/250 = 400 rpm."),
    new_mcq(4, T, "Backlash in a pair of meshing spur gears is", [
        "the amount by which the width of a tooth space exceeds the thickness of the engaging tooth, measured on the pitch circle",
        "the radial distance from the pitch circle to the top of the tooth",
        "the distance between the centres of the two gears",
        "the length of the path of contact"], "a",
            "Backlash is the play between meshing teeth: tooth space width minus the thickness of the mating tooth, on the pitch circle. A little backlash allows for lubrication, thermal expansion and manufacturing errors; too much causes noise and impact on reversal. The radial distance from pitch circle to tooth top is the addendum."),
    new_mcq(5, T, "The machinability index (rating) of a material is usually based on", [
        "the cutting speed that gives a set tool life, compared with that of a standard free-cutting steel",
        "the hardness of the cutting tool",
        "the melting point of the work material",
        "the number of chips produced per minute"], "a",
            "Machinability index (%) = cutting speed of the material for a given tool life (e.g. 60 min) / cutting speed of the standard free-cutting steel (AISI 1112, rated 100%) for the same tool life x 100. Machinability is also judged by tool life, cutting forces/ power and surface finish."),
    saq(1, T, """A desk fan of diameter 30 cm rotates at 200 rpm. Air enters the fan at 3 m/s parallel to the axis of rotation.
a) Draw a labelled sketch of the velocity triangle for the fan showing the air velocity (Va), the velocity of the fan blade (Vf) and the relative velocity (Vr). (2 marks)
b) Compute the relative velocity at the tip of the fan. (3 marks)""",
        [("a) Right-angled triangle: Va (3 m/s) along the axis, Vf tangential (perpendicular to the axis) at the tip, Vr as the closing side (Vr = Va − Vf as vectors); labels and right angle shown", 2),
         ("b) Tip speed Vf = πDN/60 = π x 0.3 x 200/60 = 3.14 m/s", 1),
         ("b) Vr = √(Va² + Vf²) = √(3² + 3.14²) = √18.87 = 4.34 m/s", 1.5),
         ("b) Direction: tan⁻¹(3.14/3) = about 46.3° from the axis of rotation", 0.5)],
        """a) The air approaches along the axis of the fan with absolute velocity Va = 3 m/s. The blade tip moves tangentially (perpendicular to the axis) with velocity Vf. The velocity of the air relative to the blade is Vr = Va − Vf (vector difference). The velocity triangle is therefore right-angled: draw Va along the axis, Vf at right angles to it (in the plane of rotation, at the tip), and Vr as the hypotenuse joining them, with the right angle between Va and Vf marked and each side labelled.
b) Blade tip speed: Vf = πDN/60 = π x 0.30 x 200/60 = 3.14 m/s.
Relative velocity at the tip: Vr = √(Va² + Vf²) = √(3² + 3.14²) = √(9 + 9.87) = √18.87 = 4.34 m/s.
Its direction makes an angle θ = tan⁻¹(Vf/Va) = tan⁻¹(3.14/3) = about 46.3° with the axis of rotation (about 43.7° with the plane of rotation)."""),
    saq(2, T, """Answer the following on shaft couplings.
a) Explain the function of a coupling. (2 marks)
b) Give at least three requirements of a good shaft coupling. (3 marks)""",
        [("a) A coupling joins two shafts (e.g. motor and pump/ machine) end to end permanently or semi-permanently so that torque/ power is transmitted from one to the other", 1),
         ("a) Also: allows joining of shafts made separately (transport, manufacture), allows disconnection for repair, takes up misalignment, reduces shock/ vibration, can act as a safety (overload) device", 1),
         ("b) Easy to connect and disconnect; transmits full torque; keeps shafts in alignment", 1),
         ("b) Reduces transmission of shock and vibration; allows for some misalignment (flexible coupling); no projecting parts (safety, guard)", 1),
         ("b) Simple, cheap, compact, balanced and durable; easy to maintain", 1)],
        """a) A shaft coupling is a device that connects two shafts end to end - for example, the shaft of an electric motor and the shaft of a pump, generator or gearbox - so that power and torque are transmitted from the driving shaft to the driven shaft. Couplings are needed because shafts are made in limited lengths for manufacture and transport, units are made separately (motor and machine) and must be joined, and one part may have to be disconnected for repair. A coupling may also allow for small misalignment between shafts, reduce the transmission of shock loads and vibration, introduce protection against overload (a shear-pin coupling), and change the vibration characteristics of the system.
b) Requirements of a good shaft coupling:
1. It should be easy to connect and disconnect.
2. It should transmit the full power (torque) of the shaft without slip.
3. It should hold the shafts in correct alignment and avoid slipping, or (flexible coupling) allow some misalignment.
4. It should reduce the transmission of shock loads and vibration from one shaft to the other.
5. It should have no projecting parts (bolts, nuts) or they should be covered by a guard, for safety.
6. It should be simple, cheap, compact, well balanced, durable and need little maintenance."""),
    saq(3, T, "Briefly explain the four-stroke cycle of a petrol engine. (5 marks)",
        [("Works on the Otto (constant volume) cycle; four piston strokes = two crankshaft revolutions per cycle; one power stroke per cycle; spark ignition", 1),
         ("Suction (intake) stroke: inlet valve open, exhaust closed, piston moves TDC to BDC drawing in air-petrol mixture", 1),
         ("Compression stroke: both valves closed, piston BDC to TDC compressing mixture (ratio about 8-11:1); spark plug fires near the end (just before TDC)", 1),
         ("Power (expansion) stroke: combustion at nearly constant volume raises pressure; gases push piston TDC to BDC - only stroke doing work; flywheel carries the other strokes", 1),
         ("Exhaust stroke: exhaust valve open, piston BDC to TDC pushes out burnt gases; cycle repeats (valve timing: overlap, lead/ lag)", 1)],
        """A four-stroke petrol (spark-ignition) engine works on the Otto (constant-volume) cycle. One working cycle needs four strokes of the piston, that is, two revolutions of the crankshaft, and gives one power stroke. The camshaft turns at half the crankshaft speed to open the valves.
1. Suction (intake) stroke: the inlet valve is open and the exhaust valve closed. The piston moves from top dead centre (TDC) to bottom dead centre (BDC), and the vacuum created draws a mixture of air and petrol (from the carburettor or fuel injector) into the cylinder.
2. Compression stroke: both valves are closed. The piston moves from BDC to TDC and compresses the mixture (compression ratio about 8:1 to 11:1), raising its pressure and temperature. Just before TDC the spark plug produces a spark and ignites the mixture.
3. Power (expansion) stroke: both valves stay closed. The mixture burns almost at constant volume, the pressure rises sharply, and the hot gases push the piston from TDC to BDC, turning the crankshaft through the connecting rod. This is the only stroke that does work; the flywheel stores energy to carry the engine through the other three strokes.
4. Exhaust stroke: the exhaust valve opens (near the end of the power stroke) and the piston moves from BDC to TDC, pushing the burnt gases out through the exhaust. The exhaust valve then closes, the inlet valve opens and the cycle repeats.
In practice the valves open early and close late (valve timing, with valve overlap near TDC) to improve filling and scavenging."""),
    saq(4, T, """A shaft runs at 80 rpm and drives another shaft at 150 rpm through a belt drive. The diameter of the driving pulley is 600 mm. Determine the diameter of the driven pulley in each of the following cases.
a) Neglecting belt thickness. (1 mark)
b) Taking the belt thickness as 5 mm. (1 mark)
c) Assuming a total slip of 4% for b) above. (1 mark)
d) Assuming a slip of 2% on each pulley for b) above. (2 marks)""",
        [("a) N2/N1 = d1/d2: d2 = 600 x 80/150 = 320 mm", 1),
         ("b) N2/N1 = (d1 + t)/(d2 + t): d2 + 5 = 605 x 80/150 = 322.67, d2 = 317.67 mm", 1),
         ("c) N2/N1 = (d1 + t)/(d2 + t) x (1 − s/100): d2 + 5 = 322.67 x 0.96 = 309.76, d2 = 304.76 mm", 1),
         ("d) N2/N1 = (d1 + t)/(d2 + t) x (1 − s1/100)(1 − s2/100): d2 + 5 = 322.67 x 0.98 x 0.98 = 309.89, d2 = 304.89 mm (304.76 mm if the slips are simply added)", 2)],
        """Given: N1 = 80 rpm (driver), N2 = 150 rpm (driven), d1 = 600 mm.
a) Neglecting belt thickness and slip, belt speed is the same on both pulleys: N2/N1 = d1/d2, so d2 = d1 x N1/N2 = 600 x 80/150 = 320 mm.
b) With belt thickness t = 5 mm, the effective diameters are measured to the middle of the belt: N2/N1 = (d1 + t)/(d2 + t), so d2 + 5 = (600 + 5) x 80/150 = 322.67 mm, and d2 = 317.67 mm.
c) With a total slip s = 4%: N2/N1 = [(d1 + t)/(d2 + t)] x (1 − s/100), so d2 + 5 = 605 x (80/150) x 0.96 = 309.76 mm, and d2 = 304.76 mm.
d) With slip s1 = 2% between the driver and the belt and s2 = 2% between the belt and the driven pulley: N2/N1 = [(d1 + t)/(d2 + t)] x (1 − s1/100)(1 − s2/100), so d2 + 5 = 605 x (80/150) x 0.98 x 0.98 = 322.67 x 0.9604 = 309.89 mm, and d2 = 304.89 mm. (The resultant slip is s = s1 + s2 − s1 s2/100 = 3.96%; using the approximation s = s1 + s2 = 4% gives 304.76 mm, the same as c).)"""),
]

C1 = """Case 1: Concurrent engineering proposal
The phrase "The early bird catches the worm" holds true in engineering in the modern industrialised and competitive world. Companies that are able to introduce new products and their updates early into the market thrive. Concurrent engineering is one of the tools that enable companies to achieve such advantages, if implemented and managed rightly and in time.
You are a new engineer recruited by a manufacturing company. The Chief Executive Officer (CEO) asks you to review the company's product development strategy and submit a proposal to fast-track the introduction of products into the market. Develop a concept proposal on the adoption of concurrent engineering, to be submitted to the CEO. Your proposal should cover, amongst others: the background concept of concurrent engineering; a comparison between the traditional product development method and concurrent engineering; the elements/ components of concurrent engineering; the resources required; the challenges; and relevant sketches/ flow charts."""
C2 = """Case 2: Municipal solid waste management proposal
Municipal solid waste (MSW) management is one of the growing concerns in Bhutan. If properly planned and implemented, wastes can be turned into resources; waste management is pursued as a viable business in developed countries.
As a concerned citizen of the country and a mechanical engineer, give your proposal to tackle the waste management problem in Bhutan. Your proposal should include, besides others: the definition and background of waste management; problems concerning wastes, domestic and international; the national legal and policy frameworks (Acts, Regulations, Policies and Strategies) concerning waste management and supporting waste management start-ups in Bhutan; any international legal framework concerning waste management; different solid waste management methods with their advantages and disadvantages; general principles of waste management, including the waste management hierarchy; issues in solid waste management; resources required; benefits; and challenges."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. Give the background concept of concurrent engineering for your proposal to the CEO.", 8,
       [("Definition: a systematic approach to the integrated, concurrent (parallel) design of products and their related processes - manufacture, quality, purchase, service, disposal - considering all life-cycle elements from the start (US Institute for Defense Analyses, 1986)", 3),
        ("Why: shorter product life cycles and global competition - time to market decides market share and profit; most product cost (about 70-80%) is fixed at the design stage, and late changes are very costly", 2),
        ("How: cross-functional teams (design, manufacturing, marketing, quality, suppliers, customers) work together and share information from concept; overlap of activities instead of 'over-the-wall' handovers", 2),
        ("Expected gains for the company: faster launch, fewer engineering changes and redesigns, lower cost, better quality and manufacturability, more satisfied customers", 1)],
       """Concurrent engineering (also called simultaneous engineering or integrated product development) is a systematic approach to the integrated, concurrent design of products and their related processes, including manufacture and support, which makes the developers consider all elements of the product life cycle - from concept to disposal, including quality, cost, schedule and user requirements - from the outset (the widely quoted definition from the US Institute for Defense Analyses, 1986). Instead of passing the work from one department to the next, the tasks of product design, process planning, tooling, purchasing, quality planning and marketing are carried out in parallel by a cross-functional team that shares information continuously.
Background: product life cycles have become short, customers expect customised, high-quality products, and global competition is intense; the company that reaches the market first usually gains the largest share and price premium ('the early bird catches the worm'). Studies show that about 70-80% of a product's life-cycle cost is fixed by decisions made in the design stage, while the cost of making a change rises sharply (often quoted as about ten times at each later stage) as the project moves from design to production and to the field. Traditional, sequential development finds manufacturing, quality and service problems late, causing redesign, delays and cost overruns. Concurrent engineering brings these concerns forward.
For our company this means: forming product teams that include design, production, quality, purchase, marketing, maintenance staff and key suppliers and customers; using common computer tools and databases (CAD/CAM/CAE, PDM); applying design for manufacture and assembly; and making decisions jointly at planned review points. Companies that adopted it report much shorter development times, far fewer engineering changes, lower manufacturing cost and better quality - exactly what is needed to fast-track our products to the market."""),
    it("2. Compare the traditional (sequential) product development method with concurrent engineering.", 10,
       [("Traditional: sequential 'over-the-wall' stages (marketing - design - drawing - process planning - manufacturing - quality - sales); each department works alone and passes the result on; concurrent: overlapping/ parallel stages with a cross-functional team from the start", 2),
        ("Changes: traditional - problems found late (manufacturing/ field), many engineering change orders, costly rework; CE - most changes made early on paper/ CAD when cheap", 2),
        ("Time and cost: traditional - long lead time, delayed launch, higher cost; CE - shorter time to market (often 30-50% less), lower development and life-cycle cost", 2),
        ("Communication and organisation: traditional - functional silos, little feedback, blame between departments; CE - teamwork, shared data (PDM/ CAD), suppliers and customers involved, shared responsibility", 2),
        ("Quality and product: traditional - designs hard to make/ assemble/ service; CE - design for manufacture/ assembly/ quality, better product fit to customer needs; (comparison table/ flow charts expected)", 2)],
       """Traditional (sequential, 'over-the-wall') product development: the work passes through a series of departments one after another - marketing defines the need, design engineers design the product and make drawings, the drawings are 'thrown over the wall' to manufacturing engineering for process planning and tooling, then to production, quality control, and finally sales and service. Each department works in isolation and starts only when the previous one has finished.
Concurrent engineering: the same activities are overlapped and carried out in parallel by a cross-functional team (design, manufacturing, quality, purchasing, marketing, service, suppliers and customers) from the concept stage onwards, sharing information continuously.
Comparison:
1. Organisation: sequential - functional silos, little communication, responsibility handed over; CE - multi-disciplinary team with shared responsibility for the whole product.
2. Timing of activities: sequential - one after another, long total lead time; CE - overlapping activities, much shorter development time (often 30-50% less) and earlier market entry.
3. Design changes: sequential - manufacturing, assembly, quality and service problems are found late (in production or by customers), leading to many engineering change orders and redesign loops; CE - problems are found and changes made early, at the design stage, when they are cheap.
4. Cost: sequential - high rework, scrap, tooling changes and warranty cost; CE - lower development, manufacturing and life-cycle cost.
5. Quality and manufacturability: sequential - products may be difficult to make, assemble, test or service; CE - design for manufacture, assembly, quality, maintenance and environment is built in.
6. Customer focus: sequential - customer needs may be lost along the chain; CE - customers and suppliers take part, using tools such as quality function deployment.
7. Information: sequential - paper drawings and documents passed on; CE - common databases, CAD/CAM/CAE and product data management, so all members work on the latest data.
8. Risks/ demands: sequential - simpler to manage; CE - needs more coordination, training and management support.
A flow chart contrasting the two (sequential blocks in a line vs overlapping bars in a time chart) should be included."""),
    it("3. Describe the elements/ components of concurrent engineering.", 10,
       [("Cross-functional (multi-disciplinary) product development teams with a team leader, empowered decision making, co-location", 2),
        ("Early involvement of manufacturing, suppliers and customers; voice of the customer (QFD)", 2),
        ("Design methods: design for manufacture and assembly (DFM/ DFA), design for quality/ reliability/ maintainability/ environment (DFX), robust design, value engineering, FMEA", 2),
        ("Enabling technology: CAD/ CAM/ CAE, simulation, rapid prototyping, product data management/ shared database, communication networks", 2),
        ("Process and management: parallel/ overlapping process with stage-gate reviews, project management, top management support, culture of cooperation, training, continuous improvement and performance measures", 2)],
       """1. People and organisation: cross-functional product development teams that include design, manufacturing, quality, purchasing, marketing, finance and service staff, plus key suppliers and customers; a strong team leader/ project manager; teams empowered to make decisions; co-location or good communication; a culture of cooperation, trust and shared goals; training in teamwork and the new methods.
2. Customer focus: capturing the voice of the customer early through market research and quality function deployment (QFD), which translates customer needs into engineering specifications.
3. Integrated, parallel process: product and process design carried out in overlapping stages with defined milestones and stage-gate design reviews, so downstream concerns are addressed early; clear project planning and scheduling (Gantt/ network charts).
4. Design methods and tools: design for manufacture and assembly (DFM/ DFA), design for quality, reliability, maintainability, cost and environment (DFX); failure mode and effects analysis (FMEA); value engineering; robust design (Taguchi); standardisation and modular design; group technology.
5. Technology and information systems: CAD, CAE (finite element analysis, simulation), CAM and CNC; rapid prototyping/ 3D printing and virtual prototyping; product data management (PDM/ PLM) with a single shared database so everyone uses the latest information; communication networks for the team and suppliers.
6. Supplier involvement: early supplier involvement in design, sharing of specifications, joint development of parts and tooling.
7. Management support and measurement: commitment of top management, resources, clear responsibilities, and performance measures (time to market, number of engineering changes, cost, quality) with continuous improvement."""),
    it("4. What resources will be required to adopt concurrent engineering in the company?", 8,
       [("Human resources: team leaders/ project managers, multi-skilled engineers (design, manufacturing, quality), purchasing, marketing; supplier and customer representatives; possibly CE consultant", 2),
        ("Training and change management: teamwork, CE methods (QFD, DFMA, FMEA), CAD/CAE software skills", 2),
        ("Technology: CAD/ CAE/ CAM software and computers, PDM/ PLM system, network and collaboration tools, rapid prototyping/ 3D printer, testing equipment", 2),
        ("Facilities, finance and time: co-located team rooms, budget for investment and training, management time; information and data (standards, cost databases)", 2)],
       """1. Human resources: a committed sponsor in top management; trained project managers/ team leaders; engineers from design, manufacturing, quality, maintenance and industrial engineering; people from purchasing, marketing, finance and after-sales service; representatives of key suppliers and customers; possibly an external consultant to guide the change.
2. Training and change management: training of all team members in teamwork, communication and concurrent engineering methods (QFD, DFM/ DFA, FMEA, value engineering, project management) and in the software tools; workshops to change the culture from departmental to team working.
3. Technology and equipment: computers and networks; CAD (3D modelling), CAE (analysis and simulation), CAM/ CNC programming software; a product data management or product life-cycle management system with a shared database; video conferencing and collaboration tools for remote suppliers; rapid prototyping (3D printing) and testing equipment.
4. Physical facilities: team rooms where members can be co-located or meet regularly; prototype workshop.
5. Financial resources: budget for software licences, hardware, training, consultancy and the initial extra effort during the transition; the return comes through shorter development time and fewer changes.
6. Information resources: standards, design guidelines, cost data, supplier capability data and customer feedback.
7. Time: management time for planning, reviews and monitoring; a pilot project to start with."""),
    it("5. What challenges can be expected in adopting concurrent engineering, and how would you address them?", 8,
       [("Resistance to change and departmental (silo) culture; lack of management commitment - address with top management sponsorship, awareness, a pilot project and success stories", 2),
        ("Team problems: conflicts, unclear roles, decision delays, workload of members in two roles - clear roles, team leader authority, team-based rewards", 2),
        ("Cost and skills: investment in software/ hardware and training, shortage of multi-skilled engineers - phased investment, training plan", 2),
        ("Coordination and information: managing overlapping tasks with incomplete information, data sharing, supplier confidentiality, geographical distance - PDM, project management, agreements; measuring benefits", 2)],
       """1. Resistance to change: staff used to working in their own departments may resist teamwork and sharing information; managers may fear loss of control. Address by strong top-management commitment, explaining the benefits, involving staff in planning, starting with a pilot project and publicising early successes.
2. Organisational culture and structure: functional silos, departmental loyalty and reward systems based on individual performance. Address by forming project-based teams, giving team leaders authority, and introducing team-based recognition and rewards.
3. Team management: conflicts between functions, unclear roles and responsibilities, too many meetings and slow decisions, members working for both their department and the team. Address with clear charters, roles and decision rules, trained facilitators and good meeting practice.
4. Working with incomplete information: in parallel work, downstream tasks start before upstream designs are final, which can cause rework. Address with frequent communication, design reviews, risk management and flexible (modular) designs.
5. Cost and skills: investment in CAD/CAE/PDM software, hardware and training; shortage of multi-skilled engineers in a small company/ in Bhutan. Address with phased investment, training plans and help from suppliers or consultants.
6. Information and IT: data compatibility between software, data security and confidentiality with suppliers, and internet connectivity for remote team members. Address with a common PDM system, standards and confidentiality agreements.
7. Supplier and customer involvement: suppliers may be far away or unwilling to share information. Address by building long-term partnerships.
8. Measuring results: benefits take time to show. Address by setting baseline measures (development time, number of changes, cost) and reviewing them regularly."""),
    it("6. Give relevant sketches/ flow charts for your proposal: show the traditional and the concurrent engineering product development processes.", 6,
       [("Flow chart of the traditional sequential process: need/ marketing - concept design - detailed design - process planning - production - quality/ testing - sales/ service, with feedback/ redesign loops back to design", 2),
        ("Chart of concurrent engineering: overlapping bars (time chart) or a central cross-functional team linked to design, manufacturing, quality, marketing, purchasing, suppliers, customers, with a shared database", 2),
        ("Time/ cost comparison: shorter total time; curve of cost of change rising with stage and number of changes concentrated early in CE; labels and titles", 2)],
       """Sketch 1 - Traditional sequential process (flow chart): boxes in a line, each starting only after the one before finishes: Market need/ product idea -> Concept design -> Detailed design and drawings -> Process planning and tooling -> Manufacturing -> Inspection/ testing -> Sales and service. Arrows of 'redesign' loop back from manufacturing, testing and customer complaints to the design box, showing late changes. Total time = sum of all stages.
Sketch 2 - Concurrent engineering (time chart): the same activities drawn as horizontal bars on a time axis that overlap - concept, product design, process design, tooling, production planning and marketing start almost together and run in parallel, with review points (stage gates) marked; the end point is clearly earlier than in Sketch 1 (shorter time to market).
Sketch 3 - Team structure: a central circle 'cross-functional product team' with a shared database/ PDM in the middle, connected to design, manufacturing, quality, purchasing, marketing/ customers, service and suppliers.
Sketch 4 (optional) - graphs: (a) number of design changes against time - in the traditional method most changes occur late (near production launch), in concurrent engineering they are concentrated early; (b) cost of making a change rising steeply from design to production to field.
Each sketch should have a title, labelled boxes/ axes and arrows."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. Give the definition and background of waste management.", 5,
       [("Waste: any material that is discarded or intended to be discarded because it is no longer useful to its owner (solid, liquid, gaseous; municipal, industrial, medical, hazardous, e-waste); MSW = household, commercial, institutional and street waste collected by municipalities", 1.5),
        ("Waste management: the planned control of generation, segregation, storage, collection, transport, treatment, recovery and disposal of waste to protect health and environment, including monitoring and regulation", 1.5),
        ("Background: urbanisation, population and income growth and consumerism increase waste and change its composition (more plastic, packaging, e-waste); Bhutan - rapid growth in Thimphu, Phuentsholing and other towns, landfills filling up (e.g. Memelakha), open dumping and burning", 2)],
       """Waste is any substance or object that its holder discards, intends to discard or is required to discard because it is no longer useful. It may be solid, liquid or gaseous, and is classed by source and nature as municipal (household, commercial, institutional, market and street sweepings), industrial, construction and demolition, medical (health-care), agricultural, hazardous and electronic (e-waste) waste. Municipal solid waste (MSW) is the solid waste collected and managed by municipalities and local governments.
Waste management is the planned control of the generation, segregation at source, storage, collection, transfer and transport, processing (treatment, recovery, recycling) and final disposal of waste, in a way that protects public health and the environment, conserves resources and is economically and socially acceptable; it also includes the laws, institutions, financing and public participation needed.
Background: waste has grown with population, urbanisation, rising incomes and changing lifestyles; its composition has shifted from mostly organic waste to more plastics, packaging, paper, glass, metals and e-waste. In Bhutan, rapid urban growth in Thimphu, Phuentsholing, Gelephu and other towns has increased waste generation; much of it is organic (food and garden waste), followed by paper, plastics and glass. Collection services cover mainly towns; rural areas often burn or dump waste; landfills such as Memelakha in Thimphu have been filling up; littering in public places, rivers and along roads affects health, the environment and tourism. Bhutan's response has been the Waste Prevention and Management Act 2009 and later strategies aiming at 'Zero Waste Bhutan'. Properly managed, waste can be turned into resources - compost, recycled materials and energy - and into business opportunities."""),
    it("2. Describe the problems concerning wastes, domestic as well as international.", 5,
       [("Domestic (Bhutan): rising waste volumes in towns, limited collection in rural areas, mixed (unsegregated) waste, landfills full/ poorly managed (leachate, methane, fires), littering and open burning, illegal dumping in streams and gorges", 2),
        ("Domestic: health risks (vectors, stray dogs, water contamination), damage to scenery and tourism, no local recycling industry - recyclables must be exported to India; e-waste, medical and hazardous waste; limited finance and staff", 1.5),
        ("International: huge global MSW generation (over 2 billion t/year), marine plastic pollution, climate change (landfill methane), transboundary movement/ dumping of hazardous and e-waste in poor countries, open dumps", 1.5)],
       """Domestic problems (Bhutan):
1. Rapidly growing quantities of waste in towns with urbanisation, imported packaged goods and changing lifestyles; growing plastic, e-waste and construction waste.
2. Mixed, unsegregated waste at source makes recycling and composting difficult.
3. Limited collection coverage in rural areas and small towns, irregular collection, shortage of vehicles, staff and funds.
4. Landfills (e.g. Memelakha in Thimphu) reaching capacity and often operated as open dumps - leachate polluting water, methane, fires and smoke, smell, and difficulty finding new sites in mountainous terrain.
5. Littering, open burning and illegal dumping into rivers, gorges and roadsides - harming health (flies, rats, stray dogs, water-borne disease), scenery, tourism and the national image.
6. No large recycling industry in the country: recyclables (PET, metals, paper, glass) are sorted by scrap dealers and exported to India, with high transport costs.
7. Hazardous, medical and e-waste need special handling and facilities.
8. Low public awareness and attitudes ('throw-away' habits), and weak enforcement.
International problems:
1. The world generates over 2 billion tonnes of MSW a year, expected to rise sharply by 2050; much of it in low-income countries is openly dumped or burned.
2. Plastic pollution of oceans and rivers; microplastics in food chains.
3. Landfill methane and open burning contribute to climate change and air pollution.
4. Transboundary shipment and dumping of hazardous waste and e-waste from rich to poor countries; informal recycling harms workers' health.
5. Resource depletion when materials are not recovered (linear 'take-make-dispose' economy)."""),
    it("3. Describe the national legal and policy frameworks (Acts, Regulations, Policies and Strategies) concerning waste management, including those that support waste management start-ups in Bhutan.", 5,
       [("Constitution of Bhutan (2008) Article 5 - duty of every citizen and the government to protect the environment; National Environment Protection Act 2007; Environmental Assessment Act 2000 (clearance for facilities)", 1),
        ("Waste Prevention and Management Act of Bhutan 2009 (all types of waste, 3R, segregation, implementing agencies, polluter pays, penalties for littering) and Waste Prevention and Management Regulation 2012 (amended later)", 1.5),
        ("National Waste Management Strategy (2014) and National Waste Management Strategy 2019 ('Zero Waste Bhutan'), Waste Management Flagship Programme; plastic bag ban (1999, re-enforced 2019); municipal (Thromde) rules", 1),
        ("Support for start-ups: Economic Development Policy (waste/ recycling as priority areas, incentives), Fiscal Incentives (tax holidays/ duty exemptions for recycling equipment), CSI (cottage and small industry) policy and loans, business licensing, PPP for collection (e.g. private collectors in Thimphu)", 1.5)],
       """1. The Constitution of the Kingdom of Bhutan (2008), Article 5: every Bhutanese is a trustee of the environment, and the government must protect it and prevent pollution and degradation.
2. National Environment Protection Act 2007: sets the framework for environmental protection and the role of the National Environment Commission (NEC); Environmental Assessment Act 2000 and its regulations: environmental clearance is needed for waste facilities such as landfills and recycling plants.
3. Waste Prevention and Management Act of Bhutan 2009: covers all types of waste (municipal, industrial, medical, hazardous, e-waste) and their import and export; promotes reduce-reuse-recycle and segregation at source; names the implementing agencies (thromdes/ municipalities and local governments for municipal waste, the health ministry for medical waste, etc.) with NEC as the coordinating and regulatory body; includes polluter-pays/ extended producer responsibility ideas and penalties for littering and illegal dumping.
4. Waste Prevention and Management Regulation 2012 (in force April 2012, later amended): detailed rules on segregation, collection, transport, landfill standards, medical and e-waste, littering fines and the duties of each agency.
5. Strategies and programmes: National Waste Management Strategy (2014) and the National Waste Management Strategy 2019, which aims at 'Zero Waste Bhutan' (target 2030) through partnerships with the public, industry, civil society and local governments; the Waste Management Flagship Programme (from 2019-20) for end-to-end waste management and a circular economy; the ban on plastic carry bags (1999, re-enforced 2019); thromde waste rules and fees; the national 'Clean Bhutan' and community clean-up campaigns.
6. Support for waste business start-ups: the Economic Development Policy and Fiscal Incentives (which have offered tax holidays and customs/ sales tax exemptions for recycling and green enterprises), the Cottage and Small Industry policy and start-up/ CSI loans, business licensing for scrap dealers and recyclers, and public-private partnership in collection (e.g. private firms collecting and sorting waste in Thimphu). (Marker: accept the current names of the agencies after the 2023 reorganisation, e.g. Department of Environment and Climate Change.)"""),
    it("4. Describe any international legal framework concerning waste management.", 5,
       [("Basel Convention (1989, in force 1992) on the control of transboundary movements of hazardous wastes and their disposal - prior informed consent, environmentally sound management; plastic waste amendments 2019 (Bhutan is a party)", 2),
        ("Stockholm Convention (2001) on persistent organic pollutants; Rotterdam Convention (1998) - prior informed consent for hazardous chemicals; Minamata Convention (2013) on mercury (e.g. mercury waste, lamps)", 1.5),
        ("Others: London Convention/ Protocol (dumping at sea), MARPOL Annex V (ship garbage), Bamako Convention (Africa), UN SDG 12 (12.5 reduce waste) and SDG 11.6, Paris Agreement (landfill methane), UNFCCC; regional 3R Forum in Asia (Ha Noi 3R Declaration)", 1.5)],
       """1. Basel Convention on the Control of Transboundary Movements of Hazardous Wastes and their Disposal (adopted 1989, in force 1992): controls the export and import of hazardous and other wastes through prior informed consent, requires environmentally sound management, reduction of hazardous waste generation and disposal as close as possible to the source, and treats illegal traffic as a crime; the 2019 plastic waste amendments bring most plastic waste under control; the Ban Amendment (in force 2019) bans exports of hazardous waste from developed to developing countries. Bhutan is a party (marker to confirm).
2. Stockholm Convention on Persistent Organic Pollutants (2001): elimination or restriction of POPs (e.g. some pesticides, PCBs, dioxins from open burning) and safe management of POP wastes.
3. Rotterdam Convention (1998): prior informed consent procedure for trade in certain hazardous chemicals and pesticides.
4. Minamata Convention on Mercury (2013): controls mercury use and requires environmentally sound management of mercury wastes (e.g. fluorescent lamps, thermometers, batteries).
5. Marine dumping: London Convention (1972) and Protocol (1996), and MARPOL Annex V (garbage from ships).
6. Regional and other frameworks: Bamako Convention (Africa); the Ha Noi 3R Declaration (2013-2023) of the Regional 3R Forum in Asia and the Pacific, in which Bhutan takes part; the UN Sustainable Development Goals - target 11.6 (municipal waste management) and 12.4/12.5 (sound chemical and waste management; substantially reduce waste generation by prevention, reduction, recycling and reuse); the UNFCCC and Paris Agreement (reducing landfill methane)."""),
    it("5. Describe different solid waste management methods with their advantages and disadvantages.", 8,
       [("Sanitary landfill: simple, takes all waste, gas can be recovered - but needs large land, leachate/ methane, NIMBY, finite life; open dumping is not acceptable", 1.5),
        ("Composting (aerobic, vermicomposting): suits Bhutan's high organic fraction, produces manure, cheap - needs segregation, space, odour/ quality control, market", 1.5),
        ("Anaerobic digestion/ biogas: energy plus slurry fertiliser, reduces methane - needs segregated organics, cold climate slows it, skilled operation", 1.5),
        ("Recycling and material recovery (MRF): saves resources and landfill space, jobs/ business - needs segregation, markets, transport to India, low price of some plastics", 1.5),
        ("Incineration/ waste-to-energy, pyrolysis/ gasification, RDF in cement kilns: large volume reduction (about 90%), energy - high cost, air pollution (dioxins), low calorific wet waste; open burning harmful", 2)],
       """1. Sanitary landfill (engineered disposal in lined cells, daily cover, leachate collection and gas venting/ recovery). Advantages: simple and relatively cheap; can take most kinds of waste; landfill gas can be used for energy; land can be reclaimed afterwards. Disadvantages: needs large areas of suitable land (scarce in mountainous Bhutan); leachate can pollute water; methane (a greenhouse gas) and fires; smell, pests; public opposition; finite life; wastes resources. Open dumping is the worst option and should be phased out.
2. Composting (aerobic windrows, bins, drum composters, vermicomposting). Advantages: suits Bhutan's waste, which is mainly organic; produces compost for farms and gardens; low cost, can be done at household, community or thromde level; reduces landfill volume and methane. Disadvantages: needs good segregation; space; odour and pest problems if badly operated; slower in cold climates; compost quality and markets must be ensured.
3. Anaerobic digestion (biogas). Advantages: produces biogas (cooking, electricity) and digestate fertiliser; reduces methane emissions; suitable for kitchen, market and hotel waste. Disadvantages: needs segregated organic waste and steady feeding; slower at low temperatures; higher capital cost and skilled operation.
4. Recycling and material recovery (material recovery facilities, buy-back centres, scrap dealers): Advantages: saves raw materials and energy, reduces landfill, creates jobs and business (e.g. recycled plastics products, paper, metal). Disadvantages: needs segregation and collection systems; markets and prices fluctuate; small volumes and long transport to recycling industries in India; some plastics have low value.
5. Thermal treatment - incineration with energy recovery, pyrolysis, gasification, refuse-derived fuel (RDF) co-processing in cement kilns. Advantages: reduces volume by about 90% and weight by about 70-75%; destroys pathogens (useful for medical waste); recovers energy; needs little land. Disadvantages: high capital and operating cost; air pollution (dioxins, furans, heavy metals) needs advanced controls; ash disposal; Bhutan's wet, organic waste has low calorific value; may discourage recycling. Open burning is harmful and banned.
6. Waste reduction and reuse at source (refill systems, reusable bags, deposit-refund schemes): Advantages: cheapest and best option, prevents waste; Disadvantages: needs behaviour change, policy and enforcement."""),
    it("6. Explain the general principles of waste management, including the waste management hierarchy.", 5,
       [("Waste hierarchy (most to least preferred): prevention/ reduction - reuse - recycling - recovery (composting, energy) - disposal (sanitary landfill); with a sketch of the inverted pyramid", 2),
        ("3R/ 5R principle (refuse, reduce, reuse, recycle, recover); circular economy - keep materials in use", 1),
        ("Polluter pays and extended producer responsibility; proximity and self-sufficiency principles (treat waste near its source); precautionary principle", 1),
        ("Segregation at source; integrated/ life-cycle approach; public participation and awareness; environmentally sound management", 1)],
       """Waste management hierarchy: the order of preference for managing waste, usually drawn as an inverted pyramid: (1) Prevention/ reduction - avoid producing waste (most preferred); (2) Reuse - use products again for the same or another purpose; (3) Recycling - reprocess materials into new products (including composting of organic waste); (4) Recovery - recover energy (biogas, incineration with energy recovery, RDF); (5) Disposal - safe disposal of what is left in a sanitary landfill (least preferred). Open dumping and burning are below the pyramid and not acceptable.
Other general principles:
- The 3Rs (reduce, reuse, recycle), widened to 5Rs (refuse, reduce, reuse, repurpose, recycle) and the circular economy - keep materials in use for as long as possible.
- Polluter-pays principle: those who generate waste pay for its management (user fees, fines); extended producer responsibility: producers and importers take responsibility for products at the end of life (packaging, e-waste, batteries).
- Proximity and self-sufficiency principles: waste should be managed as close as possible to where it is produced, and each country/ region should manage its own waste.
- Precautionary principle: take preventive action where there is a risk of serious harm.
- Segregation at source (wet/ dry/ hazardous) as the basis of all recovery.
- Integrated solid waste management: combining several methods and considering the whole life cycle, technical, financial, social and institutional aspects.
- Environmentally sound management, public participation, awareness and transparency."""),
    it("7. Discuss the issues pertaining to solid waste management in Bhutan.", 4,
       [("Technical: no segregation at source, limited collection coverage and vehicles, poorly operated landfills, terrain and scattered settlements, no local recycling industry", 1.5),
        ("Institutional and financial: unclear/ overlapping roles, weak enforcement and monitoring, limited budget and low or no user fees, few trained staff, limited data", 1.5),
        ("Social: public attitudes, littering, low awareness, NIMBY opposition to sites; informal sector/ scrap dealers; tourism and festivals adding waste", 1)],
       """Technical issues: waste is mostly mixed at source; collection coverage and frequency are limited outside the main towns; vehicles and equipment are few; mountainous terrain and scattered settlements make collection and transport costly; landfills are near capacity and poorly engineered; there is no large-scale recycling or treatment industry, so recyclables must go to India; medical, hazardous and e-waste need special facilities.
Institutional and financial issues: several agencies are involved (NEC/ environment department, thromdes, dzongkhags, gewogs, health and trade ministries) with overlapping roles and weak coordination; enforcement of the Act and littering fines is weak; budgets are small and user fees low; few trained waste management staff; poor data on waste quantity and composition for planning.
Social issues: public habits of littering and open burning; low awareness and willingness to segregate or pay; opposition of communities to landfill or plant sites near them (NIMBY); waste from tourism, festivals and construction; the informal scrap sector needs to be organised and protected."""),
    it("8. What resources will be required for your waste management proposal?", 4,
       [("Human: engineers, planners, technicians, collection workers, trainers/ awareness staff, entrepreneurs; training", 1),
        ("Physical/ technical: segregation bins, collection vehicles (compactors, tippers), transfer stations, material recovery facility, composting/ biogas plants, balers/ shredders, sanitary landfill cells, weighbridge", 1.5),
        ("Financial: capital from government, donors, PPP, loans; operating funds from user fees, sale of compost/ recyclables/ energy", 1),
        ("Land, information and institutional support: land for facilities, data and monitoring systems, legal backing, community participation", 0.5)],
       """1. Human resources: mechanical, civil and environmental engineers; planners; supervisors and technicians to operate plants and vehicles; collection workers and drivers; awareness and community mobilisation staff; entrepreneurs and cooperatives; training for all of them.
2. Physical and technical resources: colour-coded bins for households, institutions and public places; collection vehicles (compactor trucks, tippers, small vehicles for narrow roads); transfer stations; a material recovery facility with conveyors, balers, shredders and crushers for plastics, paper, metal and glass; composting and biogas plants; facilities for medical and e-waste; an engineered sanitary landfill with liner and leachate treatment; weighbridges; protective equipment for workers.
3. Financial resources: capital from government budget, development partners and climate/ green funds, public-private partnerships and bank loans for start-ups; operating income from user fees, tipping fees, and sale of compost, recyclables and energy.
4. Land for facilities, and approvals (environmental clearance).
5. Information and institutional resources: data on waste generation and composition, a monitoring and reporting system, clear legal backing and coordination between agencies, and the participation of communities, schools and businesses."""),
    it("9. What benefits will your proposal bring?", 4,
       [("Environmental: less pollution of land, water and air; less landfill space; lower greenhouse gas emissions; conservation of resources - supports Bhutan's environmental commitments", 1.5),
        ("Health and social: cleaner towns, fewer disease vectors and stray dogs, better quality of life, civic pride, tourism image", 1),
        ("Economic: jobs and businesses (recycling, compost, biogas, collection), saving on landfill and imports (fertiliser, LPG), revenue from recyclables; supports GNH and Zero Waste Bhutan", 1.5)],
       """Environmental benefits: less pollution of rivers, soil and air; less open burning and dumping; longer life of landfills and less land needed; lower greenhouse gas emissions (methane from landfills, CO2 saved by recycling); conservation of natural resources; support for Bhutan's commitment to remain carbon neutral and to 'Zero Waste Bhutan'.
Health and social benefits: cleaner towns and villages; fewer flies, rats and stray dogs and less disease; safer working conditions for waste workers; better quality of life and civic pride; a clean image for tourism ('high value, low volume'); environmental education of the young.
Economic benefits: new jobs and businesses for youth (collection, sorting, recycling, composting, biogas, product making); income from sale of recyclables, compost and energy; savings on imported chemical fertiliser and LPG; lower cost of landfill and health care; contribution to a circular economy and Gross National Happiness."""),
    it("10. What challenges do you expect in carrying out your proposal, and how would you address them?", 5,
       [("Public behaviour: poor segregation, littering, unwillingness to pay - awareness campaigns, schools, incentives and fines", 1),
        ("Finance and economics: high capital cost, small volumes, low prices of recyclables, transport cost to India - PPP, donor funds, incentives, value-added products", 1.5),
        ("Technical/ geographical: terrain, cold climate (slow composting/ biogas), scattered settlements, lack of skilled staff and technology - suitable technology, training, cluster approach", 1),
        ("Institutional: coordination, weak enforcement, land/ site opposition, policy continuity, data - clear roles, monitoring, community consultation", 1.5)],
       """1. Public attitudes and behaviour: people may not segregate waste, may continue littering and burning, and may be unwilling to pay fees. Address through continuous awareness campaigns (media, schools, religious and community leaders), easy segregation systems, incentives (buy-back, deposit refund) and enforcement of fines.
2. Financial viability: high capital cost of plants and vehicles; small waste volumes limit economies of scale; low and fluctuating prices for recyclables; high transport costs to recycling industries in India. Address with public-private partnerships, donor and climate funds, fiscal incentives, user fees, and making higher-value products locally (e.g. compost, recycled plastic products).
3. Technical and geographical: mountainous terrain, scattered settlements and long distances; cold climate slowing composting and biogas; shortage of skilled staff and suitable technology. Address with simple, robust technology suited to the scale, cluster/ regional facilities, and training.
4. Institutional: overlapping responsibilities and weak coordination among agencies; weak enforcement and monitoring; lack of reliable data. Address by clarifying roles, a coordination committee, a waste information system and regular monitoring.
5. Land and social acceptance: difficulty in finding sites for landfills and plants because of terrain and community opposition. Address by early consultation, environmental assessment, good design and community benefits.
6. Continuity: policies and projects may lapse when funding or leadership changes. Address by building the programme into plans and budgets with clear targets."""),
])
PATTERN = STANDARD
