"""ME Technical Paper III (Subject Specialisation Paper), Mechanical Engineering, BCSE 2023 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2025 Mechanical Engineering paper (the latest), so it is ADDED to the pattern.
Figure from the paper: short answer 3 (copper bar in steel tube). Case I is one 50-mark question (no part marks printed).
Short answer 1 assumes the condenser (ambient) temperature is the fish supply temperature, 30 °C (textbook version of this problem).
Repeat (already in the bank; recorded as a 2023 appearance): MCQ 12 (bevel gears).
Replaced by new MCQs (marked new): 4 (no option says an alternator generates AC), 11 (top and bottom surfaces both carry
the maximum bending stress), 14 (MIG and stick welding both use consumable electrodes), 20 (shell-and-tube and double-pipe
both defensible), 21 (absorbing energy without permanent deformation is resilience, not listed), 23 (cast iron and steel
both used for gears).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Mechanical Engineering): BCSE 2023, batch 1"
GROUP_TAG = "mech2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "mechanical-engineering"
ADDS_TO_PAPER = True  # 2025 is the latest Mechanical Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Mechanical Engineering"

MCQ = r"""[
{
"n": 1,
"stem": "One tonne refrigerating machine means that",
"opts": [
"one tonne if the total mass of the machine.",
"one tonne of refrigerant is used.",
"one tonne of water can be converted into ice.",
"one tonne of ice when melting from and at 0oC in 24 hours produces a refrigeration effect equivalent to 210kJ/min."
]
},
{
"n": 2,
"stem": "What type of material can be easily deformed under stress and return to its original shape when the stress is removed?",
"opts": [
"Elastic",
"Plastic",
"Brittle",
"Ductile"
]
},
{
"n": 3,
"stem": "________ states that the rate of heat transfer is directly proportional to the temperature difference and inversely proportional to the thickness of the material.",
"opts": [
"Fourier's Law",
"Newton's Law of Cooling",
"Ohm's Law",
"Pascal's Law"
]
},
{
"n": 4,
"stem": "What is the primary function of an alternator in a power generation system?",
"opts": [
"Voltage Regulation",
"Current Amplification",
"Mechanical Load Balancing",
"AC-to-DC Conversion"
]
},
{
"n": 5,
"stem": "________ is not a primary mode of heat transfer.",
"opts": [
"Conduction",
"Convection",
"Reflection",
"Radiation"
]
},
{
"n": 6,
"stem": "The type of thread profile commonly used in nuts and bolts is",
"opts": [
"Square",
"Acme",
"Trapezoidal",
"V-thread"
]
},
{
"n": 7,
"stem": "The device used to measure small forces and convert them into electrical signals is called",
"opts": [
"Voltmeter",
"Ammeter",
"Thermocouple",
"Load Cell"
]
},
{
"n": 8,
"stem": "In a refrigeration cycle, ______ is responsible for removing heat from the refrigerant.",
"opts": [
"Condenser",
"Compressor",
"Evaporator",
"Expansion Valve"
]
},
{
"n": 9,
"stem": "Which of the following materials has the highest coefficient of thermal expansion?",
"opts": [
"Steel",
"Aluminium",
"Copper",
"Glass"
]
},
{
"n": 10,
"stem": "The property of a fluid that causes it to resist shear deformation is known as",
"opts": [
"Viscosity",
"Elasticity",
"Ductility",
"Hardness"
]
},
{
"n": 11,
"stem": "The bending stress in a beam is highest at",
"opts": [
"Neutral Axis",
"Top Surface",
"Bottom Surface",
"Mid-span"
]
},
{
"n": 12,
"stem": "Which type of gear is used to transmit power between non-parallel, intersecting shafts?",
"opts": [
"Spur Gear",
"Helical Gear",
"Bevel Gear",
"Worm Gear"
]
},
{
"n": 13,
"stem": "The Carnot efficiency of an ideal heat engine operating between two temperature reservoirs is maximum when",
"opts": [
"the temperature difference is small.",
"the temperature difference is large.",
"the engine operates reversibly.",
"the engine operates irreversibly."
]
},
{
"n": 14,
"stem": "Which type of welding uses a consumable electrode that also acts as a filler material?",
"opts": [
"TIG welding",
"MIG welding",
"Stick welding",
"Gas welding"
]
},
{
"n": 15,
"stem": "______ states that the total pressure exerted by a mixture of ideal gases is equal to the sum of the partial pressures of individual gases?",
"opts": [
"Boyle's Law",
"Charles's Law",
"Dalton's Law",
"Gay-Lussac's Law"
]
},
{
"n": 16,
"stem": "Which of the following materials has the highest Young's Modulus?",
"opts": [
"Rubber",
"Steel",
"Glass",
"Aluminium"
]
},
{
"n": 17,
"stem": "What type of stress is caused by forces that act parallel to the cross-sectional area of an object?",
"opts": [
"Tensile stress",
"Compressive stress",
"Shear stress",
"Bending stress"
]
},
{
"n": 18,
"stem": "What type of material can undergo substantial plastic deformation before fracturing?",
"opts": [
"Brittle",
"Ductile",
"Elastic",
"Hard"
]
},
{
"n": 19,
"stem": "What is the maximum mechanical advantage of a simple lever with an ideal mechanical advantage of 4?",
"opts": [
"2",
"3",
"4",
"5"
]
},
{
"n": 20,
"stem": "What type of heat exchanger has parallel tubes through which the hot and cold fluids flow?",
"opts": [
"Shell and Tube",
"Plate",
"Finned Tube",
"Double-Pipe"
]
},
{
"n": 21,
"stem": "The property of a material that describes its ability to absorb energy without undergoing permanent deformation is known as",
"opts": [
"Elasticity",
"Hardness",
"Toughness",
"Brittleness"
]
},
{
"n": 22,
"stem": "What is the purpose of a flywheel in a mechanical system?",
"opts": [
"Increase torque",
"Store and release energy",
"Generate electricity",
"Control fluid flow"
]
},
{
"n": 23,
"stem": "_______ is commonly used for manufacturing gears due to its high strength and wear resistance.",
"opts": [
"Aluminium",
"Copper",
"Stainless steel",
"Cast iron"
]
},
{
"n": 24,
"stem": "The phenomenon of a material undergoing a permanent deformation when subjected to a load that is not strong enough to fracture it is known as",
"opts": [
"Fatigue",
"Creep",
"Elastic deformation",
"Plastic deformation"
]
},
{
"n": 25,
"stem": "_______ states that the rate of heat transfer through a material is directly proportional to the temperature difference and the cross-sectional area, and inversely proportional to the thickness of the material.",
"opts": [
"Fourier's law",
"Newton's law of cooling",
"Ohm's law",
"Stefan-Boltzmann law"
]
},
{
"n": 26,
"stem": "What is the purpose of a differential in an automobile?",
"opts": [
"To control steering",
"To transmit power to the wheels",
"To regulate fuel flow",
"To adjust suspension stiffness"
]
},
{
"n": 27,
"stem": "The process of removing rust and scale from metal surfaces using abrasive particles is called",
"opts": [
"Anodizing",
"Electroplating",
"Sandblasting",
"Galvanizing"
]
},
{
"n": 28,
"stem": "The principle of conservation of angular momentum states that:",
"opts": [
"angular momentum is always conserved in an isolated system.",
"angular momentum is conserved only if there are no external torques.",
"angular momentum is conserved only if the system is rotating about its center of mass.",
"angular momentum is not conserved in any system."
]
},
{
"n": 29,
"stem": "What valve is commonly used to regulate the flow of fluids by adjusting the position of a disc inside the valve body?",
"opts": [
"Ball valve",
"Gate valve",
"Globe valve",
"Check valve"
]
},
{
"n": 30,
"stem": "The cold working of metals is carried out ___________ the re-crystallisation temperature.",
"opts": [
"above",
"exactly at",
"0oC",
"below"
]
}
]"""
FIX = {1: {"opts": ["one tonne is the total mass of the machine.", "one tonne of refrigerant is used.", "one tonne of water can be converted into ice.",
                    "one tonne of ice when melting from and at 0 °C in 24 hours produces a refrigeration effect equivalent to 210 kJ/min."]},
       30: {"opts": ["above", "exactly at", "0 °C", "below"]}}
KEY = {
    1: ("d", "1 TR = refrigeration effect of 1 tonne of ice melting at 0 °C in 24 h ≈ 210 kJ/min (3.5 kW)."), 2: ("a", "Elastic materials recover their shape."),
    3: ("a", "Fourier's law of conduction."), 5: ("c", "The modes are conduction, convection and radiation."), 6: ("d", "V (ISO metric) threads are used in nuts and bolts."),
    7: ("d", "A load cell converts force into an electrical signal."), 8: ("a", "The condenser rejects heat from the refrigerant."),
    9: ("b", "Aluminium (about 23 × 10⁻⁶/°C) expands most of these."), 10: ("a", "Viscosity."),
    13: ("b", "η = 1 - T_L/T_H is larger when the temperature difference is larger."), 15: ("c", "Dalton's law of partial pressures."),
    16: ("b", "Steel, about 200 GPa."), 17: ("c", "Shear stress."), 18: ("b", "Ductile."), 19: ("c", "With no friction the actual MA can at most equal the IMA, 4."),
    22: ("b", "A flywheel stores and releases kinetic energy to smooth speed fluctuations."), 24: ("d", "Plastic deformation."), 25: ("a", "Fourier's law: Q = kA ΔT / L."),
    26: ("b", "The differential transmits power to the driving wheels while letting them turn at different speeds."), 27: ("c", "Sandblasting."),
    28: ("b", "Angular momentum is conserved when no external torque acts."), 29: ("c", "A globe valve throttles flow by moving a disc relative to its seat."),
    30: ("d", "Cold working is done below the recrystallisation temperature."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "An alternator converts", ["mechanical energy into alternating-current electrical energy", "AC into DC", "electrical energy into mechanical energy", "heat directly into electricity"], "a",
            "An alternator (synchronous generator) produces AC from mechanical input."),
    new_mcq(2, T, "In a simply supported beam carrying a load, the bending stress at the neutral axis is", ["maximum", "zero", "equal to the shear stress", "equal to the yield stress"], "b",
            "Bending stress varies linearly from zero at the neutral axis to maximum at the outer fibres."),
    new_mcq(3, T, "TIG welding uses", ["a consumable wire electrode", "a non-consumable tungsten electrode", "a flux-coated consumable stick", "an oxy-acetylene flame"], "b",
            "Gas tungsten arc (TIG) welding uses a non-consumable tungsten electrode with separate filler."),
    new_mcq(4, T, "In a counter-flow heat exchanger, the hot and cold fluids flow", ["in the same direction", "in opposite directions", "at right angles", "alternately in the same pipe"], "b",
            "Counter-flow gives a larger mean temperature difference and higher effectiveness than parallel flow."),
    new_mcq(5, T, "The strain energy stored per unit volume of a material up to its elastic limit is called", ["resilience", "toughness", "hardness", "creep"], "a",
            "Resilience is energy absorbed without permanent deformation; toughness includes plastic deformation up to fracture."),
    new_mcq(6, T, "Case-hardened alloy steels are widely used for gears mainly because they provide", ["a hard, wear-resistant surface with a tough core", "very low weight", "high electrical conductivity", "low cost only"], "a",
            "Carburising/ case hardening gives surface wear resistance while the core resists shock."),
    new_mcq(7, T, "A worm and worm wheel drive is used to transmit power between shafts that are", ["parallel", "non-intersecting and at right angles, with a large speed reduction", "coaxial", "intersecting at 45°"], "b",
            "Worm gears connect non-intersecting perpendicular shafts and give high reduction ratios."),
    saq(1, T, """A cold storage plant is required to store 20 tonnes of fish. The fish is supplied at a temperature of 30 °C. The specific heat of fish above freezing point is 2.9 kJ/kg K. The specific heat of fish below freezing point is 1.26 kJ/kg K. The fish is stored in the cold storage which is maintained at -8 °C. The freezing point of fish is -4 °C. The latent heat of fish is 235 kJ/kg. If the plant requires 75 kW to drive it, find (assume actual coefficient of performance (COP) of the plant as 0.3 of the Carnot COP):
