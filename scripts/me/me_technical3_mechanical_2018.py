"""ME Technical Paper III (Subject Specialisation Paper), Mechanical Engineering, BCSE 2018 - real paper (PDF sent by the
founder; exam held 7 October 2018). Same layout as the 2025 Mechanical Engineering paper (the latest: 30 MCQs, 4 short
answers x 5, two 50-mark cases, answer one), so it is ADDED to the pattern.
Repeats (already in the bank, not loaded again; recorded as 2018 appearances, not padded): MCQ 2 (air-fuel ratio for
complete combustion = stoichiometric ratio - Mechanical 2020 MCQ 16 asked the other way round), MCQ 3 (efficiency of a
self-locking/ overhauling screw - Mechanical 2025 MCQ 11, same options), MCQ 7 (tensile stress in flywheel arms from the
centrifugal force on the rim - Mechanical 2020 MCQ 11 asked the other way round), MCQ 9 (power of shafts ∝ d³, one shaft
half the diameter - live MCQ asks larger vs smaller), MCQ 11 (diametral pitch x circular pitch = π - live MCQ), MCQ 15
(angular velocity of a shaft at 120 rpm - live MCQ), MCQ 19 (modulus of elasticity of mild steel - Mechanical 2019 MCQ 1),
MCQ 21 (inverse-square law holds for spherically symmetric bodies - Mechanical 2019 MCQ 21). So Part I has 22 MCQs
(19 real + 3 new).
Case I bullet "General considerations in machine design" = the live question "Describe the general considerations that are
required to be taken into account in designing a machine component" (a live Mechanical Case I Q1) - dropped as a repeat.
Similar topics kept (not the same question): MCQ 14 (MTTR; a live MCQ asks MTTF), MCQ 17 was a soap bubble (a live MCQ asks
a liquid droplet), short answer 4 (welding cost of a platform: the same type of problem as Mechanical 2024 short answer,
but with different data - labour Nu 150/h, power Nu 2/kWh, 20 min per metre, overhead Nu 5/h - so a different answer; an
examiner may treat it as a repeat), Case II (maintenance plan for a hydropower plant; the live Mechanical 2024 Case I asks
types of maintenance, RCM, TPM, Kaizen and big data in general).
Replaced by new MCQs (marked new): 17 (soap bubble 4 mm, Δp 10 N/m²: σ = Δp d/8 = 0.005 N/m, not among the options; the
key 0.01 N/m only fits a droplet), 25 (load, capacity and "use" factor: the standard relation is capacity factor = load
factor x utilisation factor; "plant use factor" is defined differently in power plant texts, so option a is right only if
use factor means utilisation factor), 27 (free body diagram: "all external actions" (b) and "all external forces" (c) are
both textbook wordings).
Tidy-ups: MCQ 1 stem retyped without the pipe sketch (the sketch only gives the two diameters, now in the words); MCQ 5
options cleaned (graph labels had run into them); MCQ 10 "electromechanical" -> "electrochemical" (a fuel cell is an
electrochemical device); units and powers of ten retyped (MCQ 16, 20). Short answer 2: the printed "p2 which is p1/10"
(fraction broken in the text) read from the PDF.
Re-layout: the paper printed no marks inside Section B. Case I (six bullets, one dropped as a repeat) - five questions x
10 = 50. Case II (one open task) split into four questions: organisation 10, types of maintenance 15, strategies 10,
implementation to minimise downtime 15 = 50. Short answer 3 keeps the printed 2.5 + 2.5.
Figure from the paper: MCQ 5 (relief valve pressure - flow capacity graph, X between cracking and full-flow pressure) -
public/papers/me/tech3-mechanical-2018-relief-valve.png.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1"
GROUP_TAG = "mech2018"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "mechanical-engineering"
ADDS_TO_PAPER = True  # 2025 is the latest Mechanical Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Mechanical Engineering"

MCQ = r"""[
{
"n": 1,
"stem": "In the pipe shown below, if a fluid of ρ=800kg/m3 is pumped from the end A with an average velocity of 0.5 m/s, it will come out at end B with an average velocity of ________ if there is no accumulation. ɸ100 mm A ɸ50 mm B",
"opts": [
"1 ms-1",
"2 ms-1",
"3 ms-1",
"4 ms-1"
]
},
{
"n": 2,
"stem": "The air-fuel ratio necessary to achieve complete combustion is known as",
"opts": [
"Stoichiometric ratio",
"Lean fuel mixture",
"Calorific ratio",
"Combustion ratio"
]
},
{
"n": 3,
"stem": "A screw is said to be self locking or overhauling screw if its efficiency is",
"opts": [
"=50% or <50% respectively",
">50% or <50% respectively",
">50% or =50% respectively",
"< 50% or >50% respectively"
]
},
{
"n": 4,
"stem": "The castings produced by forcing molten metal under pressure into a permanent metal mould is known as:",
"opts": [
"Slush casting",
"Die casting",
"Permanent mould casting",
"Centrifugal casting"
]
},
{
"n": 5,
"stem": "The diagram shows the pressure Vs flow capacity graph of a relief valve in a hydraulic control system. What is “X” ? X?",
"opts": [
"Actuation pressure",
"Pressure drop 100%",
"Flow pressure",
"Pressure override Flow Capacity 100% Pressure Cracking Full-Flow Pressure Pressure"
]
},
{
"n": 6,
"stem": "__________ are most commonly used for pneumatic control applications.",
"opts": [
"Centrifugal compressors",
"Turbo compressors",
"Positive displacement compressors",
"Negative displacement compressors"
]
},
{
"n": 7,
"stem": "Flywheel arms will be subjected to tensile stress due to:",
"opts": [
"Fluctuation of energy",
"Centrifugal force acting on the rim",
"Storage of energy",
"Centripetal force acting on the rim"
]
},
{
"n": 8,
"stem": "When there is a variation of load, engine speed is maintained within specified limits by:",
"opts": [
"Governor",
"Dynamometer",
"Flywheel",
"Clutch"
]
},
{
"n": 9,
"stem": "If two shafts are made of same materials and diameter of one shaft is half of the other, power transmitted by the smaller diameter shaft will be _________ of the larger shaft. 1",
"opts": [
"2 1",
"4 1",
"8 1",
"16"
]
},
{
"n": 10,
"stem": "An electromechanical energy convertor that converts chemical energy of fuel directly into DC electricity is called:",
"opts": [
"Combustion Engine",
"Fuel Generator",
"Fuel Cell",
"DC Generator"
]
},
{
"n": 11,
"stem": "In spur gears, the product of diametral pitch and circular pitch is equal to:",
"opts": [
"Number of teeth × π 1",
"π",
"1",
"π"
]
},
{
"n": 12,
"stem": "The factor of safety for ductile materials is based on:",
"opts": [
"Compressive strength",
"Tensile strength",
"Ultimate strength",
"Yield strength"
]
},
{
"n": 13,
"stem": "The ratio of power produced by the turbine runner to the power supplied by water at the turbine inlet is called:",
"opts": [
"Volumetric efficiency",
"Mechanical efficiency",
"Hydraulic efficiency",
"Overall efficiency"
]
},
{
"n": 14,
"stem": "In maintenance engineering, MTTR stands for:",
"opts": [
"Mean Time To Repair",
"Minimum Time To Repair",
"Maximum Time To Repair",
"Moderate Time To Repair"
]
},
{
"n": 15,
"stem": "The angular velocity of a shaft revolving at 120rpm is:",
"opts": [
"12.57 meter per second",
"12.57 rpm",
"12.57 radian per second",
"12.57 degree"
]
},
{
"n": 16,
"stem": "The specific weight of one litre of a liquid weighing 7 Newton is:",
"opts": [
"700 Kg/m3",
"7000 Kg/m3",
"700 N/m3",
"7000 N/m3"
]
},
{
"n": 17,
"stem": "If the pressure difference between the inside and outside of a soap bubble of 4mm diameter is 10 N/m2, the surface tension is:",
"opts": [
"0.01 N/m",
"0.10 N/m",
"1.0 N/m",
"10 N/m"
]
},
{
"n": 18,
"stem": "The pressure relative to the atmosphere as indicated by most instrument is called:",
"opts": [
"Absolute pressure",
"Gauge pressure",
"Atmospheric pressure",
"Vacuum pressure"
]
},
{
"n": 19,
"stem": "The modulus of elasticity for mild steel is approximately equal to:",
"opts": [
"2.1 x 106 kgf/cm2",
"0.8 x 106 kgf/cm2",
"1.1 x 106 kgf/cm2",
"0.1 x 106 kgf/cm2"
]
},
{
"n": 20,
"stem": "As per the law of gravitation, the force of attraction between two bodies of masses 1Kg each separated by a distance of 1m is:",
"opts": [
"6.67 x 10-11N",
"6.67 x 1011N",
"66.70 x 10-11N",
"66.70 x 1011N"
]
},
{
"n": 21,
"stem": "The force of gravitation between two bodies will be inversely proportional to the square of the distance between their centre of masses if the bodies are:",
"opts": [
"of constant densities.",
"symmetrical about their centres of mass.",
"of any arbitrary shape.",
"of same shape, sizes and orientation."
]
},
{
"n": 22,
"stem": "The crankshaft in an internal combustion engine:",
"opts": [
"is a disc which reciprocates in a cylinder.",
"is used to retain the working fluid and to guide the piston.",
"converts reciprocating motion of the piston into rotary motion and vice versa.",
"is manufactured by TIG welding."
]
},
{
"n": 23,
"stem": "The heating and expanding of a gas is called",
"opts": [
"thermodynamic system",
"thermodynamic cycle",
"thermodynamic process",
"thermodynamic law"
]
},
{
"n": 24,
"stem": "_____________ is most commonly used in nuclear power plants:",
"opts": [
"Nuclear fusion reaction",
"Nuclear fission reaction",
"Nuclear decay",
"Nuclear transmutation"
]
},
{
"n": 25,
"stem": "In power plant engineering:",
"opts": [
"Load factor x Use factor = Capacity factor",
"Capacity factor x Use factor = Load Factor",
"Load factor x capacity factor = Use factor",
"Capacity factor x Load factor x Use factor = 1"
]
},
{
"n": 26,
"stem": "The magnitude of a vector quantity is:",
"opts": [
"The dot product of the vector with itself.",
"The dot product of the vector with unit vector along itself.",
"The cross product of the vector with unit vector along itself.",
"The cross product of the vector with itself."
]
},
{
"n": 27,
"stem": "A free body diagram of a body shows a body:",
"opts": [
"isolated from all external effects.",
"isolated from its surroundings and all external actions acting on it.",
"isolated from its surroundings and all external forces acting on it.",
"separately from its surroundings and all external and internal forces acting on it."
]
},
{
"n": 28,
"stem": "The resistance per unit area offered by a body against deformation is known as:",
"opts": [
"Strain",
"Stress",
"Elasticity",
"Elongation"
]
},
{
"n": 29,
"stem": "ASTM stands for:",
"opts": [
"American Society of Testing and Materials",
"American Standards for Testing and Materials",
"Australian Society of Testing and Materials",
"Australian Standards for Testing and Materials"
]
},
{
"n": 30,
"stem": "The most common type of nuclear reactor used in the world is:",
"opts": [
"Pressurised water reactor",
"Boiling water reactor",
"Pressurised heavy water reactor",
"Gas-cooled reactor"
]
}
]
"""

FIX = {
    1: {"stem": "A pipe carrying a fluid of density ρ = 800 kg/m³ narrows from 100 mm diameter at end A to 50 mm diameter at end B. If the fluid is pumped in at end A with an average velocity of 0.5 m/s, it will come out at end B with an average velocity of ________ if there is no accumulation.",
        "opts": ["1 m/s", "2 m/s", "3 m/s", "4 m/s"]},
    5: {"stem": "The diagram shows the pressure vs flow capacity graph of a relief valve in a hydraulic control system. What is \"X\"?",
        "opts": ["Actuation pressure", "Pressure drop", "Flow pressure", "Pressure override"], "image": "/papers/me/tech3-mechanical-2018-relief-valve.png"},
    10: {"stem": "An electrochemical energy converter that converts the chemical energy of a fuel directly into DC electricity is called:"},
    16: {"opts": ["700 kg/m³", "7000 kg/m³", "700 N/m³", "7000 N/m³"]},
    18: {"stem": "The pressure relative to the atmosphere, as indicated by most instruments, is called:"},
    20: {"stem": "As per the law of gravitation, the force of attraction between two bodies of masses 1 kg each separated by a distance of 1 m is:",
         "opts": ["6.67 x 10⁻¹¹ N", "6.67 x 10¹¹ N", "66.70 x 10⁻¹¹ N", "66.70 x 10¹¹ N"]},
}
KEY = {
    1: ("b", "Continuity: A₁V₁ = A₂V₂, so V₂ = V₁ (D₁/D₂)² = 0.5 x (100/50)² = 2 m/s (density does not change the answer for an incompressible fluid)."),
    4: ("b", "Die casting forces molten metal under pressure into a permanent metal mould (die); permanent mould casting fills the mould by gravity."),
    5: ("d", "Pressure override is the difference between the full-flow pressure and the cracking pressure of a relief valve."),
    6: ("c", "Pneumatic control systems mostly use positive displacement compressors (reciprocating, rotary screw/ vane) - modest flow at the required pressure."),
    8: ("a", "A governor controls the fuel supply to keep the mean speed within limits as the load changes (a flywheel only limits speed fluctuation within a cycle)."),
    10: ("c", "A fuel cell converts the chemical energy of a fuel (e.g. hydrogen) directly into DC electricity by electrochemical reactions."),
    12: ("d", "Ductile materials fail by yielding, so the factor of safety is based on the yield strength (ultimate strength for brittle materials)."),
    13: ("c", "Hydraulic efficiency = power developed by the runner / power supplied by the water at the inlet."),
    14: ("a", "MTTR = Mean Time To Repair (average time to restore a failed item); MTBF = mean time between failures."),
    16: ("d", "Specific weight = weight/ volume = 7 N/ 0.001 m³ = 7000 N/m³."),
    18: ("b", "Most gauges read pressure relative to atmospheric pressure: gauge pressure (absolute = gauge + atmospheric)."),
    20: ("a", "F = G m₁m₂/r² = 6.67 x 10⁻¹¹ x 1 x 1/1² = 6.67 x 10⁻¹¹ N."),
    22: ("c", "The crankshaft (with the connecting rod) converts the reciprocating motion of the piston into rotary motion (and the reverse in compressors)."),
    23: ("c", "Heating and expanding a gas changes its state: a thermodynamic process (a series of processes returning to the start is a cycle)."),
    24: ("b", "Nuclear power plants use controlled nuclear fission (of U-235/ Pu-239); fusion is not yet used commercially."),
    26: ("b", "A · â = |A| |â| cos 0 = |A|, the magnitude; A · A = |A|² and A x A = 0."),
    28: ("b", "Stress = internal resisting force per unit area against deformation."),
    29: ("a", "ASTM = American Society for Testing and Materials (now ASTM International)."),
    30: ("a", "The pressurised water reactor (PWR) is the most common type - roughly two-thirds of the world's power reactors."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "The pressure inside a soap bubble of 4 mm diameter is 20 N/m² above the outside pressure. The surface tension of the soap solution is", ["0.01 N/m", "0.02 N/m", "0.04 N/m", "0.005 N/m"], "a",
            "A soap bubble has two surfaces: Δp = 8σ/d, so σ = Δp d/8 = 20 x 0.004/8 = 0.01 N/m (a droplet, with one surface, uses Δp = 4σ/d)."),
    new_mcq(2, T, "In a power station, the plant capacity factor is equal to", ["load factor x utilisation factor", "load factor ÷ utilisation factor", "demand factor x diversity factor", "utilisation factor ÷ load factor"], "a",
            "Capacity factor = average load/ rated capacity = (average load/ maximum demand) x (maximum demand/ rated capacity) = load factor x utilisation factor."),
    new_mcq(3, T, "Lami's theorem can be applied to a body in equilibrium under the action of", ["three coplanar concurrent forces", "two parallel forces", "any number of non-concurrent forces", "four coplanar concurrent forces"], "a",
            "Lami's theorem: for three coplanar, concurrent forces in equilibrium, each force is proportional to the sine of the angle between the other two (P/sin α = Q/sin β = R/sin γ)."),
    saq(1, T, "A wrought iron bar 50 mm in diameter and 2.5 m long transmits a shock energy of 100 N-m. Find the maximum instantaneous stress and the elongation. Take E = 200 GN/m². (5 marks)",
        [("Strain energy stored U = (σ²/2E) x A x L", 1),
         ("A = π/4 x 0.05² = 1.963 x 10⁻³ m²; volume A L = 4.909 x 10⁻³ m³", 1),
         ("σ = √(2 E U/(A L)) = √(2 x 200 x 10⁹ x 100/ 4.909 x 10⁻³) = 90.3 x 10⁶ N/m² ≈ 90.3 MN/m²", 1.5),
         ("Elongation δ = σ L/E = 90.3 x 10⁶ x 2.5/ 200 x 10⁹ = 1.13 x 10⁻³ m ≈ 1.13 mm", 1.5)],
        """Given: d = 50 mm = 0.05 m, L = 2.5 m, shock (strain) energy U = 100 N-m, E = 200 GN/m² = 200 x 10⁹ N/m².
