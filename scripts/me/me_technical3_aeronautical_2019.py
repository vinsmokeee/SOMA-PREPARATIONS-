"""ME Technical Paper III (Subject Specialisation Paper), Aeronautical Engineering, BCSE 2019 - real paper (PDF sent by the founder,
titled "Aeronautical/Avionic Engineering"; exam held 13 October 2019). Same Section A layout and marks as the 2025 paper (the latest):
Part I 30 MCQ, Part II 4 short answers x 5, Section B Case I or Case II (50).
Repeats (recorded as 2019 appearances, not loaded and not padded): MCQ 1 (dihedral wing: lateral stability = live MCQ "Dihedral design
of the airplane wings improves"); Case I Q2 (explain any two error models: PEAR, SHELL, Swiss cheese, Dirty Dozen = live Case I
"Explain the following error models: PEAR, Swiss cheese"). Part I therefore loads 29 MCQs.
Replaced by new MCQs (marked new): 8 (buoyant force on an airship as it rises - depends on whether the envelope expands; no single
answer) -> N1; 17 (circadian rhythm - about 24 h in common teaching, about 25 h measured; both are options) -> N2; 24 (which gate is
a "two-level" gate - not a standard term, key not confirmable) -> N3; 26 (tolerance - options a, b and d overlap in the usual
definitions) -> N4; 29 (ACARS frequency range - ACARS works on VHF, HF and satellite, so 2-30 MHz and 118-136 MHz are both used)
-> N5; 30 (symbol: three-terminal variable resistor - potentiometer and variable resistor both fit) -> N6.
Re-layout: Case I was printed with questions 1 (6) + 2 (8) + 3 (4) + 4 (20) + 5 (12) = 50; with the repeat (Q2) dropped, the four
remaining questions were re-marked 10 (definitions, parts 3/3/4) + 8 (error or violation, 2 each) + 20 + 12 = 50. Case II kept as
printed (20 + 15 + 15 = 50). Short answer 1 and 2 and 3 and 4 as printed (5 marks each); short answer parts written one per line
with their own marks (a: orthographic projection 1, pictorial drawings 1 -> printed as i, ii; b: prism 3 -> now a, b, c).
Fixed typos: MCQ 21 "ax2" retyped as ax², MCQ 22 "c of g" -> "centre of gravity" and "to what position" -> "at what distance
from the c.g.", MCQ 23 option d "05 psi" -> "0.5 psi".
Figures (cropped from the paper): MCQ 2 resistor network between A and B (public/papers/me/tech3-aero-2019-resistors.png). Labels
read clearly (3, 4, 5, 2 and 1.5 ohm; A and B). MCQ 30 (symbol) was replaced by a new question, so its figure is not used.
Short answer 1 c) asks to draw the projections of a pentagonal prism: the model answer describes the construction and the views in
words (no drawing can be marked online).
Expert check: MCQ 2 key (2 ohm) is from my own reading of the figure (4 ohm in parallel with 1.5 + (5 || (3 + 2))); MCQ 16 (dry
powder for wheel and brake fires), MCQ 18 (slot) and MCQ 14 (ECAM) keys follow common maintenance-training answers; short answer 4 a
induced-drag value uses e = 1 for the elliptical wing (tau = delta = 0).
Similar topics kept as their own questions: MCQ 3 (binary 10101; live MCQs ask 54 and 24), MCQ 7 (definition of bypass ratio; the
live MCQ is a numerical one), MCQ 19 (semi-monocoque compression; the live one asks about the skin and spar webs).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1"
GROUP_TAG = "aero2019"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "aeronautical-engineering"
ADDS_TO_PAPER = True  # 2025 is the latest Aeronautical Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Aeronautical Engineering"

MCQ = r"""[
{
"n": 1,
"stem": "Dihedral wing increases",
"opts": [
"longitudinal stability.",
"lateral stability.",
"direction stability.",
"None of the above."
]
},
{
"n": 2,
"stem": "Calculate the equivalent resistance between A and B.",
"opts": [
"2 ohm",
"4 ohm",
"6 ohm",
"8 ohm"
]
},
{
"n": 3,
"stem": "The binary number 10101 is equivalent to decimal number ________.",
"opts": [
"19",
"12",
"27",
"21"
]
},
{
"n": 4,
"stem": "In a pnp transistor, the current carriers are ______________.",
"opts": [
"acceptor ions",
"donor ions",
"free electrons",
"holes"
]
},
{
"n": 5,
"stem": "Slow plastic deformation of metals under a constant stress is known as",
"opts": [
"Creep",
"Fatigue",
"Endurance",
"Plastic deformation"
]
},
{
"n": 6,
"stem": "Which of the following instruments does NOT use the pitot-static probe for its input?",
"opts": [
"Airspeed indicator",
"Altitude indicator",
"Vertical speed indicator",
"Attitude indicator"
]
},
{
"n": 7,
"stem": "In turbofan engine, the bypass ratio is the ratio of",
"opts": [
"total mass flow rate of exhaust stream to the mass flow rate of stream from turbine exhaust.",
"total mass flow rate of exhaust stream to the mass flow rate of stream from fan exhaust.",
"the mass flow rate of stream from turbine exhaust to the mass flow rate of stream from fan exhaust.",
"the mass flow rate of stream from fan exhaust to the mass flow rate of stream from turbine exhaust."
]
},
{
"n": 8,
"stem": "What happens to the buoyant force acting on the airship as it rises in the air?",
"opts": [
"Buoyant force increases.",
"Buoyant force decreases.",
"Buoyant force remains constant.",
"Buoyant force first increases then shows decrease."
]
},
{
"n": 9,
"stem": "The transfer of heat between a wall and a fluid system in motion is called",
"opts": [
"Radiation",
"Convection",
"Conduction",
"Evaporation"
]
},
{
"n": 10,
"stem": "Which philosophy adheres to the concept whereby no single structure supports the entire load?",
"opts": [
"Damage tolerant structure",
"Fail-safe structure",
"Monocoque structure",
"Semi-monocoque structure"
]
},
{
"n": 11,
"stem": "Bernoulli's equation shows that",
"opts": [
"at constant velocity, the kinetic energy of the air changes with a change of height.",
"with a change in velocity at constant height, the static pressure will change.",
"with a change in speed at constant height, both kinetic and potential energies change.",
"at constant kinetic energy, the velocity of the air changes with a change of height."
]
},
{
"n": 12,
"stem": "A piezoelectric device generates electricity through",
"opts": [
"friction.",
"light.",
"pressure.",
"All of the above."
]
},
{
"n": 13,
"stem": "What gate does the following Boolean expression represent F = A.B.C.",
"opts": [
"AND",
"OR",
"NOT",
"None of the above."
]
},
{
"n": 14,
"stem": "On a modern 'glass cockpit' aircraft, engine information will be displayed on",
"opts": [
"FMS",
"EFIS",
"ECAM",
"ECU"
]
},
{
"n": 15,
"stem": "Nitriding is",
"opts": [
"tempering.",
"anodising.",
"case hardening.",
"None of the above"
]
},
{
"n": 16,
"stem": "The most appropriate fire extinguisher for an aircraft wheel and brake fire would be",
"opts": [
"carbon dioxide.",
"dry powder.",
"water.",
"foam."
]
},
{
"n": 17,
"stem": "Human Circadian rhythms cycle on a",
"opts": [
"25 hour timescale.",
"8 hour timescale.",
"24 hour time scale.",
"6 hour time scale."
]
},
{
"n": 18,
"stem": "The purpose of a slot in a wing is to",
"opts": [
"speed up the airflow and increase lift.",
"act as venturi, accelerate the air and re-energize boundary layer.",
"provide housing for the slat.",
"increase the stall speed."
]
},
{
"n": 19,
"stem": "In semi-monocoque construction, compression loads are taken by",
"opts": [
"stringers.",
"bulkheads.",
"frames.",
"skin."
]
},
{
"n": 20,
"stem": "In a free turbine:",
"opts": [
"there is a clutch between compressor and power output shaft.",
"there is a direct drive with a free-wheel unit.",
"there is no mechanical connection with the compressor.",
"None of the above."
]
},
{
"n": 21,
"stem": "What type of equation is this? ax2 +bx+c = 0.",
"opts": [
"Quadratic equation.",
"Polynomic equation.",
"Gradient of the line.",
"Linear"
]
},
{
"n": 22,
"stem": "The centre of gravity of an aircraft is adjusted by two weights, 10 kg and 5 kg placed 4m and 2 m aft of the c of g. To what position must a 20 kg weight be added to balance the c of g?",
"opts": [
"2.5m",
"4m",
"2m",
"0.33m"
]
},
{
"n": 23,
"stem": "A pressure gauge is fitted to a Dead Weight Tester. The piston area is 0.25 sq.in. and the total mass of the mass carrier and masses is 5lb. If the pressure gauge is accurate, what pressure in pounds per square inch (PSI) will it read?",
"opts": [
"1.25 psi.",
"20 psi.",
"200 psi.",
"05 psi"
]
},
{
"n": 24,
"stem": "Which of the following gate is a two-level logic gate?",
"opts": [
"OR gate",
"NAND gate",
"EXCLUSIVE OR gate",
"NOT gate"
]
},
{
"n": 25,
"stem": "A NAND gate is called a universal logic element because",
"opts": [
"it is used by everybody.",
"any logic function can be realized by NAND gates alone.",
"all the minimization techniques are applicable for optimum NAND gate realization.",
"many digital computers use NAND gates."
]
},
{
"n": 26,
"stem": "Tolerance is",
"opts": [
"the difference between a hole and shaft size.",
"allowable error due to faulty workmanship and tools.",
"difference between worn and new tools.",
"same as Allowance."
]
},
{
"n": 27,
"stem": "At what point in an axial flow turbojet engine will the highest gas pressures occur?",
"opts": [
"At the compressor outlet.",
"At the turbine entrance.",
"Within the burner section.",
"At the exhaust outlet."
]
},
{
"n": 28,
"stem": "What controls pitch and roll on a delta wing aircraft?",
"opts": [
"Elevators",
"Ailerons",
"Elevons",
"Rudder"
]
},
{
"n": 29,
"stem": "What frequency range does ACARS operate in?",
"opts": [
"2-30 MHz",
"118-136 MHz",
"4-5 GHz",
"88.1-108.1 MHz"
]
},
{
"n": 30,
"stem": "This is a diagram of a",
"opts": [
"potentiometer.",
"variable resistor.",
"rheostat.",
"voltage regulator."
]
}
]"""

KEY = {
    2: ("a", "4 Ω in parallel with [1.5 Ω + (5 Ω ∥ (3 Ω + 2 Ω))]: 5 ∥ 5 = 2.5 Ω; 2.5 + 1.5 = 4 Ω; 4 ∥ 4 = 2 Ω."),
    3: ("d", "10101₂ = 16 + 4 + 1 = 21."),
    4: ("d", "In a pnp transistor the majority carriers are holes."),
    5: ("a", "Creep is slow, time-dependent plastic deformation under constant stress (often at high temperature)."),
    6: ("d", "The attitude indicator is gyroscopic; airspeed, altimeter and vertical speed indicators use pitot and/or static pressure."),
    7: ("d", "Bypass ratio = mass flow through the fan (bypass) duct divided by mass flow through the engine core (turbine exhaust)."),
    9: ("b", "Heat transfer between a surface and a moving fluid is convection."),
    10: ("b", "Fail-safe design: several load paths, so no single member carries the entire load and failure of one does not cause collapse."),
    11: ("b", "Bernoulli: p + ½ρV² + ρgh = constant; at constant height a change in speed changes the static pressure."),
    12: ("c", "Piezoelectric crystals produce a voltage when mechanically stressed (pressure)."),
    13: ("a", "A.B.C is the logical AND of three inputs."),
    14: ("c", "On Airbus-type glass cockpits engine data is shown on the ECAM (Boeing: EICAS); EFIS shows flight instruments."),
    15: ("c", "Nitriding diffuses nitrogen into the surface of steel: a case-hardening process."),
    16: ("b", "Dry powder is the recommended agent for wheel and brake fires (hot, often magnesium-alloy wheels)."),
    18: ("b", "A slot lets high-energy air flow through to the upper surface, re-energising the boundary layer and delaying separation."),
    19: ("a", "In semi-monocoque structures, stringers (longerons) carry the longitudinal compression and bending loads; the skin carries shear."),
    20: ("c", "In a free (power) turbine there is no mechanical connection to the compressor: it is driven by the gas stream alone."),
    21: ("a", "ax² + bx + c = 0 is the general quadratic equation."),
    22: ("a", "Moments about the c.g.: 10 × 4 + 5 × 2 = 50 kg·m aft; 20 × d = 50, so d = 2.5 m on the forward side."),
    23: ("b", "p = F/A = 5 lb / 0.25 in² = 20 psi."),
    25: ("b", "NAND (and NOR) gates can build every other gate, so any logic function can be realised with NAND alone."),
    27: ("a", "The compressor delivery (outlet) has the highest pressure; pressure falls slightly through the burner and then across the turbine."),
    28: ("c", "Elevons combine elevator and aileron functions on delta wings (pitch and roll)."),
}
FIX = {
    2: {"stem": "Calculate the equivalent resistance between A and B (see the figure).", "image": "/papers/me/tech3-aero-2019-resistors.png"},
    21: {"stem": "What type of equation is this? ax² + bx + c = 0."},
    22: {"stem": "The centre of gravity (c.g.) of an aircraft is adjusted by two weights, 10 kg and 5 kg, placed 4 m and 2 m aft of the c.g. At what distance from the c.g. must a 20 kg weight be added to balance the c.g.?"},
    23: {"opts": ["1.25 psi", "20 psi", "200 psi", "0.5 psi"]},
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "Which gas is used to fill modern airships because it is lifting and non-flammable?", ["Hydrogen", "Helium", "Methane", "Oxygen"], "b", "Helium is the second-lightest gas and does not burn; hydrogen is lighter but flammable."),
    new_mcq(2, T, "Which of the following is NOT one of the 'Dirty Dozen' human factors that lead to maintenance error?", ["Complacency", "Lack of teamwork", "Pressure", "Excellent lighting"], "d", "The Dirty Dozen include lack of communication, complacency, lack of knowledge, distraction, lack of teamwork, fatigue, lack of resources, pressure, lack of assertiveness, stress, lack of awareness and norms; good lighting is not one."),
    new_mcq(3, T, "The output of a two-input NOR gate is 1 only when", ["both inputs are 1", "both inputs are 0", "the inputs are different", "either input is 1"], "b", "NOR = NOT(A + B): the output is 1 only when A = 0 and B = 0."),
    new_mcq(4, T, "The total permissible variation in the size of a manufactured dimension is called", ["allowance", "tolerance", "clearance", "interference"], "b", "Tolerance is the permitted variation of a dimension (upper limit minus lower limit); allowance is the intended difference between mating parts."),
    new_mcq(5, T, "ACARS stands for", ["Aircraft Communications Addressing and Reporting System", "Aircraft Cabin Air Regulation System", "Automatic Control And Recording Sensor", "Air Cargo Accounting and Routing Service"], "a", "ACARS is the digital datalink that sends short messages between aircraft and ground stations."),
    new_mcq(6, T, "A three-terminal variable resistor used as an adjustable voltage divider is called a", ["potentiometer", "thermistor", "varistor", "capacitor"], "a", "A potentiometer has two fixed end terminals and a sliding wiper that gives an adjustable output voltage."),
    saq(1, T, """Technical drawings are normally drawn in 2D standard formats, but extra views are sometimes needed to show the shape of a part better.
