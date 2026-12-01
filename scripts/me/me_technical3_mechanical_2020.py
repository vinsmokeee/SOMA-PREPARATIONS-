"""ME Technical Paper III (Subject Specialisation Paper), Mechanical Engineering, BCSE 2020 - real paper (PDF sent by the founder; exam held 27 Feb 2021).
Standard pattern, same as the 2025 Mechanical Engineering paper (the latest), so it is ADDED to the pattern. The 2020 paper
already has this layout (30 MCQs, 4 short answers x 5, two 50-mark cases, answer one): no re-marking needed.
Case I is one 50-mark essay (no part marks printed), as Mechanical 2021 Case II. Case II printed five questions with no
part marks: each is 10 marks (5 x 10 = 50).
Short answer 3 a) printed "State atleast 5 energy schemes"; read with b) (pumped hydro) as energy STORAGE schemes - the
stem says "energy (storage) schemes" and the model answer lists storage schemes.
Formulas and symbols printed as pictures or lost in the text were retyped: MCQ 15 (productivity printed as the fraction
5/6), MCQ 8 (GN/m², kgf/cm²). MCQ 29 printed its options lettered a), b), b), a): read as a)-d).
Spelling fixed: "MACHANICAL" (header), MCQ 26 "identitical", MCQ 27 "translator/ translatory" (translation).
Figures from the paper: MCQ 5 (two bevel gears, shaft angle 90°) - public/papers/me/tech3-mech-2020-mitre-gears.png;
MCQ 13 (stress-time curve with σmin = 0) - public/papers/me/tech3-mech-2020-stress-cycle.png. The coil-chain figure of
MCQ 25 is not used (that MCQ is replaced).
Repeats (already in the bank, not loaded again; recorded as 2020 appearances, not padded): MCQ 6 (die casting - molten
metal forced into a permanent metal mould under pressure = Mechanical 2025 MCQ 12), MCQ 7 (H8/g7 = Mechanical 2025 MCQ 18),
MCQ 12 (power of shafts of the same material ∝ d³, half diameter = 1/8 = Mechanical 2025 MCQ 1), MCQ 21 (self-locking
< 50%, overhauling > 50% = Mechanical 2025 MCQ 11) and short answer 2 (general considerations in designing a machine
component = Mechanical 2021 Case I Q1). So this paper loads 26 MCQs and 3 short answers.
Similar topic kept (not the same question): MCQ 3 (reliability with 6 failures in 1000; 2025 MCQ 17 has 10 in 1000).
Replaced by new MCQs (marked new): 1 (energy density of natural uranium - figures in the options cannot be confirmed),
14 (thickness of high-pressure oil and gas cylinders - Barlow's equation is given for oil and gas PIPES and Clavarino's
for closed cylinders, so two options defensible), 19 (dimensionless specific speed of a Kaplan turbine - its value depends on
the definition and units used), 22 (entropy of water - options b and d printed the same, so it cannot be loaded), 23 (V-belt included angle - textbooks give 30°-40° and the standard groove angle is 40°, so
b and c both defensible), 24 (leaf spring - absorbing shocks and bearing load both true), 25 (coil chain link - a link
carries the load on two sections, giving d ≈ 20.6 mm, which is not among the options; 30 mm assumes one section),
30 (turnaround efficiency - options a and d say the same thing).
Drawing answers: none required (Case II answers may include sketches).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1"
GROUP_TAG = "mech2020"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "mechanical-engineering"
ADDS_TO_PAPER = True  # 2025 is the latest Mechanical Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2020 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Mechanical Engineering"

MCQ = r"""[
{
"n": 1,
"stem": "The energy density of natural uranium (0.071%, U-235) is about",
"opts": [
"106 kJ/m3 at 70 bar",
"1014 kJ/m3",
"1015 kJ/m3",
"103 kJ/m3"
]
},
{
"n": 2,
"stem": "1h.p = _______________",
"opts": [
"7.36 W",
"73.6 W",
"736 W",
"7360 W"
]
},
{
"n": 3,
"stem": "The failure of 6 parts out of every 1000 manufactured represents a reliability of",
"opts": [
"0.994",
"9.94",
"99.4",
"994"
]
},
{
"n": 4,
"stem": "A bolt with nominal diameter 24mm and the 2mm pitch can be specified as",
"opts": [
"M(12 x 2)",
"M2 x 24",
"M24 x 2",
"M24"
]
},
{
"n": 5,
"stem": "Gears 1 and 2 in the following figure are called",
"opts": [
"Crown gears",
"Angular bevel gears",
"Internal bevel gears",
"Mitre gears"
]
},
{
"n": 6,
"stem": "Die casting is the",
"opts": [
"castings produced by forcing molten metal under pressure into a sand mould.",
"castings produced using an earthen mould.",
"casting produced by forcing molten metal under pressure into a permanent metal mould.",
"manufacturing method to produce glass products."
]
},
{
"n": 7,
"stem": "Tolerance grade 8 and 7 respectively for hole and shaft is represented as",
"opts": [
"h8/g7",
"H8/g7",
"h8/G7",
"H8/G7"
]
},
{
"n": 8,
"stem": "Young’s modulus of timber is",
"opts": [
"1 GN/m2",
"1 kgf/cm2",
"10 kgf/cm2",
"10 GN/m2"
]
},
{
"n": 9,
"stem": "Admiralty gun metal is an alloy of",
"opts": [
"88% Cu, 10% Sn, 2% Zn",
"88% Cu, 10% Pb, 2% Ag",
"88% Fe, 10% C, 2% Cu",
"88% Fe, 10% Zn, 2% C"
]
},
{
"n": 10,
"stem": "Case hardening _______________________________________.",
"opts": [
"increases carbon content at the surface",
"decreases carbon content at the surface",
"neither increases nor decreases carbon content at the surface",
"changes the ductility and toughness in the core"
]
},
{
"n": 11,
"stem": "Centrifugal force acting on the rim causes _________________ on the flywheel arms.",
"opts": [
"compressive stress",
"tensile stress",
"shear stress",
"torsional stress"
]
},
{
"n": 12,
"stem": "Power transmitted by the smaller diameter shaft will be one-eighth of the larger diameter shaft, if",
"opts": [
"the two shafts are made of same material and the diameter of the smaller shaft is half of the larger shaft.",
"the diameter of the smaller shaft is half of the larger shaft irrespective of their materials.",
"the two shafts are made of same material and the smaller shaft is one-eigth of the larger shaft.",
"the diameter of the smaller shaft is one-eight of the larger shaft irrespective of their materials."
]
},
{
"n": 13,
"stem": "The following figure is the stress-strain diagram for",
"opts": [
"Repeated stress",
"Fluctuating stress",
"Endurance limit",
"Completely reversed stress"
]
},
{
"n": 14,
"stem": "The thickness of the cylinder for high pressure oil and gas cylinders is determined using",
"opts": [
"Lame’s equation",
"Clavarino’s equation",
"Barlow’s equation",
"Birnie’s equation"
]
},
{
"n": 15,
"stem": "The productivity of a plant producing 200 parts per shift of 8 hours is if the standard time to produce a part is",
"opts": [
"2 minutes",
"5 minutes",
"8 minutes",
"10 minutes"
]
},
{
"n": 16,
"stem": "Stoichiometric ratio is",
"opts": [
"the air-fuel ratio necessary to achieve complete combustion.",
"the air-fuel ratio necessary to start combustion.",
"the ratio of fuel burnt to the fuel balance in the tank.",
"the calorific ratio of the fuel."
]
},
{
"n": 17,
"stem": "A supersaturated solid solution of carbon in ferrite and the hardest and strongest form of steel is",
"opts": [
"Pearlite",
"Martensite",
"Austenite",
"Bainite"
]
},
{
"n": 18,
"stem": "In compression-ignition engine",
"opts": [
"air is compressed before compression.",
"fuel is compressed before combustion.",
"compression of air-fuel mixture initiates ignition.",
"fuel is ignited by the heat of compression."
]
},
{
"n": 19,
"stem": "Dimensionless specific speed for kaplan turbine is about",
"opts": [
"0.9",
"9",
"90",
"900"
]
},
{
"n": 20,
"stem": "Current meter is used to measure",
"opts": [
"Pressure",
"Velocity",
"Density",
"Viscosity"
]
},
{
"n": 21,
"stem": "A screw is said to be self locking or overhauling screw if its efficiency is",
"opts": [
"< 50% or >50% respectively",
">50% or <50% respectively",
">50% or =50% respectively",
"=50% or <50% respectively"
]
},
{
"n": 22,
"stem": "Entropy of 1 kg of water at T K is given by",
"opts": [
"cpw loge(T/273)",
"cpw loge(T2/T1)",
"cpw log10(T/273)",
"cpw loge(T2/T1)"
]
},
{
"n": 23,
"stem": "The included angle for the V-belt is usually",
"opts": [
"20o – 30o",
"30o – 40o",
"40o – 60o",
"60o – 80o"
]
},
{
"n": 24,
"stem": "Leaf spring is used to",
"opts": [
"absorb shocks and vibration.",
"bear load and stress.",
"provide load stability.",
"bear shear load."
]
},
{
"n": 25,
"stem": "The figure below shows a coil chain of a crane designed to carry a maximum load of 50 kN. If the permissible tensile stress in the link material is not to exceed 75 MPa, the diameter of the link stock of the chain is about",
"opts": [
"25mm",
"30mm",
"35mm",
"50mm"
]
},
{
"n": 26,
"stem": "In composite materials",
"opts": [
"filler holds the material together, the matrix provides stiffness and strength.",
"filler provides stiffness and strength, the matrix holds the material together.",
"filler and matrix are of same materials.",
"the materials in a composite remain identitical to each other at the macroscopic level."
]
},
{
"n": 27,
"stem": "A couple produces a",
"opts": [
"translatory motion of the body on which it acts.",
"motion of rotation of the body on which it acts.",
"motion of translator followed by rotation of the body on which it acts.",
"motion of rotation followed by translatory of the body on which it acts."
]
},
{
"n": 28,
"stem": "Self lubricating bearings are produced by",
"opts": [
"Powder metallurgy",
"Chemical machining",
"Water jet machining",
"Injection moulding"
]
},
{
"n": 29,
"stem": "Caulking in a riveted joint makes the joint",
"opts": [
"Free from corrosion",
"Leak-proof",
"",
""
]
},
{
"n": 30,
"stem": "Turnaround efficiency of pumped storage hydro system is equal to",
"opts": [
"Total Energy Output ÷ Total energy input during a charge - discharge cycle",
"Total energy input during a charge ÷ discharge cycle)",
"Total Energy Output ÷ (discharge cycle - Total energy input)",
"Total Energy Output ÷ (Total energy input during a charge - discharge cycle)"
]
}
]"""

FIX = {
    5: {"stem": "Gears 1 and 2 in the following figure (two bevel gears, shaft angle θs = 90°) are called",
        "image": "/papers/me/tech3-mech-2020-mitre-gears.png"},
    8: {"opts": ["1 GN/m²", "1 kgf/cm²", "10 kgf/cm²", "10 GN/m²"]},
    13: {"stem": "The following figure is the stress-time diagram for (stress varies between σmin = 0 and a maximum; σm = mean stress, σv = stress amplitude)",
         "image": "/papers/me/tech3-mech-2020-stress-cycle.png"},
    15: {"stem": "The productivity of a plant producing 200 parts per shift of 8 hours is 5/6 if the standard time to produce a part is"},
    26: {"opts": ["filler holds the material together, the matrix provides stiffness and strength.", "filler provides stiffness and strength, the matrix holds the material together.",
                  "filler and matrix are of same materials.", "the materials in a composite remain identical to each other at the macroscopic level."]},
    27: {"opts": ["translatory motion of the body on which it acts.", "motion of rotation of the body on which it acts.",
                  "motion of translation followed by rotation of the body on which it acts.", "motion of rotation followed by translation of the body on which it acts."]},
    29: {"opts": ["Free from stresses", "Resistant to shear", "Leak-proof", "Free from corrosion"]},
}
KEY = {
    2: ("c", "1 metric horsepower = 75 kgf·m/s = 735.5 W ≈ 736 W (the British hp is 746 W)."),
    3: ("a", "Reliability = parts that do not fail / total = 994/1000 = 0.994."),
    4: ("c", "ISO metric fine thread: M (nominal diameter) x pitch = M24 x 2; plain M24 means the coarse pitch (3 mm)."),
    5: ("d", "Two equal bevel gears with shafts at 90° (equal pitch angles of 45°) are mitre gears."),
    8: ("d", "Young's modulus of timber (along the grain) is about 10 GN/m² (10 GPa)."),
    9: ("a", "Admiralty gun metal: 88% copper, 10% tin, 2% zinc."),
    10: ("a", "Case hardening by carburising adds carbon to the surface layer, which is then hardened; the core stays tough."),
    11: ("b", "The centrifugal force on the rim pulls the arms outward: direct tensile stress in the arms."),
    13: ("a", "Stress varies from zero (σmin = 0) to a maximum in one direction: repeated stress."),
    15: ("a", "Productivity = (200 x standard time)/480 min = 5/6 → standard time = 400/200 = 2 minutes."),
    16: ("a", "The stoichiometric air-fuel ratio is the chemically correct ratio for complete combustion."),
    17: ("b", "Martensite is a supersaturated solid solution of carbon in (body-centred tetragonal) iron - the hardest form of steel."),
    18: ("d", "In a CI (diesel) engine, fuel injected into hot compressed air ignites by the heat of compression."),
    20: ("b", "A current meter measures the velocity of flow in rivers and channels."),
    26: ("b", "In a composite the filler (reinforcement) gives stiffness and strength; the matrix binds it together."),
    27: ("b", "A couple has zero resultant force, so it produces only rotation."),
    28: ("a", "Porous self-lubricating (oil-impregnated) bearings are made by powder metallurgy (sintering)."),
    29: ("c", "Caulking (and fullering) closes the plate edges to make the joint leak-proof (fluid-tight)."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "The fissile isotope present in natural uranium (about 0.7%) is", ["U-238", "U-235", "Pu-239", "Th-232"], "b",
            "Natural uranium is about 99.3% U-238 and 0.7% U-235; U-235 is the fissile isotope (Pu-239 is made in reactors, Th-232 is fertile)."),
    new_mcq(2, T, "In a thick cylinder subjected to internal pressure, the hoop (circumferential) stress is maximum at the", ["inner surface", "outer surface", "middle of the wall", "same at all radii"], "a",
            "Lame's equations: hoop stress σt = A + B/r² is largest at the inner radius and falls towards the outer surface."),
    new_mcq(3, T, "Of the following hydraulic turbines, the one with the highest specific speed is the", ["Pelton wheel", "Turgo impulse turbine", "Francis turbine", "Kaplan turbine"], "d",
            "Specific speed rises from impulse turbines (Pelton, Turgo) through Francis to propeller/ Kaplan turbines, which suit low heads and large flows."),
    new_mcq(4, T, "Compared with a flat belt drive, a V-belt drive", ["gives a better grip because of the wedging action in the groove, so it can transmit more power", "slips more and transmits less power", "cannot be used for short centre distances", "must always be used as a crossed belt"], "a",
            "The wedge action of the V-belt in the sheave groove increases the effective friction, so V-belts transmit more power with less slip and suit short centre distances."),
    new_mcq(5, T, "The stiffness of a closely coiled helical spring (wire diameter d, mean coil diameter D, n active turns, modulus of rigidity G) is", ["Gd⁴/(8D³n)", "8D³n/(Gd⁴)", "Gd³/(8D⁴n)", "Ed⁴/(64D³n)"], "a",
            "Deflection δ = 8WD³n/(Gd⁴), so stiffness k = W/δ = Gd⁴/(8D³n)."),
    new_mcq(6, T, "A round steel rod carries an axial tensile load of 50 kN. If the permissible tensile stress is 100 MPa, the minimum diameter of the rod is about", ["18 mm", "25 mm", "32 mm", "50 mm"], "b",
            "Area = 50 000/100 = 500 mm²; d = √(4 x 500/π) = √636.6 = 25.2 mm, so about 25 mm."),
    new_mcq(7, T, "In a pumped storage hydropower plant, water is pumped from the lower reservoir to the upper reservoir", ["during peak-load hours", "during off-peak hours, using surplus (cheap) electricity", "only during the monsoon", "continuously while the turbines generate"], "b",
            "Pumped storage uses surplus off-peak electricity to pump water up, then generates during peak demand; the round-trip (turnaround) efficiency is about 70-80%."),
    new_mcq(8, T, "The change of entropy when 1 kg of water (specific heat cpw) is heated at constant pressure from T₁ to T₂ (in kelvin) is", ["cpw logₑ(T₂/T₁)", "cpw (T₂ - T₁)", "cpw log₁₀(T₂/T₁)", "cpw (T₂ - T₁)/T₁"], "a",
            "ds = cpw dT/T, so Δs = cpw logₑ(T₂/T₁); with 0 °C (273 K) as datum the entropy of water at T K is cpw logₑ(T/273)."),
    saq(1, T, "A hollow shaft of 40 mm outer diameter and 25 mm inner diameter is subjected to a twisting moment of 120 N-m; simultaneously it is subjected to an axial thrust of 10 kN and a bending moment of 80 N-m. Calculate the direct compressive stress due to the axial thrust, the section modulus of the shaft, the bending stress due to the bending moment, the maximum compressive stress and the shear stress. (5 marks)",
        [("Area = (π/4)(40² - 25²) = 765.8 mm²; direct compressive stress = 10 000/765.8 = 13.06 N/mm²", 1),
         ("Section modulus Z = π(D⁴ - d⁴)/(32D) = π(40⁴ - 25⁴)/(32 x 40) = 5324 mm³", 1),
         ("Bending stress = M/Z = 80 000/5324 = 15.03 N/mm²", 1),
         ("Maximum compressive stress = 13.06 + 15.03 = 28.08 N/mm²", 1),
         ("Shear stress τ = T/Zp, Zp = 2Z = 10 649 mm³ → τ = 120 000/10 649 = 11.27 N/mm²", 1)],
        """Given: D = 40 mm, d = 25 mm, T = 120 N-m = 120 000 N-mm, P = 10 kN = 10 000 N, M = 80 N-m = 80 000 N-mm.