Area A = π/4 x 0.05² = 1.963 x 10⁻³ m²; volume V = A x L = 1.963 x 10⁻³ x 2.5 = 4.909 x 10⁻³ m³.
The energy is stored in the bar as strain energy: U = (σ²/2E) x V.
So σ² = 2 E U/ V = (2 x 200 x 10⁹ x 100)/ (4.909 x 10⁻³) = 8.149 x 10¹⁵, and σ = 90.3 x 10⁶ N/m².
Maximum instantaneous stress ≈ 90.3 MN/m² (90.3 N/mm²).
Elongation δ = σ L/E = (90.3 x 10⁶ x 2.5)/ (200 x 10⁹) = 1.128 x 10⁻³ m ≈ 1.13 mm.
(Check: U = ½ x P x δ = ½ x σA x δ = ½ x 90.3 x 10⁶ x 1.963 x 10⁻³ x 1.128 x 10⁻³ ≈ 100 N-m.)"""),
    saq(2, T, "A gas expands from pressure p₁ to pressure p₂ = p₁/10. If the process of expansion is isothermal, the volume at the end of expansion is 0.55 m³. If the process of expansion is adiabatic, estimate the volume at the end of expansion. Take γ = 1.4. (5 marks)",
        [("Isothermal: p₁V₁ = p₂V₂ → V₁ = V₂ p₂/p₁ = 0.55/10 = 0.055 m³ (initial volume)", 2),
         ("Adiabatic: p₁V₁^γ = p₂V₂^γ → V₂ = V₁ (p₁/p₂)^(1/γ)", 1),
         ("V₂ = 0.055 x 10^(1/1.4) = 0.055 x 5.18 = 0.285 m³", 2)],
        """Isothermal expansion (pV = constant): p₁V₁ = p₂V₂, with p₂ = p₁/10 and V₂ = 0.55 m³.
