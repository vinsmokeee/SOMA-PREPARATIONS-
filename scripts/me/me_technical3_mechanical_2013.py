"""ME Technical Paper III (Subject Specialisation Paper), Mechanical Engineering, BCSE 2013 - real paper (RCSC PDF; exam
held 14 October 2013). Same layout as the 2025 Mechanical Engineering paper (the latest: 30 MCQs, 4 short answers x 5,
two 50-mark cases, answer one), so it is ADDED to the pattern.
Re-layout: none needed. Short answers have no printed parts (one 5-mark question each). Case 1 and Case 2 are each one
50-mark question (no part marks printed), as in the Mechanical 2023 module.
The automatic parse lost the fraction and symbol options of MCQs 6, 11, 16, 17 and 30; they were read from the PDF
(6: 5/6, 6/5, 1/4, 2/25; 11: 2, 2 pi, 30/pi, 15/(2 pi); 16: (pi D/100) x N, pi D/N, (D/N) x 100, pi N/D metres per
minute; 17: circle, square, inverted triangle, arrow and D; 30: 1, pi, 1/pi, number of teeth x pi). MCQ 17: options a and
c were printed identically (both wrong); option c is rewritten as another wrong order (Operation, Inspection, transport,
storage, delay) so the four options differ - key b unchanged. MCQ 25 'o' -> degree signs.
Repeats (already live for Mechanical Engineering; not loaded again, recorded as 2013 appearances, not padded):
- MCQ 1 (flywheel arms in tension due to centrifugal force on the rim) = live 2020 MCQ 'Centrifugal force acting on the
  rim causes ... on the flywheel arms.'
- MCQ 2 (kinematic viscosity = dynamic viscosity / density) = live 2022 MCQ 'Kinematic viscosity is the'.
- MCQ 4 (shaft of half the diameter transmits one-eighth the power) = live 2025 MCQ (same shafts, asked the other way:
  'power transmitted by the larger diameter shaft will be ... of the smaller shaft').
- MCQ 6 (200 parts per 8-hour shift, 2 min standard time, productivity 5/6) = live 2020 MCQ (same data, asked the other
  way: 'The productivity of a plant producing 200 parts per shift of 8 hours is 5/6 if the standard time ... is').
- MCQ 7 (relief valve pressure-flow graph, X = pressure override) = live 2018 MCQ, same figure.
- MCQ 10 (air-fuel ratio for complete combustion = stoichiometric) = live 2020 MCQ 'Stoichiometric ratio is'.
- MCQ 12 (factor of safety for ductile materials based on yield strength) = live 2018 MCQ.
- MCQ 20 (pipe 100 mm to 50 mm, 0.5 m/s in, 2 m/s out) = live 2018 MCQ.
- MCQ 23 (diesel = compression ignition because fuel is ignited by the heat of compression) = live 2020 MCQ 'In
  compression-ignition engine' (same options).
- MCQ 28 (positive displacement compressors for pneumatic control) = live 2018 MCQ.
- MCQ 30 (diametral pitch x circular pitch = pi) = live 2018 MCQ 'In spur gears, the product of diametral pitch and
  circular pitch is equal to:'.
So Part I has 19 MCQs here (19 real, no new ones). Figures: none needed (the two figure MCQs, 7 and 20, are repeats).
Kept although similar to a live item: MCQ 3 (worm gears between non-intersecting shafts) - the only similar live item
is a NEW question Claude wrote (2023 N7), so the real RCSC item is kept. Short answer 1 (effect of 8% more initial
tension; live items are the T1/T2 formula and a pulley-diameter problem), short answer 3 (uniform-wear clutch pressures;
live MCQs ask the torque formula), short answer 4 (causes of breakdown, types of maintenance; the live 2022 Case I and a
live hydropower maintenance case ask about maintenance systems at length), Case 1 (applying mechanical engineering to
hydropower development; the live Case 1 with the same ASME 2028 vision asks where Bhutan stands and about legislation in
general) and Case 2 (an RCM programme for medical equipment at JDWNRH; the live maintenance-management case has RCM as one
10-mark part) - similar topics, different questions.
MCQs checked and kept: 13 (PERT = Program(me) Evaluation and Review Technique - the US Navy's original name; "Project"
is a common misnomer); 24 (castle nut - the textbook phrase "extensively used in the automobile industry", Bhandari,
Design of Machine Elements); 27 (fluidised bed: low bed temperature, about 800-900 °C, lowers NOx).
Short answer 1 uses initial tension T0 = (T1 + T2)/2 (centrifugal tension neglected; no slip): the power rises in the
same proportion, by 8%, to 2.7 kW. FLAG for an expert: Case 1 model mentions Bhutan hydropower facts only in general
terms (the paper's own 30 GW figure is kept as printed; current estimates differ).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Mechanical Engineering): BCSE 2013, batch 1"
GROUP_TAG = "mech2013"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "mechanical-engineering"
ADDS_TO_PAPER = True  # 2025 is the latest Mechanical Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2013 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Mechanical Engineering"

MCQ = r"""[
{
"n": 1,
"stem": "Flywheel arms will be subjected to tensile stress due to:",
"opts": [
"Centrifugal force acting on the rim",
"Centripetal force acting on the rim",
"Fluctuation of energy",
"Storage of energy"
]
},
{
"n": 2,
"stem": "Kinematic viscosity of a fluid is defined as:",
"opts": [
"The viscosity of the fluid in motion",
"The ratio of dynamic viscosity to mass density",
"The ratio of static viscosity to mass density",
"The viscosity of fluid in static condition"
]
},
{
"n": 3,
"stem": "Worm gears are widely used for transmission of power:",
"opts": [
"Between shafts of same diameter",
"Between shafts of extremely large diameter",
"Between non-intersecting shafts",
"Between Intersecting shafts"
]
},
{
"n": 4,
"stem": "If two shafts are made of same materials and diameter of one shaft is half of the other, power transmitted by the smaller diameter shaft will be _________ of the larger shaft.",
"opts": [
"Half",
"One-fourth",
"One-eighth",
"One-sixteenth"
]
},
{
"n": 5,
"stem": "Slow and progressive deformation of a material with time under a constant stress is called:",
"opts": [
"Creep",
"Resilience",
"Toughness",
"Elasticity"
]
},
{
"n": 6,
"stem": "A plant produces 200 parts per shift of 8 hours. If the standard time to produce a part is 2 minutes, the productivity of the plant is:",
"opts": [
"b.",
"",
"d.",
""
]
},
{
"n": 7,
"stem": "The diagram shows the pressure Vs flow capacity graph of a relief valve in a hydraulic control system. What is “X” ? X?",
"opts": [
"Actuation pressure",
"Pressure override 100%",
"Pressure drop",
"Flow pressure Flow Capacity 100% Pressure Cracking Full-Flow Pressure Pressure"
]
},
{
"n": 8,
"stem": "In rear wheel drive vehicles with a 4:1 gear ratio in the final drive:",
"opts": [
"Rear wheels would turn four times to turn the front wheels once",
"Propeller shaft would turn four times to turn the rear wheels once",
"One turn of propeller shaft would turn the rear wheels four times",
"One turn of rear wheels would turn the front wheels four times"
]
},
{
"n": 9,
"stem": "For mechanical power transmission between two shafts of smaller distances:",
"opts": [
"Belt drives are preferred",
"Gear drives are preferred",
"Chain drives are preferred",
"All above drives are equally preferred"
]
},
{
"n": 10,
"stem": "The air-fuel ratio necessary to achieve complete combustion is known as",
"opts": [
"Combustion ratio",
"Stoichiometric ratio",
"Calorific ratio",
"Lean fuel mixture"
]
},
{
"n": 11,
"stem": "If the number of teeth of a spur gear is 30 and has a module of 2mm, its circular pitch will be:",
"opts": [
"2",
"2π",
"π",
"π"
]
},
{
"n": 12,
"stem": "For ductile materials, the factor of safety is based on:",
"opts": [
"Tensile strength",
"Ultimate strength",
"Yield strength",
"Compressive strength"
]
},
{
"n": 13,
"stem": "The network model PERT stands for:",
"opts": [
"Project Evaluation and Review Technique",
"Programme Evaluation and Research Tool",
"Programme Evaluation and Review Technique",
"Project Evaluation and Review Tool"
]
},
{
"n": 14,
"stem": "Strain energy per unit volume required to stress the material from zero stress to yield stress is called:",
"opts": [
"Modulus of elasticity",
"Modulus of resilience",
"Modulus of toughness",
"Modulus of stress"
]
},
{
"n": 15,
"stem": "In the ideal gas equation, PV=nRT, “n” is the:",
"opts": [
"Number of molecules",
"Quantity in moles",
"Molecular weight",
"Avogadro number"
]
},
{
"n": 16,
"stem": "If a job of diameter “D” cm is revolving at a speed of “N” r.p.m, cutting speed is computed as:",
"opts": [
"metres per minute π",
"metres per minute",
"metres per minute π",
"metres per minute"
]
},
{
"n": 17,
"stem": "In the process chart, the 5 symbols ; ; ; and D represent",
"opts": [
"Inspection, Operation, transport, storage and delay respectively",
"Operation, Inspection, storage, transport, and delay respectively",
"Inspection, Operation, transport, storage and delay respectively",
"Transport, Inspection, Operation, storage and delay respectively"
]
},
{
"n": 18,
"stem": "When bevel gears having equal number of teeth and equal pitch angles connect two shafts whose axes intersect at right angle, they are known as:",
"opts": [
"Angular bevel gears",
"Internal bevel gears",
"Mitre gears",
"Crown bevel gears"
]
},
{
"n": 19,
"stem": "The unit of measurement of coefficient of dynamic viscosity is:",
"opts": [
"Newtons per second per square metre",
"Newtons per square seconds per metre",
"Newtons per square seconds per square metre,",
"Newton seconds per square metre"
]
},
{
"n": 20,
"stem": "In the pipe shown below, if a fluid of ρ=800kg/m3 is pumped from the end A with an average velocity of 0.5 m/s, it will come out at end B with an average velocity of ________ if there is no accumulation. ɸ100 mm A ɸ50 mm B",
"opts": [
"1 m/s",
"2 m/s",
"3 m/s",
"4 m/s"
]
},
{
"n": 21,
"stem": "Which of the following is the high head hydraulic turbine?",
"opts": [
"Pelton wheel",
"Francis turbine",
"Kaplan turbine",
"Bulb turbine"
]
},
{
"n": 22,
"stem": "Operation of coal fired power plants cause acid rain due to emission of:",
"opts": [
"Carbon dioxide",
"Suspended particulate matters",
"Oxides of sulphur and nitrogen",
"Volatile organic compound."
]
},
{
"n": 23,
"stem": "Diesel engines are often classed as compression-ignition engine because:",
"opts": [
"Fuel is compressed before combustion",
"Fuel is ignited by the heat of compression",
"Compression of air-fuel mixture initiates ignition.",
"Air is compressed"
]
},
{
"n": 24,
"stem": "_________ is a locking device extensively used in automobile industry.",
"opts": [
"Ring nut",
"Jam nut",
"Castle nut",
"Screw nut"
]
},
{
"n": 25,
"stem": "The groove angle of the pulley for V-belt is usually:",
"opts": [
"12o – 18o",
"22o – 28o",
"32o – 38o",
"42o – 48o"
]
},
{
"n": 26,
"stem": "Why do two stroke petrol engines cause more environmental pollution than four stroke engines?",
"opts": [
"Because less number of stroke leads to incomplete combustion",
"Due to combustion of lubricating oil and exhaust of un-burnt fuel",
"Because two stroke engines do not use valves",
"Because spark plug is used for ignition"
]
},
{
"n": 27,
"stem": "Following characteristic of fluidised bed combustion technology of coal leads to reduction in emission:",
"opts": [
"Improved combustion",
"Less consumption of fuel",
"Nitrogen oxide formation is lower than traditional pulverized coal unit",
"Flue gas scrubber unit is installed"
]
},
{
"n": 28,
"stem": "The type of compressors most commonly used for pneumatic control applications is:",
"opts": [
"Turbo compressors",
"Positive displacement compressors",
"Negative displacement compressors",
"Centrifugal compressors"
]
},
{
"n": 29,
"stem": "In electrochemical machining:",
"opts": [
"The tool is made cathode and the work piece anode",
"The tool is made anode and the work piece cathode",
"The electrolyte functions as cathode and work piece as anode",
"The electrolyte functions as anode and work piece as cathode"
]
},
{
"n": 30,
"stem": "In spur gears, Diametral pitch × Circular pitch = ________________.",
"opts": [
"1",
"π",
"π",
"Number of teeth × π"
]
}
]"""

FIX = {
    11: {"opts": ["2", "2π", "30/π", "15/(2π)"]},
    16: {"opts": ["(πD/100) × N metres per minute", "πD/N metres per minute", "(D/N) × 100 metres per minute", "πN/D metres per minute"]},
    17: {"stem": "In a process chart, the five symbols - a circle, a square, an inverted triangle, an arrow and a D - represent",
         "opts": ["Inspection, Operation, transport, storage and delay respectively", "Operation, Inspection, storage, transport and delay respectively",
                  "Operation, Inspection, transport, storage and delay respectively", "Transport, Inspection, Operation, storage and delay respectively"]},
    19: {"opts": ["Newtons per second per square metre", "Newtons per square second per metre", "Newtons per square second per square metre", "Newton seconds per square metre"]},
    25: {"opts": ["12° – 18°", "22° – 28°", "32° – 38°", "42° – 48°"]},
}
KEY = {
    3: ("c", "Worm gears connect non-parallel, non-intersecting shafts (usually at right angles) and give a large speed reduction in one stage."),
    5: ("a", "Creep is slow, progressive (time-dependent) plastic deformation under constant stress, important at high temperatures (turbine blades, boiler tubes)."),
    8: ("b", "A final drive ratio of 4:1 means the propeller shaft (pinion) turns 4 times for each turn of the crown wheel and so of the rear wheels."),
    9: ("b", "For short centre distances gear drives are preferred: they are compact, positive (no slip) and transmit high power; belts and chains suit longer distances."),
    11: ("b", "Circular pitch p = π m = π x 2 mm = 2π mm (the number of teeth is not needed)."),
    13: ("c", "PERT is the Program(me) Evaluation and Review Technique, developed for the US Navy's Polaris programme in 1958; it uses three time estimates (optimistic, most likely, pessimistic)."),
    14: ("b", "Modulus of resilience = strain energy per unit volume up to the elastic (yield) limit = σy²/2E. Modulus of toughness is the energy up to fracture."),
    15: ("b", "In PV = nRT, n is the amount of gas in moles (number of molecules = n x Avogadro's number)."),
    16: ("a", "Cutting speed V = πDN/1000 m/min with D in mm; with D in cm, V = πDN/100 m/min."),
    17: ("b", "ASME process chart symbols: circle = operation, square = inspection, inverted triangle = storage, arrow = transport, D = delay."),
    18: ("c", "Mitre gears are bevel gears with equal numbers of teeth (pitch angles 45°) connecting shafts at right angles; speed ratio 1:1."),
    19: ("d", "τ = μ du/dy, so μ = τ/(du/dy) has units (N/m²)/(1/s) = N s/m² (= Pa s)."),
    21: ("a", "The Pelton wheel (impulse turbine) is used for high heads (above about 250-300 m); Francis for medium heads, Kaplan and bulb turbines for low heads."),
    22: ("c", "Sulphur dioxide and nitrogen oxides from burning coal form sulphuric and nitric acids in the atmosphere, which fall as acid rain."),
    24: ("c", "A castle (castellated) nut locked with a split pin through the shaft is widely used in automobiles (e.g. wheel hubs, steering joints) where vibration could loosen ordinary nuts."),
    25: ("c", "Standard V-belt pulley grooves have an included angle of about 32°-38° (commonly 34-38°); the wedge action increases the grip."),
    26: ("b", "In a two-stroke petrol engine lubricating oil is mixed with the fuel and burnt, and part of the fresh charge escapes through the exhaust port during scavenging (short-circuiting), so HC, CO and smoke emissions are high."),
    27: ("c", "Fluidised bed combustion runs at about 800-900 °C, well below pulverised-coal furnaces, so thermal NOx formation is much lower; limestone added to the bed also captures SO2."),
    29: ("a", "In ECM the tool is the cathode and the workpiece the anode: metal dissolves from the anodic workpiece by electrolysis while electrolyte flushes the gap."),
}

T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    saq(1, T, "2.5 kW power is transmitted by an open belt drive. The linear velocity of the belt is 2.5 m/s. The angle of lap on the smaller pulley is 165° and the coefficient of friction is 0.3. Determine the effect on power transmission if the initial tension in the belt is increased by 8%. (5 marks)",
        [("Effective tension T1 - T2 = P/v = 2500/2.5 = 1000 N", 1),
         ("θ = 165° = 2.880 rad; T1/T2 = e^(μθ) = e^(0.3 x 2.880) = e^0.864 = 2.372", 1),
         ("T2 = 1000/1.372 = 728.6 N, T1 = 1728.6 N; initial tension T0 = (T1 + T2)/2 = 1228.6 N", 1),
         ("New T0 = 1.08 x 1228.6 = 1326.9 N, so T1 + T2 = 2653.8 N with T1/T2 = 2.372: T2 = 786.9 N, T1 = 1866.9 N; T1 - T2 = 1080 N", 1),
         ("New power = 1080 x 2.5 = 2700 W = 2.7 kW: power increases by 0.2 kW, i.e. 8% (in the same proportion as the initial tension; centrifugal tension neglected, no slip)", 1)],
        """Given: P = 2.5 kW = 2500 W, v = 2.5 m/s, θ = 165°, μ = 0.3. Centrifugal tension is neglected.
