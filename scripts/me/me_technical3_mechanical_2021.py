"""ME Technical Paper III (Subject Specialisation Paper), Mechanical Engineering, BCSE 2021 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2025 Mechanical Engineering paper (the latest), so it is ADDED to the pattern. The 2021 paper
already has this layout (30 MCQs, 4 short answers x 5, Case I 15 + 20 + 15 = 50 and Case II one 50-mark essay): no
re-layout. Case I questions 2 and 3 printed parts a), b), c): shown as (i), (ii), (iii) with the printed marks.
Case II has no part marks in the paper (six points to cover), so it is one 50-mark question, as Mechanical 2025 Case II.
Formulas and symbols printed as pictures were retyped: MCQ 7 (stem says "equation of motion"; it asks for the natural
frequency of a semi-definite two-mass system, so the stem says so) and short answer 1 (boss = 1/3 of runner diameter).
Figures from the paper: MCQ 12 (weld symbols) - public/papers/me/tech3-mech-2021-weld-symbols.png; short answer 3
(two masses joined by a spring) - public/papers/me/tech3-mech-2021-two-mass.png.
Spelling fixed: MCQ 8 "Tortional", MCQ 11 "psychometric", MCQ 29 "heat exchanger" (plural).
Repeats (already in the bank, not loaded again; recorded as 2021 appearances): MCQ 4 (machinability - sulphur, lead and
phosphorus = Mechanical 2025 MCQ 19) and MCQ 28 (Hooke joint for intersecting shafts = Mechanical 2025 MCQ 20). Not padded,
so this paper loads 28 MCQs.
Similar topic kept (not the same question): Case II Industry 4.0 (2022 Case II asked six different Industry 4.0 parts).
Replaced by new MCQs (marked new): 1 (Young's modulus of steel - 210 GPa and 207 GPa both quoted in textbooks),
2 (free-convection transition - Grashof number alone and the Rayleigh number Gr x Pr both taught), 9 (natural frequency of
a simply supported beam with a central load is sqrt(48EI/ml^3) - not among the options), 10 (submerged arc welding -
"metal electrode" and "bare metal electrode" both true), 23 (spring to absorb shocks - leaf, conical and closed-coil
springs all argued in textbooks).
Drawing answers: Case I question 2 (iii) (block diagram), Case II (block diagrams).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Mechanical Engineering): BCSE 2021, batch 1"
GROUP_TAG = "mech2021"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "mechanical-engineering"
ADDS_TO_PAPER = True  # 2025 is the latest Mechanical Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2021 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Mechanical Engineering"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]

MCQ = r"""[
{
"n": 1,
"stem": "The value of Young’s Modulus for Steel is",
"opts": [
"210 GPa",
"207 GPa",
"70 GPa",
"85 GPa"
]
},
{
"n": 2,
"stem": "In free convection, heat transfer transition from laminar to turbulent flow is governed by the critical value of",
"opts": [
"Reynold’s Number",
"Grashoff’s Number",
"Reynold’s Number and Grashoff’s Number",
"Prandtl Number and Grashoff’s Number"
]
},
{
"n": 3,
"stem": "In aqua-ammonia and Lithium-bromide water absorption refrigeration systems, the refrigerants used respectively are",
"opts": [
"water and lithium bromide.",
"lithium bromide and water.",
"ammonia and water.",
"ammonia and lithium bromide."
]
},
{
"n": 4,
"stem": "The machinability of steel is improved by adding",
"opts": [
"nickel and chromium.",
"manganese and tin.",
"carbon and copper.",
"sulphur, lead and phosphorus."
]
},
{
"n": 5,
"stem": "In a coupling rod of a locomotive, each of the four pairs is a",
"opts": [
"Sliding pair",
"Rolling pair",
"Turning pair",
"Screw pair"
]
},
{
"n": 6,
"stem": "A Hartnell governor is a",
"opts": [
"Dead weight governor",
"Pendulum type governor",
"Spring loaded governor",
"Inertia governor"
]
},
{
"n": 7,
"stem": "The equation of motion of a semi-definite is given by",
"opts": [
"b)",
"",
"d)",
""
]
},
{
"n": 8,
"stem": "When the mass moves perpendicular to the axis of the shaft, it is said to be undergoing",
"opts": [
"Longitudinal vibration",
"Transverse vibration",
"Tortional vibration",
"Transient vibration"
]
},
{
"n": 9,
"stem": "The natural frequency of a simply supported beam is determined by",
"opts": [
"b)",
"",
"d)",
""
]
},
{
"n": 10,
"stem": "In submerged arc welding, an arc is produced between a",
"opts": [
"carbon electrode and the work.",
"metal electrode and the work.",
"bare metal electrode and the work.",
"two tungsten electrodes and the work."
]
},
{
"n": 11,
"stem": "The dry bulb temperature lines on the psychometric chart are",
"opts": [
"Vertical and uniformly spaced",
"Horizontal and uniformly spaced",
"Horizontal and non-uniformly spaced",
"Curved lines"
]
},
{
"n": 12,
"stem": "Square butt weld is represented by which one of the following symbol?",
"opts": [
"b)",
"",
"d)",
""
]
},
{
"n": 13,
"stem": "When a variation in hardness on the surface of a hardened steel is obtained, the defect is called",
"opts": [
"Warping",
"Decarburization",
"Hard spot",
"Soft spot"
]
},
{
"n": 14,
"stem": "When the cutting edge of the tool is dull, then during machining",
"opts": [
"continuous chips are formed.",
"discontinuous chips are formed.",
"continuous chips with built-up edge are formed.",
"no chips are formed."
]
},
{
"n": 15,
"stem": "The difference between the time available to do the job and the time required to do the job is known as",
"opts": [
"Event",
"Duration",
"Constraint",
"Float"
]
},
{
"n": 16,
"stem": "Damper is also known as",
"opts": [
"Torsion bar",
"Shock absorber",
"Spring",
"Radius rod"
]
},
{
"n": 17,
"stem": "The operation of removing air trapped from the hydraulic braking system is known as",
"opts": [
"Trapping",
"Tapping",
"Bleeding",
"Cleaning"
]
},
{
"n": 18,
"stem": "Absorptivity of a body will be equal to its emissivity",
"opts": [
"at all temperatures.",
"at one particular temperature.",
"when system is under thermal equilibrium.",
"at critical temperature."
]
},
{
"n": 19,
"stem": "The rate of energy emission from unit surface area through unit solid angle, along normal to the surface is known as",
"opts": [
"Emissivity",
"Transmissivity",
"Reflectivity",
"Intensity of radiation"
]
},
{
"n": 20,
"stem": "Change in enthalpy of a system is the heat supplied at",
"opts": [
"constant pressure.",
"constant temperature.",
"constant volume.",
"constant entropy."
]
},
{
"n": 21,
"stem": "SCARA is an acronym for",
"opts": [
"Selective Compliance Assembly Robot Arm",
"Switch Compliance Assembly Robot Arm",
"Sensor Compliance Accuracy Robotic Arm",
"Switch Compliance Accuracy Robotic Arm"
]
},
{
"n": 22,
"stem": "Fe 360 indicates",
"opts": [
"steel with minimum yield strength of 360 N/mm².",
"steel with minimum tensile strength of 360 N/mm².",
"steel with 3.6% Iron.",
"steel with maximum yield strength of 360 N/mm²."
]
},
{
"n": 23,
"stem": "A spring used to absorb shocks and vibrations is",
"opts": [
"open-coiled helical spring.",
"closed-coil helical spring.",
"leaf spring.",
"conical spring."
]
},
{
"n": 24,
"stem": "The maximum normal stress theory is used for",
"opts": [
"plastic materials.",
"brittle materials.",
"ductile materials.",
"non-ferrous materials."
]
},
{
"n": 25,
"stem": "In levers, the leverage is the ratio of",
"opts": [
"load arm to effort arm.",
"mechanical advantage to the velocity ratio.",
"load lifted to the effort applied.",
"effort arm to load arm."
]
},
{
"n": 26,
"stem": "In a turning moment diagram, the variations of energy above and below the mean resisting torque line is called",
"opts": [
"Fluctuation of energy",
"Maximum fluctuation of energy",
"Coefficient of fluctuation of energy",
"None of the above"
]
},
{
"n": 27,
"stem": "When a nut is tightened by placing a washer below it, the bolt will be subjected to",
"opts": [
"shear stress.",
"compressive stress.",
"tensile stress.",
"None of the above"
]
},
{
"n": 28,
"stem": "A joint used to connect two non-parallel intersecting shafts is called",
"opts": [
"Flange Joint",
"Hindge Joint",
"Hooke Joint",
"Ball Joint"
]
},
{
"n": 29,
"stem": "A boot-strap air cooling system has",
"opts": [
"one heat exchanger.",
"two heat exchanger.",
"three heat exchanger.",
"four heat exchanger."
]
},
{
"n": 30,
"stem": "A machine working on a Carnot cycle operates between 305K and 260K. The COP when it is operated as a refrigerating machine is",
"opts": [
"6.78",
"5.78",
"0.147",
"0.247"
]
}
]"""

FIX = {
    7: {"stem": "The natural frequency of a semi-definite system (two masses m₁ and m₂ joined by a spring of stiffness k, free to move) is given by",
        "opts": ["ω = √[(m₁ + m₂)k / (m₁m₂)]", "ω = √[m₁m₂k / (m₁ + m₂)]", "ω = √(k/m)", "ω = √(m/k)"]},
    8: {"opts": ["Longitudinal vibration", "Transverse vibration", "Torsional vibration", "Transient vibration"]},
    11: {"stem": "The dry bulb temperature lines on the psychrometric chart are"},
    12: {"stem": "Square butt weld is represented by which one of the following symbols? (See the figure.)",
         "opts": ["Symbol a (right-angled triangle)", "Symbol b (two parallel vertical lines under a curved line)", "Symbol c (V under a curved line)", "Symbol d (triangle)"],
         "image": "/papers/me/tech3-mech-2021-weld-symbols.png"},
    29: {"opts": ["one heat exchanger.", "two heat exchangers.", "three heat exchangers.", "four heat exchangers."]},
}
KEY = {
    3: ("c", "Aqua-ammonia: ammonia is the refrigerant (water the absorbent); LiBr-water: water is the refrigerant (LiBr the absorbent)."),
    5: ("c", "Each of the four pairs in a locomotive coupling rod (four-bar chain) is a turning pair."),
    6: ("c", "The Hartnell governor is a spring-loaded centrifugal governor."),
    7: ("a", "Semi-definite (free-free) two-mass system: one zero frequency and ω = √[k(m₁ + m₂)/(m₁m₂)]."),
    8: ("b", "Particles moving perpendicular to the shaft axis: transverse vibration."),
    11: ("a", "Dry bulb temperature lines are vertical and (nearly) uniformly spaced on the psychrometric chart."),
    12: ("b", "The square butt weld symbol is two parallel lines (here with a convex contour mark above); a triangle is a fillet, a V a single-V butt."),
    13: ("d", "Uneven hardness on a hardened surface (areas that did not harden) is the soft spot defect."),
    14: ("c", "A dull cutting edge promotes a built-up edge, giving continuous chips with built-up edge."),
    15: ("d", "Float (slack) = time available - time required for an activity."),
    16: ("b", "A damper in a vehicle suspension is the shock absorber."),
    17: ("c", "Removing trapped air from hydraulic brakes is called bleeding."),
    18: ("c", "Kirchhoff's law: absorptivity = emissivity when the body is in thermal equilibrium with its surroundings."),
    19: ("d", "Energy emitted per unit area per unit solid angle (normal to the surface) is the intensity of radiation."),
    20: ("a", "At constant pressure, heat supplied = change in enthalpy (Q = ΔH)."),
    21: ("a", "SCARA = Selective Compliance Assembly (Articulated) Robot Arm."),
    22: ("b", "Fe 360 (IS designation) = steel with minimum tensile strength 360 N/mm²."),
    24: ("b", "Maximum normal (principal) stress theory (Rankine) suits brittle materials."),
    25: ("d", "Leverage (mechanical advantage of a lever) = effort arm / load arm."),
    26: ("a", "The variations of energy above and below the mean resisting torque line are called fluctuations of energy."),
    27: ("c", "Tightening the nut stretches the bolt shank: tensile stress."),
    29: ("b", "The boot-strap air cycle uses two heat exchangers (primary and secondary) with a compressor and turbine on one shaft."),
    30: ("b", "COP = T₂/(T₁ - T₂) = 260/(305 - 260) = 260/45 = 5.78."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "The modulus of rigidity (shear modulus) of mild steel is approximately", ["40 GPa", "80 GPa", "120 GPa", "210 GPa"], "b",
            "G = E/[2(1 + ν)] = 200-210/(2 x 1.3) ≈ 77-81 GPa, so about 80 GPa."),
    new_mcq(2, T, "In forced convection over a flat plate, the transition from laminar to turbulent flow is governed by the critical value of", ["Reynolds number", "Grashof number", "Prandtl number", "Nusselt number"], "a",
            "Forced convection: transition at a critical Reynolds number (about 5 x 10⁵ for a flat plate); the Grashof (Rayleigh) number governs free convection."),
    new_mcq(3, T, "The natural frequency of transverse vibration of a cantilever of length l carrying a mass m at its free end (mass of the beam neglected) is", ["ω = √(3EI/ml³)", "ω = √(48EI/ml³)", "ω = √(192EI/ml³)", "ω = √(EI/3ml³)"], "a",
            "Tip deflection δ = Wl³/3EI, so stiffness k = 3EI/l³ and ω = √(k/m) = √(3EI/ml³). (48 is for a simply supported beam with central load, 192 for a fixed-fixed beam.)"),
    new_mcq(4, T, "In submerged arc welding, the arc", ["is visible and open to the air", "is hidden under a blanket of granular flux", "is shielded by argon gas only", "is formed between two tungsten electrodes"], "b",
            "In SAW a bare consumable wire arcs to the work under a layer of granular flux, so the arc is not visible."),
    new_mcq(5, T, "A spring made of a number of flat plates of different lengths held together by clamps and a centre bolt is called a", ["helical spring", "laminated (leaf) spring", "torsion spring", "conical spring"], "b",
            "Flat plates (leaves) of graded lengths clamped together form a laminated or leaf spring, used in vehicle suspensions."),
    saq(1, T, "A Kaplan turbine runner is to be designed to develop 7350 kW. The net available head is 5.5 m. The other relevant data are: speed ratio = 2.08, flow ratio = 0.68, overall efficiency = 60% and diameter of boss = 1/3 of the runner diameter. Make calculations for the runner diameter, its speed and specific speed. (5 marks)",
        [("Discharge: P = ηo ρgQH → Q = 7350 x 10³/(0.6 x 1000 x 9.81 x 5.5) = 227.0 m³/s", 1),
         ("√(2gH) = 10.39 m/s; Vf = 0.68 x 10.39 = 7.06 m/s; Q = (π/4)(D² - Db²)Vf with Db = D/3 → D ≈ 6.79 m (boss ≈ 2.26 m)", 1.5),
         ("u = 2.08 x 10.39 = 21.61 m/s; N = 60u/(πD) ≈ 60.8 rpm", 1.5),
         ("Ns = N√P/H^(5/4) = 60.8 x √7350 / 5.5^1.25 ≈ 619 (P in kW) - in the Kaplan range", 1)],
        """Given: P = 7350 kW, H = 5.5 m, Ku = 2.08, Kf = 0.68, ηo = 0.60, Db = D/3; ρ = 1000 kg/m³, g = 9.81 m/s².