So the initial volume V₁ = p₂V₂/p₁ = 0.55/10 = 0.055 m³.
Adiabatic expansion from the same initial state (pV^γ = constant): p₁V₁^γ = p₂V₂'^γ.
V₂' = V₁ x (p₁/p₂)^(1/γ) = 0.055 x 10^(1/1.4) = 0.055 x 10^0.714 = 0.055 x 5.18 = 0.285 m³.
The volume at the end of adiabatic expansion is about 0.285 m³ - smaller than after isothermal expansion, because the gas cools as it expands adiabatically."""),
    saq(3, T, """Answer the following.
a) Define thick and thin cylinders. Give at least one example each. (2.5 marks)
b) State three issues of concern in the debate against nuclear power plants. (2.5 marks)""",
        [("a) Thin cylinder: wall thickness small compared with diameter (t < d/20, or d/t > 20); hoop stress taken as uniform across the wall - e.g. boiler shells, LPG cylinders, pipes at low pressure", 1.25),
         ("a) Thick cylinder: t > d/20 (d/t < 20); stress varies across the wall (Lamé's equations) - e.g. hydraulic press cylinders, gun barrels, high-pressure pipes, IC engine cylinders", 1.25),
         ("b) Any three: radioactive waste - long-lived, storage and disposal; risk of serious accidents (Chernobyl, Fukushima) and radiation release; nuclear weapons proliferation and security/ terrorism; high capital cost, long construction, decommissioning cost; uranium mining impacts; thermal pollution and siting", 2.5)],
        """a) A thin cylinder is one whose wall thickness is small compared with its internal diameter - usually t less than about 1/20 of the diameter (d/t > 20). The hoop and longitudinal stresses can be taken as uniform through the thickness (σh = pd/2t, σl = pd/4t). Examples: boiler shells, air receivers, LPG and gas cylinders, water pipes and tanks.