a) What do you understand by Orthographic Projection Drawings? (1 mark)
b) Name three types of Pictorial Drawings frequently used by engineers. (1 mark)
c) A pentagonal prism with side of base 25 mm and axis 50 mm long is resting on its base on the HP such that one of its rectangular faces is parallel to the VP and 10 mm away from it. Draw the projections of the prism. (3 marks)""",
        [("a) Several 2D views (front, top, side) of an object drawn on mutually perpendicular planes by projectors perpendicular to each plane", 1), ("b) Any three: isometric, oblique, perspective (axonometric)", 1),
         ("c) Top view: regular pentagon of side 25 mm with one side parallel to xy and 10 mm below it", 1), ("c) Front view: rectangle-type view 50 mm high standing on xy, width about 40.5 mm, vertical edges projected up from the top view", 1), ("c) Correct line types: hidden edge dashed, projectors, labels", 1)],
        """a) Orthographic projection shows an object by two or more 2D views (front view, top view, side view) obtained by projecting from the object onto planes at right angles to each other, with projectors perpendicular to the plane. The views together give the true shape and size.
b) Pictorial drawings show the object in one view that looks three-dimensional: isometric, oblique (cavalier, cabinet) and perspective drawings.
c) Top view (plan): draw the xy line. Draw a regular pentagon of side 25 mm whose side nearest the viewer is parallel to xy and 10 mm below it (the face 10 mm from the VP). The pentagon is 40.5 mm wide across its widest corners and about 38.5 mm deep (circumradius 21.3 mm). Front view (elevation): the prism stands on its base on the HP, so the front view stands on xy and is 50 mm high. Project each corner of the plan upwards; the vertical edges appear at about ±20.2 mm and ±12.5 mm from the centre line, and the edge from the farthest corner (on the centre line) is hidden, drawn dashed. Draw a top line 50 mm above xy. Label the views F.V. and T.V."""),
    saq(2, T, """a) A die is rolled. Find the probability that an odd number is obtained. (2 marks)
