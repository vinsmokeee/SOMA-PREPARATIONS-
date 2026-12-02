"""ME Technical Paper III (Subject Specialisation Paper), Mechanical Engineering, BCSE 2019 - real paper (PDF sent by the
founder; exam held 13 October 2019). Same layout as the 2025 Mechanical Engineering paper (the latest: 30 MCQs, 4 short
answers x 5, two 50-mark cases, answer one), so it is ADDED to the pattern.
Case marks: the paper printed no part marks for Section B. Case I (five systems) - 10 marks each (5 x 10 = 50). Case II
(four aspects of a hospital HVAC system) - 15 (types, advantages, disadvantages and costs) + 10 (components) + 10
(selection criteria and justification) + 15 (load determination) = 50.
Case I asks for "two examples of how a mechanical engineer would be involved in their design, analysis, manufacturing
and testing": read as examples covering each of the four stages for each system (key points give 2.5 marks a stage).
Short answer 2 ("the two general power plant cycles") is answered as gas power cycles and vapour power cycles; an
examiner may also accept open and closed cycles - the model answer mentions this.
Formulas printed as pictures or lost in the text were retyped: MCQ 1 (x 10⁶ kgf/cm²), MCQ 11 (the four weld formulas,
read from the PDF: 5.66T, 2.83T, 4.242T and 3.653T over πsD²). MCQ 6 printed option d "negative displacement
compressors" (a stray line from another question) - replaced by the distractor "independent of"; MCQ 23 stem adds
"at standard atmospheric pressure". Spelling fixed: "MACHANICAL" (header), MCQ 10 "ration" -> ratio.
Repeats (already in the bank, not loaded again; recorded as 2019 appearances, not padded): MCQ 3 ("Gum metal" - a
misprint for gun metal; the composition of gun metal = Mechanical 2020 MCQ 9, Admiralty gun metal), MCQ 5 (force to
punch a hole = π d t fsu, live MCQ), MCQ 13 (power of shafts of the same material ∝ d³ - Mechanical 2025 MCQ 1), MCQ 30
(mitre gears = Mechanical 2020 MCQ 5). So this paper loads 26 MCQs.
Similar topic kept (not the same question): Case II (hospital HVAC - types, components, selection and load; the 2023
HVAC case asks general design principles and best practice), short answer 4 (cold store power from a COP of one third
of Carnot; live MCQ asks only a Carnot COP).
Replaced by new MCQs (marked new): 8 (pressure vessel design - "circumferential" and "tangential" stress are the same
stress, so b and d are both right), 15 (thread for power transmission in either direction - square and Acme threads
both serve), 16 (belt speed - textbooks give a coefficient of friction that rises with speed (a), and power also rises
with speed up to the maximum-power speed (c)), 18 (falling flow area - the energy line slopes down in every case, and the
hydraulic gradient line also falls, so c and d both right), 25 (air refrigeration cycle - used both for aircraft air
conditioning and in gas liquefaction cycles).
MCQ 24 (reduced ambient system: two cooling turbines and one heat exchanger) follows the standard refrigeration text
(Khurmi and Gupta, Refrigeration and Air Conditioning, aircraft air refrigeration systems); a web search found no other
source - an expert should confirm.
No figures (MCQ 11's formulas were retyped).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Mechanical Engineering): BCSE 2019, batch 1"
GROUP_TAG = "mech2019"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "mechanical-engineering"
ADDS_TO_PAPER = True  # 2025 is the latest Mechanical Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Mechanical Engineering"

MCQ = r"""[
{
"n": 1,
"stem": "The modulus of elasticity for mild steel is approximately",
"opts": [
"0.1 x 106 kgf/cm2.",
"0.8 x 106 kgf/cm2.",
"1.1 x 106 kgf/cm2.",
"2.1 x 106 kgf/cm2."
]
},
{
"n": 2,
"stem": "Newton’s second law of motion when applied to rotating bodies states that",
"opts": [
"torque is directly proportional to the rate of change of angular momentum.",
"torque is inversely proportional to the rate of change of angular momentum.",
"angular momentum is inversely proportional to torque.",
"angular velocity is inversely proportional to torque."
]
},
{
"n": 3,
"stem": "Gum metal is an alloy of",
"opts": [
"copper, zinc and tin.",
"copper, zinc and manganese.",
"copper and aluminium.",
"copper, tin and phosphorus."
]
},
{
"n": 4,
"stem": "Parts of circular cross-section which are symmetrical about the axis of rotation are produced by",
"opts": [
"Hot forging",
"Hot spinning",
"Hot extrusion",
"Hot drawing"
]
},
{
"n": 5,
"stem": "When a hole of diameter ‘d’ is punched in a metal plate of thickness ’t’, the force required to punch a hole is equal to",
"opts": [
"d.t.fsu",
"π.d.t. fsu",
"π.d2fsu",
"π.d2t where ‘fsu’ is the ultimate shear strength of the plate’s material"
]
},
{
"n": 6,
"stem": "The torsional shear stress on any cross-section normal to the axis is _______________ to the distance from the centre of the axis.",
"opts": [
"inversely proportional",
"directly proportional",
"equal",
"negative displacement compressors"
]
},
{
"n": 7,
"stem": "Stress concentration factor is determined as",
"opts": [
"the ratio of maximum stress to the endurance limit.",
"the ratio of nominal stress to the endurance limit.",
"the ratio of maximum stress to the nominal stress.",
"the ratio of nominal stress to the maximum stress."
]
},
{
"n": 8,
"stem": "Design of pressure vessel is based on",
"opts": [
"longitudinal stress.",
"circumferential stress.",
"shear stress.",
"tangential stress."
]
},
{
"n": 9,
"stem": "________________ is used to join pipes which are buried in the earth.",
"opts": [
"Nipple joint",
"Coupler joint",
"Union joint",
"Spigot and socket joint"
]
},
{
"n": 10,
"stem": "If the tearing efficiency of a riveted joint is 50%, the ration of diameter of rivet hole to the pitch of rivets is",
"opts": [
"0.25",
"0.50",
"0.75",
"1.00"
]
},
{
"n": 11,
"stem": "When a circular rod welded to a rigid plate by a circular fillet weld is subjected to a twisting moment T, then the maximum shear stress is given by",
"opts": [
"b)",
"",
"d) Where “D” is the diameter of the rod and “s” is the size of weld.",
""
]
},
{
"n": 12,
"stem": "The taper on a rectangular sunk key is",
"opts": [
"1 in 16",
"1 in 32",
"1 in 48",
"1 in 100"
]
},
{
"n": 13,
"stem": "Two shafts A and B are made of same materials and the diameter of shaft A is twice as that of shaft B. If shaft B can transmit 1MW of power, shaft A can transmit a power of",
"opts": [
"0.5 MW",
"2 MW",
"4 MW",
"8 MW"
]
},
{
"n": 14,
"stem": "A connecting rod is designed using",
"opts": [
"Euler’s formula.",
"Rankine’s formula.",
"Johnson’s straight line formula.",
"Johnson’s parabolic formula."
]
},
{
"n": 15,
"stem": "The screw thread adopted for transmission of power in either direction is",
"opts": [
"acme threads.",
"square threads.",
"buttress threads.",
"multiple threads."
]
},
{
"n": 16,
"stem": "When the speed of belt increases",
"opts": [
"the coefficient of friction between the belt and pulley increases.",
"the coefficient of friction between the belt and pulley decreases.",
"the power transmitted will increase.",
"the power transmitted will decrease."
]
},
{
"n": 17,
"stem": "The rocker arm is used to actuate the inlet and exhaust valves motion as directed by the",
"opts": [
"cam and follower.",
"crank.",
"crankshaft.",
"piston."
]
},
{
"n": 18,
"stem": "In a flow along a varying flow cross section, as the area decreases",
"opts": [
"the energy line will slope up.",
"the hydraulic gradient line will slope up.",
"the hydraulic gradient line will slope down.",
"the energy line will slope down."
]
},
{
"n": 19,
"stem": "In which stage does the measurement system come into contact with the measurand or the quantity to be measured?",
"opts": [
"Signal processor stage",
"Transducer stage",
"Output stage",
"Signal conditioning stage"
]
},
{
"n": 20,
"stem": "When the discharge pressure is too high in a refrigeration system, high pressure control is installed to",
"opts": [
"stop the cooling fan.",
"stop the water circulating pump.",
"regulate the flow of cooling water.",
"stop the compressor."
]
},
{
"n": 21,
"stem": "The force of gravitation between two bodies will be inversely proportional to the square of the distance between their centre of masses if the bodies are",
"opts": [
"of constant densities.",
"spherical.",
"of any arbitrary shape.",
"of same shape, sizes and orientation."
]
},
{
"n": 22,
"stem": "ASHRAE stands for",
"opts": [
"Australian Society of Heating, Refrigerating and Air-conditioning Engineers.",
"American Standards for Heating, Refrigerating and Air-conditioning Engineers.",
"American Society of Heating, Refrigerating and Air-conditioning Engineers.",
"Australian Standards for Heating, Refrigerating and Air-conditioning Engineers."
]
},
{
"n": 23,
"stem": "Boiling point of water is",
"opts": [
"211 degrees Fahrenheit",
"112 degrees Fahrenheit",
"212 degrees Fahrenheit",
"221 degrees Fahrenheit"
]
},
{
"n": 24,
"stem": "The reduced ambient air cooling system has",
"opts": [
"one cooling turbine and one heat exchanger.",
"one cooling turbine and two heat exchangers.",
"two cooling turbines and one heat exchanger.",
"two cooling turbines and two heat exchangers."
]
},
{
"n": 25,
"stem": "Air refrigeration cycle is used in",
"opts": [
"commercial refrigerators.",
"domestic refrigerators.",
"air conditioning.",
"gas liquefaction."
]
},
{
"n": 26,
"stem": "Rocker arm of ____________ should be used in high speed engines.",
"opts": [
"circular",
"rectangular section",
"I-Section",
"T-Section"
]
},
{
"n": 27,
"stem": "The contact ratio for gears is",
"opts": [
"one.",
"less than one.",
"greater than one.",
"zero."
]
},
{
"n": 28,
"stem": "Power transistors are designed to",
"opts": [
"conduct large currents and dissipate more heat.",
"conduct small current and dissipate more heat.",
"conduct large current and dissipate less heat.",
"conduct small current and dissipate less heat."
]
},
{
"n": 29,
"stem": "A thin rigid beam hinged at one end and roller-supported at its mid-point is said to be",
"opts": [
"a symmetrical simply supported beam.",
"an overhanging simply supported beam.",
"a cantilever beam.",
"a fixed beam."
]
},
{
"n": 30,
"stem": "Bevel gears of the same size and connecting two shafts at right angle to each other are known as",
"opts": [
"crown bevel gears.",
"angular bevel gears.",
"mitre gears.",
"internal bevel gears."
]
}
]"""

FIX = {
    1: {"opts": ["0.1 x 10⁶ kgf/cm².", "0.8 x 10⁶ kgf/cm².", "1.1 x 10⁶ kgf/cm².", "2.1 x 10⁶ kgf/cm²."]},
    6: {"opts": ["inversely proportional", "directly proportional", "equal", "independent of"]},
    10: {"stem": "If the tearing efficiency of a riveted joint is 50%, the ratio of diameter of rivet hole to the pitch of rivets is"},
    11: {"stem": "When a circular rod welded to a rigid plate by a circular fillet weld is subjected to a twisting moment T, then the maximum shear stress is given by (where D is the diameter of the rod and s is the size of weld)",
         "opts": ["5.66 T/(π s D²)", "2.83 T/(π s D²)", "4.242 T/(π s D²)", "3.653 T/(π s D²)"]},
    23: {"stem": "Boiling point of water at standard atmospheric pressure is"},
}
KEY = {
    1: ("d", "E of mild steel ≈ 200-210 GPa = 2.0-2.1 x 10⁶ kgf/cm² (1 kgf/cm² ≈ 0.098 MPa)."),
    2: ("a", "For rotation, torque = rate of change of angular momentum (T = Iα)."),
    4: ("b", "Hot spinning forms symmetrical parts of circular cross-section (about the axis of rotation) from a rotating blank."),
    6: ("b", "Torsion: τ = Tr/J, so the shear stress varies linearly with radius - zero at the centre, maximum at the surface."),
    7: ("c", "Theoretical stress concentration factor Kt = maximum (local) stress / nominal stress."),
    9: ("d", "Spigot and socket joints are used for (cast iron) pipes laid underground."),
    10: ("b", "Tearing efficiency = (p - d)/p = 0.5, so d/p = 0.5."),
    11: ("b", "Throat area of a circular fillet weld: τ = T/(π t D²/2) with throat t = 0.707 s, giving τ = 2T/(0.707 π s D²) = 2.83 T/(π s D²)."),
    12: ("d", "Taper sunk keys have a taper of 1 in 100 on the top face."),
    14: ("b", "A connecting rod (intermediate column, hinged ends) is designed by Rankine's formula."),
    17: ("a", "The cam (and follower/ push rod) moves the rocker arm, which opens and closes the valves."),
    19: ("b", "The detector-transducer (sensor) stage senses the measurand and converts it into another form."),
    20: ("d", "A high-pressure cut-out switches off the compressor when discharge (condensing) pressure is too high."),
    21: ("b", "The inverse-square law holds exactly between point masses and between spherically symmetric (spherical) bodies, measured centre to centre."),
    22: ("c", "ASHRAE = American Society of Heating, Refrigerating and Air-Conditioning Engineers."),
    23: ("c", "Water boils at 100 °C = 212 °F at 1 standard atmosphere."),
    24: ("c", "The reduced ambient air cooling system (aircraft) uses two cooling turbines and one heat exchanger; the second turbine expands ram air to cool it before it is used as the coolant."),
    26: ("c", "I-section rocker arms are used for high-speed engines (stiff and light); rectangular sections for low-speed engines."),
    27: ("c", "Contact ratio must be greater than one so that a new pair of teeth engages before the previous pair leaves contact (continuous drive)."),
    28: ("a", "Power transistors handle large currents and so must dissipate more heat (large junction area, heat sinks)."),
    29: ("b", "Supported at one end (hinge) and at mid-span (roller), the other half overhangs: an overhanging simply supported beam."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "In a thin cylindrical shell of diameter d and wall thickness t under internal pressure p, the circumferential (hoop) stress is", ["pd/(2t)", "pd/(4t)", "pd/t", "2pd/t"], "a",
            "Hoop stress = pd/(2t), twice the longitudinal stress pd/(4t); so the wall thickness of a pressure vessel is decided by the hoop stress."),
    new_mcq(2, T, "The thread profile used where a large axial force acts in one direction only, as in a carpenter's vice or a screw jack with one-way load, is the", ["square thread", "Acme thread", "buttress thread", "BSW (V) thread"], "c",
            "The buttress thread combines the low friction of the square thread on the load flank with the strength of a V thread at the root, so it suits power transmission in one direction only."),
    new_mcq(3, T, "In a flat belt drive, if T₁ and T₂ are the tensions on the tight and slack sides, μ the coefficient of friction and θ the angle of lap in radians, the ratio T₁/T₂ is", ["e^(μθ)", "μθ", "e^(θ/μ)", "1 + μθ"], "a",
            "Euler's (capstan) equation: T₁/T₂ = e^(μθ), or 2.3 log(T₁/T₂) = μθ."),
    new_mcq(4, T, "For steady flow of water through a horizontal pipe whose cross-section gradually decreases (losses neglected), as the area decreases", ["the velocity increases and the pressure decreases", "the velocity decreases and the pressure increases", "both velocity and pressure increase", "the velocity and pressure stay the same"], "a",
            "Continuity (Q = AV) makes the velocity rise as the area falls; Bernoulli's equation (constant total head) then requires the pressure head to fall - the principle of the venturimeter."),
    new_mcq(5, T, "Air refrigeration systems are used for aircraft cabin cooling mainly because", ["they are light per tonne of refrigeration and the refrigerant (air) is free, safe and available from the engine compressor", "their COP is higher than that of vapour compression systems", "they need no compressor or turbine", "air has a high latent heat"], "a",
            "Air-cycle systems have a low COP, but they are light and compact, use non-toxic air bled from the engine compressor, and leaking refrigerant is harmless - so they suit aircraft."),
    saq(1, T, """Two spur gears have a velocity ratio of 1/3. The driven gear has 72 teeth of 8 module and rotates at 300 rpm.
