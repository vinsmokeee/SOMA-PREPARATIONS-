"""ME Technical Paper III (Subject Specialisation Paper), Mechanical Engineering, BCSE 2016 - real paper (PDF sent by the
founder), held on 2 October 2016. Same layout as the 2025 Mechanical Engineering paper (the latest: 30 MCQs, 4 short
answers x 5, two 50-mark cases, answer one), so it is ADDED to the pattern.
The automatic parse lost the formula and figure options (MCQs 8, 16, 17, 19, 20, 24, 30); all 30 MCQs were typed again
from the PDF. Tidy-ups: MCQ 23 'thermbligs' -> 'therbligs'; MCQ 21 '4 centigrade' -> '4 °C'; units retyped.
Repeats (already live for Mechanical Engineering; not loaded again, recorded as 2016 appearances, not padded):
- MCQ 1 (specific weight of one litre of liquid weighing 7 N) = live 'The specific weight of one litre of a liquid ...'.
- MCQ 5 (gravitational force inversely proportional to the square of the distance ... if the bodies are) = live 'The
  force of gravitation between two bodies ...'.
- MCQ 13 (MTTR stands for) = live 'In maintenance engineering, MTTR stands for'.
- MCQ 29 (supersaturated solid solution of carbon in ferrite, hardest form of steel) = live 'A supersaturated solid
  solution of carbon in ferrite ...'.
- Case 2 main ask 'describe the different phases of the engineering design process (with a flow chart)' = live
  Mechanical 2018 Case I Q2 'Different phases of design' - left out; the case's other guiding questions are kept (below).
So Part I has 26 MCQs here (22 real + 4 new).
Replaced by new MCQs (marked new):
- 4 (ratio of load factor to capacity factor = installed capacity/ maximum demand: textbooks name this differently -
  'reserve factor' in some, while 'plant use factor' is usually defined as energy generated/ (capacity x hours in
  operation); the intended key could not be confirmed);
- 6 (soap bubble 3 mm, 18 N/m²: a bubble has two surfaces, so sigma = dp x d/8 = 0.00675 N/m, which is not an option;
  the key 0.0135 N/m only fits a single-surface droplet - no correct option as printed);
- 9 (power screws convert 'rotary motion into translational motion' (a) and 'angular motion into translational
  motion' (d) - both defensible);
- 17 (logic gates as figures: option a is drawn as an AND gate followed by a buffer triangle with no inversion bubble,
  which gives 1, so the intended NAND answer is not what is drawn - flawed).
Similar topics kept (not the same question): MCQ 10 (numeric punching force; a live MCQ asks the formula), MCQ 14 (high
specific speed Francis = mixed flow; a live MCQ asks which turbine has the highest specific speed), MCQ 20 (Carnot
refrigerator COP formula; a live MCQ is numeric, 305 K/ 260 K), MCQ 30 (range of reliability; live MCQs compute
reliability from failures).
Re-layout: Section B printed no marks. Case 1 (six bullets) is set as six questions: 8 + 8 + 10 + 12 + 6 + 6 = 50.
Case 2 (one essay with six guiding questions; the 'phases/ what happens next' part dropped as a repeat) is set as four
questions: what the design process is and how it begins 12, idea generation ('blank sheet of paper?') 12, factors that
control design decisions 14, how the process ends 12 = 50. Short answers keep the printed part marks (2.5 + 2.5;
2 + 2 + 1; 4 + 1; 5).
Figure from the paper: short answer 1 (plate 60 mm x 10 mm with a 12 mm hole; stepped shaft D = 50 mm, d = 25 mm,
r = 5 mm; 12 kN tension) - public/papers/me/tech3-mechanical-2016-stress-concentration.png (both sketches, labels read
clearly). The Annexure 1 stress-concentration tables are typed into the stem (Table 1 in full; the rows of Table 2 for
D/d = 1.20, 1.50 and 2.00).
Facts checked on the web (founder rule, 1 Dec 2026): Alternative Renewable Energy Policy 2013 (Bhutan) -
https://policy.asiapacificenergy.org/sites/default/files/Alternative%20Renewable%20Energy%20Policy%202013.pdf ; Waste
Prevention and Management Act of Bhutan 2009 - https://leap.unep.org/en/countries/bt/national-legislation/waste-prevention-and-management-act-bhutan-2009 ;
National Environment Protection Act 2007 - https://lpr.adb.org/resource/national-environmental-protection-act-2007-bhutan .
FLAGGED for a Mechanical Engineering expert: Case 1 model answers describe Bhutan's situation and the work of mechanical
engineers in general terms (as of 2016 and now); figures and current programmes should be checked before publishing.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1"
GROUP_TAG = "mech2016"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "mechanical-engineering"
ADDS_TO_PAPER = True  # 2025 is the latest Mechanical Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Mechanical Engineering"
IMG = "/papers/me/tech3-mechanical-2016-"

MCQ = r"""[
{"n": 1, "stem": "The specific weight of one litre of a liquid weighing 7 Newton is", "opts": ["700 N", "700 N/m³", "7000 N/m³", "7000 N"]},
{"n": 2, "stem": "_____________ is the technology that deals with the generation, control and transmission of power using pressurized fluids.", "opts": ["Fluid power", "Pressurized power", "Compressive load", "Fluctuating load"]},
{"n": 3, "stem": "High variety and low volume is one of the characteristics of", "opts": ["Job-Shop Production System", "Batch Production System", "Mass Production System", "Continuous Production System"]},
{"n": 4, "stem": "The ratio of load factor to the capacity factor is called", "opts": ["Demand factor", "Reserve factor", "Diversity factor", "Plant use factor"]},
{"n": 5, "stem": "The gravitational force between two bodies will be inversely proportional to the square of the distance between their centres of masses if the two are", "opts": ["of constant densities.", "of the same shape and size.", "spherical.", "of any shape."]},
{"n": 6, "stem": "If the pressure difference between the inside and outside of a soap bubble of 3 mm diameter is 18 N/m², the surface tension is", "opts": ["0.0135 N/m", "0.135 N/m", "1.35 N/m", "13.5 N/m"]},
{"n": 7, "stem": "______________ is a technique used to obtain a solution to complex problems by discretizing a given physical or mathematical problem into smaller fundamental parts called elements.", "opts": ["Finite Element Analysis", "Final Element Analysis", "Parametric Analysis", "All the above"]},
{"n": 8, "stem": "In worm gearing, the axial thrust on the worm, W_A, is given by (W_T is the tangential force acting on the worm, λ is the lead angle and φ is the pressure angle)", "opts": ["W_A = W_T / tan φ", "W_A = W_T / tan λ", "W_A = W_T × tan λ", "W_A = W_T × tan φ"]},
{"n": 9, "stem": "Power screws are used to convert", "opts": ["rotary motion into translational motion.", "translational motion into rotary motion.", "translational to angular motion.", "angular motion into translational motion."]},
{"n": 10, "stem": "The force required to punch a circular blank of ϕ60 mm (d) in a plate of 5 mm thick (t), taking the ultimate shear stress of the plate as 3500 kgf/cm², is", "opts": ["32,987 kgf", "329.87 kgf", "32.987 kgf", "3298.70 kgf"]},
{"n": 11, "stem": "Manometric head of a centrifugal pump is given by", "opts": ["Static head + losses", "Static head", "Static head + losses + exit kinetic head", "Static head + exit kinetic head"]},
{"n": 12, "stem": "In sheet metal bending process, the metal movement that causes a decrease in the bend angle due to elastic stresses remaining in the bend area after release of bending pressure is called", "opts": ["Springback", "Angular reduction", "Release angle", "Bend repulsion"]},
{"n": 13, "stem": "In plant and equipment maintenance, MTTR stands for", "opts": ["Minimum Time To Repair", "Maximum Time To Repair", "Medium Time To Repair", "Mean Time To Repair"]},
{"n": 14, "stem": "A high specific speed Francis turbine is a", "opts": ["Tangential flow turbine", "Radial flow turbine", "Axial flow turbine", "Mixed flow turbine"]},
{"n": 15, "stem": "Which of the following statements is true for a tyre specified as 225/75R16?", "opts": ["Diameter of the tyre is 225 mm", "Diameter of the tyre rim is 225 mm", "Diameter of the tyre rim is 16 inches", "The sizes of tyre bolts are M16."]},
{"n": 16, "stem": "A particle of mass m is projected with a velocity V at an angle of 45° with the horizontal. The magnitude of the angular momentum of the particle about the point of projection when the particle is at its maximum height h is", "opts": ["mV³/(4√(2g))", "mV³/(4g√2)", "mV³/(g√2)", "mV³/(g√(2g))"]},
{"n": 17, "stem": "Which of the following logic gates produce 0 as the output when both inputs are 1?", "opts": ["AND gate followed by a buffer (drawn)", "AND gate (drawn)", "OR gate (drawn)", "None of the above"]},
{"n": 18, "stem": "The ISO standard pertaining to symbols used to describe fluid power components and their function is", "opts": ["ISO 1216", "ISO 1217", "ISO 1218", "ISO 1219"]},
{"n": 19, "stem": "The maximum bending moment in a simply supported beam of length L with a concentrated load W at the midpoint is given by", "opts": ["WL", "WL/2", "WL/4", "WL/8"]},
{"n": 20, "stem": "The C.O.P. of a Carnot refrigerator is equal to (T₁ and T₂ are the high and low temperatures of the refrigeration cycle)", "opts": ["T₁/(T₁ − T₂)", "T₂/(T₁ − T₂)", "(T₁ − T₂)/T₂", "(T₁ − T₂)/T₁"]},
{"n": 21, "stem": "Specific gravity of water at 4 °C is", "opts": ["0.915", "0.999", "1.000", "0.998"]},
{"n": 22, "stem": "Slenderness ratio is the ratio of", "opts": ["maximum size of a column to minimum size of column.", "width of column to depth of column.", "effective length of column to least radius of gyration of the column.", "effective length of column to width of column."]},
{"n": 23, "stem": "The total number of therbligs currently used for motion study is", "opts": ["3", "6", "9", "18"]},
{"n": 24, "stem": "Dimensional specific speed for hydraulic turbines is (N = speed, P = power, H = head)", "opts": ["P√N / H^(5/4)", "N√P / H^(5/4)", "P√H / N^(5/4)", "N√H / P^(5/4)"]},
{"n": 25, "stem": "Abrasive sticks made of aluminium oxide abrasive are often called", "opts": ["Arkansas stones", "India oilstones", "Natural abrasives", "Standard abrasives"]},
{"n": 26, "stem": "The surface finish factor for a mirror polished material is", "opts": ["0.25", "0.50", "0.75", "1"]},
{"n": 27, "stem": "Following are the advantages of 2-stroke engines over 4-stroke engines, EXCEPT:", "opts": ["Simple in construction", "Better power to weight ratio", "Can work in any orientation", "More fuel efficient"]},
{"n": 28, "stem": "Machining centres are classified according to the", "opts": ["Spindle configuration", "Machining speed", "Size of the machine", "Number of tools in the magazine"]},
{"n": 29, "stem": "___________ is a supersaturated solid solution of carbon in ferrite and is the hardest and strongest form of steel.", "opts": ["Pearlite", "Austenite", "Martensite", "Bainite"]},
{"n": 30, "stem": "The values of reliability (R) fall within the range of:", "opts": ["0 < R < 1", "0 ≤ R ≤ 1", "0 < R ≤ 1", "0 ≤ R < 1"]}
]"""

KEY = {
    2: ("a", "Fluid power is the technology of generating, controlling and transmitting power with pressurised fluids - hydraulics (liquids) and pneumatics (gases)."),
    3: ("a", "A job shop makes many different products in small quantities (high variety, low volume) on general-purpose machines; mass and continuous production are low variety, high volume."),
    7: ("a", "Finite element analysis divides (discretises) a body or problem into small elements connected at nodes and solves the equations for each element together."),
    8: ("b", "Neglecting friction, the worm's tangential force and axial thrust are related by the lead angle: W_T = W_A tan λ, so W_A = W_T/ tan λ (the axial thrust on the worm equals the tangential force on the wheel)."),
    10: ("a", "F = π d t τ = π x 6 cm x 0.5 cm x 3500 kgf/cm² = 32,987 kgf."),
    11: ("c", "Manometric head = static (suction + delivery) head + friction and other losses in the pipes + kinetic head of the water leaving the delivery pipe (Vd²/2g)."),
    12: ("a", "Springback is the partial elastic recovery of the bent metal after the load is released, which opens out the bend; it is allowed for by overbending."),
    14: ("d", "A Francis turbine is a reaction turbine; low specific speed runners are nearly radial, high specific speed runners are mixed flow (water enters radially and leaves axially)."),
    15: ("c", "225/75R16: section width 225 mm, aspect ratio 75% (sidewall height/ width), R = radial construction, 16 = rim diameter in inches."),
    16: ("b", "At maximum height the velocity is horizontal, V cos 45° = V/√2, and h = V² sin²45°/2g = V²/4g. L = m (V/√2) h = mV³/(4g√2)."),
    18: ("d", "ISO 1219 (Fluid power systems and components - graphical symbols and circuit diagrams) sets the symbols for hydraulic and pneumatic components."),
    19: ("c", "Each reaction is W/2; the moment at mid-span is (W/2)(L/2) = WL/4."),
    20: ("b", "COP of a Carnot refrigerator = heat removed at T₂/ work = T₂/(T₁ − T₂)."),
    21: ("c", "Water has its maximum density, 1000 kg/m³, at 4 °C, and is the reference for specific gravity, so its specific gravity there is 1.000."),
    22: ("c", "Slenderness ratio = effective length/ least radius of gyration (l_e/ k_min); it decides whether a column fails by crushing or by buckling."),
    23: ("d", "Gilbreth's elemental motions (therbligs) are usually given as 18 (17 by the Gilbreths, with 'find' added later)."),
    24: ("b", "Specific speed of a turbine Ns = N√P/ H^(5/4) (N in rpm, P in kW or hp, H in m) - the speed of a geometrically similar turbine giving unit power under unit head."),
    25: ("b", "India oilstones are made of aluminium oxide; Arkansas stones are natural (novaculite) stones."),
    26: ("d", "A mirror-polished specimen is the reference for the fatigue (endurance) limit, so its surface finish factor is 1; ground, machined and forged surfaces have lower factors."),
    27: ("d", "Two-stroke engines are simpler, lighter and work in any position, but they are less fuel efficient (part of the fresh charge escapes during scavenging)."),
    28: ("a", "Machining centres are classified by the spindle configuration (orientation): horizontal, vertical and universal machining centres."),
    30: ("b", "Reliability is a probability, so 0 ≤ R ≤ 1."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "In a power station, the ratio of the average load to the maximum demand over a given period is called the", ["load factor", "demand factor", "diversity factor", "utilisation factor"], "a",
            "Load factor = average load/ maximum demand over the period; demand factor = maximum demand/ connected load; diversity factor = sum of individual maximum demands/ maximum demand of the system."),
    new_mcq(2, T, "Water rises in a clean glass tube of 2 mm diameter (contact angle 0°, surface tension 0.073 N/m, density 1000 kg/m³, g = 9.81 m/s²). The capillary rise is about", ["14.9 mm", "7.4 mm", "29.8 mm", "1.49 mm"], "a",
            "h = 4σ cos θ/(ρ g d) = 4 x 0.073 x 1/(1000 x 9.81 x 0.002) = 0.0149 m ≈ 14.9 mm."),
    new_mcq(3, T, "A power screw is self-locking when (φ = friction angle, α = helix angle of the thread)", ["φ > α", "φ < α", "φ = 0", "α = 90°"], "a",
            "The load cannot lower itself (the screw does not overhaul) when the friction angle is greater than the helix angle: tan φ > tan α, i.e. μ > tan α."),
    new_mcq(4, T, "Which two-input logic gate gives an output of 0 only when both inputs are 1?", ["NAND", "NOR", "AND", "XOR"], "a",
            "NAND = NOT(A AND B): the output is 1 for 00, 01 and 10 and 0 only for 11. NOR gives 1 only for 00; XOR gives 0 for both 00 and 11."),
    saq(1, T, """Determine the maximum stress induced in the following cases, considering the stress concentrations (see the figure). Use the theoretical stress concentration factor tables below (Annexure 1 of the paper).
