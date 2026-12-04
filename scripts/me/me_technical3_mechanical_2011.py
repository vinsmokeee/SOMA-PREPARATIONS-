"""ME Technical Paper III (Subject Specialisation Paper), Mechanical Engineering, BCSE 2011 - real paper (RCSC PDF with a
text layer; exam held 30 October 2011). Questions were taken from the text layer and checked against the page images; all
10 pages are present (cover + MCQ pages 2-8 + short answers and cases pages 9-10).
Same layout as the 2025 Mechanical Engineering paper (the latest: 30 MCQs, 4 short answers x 5, two 50-mark cases, answer
one), so it is ADDED to the pattern.
Re-layout: short answers have no printed parts (one 5-mark question each). Case 1 (farm-road construction machinery) was
printed as one 50-mark question with two asks; it is split into them: 1. how you would manage the fleet (25), 2. your
strategy to deploy the machines efficiently and reduce downtime (25). Case 2 (Thimphu TechPark) was printed as one 50-mark
question; it is split into its asks: 1. the IT-based industry you would set up and how (20), 2. how it would give
employment to Bhutanese youth (15), 3. how it would contribute to economic development (15).
Figures (cropped from the paper, labels read clearly): MCQ 4 shear stress vs velocity gradient curve A
(/papers/me/tech3-mechanical-2011-fluid-curve.png); MCQ 17 reverse-motion linkage with input, pivot and output
(/papers/me/tech3-mechanical-2011-linkage.png); MCQ 18 motor (80 mm pulley) driving a compressor (200 mm pulley)
(/papers/me/tech3-mechanical-2011-pulley.png).
Repeats (already live for Mechanical Engineering; not loaded again, recorded as 2011 appearances, not padded):
- MCQ 27 (pairs of contact surfaces in a multi-plate clutch, n1 + n2 - 1) = live 2012 MCQ 'In case of a multiple disc
  clutch, if n1 is the number of discs on the driving shaft ...'.
So Part I has 29 MCQs here (24 real + 5 new).
Similar topic kept (not the same question): MCQ 4 (non-Newtonian curve from a figure - the live 2015 MCQ asks which fluid
has shear stress proportional to rate of deformation); MCQ 13 (dew point as the saturation temperature at the vapour
partial pressure - the live 2021 short answer has 'Define dew point temperature' as a 1-mark part; the main session may
treat it as a repeat); MCQ 22 (identify submerged arc welding - the only similar live item is a NEW question, 2021 N4);
MCQ 30 (crankshaft material Al/ Cr/ Fe/ Cu - the live 2012 MCQ asks which alloy steel, nickel-chrome; the main session may
treat it as a repeat); short answer 1 (hydraulic press force on the plunger - the live item is a different hydraulic-press
rod problem); Case 1 (fleet of farm-road machines - the live maintenance case is about a hydropower plant).
Replaced by new MCQs of the same kind (marked new):
- 1 (an ideal fluid is incompressible AND inviscid; the options give 'incompressible' alone and 'compressible and
  non-viscous' - no option is fully right) -> N1 (kinematic viscosity);
- 20 (fullering and swaging are both forging operations - two right options) -> N2 (upsetting);
- 21 (polarity for oxide removal in plasma arc welding of aluminium: DC reverse polarity and AC (variable polarity) are
  both used for cathodic cleaning - two defensible options) -> N3 (AC in TIG welding of aluminium);
- 24 (position of a journal running anticlockwise at high speed - the keyed side could not be confirmed from a textbook;
  the answer depends on the sketch convention) -> N4 (Sommerfeld number);
- 25 (bolt of uniform strength: 'nominal diameter larger than the shank' and 'core diameter equal to the shank diameter'
  are both true) -> N5 (purpose of reducing the shank).
MCQs checked and kept: 8 (pistons of large diesel engines are cooled by lubricating oil - textbook answer); 14 and 16
(Heizer and Render, Operations Management - process strategy 'all the above'; CIM integrates CAD, FMS, inventory control,
warehousing and shipping); 17 (pivot at the middle of the link - equal arms, so equal forces and reversed motion); 18
(N2 = 300 x 80/200 = 120 r/min).
Fixes (typing): MCQ 2 'held in terms of' -> 'expressed in terms of'; MCQ 4 stem re-worded for the figure; MCQ 9
'Logarithmic means' -> 'Logarithmic mean'; MCQ 26 'Twisting moment an axial load' -> 'Twisting moment and axial load';
short answer 1 'ram of 15 cm diameter plunger of 2 cm' -> 'ram of 15 cm diameter and a plunger of 2 cm diameter';
Case 1 'boast' -> 'boost', 'constraint' -> 'constrained'.
Out of date (kept as a scenario): Case 2 - the Thimphu TechPark at Babesa/ Wangchutaba opened in 2012; the case is set as
the 2011 plan.
FLAGGED for a mechanical engineer: MCQ 8 (oil cooling applies to medium and large diesel engines; small ones may be
splash- or air-cooled); short answer 1 (the extra data - stroke 20 cm, 1 m in 20 minutes - are used for the number of
strokes and power as a check; the asked answer is the plunger force, 14.2 kgf); Case 2 (Bhutan-specific IT industry data
and policies are given in general terms).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Mechanical Engineering): BCSE 2011, batch 1"
GROUP_TAG = "mech2011"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "mechanical-engineering"
ADDS_TO_PAPER = True  # 2025 is the latest Mechanical Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2011 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Mechanical Engineering"

IMG = "/papers/me/tech3-mechanical-2011-"
_M = [
    (2, "Atmospheric pressure expressed in terms of water column is", ["7.5 metres", "8.5 metres", "9.81 metres", "10.30 metres"]),
    (3, "For laminar flow through a circular pipe", ["the maximum velocity = 1.5 times the average velocity", "the maximum velocity = 2.0 times the average velocity", "the maximum velocity = 2.5 times the average velocity", "none of the above"]),
    (4, "Figure 1 shows a curve with velocity gradient (du/dy) along the x-axis and viscous shear stress τ along the y-axis. The curve A in Figure 1 corresponds to", ["Ideal fluid", "Newtonian fluid", "Non-Newtonian fluid", "Ideal solid"], "fluid-curve"),
    (5, "If the velocity, pressure, density etc. change at a point with respect to time, the flow is called", ["Uniform", "Compressible", "Unsteady", "Incompressible"]),
    (6, "Supercharging is the process of", ["Supplying the engine with air at a density greater than the density of the surrounding atmosphere", "Providing forced cooling air", "Injecting compressed air to remove the combustion products fully", "Raising the exhaust pressure"]),
    (7, "Hydrostatic stress results in the following", ["Linear strain", "Shear strain", "Both linear and shear strains", "None"]),
    (8, "Pistons of diesel engines are usually cooled by", ["Air", "Water", "Lubricating oil", "Fuel oil"]),
    (9, "For minimum work input in a two-stage compression process, the intermediate pressure is the", ["Arithmetic mean of suction and discharge pressures", "Logarithmic mean of suction and discharge pressures", "Geometric mean of suction and discharge pressures", "Hyperbolic mean of suction and discharge pressures"]),
    (10, "Which one of the following represents an open thermodynamic system?", ["Manual ice cream freezer", "Centrifugal pump", "Pressure cooker", "Bomb calorimeter"]),
    (11, "Isentropic flow is", ["Irreversible adiabatic flow", "Reversible adiabatic flow", "Ideal fluid flow", "Frictionless reversible flow"]),
    (12, "The centre of buoyancy is the", ["Centre of gravity of the body", "Point of intersection of the buoyant force and the gravitational force", "Point of intersection of the buoyant force and the centre line of the body", "Centre of the volume of the displaced fluid"]),
    (13, "In an air-water vapour mixture, the saturation temperature corresponding to the partial pressure of the water vapour is called the", ["Dew point temperature", "Wet bulb temperature", "Dry bulb temperature", "Adiabatic saturation temperature"]),
    (14, "An organization's process strategy", ["will have a long-run impact on efficiency and production", "must meet various constraints, including cost", "is concerned with how resources are transformed into goods and services", "all the above"]),
    (15, "A product-focused process is commonly used to produce", ["high-volume, high-variety products", "low-volume, high-variety products", "high-volume, low-variety products", "low-variety products at either high or low volume"]),
    (16, "Computer-integrated manufacturing (CIM) includes manufacturing systems that have", ["Computer-aided design, a flexible manufacturing system, inventory control, warehousing and shipping integrated", "Transaction processing, management information systems and decision support systems integrated", "Automated guided vehicles, robots and process control", "Robots, automated guided vehicles and transfer equipment"]),
    (17, "Which of the following statements is valid for the linkage shown in Figure 2?", ["Input and output forces are equal; direction of motion the same", "Output force greater than input force; direction of motion reversed", "Input and output forces are equal; direction of motion reversed", "Output force smaller than input force; direction of motion the same"], "linkage"),
    (18, "The air compressor shown in Figure 3 is driven via a pulley system from a motor running at 300 r/min. What is the rotation frequency of the compressor shaft?", ["201 r/min", "120 r/min", "102 r/min", "750 r/min"], "pulley"),
    (19, "A turboprop engine has the following additional feature over the turbojet:", ["Propeller", "Diffuser", "Starting engine", "Turbine and combustion chamber"]),
    (22, "The welding process in which a bare wire is used as the electrode, granular flux is used, and which is characterised by high-speed welding, is known as", ["Shielded arc welding", "Plasma arc welding", "Submerged arc welding", "Gas metal arc welding"]),
    (23, "The break-even point can be lowered by", ["Increasing the fixed costs", "Increasing the variable costs", "Decreasing the slope of the income line", "Reducing the variable cost"]),
    (26, "An axle is a machine part that is subjected to", ["Transverse loads and bending moment", "Twisting moment only", "Twisting moment and axial load", "Bending moment and axial load"]),
    (28, "A wire rope is designated as 6 x 9. The numbers 6 and 9 respectively stand for", ["Rope diameter and the number of wires", "Rope diameter and the number of strands", "Number of strands and the number of wires in each strand", "Number of wires and the number of strands"]),
    (29, "If a rod expands freely due to heating, it will develop", ["Bending stress", "Thermal stress", "No stress", "Compressive stress"]),
    (30, "Which of the following materials is used to make the crankshaft of an automobile engine?", ["Al", "Cr", "Fe", "Cu"]),
]
import json as _json
MCQ = _json.dumps([dict({"n": m[0], "stem": m[1], "opts": m[2]}, **({"image": IMG + m[3] + ".png"} if len(m) > 3 else {})) for m in _M])
KEY = {
    2: ("d", "h = p/(ρg) = 101 325/(1000 x 9.81) ≈ 10.3 m of water."),
    3: ("b", "Laminar (Hagen-Poiseuille) flow has a parabolic profile; the centre-line velocity is twice the mean velocity."),
    4: ("c", "Curve A passes through the origin but is not a straight line (shear stress rises less than in proportion - shear thinning), so the fluid is non-Newtonian; a Newtonian fluid gives a straight line through the origin, an ideal fluid lies on the x-axis."),
    5: ("c", "Flow in which velocity, pressure or density at a point change with time is unsteady; uniform/ non-uniform refers to change with position."),
    6: ("a", "A supercharger (or turbocharger) compresses the intake air so that the charge density is above atmospheric, letting more fuel burn and raising power."),
    7: ("a", "A hydrostatic (equal all-round) stress produces only equal normal (linear) strains and a change of volume; there is no shear stress, hence no shear strain."),
    8: ("c", "Pistons of medium and large diesel engines are cooled by lubricating oil sprayed or circulated under the crown; the cylinder jackets are water-cooled."),
    9: ("c", "Work is minimum when the pressure ratio is equal in both stages: p2 = √(p1 p3), the geometric mean."),
    10: ("b", "In a centrifugal pump both mass (water) and energy cross the boundary - an open system (control volume); a pressure cooker and bomb calorimeter are closed."),
    11: ("b", "Isentropic means constant entropy, which for a process is reversible and adiabatic."),
    12: ("d", "The buoyant force acts through the centroid of the volume of fluid displaced - the centre of buoyancy."),
    13: ("a", "The dew point is the saturation temperature at the partial pressure of the water vapour; cooling the air below it causes condensation."),
    14: ("d", "Process strategy (Heizer and Render) is the approach to transforming resources into goods and services; it must meet constraints such as cost and has a long-run effect on efficiency and flexibility."),
    15: ("c", "Product-focused (continuous/ repetitive) processes suit high volume and low variety; process-focused (job shop) processes suit low volume and high variety."),
    16: ("a", "CIM is a manufacturing system in which CAD, flexible manufacturing systems, inventory control, warehousing and shipping are integrated by computer."),
    17: ("c", "The link is pivoted at its middle, so the input and output arms are equal: forces are equal (mechanical advantage 1) and the output moves opposite to the input - a reverse-motion linkage."),
    18: ("b", "N1 d1 = N2 d2: N2 = 300 x 80/200 = 120 r/min (the larger driven pulley turns more slowly)."),
    19: ("a", "A turboprop is a gas turbine whose turbine drives a propeller through a reduction gearbox; most thrust comes from the propeller."),
    22: ("c", "Submerged arc welding uses a continuously fed bare wire under a blanket of granular flux; it gives high deposition and high welding speed."),
    23: ("d", "BEP = fixed cost/(price - variable cost per unit); reducing the variable cost increases the contribution per unit and lowers the BEP."),
    26: ("a", "An axle supports rotating parts and carries transverse loads, so it is under bending; unlike a shaft it transmits no (or negligible) torque."),
    28: ("c", "Wire ropes are designated by number of strands x number of wires per strand: 6 x 9 = six strands of nine wires each (others: 6 x 19, 6 x 37)."),
    29: ("c", "Thermal stress arises only if expansion is restrained; a rod free to expand develops no stress."),
    30: ("c", "Crankshafts are made of iron-based materials - forged carbon or alloy steel (e.g. nickel-chrome) or nodular cast iron; aluminium and copper are not used, and chromium is only an alloying element."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T)
Q += [
    new_mcq(1, T, "Kinematic viscosity of a fluid is defined as", ["Dynamic viscosity divided by mass density, with SI unit m²/s", "Dynamic viscosity multiplied by mass density, with SI unit Pa·s", "Shear stress divided by velocity, with SI unit N/m", "Mass density divided by dynamic viscosity, with SI unit s/m²"], "a",
            "ν = μ/ρ; SI unit m²/s (1 stokes = 10^-4 m²/s). Dynamic viscosity μ has unit Pa·s (N·s/m²)."),
    new_mcq(2, T, "In forging, the operation of increasing the cross-section of a bar by reducing its length (e.g. to form a bolt head) is called", ["Upsetting", "Drawing down", "Piercing", "Bending"], "a",
            "Upsetting (heading) shortens and thickens the stock; drawing down (fullering) does the opposite - it lengthens and reduces the cross-section."),
    new_mcq(3, T, "In gas tungsten arc (TIG) welding of aluminium, alternating current (AC) is generally preferred because it", ["Gives oxide-cleaning action in the electrode-positive half cycle while keeping the tungsten electrode cooler than DC electrode-positive", "Gives the deepest penetration of all current types", "Needs no shielding gas", "Avoids the need for a high-frequency arc start"], "a",
            "In the electrode-positive half cycle the arc breaks up the tough aluminium oxide (cathodic cleaning); in the electrode-negative half cycle the electrode cools and penetration improves - AC balances both."),
    new_mcq(4, T, "The Sommerfeld number is a dimensionless number used in the design of", ["Hydrodynamic journal bearings", "Helical springs", "Spur gears", "Riveted joints"], "a",
            "S = (r/c)² μN/P combines bearing dimensions, viscosity, speed and unit load; charts of S against eccentricity and friction are used to design hydrodynamic journal bearings."),
    new_mcq(5, T, "In a bolt of uniform strength, the shank is turned down to about the core diameter of the thread (or drilled axially) in order to", ["Make the shank and threaded part equally stressed so the bolt can absorb more shock energy", "Increase the static tensile strength of the bolt", "Make the threads easier to cut", "Reduce the cost of the nut"], "a",
            "Reducing the shank area to that at the thread root makes stress uniform along the length, so more of the bolt stretches elastically and it absorbs greater shock (impact) energy without failure at the thread."),
    saq(1, T, "A hydraulic press has a ram of 15 cm diameter and a plunger of 2 cm diameter. The stroke of the plunger is 20 cm and the weight lifted is 800 kgf. If the distance moved by the weight is 1 metre in 20 minutes, what is the force applied on the plunger? (W = F/a x A, where W = weight lifted, F = force applied on the plunger, a = area of plunger, A = area of ram)",
        [("Areas: a = π/4 x 2² = 3.142 cm²; A = π/4 x 15² = 176.7 cm² (ratio A/a = 225/4 = 56.25)", 1.5),
         ("Pascal's law: F/a = W/A, so F = W x a/A = 800 x 4/225", 1),
         ("F = 14.2 kgf (about 139.5 N)", 1.5),
         ("Check with the other data: ram rises 20 x 4/225 = 0.356 cm per stroke, so 1 m needs about 281 strokes (about 14 strokes per minute); work 800 kgf·m in 20 min - the force answer does not depend on these (friction neglected)", 1)],
        """By Pascal's law the pressure is the same under the plunger and under the ram: F/a = W/A, so F = W x a/A.