a) Calculate the number of teeth and the speed of the driver. (2.5 marks)
b) What will be the pitch line velocities? (2.5 marks)""",
        [("a) Velocity ratio N₂/N₁ = T₁/T₂ = 1/3 → driver teeth T₁ = 72/3 = 24 teeth", 1.25),
         ("a) Driver speed N₁ = 3 x 300 = 900 rpm", 1.25),
         ("b) Pitch circle diameters: driven 8 x 72 = 576 mm, driver 8 x 24 = 192 mm", 1),
         ("b) v = πDN/60 = π x 0.576 x 300/60 = π x 0.192 x 900/60 = 9.05 m/s - the same for both gears (no slip at the pitch point)", 1.5)],
        """a) Velocity ratio = speed of driven/ speed of driver = teeth on driver/ teeth on driven = 1/3.
Teeth on the driver T₁ = 72 x 1/3 = 24 teeth.
Speed of the driver N₁ = N₂ x 3 = 300 x 3 = 900 rpm.
b) Pitch circle diameter = module x number of teeth: driven gear D₂ = 8 x 72 = 576 mm; driver D₁ = 8 x 24 = 192 mm.
Pitch line velocity of the driven gear = πD₂N₂/60 = π x 0.576 x 300/60 = 9.05 m/s.
Pitch line velocity of the driver = πD₁N₁/60 = π x 0.192 x 900/60 = 9.05 m/s.
The pitch line velocities of the two gears are equal (about 9.05 m/s), because the pitch circles roll on each other without slipping."""),
    saq(2, T, "What are the two general power plant cycles? Give two examples for each cycle. (5 marks)",
        [("Gas power cycles - working fluid stays a gas throughout (air/ combustion gases)", 1),
         ("Examples (any two): Brayton/ Joule cycle - gas turbine plant; Otto cycle - petrol engine; Diesel/ dual cycle - diesel power plant/ diesel generator; Stirling, Ericsson", 1.5),
         ("Vapour power cycles - working fluid changes phase (water-steam): evaporated and condensed", 1),
         ("Examples (any two): Rankine cycle - coal/ steam thermal plant; reheat and regenerative Rankine; nuclear (steam) plant; geothermal/ organic Rankine cycle plant; (Carnot vapour cycle - ideal)", 1.5)],
        """The two general power plant cycles are classified by the working fluid:
1. Gas power cycles - the working fluid (air or combustion gases) remains a gas throughout the cycle. Examples: the Brayton (Joule) cycle used in gas turbine power plants (and jet engines); the Diesel (or dual) cycle used in diesel power plants and diesel generator sets; also the Otto cycle (petrol engines) and the Stirling and Ericsson cycles.
2. Vapour power cycles - the working fluid changes phase, being evaporated in a boiler and condensed in a condenser (usually water/ steam). Examples: the Rankine cycle used in coal- or oil-fired steam thermal power plants; reheat and regenerative Rankine cycles in large plants; nuclear power plants (steam Rankine); geothermal and waste-heat plants using the organic Rankine cycle. (The two are combined in a combined-cycle plant: gas turbine (Brayton) topping cycle with a steam (Rankine) bottoming cycle.)
(Power cycles can also be described as open cycles - fresh working fluid each cycle, e.g. open-cycle gas turbine, IC engines - and closed cycles - the same fluid recirculated, e.g. steam plant, closed-cycle gas turbine.)"""),
    saq(3, T, """Answer the following on internal combustion engine cylinders.
a) What are the two main functions of a cylinder of an internal combustion engine? How are single cylinder engines generally cooled? (2.5 marks)
b) What are the two types of cylinder liners? State their differences. (2.5 marks)""",
        [("a) Functions: (1) to contain/ retain the working fluid and withstand the high gas pressure and temperature of combustion; (2) to guide the piston (reciprocating motion) and form a wear surface", 1.5),
         ("a) Single-cylinder (small) engines are generally air cooled - fins cast on the cylinder and head, with natural air flow or a fan/ blower", 1),
         ("b) Two types: dry liner and wet liner", 0.5),
         ("b) Differences: dry liner - thin, pressed into the block, not in contact with the coolant, block supports it, no seals; wet liner - thicker, coolant in direct contact, needs sealing rings (O-rings) at the bottom and flange at top, better cooling, easy replacement; block casting simpler", 2)],
        """a) The cylinder has two main functions: (1) to retain (contain) the working fluid - it forms, with the piston and head, the combustion chamber and must withstand the high pressure and temperature of combustion; and (2) to guide the piston in its reciprocating motion, providing a smooth, wear-resistant surface with the piston rings. (It also helps to carry away heat.)