Discharge: P = ηo ρ g Q H → Q = 7350 x 10³ / (0.60 x 1000 x 9.81 x 5.5) = 7 350 000 / 32 373 = 227.0 m³/s.
√(2gH) = √(2 x 9.81 x 5.5) = √107.91 = 10.39 m/s.
Flow velocity Vf = Kf √(2gH) = 0.68 x 10.39 = 7.06 m/s.
Flow area: Q = (π/4)(D² - Db²) Vf = (π/4) D² (1 - 1/9) Vf → 227.0 = 0.6981 D² x 7.06 = 4.931 D² → D² = 46.04 → runner diameter D ≈ 6.79 m (boss diameter Db = D/3 ≈ 2.26 m).
Peripheral velocity u = Ku √(2gH) = 2.08 x 10.39 = 21.61 m/s.
Speed: u = πDN/60 → N = 60 x 21.61 / (π x 6.79) = 1296.4 / 21.32 ≈ 60.8 rpm.
Specific speed Ns = N√P / H^(5/4) = 60.8 x √7350 / 5.5^1.25 = 60.8 x 85.73 / 8.42 ≈ 619 (metric, P in kW) - within the usual Kaplan range (about 300-1000)."""),
    saq(2, T, """Write short notes on the following:
a) Compare open cycle and closed cycle refrigeration systems. (2.5 marks)
b) Explain black body and gray body. (2.5 marks)""",
        [("a) Open cycle: working fluid (air) itself is discharged into/ taken from the space being cooled, works near atmospheric pressure, bulky, moisture/ icing problems, used in aircraft cabins; closed cycle: refrigerant confined and recirculated in closed piping, never mixes with the space, can work at higher pressures, smaller and free of moisture, used in most refrigerators/ plants", 2.5),
         ("b) Black body: absorbs all incident radiation of every wavelength and direction (α = 1), ideal emitter (ε = 1, E = σT⁴), perfect absorber and emitter, a cavity with a small hole approximates it; gray body: emissivity less than 1 but the same at all wavelengths and temperatures (ε constant), E = εσT⁴, α = ε; real surfaces often treated as gray", 2.5)],
        """a) Open cycle versus closed cycle refrigeration (air refrigeration):