Area of plunger a = π/4 x (2)² = 3.142 cm². Area of ram A = π/4 x (15)² = 176.71 cm². A/a = (15/2)² = 56.25.
F = 800 x 3.142/176.71 = 800/56.25 = 14.22 kgf (about 14.22 x 9.81 = 139.5 N).
The other data do not change this force; they give the number of strokes: each 20 cm plunger stroke displaces 20 x 3.142 = 62.8 cm³, which raises the ram by 62.8/176.71 = 0.356 cm. To raise the weight 1 m (100 cm) needs 100/0.356 = about 281 strokes, i.e. about 14 strokes per minute over 20 minutes. Work done = 800 kgf x 1 m = 800 kgf·m, the same as F x total plunger travel = 14.22 x (281 x 0.2 m) ≈ 800 kgf·m (friction neglected)."""),
    saq(2, T, "What are the different classifications of fluids? Briefly define each classification.",
        [("Ideal fluid: incompressible and inviscid (zero viscosity, no shear stress) - imaginary", 1),
         ("Real fluid: has viscosity, offers resistance to shear - all actual fluids", 1),
         ("Newtonian fluid: shear stress directly proportional to rate of shear strain (τ = μ du/dy), constant viscosity - water, air, oils", 1),
         ("Non-Newtonian fluid: shear stress not proportional to rate of shear strain - shear thinning (pseudoplastic, e.g. blood, paint), shear thickening (dilatant, e.g. corn starch suspension)", 1),
         ("Ideal plastic (Bingham) fluid: needs a yield stress before it flows, then stress proportional to rate of strain - e.g. toothpaste, sewage sludge; (also compressible vs incompressible)", 1)],
        """Fluids are classified by their viscous behaviour (the relation between shear stress τ and velocity gradient du/dy):