b) At Paro International Airport, on average 10 bird strikes with aircraft are reported annually. Calculate the probability of k = 0, 5 and 15 bird strikes in a year, assuming that the Poisson model is appropriate. (3 marks)""",
        [("a) Favourable outcomes 1, 3, 5 = 3 out of 6", 1), ("a) P = 3/6 = 1/2 = 0.5", 1), ("b) Poisson: P(k) = e^(−λ) λ^k / k!, λ = 10", 1), ("b) P(0) = e⁻¹⁰ = 4.54 × 10⁻⁵; P(5) = 0.0378", 1), ("b) P(15) = 0.0347", 1)],
        """a) The sample space is {1, 2, 3, 4, 5, 6}; the odd numbers are 1, 3 and 5. P(odd) = 3/6 = 1/2 = 0.5.
b) For a Poisson model P(k) = e^(−λ) λ^k / k! with λ = 10 per year.
P(0) = e⁻¹⁰ = 0.0000454.
P(5) = e⁻¹⁰ × 10⁵ / 5! = 0.0378.
P(15) = e⁻¹⁰ × 10¹⁵ / 15! = 0.0347."""),
    saq(3, T, """a) Consider an arbitrary number system with the independent digits 0, 1 and M. (i) What is the radix of this number system? (ii) List the first 10 numbers in this number system. (2 marks)