Single-cylinder engines (motorcycles, small generators, pumps) are generally air cooled: fins are cast on the outside of the cylinder and cylinder head to increase the surface area, and heat is removed by the air flowing over them - by the vehicle's motion or by a fan/ blower and cowling (some larger single-cylinder stationary engines are water cooled).
b) The two types of cylinder liners (sleeves) are dry liners and wet liners.
Dry liner: a thin sleeve pressed or shrunk into the cylinder bore; its outer surface is in full contact with the cylinder block but NOT with the cooling water; the block supports it along its whole length; no water seals are needed; heat passes through two metal walls, so cooling is less effective; replacement needs pressing out.
Wet liner: a thicker sleeve whose outer surface is in direct contact with the cooling water (it forms the inner wall of the water jacket); it is supported only at the top (flange) and bottom, so it must be strong enough to take the gas pressure; sealing rings (rubber O-rings) are needed at the bottom to prevent coolant leaking into the crankcase; it gives better cooling and is easy to replace, and the block casting is simpler."""),
    saq(4, T, "A cold storage is to be maintained at -5°C while the surroundings are at 35°C. The heat leakage from the surroundings into the cold storage is estimated to be 29 kW. The actual C.O.P. of the refrigeration plant used is one third that of an ideal plant working between the same temperatures. Find the power required to drive the plant. (5 marks)",
        [("Temperatures in kelvin: T₂ = -5 + 273 = 268 K, T₁ = 35 + 273 = 308 K", 1),
         ("Ideal (Carnot) COP = T₂/(T₁ - T₂) = 268/40 = 6.7", 1.5),
         ("Actual COP = 6.7/3 = 2.233", 1),
         ("Power = refrigerating effect/ COP = 29/2.233 = 12.99 ≈ 13 kW", 1.5)],
        """Given: cold storage temperature T₂ = -5 °C = 268 K; surroundings T₁ = 35 °C = 308 K; heat leakage (refrigerating load) Q = 29 kW; actual COP = 1/3 of the ideal COP.