a) The capacity of the plant. (2.5 marks)
b) Time taken to achieve the cooling. (2.5 marks)""",
        [("a) COP_Carnot = T_L/(T_H - T_L) = 265/(303 - 265) = 6.97; actual COP = 0.3 × 6.97 = 2.09; capacity = COP × W = 2.09 × 75 ≈ 156.9 kW ≈ 44.6 TR", 2.5),
         ("b) Heat removed: 20 000 × [2.9 × 34 + 235 + 1.26 × 4] = 6 772 800 kJ; time = 6 772 800/156.9 ≈ 43 165 s ≈ 12 hours", 2.5)],
        """a) Temperatures: T_L = -8 °C = 265 K; T_H = 30 °C = 303 K. COP_Carnot = 265/(303 - 265) = 6.97; actual COP = 0.3 × 6.97 = 2.09. Refrigerating capacity = COP × power = 2.09 × 75 = 156.9 kW = 156.9/3.5 ≈ 44.6 TR.
b) Heat to be removed per kg: cooling 30 → -4 °C = 2.9 × 34 = 98.6 kJ; freezing = 235 kJ; cooling -4 → -8 °C = 1.26 × 4 = 5.04 kJ; total 338.64 kJ/kg. For 20 000 kg: Q = 6 772 800 kJ. Time = 6 772 800/156.9 = 43 165 s ≈ 12 hours."""),
    saq(2, T, "What are the 10 steps of CNC programming? Briefly explain them. (5 marks)",
        [("Steps (0.5 each, any ten in order): study drawing; select machine and workholding; choose tools; decide process/ operation sequence; set work coordinate system/ program zero; calculate tool path coordinates; select cutting parameters (speed, feed, depth); write program (G and M codes); simulate/ verify (dry run); load, set tool offsets, run first part and inspect/ edit", 5)],
        "1. Study the part drawing (dimensions, tolerances, material). 2. Select the CNC machine and work-holding method. 3. Select cutting tools. 4. Plan the sequence of operations (roughing, finishing, drilling). 5. Fix the work coordinate system and program zero. 6. Calculate tool path coordinates for each point. 7. Choose cutting parameters - spindle speed, feed rate and depth of cut. 8. Write the part program with G-codes (motion) and M-codes (miscellaneous functions) - or generate it with CAM. 9. Verify the program by simulation and a dry run. 10. Load the program, set tool offsets and work offsets, machine the first part, inspect it and edit the program if needed."),
    saq(3, T, "A Ø50 mm copper bar is placed within a steel tube of 75 mm external diameter and 50 mm internal diameter of exactly the same length. The two pieces are rigidly fixed together by two Ø18 mm pins at each end passing through the bar and tube as shown in the figure. Calculate the stress induced in the copper bar, steel tube and pins if the temperature of the combination is raised by 50 °C. Take Es = 210 GN/m², Ec = 105 GN/m², αs = 11.5 × 10⁻⁶/°C and αc = 17 × 10⁻⁶/°C. (5 marks)",
        [("Areas: Ac = 1963.5 mm², As = 2454.4 mm²; copper (higher α) in compression, steel in tension; equilibrium σc·Ac = σs·As", 1.5),
         ("Compatibility: σs/Es + σc/Ec = (αc - αs)ΔT = 2.75 × 10⁻⁴ → σs = 16.5 MPa (tension), σc = 20.6 MPa (compression)", 2), ("Load P = 16.5 × 2454.4 ≈ 40.5 kN; pins in double shear: τ = 40 497/(2 × 254.5) ≈ 79.6 MPa", 1.5)],
        "Areas: Ac = π/4 × 50² = 1963.5 mm²; As = π/4 × (75² - 50²) = 2454.4 mm². Copper expands more, so it is compressed and the steel is stretched by the same force P: σc·Ac = σs·As, so σc = 1.25 σs. Compatibility (final lengths equal): σs/Es + σc/Ec = (αc - αs)ΔT = 5.5 × 10⁻⁶ × 50 = 2.75 × 10⁻⁴. So σs/210 000 + 1.25σs/105 000 = 2.75 × 10⁻⁴ → σs = 16.5 N/mm² (tensile) and σc = 20.6 N/mm² (compressive). Force P = 16.5 × 2454.4 = 40 497 N. Each pin is in double shear: τ = P/(2 × π/4 × 18²) = 40 497/508.9 ≈ 79.6 N/mm².", image="/papers/me/tech3-mech-2023-composite-bar.png"),
    saq(4, T, """a) Define fusion welding and forge welding. Explain different types of fusion welding. (2.5 marks)