Table 1 - plate with a hole of diameter d (plate width b, thickness t) in tension, net area A = (b − d)t:
d/b: 0.05, 0.10, 0.15, 0.20, 0.25, 0.30, 0.35, 0.40, 0.45, 0.50, 0.55
Kt: 2.83, 2.69, 2.59, 2.50, 2.43, 2.37, 2.32, 2.26, 2.22, 2.17, 2.13
Table 2 - stepped shaft with a shoulder fillet of radius r in tension, A = (π/4)d² (Kt for r/d = 0.08, 0.10, 0.12, 0.16, 0.18, 0.20, 0.22, 0.24, 0.28, 0.30):
D/d = 1.20: 1.82, 1.68, 1.62, 1.51, 1.47, 1.44, 1.41, 1.38, 1.35, 1.34
D/d = 1.50: 2.03, 1.84, 1.80, 1.66, 1.60, 1.56, 1.53, 1.50, 1.46, 1.44
D/d = 2.00: 2.14, 1.94, 1.89, 1.74, 1.68, 1.64, 1.59, 1.56, 1.50, 1.47
a) A rectangular plate of 60 mm x 10 mm with a hole of ϕ12 mm, subjected to a tensile load of 12 kN. (2.5 marks)
b) A stepped shaft (D = 50 mm, d = 25 mm, fillet radius r = 5 mm) carrying a tensile load of 12 kN. (2.5 marks)""",
        [("a) d/b = 12/60 = 0.20 → Kt = 2.50; net area A = (60 − 12) x 10 = 480 mm²", 1),
         ("a) Nominal stress = 12,000/480 = 25 N/mm²; maximum stress = 2.50 x 25 = 62.5 N/mm² (MPa)", 1.5),
         ("b) D/d = 50/25 = 2.0, r/d = 5/25 = 0.20 → Kt = 1.64; A = π/4 x 25² = 490.9 mm²", 1),
         ("b) Nominal stress = 12,000/490.9 = 24.45 N/mm²; maximum stress = 1.64 x 24.45 ≈ 40.1 N/mm² (MPa)", 1.5)],
        """a) Plate with a hole: b = 60 mm, t = 10 mm, d = 12 mm.