Ideal (Carnot) COP of a refrigerator = T₂/(T₁ - T₂) = 268/(308 - 268) = 268/40 = 6.7.
Actual COP = 6.7/3 = 2.233.
To keep the store at -5 °C the plant must remove heat at the rate it leaks in, 29 kW.
Power required W = Q/COP(actual) = 29/2.233 = 12.99 kW.
The power required to drive the plant is about 13 kW (an ideal plant would need only 29/6.7 = 4.33 kW)."""),
]

C1 = """Case I
For each of the following systems, give two examples of how a mechanical engineer would be involved in their design, analysis, manufacturing and testing."""
C2 = """Case II
Design and installation of an efficient Heating, Ventilation and Air Conditioning (HVAC) system is one of the important tasks assigned to mechanical engineers in construction projects. Considering that you are appointed as mechanical engineer for a company awarded a contract to design and build a 500-bedded multi-disciplinary super specialty hospital, describe the type of HVAC system that you will propose for the project. You are expected to clearly cover the following aspects, amongst others."""
def it(q, m, kp, mod): return (q, m, kp, mod)
def stages(d, a, mf, t): return [("Design (two examples): " + d, 2.5), ("Analysis (two examples): " + a, 2.5), ("Manufacturing (two examples): " + mf, 2.5), ("Testing (two examples): " + t, 2.5)]
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. Electric vehicle", 10, stages(
        "chassis/ body structure and crash structures; battery pack enclosure and cooling (thermal management) system; suspension, brakes (with regenerative braking), drivetrain/ gearbox",
        "FEA of chassis and battery mounts (strength, vibration, crash); CFD for aerodynamics and battery/ motor cooling; vehicle dynamics and range/ energy simulations",
        "selecting materials (aluminium, high-strength steel, composites); planning stamping, welding, casting and assembly lines with robots; tooling and fixtures; quality control",
        "crash tests; durability/ fatigue and vibration tests on rigs; thermal tests of batteries (hot/ cold, mountain gradients); brake, noise and range road tests"),
       """Design: (1) the chassis, body-in-white and crash structures that protect the occupants and the battery; (2) the battery pack enclosure and its liquid/ air cooling and heating (thermal management) system; also the suspension, steering, brakes with regenerative braking, and the reduction gearbox and motor mounts.
Analysis: (1) finite element analysis of the chassis and battery mounts for strength, stiffness, vibration and crashworthiness; (2) computational fluid dynamics for aerodynamic drag (range) and for cooling of the battery, motor and power electronics; also vehicle dynamics, gradeability and range simulation for steep mountain roads.
Manufacturing: (1) choosing materials and processes - aluminium castings and extrusions, high-strength steel stampings, composites - to keep the vehicle light; (2) planning the production and assembly line (welding robots, battery pack assembly, jigs and fixtures, tolerances, quality control, lean manufacturing).
Testing: (1) crash and safety tests, and durability/ fatigue tests on shaker rigs and test tracks; (2) thermal and environmental tests of the battery pack (cold start, hot climate, water ingress, vibration) and brake, noise-vibration-harshness and real-world range tests."""),
    it("2. Automatic teller banking machine (ATM)", 10, stages(
        "cash dispensing/ note-feeding mechanism (rollers, belts, gears, pick-up); secure safe/ enclosure and vault, ergonomics of the fascia, cooling/ ventilation",
        "kinematic and tolerance analysis of note transport (jams, double pick), wear/ life of rollers; strength analysis of the safe against attack; thermal analysis of electronics",
        "sheet-metal fabrication and welding of the cabinet and safe; precision moulding/ machining of rollers and gears; assembly and alignment",
        "endurance tests of millions of dispense cycles, jam rate; security/ attack tests (drilling, cutting, explosion); vibration in transport, temperature/ humidity and dust tests"),
       """Design: (1) the cash-handling mechanism - note pick-up, separation and transport using rollers, belts, gears, sensors and actuators, and the card reader and receipt printer mechanisms; (2) the secure safe and cabinet (thick steel, locks) and the user interface ergonomics (keypad height, screen angle, accessibility), with ventilation for the electronics.