b) Draw a circuit diagram corresponding to the Boolean expression A'B + (B + C)'. (3 marks)""",
        [("a) (i) Radix = 3 (three digits)", 1), ("a) (ii) 0, 1, M, 10, 11, 1M, M0, M1, MM, 100", 1), ("b) A' from a NOT gate, ANDed with B", 1), ("b) (B + C)' from a NOR gate (or OR followed by NOT)", 1), ("b) Outputs of the AND gate and the NOR gate joined by an OR gate", 1)],
        """a) (i) Three independent digits are used, so the radix (base) is 3.
(ii) Counting like base 3 with digits 0, 1, M (M plays the role of 2): 0, 1, M, 10, 11, 1M, M0, M1, MM, 100.
b) Circuit for F = A'B + (B + C)': pass A through a NOT gate and feed the result and B to an AND gate (gives A'B). Feed B and C to a NOR gate (gives (B + C)'). Feed the AND output and the NOR output to a two-input OR gate; its output is F. (The NOR gate may be drawn as an OR gate followed by a NOT gate.)"""),
    saq(4, T, """a) An aircraft X with an elliptical wing was registered in Bhutan and made its maiden flight in Bhutanese airspace in 1997. Its maximum speed at 18,500 ft altitude was 362 mi/h. Its weight was 5820 lb, wing area 242 ft² and wing span 36.1 ft. Calculate the induced drag coefficient at this flight condition. (At this altitude the density is ρ = 0.0013329 slug/ft³; also assume τ = δ.) (4 marks)