d/b = 12/60 = 0.20, so from Table 1, Kt = 2.50.
Net area at the hole A = (b − d) t = (60 − 12) x 10 = 480 mm².
Nominal stress σ_nom = P/A = 12,000/480 = 25 N/mm².
Maximum stress σ_max = Kt x σ_nom = 2.50 x 25 = 62.5 N/mm² (62.5 MPa), at the edge of the hole.
b) Stepped shaft: D = 50 mm, d = 25 mm, r = 5 mm.
D/d = 50/25 = 2.0 and r/d = 5/25 = 0.20, so from Table 2, Kt = 1.64.
Area of the smaller section A = (π/4) x 25² = 490.9 mm².
Nominal stress σ_nom = 12,000/490.9 = 24.45 N/mm².
Maximum stress σ_max = 1.64 x 24.45 = 40.1 N/mm² (about 40 MPa), at the root of the fillet.""",
        image=IMG + "stress-concentration.png"),
    saq(2, T, """Answer the following on gaskets.
a) What is a gasket? State its function. (2 marks)
b) State two important properties a gasket must possess for its effectiveness. (2 marks)
c) Mention two non-metallic base materials of a gasket. (1 mark)""",
        [("a) A gasket is a deformable sealing element placed between two stationary mating surfaces (e.g. flanges, cylinder head and block) and compressed by bolts", 1),
         ("a) Function: fills the surface irregularities and prevents leakage of fluid/ gas (and entry of dirt) at the joint under pressure and temperature", 1),
         ("b) Any two: compressibility/ conformability; resilience (recovery); chemical resistance to the fluid; temperature resistance; resistance to creep/ stress relaxation; strength against blow-out", 2),
         ("c) Any two: rubber/ elastomers (neoprene, nitrile, EPDM), cork, compressed (non-asbestos) fibre, PTFE, flexible graphite, paper/ cellulose, felt (asbestos in older gaskets)", 1)],
        """a) A gasket is a sealing element made of a deformable material that is placed between two stationary mating surfaces, such as pipe flanges or the cylinder head and engine block, and squeezed by the bolts. Its function is to fill the small irregularities and gaps between the surfaces and so make a leak-proof joint - preventing leakage of liquids or gases (and entry of dirt or moisture) under the working pressure and temperature, while allowing the joint to be opened for maintenance.