1. Effective (driving) tension: P = (T1 - T2) v, so T1 - T2 = 2500/2.5 = 1000 N.
2. Angle of lap: θ = 165 x π/180 = 2.880 rad. Tension ratio: T1/T2 = e^(μθ) = e^(0.3 x 2.880) = e^0.864 = 2.372.
3. T2 (2.372 - 1) = 1000, so T2 = 1000/1.372 = 728.6 N and T1 = 1728.6 N.
4. Initial tension: T0 = (T1 + T2)/2 = (1728.6 + 728.6)/2 = 1228.6 N.
5. Increase the initial tension by 8%: T0' = 1.08 x 1228.6 = 1326.9 N, so T1' + T2' = 2 x 1326.9 = 2653.8 N.
The ratio T1'/T2' = 2.372 is unchanged (same μ and θ), so T2' = 2653.8/3.372 = 786.9 N and T1' = 2653.8 - 786.9 = 1866.9 N.
6. New effective tension: T1' - T2' = 1866.9 - 786.9 = 1080 N. New power: P' = 1080 x 2.5 = 2700 W = 2.7 kW.
Effect: the power that can be transmitted rises from 2.5 kW to 2.7 kW - an increase of 0.2 kW, i.e. 8%, the same proportion as the increase in initial tension (at constant belt speed, with T1/T2 fixed by friction, power is proportional to the initial tension). The higher tensions also increase the load on the belt, shafts and bearings and shorten belt life."""),
    saq(2, T, "Differentiate between \"hard\" and \"soft\" automation. What is an \"end effector\" of a robot? List any four devices that equip the robot's wrist. (5 marks)",
        [("Hard (fixed) automation: sequence of operations fixed by the equipment configuration (transfer lines, dedicated machines, cams); high production rate, high initial cost, inflexible - for mass production of one product", 1),
         ("Soft (programmable/ flexible) automation: sequence controlled by a program (CNC, PLC, robots, FMS) that can be changed for new products; flexible, suits batch and varied production, lower rate per product", 1),
         ("End effector: the device attached to the robot's wrist (tool plate) that interacts with the work - grips or holds parts (gripper) or does the process (tool)", 1),
         ("Any four devices: mechanical gripper (two/ multi-finger), vacuum suction cups, magnetic gripper, welding gun/ torch, spray-painting gun, drilling/ grinding spindle, screwdriver/ nut runner, sensors (force/ torque, vision), tool changer", 2)],
        """Hard and soft automation:
- Hard (fixed) automation: the sequence of processing or assembly operations is fixed by the design of the equipment (dedicated machines, transfer lines, cams, special fixtures). It gives very high production rates and low cost per unit, but needs a large initial investment and is inflexible - changing the product means rebuilding the equipment. It suits mass production of a single product (e.g. engine block machining lines, bottling plants).
- Soft (programmable or flexible) automation: the sequence of operations is controlled by a program (CNC machines, PLCs, industrial robots, flexible manufacturing systems). The program can be changed to make a different product, so it is flexible and suits batch production and product variety, but production rates are lower than with hard automation and programming/ set-up skills are needed.
End effector: the device fixed to the robot's wrist (the last link/ tool flange) that actually interacts with the workpiece or performs the task - either a gripper that picks up, holds and places objects, or a tool that carries out a process.
Devices fitted to a robot's wrist: 1. Mechanical grippers (two- or multi-finger, parallel or angular jaws). 2. Vacuum suction cups. 3. Magnetic (electromagnetic) grippers. 4. Spot- or arc-welding gun/ torch. 5. Spray-painting gun. 6. Drilling, grinding, deburring or polishing spindle. 7. Screwdriver or nut runner. 8. Sensors - force/ torque sensor, vision camera - and quick tool changers. (Any four.)"""),
    saq(3, T, "Determine the maximum, minimum and average pressure in a plate clutch when the axial force is 5 kN and the inner and outer radii of the contact surface are 50 mm and 100 mm respectively. Assume uniform wear and ensure that the solution is in SI units. (5 marks)",
        [("Uniform wear: p x r = C (constant); W = 2πC(r2 - r1)", 1),
         ("C = W/[2π(r2 - r1)] = 5000/(2π x 0.05) = 15 915 N/m", 1),
         ("Maximum pressure at the inner radius: p_max = C/r1 = 15 915/0.05 = 318 310 N/m² ≈ 0.318 MPa", 1),
         ("Minimum pressure at the outer radius: p_min = C/r2 = 15 915/0.1 = 159 155 N/m² ≈ 0.159 MPa", 1),
         ("Average pressure p_avg = W/[π(r2² - r1²)] = 5000/[π(0.01 - 0.0025)] = 212 207 N/m² ≈ 0.212 MPa", 1)],
        """Data: W = 5 kN = 5000 N; r1 = 50 mm = 0.05 m; r2 = 100 mm = 0.1 m.
Uniform wear theory: wear is proportional to p x v, and v is proportional to r, so p x r = C (constant).
Axial force: W = ∫ p 2πr dr (from r1 to r2) = 2πC (r2 - r1).
C = W / [2π (r2 - r1)] = 5000 / (2π x 0.05) = 5000 / 0.31416 = 15 915 N/m.
Maximum pressure (at the inner radius): p_max = C / r1 = 15 915 / 0.05 = 318 310 N/m² = 0.318 MPa (318.3 kPa).
Minimum pressure (at the outer radius): p_min = C / r2 = 15 915 / 0.1 = 159 155 N/m² = 0.159 MPa (159.2 kPa).
Average pressure: p_avg = W / [π (r2² - r1²)] = 5000 / [π (0.01 - 0.0025)] = 5000 / 0.023562 = 212 207 N/m² = 0.212 MPa (212.2 kPa).
Check: p_avg lies between p_min and p_max, and p_max = 2 p_min since r2 = 2 r1."""),
    saq(4, T, "What are the causes of equipment breakdown? What are the different types of equipment maintenance? Give two advantages of each type of maintenance. (5 marks)",
        [("Causes: wear and tear/ ageing, fatigue; poor or no lubrication; overloading, misuse and operator error; poor installation, misalignment, imbalance, loose parts; poor maintenance/ wrong spares; design or material defects; environment - dust, moisture, corrosion, heat, voltage fluctuation", 1.5),
         ("Breakdown (corrective/ run-to-failure) maintenance - advantages: no planning or cost until failure; full use of component life; low staff needs; suits cheap, non-critical items", 1),
         ("Preventive (time-based, planned) maintenance - advantages: fewer unexpected breakdowns, longer equipment life, planned downtime and spares, safer, lower overall cost", 1),
         ("Predictive (condition-based) maintenance - advantages: maintenance only when needed (vibration, oil, thermography, ultrasound), failures foreseen, less downtime and fewer unnecessary part changes", 1),
         ("Others with advantages: proactive/ design-out maintenance (removes root causes), TPM (operator involvement, higher OEE), RCM (tasks matched to failure consequences)", 0.5)],
        """Causes of equipment breakdown:
- Normal wear and tear, ageing and fatigue of parts (bearings, seals, gears, belts).
- Inadequate or wrong lubrication; contamination of oil.
- Overloading, misuse and operator errors; running outside design limits.
- Poor installation - misalignment, imbalance, loose foundations or fasteners.
- Poor or irregular maintenance and use of wrong or sub-standard spare parts.
- Design, manufacturing or material defects.
- Environmental factors - dust, moisture, corrosion, high temperature, vibration, voltage fluctuations (for electrical parts).
Types of maintenance and two advantages of each:
1. Breakdown (corrective, run-to-failure) maintenance - repair only after failure. Advantages: no planning effort or cost until a failure occurs; the full life of each component is used; suits cheap, non-critical or redundant items.
2. Preventive (planned, time-based) maintenance - inspection, lubrication, adjustment and part replacement at fixed intervals. Advantages: fewer unexpected breakdowns and greater safety; downtime, labour and spares can be planned; equipment life is longer.
3. Predictive (condition-based) maintenance - condition is monitored (vibration analysis, oil analysis, thermography, ultrasonic testing) and work is done when deterioration is detected. Advantages: maintenance only when needed, so fewer unnecessary part changes; failures are foreseen early, reducing downtime and secondary damage.
4. Proactive/ design-out maintenance (root-cause removal, redesign), total productive maintenance (operators do routine care; higher overall equipment effectiveness) and reliability-centred maintenance (tasks chosen by failure consequences) are modern approaches that combine these: they lower life-cycle cost and raise reliability."""),
]