b) To find the relevant dimensionless groups for the lift generated by incompressible flow past a given aerofoil profile, the relevant variables are: angle of incidence α (radian), freestream velocity V∞ (m/s), chord length c (m), air density ρ (kg/m³), air dynamic viscosity μ (N·s/m²) and lift per unit span L′ (N/m). How many unique fundamental dimensions are represented amongst these variables? (1 mark)""",
        [("a) V = 362 mi/h = 530.9 ft/s; q = ½ρV² = 187.9 lb/ft²", 1), ("a) CL = W/(q S) = 5820/(187.9 × 242) = 0.128", 1), ("a) AR = b²/S = 36.1²/242 = 5.385", 1), ("a) CDi = CL²/(π AR) (elliptical wing, e = 1) ≈ 9.7 × 10⁻⁴", 1), ("b) Three: mass, length and time", 1)],
        """a) V = 362 × 5280/3600 = 530.9 ft/s. Dynamic pressure q = ½ρV² = 0.5 × 0.0013329 × 530.9² = 187.9 lb/ft². In level flight L = W, so CL = W/(qS) = 5820/(187.9 × 242) = 0.128. Aspect ratio AR = b²/S = 36.1²/242 = 5.385. For an elliptical wing the span efficiency factor is 1 (τ = δ = 0), so CDi = CL²/(π AR) = 0.128²/(π × 5.385) = 9.7 × 10⁻⁴.