Analysis: (1) kinematic and tolerance analysis of the note path to avoid jams and double dispensing, and wear and fatigue life of rollers, belts and gears; (2) strength/ impact analysis of the safe against forced entry, and thermal analysis of heat from the PC and power supply.
Manufacturing: (1) sheet-metal cutting, bending and welding of the cabinet and safe, with painting/ coating; (2) precision injection moulding and machining of rollers, gears and guides, and the assembly and adjustment of the dispenser modules under quality control.
Testing: (1) life (endurance) tests running the dispenser through millions of cycles with different note conditions to measure jam and error rates; (2) security tests (drilling, cutting, burglary resistance to standards) and environmental tests - vibration and drop during transport, temperature, humidity and dust."""),
    it("3. Smart phone", 10, stages(
        "housing/ frame and mechanical layout (packaging of battery, boards, camera); heat spreading (vapour chamber, graphite sheets); buttons, hinges (foldables), water sealing",
        "FEA drop and bend analysis; thermal simulation of processor/ battery heating; tolerance stack-up; modal/ vibration of camera modules",
        "CNC machining/ die casting of aluminium frames, injection moulding of plastic parts, glass forming; automated assembly and adhesives; quality inspection",
        "drop, tumble, bend and twist tests; button/ hinge life cycle tests; water and dust ingress (IP67/ 68) tests; thermal and temperature cycling tests"),
       """Design: (1) the enclosure - frame, back and screen supports - and the internal mechanical layout that packs the battery, circuit boards, camera, speakers and antennas into a thin body; (2) thermal management (heat pipes/ vapour chambers, graphite sheets) and mechanical parts such as buttons, SIM tray, hinges for foldable phones and seals against water and dust.
Analysis: (1) finite element simulation of drops, bending and twisting to protect the glass and boards; (2) thermal simulation of heat from the processor and battery during charging and gaming; also tolerance stack-up and vibration analysis of camera stabilisers and vibration motors.
Manufacturing: (1) CNC machining or die casting of aluminium/ steel frames, injection moulding of plastic parts, glass cutting and strengthening; (2) high-speed automated assembly lines with robots, adhesives and screws, and inspection systems for quality.
Testing: (1) drop and tumble tests, bend tests, and life-cycle tests of buttons, connectors and hinges; (2) water and dust ingress tests (IP rating), thermal tests and temperature-humidity cycling, and vibration tests."""),
    it("4. Refrigerator", 10, stages(
        "refrigeration (vapour compression) circuit - compressor selection, evaporator, condenser, capillary/ expansion device, refrigerant choice (low-GWP, R600a); insulated cabinet, door seals, airflow (frost-free)",
        "cooling load and cycle calculations (COP, energy rating); heat-exchanger sizing; CFD of air distribution; insulation thickness and structural analysis of cabinet/ shelves",
        "sheet-metal forming of cabinet, plastic liner thermoforming, polyurethane foam injection; tube bending, brazing of the refrigerant circuit, evacuation and charging",
        "pull-down and energy consumption tests to standard; leak tests (helium/ pressure); temperature performance at different ambient conditions; door-opening life and noise/ vibration tests"),
       """Design: (1) the vapour-compression refrigeration circuit - selecting the compressor, sizing the evaporator and condenser, choosing the capillary tube or expansion valve and an environment-friendly refrigerant (e.g. R600a isobutane); (2) the insulated cabinet, door gaskets, shelves and the airflow system for frost-free models.
Analysis: (1) heat-load and thermodynamic cycle calculations to achieve the required temperatures, a high COP and a good energy-efficiency rating; (2) CFD of the air distribution inside the compartments, and analysis of insulation thickness and the structural strength of the cabinet, door and shelves.
Manufacturing: (1) sheet-metal forming and painting of the outer cabinet, vacuum-forming of the plastic inner liner and injection of polyurethane foam insulation; (2) tube bending and brazing of the refrigerant circuit, evacuation, refrigerant charging and leak checking on the assembly line.
Testing: (1) pull-down time and energy consumption tests to national/ international standards at different room temperatures; (2) leak tests, compressor reliability/ life tests, door-opening endurance, noise and vibration tests, and transport (vibration/ drop) tests."""),
    it("5. Motorised wheel chair", 10, stages(
        "frame (light, foldable), seating and ergonomics for the user; drive system - motor, gearbox, wheels, brakes, battery mounting; stability on slopes/ kerbs",
        "strength and fatigue FEA of the frame; stability (tipping) analysis on ramps and kerbs; motor torque/ power and battery range calculations",
        "tube bending and welding/ brazing of steel or aluminium frame (or composites); machining of axles and hubs; assembly; local fabrication and repair",
        "static and fatigue (drum/ drop) tests to ISO 7176; stability, braking and climbing tests on slopes; battery range and environmental tests; user trials"),
       """Design: (1) a light, strong and often foldable frame with ergonomic seating, footrests and controls suited to the user (posture, pressure relief, ease of transfer); (2) the drive system - selecting motors, reduction gearbox, wheels and castors, electromagnetic brakes and the battery and its mounting, with anti-tip devices for safe use on slopes.