1. Ideal fluid: a fluid that is incompressible and has no viscosity, so it offers no resistance to shear. It does not exist in reality but simplifies analysis.
2. Real fluid: any actual fluid, which has viscosity and offers resistance to flow; all fluids in practice are real fluids.
3. Newtonian fluid: a real fluid in which shear stress is directly proportional to the rate of shear strain, τ = μ du/dy, with a constant viscosity at a given temperature - for example water, air, petrol and thin oils. Its τ-du/dy graph is a straight line through the origin.
4. Non-Newtonian fluid: a real fluid in which shear stress is not proportional to the rate of shear strain, so its apparent viscosity changes with the rate of shear - shear-thinning (pseudoplastic) fluids such as blood, paint and polymer solutions, and shear-thickening (dilatant) fluids such as a corn-starch and water mixture.
5. Ideal plastic (Bingham) fluid: a substance that does not flow until the shear stress exceeds a yield value, after which shear stress is proportional to the rate of shear strain - for example toothpaste, sewage sludge and drilling mud.
Fluids may also be classed as compressible (gases, density varies with pressure) or incompressible (liquids, density nearly constant)."""),
    saq(3, T, "What is meant by the term fuel? What are its constituents? Write two advantages of gaseous fuel.",
        [("Fuel: a combustible substance which, when burnt in air (oxygen), releases heat energy that can be used economically; solid, liquid or gaseous", 1.5),
         ("Constituents: combustible - carbon, hydrogen, (sulphur); others - oxygen, nitrogen, moisture, ash/ mineral matter (proximate: moisture, volatile matter, fixed carbon, ash)", 1.5),
         ("Two advantages of gaseous fuel (any two): mixes easily with air - complete combustion with little excess air, no smoke or ash; easily controlled and lit, flexible; carried by pipelines; high flame temperature/ efficiency; clean, no storage space for ash", 2)],
        """A fuel is a combustible substance which, when burnt in air or oxygen, releases heat energy that can be used economically for domestic and industrial purposes (heating, power generation, transport). Fuels are solid (coal, wood), liquid (petrol, diesel) or gaseous (natural gas, LPG, producer gas), and natural or manufactured.
