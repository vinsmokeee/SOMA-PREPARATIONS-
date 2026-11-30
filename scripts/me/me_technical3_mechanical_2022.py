"""ME Technical Paper III (Subject Specialisation Paper), Mechanical Engineering, BCSE 2022 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2025 Mechanical Engineering paper (the latest), so it is ADDED to the pattern. The 2022 paper
already has this layout (30 MCQs, 4 short answers x 5, Case I 5/5/10/5/5/5/15 and Case II 10/10/10/10/5/5 = 50): no re-layout.
Formulas printed as pictures were retyped: MCQs 4, 9, 20 (and 1, 11, 28, which are replaced or simple).
Figure from the paper: MCQ 24 (activity network) - public/papers/me/tech3-mech-2022-network.png.
Repeat (already in the bank, not loaded again; recorded as a 2022 appearance): MCQ 5 (time of flight of a projectile on
an upward inclined plane = Mechanical 2025 MCQ 21). So this paper loads 29 MCQs.
Fixes: MCQ 23 "20 mm drill" printed with a diameter sign (Ø20 mm). Short answer 4 a) "300 metre diameter" read as
300 millimetre (part b) is 300 mm square). Short answer 4 gives no air density: the model answer assumes 1.2 kg/m³ and
treats 0.005 as the Fanning friction factor (Δp = 4fLρV²/2D, the usual textbook form) - check.
Replaced by new MCQs (marked new): 1 (equal elastic balls: the striking ball stops and the other moves with v - "both move
with a velocity" fits no option; the textbook key v/2 is wrong), 11 (options are friction factors, not head loss; 16/Re
(Fanning) and 64/Re (Darcy) are both correct), 13 (the definition given is of the kilocalorie, not the kilojoule),
15 (minimum cylinder temperature - textbook key "beginning of suction" is disputed; end of suction is also argued),
30 (prints MCQ 16 again word for word).
Drawing answers: short answer 2 (cam displacement diagrams), Case I question 3 (flow chart).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Mechanical Engineering): BCSE 2022, batch 1"
GROUP_TAG = "mech2022"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "mechanical-engineering"
ADDS_TO_PAPER = True  # 2025 is the latest Mechanical Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2022 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Mechanical Engineering"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]

MCQ = r"""[
{
"n": 1,
"stem": "Two balls of equal mass and of perfectly elastic material are lying on the floor. One of the balls with velocity “v” is made to struck the second ball. Both the balls after impact will move with a velocity:",
"opts": [
"v",
"c) d)",
"",
""
]
},
{
"n": 2,
"stem": "The velocity ratio in case of an inclined plane inclined at an angle θ to the horizontal and weight being pulled up the inclined plane by vertical effort is:",
"opts": [
"sin θ",
"cos θ",
"tan θ",
"cosec θ"
]
},
{
"n": 3,
"stem": "If the resultant of two equal forces has the same magnitude as either of the forces, then the angle between the two forces is:",
"opts": [
"30°",
"60°",
"90°",
"120°"
]
},
{
"n": 4,
"stem": "Moment of inertia of a circular section about an axis perpendicular to the section is:",
"opts": [
"",
"",
"",
""
]
},
{
"n": 5,
"stem": "The time of flight (t) of a projectile on an upward inclined plane is (where u = Velocity of projection, α = Angle of projection, and β = Inclination of the plane with the horizontal):",
"opts": [
"",
"",
"",
""
]
},
{
"n": 6,
"stem": "The unit of angular acceleration is:",
"opts": [
"N-m",
"m/s",
"m/s2",
"rad/s2"
]
},
{
"n": 7,
"stem": "________________ is determined based on the value of bulk modulus of a fluid.",
"opts": [
"Reynold's number",
"Froude's number",
"Mach number",
"Euler's number"
]
},
{
"n": 8,
"stem": "Kinematic viscosity is the",
"opts": [
"ratio of absolute viscosity to the density of the liquid.",
"ratio of density of the liquid to the absolute viscosity.",
"product of absolute viscosity and density of the liquid.",
"product of absolute viscosity and mass of the liquid."
]
},
{
"n": 9,
"stem": "The diameter of the nozzle (d) for maximum transmission of power is given by (where D = Diameter of pipe, f = Darcy 's coefficient of friction for pipe, and l = Length of pipe):",
"opts": [
"",
"",
"",
""
]
},
{
"n": 10,
"stem": "Coefficient of contraction is the ratio of",
"opts": [
"actual velocity of jet at vena contracta to the theoretical velocity.",
"loss of head in the orifice to the head of water available at the exit of the orifice.",
"actual discharge through an orifice to the theoretical discharge.",
"area of jet at vena contracta to the area of orifice."
]
},
{
"n": 11,
"stem": "The loss of head due to friction in a pipe of uniform diameter in which a viscous flow is taking place, is (where RN = Reynold number):",
"opts": [
"b)",
"",
"d)",
""
]
},
{
"n": 12,
"stem": "A cycle consisting of two isothermal and two isentropic processes, is known as:",
"opts": [
"Carnot cycle",
"Stirling cycle",
"Ericsson cycle",
"Joule cycle"
]
},
{
"n": 13,
"stem": "The amount of heat required to raise the temperature of __________ of water through one degree is called kilojoule.",
"opts": [
"1 g",
"10 g",
"100 g",
"1000 g"
]
},
{
"n": 14,
"stem": "A turbine is said to have an axial discharge when the steam leaves the blade tip at __________ to the direction of the blade motion.",
"opts": [
"60°",
"90°",
"180°",
"270°"
]
},
{
"n": 15,
"stem": "In a four stroke cycle, the minimum temperature inside the engine cylinder occurs at",
"opts": [
"the beginning of suction stroke.",
"the end of suction stroke.",
"the beginning of exhaust stroke.",
"the end of exhaust stroke."
]
},
{
"n": 16,
"stem": "In summer air-conditioning, the air is",
"opts": [
"cooled and humidified.",
"cooled and dehumidified.",
"heated and humidified.",
"heated and dehumidified."
]
},
{
"n": 17,
"stem": "In a four stroke cycle petrol engine, the charge is ignited at",
"opts": [
"30° before top dead centre.",
"30° after top dead centre.",
"30° before bottom dead centre.",
"30° after bottom dead centre."
]
},
{
"n": 18,
"stem": "Moderator in nuclear power plants, is a medium introduced into the fuel mass in order to",
"opts": [
"slow down the speed of fast-moving neutrons.",
"control the reaction.",
"reduce the temperature.",
"extract heat from nuclear reaction."
]
},
{
"n": 19,
"stem": "_______________ of rotary compressor is used in aeroplanes.",
"opts": [
"Centrifugal type",
"Axial flow type",
"Radial flow type",
"Centripetal type"
]
},
{
"n": 20,
"stem": "If T1 is the temperature at which the working substance receives heat, T2 is the temperature of cooling water and T3 is the evaporator temperature, the C.O.P of an absorption type refrigerator is given by:",
"opts": [
"",
"",
"",
""
]
},
{
"n": 21,
"stem": "__________________________states that the heat transfer from a hot body to a cold body is directly proportional to the surface area and difference of temperatures between the two bodies.",
"opts": [
"First law of thermodynamics",
"Newton's law of cooling",
"Newton's law of heating",
"Stefan's law"
]
},
{
"n": 22,
"stem": "Segmental chips are formed during machining of____________.",
"opts": [
"mild steel",
"cast iron",
"high speed steel",
"high carbon steel"
]
},
{
"n": 23,
"stem": "To drill a through-hole in a mild steel plate of 20 mm thick using 20 mm drill bit rotating at 500 RPM with a feed of 0.2 mm/revolution, the depth of cut required is:",
"opts": [
"0.2 mm",
"10 mm",
"20 mm",
"100 mm"
]
},
{
"n": 24,
"stem": "In the following network diagram, critical path is along ________________________.",
"opts": [
"1-2-3-4-8-9",
"1-2-3-5-6-7-8-9",
"1-2-3-4-7-8-9",
"1-2-5-6-7-8-9"
]
},
{
"n": 25,
"stem": "____________________ is mainly used with locomotive and marine boilers.",
"opts": [
"Lever safety valve",
"Dead weight safety valve",
"High steam and low water safety valve",
"Spring loaded safety valve"
]
},
{
"n": 26,
"stem": "A flywheel",
"opts": [
"converts reciprocating motion of the piston into rotary motion.",
"converts rotary motion of the crankshaft into to and fro motion of the valve rod.",
"prevents fluctuation of speed.",
"maintains engine speed uniform at all load conditions."
]
},
{
"n": 27,
"stem": "Ball bearings are usually made from",
"opts": [
"low carbon steel.",
"high carbon steel.",
"medium carbon steel.",
"high speed steel."
]
},
{
"n": 28,
"stem": "When a body moves with simple harmonic motion, the product of its periodic time and frequency is equal to:",
"opts": [
"zero",
"one",
"d) π",
""
]
},
{
"n": 29,
"stem": "__________________ is used to check the accuracy of micrometers, calipers and dial indicators.",
"opts": [
"Feeler gauge",
"Slip gauge",
"Ring gauge",
"Plug gauge"
]
},
{
"n": 30,
"stem": "In summer air-conditioning, the air is",
"opts": [
"cooled and humidified.",
"cooled and dehumidified.",
"heated and humidified.",
"heated and dehumidified."
]
}
]"""
FIX = {4: {"opts": ["πd³/16", "πd³/32", "πd⁴/32", "πd⁴/64"]},
       6: {"opts": ["N-m", "m/s", "m/s²", "rad/s²"]},
       9: {"opts": ["d = (D⁵/8fl)^(1/2)", "d = (D⁵/8fl)^(1/3)", "d = (D⁵/8fl)^(1/4)", "d = (D⁵/8fl)^(1/5)"]},
       20: {"stem": "If T₁ is the temperature at which the working substance receives heat, T₂ is the temperature of cooling water and T₃ is the evaporator temperature, the C.O.P of an absorption type refrigerator is given by:",
            "opts": ["T₁(T₂ - T₃) / [T₃(T₁ - T₂)]", "T₃(T₁ - T₂) / [T₁(T₂ - T₃)]", "T₁(T₁ - T₂) / [T₃(T₃ - T₂)]", "T₂(T₁ - T₃) / [T₃(T₁ - T₂)]"]},
       23: {"stem": "To drill a through-hole in a mild steel plate of 20 mm thick using a Ø20 mm drill bit rotating at 500 RPM with a feed of 0.2 mm/revolution, the depth of cut required is:"},
       24: {"image": "/papers/me/tech3-mech-2022-network.png"},
       28: {"opts": ["zero", "one", "π/2", "π"]}}
KEY = {
    2: ("d", "Effort moves the string length l while the load rises h = l sin θ: VR = l/h = cosec θ."),
    3: ("d", "R² = 2P²(1 + cos θ) = P² gives cos θ = -1/2, θ = 120°."), 4: ("c", "Polar moment of inertia J = πd⁴/32 (twice πd⁴/64)."),
    6: ("d", "Angular acceleration is in rad/s²."),
    7: ("c", "Mach number = V/c, and the sound speed c = √(K/ρ) depends on the bulk modulus K."), 8: ("a", "ν = μ/ρ."),
    9: ("c", "Maximum power through a nozzle when h_f = H/3, giving d = (D⁵/8fl)^(1/4)."), 10: ("d", "Cc = area of jet at vena contracta / area of orifice."),
    12: ("a", "Carnot: two isothermal and two isentropic (reversible adiabatic) processes."), 14: ("b", "Axial discharge: steam leaves at 90° to the blade motion (no whirl)."),
    16: ("b", "Summer air-conditioning cools and dehumidifies the air."), 17: ("a", "The spark occurs before TDC (about 30°) so peak pressure comes just after TDC."),
    18: ("a", "A moderator (water, graphite) slows fast neutrons to thermal speeds."), 19: ("b", "Aircraft gas turbines use axial-flow compressors."),
    20: ("b", "Ideal absorption COP = [(T₁ - T₂)/T₁] × [T₃/(T₂ - T₃)]."), 21: ("b", "Newton's law of cooling: Q = hA(T_hot - T_cold)."),
    22: ("b", "Brittle cast iron gives discontinuous (segmental) chips."), 23: ("b", "In drilling, depth of cut = D/2 = 10 mm."),
    24: ("b", "Durations: 1-2-3-5-6-7-8-9 = 3 + 4 + 0 + 3 + 4 + 6 + 4 = 24 (longest); 1-2-3-4-8-9 = 21; 1-2-3-4-7-8-9 = 22; 1-2-5-6-7-8-9 = 22."),
    25: ("d", "Spring-loaded safety valves suit moving (locomotive, marine) boilers."), 26: ("c", "A flywheel stores energy and reduces speed fluctuation within a cycle (a governor handles load changes)."),
    27: ("b", "Bearing balls are high-carbon chromium steel (e.g. 52100)."), 28: ("b", "Frequency = 1/T, so T × f = 1."), 29: ("b", "Slip gauges are the length standards used to check measuring instruments."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "A ball moving with velocity v strikes an identical ball at rest head-on. If the collision is perfectly elastic, after impact", ["both balls move with v/2", "the first ball stops and the second moves with v", "both balls stop", "the first ball rebounds with v"], "b",
            "Equal masses in a perfectly elastic head-on collision exchange velocities."),
    new_mcq(2, T, "For laminar flow in a circular pipe, the Darcy friction factor f is", ["16/Re", "64/Re", "0.316/Re^0.25", "independent of Re"], "b",
            "Hagen-Poiseuille gives f = 64/Re (the Fanning factor is 16/Re)."),
    new_mcq(3, T, "The specific heat of water is approximately", ["1 kJ/kg K", "2.1 kJ/kg K", "4.187 kJ/kg K", "9.81 kJ/kg K"], "c",
            "Raising 1 kg of water by 1 K needs about 4.187 kJ (1 kcal)."),
    new_mcq(4, T, "In a four-stroke engine, one power stroke is obtained in every", ["half revolution of the crankshaft", "one revolution of the crankshaft", "two revolutions of the crankshaft", "four revolutions of the crankshaft"], "c",
            "The four strokes take two crankshaft revolutions."),
    new_mcq(5, T, "In winter air-conditioning, the air is", ["cooled and dehumidified", "heated and humidified", "cooled and humidified", "heated and dehumidified"], "b",
            "Cold outdoor air is dry: it is heated and humidified for comfort."),
    saq(1, T, "Each wheel of a motorcycle is of 600 mm diameter and has a moment of inertia of 1.2 kg.m². The total mass of the motorcycle and the rider is 180 kg and the combined centre of mass is 580 mm above the ground level when the motorcycle is upright. The moment of inertia of the rotating parts of the engine is 0.2 kg.m². The engine speed is 5 times the speed of wheels and is in the same sense. Determine the angle of heel necessary when the motorcycle takes a turn of 35 metre radius at the speed of 54 kilometre per hour. (5 marks)",
        [("v = 15 m/s; ω_w = v/r = 50 rad/s; ω_p = v/R = 0.4286 rad/s", 1), ("Gyroscopic couple = (2I_w + G·I_e)·ω_w·ω_p·cos θ = 3.4 × 50 × 0.4286 cos θ = 72.86 cos θ N.m", 1.5),
         ("Centrifugal couple = (mv²/R)·h·cos θ = 1157.1 × 0.58 cos θ = 671.1 cos θ N.m; total overturning 744.0 cos θ", 1.5), ("Balancing couple m·g·h·sin θ = 1024.2 sin θ; tan θ = 744.0/1024.2 = 0.726, θ ≈ 36°", 1)],
        "v = 54 km/h = 15 m/s; wheel radius r = 0.3 m, so ω_w = 15/0.3 = 50 rad/s; precession ω_p = v/R = 15/35 = 0.4286 rad/s; h = 0.58 m, G = 5. Gyroscopic couple (wheels and engine): C_g = (2I_w + G·I_e)·ω_w·ω_p·cos θ = (2 × 1.2 + 5 × 0.2) × 50 × 0.4286 cos θ = 3.4 × 21.43 cos θ = 72.86 cos θ N.m. Centrifugal couple: C_c = (mv²/R)·h·cos θ = (180 × 15²/35) × 0.58 cos θ = 1157.1 × 0.58 cos θ = 671.1 cos θ N.m. Total overturning couple = 744.0 cos θ N.m. Balancing couple from the weight = m·g·h·sin θ = 180 × 9.81 × 0.58 sin θ = 1024.2 sin θ N.m. Equating: tan θ = 744.0/1024.2 = 0.7265, so the angle of heel θ ≈ 36.0° (from the vertical)."),
    saq(2, T, "What are the four classes of cam according to the motion of followers? Draw follower displacement-cam angle motion diagram for each class. (5 marks)",
        [("Four follower motions: uniform velocity, simple harmonic motion, uniform acceleration and retardation (parabolic), cycloidal motion", 2),
         ("Displacement diagrams drawn for each: straight inclined line (rise, dwell, return); cosine-shaped curve from a semicircle; two parabolic arcs meeting at mid-rise; cycloid curve (smooth, zero acceleration at ends)", 3)],
        "According to the motion of the follower, cam profiles are classed as: (1) uniform velocity - displacement rises as a straight inclined line against cam angle (with sharp corners; often modified at the ends because acceleration is infinite there); (2) simple harmonic motion - displacement follows a cosine curve, drawn by projecting equal divisions of a semicircle of diameter equal to the lift; (3) uniform acceleration and retardation - displacement is two parabolic arcs, accelerating for the first half of the rise and retarding for the second half, meeting at the mid-point; (4) cycloidal motion - displacement follows a cycloid (s = h[θ/β - sin(2πθ/β)/2π]), with zero velocity and acceleration at the start and end, best for high speeds. Each diagram (drawn) shows displacement on the vertical axis against cam angle (0-360°) with rise, dwell and return periods."),
    saq(3, T, """In Computer Numerical Control (CNC) machines programming:
a) What are G-Codes and M-Codes in programming? (1 mark)
b) List four G-Codes and describe their functions. (2 marks)
c) List four M-Codes and describe their functions. (2 marks)""",
        [("a) G-codes: preparatory codes that command tool motion/ geometry (how and where to move); M-codes: miscellaneous codes for machine functions (spindle, coolant, tool change, program stop/ end)", 1),
         ("b) Any four, e.g. G00 rapid positioning, G01 linear interpolation (feed), G02/ G03 circular interpolation CW/ CCW, G20/ G21 inch/ metric, G28 return to home, G90/ G91 absolute/ incremental, G41/ G42 cutter compensation", 2),
         ("c) Any four, e.g. M00 program stop, M03/ M04 spindle on CW/ CCW, M05 spindle stop, M06 tool change, M08/ M09 coolant on/ off, M30 program end and rewind", 2)],
        """a) G-codes (preparatory functions) tell the machine how and where to move the tool - type of motion, interpolation, units, coordinate mode. M-codes (miscellaneous functions) switch machine functions on and off - spindle, coolant, tool change, program stop and end.
b) G00 - rapid positioning (non-cutting move at maximum speed); G01 - linear interpolation (straight-line cut at the programmed feed); G02 - circular interpolation clockwise; G03 - circular interpolation counter-clockwise; also G21/G20 metric/inch units, G90/G91 absolute/incremental programming, G28 return to reference point.
c) M03 - spindle on clockwise; M05 - spindle stop; M06 - tool change; M08 - coolant on (M09 off); M30 - program end and rewind; M00 - program stop."""),
    saq(4, T, """A duct of 15 metre length passes air at the rate of 90 m³/min. Calculate the pressure drop in the duct in millimetres of water when (assume a friction factor of 0.005):