Analysis: (1) finite element analysis of the frame for static strength and fatigue under the user's weight and road shocks; (2) stability (tipping) analysis on ramps, kerbs and side slopes, and calculations of motor torque, power, speed and battery range - important on Bhutan's steep terrain.
Manufacturing: (1) cutting, bending and welding/ brazing of aluminium or steel tubes (or composite frames), surface finishing; (2) machining of axles, hubs and brackets, assembly, and setting up local fabrication, spare parts and repair services.
Testing: (1) static, impact and fatigue tests (double-drum and kerb-drop tests) to wheelchair standards such as ISO 7176; (2) stability, braking and slope-climbing tests, battery range tests, water/ weather resistance tests, and trials with real users for comfort and safety."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. Types of HVAC system, their advantages and disadvantages including the costs.", 15,
       [("Types named: all-air (constant volume, VAV, AHU-based central), all-water (fan coil units), air-water (FCU/ chilled beams + DOAS), refrigerant-based (split, VRF/ VRV, packaged/ rooftop units), central chilled-water plant with chillers and boilers/ heat pumps", 4),
        ("Advantages/ disadvantages of central chilled-water + AHU: good control of filtration, pressure and humidity, long life, efficient at large scale; but high capital cost, plant room and ducts space, skilled O&M", 4),
        ("Advantages/ disadvantages of VRF/ split and FCU systems: lower first cost, zoning, easy installation; but limited fresh air/ filtration and pressure control, refrigerant in rooms, shorter life", 3.5),
        ("Costs: capital (equipment, ducts, plant), operating (energy - biggest), maintenance and life-cycle cost comparison; Bhutan context - cheap hydropower, heat pumps, cold climate heating", 3.5)],
       """Main types of HVAC system:
1. Central all-air systems (air handling units with ducts) - constant air volume (CAV) or variable air volume (VAV), served by a central chilled-water plant (chillers, cooling towers or air-cooled) and a heating source (boilers or heat pumps). Advantages: full control of fresh air, filtration (HEPA), humidity and room pressure - essential for operating theatres, ICUs and isolation rooms; central maintenance away from patients; long life (20-25 years); efficient at large scale. Disadvantages: highest capital cost; large plant rooms, shafts and ceiling space for ducts; needs skilled operators.
2. All-water systems - fan coil units in rooms supplied with chilled/ hot water. Advantages: small pipes instead of large ducts, individual room control, moderate cost. Disadvantages: little fresh air or filtration by themselves (need a separate fresh-air system), condensate drains and fan noise in rooms, filters to maintain in patient areas.
3. Air-water systems - fan coils or chilled beams with a dedicated outdoor air system (DOAS). Advantages: good energy efficiency and comfort; fresh air treated centrally. Disadvantages: more complex control; chilled beams unsuitable where humidity is high.
4. Direct-expansion (refrigerant) systems - split units, packaged/ rooftop units and variable refrigerant flow (VRF/ VRV) heat-pump systems. Advantages: lower first cost, quick installation, good zoning and part-load efficiency (VRF), heating and cooling from one system. Disadvantages: limited fresh air, filtration and pressure control; refrigerant pipework in occupied rooms (leak risk); shorter life (10-15 years); many outdoor units.
Costs: compare on life-cycle cost - capital cost (equipment, ducts, pipes, plant rooms, controls), operating cost (energy is the largest over 20-30 years - a hospital runs 24 hours a day), maintenance and replacement costs. Central chilled-water/ AHU systems cost the most to install but are cheapest to run and maintain at hospital scale; split/ VRF systems are cheaper to install but costlier per kW to run and replace. In Bhutan, low-cost hydropower favours electric heat pumps, and heating in winter is as important as cooling."""),
    it("2. Components of HVAC system and their functions.", 10,
       [("Plant: chillers (produce chilled water), boilers/ heat pumps (heating), cooling towers/ condensers (reject heat), pumps (circulate water), expansion tanks", 3),
        ("Air side: AHUs - fans (move air), filters (pre, bag, HEPA), cooling/ heating coils, humidifiers/ dehumidification, heat recovery wheels/ plates, dampers, silencers", 3),
        ("Distribution: ducts, diffusers/ grilles, VAV/ CAV boxes, terminal reheat, fan coil units, exhaust fans", 2),
        ("Controls: thermostats, humidity and pressure sensors, BMS/ BAS, valves and actuators, fire/ smoke dampers", 2)],
       """1. Chillers - produce chilled water (about 6-7 °C) for cooling coils (vapour-compression or absorption).
2. Boilers or heat pumps - produce hot water or steam for space heating, reheat and humidification.
3. Cooling towers or air-cooled condensers - reject the heat removed from the building to the atmosphere.
4. Pumps and piping - circulate chilled and hot water; expansion tanks, valves and water treatment.
5. Air handling units (AHUs) containing: supply and return/ exhaust fans (move air); filters - pre-filters, bag filters and HEPA filters for theatres and isolation rooms (remove dust and microbes); cooling and heating coils (control temperature and dehumidify); humidifiers (steam) for humidity control; heat-recovery devices (run-around coils, plate exchangers) that recover energy from exhaust air without cross-contamination; dampers and sound attenuators.
6. Ductwork, diffusers, grilles and laminar-flow ceilings - distribute and return air; VAV/ CAV terminal boxes regulate airflow to each zone; fan coil units provide local control.
7. Exhaust systems - toilets, isolation rooms, laboratories, kitchens; keep negative pressure where needed.
8. Controls - thermostats, humidity, pressure and CO₂ sensors, control valves and actuators, and a building management system (BMS) for monitoring, scheduling and alarms; fire and smoke dampers linked to fire alarms."""),
    it("3. Criteria for selection of HVAC system and justification for selecting the one you propose.", 10,
       [("Criteria: hospital requirements - infection control (air changes, filtration, pressure regimes for OT/ ICU/ isolation), temperature and humidity ranges, 24 h reliability/ redundancy; codes (ASHRAE 170, local)", 3),
        ("Also: loads and zoning, energy efficiency/ running cost, capital and life-cycle cost, space, noise, maintainability/ local skills and spares, climate (heating and cooling), fuel/ electricity availability, environment (refrigerants)", 3),
        ("Proposal: central chilled-water and heat-pump/ boiler plant with AHUs - 100% fresh air HEPA AHUs for OTs, ICUs, isolation (pressure control); VAV/ fan coils + DOAS for wards/ OPD; split/ VRF for small offices; N+1 redundancy, BMS, heat recovery", 2),
        ("Justification: meets infection-control and pressure needs, reliable, efficient at 500 beds, lowest life-cycle cost, uses clean hydropower; zoned to save energy", 2)],
       """Selection criteria for a hospital HVAC system:
1. Clinical and infection-control needs - required air changes per hour, fresh-air quantity, filtration level (HEPA for operating theatres, ICUs, transplant and isolation rooms), positive pressure in theatres and protective isolation, negative pressure in airborne infection isolation rooms and TB wards, and directional airflow from clean to less clean areas (as in ASHRAE 170 and other health-care standards).
2. Thermal comfort and humidity control for different spaces (e.g. theatres 20-24 °C and 30-60% RH).
3. Reliability and redundancy - 24-hour operation, standby chillers/ pumps/ fans (N+1), emergency power.
4. Heating and cooling loads, zoning and diversity of use (wards, OPD, labs, kitchens, offices).
5. Energy efficiency and running cost; life-cycle cost, not only capital cost.
6. Space for plant rooms, shafts and ducts; noise and vibration limits.
7. Maintainability - local skills, availability of spares and service in Bhutan.
8. Climate and energy source - cold winters and warm summers; cheap, clean electricity from hydropower.
9. Environmental impact - low-GWP refrigerants, heat recovery; compliance with codes and fire safety.
Proposed system and justification: a central chilled-water plant (high-efficiency chillers, with air-source heat pumps or boilers for heating) serving zoned air handling units: (a) dedicated 100% fresh-air AHUs with HEPA filters, humidity control and pressure control for operating theatres, ICUs, isolation rooms, labs and CSSD; (b) AHUs with VAV or fan coil units plus a dedicated outdoor-air system for wards and OPD; (c) small split/ VRF units for isolated offices or server rooms. With N+1 redundancy, heat recovery, variable-speed drives and a BMS. Justification: only a central, ducted system can give the filtration, air changes and pressure relationships that a 500-bed super-specialty hospital needs for infection control; it is reliable, efficient and cheapest over the building's life at this scale, uses Bhutan's clean hydropower efficiently through heat pumps, and zoning lets areas not in use run at reduced airflow."""),
    it("4. Determination of HVAC load for the proposed project.", 15,
       [("Design conditions: outdoor (site climate data - summer/ winter design temperatures, humidity) and indoor conditions per space; building data (areas, orientation, U-values, glazing)", 3),
        ("Cooling load components - external: conduction through walls, roof, glass (CLTD/ CLF or RTS), solar gain through glass; internal: people (sensible + latent), lighting, medical equipment/ appliances; ventilation/ infiltration air (sensible + latent) - large in hospitals (100% fresh air, high ACH)", 5),
        ("Heating load: transmission losses (U A ΔT), infiltration and ventilation air heating, humidification; no credit for internal gains at night", 3),
        ("Method: zone-by-zone calculation (software such as HAP/ TRACE/ EnergyPlus, ASHRAE methods), air quantity from ACH and load, diversity and safety factors, block load for plant sizing; equations Q = U A ΔT, Qs = 1.2 x V x ΔT (kW, V in m³/s), QL = 3000 x V x Δw", 4)],
       """Steps to determine the HVAC (cooling and heating) load:
1. Collect data: the site's outdoor design conditions (summer dry-bulb and wet-bulb, winter design temperature, altitude), indoor design conditions for each space (temperature, humidity, air changes, pressure), architectural drawings (areas, heights, orientation, wall/ roof construction and U-values, glazing type and shading), and occupancy, lighting and equipment schedules for each room.
2. Divide the hospital into zones (theatres, ICUs, wards, OPD, labs, imaging, kitchen, offices) and calculate the load room by room.
3. Cooling load:
- External loads: heat conduction through walls and roof (Q = U x A x CLTD), conduction through glass (U x A x ΔT), solar radiation through glass (area x solar heat gain factor x shading coefficient x cooling load factor), and partitions next to unconditioned spaces.
- Internal loads: people (sensible and latent heat per person according to activity), lighting (W/m² x factor), and equipment - very important in hospitals (imaging machines, theatre lights, lab and kitchen equipment, computers).
- Ventilation and infiltration loads: outdoor air for ventilation, often 100% fresh air with high air changes in theatres and isolation rooms - sensible Qs = 1.2 x V x ΔT (kW, V in m³/s) and latent QL = 3000 x V x Δw (kW, Δw in kg/kg).
- Add duct heat gain, fan heat and a safety factor; total sensible + latent = room/ zone load; the block (peak simultaneous) load with diversity gives the plant capacity.
4. Heating load (winter): transmission losses through the envelope (U x A x ΔT), infiltration and ventilation air heating, humidification load; internal gains are usually not credited.
5. Airflow: the supply air quantity for each space is the larger of that needed to remove the sensible heat (V = Qs/(1.2 x ΔT)) and that needed for the required air changes per hour.
6. Use recognised methods (ASHRAE CLTD/ CLF, radiant time series or heat balance) and software (e.g. HAP, TRACE, EnergyPlus) to compute hourly loads and size chillers, boilers/ heat pumps, AHUs, ducts and pipes, then select equipment with standby (N+1) capacity."""),
])
PATTERN = STANDARD