A thick cylinder has a wall thickness greater than about 1/20 of the diameter (d/t < 20); the stresses vary across the wall and are found by Lamé's equations, the hoop stress being greatest at the inner surface. Examples: hydraulic press and accumulator cylinders, gun barrels, high-pressure pipes and vessels, cylinders of IC engines.
b) Issues raised against nuclear power plants (any three):
1. Radioactive waste - spent fuel stays dangerous for thousands of years; safe long-term storage and disposal is unsolved in most countries.
2. Safety and accident risk - severe accidents such as Chernobyl (1986) and Fukushima (2011) release radiation, force evacuation and contaminate land.
3. Proliferation and security - enrichment and reprocessing can supply material for nuclear weapons; plants are possible targets for terrorism.
4. Economics - very high capital cost, long construction times, cost overruns and expensive decommissioning.
5. Environmental and health effects of uranium mining, thermal pollution of rivers, and public opposition in siting."""),
    saq(4, T, """A welded platform top is made of 20 mm steel plates requiring 10 joints of 1 metre length each. The welding is done from one side only using a semi-automatic submerged arc welding set with 4 S.W.G. electrodes. The labour charges are Nu 150 per hour. The length of electrode required per metre run is 2.5 metres and it costs Nu 25 per metre. Power consumption is 6 kWh per metre of weld and power costs Nu 2 per kWh. The time required to weld 1 metre length is 20 minutes. Calculate the total cost of welding, considering the following:
(i) overhead charges = Nu 5 per hour;
(ii) loss of electrode due to spatter and vaporisation = 5%;
(iii) fatigue allowance for labour charges = 30%. (5 marks)""",
        [("Total weld length 10 m; time 10 x 20 = 200 min = 3.33 h; with 30% fatigue allowance 3.33 x 1.3 = 4.33 h", 1),
         ("Labour 4.33 x 150 = Nu 650; overhead 4.33 x 5 = Nu 21.67", 1.5),
         ("Electrode 10 x 2.5 = 25 m; with 5% loss 25/0.95 = 26.32 m x Nu 25 = Nu 657.89 (Nu 656.25 if 25 x 1.05)", 1.5),
         ("Power 6 x 10 = 60 kWh x Nu 2 = Nu 120; total ≈ Nu 1449.56 (≈ Nu 1447.92 with 25 x 1.05)", 1)],
        """Total length of weld = 10 joints x 1 m = 10 m.
Welding time = 10 x 20 = 200 minutes = 3.333 h. With a 30% fatigue allowance, time charged = 3.333 x 1.30 = 4.333 h.
Labour cost = 4.333 x 150 = Nu 650.00.
Overhead charges = 4.333 x 5 = Nu 21.67.
Electrode: 2.5 m per metre x 10 m = 25 m deposited; allowing 5% loss, electrode used = 25/0.95 = 26.32 m; cost = 26.32 x 25 = Nu 657.89.
Power: 6 kWh/m x 10 m = 60 kWh; cost = 60 x 2 = Nu 120.00.
Total cost of welding = 650.00 + 21.67 + 657.89 + 120.00 = Nu 1449.56 (about Nu 1450).
(If the 5% loss is taken as 25 x 1.05 = 26.25 m, the electrode costs Nu 656.25 and the total is Nu 1447.92; if the overhead is charged on the actual 3.33 h only, it is Nu 16.67 - either method shown clearly should be accepted.)"""),
]

C1 = """Case I
Machine design deals with creation of new and better machines and improvement of the existing ones. New and better machines are expected to be more economical in the overall cost of production and operation. Therefore, engineers need to consider numerous factors while designing any machines and mechanical systems. In this context, describe the following in detail."""
C2 = """Case II
Maintenance of plant and equipment is one of the important responsibilities of mechanical engineers working in power plants. If you are appointed as the Head of Maintenance Department of a Hydroelectric Power Plant, how will you address the maintenance to optimise the operation of the plant? Present your proposal on how you will organise and carry out the much needed maintenance functions. You are expected to analyse different types of maintenance and maintenance strategies applicable for hydropower plants and discuss how they will be implemented so that the plant downtime is minimised and power generation is maximised."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. Classification of machine design.", 10,
       [("Adaptive design - existing design adapted with minor changes (most common)", 2.5),
        ("Development (variant) design - existing design developed considerably, new materials/ methods, final product quite different", 2.5),
        ("New (original) design - entirely new machine; needs research, creativity, technical ability", 2.5),
        ("Classification by method: rational, empirical, industrial (production-based) design; also optimum, system, element, computer-aided design", 2.5)],
       """Machine design may be classified by the amount of novelty:
1. Adaptive design - the designer adapts an existing design to a new use with only minor changes (e.g. a larger version of a pump). Most industrial design is of this kind and needs mainly ordinary technical training.
2. Development (variant) design - an existing design is the starting point, but new ideas, materials or manufacturing methods are introduced so that the final product may differ considerably from the original (e.g. a new model of an engine).
3. New (original) design - a completely new machine or mechanism is created, which needs research, creativity, wide technical knowledge and testing (e.g. the first electric vehicle drive unit of its kind).
By the method used, design may be:
- Rational design - based on mathematical formulae of mechanics and strength of materials.
- Empirical design - based on empirical formulae, experience and practice.
- Industrial design - based on the production facilities and methods of a particular industry.
- Optimum design - the best design for a chosen criterion (minimum cost, weight).
- System design (a complete system of several elements) and element design (a single component).
- Computer-aided design - using CAD/ CAE software for modelling, analysis and drawing."""),
    it("2. Different phases of design.", 10,
       [("Recognition of need and definition of the problem/ specifications", 2),
        ("Synthesis/ conceptual design - generating alternative mechanisms and selecting one; preliminary layout", 2),
        ("Analysis of forces, selection of materials, design of elements (size, stresses, deflection), modification", 3),
        ("Detailed drawings (assembly and part drawings, tolerances), production, prototype testing and evaluation, feedback/ iteration", 3)],
       """The design process passes through these phases (with feedback and iteration between them):
1. Recognition of need - a need or problem is identified (from market, users or the organisation).
2. Definition of the problem and specifications - function, performance, size, cost, life, safety, standards and operating conditions are stated.
3. Synthesis (conceptual design) - possible mechanisms and arrangements are generated; the most suitable one is selected and a preliminary layout made.
4. Analysis of forces - forces on each element and the energy transmitted are found.
5. Selection of materials - for each element, considering strength, stiffness, wear, cost, availability.
6. Design of elements - sizes are fixed from stresses, deflection, wear and stability, with a suitable factor of safety and standard sizes.
7. Modification - the design is adjusted for manufacturing, assembly and cost.
8. Detailed drawings - assembly and part drawings with dimensions, tolerances, surface finish and material specifications; bill of materials.
9. Production, prototype testing and evaluation - the prototype is built and tested; results feed back to improve the design before mass production."""),
    it("3. General procedures in machine design.", 10,
       [("Prepare a statement of the problem/ specification; select the possible mechanism and draw a layout (sketch)", 2.5),
        ("Determine the forces acting on each element; select the material for each element", 2.5),
        ("Determine the sizes of elements from stresses, deflection, using standard sizes and factor of safety; modify for manufacture", 2.5),
        ("Make detailed drawings (part and assembly, tolerances, specifications); production and inspection", 2.5)],
       """The general procedure for designing a machine or machine element is:
1. Recognise the need and prepare a complete statement of the problem - purpose, capacity, speed, life, space, cost.
2. Select the possible mechanism(s) that give the desired motion and choose the best; draw a general layout sketch.
3. Analyse the forces - determine the forces acting on each member and the energy transmitted (static, dynamic, impact, fatigue loading).
4. Select the materials best suited to each member (strength, stiffness, wear and corrosion resistance, cost, availability).
5. Determine the size of each member from the permissible stresses (with a factor of safety), deflection, rigidity and wear; take standard sizes where possible.
6. Modify the design to suit manufacturing facilities, assembly, maintenance and cost, using past experience.
7. Prepare detailed drawings of components and the assembly, with dimensions, tolerances, fits, surface finish and a bill of materials.
8. Production and inspection of the component/ machine, followed by testing of a prototype and improvement."""),
    it("4. New and emerging practices in machine design.", 10,
       [("Computer-aided design and engineering - 3D CAD, FEA, CFD, multibody simulation; simulation-driven design, digital twins", 2.5),
        ("Optimisation - topology/ generative design, design for additive manufacturing (3D printing), lightweighting with new materials and composites", 2.5),
        ("Concurrent engineering/ DFM, DFA, DFMA; design for reliability, maintainability, ergonomics; rapid prototyping", 2.5),
        ("Sustainable/ eco-design (life-cycle assessment, recyclability, energy efficiency); mechatronics/ smart machines with sensors and IoT; robust design (Taguchi), PLM", 2.5)],
       """1. Computer-aided design and engineering (CAD/ CAE) - 3D solid modelling, finite element analysis (stress, vibration, fatigue), computational fluid dynamics and multibody dynamics allow virtual testing before building prototypes; simulation-driven design.
2. Digital twins - a virtual model of the machine fed with sensor data to predict performance and maintenance needs.
3. Optimisation, topology and generative design - software finds the lightest, strongest shapes; often combined with additive manufacturing (3D printing), which allows complex parts and rapid prototyping.
4. New materials - composites, high-strength steels, aluminium and titanium alloys, engineering plastics and smart materials for lighter, more efficient machines.
5. Concurrent engineering and design for manufacture and assembly (DFM/ DFA) - design, production, quality and purchase teams work together from the start to cut cost and time to market.
6. Design for reliability, maintainability, safety and ergonomics; robust design (Taguchi methods), FMEA, and quality function deployment.
7. Sustainable (eco) design - life-cycle assessment, energy efficiency, design for disassembly and recycling, low-emission products.
8. Mechatronics and smart machines - sensors, controllers, IoT connectivity and automation built into mechanical systems.
9. Product lifecycle management (PLM) and cloud-based collaboration tools for managing designs and changes."""),
    it("5. Responsibilities of a professional mechanical design engineer.", 10,
       [("Safety of users and the public first - safe designs, factor of safety, codes and standards, risk assessment", 2.5),
        ("Functional, reliable, economical designs - meet specifications, cost, quality; consider manufacturing, maintenance", 2.5),
        ("Ethics and professionalism - honesty, competence, confidentiality, avoid conflicts of interest, accountability, keep records and documentation", 2.5),
        ("Environment and sustainability; legal compliance (product liability, IP); continuous learning; teamwork and communication with clients", 2.5)],
       """A professional mechanical design engineer is responsible for:
1. Safety - protecting the health and safety of users, workers and the public: adequate factors of safety, guards, fail-safe features, risk assessment (FMEA), compliance with codes and standards.
2. Function and quality - designs that meet the specification, perform reliably over their intended life and are fit for purpose.
3. Economy - designs that are economical to produce, operate and maintain; use of standard parts and available manufacturing methods.
4. Environment and sustainability - efficient use of energy and materials, low emissions, recyclability and safe disposal.
5. Legal and contractual compliance - regulations, product liability, intellectual property (patents), contract terms.
6. Professional ethics - honesty and integrity, working only within one's competence, avoiding conflicts of interest, protecting confidential information, reporting hazards, and accepting accountability for one's work.
7. Documentation and communication - clear drawings, calculations, manuals and records; communication with clients, production and maintenance staff; teamwork.
8. Continuous professional development - keeping up with new technology, materials, software and standards, and mentoring junior engineers."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. How will you organise the maintenance department and its functions?", 10,
       [("Organisation structure: head of maintenance; mechanical, electrical, control & instrumentation and civil/ hydro-mechanical sections; planning cell; workshop; stores", 3),
        ("Functions: planning and scheduling, execution (preventive, corrective, overhaul), condition monitoring, spare parts and inventory, records, safety (permit-to-work, lock-out/ tag-out), training", 4),
        ("Tools: computerised maintenance management system (CMMS) - asset register, work orders, history, KPIs; coordination with operations and the grid/ load dispatch", 3)],
       """Organisation: as Head of Maintenance I would set up sections for (1) mechanical maintenance (turbines, governors, valves, cranes, cooling water, compressors), (2) electrical maintenance (generators, excitation, transformers, switchyard, protection), (3) control and instrumentation (SCADA, governors and sensors), and (4) civil and hydro-mechanical works (intake, desilting chambers, gates, penstock, tailrace), supported by a planning and scheduling cell, a well-equipped workshop and a stores/ spares section.
Functions: planning and scheduling of all maintenance; preventive and predictive maintenance; corrective (breakdown) repair; annual and capital overhauls; condition monitoring; spare-parts planning and inventory control; maintenance records and failure analysis; safety management (permit-to-work, lock-out/ tag-out, confined-space entry); and training of technicians.
Systems: a computerised maintenance management system (CMMS) holding the asset register, maintenance schedules, work orders, equipment history, spare-parts stock and key performance indicators (availability, forced outage rate, MTBF, MTTR, backlog). Maintenance outages are agreed in advance with operations and the load dispatch centre so they do not clash with peak generation."""),
    it("2. Analyse the different types of maintenance applicable to a hydropower plant, with examples.", 15,
       [("Breakdown/ corrective maintenance - run to failure; only for non-critical, cheap items; unplanned outages costly", 3),
        ("Preventive (time-based) maintenance - routine inspections, lubrication, filter changes, bearing checks, annual and capital overhauls of units", 3),
        ("Predictive/ condition-based maintenance - vibration, bearing temperature, oil analysis, thermography, partial discharge of generators, air-gap, cavitation/ erosion inspection", 4),
        ("Others: proactive/ design-out (root cause, e.g. hard coating of runners against silt erosion), opportunistic maintenance during low-flow or grid shutdowns, shutdown/ capital maintenance, reliability-centred maintenance", 3),
        ("Benefits and limits of each, linked to hydropower (silt, cavitation, monsoon high flows)", 2)],
       """1. Breakdown (corrective) maintenance - equipment is repaired after it fails. Simple and cheap to plan, but forced outages of a generating unit lose much revenue and may damage other parts; suitable only for non-critical, low-cost items (lighting, small pumps with standby).
2. Preventive (time-based) maintenance - work at fixed intervals: daily/ weekly inspections, lubrication, cleaning of cooling-water strainers and filters, checking guide-vane linkages, shaft seals and bearings, testing of protection relays, and annual and capital (major) overhauls of turbine-generator units. Reduces failures but may replace parts that are still good and needs planned outages.
3. Predictive (condition-based) maintenance - action is decided by monitoring: vibration and shaft-runout monitoring, bearing temperature trends, oil analysis (turbine and transformer oil, dissolved gas analysis), infrared thermography of electrical connections, partial-discharge and insulation tests of generators, air-gap monitoring, efficiency tests, and inspection of runners for cavitation and silt erosion. It prevents failures while using parts to their full life, but needs instruments, data and skilled staff.
4. Proactive/ design-out maintenance - root-cause analysis to remove repeated failures, e.g. hard (tungsten-carbide) coating of runners and guide vanes against sediment erosion, better desilting, improved seals.
5. Shutdown/ opportunistic maintenance - major work done when the plant is shut down anyway (e.g. low river flow in the dry season, or grid shutdowns).
6. Reliability-centred maintenance combines these types, choosing for each item the most suitable one according to its failure modes and consequences.
For hydropower, high sediment loads during the monsoon cause erosion of runners, labyrinths and guide vanes and cavitation adds damage, so condition monitoring plus planned overhauls in the low-flow season give the best result."""),
    it("3. Discuss the maintenance strategies you would adopt for the plant.", 10,
       [("Reliability-centred maintenance (RCM) - criticality ranking of equipment, FMEA, choose task by consequence", 3),
        ("Total productive maintenance (TPM) - operators do autonomous maintenance (cleaning, inspection), OEE/ availability focus, 5S", 2.5),
        ("Risk-based and condition-based strategy, spares strategy (critical spares, spare runner), outsourcing specialised work/ OEM support", 2.5),
        ("Continuous improvement - KPIs, root-cause analysis, maintenance audits, training and documentation", 2)],
       """1. Reliability-centred maintenance (RCM): list all equipment, rank it by criticality (effect of failure on generation, safety and environment), study failure modes and effects (FMEA), and select the right task for each: condition monitoring for turbines, generators, transformers; time-based tasks for wear items; run-to-failure for non-critical items.
2. Condition-based/ predictive strategy for critical items using online monitoring (vibration, temperatures, partial discharge) linked to SCADA and the CMMS, so that work is planned before failure.
3. Total productive maintenance (TPM): operators take part in autonomous maintenance - daily cleaning, inspection, tightening and lubrication - with 5S housekeeping and small-group improvement; maintenance and operations share the goal of high availability.
4. Spares and inventory strategy: critical spares held on site (a spare runner and guide-vane set, bearings, seals, excitation and governor cards, transformer bushings), ABC/ VED analysis and minimum stock levels; agreements with original equipment manufacturers.
5. Outsourcing and partnerships for specialised jobs (runner repair and coating, generator rewinding, NDT), while building in-house skills.
6. Continuous improvement: KPIs (availability, forced outage rate, MTBF, MTTR, cost per MWh), root-cause analysis of every forced outage, regular audits, training and up-to-date manuals."""),
    it("4. How will you implement the maintenance plan so that plant downtime is minimised and power generation is maximised?", 15,
       [("Schedule planned overhauls of units one at a time in the low-flow (dry/ winter) season, never in the high-flow monsoon when water would be spilled", 4),
        ("Prepare in advance: work packages, spares, tools, manpower, contractors; critical path planning to shorten outages; parallel work", 3),
        ("Condition monitoring and quick response to alarms; silt management - desilting, shutting/ limiting units at very high sediment; runner coating and repair", 3),
        ("Spares and skills: critical spares on site, trained multi-skilled staff, OEM support; standby equipment for auxiliaries", 2.5),
        ("Measure and improve: KPIs (availability, forced outages, MTTR), records, root-cause analysis, safety (permits) to avoid accidents that cause outages", 2.5)],
       """1. Annual maintenance calendar matched to river flow: in a run-of-river plant, capital and annual overhauls of each unit are done one unit at a time during the dry, low-flow months when the full plant capacity is not needed, so no water is lost; during the monsoon high-flow months all units are kept available.
2. Careful outage planning: detailed work packages, critical-path scheduling, spares, tools, cranes and contractors arranged beforehand; working in shifts and in parallel to shorten each outage; quality checks and commissioning tests before return to service.
3. Condition monitoring and quick response: online monitoring of vibration, bearing temperatures, oil, generator insulation and transformer gases, with alarm limits, so problems are fixed before they cause forced outages.
4. Sediment management: efficient desilting arrangements and flushing; monitoring of sediment concentration and limiting or stopping units when it is extremely high; hard coating and timely repair of runners, guide vanes and seals to restore efficiency.
5. Critical spares and standby equipment (spare runner, bearings, seals, cooling-water pumps, compressors, battery chargers) and trained, multi-skilled technicians, with support from the equipment makers.
6. Safety: permit-to-work and lock-out/ tag-out systems to protect workers and avoid accidents that lengthen outages.
7. Monitoring results: track availability, forced outage rate, MTBF, MTTR, generation lost and maintenance cost; analyse the root cause of each failure; review and improve the plan each year.
Result: fewer unplanned outages, shorter planned outages in the low-flow season, higher unit efficiency and maximum energy generation."""),
])
PATTERN = STANDARD