Area A = (π/4)(D² - d²) = (π/4)(1600 - 625) = (π/4)(975) = 765.8 mm².
1. Direct compressive stress σc = P/A = 10 000/765.8 = 13.06 N/mm² (MPa).
2. Section modulus Z = I/(D/2) = π(D⁴ - d⁴)/(32D) = π(2 560 000 - 390 625)/(32 x 40) = π x 2 169 375/1280 = 5324 mm³ (I = 106 489 mm⁴).
3. Bending stress σb = M/Z = 80 000/5324 = 15.03 N/mm².
4. Maximum compressive stress (on the compression side of the bending) = σc + σb = 13.06 + 15.03 = 28.08 N/mm². (On the other side: 15.03 - 13.06 = 1.97 N/mm² tension.)
5. Shear stress due to torque: polar section modulus Zp = π(D⁴ - d⁴)/(16D) = 2Z = 10 649 mm³, so τ = T/Zp = 120 000/10 649 = 11.27 N/mm².
(These can then be combined, e.g. maximum principal stress = 28.08/2 + √[(28.08/2)² + 11.27²] = 14.04 + 18.00 = 32.04 N/mm² compression, and maximum shear stress = 18.00 N/mm².)"""),
    saq(3, T, """Answer the following on energy schemes.
a) State at least five energy (storage) schemes. (2.5 marks)
b) What are the different losses in a pumped hydro (pumped storage) system? (2.5 marks)""",
        [("a) Any five: pumped hydro storage; batteries (lithium-ion, lead-acid, flow batteries); compressed air energy storage; flywheels; thermal storage (molten salt, ice, hot water); hydrogen (electrolysis + fuel cell); supercapacitors; superconducting magnetic storage; gravity storage", 2.5),
         ("b) Losses: pump and motor losses (pumping mode); turbine and generator losses (generating mode); hydraulic friction losses in penstock/ tunnel, valves and bends (both directions); transformer and transmission losses; evaporation and seepage from reservoirs; auxiliary power, standby/ spinning losses - giving a round-trip efficiency of about 70-80%", 2.5)],
        """a) Energy storage schemes (any five):