b) The variables contain three fundamental dimensions: mass [M], length [L] and time [T] (the angle is dimensionless). By the Buckingham Pi theorem, 6 variables − 3 dimensions = 3 dimensionless groups (for example α, the Reynolds number ρV∞c/μ and the lift coefficient L′/(½ρV∞²c))."""),
]
C1 = """CASE I
Approximately 80 percent of airplane accidents are due to human error (pilots, air traffic controllers, mechanics, etc.) and 20 percent are due to machine (equipment) failures. Aviation Human Factors is the silent relationship that exists between the person, machine and environment. Understanding this intangible relationship is often the key to determining the causation of an accident.
Human factors are issues affecting how people do their jobs. They are the social and personal skills, such as communication and decision making, which complement our technical skills. These are important for safe and efficient aviation.
The study of human factors involves applying scientific knowledge about the human body and mind to help understand human capabilities and limitations. Human factors knowledge can be used to reduce the likelihood of errors and build more error tolerant and more resilient systems."""
C2 = """CASE II
Assume you are one of the investigators of an aircraft accident. Read the accident scenario below of the runway overrun accident at Anytown City Airport and identify and list the active failures, the latent failures and the latent failures at the decision-making and line-management level.

Anytown City Airport accident scenario:
1. In the late hours of a summer Friday evening, while landing on a runway heavily contaminated with water, a twin-engine jet transport aircraft with four crew members and 65 passengers on board overran the westerly end of the runway at Anytown City airport. The aircraft came to rest in the mud a short distance beyond the end of the runway. There were no injuries to crew or passengers, and there was no apparent damage to the aircraft as a consequence of the overrun. However, a fire started and subsequently destroyed the aircraft.
2. Anytown City is a popular summer resort. The predominant weather for a typical summer day is low stratus and fog in the early morning, which gradually develops into convective cloud as the air warms. Severe thunderstorms are common in the early afternoon and persist until the late evening hours. The whole region where Anytown City is situated is "thunderstorm country" during summer.
3. The runway at Anytown is 4,520 feet long. It is a relatively wide runway with a steep downward slope to the west. The runway has poor construction and paving, and has lack of adequate drainage during rainy season. It is served by a low-power, short-range, non-directional beacon (NDB), unreliable in convective weather. Runway lighting is low-intensity, and there are no approach lights or visual approach aids. It is a classic "black-hole" approach during night landings. These were reported on numerous occasions by previous flight crew but no attempt was made to rectify the problem.
4. The flight had originated at the airline's main base, 400 km away. This was the second-to-last flight for the flight crew that day. They had reported for duty at 1130 hours and were due to be relieved at 2200 hours. The crew had been flying a different schedule for the last three weeks. This was the beginning of a new four-day schedule on another route. It had been a typical summer afternoon, with thunderstorms throughout the entire region. Anytown City had been affected by thunderstorms during the early afternoon. No forecast was available, and the captain had elected to delay the departure.
5. The flight schedule was very tight, working on a turnaround time of 15 minutes, and the captain's decision to delay created a number of additional delays for subsequent flights. The dispatcher working the flight did not bring to the flight crew's attention the need to consider a contaminated runway operation at Anytown, and did not review the landing performance limitations with them. After a long delay, the captain decided to add contingency fuel and depart.
6. Visual conditions were present at Anytown, although there were thunderstorms in the vicinity of the airport, as well as a persistent drizzle. With no other reported traffic, they were cleared for a night visual approach. After touchdown, the aircraft hydroplaned and overran the end of the runway slightly above taxiing speed.
7. The captain was a very experienced pilot. He had been with the airline for many years, accumulating several thousand hours of flying time as a first officer in two other types of large jet aircraft. However, he had limited experience with the aircraft type he was flying on the night of the accident. He had not had the occasion to fly into Anytown before because the larger aircraft types he had been flying previously did not operate into Anytown. This was his first month as a captain. He was a well-balanced individual, with no personal or professional behavioural extremes.
8. At the time of the accident the first officer was very inexperienced. He had recently been hired by the airline and had only been flying on the line for about a month. He had flown into Anytown on two other occasions with another captain, but only during the day. His training records indicated standard performance during induction into the airline's operations."""
Q += case("aero2019", 1, T, C1, [
    ("Question 1: Define: (i) aircraft accident [3 marks]; (ii) aircraft incident [3 marks]; (iii) aircraft serious incident [4 marks].", 10,
     [("(i) Accident: occurrence during operation (boarding to disembarking) in which a person is fatally or seriously injured, or the aircraft is substantially damaged or structurally failed, or is missing/inaccessible", 3), ("(ii) Incident: occurrence, other than an accident, that affects or could affect the safety of operation", 3), ("(iii) Serious incident: an incident whose circumstances show that an accident nearly occurred", 4)],
     """(i) Aircraft accident (ICAO Annex 13): an occurrence associated with the operation of an aircraft, from the time any person boards it with the intention of flight until all persons have disembarked, in which a person is fatally or seriously injured, or the aircraft sustains damage or structural failure that adversely affects its strength, performance or flight characteristics and would normally require major repair, or the aircraft is missing or completely inaccessible.
(ii) Aircraft incident: an occurrence, other than an accident, associated with the operation of an aircraft which affects or could affect the safety of operation.
(iii) Serious incident: an incident involving circumstances indicating that an accident nearly occurred (for example a near collision, a runway incursion with a narrowly avoided collision, or a take-off or landing from a closed or occupied runway)."""),
    ("Question 2: Classify each of the following aviation occurrences as an ERROR or a VIOLATION: (i) failure to follow published technical data or local instructions; (ii) inattention to detail or complacency; (iii) incorrectly installed hardware on an aircraft or engine; (iv) performing an unauthorised modification to the aircraft.", 8,
     [("(i) Violation (deliberate departure from procedure)", 2), ("(ii) Error (unintentional)", 2), ("(iii) Error (unintentional slip/mistake)", 2), ("(iv) Violation (deliberate, unauthorised act)", 2)],
     """An error is an unintentional action or decision that does not achieve the intended result; a violation is a deliberate deviation from rules, procedures or approved practice.
(i) Failure to follow published technical data or local instructions: violation.
(ii) Inattention to detail or complacency: error (unintentional).
(iii) Incorrectly installed hardware: error (the person intended to install it correctly).
(iv) Performing an unauthorised modification: violation (deliberate and unauthorised)."""),
    ("Question 3: Aviation personnel need to be mindful of many human and environmental factors to minimise human error and prevent incidents or accidents. Name and briefly explain at least (i) two human performance and limitation factors [10 marks]; (ii) two environmental factors [10 marks].", 20,
     [("(i) Two human factors named, e.g. fatigue, stress, complacency, communication, vision/hearing limits, memory, attention", 2), ("(i) Each explained with its effect and how to manage it", 8), ("(ii) Two environmental factors named, e.g. noise, temperature, lighting, weather, vibration, workspace", 2), ("(ii) Each explained with its effect and how to manage it", 8)],
     """(i) Human performance and limitations:
1. Fatigue: tiredness from long duty, night work or disturbed circadian rhythm reduces alertness, memory and judgement and raises errors. Controlled by duty-time limits, rest, shift planning and napping.
2. Stress: high workload, time pressure or personal worries narrow attention and cause errors; acute stress can help short-term but chronic stress harms performance. Controlled by realistic planning, support, and training for peak workload.
(Others: complacency, poor communication, limited memory and attention, vision and hearing limits, lack of knowledge or assertiveness.)
(ii) Environmental factors:
1. Noise: high noise on the ramp or in the hangar masks communication, causes fatigue and can damage hearing. Controlled with hearing protection, quieter areas and clear hand signals.
2. Temperature and weather: heat, cold, rain and wind reduce dexterity, concentration and comfort and can make people rush; controlled with shelter, suitable clothing, breaks and scheduling.
(Others: poor lighting, vibration, cramped or unsafe workspace, hazardous materials.)"""),
    ("Question 4: The Deming wheel (plan-do-check-act) and feedback systems are essential in any aviation product or organisation for safety and continuous improvement. Briefly explain the following systems integrated in an aviation organisation: (i) Quality Management System [4 marks]; (ii) Safety Management System [4 marks]; (iii) Occurrence Reporting System [4 marks].", 12,
     [("(i) QMS: planned system that ensures products and services meet requirements and standards; audits, corrective action, continuous improvement", 4), ("(ii) SMS: systematic approach to managing safety: policy, risk management, assurance, promotion", 4), ("(iii) Occurrence reporting: system for reporting incidents/hazards, investigating, finding causes, sharing lessons; just culture", 4)],
     """(i) Quality Management System (QMS): the organisation's documented policies, procedures and responsibilities that make sure its products and services consistently meet customer and regulatory requirements. It uses the Deming (PDCA) cycle: plan procedures, carry them out, check by audits and inspections, and act with corrective and preventive action for continuous improvement.
(ii) Safety Management System (SMS): a systematic, organisation-wide approach to managing safety, with four components: safety policy and objectives, safety risk management (hazard identification and risk assessment), safety assurance (monitoring and measuring performance) and safety promotion (training and communication). It aims to find and control hazards before they cause accidents.
(iii) Occurrence Reporting System: a confidential, non-punitive system in which staff report incidents, errors and hazards. The reports are analysed for causes, trends and corrective actions and the lessons are shared with the organisation and the regulator, which feeds the SMS and QMS (a just culture encourages reporting)."""),
], issues=["Re-laid: Question 2 of the paper (explain any TWO error models: PEAR, SHELL, Reason's Swiss cheese, Dirty Dozen) repeats a live question and was dropped; Case I questions re-marked 10 + 8 + 20 + 12 = 50."])
Q += case("aero2019", 2, T, C2, [
    ("Question 1: Identify and list the active failures: the factors directly causing the accident.", 20,
     [("Landing on a runway heavily contaminated with water at night; hydroplaning", 5), ("Captain's decisions: accepting a night visual approach, landing without checking the contaminated-runway landing performance", 5), ("Delay and rush: tight schedule pressure, no forecast, add contingency fuel and depart", 5), ("Aircraft overran the end of the runway at taxiing speed; fire in the mud", 5)],
     """Active failures are unsafe acts by the people at the sharp end whose effects are felt at once:
1. The aircraft landed on a runway heavily contaminated with water and hydroplaned; the crew did not allow for the reduced braking action.
2. The crew accepted a night visual approach in thunderstorms and drizzle to a short, wet runway without visual aids, instead of choosing a safer option (hold, divert or different approach).
3. The captain did not check landing performance for a contaminated runway (and the dispatcher also did not bring it up).
4. The aircraft touched down and overran the end of the runway at slightly above taxi speed, ending in soft mud, where a fire started and destroyed the aircraft.
5. Decisions made under time pressure: the captain's delayed departure with no forecast available, and the choice to add contingency fuel (more landing weight) and carry on despite thunderstorms at the destination."""),
    ("Question 2: Identify and list the latent failures: the pre-conditions hidden within the system that contributed indirectly to the accident.", 15,
     [("Runway: short (4,520 ft), steep downslope to the west, poor paving and drainage", 4), ("Poor navigation and visual aids: unreliable NDB, low-intensity lighting, no approach lights, black-hole approach", 4), ("Crew: new captain on type and at Anytown, inexperienced first officer, fatigue/change of schedule/long duty", 4), ("Weather and operational: thunderstorm country, tight turnaround", 3)],
     """Latent failures are conditions that stayed hidden in the system until combined with active failures:
1. Runway: only 4,520 ft long, steep downward slope to the west, poor construction and paving and inadequate drainage, so it floods and hydroplaning is likely.
2. Aids: low-power, short-range NDB unreliable in convective weather; low-intensity runway lighting; no approach lights or visual approach aids, so a black-hole approach at night.
3. Crew experience: captain in his first month as a captain, limited time on type and never into Anytown; first officer very inexperienced (about a month on the line, only daytime visits).
4. Crew fatigue and workload: on duty since 1130, new four-day schedule after three weeks on a different one, delayed flight.
5. Environment: Anytown is thunderstorm country in summer and a tight 15-minute turnaround added schedule pressure."""),
    ("Question 3: Identify and list the latent failures that existed at the decision-making and line-management level.", 15,
     [("Management ignored repeated crew reports of the poor runway, NDB and lighting: no action to rectify", 5), ("Tight schedules with a 15-minute turnaround; no allowance for weather delay", 4), ("Crew assignment and training: inexperienced captain/first officer paired and sent to a demanding airport without route briefing or checks", 3), ("Dispatch and weather: no forecast available; dispatcher did not review contaminated-runway performance limits; poor procedures", 3)],
     """Latent failures at management level (organisation, airline and airport/regulator):
1. The airport operator and authorities did not act on repeated reports by previous crews about the unreliable NDB, low-intensity lighting, lack of approach lights, poor paving and drainage.
2. The airline set a very tight flight schedule (15-minute turnaround) which pushed crews to avoid or shorten delays.
3. Crew pairing and training: a captain in his first month and a first officer with a month's experience were rostered together on an unfamiliar route and airport, without route qualification or extra briefing; the schedule change and long duty day were not managed against fatigue.
4. Dispatch procedures were weak: the dispatcher did not raise contaminated-runway operation or review landing performance limits; no weather forecast was available for the airfield.
5. No effective safety management or hazard-reporting system closed these gaps, and the regulator did not require runway and navigation-aid standards to be met."""),
])
PATTERN = STANDARD