b) Important properties (any two):
1. Compressibility and conformability - it must flow into the surface roughness under the bolt load.
2. Resilience (recovery) - it must spring back to keep the seal when the joint moves with pressure or temperature changes.
3. Resistance to creep and stress relaxation, so the bolt load is not lost over time.
4. Chemical compatibility with the fluid and resistance to the working temperature.
5. Enough strength to resist blow-out by the internal pressure.
c) Non-metallic base materials (any two): natural and synthetic rubbers (neoprene, nitrile, EPDM, silicone), cork, compressed non-asbestos fibre sheet, PTFE (Teflon), flexible graphite, paper/ cellulose fibre and felt. (Asbestos was used in older gaskets but is now banned in many countries.)"""),
    saq(3, T, """Answer the following on Operations Research.
a) What are the different phases of Operations Research? (4 marks)
b) State the Operations Research technique used for solving problems concerning allocation of limited resources. (1 mark)""",
        [("a) Formulating the problem (objectives, decision variables, constraints) after observing the system", 1),
         ("a) Constructing a mathematical model of the system", 1),
         ("a) Deriving a solution from the model and testing/ validating the model and solution", 1),
         ("a) Establishing controls over the solution and implementing it (judgement, research and action phases)", 1),
         ("b) Linear programming (LP)", 1)],
        """a) An Operations Research study passes through these phases:
1. Formulation of the problem (judgement phase) - study the system, decide the objective, the decision variables, the constraints and the alternatives.
2. Construction of a model (research phase) - express the problem as a mathematical (or simulation) model relating the objective to the variables and constraints; collect the data.
3. Deriving the solution - solve the model by a suitable technique (e.g. simplex method) to find the optimal or best solution; carry out sensitivity analysis.
4. Testing (validation) of the model and solution - check that the model predicts the real system's behaviour, using past data.
5. Establishing controls over the solution - decide how to update the solution when parameters change.
6. Implementation (action phase) - put the solution into practice with the people who will use it, and review the results.
(The phases are also grouped as the judgement phase, the research phase and the action phase.)
b) Linear programming (LP) is used for allocating limited resources (men, machines, materials, money) among competing activities to maximise profit or minimise cost; transportation and assignment models are special cases of it."""),
    saq(4, T, """Calculate the energy generation cost per kWh for a power plant having the following details:
Installed capacity: 210 MW
Capital cost per kW installed: Nu 18,000
Interest and depreciation: 12%
Annual load factor: 60%
Annual capacity factor: 54%
Annual recurrent cost: Nu 200 million
Consumption of energy by power plant auxiliaries: 6% (5 marks)""",
        [("Capital cost = 210,000 kW x Nu 18,000 = Nu 3,780 million; interest and depreciation 12% = Nu 453.6 million per year", 1.5),
         ("Total annual cost = 453.6 + 200 = Nu 653.6 million", 0.5),
         ("Energy generated = 210,000 kW x 0.54 x 8760 h = 993.38 million kWh (capacity factor used; load factor only gives maximum demand = 189 MW)", 1.5),
         ("Net energy after 6% auxiliaries = 0.94 x 993.38 = 933.78 million kWh; cost = 653.6/933.78 ≈ Nu 0.70 per kWh (Nu 0.66 per kWh generated, before auxiliaries)", 1.5)],
        """Capital cost = 210 MW x 1000 x Nu 18,000 per kW = Nu 3,780 million.