C1 = """Case 1
The Global Summit on the Future of Mechanical Engineering organised by the American Society of Mechanical Engineers (ASME) in 2008 came up with a vision statement called "2028 Vision for Mechanical Engineering", which stated that "Mechanical engineering will develop engineering solutions that foster a cleaner, healthier, safer and sustainable world".
The national strategic resource of Bhutan is hydropower, with a total estimated potential of about 30 GW. Therefore, harnessing the hydropower resource is vital for the socio-economic development of the country to achieve Gross National Happiness."""
C2 = """Case 2
Mechanical engineers are indispensable for the design, production and maintenance of medical equipment, tools and life support facilities. Knowledge of heating, ventilation and air conditioning, fluid mechanics/ dynamics, thermodynamics, numerical methods, etc. is valuable for the operation, maintenance and research initiatives in major hospitals. In the Bhutanese context, the skills and knowledge of mechanical engineers could be gainfully used to maintain the medical equipment used by doctors for the diagnosis, monitoring or treatment of diseases, to increase the availability and reduce breakdowns of this vital equipment. As a result, the reliability of medical equipment will be greatly improved and medical services for the public will be enhanced. In doing so, the Reliability Centred Maintenance (RCM) method can be appropriately adopted for planning the medical equipment maintenance programme in the hospital."""