- Open cycle: the working fluid (air) is itself the refrigerant and is passed directly through the space to be cooled and then exhausted (or recirculated through the space); it works between atmospheric pressure and a higher pressure, so the machine is bulky for a given capacity; moisture in the air can freeze and choke valves and passages; drying equipment is needed. Example: aircraft cabin cooling.
- Closed cycle (dense-air) system: the refrigerant is confined in closed piping and coils and never mixes with the cooled space; it gives up heat to the space through a heat exchanger (evaporator/ refrigerator coil) and is recirculated. Pressures can be above atmospheric throughout, so the machine is smaller with a higher COP, and there is no moisture or freezing problem. Most refrigerators, cold stores and air conditioners use closed (vapour compression) cycles.
b) Black body: an ideal body that absorbs all radiation falling on it, at every wavelength and from every direction (absorptivity α = 1, reflectivity and transmissivity zero). It is also the best possible emitter at any temperature: emissive power Eb = σT⁴ (Stefan-Boltzmann), ε = 1. A small hole in a large cavity behaves almost as a black body.
Gray body: a body whose emissivity is less than one but is the same at all wavelengths (and is taken as constant with temperature), so its spectral emission is a constant fraction of the black-body curve: E = εσT⁴, with α = ε. Many real engineering surfaces are approximated as gray bodies in radiation calculations."""),
    saq(3, T, "Find the natural frequency of the system shown in the figure: two masses m₁ = 15 kg and m₂ = 10 kg, connected by a spring of stiffness k = 320 N/m, free to move on a smooth horizontal surface. (5 marks)",
        [("Semi-definite system: equations m₁ẍ₁ + k(x₁ - x₂) = 0, m₂ẍ₂ + k(x₂ - x₁) = 0; frequency equation ω²[m₁m₂ω² - k(m₁ + m₂)] = 0", 2),
         ("ω₁ = 0 (rigid-body motion); ω₂ = √[k(m₁ + m₂)/(m₁m₂)]", 1.5),
         ("ω₂ = √(320 x 25/150) = √53.33 = 7.30 rad/s; f = 7.30/2π ≈ 1.16 Hz", 1.5)],
        """Equations of motion (x₁, x₂ measured from the unstretched position):