Constituents: the combustible elements are carbon and hydrogen (and some sulphur), which release heat when oxidised; a fuel also contains oxygen, nitrogen, moisture and ash (incombustible mineral matter). In proximate analysis a solid fuel is described by moisture, volatile matter, fixed carbon and ash; in ultimate analysis by C, H, O, N, S and ash.
Advantages of gaseous fuels (any two): (1) they mix intimately with air, so combustion is complete with little excess air, giving high efficiency and no smoke, soot or ash; (2) the flame is easily lit, controlled and regulated; (3) they can be conveyed by pipelines without handling; (4) they give high flame temperatures and can be preheated; (5) they are clean and need no ash disposal."""),
    saq(4, T, "Describe the properties of tungsten carbide as a cutting tool material and its applications.",
        [("Nature: cemented carbide - fine tungsten carbide grains bonded with cobalt (6-12%) by powder metallurgy (sintering); often with TiC/ TaC, coated grades (TiN, TiC, Al2O3)", 1),
         ("Properties: very high hardness (about 88-93 HRA) and hot hardness up to about 1000 °C; high wear resistance; high compressive strength and stiffness; cutting speeds 3-5 times HSS; but brittle, low toughness, sensitive to shock/ vibration, costly; cannot be forged - used as brazed or clamped (indexable) tips", 2.5),
         ("Applications: turning, milling, boring and drilling of cast iron, steels, non-ferrous metals and abrasive materials at high speed; mass production/ CNC inserts; dies, wire-drawing dies, rock drill bits, wear parts", 1.5)],
        """Tungsten carbide (cemented carbide) is made by powder metallurgy: fine grains of tungsten carbide (WC) are mixed with a cobalt binder (about 6-12%), pressed and sintered. Titanium and tantalum carbides are added for steel-cutting grades, and many inserts are coated with TiN, TiC or Al2O3.