Q += case("mech2013", 1, T, C1, items=[
    ("In line with the above vision, how do you plan to apply your mechanical engineering skills for the successful hydropower development in the country?", 50,
     [("Link to the vision and Bhutan: hydropower as clean, renewable energy and export earnings; mechanical engineers' role across the project cycle (planning, design, manufacture, construction, erection, O&M); cleaner, healthier, safer, sustainable", 6),
      ("Planning and design: hydrology and head/ flow data, choice of turbine type and size (Pelton for high heads, Francis medium, Kaplan low), specific speed, number of units, efficiency; penstock and steel structures (thickness, water hammer, surge), valves, gates, hoists, cranes, cooling water, ventilation/ HVAC and fire fighting of underground powerhouses", 10),
      ("Construction: heavy equipment and tunnelling machinery (TBMs, drill jumbos, crushers, batching plants) - selection, fleet maintenance, fuel efficiency; fabrication and welding quality (NDT), corrosion protection; erection, alignment, testing and commissioning of turbines and auxiliaries", 8),
      ("Operation and maintenance: sediment (silt) erosion and cavitation of runners in Himalayan rivers - hard coatings, desilting, monsoon operation, repair/ welding; preventive, predictive (vibration, oil, thermography) and RCM maintenance to maximise availability; spare parts and local repair workshops; efficiency upgrades and renovation", 10),
      ("Cleaner/ sustainable: minimise environmental impact - environmental flows, fish passage, spoil and dust control, efficient equipment, recycling oil and scrap, low-emission machinery; small/ mini and run-of-river plants for remote areas; local manufacturing and value addition (hydro-based industry)", 6),
      ("Safer/ healthier: occupational health and safety on sites (tunnels, heights, confined spaces, lifting), risk assessment and PPE, dam and penstock safety, emergency plans; worker welfare, camps, sanitation", 5),
      ("Capacity and implementation: training Bhutanese engineers and technicians, research and standards, cooperation with developers and partners, monitoring and evaluation; conclusion tied to GNH", 5)],
     """Introduction: Hydropower is Bhutan's main strategic resource - a clean, renewable source of electricity for the country and of export earnings that fund development and Gross National Happiness. Mechanical engineers are involved in every stage of a hydropower project, and each stage gives a chance to work towards the ASME 2028 vision of a cleaner, healthier, safer and sustainable world. My plan is to apply mechanical engineering skills as follows.
1. Planning and design of electromechanical works: using hydrological (flow-duration) and topographical data to fix design discharge and net head; selecting the type, size and number of turbines (Pelton for high heads, Francis for medium heads, Kaplan or bulb for low heads, based on specific speed) for the best efficiency over the expected flow range; designing or checking the penstock and other steel structures (wall thickness, water-hammer and surge analysis, anchor blocks), main inlet valves, intake and spillway gates and their hoists, EOT cranes, cooling-water, drainage and dewatering systems, compressed air, oil systems, ventilation and air conditioning and fire-fighting for underground powerhouses; and specifying materials that resist the sediment-laden Himalayan rivers.
2. Construction: selecting, operating and maintaining the heavy equipment and tunnelling machinery (excavators, dump trucks, drill jumbos, tunnel boring machines, crushers, concrete batching plants), keeping them fuel-efficient and available; supervising fabrication and welding of penstocks and gates with quality control and non-destructive testing (radiography, ultrasonic), surface preparation and corrosion protection; and erection, alignment, testing and commissioning of turbines, governors and auxiliaries with the electrical engineers.
3. Operation and maintenance: Bhutan's rivers carry heavy silt in the monsoon, which erodes turbine runners, nozzles, needles and guide vanes, together with cavitation. I would apply erosion-resistant hard coatings (e.g. tungsten-carbide sprayed coatings), good desilting arrangements, operating rules in high-silt periods and timely weld repair. I would set up planned preventive maintenance, predictive (condition-based) monitoring - vibration, oil analysis, thermography, efficiency testing - and reliability-centred maintenance to reduce forced outages and maximise generation; keep a spare-parts and spare-runner policy; build local repair and machining facilities so that work is not sent abroad; and plan renovation, modernisation and uprating of older plants.
4. Cleaner and sustainable: design and operate plants to minimise environmental harm - maintain environmental flows, provide fish passages where needed, control dust, noise and muck disposal during construction, prevent oil spills and recycle used oil and scrap; use energy-efficient, low-emission machinery; promote small, mini and micro hydropower and run-of-river schemes for remote communities; and encourage hydro-based industries and local manufacturing of components, keeping more value inside the country.
5. Safer and healthier: apply occupational health and safety management on sites - risk assessment, safe work procedures for tunnels, confined spaces, work at heights and heavy lifting, inspection of cranes and lifting tackle, ventilation and gas monitoring in tunnels, proper PPE, training and emergency plans; dam, gate and penstock safety and flood-warning systems for downstream communities; and decent camps, water and sanitation for workers.
6. Capacity building and implementation: train Bhutanese engineers, technicians and operators so that the country can design, build and maintain its plants with less dependence on foreign experts; work with the hydropower developers and partners, universities and research institutions; adopt standards and codes; and monitor performance (availability, efficiency, outages, safety records) to keep improving.
Conclusion: by applying sound design, quality construction, modern maintenance, environmental care and safety, and by building national capacity, mechanical engineers can help Bhutan harness its hydropower potential in a clean, safe and sustainable way that supports Gross National Happiness."""),
])
Q += case("mech2013", 2, T, C2, items=[
    ("If you are appointed as a biomedical engineer at the Jigme Dorji Wangchuck National Referral Hospital (JDWNRH), Thimphu, how would you implement a Reliability Centred Maintenance (RCM) programme for the maintenance of medical equipment? Present your proposal with a clear description of the concepts and stages of RCM.", 50,
     [("Concept: RCM - a process to decide what must be done so that each asset keeps doing what its users need in its present operating context; focus on preserving FUNCTIONS and on the CONSEQUENCES of failure; origin in aviation (Nowlan and Heap 1978); SAE JA1011 seven questions", 8),
      ("Key ideas: functions and performance standards; functional failures; failure modes and effects (FMEA/ FMECA); failure consequences (hidden, safety/ environmental, operational, non-operational); failure patterns - most failures are not age-related; P-F interval", 8),
      ("Task selection: condition-based (predictive) tasks, scheduled restoration, scheduled replacement/ discard, failure-finding tasks for hidden failures (alarms, back-up batteries), run-to-failure where acceptable, redesign/ one-time changes; tasks must be technically feasible and worth doing", 8),
      ("Stages at JDWNRH: set up team and scope (biomedical engineers, technicians, clinicians, management); equipment inventory and coding; criticality/ risk ranking (function, physical risk to patient, maintenance needs, incident history - e.g. ventilators, anaesthesia machines, defibrillators, infusion pumps, monitors, imaging, sterilisers, oxygen and HVAC); analysis of selected equipment (functions, failures, modes, effects, consequences); task selection and frequencies (manufacturer manuals)", 12),
      ("Implementation: computerised maintenance management system and work orders, schedules and checklists, calibration and electrical safety testing, spare parts and contracts (manufacturer/ supplier support, lead time from abroad), tools and test equipment, training of technicians and users (user errors), documentation", 8),
      ("Living programme and benefits: KPIs (uptime/ availability, MTBF, MTTR, PM completion, cost), failure reporting and root-cause analysis, periodic review; benefits - higher reliability and patient safety, fewer breakdowns and referrals abroad, lower cost; challenges - data, skills, funding, spares - and how to meet them", 6)],
     """Proposal: Reliability Centred Maintenance (RCM) programme for medical equipment at JDWNRH
1. Concept of RCM
RCM is a structured process for deciding what must be done to make sure that every physical asset continues to do what its users want it to do in its present operating context. It was developed in the civil aviation industry (Nowlan and Heap, United Airlines, 1978) and is defined in standard SAE JA1011. Instead of maintaining every item on a fixed calendar, RCM focuses on preserving the functions of the equipment and on the consequences of failure. It answers seven questions for each asset: (1) What are its functions and performance standards? (2) In what ways can it fail to fulfil them (functional failures)? (3) What causes each failure (failure modes)? (4) What happens when each failure occurs (failure effects)? (5) In what way does each failure matter (consequences - hidden, safety/ environmental, operational, non-operational)? (6) What can be done to predict or prevent each failure (proactive tasks and intervals)? (7) What should be done if no suitable proactive task is found (default actions - failure-finding, redesign, run-to-failure)?
Key ideas: studies showed that most failures are not age-related (only a few failure patterns show wear-out), so time-based overhaul is often useless; many failures give warning - the P-F interval between a detectable potential failure (P) and functional failure (F) - so condition monitoring is effective; hidden failures (alarms, back-up batteries, protective devices) need failure-finding tasks; and the choice of task depends on whether it is technically feasible and worth doing in view of the consequences.
2. Task types: condition-based (predictive) tasks - checking battery capacity, measuring leakage current, flow and pressure accuracy, vibration or temperature; scheduled restoration (overhaul) and scheduled discard (replacing filters, seals, tubing, sensors, batteries at set intervals); failure-finding tasks for hidden functions (testing alarms, defibrillator self-tests and discharge tests, back-up power); run-to-failure for low-risk, cheap items; and redesign or one-time changes (better power protection, user training, changed procedures).
3. Stages of implementation at JDWNRH
Stage 1 - Preparation: obtain management support; form an RCM team (biomedical engineers and technicians, clinical users such as ICU, OT and radiology staff, the stores/ procurement section); define objectives and scope; train the team in RCM.
Stage 2 - Equipment inventory: register every item (type, make, model, serial number, location, age, supplier, manuals, service history) and give it an asset code.
Stage 3 - Criticality ranking: score each item by its clinical function (life support, therapeutic, diagnostic, analytical), physical risk to patients and staff if it fails, maintenance requirements and incident history. High-priority items include ventilators, anaesthesia machines, defibrillators, infusion and syringe pumps, patient monitors, dialysis machines, incubators and radiant warmers, X-ray/ CT/ ultrasound equipment, autoclaves and sterilisers, and supporting mechanical systems - medical gas (oxygen plant and pipelines), suction, operating theatre HVAC, boilers and lifts.
Stage 4 - Functional and failure analysis (FMEA/ FMECA) of the critical equipment: list functions and performance standards (e.g. a ventilator must deliver the set tidal volume within 10% and alarm on disconnection); functional failures; failure modes (sensor drift, valve leaks, battery failure, power surges, user error, blocked filters); their effects and consequences.
Stage 5 - Task selection and intervals: choose applicable and effective tasks for each failure mode using the RCM decision logic, with frequencies based on manufacturers' recommendations, the P-F interval and the hospital's own failure data; include performance verification, calibration and electrical safety testing.
Stage 6 - Implementation: prepare a maintenance plan and checklists; set up a computerised maintenance management system (CMMS) for schedules, work orders and history; arrange test equipment (electrical safety analyser, gas flow analyser, defibrillator analyser, patient simulators); keep critical spare parts in stock and agree service contracts with suppliers, as spares come mostly from abroad with long lead times; train technicians and also the users (many failures are user errors); protect equipment with voltage stabilisers/ UPS and good environmental conditions.
Stage 7 - Monitoring and continuous improvement (living programme): record every failure and repair; track key performance indicators - equipment availability (uptime), mean time between failures (MTBF), mean time to repair (MTTR), planned maintenance completion rate, cost; carry out root-cause analysis of repeated failures; review and update the tasks regularly; extend the programme to regional and district hospitals.
4. Expected benefits: higher reliability and availability of life-saving equipment; better patient and staff safety; fewer breakdowns, emergency repairs and referrals of patients abroad; lower life-cycle costs and better use of limited funds and skilled staff; documented maintenance for audits and accreditation; better information for procurement and replacement planning.
5. Challenges and responses: lack of failure data (start with manufacturers' data and build records in the CMMS); shortage of trained staff (training, partnerships with suppliers and other hospitals); many makes and models (standardise procurement); spare-part delays (critical spares stock, framework contracts); funding (show savings from fewer breakdowns)."""),
])
PATTERN = STANDARD