Annual fixed charges (interest and depreciation at 12%) = 0.12 x 3,780 = Nu 453.6 million.
Annual recurrent (operation and maintenance) cost = Nu 200 million.
Total annual cost = 453.6 + 200 = Nu 653.6 million.
Energy generated per year = installed capacity x capacity factor x 8760 h = 210,000 x 0.54 x 8760 = 993,384,000 kWh (993.38 million kWh).
(The load factor is not needed for the energy: it gives the maximum demand = average load/ load factor = 0.54 x 210/0.60 = 189 MW.)
Energy used by auxiliaries = 6%, so net energy sent out = 0.94 x 993.38 = 933.78 million kWh.
Generation cost per kWh (on energy sent out) = 653.6 x 10⁶/ 933.78 x 10⁶ = Nu 0.70 per kWh.
(On gross generation it would be 653.6/993.38 = Nu 0.66 per kWh; the cost per unit sold is the usual answer.)"""),
]

C1 = """Case 1
The Global Summit on the Future of Mechanical Engineering organised by ASME in 2008 agreed on the 2028 Vision for Mechanical Engineering: "Mechanical engineering will develop engineering solutions that foster a cleaner, healthier, safer and sustainable world".
While Bhutan may not have been party to formulating this objective, it is highly relevant to our national development goal, and it is worth considering as the vision of the mechanical engineering fraternity in Bhutan. In this context, what can you do as a new mechanical engineer to achieve this objective in the context of Bhutan? Answer the following as parts of your proposal."""
C2 = """Case 2
Mechanical engineers play a very important role in the design and manufacture of products. Mechanical engineering design involves all the disciplines of mechanical engineering. Answer the following on the engineering design process commonly adopted by mechanical engineers."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. Where does Bhutan stand in terms of achieving this objective (a cleaner, healthier, safer and sustainable world)?", 8,
       [("Strengths: clean hydropower is the main source of electricity and the largest export; constitutional 60% minimum forest cover; pledge (2009) to remain carbon neutral; Gross National Happiness with environmental conservation as a pillar", 3),
        ("Gaps: rising imports of fossil fuel and vehicles; urban air pollution and congestion in towns; industrial emissions (ferro-alloy, cement); growing solid and e-waste; old, inefficient machinery and boilers", 3),
        ("Safety and health gaps: road accidents, workplace accidents in construction/ industry, limited occupational safety practice and maintenance culture; dependence on imported technology and skills", 2)],
       """Bhutan is in a good position on 'cleaner' and 'sustainable', but has gaps on 'healthier' and 'safer':
Strengths
1. Almost all electricity comes from renewable hydropower, and surplus power is exported, so electricity is nearly carbon-free.
2. The Constitution requires at least 60% of the land to remain under forest for all time, and in 2009 Bhutan pledged to remain carbon neutral; its forests absorb more carbon dioxide than the country emits.
3. Development is guided by Gross National Happiness, in which environmental conservation is one of the four pillars, and environmental laws and clearances are in place.
Gaps and pressures
1. Transport runs almost entirely on imported diesel and petrol; the number of vehicles is growing fast, with congestion and air pollution in towns such as Thimphu and Phuentsholing.
2. Energy-intensive industries (ferro-alloys, cement, steel) and the use of fuelwood and diesel boilers/ generators produce emissions and dust.
3. Solid waste, scrap vehicles and e-waste are growing, with limited recycling facilities.
4. Safety: road accidents, accidents in construction, workshops and industries, and weak maintenance of plant and machinery; occupational safety and health practice is still developing.
5. The country depends on imported machines, spare parts and expertise; local manufacturing and research capacity in mechanical engineering is small.
(Figures change from year to year; the answer should use current data where known.)"""),
    it("2. What have mechanical engineers done in Bhutan so far towards this objective?", 8,
       [("Hydropower: erection, operation and maintenance of turbines, generators' mechanical systems, gates and valves in the hydropower plants", 2.5),
        ("Industry and services: operation/ maintenance of plants (cement, ferro-alloy, other manufacturing), vehicle workshops, construction equipment and fleet management, building services (HVAC, plumbing, fire safety)", 2.5),
        ("Energy efficiency and renewables: improved cook-stoves, biogas, solar water heaters, micro-hydro, energy audits; vehicle emission testing; training in technical institutes", 3)],
       """Mechanical engineers in Bhutan have mainly contributed in these areas:
1. Hydropower - installation, operation and maintenance of turbines, governors, inlet valves, gates, cranes, cooling and drainage systems in the hydropower plants; repair of silt-eroded runners; this gives the country clean electricity.
2. Industries - operation and maintenance of plant and machinery in cement, ferro-alloy, steel, food and other industries; work on boilers, compressors, dust collectors and pollution control equipment.
3. Transport and equipment - design and supervision of vehicle workshops, maintenance of public and government fleets, heavy construction equipment, and vehicle inspection and emission testing.
4. Buildings and infrastructure - heating, ventilation and air-conditioning, plumbing, fire-fighting and lift systems in hospitals and public buildings.
5. Renewable energy and energy efficiency - improved (fuel-efficient) cook-stoves, biogas plants, solar water heaters and micro-hydro schemes in rural areas, and energy audits of buildings and industries.
6. Education and training - teaching in engineering colleges and technical training institutes, and building local skills.
(The expert should add current examples; the answer is judged on relevant, accurate examples.)"""),
    it("3. Review the existing legislation and policies relevant to this objective.", 10,
       [("Constitution (2008) Article 5 - environment, 60% forest cover; Gross National Happiness and five-year plans with environment/ climate goals", 2),
        ("Environmental laws: National Environment Protection Act 2007, Environmental Assessment Act 2000 (environmental clearance of projects), Waste Prevention and Management Act 2009 and its regulations, Water Act 2011", 3),
        ("Energy policies: Alternative Renewable Energy Policy 2013 (solar, wind, biomass, small hydro, waste to energy), hydropower policy, energy efficiency initiatives", 2.5),
        ("Safety/ transport: Road Safety and Transport Act 1999 (vehicle fitness, emission limits), Labour and Employment Act 2007 (occupational health and safety); strengths and gaps (enforcement, standards, incentives)", 2.5)],
       """1. The Constitution of the Kingdom of Bhutan (2008), Article 5 - every Bhutanese is a trustee of the environment, and at least 60% forest cover must be kept for all time. Gross National Happiness and the five-year plans include environmental conservation and climate goals; Bhutan's 2009 pledge to remain carbon neutral.
2. National Environment Protection Act 2007 - sets up the National Environment Commission as the authority to protect the environment and regulate sustainable development; pollution standards.
3. Environmental Assessment Act 2000 and regulations - projects (industries, hydropower, roads) need environmental clearance and must control emissions, effluents and noise.
4. Waste Prevention and Management Act 2009 (with regulations) - reduce waste at source, segregation, reuse and recycling; responsibilities for industrial, medical and e-waste.
5. Water Act 2011 - protection of water resources and control of pollution.
6. Alternative Renewable Energy Policy 2013 - promotes solar, wind, bio-energy, geothermal, small hydro and waste-to-energy, with fiscal incentives, to diversify energy supply beyond large hydropower.
7. Road Safety and Transport Act 1999 and its regulations - vehicle registration, fitness and emission testing, road safety.
8. Labour and Employment Act 2007 and its regulations - occupational health and safety duties of employers in workplaces.
9. Economic development and fiscal policies - tax incentives for clean technologies and electric vehicles.
Review: the framework is strong on paper, but gaps remain - weak enforcement and monitoring, few national standards for machinery, energy efficiency and emissions, limited incentives for local clean-technology manufacturing, and few trained inspectors. Mechanical engineers can help by drafting standards and supporting enforcement."""),
    it("4. What will you do as a new mechanical engineer to achieve this objective in Bhutan? Give your proposal.", 12,
       [("Cleaner: promote energy efficiency (audits, efficient motors, boilers, heat recovery) and renewable/ electric options - electric vehicles and charging, electric cooking and heating in place of fuelwood/ LPG, solar thermal", 3),
        ("Cleaner/ sustainable: better maintenance of vehicles and machinery to cut emissions; recycling and waste management (scrap vehicles, e-waste, waste to energy); design for local materials and repair", 3),
        ("Safer and healthier: safety in design, risk assessment, guarding, lock-out/ tag-out, pressure vessel and lift inspection, road-worthiness testing; dust and fume control, ergonomics", 3),
        ("Capacity and partnership: train technicians and operators, work with government agencies, industries and colleges, develop standards, pilot projects with measurable targets and monitoring", 3)],
       """My proposal, linked to the four parts of the vision:
Cleaner
1. Carry out energy audits in buildings and industries; replace inefficient motors, pumps, fans and boilers; recover waste heat; use variable-speed drives.
2. Promote the use of Bhutan's own clean electricity in place of fossil fuels: electric vehicles and charging infrastructure, electric cooking and heat pumps for space heating in place of fuelwood, kerosene and LPG.
3. Improve maintenance and inspection of vehicles and machinery so they burn fuel cleanly; support emission testing.
Healthier
4. Reduce indoor air pollution by promoting clean cook-stoves and electric heating; install dust collectors and fume extraction in industries and workshops; reduce noise.
Safer
5. Apply safety in design and operation: risk assessment, machine guarding, lock-out/ tag-out, regular inspection of boilers, pressure vessels, cranes and lifts, and use of personal protective equipment; promote road safety through vehicle fitness checks.
Sustainable
6. Promote reuse and recycling: scrap-vehicle and metal recycling, e-waste handling, waste-to-energy and composting machinery; design products that use local materials and are easy to repair.
7. Support local manufacturing and repair (agricultural machinery, small hydro and solar equipment) to create jobs and reduce imports.
Capacity
8. Train technicians, operators and drivers; mentor students; share knowledge through a professional body of Bhutanese mechanical engineers.
9. Work with government agencies, industries, colleges and development partners on pilot projects with clear targets (energy saved, emissions cut, accidents reduced), and monitor and report the results."""),
    it("5. What resources will be required to carry out your proposal?", 6,
       [("Human resources: trained engineers, technicians, inspectors; training and capacity building", 2),
        ("Financial resources: government budget, incentives, loans, development partners/ climate funds, private investment", 2),
        ("Technical/ physical: testing and audit equipment, workshops and laboratories, data and information systems, standards, policy and institutional support", 2)],
       """1. Human resources - qualified mechanical engineers and technicians, energy auditors, safety inspectors and trainers; training programmes and study visits.
2. Financial resources - government budget, tax and duty incentives, low-interest loans, support from development partners and climate funds, public-private partnership and private investment.
3. Equipment and facilities - energy audit instruments (power analysers, flue-gas analysers, thermal cameras), emission and vehicle testing equipment, workshops, laboratories, charging stations and demonstration units.
4. Information - baseline data on energy use, emissions, accidents and waste; a monitoring system to measure progress.
5. Institutional support - policies, standards and regulations; cooperation among ministries, local governments, industries, colleges and communities; awareness programmes."""),
    it("6. What challenges do you expect, and how would you address them?", 6,
       [("Funding and high initial cost of clean technologies; small market and dependence on imports", 2),
        ("Shortage of skilled people, weak enforcement of standards and limited data; rugged terrain and scattered settlements", 2),
        ("Resistance to change/ low awareness; with ways to overcome (incentives, phased pilots, training, awareness, partnerships)", 2)],
       """1. Funding - clean technologies (electric vehicles, efficient equipment) have high initial costs; address with incentives, phased projects and development-partner and climate finance.
2. Small market and dependence on imports - machines, spare parts and expertise come from abroad; address by standardising equipment, building local repair capacity and regional cooperation.
3. Shortage of skilled manpower - few specialised engineers and technicians; address with training, on-the-job learning and retention incentives.
4. Weak enforcement, standards and data - laws exist but monitoring is limited; help develop standards, inspection systems and databases.
5. Geography and climate - rugged terrain, scattered settlements, cold winters and lower winter hydropower output make supply and services harder; plan for local solutions and diversified renewable energy.
6. Attitude and awareness - resistance to change and low awareness of safety and efficiency; address through demonstrations, awareness campaigns and showing cost savings."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. What is the engineering design process, and how does it begin?", 12,
       [("Definition: a systematic, iterative decision-making process of turning a need into a product/ system that meets requirements, using science, mathematics and engineering", 3),
        ("It begins with recognition of a need (market, customer, problem, failure, opportunity)", 3),
        ("Definition of the problem: clear statement of objectives, functions, performance, constraints (cost, size, weight, safety, standards, environment), specifications", 4),
        ("Information gathering: existing designs, patents, standards, customer requirements, literature", 2)],
       """The engineering design process is a systematic, creative and iterative decision-making process by which engineers turn a need into a product, machine or system that performs the required function, is safe and reliable, can be manufactured economically and satisfies the customer. It uses basic science, mathematics, engineering knowledge and experience, and it repeats steps (feedback) until a satisfactory solution is found.
How it begins
1. Recognition of a need - a customer request, a market opportunity, a problem or failure with an existing product, a new technology or a regulation creates the need. The need is often vague at first ('we need a better way to lift loads at site').
2. Definition of the problem - the need is turned into a clear problem statement and a design specification: the functions the product must perform, performance targets (capacity, speed, efficiency, life), constraints (cost, size, weight, materials, standards, safety, environment, manufacturing facilities) and the quantity required.
3. Gathering information - study of existing products, catalogues, patents, standards, codes and technical literature, and talking with users, so that the designer understands the problem fully before generating solutions."""),
    it("2. Does the engineer simply sit down at a desk with a blank sheet of paper and jot down ideas? Explain how design ideas (concepts) are generated and selected.", 12,
       [("No - ideas come after the problem is defined and information gathered; design is systematic, often teamwork", 2),
        ("Creative methods: brainstorming, functional decomposition and morphological chart, analogy/ biomimicry, TRIZ, sketching, study of existing products/ patents", 4),
        ("Several alternative concepts are developed (synthesis)", 2),
        ("Evaluation and selection: feasibility, decision (weighted) matrix/ Pugh chart against the specification, cost, manufacturability; best concept chosen", 4)],
       """No. Design does not start from a blank sheet. Ideas are generated only after the need, the problem statement and the specifications are clear and information has been collected, and today it is usually teamwork involving designers, production, marketing and the customer.
Generating ideas (conceptual design / synthesis)
1. Functional decomposition - the overall function is broken into sub-functions (e.g. 'store energy', 'transmit torque').
2. Creative techniques - brainstorming, sketching, analogies (including nature/ biomimicry), TRIZ, morphological charts combining solutions for each sub-function, and study of existing products, patents and competitors.
3. Several alternative concepts are developed, each described by sketches and rough calculations.
Evaluating and selecting
4. Each concept is checked for technical feasibility, safety, cost, manufacturability, maintainability and environmental impact.
5. Concepts are compared using a decision (weighted) matrix or Pugh chart against the requirements; the best concept is chosen, sometimes combining good features of others.
The chosen concept then goes forward to detailed engineering, with feedback to earlier steps if problems are found."""),
    it("3. What factors influence or control the decisions that have to be made during design?", 14,
       [("Function and performance requirements; strength, stiffness, wear, reliability and life; safety and factor of safety", 3),
        ("Materials (properties, availability, cost) and manufacturing processes/ facilities; standardisation and use of standard parts", 3),
        ("Cost and economics; quantity to be produced; time to market", 2),
        ("Ergonomics, aesthetics, ease of operation, assembly, maintenance and repair", 2),
        ("Codes, standards and legal requirements; environmental impact, sustainability, energy use; customer needs, market and company policy", 4)],
       """Decisions in design are controlled by:
1. Function and performance - the product must do the required job (capacity, speed, accuracy, efficiency).
2. Strength, stiffness and failure modes - stresses, deflection, buckling, fatigue, wear and corrosion; a suitable factor of safety.
3. Safety and reliability - the safety of users and the public, reliability and service life.
4. Materials - mechanical properties, weight, availability and cost of the materials.
5. Manufacturing - available processes and facilities, tolerances and surface finish, ease of assembly (design for manufacture and assembly).
6. Cost and quantity - initial and life-cycle cost, production volume, time to market and competition.
7. Standardisation - use of standard sizes and bought-out standard parts (bearings, fasteners) to cut cost.
8. Ergonomics and aesthetics - comfort and convenience of operators, controls, appearance.
9. Maintenance and repair - accessibility, interchangeability, spares.
10. Codes, standards and laws - design codes, safety regulations, product liability.
11. Environment and sustainability - energy consumption, emissions, noise, recyclability and disposal.
12. Customer needs and company policy - requirements of the client, marketing considerations and the organisation's resources.
These factors often conflict (e.g. strength against weight and cost), so the designer has to make trade-offs, often using optimisation and judgement."""),
    it("4. Finally, how does the design process end?", 12,
       [("Detailed design: final drawings (part and assembly), tolerances, materials, bill of materials, specifications", 3),
        ("Prototype building and testing; evaluation against the specification; modification (iteration)", 3),
        ("Communication of the design: design report, drawings and documents for production; production planning; approval", 3),
        ("Product goes into manufacture and use; feedback from users for improvement - design continues through the product life cycle (maintenance, disposal/ recycling)", 3)],
       """The design process ends when the design is fully specified, proven and handed over for manufacture:
1. Detailed design - every part is fully defined: dimensions, tolerances, fits, surface finish, materials and heat treatment; assembly drawings; bill of materials; calculations checked.
2. Prototype and testing - a prototype or computer model is built and tested to check performance, strength, safety and reliability against the specification; any faults lead to modifications (going back to earlier steps).
3. Communication - the final design is presented to management or the client in a design report with drawings, specifications, cost estimates and test results, and approved.
4. Release for production - drawings and documents go to production planning, purchase and quality control; tooling is made and manufacture starts; operating and maintenance manuals are prepared.
5. Feedback - information from manufacturing, customers and service is fed back to improve the product or the next design; in a wider sense the designer also considers the product's whole life cycle, up to maintenance and recycling or disposal.
So the process ends with a documented, tested design that can be made and used, but it remains open to improvement through feedback."""),
])
PATTERN = STANDARD