m₁ẍ₁ + k(x₁ - x₂) = 0 and m₂ẍ₂ + k(x₂ - x₁) = 0.
Assuming harmonic motion x = X sin ωt: (k - m₁ω²)X₁ - kX₂ = 0 and -kX₁ + (k - m₂ω²)X₂ = 0.
Frequency equation: (k - m₁ω²)(k - m₂ω²) - k² = 0 → ω²[m₁m₂ω² - k(m₁ + m₂)] = 0.
So ω₁ = 0 (the whole system moves as a rigid body - a semi-definite system) and
ω₂ = √[k(m₁ + m₂)/(m₁m₂)] = √[320 x (15 + 10)/(15 x 10)] = √(8000/150) = √53.33 = 7.30 rad/s.
Natural frequency f = ω₂/2π = 7.30/6.283 ≈ 1.16 Hz.
(Equivalently, the node divides the spring; each mass vibrates on its own part of the spring with the same frequency. Amplitude ratio X₁/X₂ = -m₂/m₁ = -2/3: the masses move in opposite directions.)""", image="/papers/me/tech3-mech-2021-two-mass.png"),
    saq(4, T, """Define the following (1 mark each):
a) Specific humidity (1 mark)
b) Wet bulb temperature (WBT) (1 mark)
c) Dry bulb temperature (DBT) (1 mark)
d) Dew point temperature (1 mark)
e) Wet bulb depression (1 mark)""",
        [("a) Specific humidity (humidity ratio): mass of water vapour per kg of dry air, ω = 0.622 pv/(p - pv)", 1),
         ("b) WBT: temperature shown by a thermometer whose bulb is covered by a wet wick in moving air (adiabatic saturation temperature)", 1),
         ("c) DBT: temperature of the air measured by an ordinary thermometer, unaffected by moisture or radiation", 1),
         ("d) Dew point: temperature to which moist air must be cooled at constant pressure for its vapour to start condensing (saturation)", 1),
         ("e) Wet bulb depression: DBT - WBT (zero for saturated air)", 1)],
        """a) Specific humidity (humidity ratio): the mass of water vapour present per kilogram of dry air in a mixture, ω = mv/ma = 0.622 pv/(p - pv) kg/kg of dry air.