1. Pumped hydro storage - water pumped uphill with surplus power and run back through turbines.
2. Battery energy storage - lithium-ion, lead-acid, sodium-sulphur and flow (vanadium redox) batteries.
3. Compressed air energy storage (CAES) - air compressed into caverns or tanks and expanded through a turbine.
4. Flywheel energy storage - kinetic energy of a fast-spinning rotor.
5. Thermal energy storage - molten salt (solar thermal plants), hot water, ice storage for cooling.
6. Hydrogen storage - electrolysis of water with surplus power; hydrogen used later in fuel cells or turbines.
7. Supercapacitors and superconducting magnetic energy storage (SMES) for very fast, short-duration support.
8. Gravity storage - lifting heavy blocks or weights.
b) Losses in a pumped hydro system (energy is lost twice - pumping and generating):
- Pumping mode: motor (electrical) losses and pump hydraulic, mechanical and volumetric losses.
- Generating mode: turbine hydraulic, mechanical and leakage losses and generator losses.
- Hydraulic (head) losses: friction in the tunnel and penstock, losses at the intake, bends, valves and the draft tube - in both directions.
- Electrical losses in transformers and the transmission line to and from the grid; auxiliary power use.
- Water losses: evaporation and seepage from the upper and lower reservoirs.
- Standby losses (spinning in air/ dewatered operation, start-up).
Overall turnaround (round-trip) efficiency is therefore about 70-80%."""),
    saq(4, T, "Determine the oil film thickness between the plates of a collar bearing of 0.2 m internal diameter and 0.3 m outer diameter, if 50 W is required to overcome viscous friction while running at 700 rpm. The oil used has a viscosity of 30 cP. (5 marks)",
        [("Data: μ = 30 cP = 0.03 N s/m²; ω = 2π x 700/60 = 73.30 rad/s; R₁ = 0.1 m, R₂ = 0.15 m", 1),
         ("Shear stress at radius r: τ = μωr/h; torque T = ∫ τ(2πr dr) r = πμω(R₂⁴ - R₁⁴)/(2h)", 1.5),
         ("Power P = Tω = πμω²(R₂⁴ - R₁⁴)/(2h) → h = πμω²(R₂⁴ - R₁⁴)/(2P)", 1),
         ("h = π x 0.03 x 73.30² x (0.15⁴ - 0.1⁴)/(2 x 50) = 2.06 x 10⁻³ m ≈ 2.06 mm (T = 0.682 N m)", 1.5)],
        """Given: R₁ = 0.2/2 = 0.1 m, R₂ = 0.3/2 = 0.15 m, P = 50 W, N = 700 rpm, μ = 30 cP = 0.30 poise = 0.03 N s/m².