a) The duct is of circular cross-section of 300 millimetre diameter. (2.5 marks)
b) The duct is of 300 millimetre square cross-section. (2.5 marks)""",
        [("a) Q = 1.5 m³/s; A = 0.0707 m², V = 21.2 m/s; Δp = 4fLρV²/(2D) = 4 × 0.005 × 15 × 1.2 × 21.2²/(2 × 0.3) ≈ 270 Pa ≈ 27.5 mm of water (ρ_air = 1.2 kg/m³)", 2.5),
         ("b) A = 0.09 m², V = 16.67 m/s; hydraulic diameter D_h = 4A/P = 0.3 m; Δp = 4 × 0.005 × 15 × 1.2 × 16.67²/(2 × 0.3) ≈ 167 Pa ≈ 17.0 mm of water", 2.5)],
        """Q = 90/60 = 1.5 m³/s; take air density ρ = 1.2 kg/m³ and f = 0.005 (Fanning): Δp = 4fLρV²/(2D), and 1 mm of water = 9.81 Pa.
a) Circular duct D = 0.3 m: A = π/4 × 0.3² = 0.0707 m²; V = 1.5/0.0707 = 21.2 m/s. Δp = 4 × 0.005 × 15 × 1.2 × 21.2²/(2 × 0.3) = 270.2 Pa = 270.2/9.81 ≈ 27.5 mm of water.
b) Square duct 0.3 m × 0.3 m: A = 0.09 m²; V = 1.5/0.09 = 16.67 m/s; hydraulic diameter D_h = 4A/P = 4 × 0.09/1.2 = 0.3 m. Δp = 4 × 0.005 × 15 × 1.2 × 16.67²/(2 × 0.3) = 166.7 Pa ≈ 17.0 mm of water. (The square duct has a lower velocity for the same flow, so a lower pressure drop.)"""),
]
C1 = """CASE I
Answer the following questions."""
C2 = """CASE II
Industry 4.0 is considered as a new phase in the Industrial Revolution that strongly focuses on interconnectivity, automation, machine learning, and real-time data. The industrial internet of things (IIoT) and smart manufacturing which are crucial components of Industry 4.0 marries physical production and operations with smart digital technology, machine learning, and big data to create a more holistic and better-connected ecosystem for companies that focus on manufacturing and supply chain management. In order to survive and thrive, companies have realized the crucial importance of investing in Industry 4.0. Mechanical engineering is one of the main professions responsible in taking these technological advancements forward.
In view of the above, provide an in-depth description of the following with relevant facts and figures."""
Q += case("mech2022", 1, T, C1, items=[
    ("1. Define Reverse Engineering and how is it different from traditional engineering?", 5,
     [("Definition: analysing an existing product/ part to extract its design, dimensions, materials and function, to reproduce, improve or document it", 2.5), ("Difference: forward/ traditional engineering goes concept → design → product; reverse goes product → measurement/ model → design data", 2.5)],
     "Reverse engineering is the process of analysing an existing physical product, part or system - measuring, disassembling and testing it - to recover its design information (geometry, dimensions, materials, manufacturing method and function), usually to build a CAD model so that it can be reproduced, repaired, improved or documented. Traditional (forward) engineering starts from requirements and a concept, then designs, drafts and manufactures the product (idea → drawing → product); reverse engineering starts from the finished product and works back to the design data (product → measurement → model → drawing)."),
    ("2. Describe the purpose of reverse engineering.", 5,
     [("Purposes (any five): replace obsolete/ unavailable spare parts, no drawings available, redesign/ improve product, quality inspection (compare with CAD), competitor analysis/ benchmarking, interoperability, legacy documentation, custom fit (medical), digital archiving, failure analysis", 5)],
     "Reverse engineering is used to: produce spare parts when the original manufacturer no longer supplies them or drawings are lost (common for imported machines in Bhutan); create CAD data for old parts and legacy equipment; redesign and improve a product's performance, weight or cost; inspect manufactured parts by comparing scans with the CAD model; study competitors' products (benchmarking); make parts compatible with existing systems; analyse failures; produce custom-fit products such as prostheses and implants; and digitally archive cultural or engineering objects."),
    ("3. Explain reverse engineering process in detail with appropriate flow chart.", 10,
     [("Flow chart drawn: existing part → data acquisition (scanning/ measuring) → point cloud processing → surface/ CAD model → analysis/ modification → prototyping/ manufacturing → inspection/ validation", 4),
      ("Explanation of each step: contact (CMM, calipers) and non-contact (laser/ structured-light 3D scanning, CT) capture; cleaning, aligning, meshing (STL); NURBS/ parametric CAD; material analysis; FEA/ redesign; CNC/ 3D printing; comparison with original", 6)],
     "Flow chart (drawn): Existing part → Data acquisition → Data processing (point cloud → mesh) → CAD model creation → Analysis and modification → Prototype/ manufacture → Inspection and validation → Documentation. Steps: (i) Planning - decide purpose and required accuracy; study the part, disassemble assemblies. (ii) Data acquisition - contact methods (coordinate measuring machine, vernier, micrometer, height gauge) or non-contact methods (laser scanner, structured-light 3D scanner, photogrammetry, CT scanning for internal features); also material testing (hardness, spectrometry). (iii) Data processing - clean noise, merge and align scans, create a polygon mesh (STL). (iv) CAD modelling - fit surfaces (NURBS) or build a parametric solid model, apply design intent and tolerances. (v) Analysis and modification - FEA, fit checks, improvement of the design. (vi) Manufacturing - CNC machining, casting or 3D printing of a prototype or part. (vii) Inspection - compare the new part with the original or the scan (deviation map), test function, and document drawings."),
    ("4. Describe the technology and resources required to adopt reverse engineering in the field of manufacturing.", 5,
     [("Hardware: CMM, 3D laser/ structured-light scanners, CT, measuring instruments, material testing equipment; computers", 2), ("Software: scan processing (Geomagic, etc.), CAD/ CAM (SolidWorks, CATIA, Fusion), FEA; manufacturing: CNC machines, 3D printers", 2), ("People and resources: trained metrologists/ CAD designers, budget, calibrated lab, data storage, legal/ IP guidance", 1)],
     "Technology: measuring equipment (vernier calipers, micrometers, coordinate measuring machines), non-contact 3D scanners (laser, structured light), photogrammetry and industrial CT; material testing (hardness tester, spectrometer, microscope); powerful computers. Software: scan processing and meshing (e.g. Geomagic Design X), CAD/CAM (SolidWorks, CATIA, Fusion 360), FEA tools. Manufacturing equipment: CNC machining centres, 3D printers, casting/ moulding facilities. Resources: trained metrology, CAD and CAM staff; a temperature-controlled, calibrated lab; funding for equipment and maintenance; data management; and legal advice on intellectual property."),
    ("5. What are the legal and ethical challenges pertaining to reverse-engineering?", 5,
     [("Legal: patents, copyright, design rights, trade secrets, licence/ end-user agreements forbidding it, counterfeit/ trademark issues, export controls", 3), ("Ethical: copying others' innovation for profit, safety/ quality of copied parts, honesty about origin, privacy/ security misuse", 2)],
     "Legal challenges: the product may be protected by patents, registered designs, copyright (software, drawings) or trade secrets; licence and purchase agreements may forbid reverse engineering; making and selling copies can infringe trademarks or be counterfeiting; some technologies are under export controls. Reverse engineering is generally lawful for interoperability, repair, research or where no protection applies, but laws differ by country. Ethical challenges: copying someone's innovation for profit without credit; supplying copied parts of unknown quality that may be unsafe (e.g. aircraft or medical parts); being honest with customers about the origin of parts; and the misuse of the technique to defeat security."),
    ("6. What are the advantages and disadvantages of reverse engineering?", 5,
     [("Advantages: spare parts for obsolete equipment, reduced design time/ cost, product improvement, quality inspection, documentation of legacy parts, learning, competitiveness", 2.5), ("Disadvantages: legal/ IP risk, costly equipment and skilled staff, accuracy limits/ lost design intent, material/ heat treatment hard to identify, can encourage copying instead of innovation", 2.5)],
     "Advantages: keeps old machines running by recreating unavailable spare parts; shortens design time and cost; allows improvement of existing designs; supports quality inspection and documentation of legacy parts; helps learning and benchmarking; reduces dependence on foreign suppliers. Disadvantages: risk of infringing intellectual property; expensive scanners, software and skilled staff; measured geometry may not show the original design intent, tolerances, material or heat treatment exactly; errors in measurement can produce poor parts; it can discourage original innovation."),
    ("7. Describe three applications of reverse engineering with detailed explanation of the processes applied.", 15,
     [("Three applications, 5 marks each, each with the process: e.g. (i) spare parts for obsolete machinery (scan/ measure worn part, CAD, compensate wear, CNC/ casting, inspect)", 5),
      ("(ii) medical - custom implants/ prostheses (CT/ MRI or 3D scan of patient, segmentation, CAD of implant, 3D printing in titanium/ polymer, fit check)", 5), ("(iii) automotive/ aerospace design improvement or quality inspection, or cultural heritage/ software (scan, compare with CAD, FEA, redesign, validate)", 5)],
     "(i) Spare parts for obsolete machinery (e.g. a broken gear or pump impeller in a hydropower plant or factory): the worn part is cleaned and measured with a CMM or 3D scanner; worn areas are rebuilt in CAD using design intent (standard gear module, symmetry); material is identified by hardness and spectrometry; the part is CNC machined or cast and heat treated; it is inspected against the CAD model and tested in the machine.\n(ii) Medical implants and prostheses: the patient's anatomy is captured by CT/MRI or a surface 3D scan; images are segmented to form a 3D model of the bone or limb; a custom implant, prosthetic socket or surgical guide is designed in CAD to fit exactly; it is 3D printed (titanium by laser powder-bed fusion or polymer), finished, sterilised and checked for fit.\n(iii) Automotive/ aerospace product improvement and inspection: a competitor's or existing component is scanned; the mesh is converted to a parametric CAD model; FEA and CFD identify weaknesses; the design is improved (lighter, stronger) and prototyped by 3D printing; production parts are later scanned and compared with CAD in a colour deviation map for quality control. (Other valid examples: digital preservation of cultural artefacts, moulds and dies, software reverse engineering for interoperability.)"),
])
Q += case("mech2022", 2, T, C2, items=[
    ("1. Evolution of Industry from 1.0 to 4.0.", 10,
     [("Industry 1.0 (late 18th century): water and steam power, mechanised production (textiles, steam engine)", 2.5), ("Industry 2.0 (late 19th - early 20th century): electricity, mass production, assembly lines (Ford 1913), division of labour", 2.5),
      ("Industry 3.0 (1970s): electronics, computers, PLCs, automation, IT, CNC/ robots", 2.5), ("Industry 4.0 (2011 onwards, term from Germany): cyber-physical systems, IoT/ IIoT, cloud, big data, AI, digital twins, additive manufacturing - connected, self-optimising factories", 2.5)],
     "Industry 1.0 (from about 1760-1780): mechanisation using water and steam power - the steam engine and mechanical looms moved production from homes to factories. Industry 2.0 (about 1870-1914): electricity and the internal combustion engine enabled mass production on assembly lines (e.g. Ford's moving assembly line, 1913), standardisation and division of labour. Industry 3.0 (from about 1969-1970s): electronics and information technology automated production - programmable logic controllers (the first PLC 1969), computers, CNC machines and industrial robots. Industry 4.0 (term introduced in Germany in 2011): cyber-physical systems that connect machines, products and people through the Industrial Internet of Things, cloud computing, big data analytics, artificial intelligence, digital twins, advanced robotics and additive manufacturing, giving real-time, self-optimising and customised production. (Industry 5.0 is now discussed - human-centric, sustainable and resilient.)"),
    ("2. Industrial Internet of Things (IIoT).", 10,
     [("Definition: network of sensors, instruments, machines and controllers in industry connected to the internet/ cloud to collect, exchange and analyse data", 3), ("Architecture: sensors/ actuators → connectivity (gateways, protocols MQTT, OPC UA, 5G) → edge/ cloud platform → analytics/ AI → applications/ dashboards", 3),
      ("Applications and benefits: predictive maintenance, remote monitoring, asset tracking, energy management, quality control, reduced downtime; challenges: cybersecurity, interoperability, cost, skills", 4)],
     "The Industrial Internet of Things (IIoT) is the use of connected sensors, instruments, machines and control systems in industry, linked through networks to cloud or edge computing, so that data can be collected, exchanged and analysed in real time to improve operations. Architecture: (1) devices - sensors (temperature, vibration, pressure, flow) and actuators on machines; (2) connectivity - gateways and industrial protocols (OPC UA, MQTT, Modbus, wireless, 5G); (3) edge and cloud platforms for storage and processing; (4) analytics and AI; (5) applications such as dashboards, alarms and digital twins. Applications: predictive maintenance (vibration analysis warns before bearings fail), remote monitoring of plants (e.g. hydropower stations, ferro-alloy furnaces), energy management, asset tracking, quality control and supply-chain visibility. Benefits: less downtime, higher productivity, lower energy use, safer work. Challenges: cybersecurity, integration of old machines, cost, data management and skills."),
    ("3. How Smart Manufacturing is different from traditional manufacturing?", 10,
     [("Traditional: manual/ isolated machines, fixed lines, paper records, reactive maintenance, decisions on experience, mass production, limited visibility", 4), ("Smart: connected machines and sensors, real-time data, automation/ robotics, AI-based decisions, predictive maintenance, flexible/ customised production, digital twins, integrated supply chain, energy efficiency", 4),
      ("Comparison with examples/ facts (e.g. downtime, productivity, quality)", 2)],
     "Traditional manufacturing relies on standalone machines operated manually or with isolated automation, fixed production lines for mass production, paper-based records, periodic inspection, reactive or time-based maintenance, decisions based on experience, and little visibility of what is happening across the plant or supply chain. Smart manufacturing connects machines, products and people through sensors and networks; real-time data and analytics drive decisions; AI and machine learning optimise processes and predict quality problems; maintenance is predictive; robots and cobots automate tasks; digital twins simulate production; production is flexible enough for small batches and customised products; and the factory is integrated with suppliers and customers (ERP/MES). As a result smart factories typically report less unplanned downtime, higher overall equipment effectiveness, better quality, lower energy use and faster response to demand."),
    ("4. Relevant sectors to adopt Industry 4.0 with justifications.", 10,
     [("Sectors with justification (any four or five, about 2 marks each): hydropower/ energy (remote monitoring, predictive maintenance of turbines), manufacturing - ferro-alloys, cement, steel (process control, energy efficiency), agriculture and food processing (smart farming, traceability), mining (automation, safety), construction (BIM, prefabrication), healthcare (smart devices), transport and logistics (fleet tracking)", 10)],
     "Hydropower and energy: turbines, generators and transmission lines can be monitored remotely with sensors and predictive maintenance, reducing outages; smart grids balance supply and demand. Heavy industry (ferro-alloys, cement, steel, calcium carbide): sensors and automated process control cut energy use - the largest cost - and improve quality and safety. Agro-processing and food: automated processing, cold-chain monitoring and traceability raise quality for export. Mining: automation and remote monitoring improve safety and productivity. Construction: BIM, prefabrication and drones speed up projects and reduce waste. Healthcare and pharmaceuticals: connected equipment and precise production. Transport and logistics: GPS fleet tracking and route optimisation. These sectors have high-value assets, energy-intensive processes or safety risks, so data-driven automation gives the largest return."),
    ("5. Benefits of adopting an Industry 4.0 Model.", 5,
     [("Benefits: higher productivity/ efficiency, less downtime (predictive maintenance), better quality, flexibility/ customisation, lower energy and material use, real-time decisions, safer workplaces, supply-chain visibility, new business models, competitiveness", 5)],
     "Higher productivity and efficiency through automation and optimisation; less unplanned downtime through predictive maintenance; better and more consistent quality; flexible, customised production in small batches; lower energy, material and inventory costs; real-time, data-based decision making; safer workplaces as robots take over dangerous tasks; transparency across the supply chain; new services and business models; and greater competitiveness in export markets."),
    ("6. What are the Challenges and how to overcome it to adopt Industry 4.0.", 5,
     [("Challenges: high investment, lack of skilled people, cybersecurity, legacy equipment/ interoperability, poor connectivity/ infrastructure, data management, resistance to change, small scale of firms", 2.5), ("Solutions: phased pilots, government incentives/ financing, training and curriculum (TVET, colleges), cybersecurity standards, open standards/ retrofitting sensors, better broadband, partnerships with technology providers, change management", 2.5)],
     "Challenges: high initial investment; shortage of skilled engineers and technicians in data, automation and IT; cybersecurity risks; old machines that cannot easily connect and incompatible standards; unreliable connectivity; managing large amounts of data; resistance to change and fear of job loss; and small firms with limited capital. Overcoming them: start with small pilot projects with clear returns and scale up; government incentives, tax relief and low-interest financing; train and reskill workers through TVET institutes and colleges; adopt cybersecurity standards and policies; retrofit sensors to existing machines and use open standards (OPC UA); improve broadband and data infrastructure; partner with technology providers and universities; and manage change by involving workers."),
])
for x in Q:
    if x.get("key") in ("S2", "C1Q3"):
        x["issues"] = DRAW
PATTERN = STANDARD