Properties: (1) very high hardness (about 88-93 HRA) and red/ hot hardness - it keeps its hardness up to about 900-1000 °C; (2) high wear resistance, so the tool life is long; (3) cutting speeds about 3-5 times those of high-speed steel; (4) high compressive strength and high modulus (rigid tool, good finish and accuracy); (5) but it is brittle, with low toughness and transverse rupture strength, so it chips under shock, vibration or interrupted cuts unless the machine is rigid; (6) it cannot be forged or easily ground to shape, so it is used as brazed tips or clamped indexable inserts on steel shanks; (7) it is costlier than HSS. Grades are chosen by ISO classes P (steels), M (stainless) and K (cast iron, non-ferrous).
Applications: high-speed turning, facing, boring, milling and drilling of cast iron, steels, non-ferrous metals and abrasive materials such as plastics and wood composites; throw-away inserts on CNC machines and mass production; also wire-drawing and press dies, rock-drill and mining bits, and wear-resistant parts."""),
]

C1 = """Case 1
Bhutan is an agrarian society depending mostly on agricultural produce. Moreover, due to the geographical location, most of the villages are situated in the most difficult terrain. Although there are ample opportunities for the economic development of the remote villages through agricultural activities, it is constrained by their inaccessibility to the markets where they could sell their agricultural produce. The Royal Government has prioritised the construction of farm roads to provide access and boost the economic development of the villages. Construction machinery plays an important role in the construction of farm roads. Effective management of the fleet of construction machinery is crucial for the construction of farm roads.
You are the Manager and Mechanical Engineer for the construction of farm roads."""
C2 = """Case 2
The Government of Bhutan is developing the Thimphu TechPark (TTP) on 18 acres of land at Wangchutaba. The TTP will promote IT/ ITeS services in the country, including the establishment of a Business Technology Centre and an incubation centre to promote entrepreneurial activity.
You are an enterprising entrepreneur. Decide what type of IT-based industry you would like to set up so that it will not only provide employment opportunities to Bhutanese youth but also contribute towards the economic development of Bhutan."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. How would you manage the fleet of construction machinery for the farm-road works?", 25,
       [("Planning and selection: survey of terrain and work quantities; right type, size and number of machines (excavators/ backhoes, dozers, rollers, tippers, rock breakers, compressors) matched to narrow hilly roads; own vs hire decision; standardise makes/ models for parts and skills", 6),
        ("Organisation: fleet/ equipment cell - fleet manager, mechanics, operators, store keeper; clear roles; central workshop plus mobile/ field service units near sites; trained and certified operators, incentives, safety training", 6),
        ("Records and information: register and history card for every machine (hours, fuel, repairs, cost), daily log books, utilisation and availability reports, GPS/ telematics where possible; cost control - owning and operating cost per hour, budget", 6),
        ("Maintenance system and stores: planned preventive maintenance by hour meter (manufacturer schedules), lubrication charts, inspections; spare parts inventory (ABC analysis, minimum stock, fast-moving parts at site), fuel and lubricant control; replacement policy for old machines; safety and environment (spoil disposal, slope protection)", 7)],
       """Managing the fleet means having the right machines, in good condition, with trained people and good records, at the right site at the right time, at the least cost.
1. Planning and selection: survey each farm road (length, terrain, rock or soil, gradients, water crossings, access) and estimate the quantities of excavation, rock cutting, filling and compaction. Select the right type, size and number of machines for narrow mountain roads - excavators/ backhoe loaders, small dozers, rock breakers and compressors, rollers, tippers, water tankers. Decide what to own and what to hire (from the Government's equipment hiring units or private owners) based on utilisation and cost. Standardise makes and models so that spare parts, tools and operator skills are common.
2. Organisation and people: set up a fleet management cell with a fleet manager, supervisors, mechanics, electricians, store keepers and operators, each with clear duties. Keep a central workshop for major repairs and overhauls, and mobile service vans or site workshops for routine servicing and breakdowns in remote places. Recruit and train certified operators and mechanics, train them in daily checks, correct operation on slopes and safety, and motivate them with incentives linked to machine availability and output.
3. Records and control: give every machine a register and history card recording hour-meter readings, fuel and oil used, servicing, breakdowns, repairs and costs. Operators fill daily log books. Monthly reports show availability, utilisation, fuel consumption and cost per hour or per cubic metre, so that poor machines and operators are identified. Use GPS/ telematics where possible to track location, working hours and idling. Prepare an annual budget for fuel, parts, repairs and replacement.
4. Maintenance and stores: run a planned preventive maintenance programme based on hour-meter readings and the manufacturers' schedules (daily, 250, 500, 1000-hour services), lubrication charts and regular inspections, with condition monitoring (oil analysis, wear checks). Keep a spare parts store controlled by ABC analysis with minimum and reorder levels; stock fast-moving parts (filters, belts, hoses, teeth, cutting edges, tyres) near the sites. Control the issue of fuel and lubricants. Replace machines that have reached their economic life.
5. Safety and environment: safe working on slopes, protection of workers, proper disposal of spoil, and slope protection to avoid landslides that damage both the road and the machines."""),
    it("2. What would be your strategy to deploy the construction machinery efficiently, especially to reduce the downtime of the machines?", 25,
       [("Deployment planning: schedule by season (dry season cutting, avoid monsoon), cluster sites to reduce shifting, sequence works and balance machines (excavator-tipper matching, avoid idle waiting), plan transport on low-beds; utilisation targets", 7),
        ("Preventive and predictive maintenance: daily operator checks, scheduled servicing at site, condition monitoring (oil analysis, vibration, wear), seasonal overhauls in the off season; reliability-centred approach for critical machines", 6),
        ("Fast breakdown response: mobile repair units, critical spares at site, standby/ hired backup machines, agreements with dealers, trained multi-skilled mechanics, communication (phone/ radio), modular component exchange", 6),
        ("Monitoring and continuous improvement: track availability, MTBF, MTTR, downtime causes (Pareto), operator training on correct use, accountability, incentives; review and replace old/ unreliable machines; KPIs reported monthly", 6)],
       """Downtime comes from breakdowns, waiting for parts or mechanics, poor scheduling, bad weather and shifting between sites. My strategy would be:
1. Plan the deployment: prepare a work programme for all farm roads, grouping nearby sites so machines move less and a service team can cover them. Schedule heavy earthwork in the dry season and use the monsoon for maintenance and overhauls. Sequence the work so that machines are balanced - for example enough tippers for each excavator so that neither waits - and avoid sending machines to sites that are not ready (approvals, land, survey). Move machines on low-bed trailers to avoid wear on long drives. Set utilisation targets and reassign idle machines quickly.
2. Prevent breakdowns: make operators do daily checks (oil, coolant, tyres/ tracks, greasing, leaks) recorded in log books; carry out scheduled servicing at the site by hour meter; use condition monitoring - oil analysis, temperature and vibration checks, wear measurement of undercarriage and teeth - to repair before failure; carry out major overhauls in the off season.
3. Repair quickly when a breakdown happens: keep mobile workshop vans with skilled mechanics in each cluster, hold critical and fast-moving spares at site stores, keep exchange units (pumps, starters, hydraulic cylinders) for quick replacement, arrange service agreements with dealers for major repairs, and keep a standby machine or hire arrangement so work does not stop. Good communication (mobile phone/ radio) lets the site report faults immediately.
4. Use the machines correctly: trained, certified operators who do not overload machines or misuse them on steep slopes; avoid unnecessary idling; fix responsibility for each machine with an operator.
5. Measure and improve: record availability, utilisation, mean time between failures (MTBF) and mean time to repair (MTTR), and analyse the causes of downtime (Pareto analysis) each month; act on the main causes - for example a particular part, operator or machine model. Reward crews with high availability. Replace machines whose repair costs and downtime exceed their economic life, and standardise the fleet.
With these measures the fleet's availability can be kept high (for example above 85%), farm roads are completed on time and at lower cost, and villages get access to markets sooner."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. What type of IT-based industry would you set up in the TechPark? Describe it and how you would establish it.", 20,
       [("Clear choice with justification: e.g. software development and IT-enabled services (BPO/ back-office, data entry and digitisation, call centre, animation/ media, app and web development, e-government services) - suits English-speaking educated youth, clean, no heavy transport", 6),
        ("Description: services/ products, target markets (domestic agencies, banks, export to India and others), use of TTP facilities (reliable power, high-speed internet, incubation centre, Business Technology Centre)", 5),
        ("Establishment: business plan, licences (registration, FDI/ partnership if needed), finance (bank loan, own funds, investors), space lease in TTP, hardware/ software, recruitment and training, quality standards (ISO, data security)", 5),
        ("Risks and solutions: skills gap - training; small domestic market - export, partners; connectivity cost/ redundancy; competition - niche (Dzongkha computing, digitisation of records)", 4)],
       """I would set up an IT-enabled services and software development company in the Thimphu TechPark, offering business process outsourcing (back-office work, data entry and digitisation of records, customer support), web and mobile application development, and digital media (graphics and animation).
Why this industry: it suits Bhutan's conditions - it needs educated, English-speaking young people rather than land, raw materials or heavy transport; it is clean and fits the environmental policy; and the TechPark provides what it needs - reliable power, high-speed internet, ready office space, the Business Technology Centre and an incubation centre.
Markets and services: domestic clients (government agencies digitising records and services, banks, insurance, telecoms, hotels) and export clients in India and further away for back-office and software work; also local niche work such as Dzongkha-language software and digital content.
How I would establish it: (1) prepare a business plan with market study, costs and cash flow; (2) register the company and obtain licences (and partner with an established foreign company if useful for clients and know-how); (3) arrange finance - own capital, bank loans and investors; (4) lease space in the TTP and set up computers, servers, software and secure network with a backup link; (5) recruit graduates and train them in the required skills; (6) adopt quality and data-security standards (for example ISO 9001 and ISO 27001) so clients trust us; (7) start with a few clients and grow.
Risks and how to handle them: skills gaps (in-house training and links with colleges), the small domestic market (export and partnerships), connectivity cost and outages (redundant links), and competition from bigger countries (specialise and offer good quality and reliability)."""),
    it("2. How would your industry provide employment opportunities to Bhutanese youth?", 15,
       [("Direct jobs: programmers, designers, data-entry and customer-service staff, IT support, managers - for graduates and class XII leavers; numbers growing with contracts", 5),
        ("Skills and training: induction and on-the-job training, internships for college students, certification, career paths; partnership with colleges/ training institutes", 5),
        ("Indirect jobs and entrepreneurship: suppliers, transport, catering, maintenance; incubation - staff start their own firms; women and youth friendly, clean office work, reduces urban unemployment and brain drain", 5)],
       """1. Direct employment: an IT/ ITeS company is labour-intensive. It would employ software developers, web and graphic designers, data-entry and digitisation operators, customer-service agents, network and IT support staff, quality controllers, accountants and managers. Graduates and also class XII leavers (for data entry and support work) can be employed, and the number grows as contracts increase - from tens of staff to a few hundred.
2. Skills development: every recruit gets induction and on-the-job training, and promising staff are sponsored for certification courses. I would offer internships to students of the colleges of the Royal University of Bhutan and other institutes and work with them on courses that match industry needs. This raises the employability of young people even if they later move elsewhere.
3. Quality jobs: the work is clean, safe office work with clear career paths, suitable for both young men and women, and it keeps educated youth in Bhutan instead of seeking jobs abroad.
4. Indirect jobs and entrepreneurship: the company creates work for suppliers, transport, catering, security and maintenance services; and with the TTP incubation centre, experienced staff can start their own IT firms, creating more jobs."""),
    it("3. How would your industry contribute towards the economic development of Bhutan?", 15,
       [("Diversification: reduces dependence on hydropower and imports; a knowledge-based, green service sector consistent with GNH and environmental policy", 4),
        ("Export earnings and revenue: foreign exchange from IT exports, taxes, rent to TTP; reduces outflow of money for IT services bought abroad", 4),
        ("Productivity and digital economy: e-government, digitised records, better services for banks, businesses, tourism; supports other sectors (agriculture marketing apps, farm-road/ market information)", 4),
        ("Human capital and spill-over: skills, technology transfer, start-ups, attracts investment (FDI), balanced growth, higher incomes and consumption", 3)],
       """1. Diversifying the economy: Bhutan's economy depends heavily on hydropower, construction and imports. A knowledge-based IT industry adds a new, clean service sector that does not harm the environment, in line with Gross National Happiness and the country's environmental commitments.
2. Earnings and revenue: exporting IT and back-office services brings in foreign exchange (including rupees, which Bhutan needs for imports) and earns taxes and rent for the Government; local IT services also replace services that would otherwise be bought from abroad.
3. Productivity of other sectors: the company helps digitise government records and services (e-government), banks, hospitals, schools and businesses, which improves efficiency and service delivery. Applications for agricultural marketing, tourism booking and market information can link remote farmers to markets - supporting the same aim as the farm roads.
4. Human capital and investment: training builds a skilled workforce, foreign partners bring technology and management know-how, successful firms attract foreign direct investment to the TechPark, and staff who start their own firms multiply the effect.
5. Incomes: salaries are spent locally, raising demand for housing, food, transport and other services, which spreads the benefits through the economy."""),
])
for q in Q:
    if q["key"].startswith("C2"):
        q["issues"] = ["Bhutan's IT sector, TechPark facilities and policies given in general terms (the case is the 2011 plan; TTP opened in 2012): expert to confirm."]

PATTERN = STANDARD