Angular speed ω = 2πN/60 = 2π x 700/60 = 73.30 rad/s.
At radius r the velocity is ωr, so the shear stress in an oil film of thickness h is τ = μ(ωr/h).
Friction torque on an elementary ring of width dr: dT = τ x (2πr dr) x r = (2πμω/h) r³ dr.
T = (2πμω/h) [r⁴/4] from R₁ to R₂ = πμω(R₂⁴ - R₁⁴)/(2h).
Power lost P = Tω = πμω²(R₂⁴ - R₁⁴)/(2h), so h = πμω²(R₂⁴ - R₁⁴)/(2P).
R₂⁴ - R₁⁴ = 0.15⁴ - 0.1⁴ = 5.0625 x 10⁻⁴ - 1.0 x 10⁻⁴ = 4.0625 x 10⁻⁴ m⁴.
h = π x 0.03 x (73.30)² x 4.0625 x 10⁻⁴/(2 x 50) = π x 0.03 x 5373.4 x 4.0625 x 10⁻⁴/100 = 0.2057/100 = 2.06 x 10⁻³ m.
Oil film thickness h ≈ 2.06 mm. (Check: torque T = P/ω = 50/73.30 = 0.682 N m.)"""),
]
C1 = """Case I
Describe cold economy, discuss the feasibility of application, issues and challenges, particularly relating to tackling the current Covid-19 pandemic, and the role of mechanical engineers in implementing it. Assessment will be done on the precise understanding of the concept and an exhaustive description of the technical and infrastructure requirements."""
C2 = """Case II
Decarbonization of transportation has potential to reduce environmental pollution and sustain the carbon neutral vision of Bhutan. As an electricity abundant country, switching the transport system from the current fossil fuel based transport system to an electricity based transport system seems to be a viable option. In view of this, answer the following."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("""Write an answer covering:
(i) the concept of the cold economy;
(ii) the technical and infrastructure requirements;
(iii) the feasibility of its application in Bhutan;
(iv) issues and challenges, particularly in tackling the Covid-19 pandemic (vaccine and medical cold chain);
(v) the role of mechanical engineers in implementing it.""", 50,
       [("(i) Concept: cold economy = the whole system of producing, storing, moving and using 'cold' (cooling) efficiently and sustainably to meet needs - food cold chain, vaccine/ medical cold chain, air conditioning, data centres; treating cold as an energy vector/ resource (waste cold, e.g. LNG cold, thermal storage); clean cooling with low-GWP refrigerants and renewable power", 10),
        ("(ii) Technical/ infrastructure: pack houses and pre-cooling, cold stores and controlled-atmosphere stores, refrigerated (reefer) trucks/ containers, retail and household refrigeration, vaccine stores (walk-in coolers 2-8 °C, freezers -20 °C, ultra-cold -70 °C), ice-lined refrigerators and solar direct-drive fridges, cold boxes/ vaccine carriers; temperature monitoring and data loggers (IoT), reliable power/ back-up, thermal energy storage, refrigerant handling, roads/ logistics, trained technicians, standards", 12),
        ("(iii) Feasibility in Bhutan: clean hydropower and good grid; horticulture (apples, oranges, potatoes, vegetables), dairy, meat and fish need cold chain to cut losses and add export value; existing health vaccine cold chain (EPI); limits - small volumes, mountain roads, high capital and running costs, few technicians; feasible with phased hubs, solar units in remote areas, PPP", 10),
        ("(iv) Issues/ challenges and Covid-19: Covid-19 vaccines needing 2-8 °C, -20 °C or -70 °C storage; surge capacity, ultra-cold freezers, dry ice, last-mile delivery to remote gewogs, power failures, temperature excursions and wastage, monitoring, maintenance and spare parts, refrigerant leaks/ environment (HFC phase-down), cost; interventions - planning, back-up, training, monitoring", 10),
        ("(v) Role of mechanical engineers: design, sizing and selection of refrigeration and cold-store systems (load calculation, insulation), energy efficiency and renewable/ thermal storage integration, installation, commissioning, operation and preventive maintenance, refrigerant management and safety, reefer transport, monitoring systems, standards, training technicians, research/ innovation", 8)],
       """(i) Concept of the cold economy: the cold economy is the whole system by which a society produces, stores, moves and uses cooling ("cold") - for food, medicines and vaccines, comfort cooling, industry and data centres - and the effort to do this efficiently, affordably and sustainably. It treats cold as a resource and energy vector, not just a by-product of electricity: cooling can be stored (ice, chilled water, phase-change materials, liquid air), recovered from waste cold (for example LNG regasification), and produced with renewable power and low-GWP natural refrigerants. Its core is the cold chain - an unbroken chain of temperature-controlled production, storage and distribution from the farm or factory to the consumer or patient.