b) State four advantages and disadvantages each of welding over riveting. (2.5 marks)""",
        [("a) Fusion: joining by melting edges (with/ without filler) without pressure; forge: heating to plastic state and joining by hammering/ pressure; types - gas (oxy-acetylene), arc (SMAW, MIG, TIG, SAW), thermit, electron/ laser beam", 2.5),
         ("b) Advantages: lighter (no cover plates/ rivets), airtight/ leak-proof, faster, cheaper, no holes weakening plates, any shape, stronger joint, less noise; disadvantages: residual stresses/ distortion, needs skilled labour, inspection harder, brittle heat-affected zone, difficult to dismantle, fatigue/ cracks", 2.5)],
        """a) Fusion welding joins metals by melting the edges of the parts (with or without filler metal) and letting them solidify together, without pressure. Forge welding heats the parts to a plastic state and joins them by hammering or pressure (a blacksmith's method). Types of fusion welding: gas welding (oxy-acetylene); arc welding - shielded metal arc (stick), MIG/MAG, TIG, submerged arc; thermit welding; electron beam and laser welding.
b) Advantages of welding over riveting: lighter structures (no rivets or cover plates); airtight and leak-proof joints; no holes to weaken plates; faster, quieter and usually cheaper; any shape can be joined and joints can be as strong as the parent metal. Disadvantages: residual stresses and distortion from heating; needs skilled welders; defects are harder to inspect; the heat-affected zone can become brittle; joints cannot be dismantled without damage; welded joints are more prone to fatigue cracking under vibration."""),
]
C1 = """CASE I
Design of Heating, Ventilation and Air Conditioning (HVAC) system is considered as an essential aspect of creating comfortable and efficient indoor environments. Engineers need to follow best practices and ensure that the systems they design meet the needs of the building occupants while also minimizing energy consumption, reducing costs, and complying with safety regulations."""
C2 = """CASE II
Describe digital fabrication in the context of the following with relevant facts, figures and schematics."""
Q += case("mech2023", 1, T, C1, items=[
    ("In view of this, discuss some of the key principles and best practices in HVAC design that every engineer should know in order to design an effective, reliable, and sustainable heating, ventilation, and air conditioning systems. You are expected to cover: (i) Basics of HVAC design - load calculations, air distribution, ventilation, humidity control, thermal comfort; (ii) Sizing of equipment; (iii) Efficiency considerations - selection of the right equipment, optimization of air distribution, use of variable speed equipment, energy recovery systems, optimization of controls.", 50,
     [("Load calculations: heating/ cooling loads - conduction (U-values), solar gain, infiltration, occupants, lighting, equipment, latent loads; design conditions; methods (CLTD, heat balance, software)", 8),
      ("Air distribution and ventilation: duct design (equal friction/ static regain), diffuser selection, throw, balancing; fresh air rates (ASHRAE 62.1), IAQ, filtration, exhaust", 8), ("Humidity control and thermal comfort: RH 40-60%, dehumidification/ humidification; comfort factors (temperature, humidity, air speed, radiant temperature, clothing, activity), ASHRAE 55/ PMV-PPD", 8),
      ("Sizing: right-size from loads with safety margin, avoid oversizing (short cycling, poor humidity control, cost), part-load performance, diversity", 8), ("Efficiency: high COP/ EER/ SEER equipment, heat pumps; low-pressure ducts/ leakage sealing; VFDs on fans/ pumps/ compressors; heat/ energy recovery ventilators; BMS controls, zoning, scheduling, setbacks, sensors (CO₂/ DCV), economisers; commissioning and maintenance", 14),
      ("Sustainability, safety and Bhutan context (heating-dominated climates, hydro-electric heat pumps, refrigerant choice)", 4)],
     "(i) Basics. Load calculation is the starting point: heating and cooling loads from conduction through walls, roofs and windows (U-values), solar gains, infiltration and ventilation air, occupants, lighting and equipment, separated into sensible and latent parts, using outdoor and indoor design conditions and methods such as CLTD/CLF, heat balance or software (e.g. HAP, EnergyPlus). Air distribution: size ducts by equal-friction or static-regain methods, choose diffusers and grilles for proper throw and mixing without drafts, and balance the system. Ventilation: supply enough outdoor air for indoor air quality (e.g. ASHRAE 62.1 rates per person and per area), with filtration and exhaust from toilets and kitchens. Humidity control: keep relative humidity around 40-60% by dehumidification (cooling coils, reheat) or humidification. Thermal comfort depends on air temperature, mean radiant temperature, humidity, air speed, clothing and activity (ASHRAE 55, PMV/PPD).\n(ii) Sizing: select equipment to meet the calculated peak loads with a modest margin; avoid oversizing, which causes short cycling, poor humidity control, higher cost and wear; consider part-load operation, diversity of loads and future expansion.\n(iii) Efficiency: choose high-efficiency equipment (high COP/EER/SEER, heat pumps - attractive in Bhutan's heating-dominated climate with hydroelectric power - condensing boilers); optimise air distribution with short, sealed, insulated ducts and low pressure drops; use variable speed drives on fans, pumps and compressors to match part loads; recover energy from exhaust air with heat recovery or energy recovery ventilators; optimise controls - zoning, programmable schedules and setbacks, CO₂-based demand-controlled ventilation, economisers and a building management system; commission the system and maintain it regularly; choose low-GWP refrigerants and follow safety codes."),
])
Q += case("mech2023", 2, T, C2, items=[
    ("1. The evolution and driving factors.", 10,
     [("Evolution: NC machines (1950s) → CNC, CAD/CAM (1970s-80s) → additive manufacturing/ 3D printing (stereolithography 1986, FDM, SLS) → fab labs, laser cutting, Industry 4.0", 5), ("Drivers: falling cost of computers and machines, CAD software, customisation, rapid prototyping, open-source/ maker movement, short product cycles, sustainability", 5)],
     "Digital fabrication is making physical objects directly from digital designs using computer-controlled machines. Evolution: numerically controlled machines in the 1950s, CNC and CAD/CAM in the 1970s-80s, additive manufacturing (stereolithography 1986, then FDM and SLS), and from the 2000s low-cost desktop 3D printers, laser cutters and fab labs (MIT's Fab Lab network, including Bhutan's Super Fab Lab in Thimphu), now part of Industry 4.0. Driving factors: falling costs of computing and machines, powerful CAD software, demand for customised and small-batch products, rapid prototyping and shorter product cycles, the open-source and maker movement, and the possibility of local, less wasteful production."),
    ("2. Working principles and different components.", 10,
     [("Workflow: CAD model → CAM/ slicing → G-code → machine executes; subtractive (CNC milling, routing, laser/ waterjet cutting) vs additive (FDM, SLA, SLS) vs formative", 5), ("Components: computer/ software, controller, motors (stepper/ servo), motion system (axes, lead screws, belts), tool head (spindle, laser, extruder/ nozzle), bed/ work table, sensors; schematic", 5)],
     "Principle: a part is modelled in CAD; CAM or slicing software converts it into tool paths or layers and generates G-code; a controller drives the machine to cut, add or form material. Subtractive methods remove material (CNC milling and routing, laser, plasma and waterjet cutting); additive methods build layer by layer (FDM extrudes molten plastic, SLA cures resin with light, SLS sinters powder with a laser); formative methods include CNC bending. Components: computer with CAD/CAM software, motion controller, stepper or servo motors and drivers, motion system (axes, guide rails, lead screws or belts), tool head (spindle, laser, extruder and nozzle), work bed, limit switches and sensors, and power supply. A schematic shows CAD → CAM → controller → motors → tool on the work piece."),
    ("3. Advantages and disadvantages over other technologies.", 10,
     [("Advantages: complex geometry, customisation, no tooling/ moulds, rapid prototyping, less waste (additive), precision and repeatability, digital files shared, local production", 5), ("Disadvantages: slow for mass production, high per-unit cost at volume, limited materials/ strength, size limits, surface finish, skills and maintenance, initial cost, IP issues", 5)],
     "Advantages over conventional manufacturing: complex shapes that are difficult by casting or machining; easy customisation and one-off parts; no need for expensive moulds or tooling; fast prototyping and design changes; precision and repeatability; less material waste (additive); designs shared digitally and produced locally. Disadvantages: slow and costly for large volumes compared with moulding or casting; limited range of materials and lower strength of some printed parts; size limits of machines; surface finish may need post-processing; skilled operators, software and maintenance needed; high initial cost of industrial machines; intellectual property concerns."),
    ("4. Feasibility in Bhutan with analytical justifications.", 10,
     [("Feasible: small market suits low-volume flexible production, high import costs/ long supply chains, Super Fab Lab (JNWSFL) and colleges, youth skills/ startups, cheap clean electricity, government Digital Drukyul/ innovation policies", 5), ("Analysis/ limits: small demand, raw material imports, skills, cost of machines, maintenance; examples - spare parts, prosthetics, architectural models, handicraft souvenirs, education", 5)],
     "Feasible, especially for low-volume, high-value products: Bhutan's small market makes mass production uneconomic, but digital fabrication suits small batches; imported spare parts are expensive and slow, so printing or machining them locally saves time and money; the Jigme Namgyel Wangchuck Super Fab Lab in Thimphu, colleges (CST, JNEC) and startups already provide machines and skills; electricity is cheap and clean; and government innovation and digital policies support it. Applications: spare parts for machinery, prosthetics and medical models, architectural models, customised furniture, souvenirs with traditional designs, education. Limits: small demand, imported materials (filament, resin, sheet), cost and maintenance of industrial machines, and limited skilled people - so feasibility is good for services and niche products rather than heavy industry."),
    ("5. Issues and challenges with recommendation of possible interventions.", 10,
     [("Issues: high capital cost, imported materials, limited skilled designers/ technicians, small market, maintenance/ spare parts, IP and quality standards, awareness, financing for startups", 5), ("Interventions: training in TVET/ colleges, shared fab labs and incubators, tax incentives/ duty waivers, linking to industries and government procurement, standards and certification, local material recycling, export of design services", 5)],
     "Issues: high cost of machines and imported materials; few skilled designers and technicians; small domestic market; maintenance and spare parts for machines; lack of quality standards, intellectual property protection and certification; low awareness among industries; limited finance for startups. Interventions: include CAD/CAM and digital fabrication in TVET and college curricula; expand shared fab labs and makerspaces in regions with incubation support; duty exemptions on machines and materials; link fab labs with industries, hospitals and government procurement to create demand; develop standards; recycle local plastic waste into filament; provide seed funding and access to credit; and use digital fabrication to export design and prototyping services."),
])
PATTERN = STANDARD