b) Wet bulb temperature: the temperature recorded by a thermometer whose bulb is covered with a wet wick and exposed to a current of moving air; evaporation cools the bulb, so it reads lower than the DBT unless the air is saturated (close to the adiabatic saturation temperature).
c) Dry bulb temperature: the temperature of the air as measured by an ordinary thermometer with a dry bulb, unaffected by the moisture in the air (and shielded from radiation).
d) Dew point temperature: the temperature to which moist air must be cooled at constant pressure (constant moisture content) for the water vapour to begin to condense - the saturation temperature at the vapour's partial pressure.
e) Wet bulb depression: the difference between the dry bulb and wet bulb temperatures (DBT - WBT); it is zero for saturated air and larger for drier air."""),
]
C1 = """Case I
Design of machines and machine elements is one of the core responsibilities of mechanical engineers. Answer the following in relation to mechanical engineering design."""
C2 = """Case II
Describe what you understand by Industry 4.0 with sufficient details and suitable block diagrams."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("mech2021", 1, T, C1, items=[
    it("1. Describe the general considerations that are required to be taken into account in designing a machine component in detail.", 15,
       [("Type of load and stresses (static, dynamic, impact, fatigue); motion/ kinematics of parts", 2.5),
        ("Selection of materials (strength, stiffness, wear, cost, availability) and form/ size of parts, factor of safety", 3),
        ("Frictional resistance and lubrication; convenient and economical features; use of standard parts", 2.5),
        ("Safety of operation and ergonomics; workshop facilities and manufacturing method; number required (batch size); cost of construction", 3),
        ("Assembling, maintenance, servicing; environmental/ operating conditions (temperature, corrosion), reliability, aesthetics, sustainability", 4)],
       """When designing a machine component the designer must consider:
1. Type of load and stresses caused by it: static or dynamic, steady or variable, shock or impact loads; tension, compression, shear, bending, torsion and their combinations; fatigue under fluctuating loads and stress concentration at notches and holes.
2. Motion of the parts (kinematics): rectilinear, rotary, oscillating, constant or variable velocity and acceleration - this decides mechanisms, inertia forces and vibration.
3. Selection of materials: strength, stiffness, ductility, toughness, hardness, wear and corrosion resistance, machinability, weldability, weight, cost and availability.
4. Form and size of the parts: shape that carries the load efficiently and can be made easily; size from strength and rigidity calculations with a suitable factor of safety; avoid sharp corners.
5. Frictional resistance and lubrication: losses, wear and heating in bearings, gears, slides; choice of lubricant and lubrication method.
6. Convenient and economical features: easy operation, adjustment and controls placed for the operator; minimum number of parts.
7. Use of standard parts (bolts, bearings, keys, gears, motors): cheaper, interchangeable and readily available spares.
8. Safety of operation: guards, interlocks, fail-safe features, avoidance of sharp edges and pinch points; ergonomics and comfort of the operator.
9. Workshop facilities and manufacturing processes: design to suit the machines and skills available (casting, forging, machining, welding), tolerances and surface finish that can be achieved.
10. Number of components to be manufactured: batch size decides the process (casting/ die-casting for mass production, fabrication for one-off).
11. Cost of construction: material, manufacturing, assembly and operating costs balanced against performance and life.
12. Assembly, maintenance and servicing: easy assembly and dismantling, access for inspection, replacement of wearing parts.
13. Operating environment and reliability: temperature, humidity, dust, corrosion, vibration, noise; expected life and reliability; aesthetics, environmental impact and recyclability."""),
    it("""2. Answer the following on ergonomics in machine design.
(i) In relation to mechanical design, explain what you understand by the term ergonomics, with an example. (5 marks)
(ii) Discuss the scope of ergonomics in machine design. (5 marks)
(iii) Explain the man-machine closed loop system in relation to ergonomics with a suitable block diagram. (10 marks)""", 20,
       [("(i) Ergonomics (human factors engineering): study of the person-machine-environment relationship, fitting the machine and workplace to human capabilities for comfort, safety, efficiency; example - height and position of controls, steering wheel, handle size, seat design, display layout", 5),
        ("(ii) Scope: design of displays (dials, indicators) and controls (shape, size, force, location, direction of motion); anthropometry - workplace and seat dimensions, reach; working environment (lighting, noise, vibration, temperature, ventilation); reducing fatigue and errors; safety; aesthetics and colour", 5),
        ("(iii) Closed loop: machine displays → human senses (eyes, ears) → brain processes/ decides → hands/ feet operate controls → machine responds → output again displayed (feedback); environment acts on both; block diagram drawn with arrows and feedback loop; designer must match displays/ controls to human ability", 10)],
       """(i) Ergonomics (human factors engineering) is the study of the relationship between people, the machines they use and their working environment, and the application of anatomy, physiology and psychology to design machines and workplaces that fit human capabilities and limitations. Its aims are comfort, safety, less fatigue, fewer errors and higher efficiency. Example: the controls of a lathe (hand wheels, levers and switches) are placed within easy reach of a standing operator at elbow height, with hand-wheel diameters and forces suited to the hand, and an emergency stop that is large, red and easy to hit; a car seat, steering wheel and pedals adjustable for different drivers.
(ii) Scope of ergonomics in machine design: (1) design of displays - dials, scales, indicators and warning lights that are easy to read without error; (2) design of controls - shape, size, force needed, location, direction of movement (compatible with the display), coding by colour/ shape; (3) anthropometry - workplace layout, heights of benches and machines, seat dimensions, reach and clearance using body measurements of the users; (4) working environment - lighting, noise, vibration, temperature, ventilation and dust; (5) reducing physical and mental fatigue, repetitive strain and errors; (6) safety - guards, emergency stops, safe access; (7) appearance, colour and finish that make the machine pleasant to use.
(iii) Man-machine closed loop system: the operator and the machine form a closed loop. The machine presents information on its displays (speed, temperature, position). The operator senses it (eyes, ears, touch), the brain interprets it and decides what to do, and the operator acts on the controls (hands, feet). The machine responds through its mechanism to give an output, which changes the display again - this is feedback, closing the loop. The environment (light, noise, heat, vibration) acts on both man and machine.
Block diagram (drawn): [Machine: displays] → (information) → [Human: sensing organs → brain (processing, decision) → motor organs (hands/feet)] → (action) → [Machine: controls → mechanism → output] → back to displays; with an outer box for the environment.
Ergonomic design makes each link in this loop work well: displays easy to read, controls easy and natural to operate, and loads on the operator within human limits, so that the system's overall performance and safety are high."""),
    it("""3. Answer the following on standardization in machine design.
(i) Define standardization and discuss its advantages and disadvantages in machine design. (10 marks)
(ii) Describe international, national and company standards with examples. (5 marks)""", 15,
       [("(i) Definition: obligatory norms for sizes, materials, shapes, tolerances, tests, designations of products (e.g. preferred numbers, standard bolts, bearings)", 2),
        ("(i) Advantages: interchangeability, lower cost by mass production, reduced inventory/ spares, easier design (data, catalogues), quality and reliability, easy replacement and maintenance, less variety, better communication; disadvantages: limits innovation/ freedom of design, may not be optimum for a particular application, cost of changeover, can make products obsolete", 8),
        ("(ii) International: ISO, IEC (e.g. ISO metric threads, ISO 9001); national: BIS/ IS (India), BS, DIN, ASTM/ ANSI, JIS, Bhutan Standards Bureau; company: in-house standards for a firm's parts, drawing practices, materials (e.g. a company's standard fasteners list)", 5)],
       """(i) Standardization is the process of defining and applying obligatory norms (standards) to which the characteristics of a product must conform - its dimensions, shape, materials, tolerances, testing methods, designations and quality. In machine design it means using standard sizes and specifications for components such as bolts and nuts, keys, bearings, gears (modules), shafts, pipes, wire gauges and materials, often based on preferred numbers.
Advantages: (1) interchangeability of parts and easy replacement; (2) mass production of standard parts at lower cost; (3) fewer varieties, so smaller inventories and simpler spare-part management; (4) the designer uses ready data, catalogues and tested parts, saving design time; (5) consistent quality and reliability because standard parts are proven; (6) easier maintenance and servicing; (7) better communication between designer, manufacturer and buyer through common terms and drawings; (8) supports trade and export.
Disadvantages: (1) restricts the designer's freedom and may discourage innovation; (2) a standard part may not be the best (lightest or cheapest) for a particular application; (3) changing to a new standard is costly and can make existing products and tooling obsolete; (4) standards may lag behind new technology.
(ii) International standards are prepared by international bodies and accepted by many countries - e.g. ISO (International Organization for Standardization: ISO metric screw threads, ISO system of limits and fits, ISO 9001 quality management) and IEC (electrical). National standards are prepared by a country's standards body - e.g. Bureau of Indian Standards (IS 1367 fasteners), British Standards (BS), German DIN, American ANSI/ ASTM/ ASME, Japanese JIS; Bhutan has the Bhutan Standards Bureau. Company standards are prepared by a firm for its own use, usually a selection from national standards suited to its products - e.g. a company's list of preferred fastener sizes, materials, drawing practice and design procedures."""),
])
Q += case("mech2021", 2, T, C2, items=[
    it("""Describe Industry 4.0 with sufficient details and suitable block diagrams, covering:
(i) Characteristic features and major building blocks of Industry 4.0 technologies.
(ii) Relevance and roles of mechanical engineers for Industry 4.0 technologies.
(iii) Key infrastructure required for the adoption of Industry 4.0 technologies.
(iv) Likely impact on socio-economic development and feasibility in the country.
(v) Issues, challenges and possible interventions.
(vi) Policy and regulatory changes likely to be needed for successful introduction of the technology.""", 50,
       [("(i) Definition (fourth industrial revolution: cyber-physical systems, connectivity, real-time data); features - interconnection, information transparency, decentralised decisions, technical assistance, real-time, modularity; building blocks - IIoT, big data/ analytics, cloud/ edge computing, AI/ ML, autonomous robots, simulation/ digital twin, additive manufacturing, AR/ VR, cybersecurity, horizontal/ vertical integration; block diagram", 12),
        ("(ii) Mechanical engineers: design smart machines and mechatronic systems, sensors/ actuators integration, digital twins and simulation, additive manufacturing, predictive maintenance, automation/ robotics, process optimisation, energy efficiency, data-driven decisions, multidisciplinary teamwork", 8),
        ("(iii) Infrastructure: reliable power, high-speed broadband/ 5G, data centres/ cloud, sensors and automated machines, cybersecurity systems, skilled workforce/ training institutes, standards, R&D, financing", 8),
        ("(iv) Impact and feasibility in Bhutan: productivity, quality, new jobs/ skills, export competitiveness, hydropower and industry monitoring, agriculture/ food processing; feasibility limited by small industrial base, cost, skills - start with pilots (hydropower plants, manufacturing units, SEZs/ industrial parks)", 8),
        ("(v) Issues: high cost, skill gap, job displacement, cybersecurity, connectivity, legacy machines, data management; interventions: phased pilots, training/ reskilling, incentives, partnerships", 7),
        ("(vi) Policy/ regulation: national digital/ Industry 4.0 strategy, data protection and cybersecurity law, standards and interoperability, incentives/ financing, education curriculum, labour policies for reskilling, telecom/ spectrum, IP protection", 7)],
       """(i) Industry 4.0 (the fourth industrial revolution) is the digital transformation of manufacturing and related industries by linking physical machines and processes with digital systems - cyber-physical systems that sense, communicate, analyse data and act with little human intervention. (Industry 1.0: steam and mechanisation; 2.0: electricity and mass production; 3.0: electronics, computers and PLC automation; 4.0: connectivity, data and intelligence.)
Characteristic features: interconnection of machines, devices, sensors and people (Internet of Things); information transparency through a virtual copy of the physical world; decentralised, autonomous decisions by cyber-physical systems; technical assistance to humans (visualisation, robots for unsafe tasks); real-time capability; flexibility, modularity and mass customisation; horizontal (supply chain) and vertical (shop floor to enterprise) integration.
Major building blocks: (1) Industrial Internet of Things (sensors, actuators, connectivity); (2) big data and analytics; (3) cloud and edge computing; (4) artificial intelligence and machine learning; (5) autonomous and collaborative robots; (6) simulation and digital twins; (7) additive manufacturing (3D printing); (8) augmented and virtual reality; (9) cybersecurity; (10) system integration.
Block diagram (drawn): Physical layer (machines, sensors, actuators, robots) → connectivity layer (IIoT gateways, networks) → data layer (cloud/ edge storage, big data) → analytics and AI layer (digital twin, predictive models) → application layer (smart production, predictive maintenance, supply chain, dashboards) → feedback to the machines; cybersecurity spans all layers.
(ii) Relevance and roles of mechanical engineers: they design the machines and mechanical systems that Industry 4.0 connects, so they must design "smart" machines with built-in sensors and actuators (mechatronics); build and use simulation and digital twins (CAD/ CAE/ FEA/ CFD) to optimise designs and processes; apply additive manufacturing for prototypes and spare parts; plan automation and robotic cells; use condition monitoring data (vibration, temperature, oil analysis) for predictive maintenance; optimise energy use and process efficiency; and work in multidisciplinary teams with electrical, electronics and IT engineers. They need new skills in programming, data analytics and control.
(iii) Key infrastructure: reliable, quality electricity; high-speed broadband, fibre and mobile (4G/5G) networks and industrial networks; data centres and cloud services; sensors, PLCs, CNC machines and robots that can be connected; cybersecurity systems; standards for interoperability; trained workforce and training institutes (colleges, TVET); research and testing facilities; financing for technology upgrades; support services and vendors.
(iv) Likely impact on socio-economic development and feasibility in the country (Bhutan): higher productivity and quality, so Bhutanese products can compete in export markets; less waste and energy use; predictive maintenance and remote monitoring for hydropower plants and transmission (large economic value); smart agriculture and food processing; new skilled jobs in automation, data and maintenance, which can attract young graduates; development of start-ups and digital services. Feasibility: Bhutan has clean, reliable hydropower, good mobile coverage and a national push for digital transformation, but a small manufacturing base, small firms with limited capital, few specialised skills and dependence on imported equipment. Adoption is feasible in stages - pilots in hydropower plants, large industries (ferro-alloys, cement, food processing), industrial parks and training institutes - rather than full-scale transformation at once.
(v) Issues and challenges: high initial investment and uncertain return for small firms; shortage of skilled people; risk of job losses for low-skilled workers; cybersecurity and data privacy risks; connectivity gaps in rural areas; old machines that cannot be connected; lack of standards and interoperability; dependence on foreign vendors and maintenance support; resistance to change. Possible interventions: start with small pilot projects with clear benefits; reskilling and upskilling programmes and updated engineering/ TVET curricula; government incentives, grants and low-interest loans; partnerships with technology providers, universities and development partners; retrofitting sensors to existing machines; shared facilities (e.g. a common digital/ fabrication centre); awareness for industry leaders.
(vi) Policy and regulatory changes: a national Industry 4.0/ digital manufacturing strategy linked to economic plans; data protection, privacy and cybersecurity laws and a national CERT; standards for interoperability, safety of robots and machines; fiscal incentives (tax holidays, duty exemptions on equipment); support for financing and venture capital; education and labour policies for reskilling and social protection of displaced workers; telecom regulation for affordable broadband and spectrum; intellectual property protection; and regulation of e-commerce and cross-border data flows. Policies should be reviewed regularly as the technology changes."""),
])
for x in Q:
    if x.get("key") in ("C1Q2", "C2Q1"):
        x["issues"] = DRAW
PATTERN = STANDARD