(ii) Technical and infrastructure requirements: (1) pack houses with pre-cooling (forced-air, hydro-cooling) close to farms; (2) cold stores and controlled-atmosphere stores for fruit (apples, oranges), potatoes, dairy, meat and fish, with proper insulation (PUF panels), vapour barriers and refrigeration plant (vapour compression with suitable refrigerants, compressors, condensers, evaporators, defrost); (3) refrigerated transport - insulated and reefer trucks and containers; (4) retail and household refrigerators and display cabinets; (5) for health: national and regional vaccine stores with walk-in cold rooms (+2 to +8 °C) and freezer rooms (-15 to -25 °C), ultra-low-temperature freezers (-60 to -80 °C), ice-lined refrigerators, solar direct-drive refrigerators for off-grid sites, cold boxes, vaccine carriers and ice packs, dry ice; (6) temperature monitoring - data loggers, remote IoT sensors and alarms, vaccine vial monitors; (7) reliable power with back-up generators, UPS or solar and thermal storage; (8) roads, logistics planning and information systems; (9) trained refrigeration technicians, workshops and spare parts; (10) standards, codes and regulation for food safety, refrigerants and energy efficiency.
(iii) Feasibility of application in Bhutan: Bhutan has clean, low-cost hydropower and an extensive grid, so electric refrigeration can be low-carbon. Horticultural exports (apples, mandarins, potatoes, cardamom), vegetables, dairy, meat and fish suffer large post-harvest losses and seasonal gluts; cold storage and cold transport would reduce losses, stabilise prices, increase farmers' incomes, cut imports and allow off-season and export sales. The health system already runs an immunisation cold chain that can be strengthened. Constraints: small and scattered volumes, steep mountain roads, high capital and running costs, few trained technicians, dependence on imported equipment. The cold economy is therefore feasible if built in phases - regional cold-chain hubs at key markets and border towns, community or cooperative cold stores, solar and thermal-storage units for remote areas, and public-private partnerships.
(iv) Issues and challenges, particularly for Covid-19: Covid-19 vaccines needed different temperatures - +2 to +8 °C (e.g. AstraZeneca/ Covishield), -15 to -25 °C (Moderna) and -60 to -90 °C (Pfizer-BioNTech) - so the existing cold chain needed rapid expansion: more cold-room and freezer capacity, ultra-cold freezers and dry ice, and reliable transport to remote gewogs by road and sometimes helicopter. Challenges: power interruptions and lack of back-up; temperature excursions leading to vaccine wastage; limited capacity for surge volumes; shortage of trained cold-chain technicians and spare parts; real-time temperature monitoring; safe handling of dry ice and refrigerants; cost and import lead times; also for food - keeping supply chains running during lockdowns. Other issues: energy use, refrigerant leakage (high-GWP HFCs under the Kigali Amendment), poor insulation and maintenance. Interventions: planning and mapping of capacity, standby power and solar fridges, IoT temperature monitoring, training, preventive maintenance and spare-parts stock, and partnerships with WHO/ UNICEF and suppliers.
(v) Role of mechanical engineers: estimate cooling loads and design, size and select refrigeration systems, cold rooms, insulation and reefer vehicles; choose efficient, low-GWP refrigerants and natural refrigerants; integrate renewable energy, thermal energy storage and heat recovery; install, test and commission plant; plan operation and preventive maintenance and manage spare parts; ensure safety (refrigerant leaks, ammonia, dry ice, pressure systems); set up temperature monitoring; prepare standards and specifications for procurement; train technicians and operators; and do research and innovation on low-cost, energy-efficient cooling suited to Bhutan's conditions."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. Describe the different electricity-based transportation technologies available in the world.", 10,
       [("Battery electric vehicles (cars, buses, two-wheelers, trucks) and plug-in hybrids; charging (AC slow, DC fast, battery swapping)", 3),
        ("Fuel-cell electric vehicles (green hydrogen made by electrolysis)", 2),
        ("Electric rail: trams, metro, electric trains/ high-speed rail, light rail; trolley buses (overhead wires)", 3),
        ("Ropeways/ cable cars and funiculars; electric boats/ ferries, e-bikes; emerging - electric road systems, autonomous EVs", 2)],
       """Electricity-based transport technologies: (1) Battery electric vehicles (BEVs) - cars, taxis, buses, two- and three-wheelers and trucks driven by electric motors from lithium-ion batteries, charged by AC (slow) or DC fast chargers, or by battery swapping; plug-in hybrid vehicles (PHEVs) combine a battery with an engine. (2) Fuel-cell electric vehicles (FCEVs) - hydrogen (made by electrolysis with clean electricity) converted to electricity in a fuel cell; used for buses, trucks and some cars. (3) Electric rail - trams, light rail, metro, suburban and main-line electric trains and high-speed rail taking power from overhead lines or a third rail. (4) Trolley buses and electric road systems - buses or trucks fed from overhead wires or in-road conductors while moving. (5) Aerial ropeways, cable cars, gondolas and funiculars - suitable for steep terrain. (6) Electric boats and ferries, electric bicycles and scooters. Newer developments include autonomous electric shuttles and electric aircraft for short flights."""),
    it("2. In your opinion, which technology would you propose to introduce in the country? Describe it with elaborate justifications.", 10,
       [("Clear proposal suited to Bhutan, e.g. battery electric vehicles - taxis, city buses, government fleet and private cars first (with charging network); ropeways/ cable cars for urban/ steep areas as a complement", 4),
        ("Justification: abundant clean hydropower (low running cost, near-zero emissions), fuel imports cut (foreign exchange, rupee), carbon neutrality, mature affordable technology, short daily trip lengths, regenerative braking on hills, lower maintenance; rail/ tram unsuited (terrain, cost, low demand)", 6)],
       """Proposal: battery electric vehicles (BEVs), introduced first for taxis, city and inter-district buses, government and corporate pool vehicles and private cars, supported by a public charging network; complemented in Thimphu by urban electric buses and, where useful, aerial ropeways/ cable cars for steep routes.
Justification: (1) Bhutan generates abundant clean hydropower, so EVs run on domestic renewable energy with near-zero tailpipe emissions, supporting the carbon-neutral commitment. (2) Fossil fuel is fully imported and is one of the largest import items; EVs reduce the fuel bill and the pressure on foreign currency (Indian rupee) reserves. (3) Running and maintenance costs are much lower (fewer moving parts, no oil changes; electricity cheaper per km). (4) BEV technology is mature, widely available from neighbouring markets and falling in price. (5) Most trips are short (urban and between nearby towns), within typical EV range; regenerative braking recovers energy on long descents in hilly terrain. (6) Cleaner air and less noise in towns. (7) Bhutan already has experience with electric taxis (pilot projects) to build on. Rail, metro and trams are not proposed now: mountain terrain, small and scattered population and very high capital cost make them uneconomic, although electric rail links to the Indian border may be studied in future. Hydrogen fuel cells are less efficient and costlier at present."""),
    it("3. Describe the key infrastructure required for the adoption of the proposed technology.", 10,
       [("Charging infrastructure: home/ workplace AC chargers, public DC fast chargers along highways (every ~50-100 km) and in towns, bus depot charging; standards for connectors", 4),
        ("Grid: distribution upgrades, transformers, smart charging/ time-of-day tariffs, reliable supply and metering/ billing", 3),
        ("Support: workshops, trained technicians, spare parts and battery service; battery recycling/ disposal facilities; parking with charging; data/ app systems; safety and fire codes", 3)],
       """Key infrastructure for battery electric transport: (1) Charging network - slow AC chargers at homes, offices and parking lots; public DC fast chargers in every town and along the main highways at regular intervals (so long journeys such as Thimphu-Trashigang are possible); depot and opportunity chargers for buses and taxis; common connector standards (e.g. CCS2/ GB/T as used by the vehicles imported) and payment systems. (2) Electricity grid - upgraded distribution lines and transformers where chargers cluster, reliable supply in rural areas, smart charging and time-of-day tariffs so that charging is spread off-peak, metering and billing systems. (3) Service infrastructure - workshops with diagnostic tools, trained EV technicians, stock of spare parts and battery modules, emergency roadside support. (4) Battery end-of-life - collection, second-life use (e.g. storage), safe disposal or export for recycling. (5) Parking and building codes that provide charging points in new buildings and car parks. (6) Fire safety arrangements and standards for chargers and battery fires. (7) Information systems - apps showing charger locations, and data on fleet performance."""),
    it("4. Identify and describe the issues, challenges and possible interventions.", 10,
       [("Issues: high upfront vehicle cost, limited range/ range anxiety on long mountain roads, cold-weather battery performance, few chargers, long charging time, limited models/ dealers, lack of technicians and spares, battery replacement cost and disposal, grid load and winter (dry season) power shortfall, resale value, public awareness", 5),
        ("Interventions: tax/ duty exemptions, subsidies and green loans; build charging network first (PPP); fleet conversion (taxis, buses, government); training; battery recycling rules; smart charging; awareness and pilot projects", 5)],
       """Issues and challenges: (1) high purchase price of EVs compared with petrol/ diesel vehicles and limited access to finance; (2) limited range and range anxiety on long, steep mountain highways, and reduced battery performance in cold winters at high altitude; (3) too few public chargers and long charging times; (4) limited choice of models, dealers and after-sales service; shortage of trained technicians and spare parts; (5) high cost of battery replacement, uncertain resale value and lack of battery recycling; (6) grid capacity and the dry-season (winter) fall in hydropower generation, when Bhutan imports some power; (7) low public awareness and habits; (8) loss of fuel tax revenue for government.
Possible interventions: tax and duty exemptions, subsidies and low-interest green loans for EVs (especially taxis); building a reliable charging network first, through government and public-private partnership; converting government pool vehicles, taxis and city buses first to create demand; training technicians at TVET institutes and colleges; warranties and battery leasing/ swapping models; battery recycling and disposal regulations; smart and off-peak charging, and solar charging stations; awareness campaigns and pilot projects showing real costs; replacing lost fuel tax with other revenue measures."""),
    it("5. What policy and regulatory changes may be needed for the successful introduction of the proposed technology?", 10,
       [("National EV/ e-mobility policy and targets (share of new vehicles, fleets), integrated with low-emission/ carbon-neutral and transport policies", 3),
        ("Fiscal measures: import duty/ sales tax exemptions, higher taxes on fossil vehicles, subsidies, financing schemes, electricity tariff for charging", 3),
        ("Regulations: vehicle and charger technical standards and safety, licensing of charging operators, building codes for charging points, battery recycling/ extended producer responsibility, registration/ road-worthiness rules for EVs, technician certification, phasing out old fossil vehicles, procurement rules (government buys EVs)", 4)],
       """Policy and regulatory changes: (1) a national electric mobility policy and roadmap with clear targets (for example, a share of new vehicle registrations, all taxis and government vehicles electric by a set year), linked to the national climate, energy and transport policies; (2) fiscal policies - exemption or reduction of customs duty, sales tax and green tax on EVs and chargers, higher taxes on fossil-fuel vehicles, subsidies or rebates, and green financing through banks; (3) electricity regulation - a special tariff for EV charging (off-peak rates), rules allowing private companies to own and operate charging stations and sell electricity, and grid connection standards; (4) technical regulations and standards - type approval of EVs, charger and connector standards, electrical and fire safety codes, battery standards; (5) building and urban planning codes requiring charging points in new buildings and car parks and dedicated EV parking; (6) battery end-of-life rules - extended producer responsibility, collection and recycling; (7) public procurement rules requiring government agencies to buy EVs; (8) registration, inspection and insurance rules adapted for EVs; (9) certification of EV technicians and inclusion of EV courses in TVET and engineering curricula; (10) gradual restrictions on the import of old or highly polluting vehicles. Policies should be reviewed regularly as the technology and costs change."""),
])
PATTERN = STANDARD
