"""ME Technical Paper III (Subject Specialisation Paper), Mechanical Engineering, BCSE 2010 - real paper (RCSC PDF of
SCANNED pages, no text layer; exam held 24 November 2010). Every question, option and value was typed from the page
images (rendered at 200 dpi, figures at 300 dpi). All 12 pages are present (cover + MCQ pages 2-10 + short answers page
11 + cases page 12; the cover says '1-8 to 8-8' but the pages are numbered 1 of 12 to 12 of 12).
Same layout as the 2025 Mechanical Engineering paper (the latest: 30 MCQs, 4 short answers x 5, two 50-mark cases, answer
one), so it is ADDED to the pattern.
Re-layout: short answers have no printed parts (one 5-mark question each). Case 1 (fuel-wood red bricks) was printed as
one 50-mark question with three asks; it is split into them: 1. construction materials to produce in place of red bricks
(20), 2. how to involve the local population and reduce unemployment (15), 3. how to encourage local builders to use the
materials (15). Case 2 (10 000 MW hydropower and receding glaciers) was printed as one 50-mark question with two asks; it
is split into: 1. how to sustain future development (25), 2. internal energy security without hydropower (25).
Figures (cropped from the paper): MCQ 15 regulator with flow meter (/papers/me/tech3-mechanical-2010-regulator.png);
MCQ 17 three thread profiles (A) square, (B) trapezoidal, (C) V (/papers/me/tech3-mechanical-2010-threads.png); MCQ 20
disc milling cutter with keyed bore (/papers/me/tech3-mechanical-2010-milling-cutter.png); MCQ 21 air cylinder,
'Diameter = 50 mm', 'Air pressure = 1.2 N/mm²' (/papers/me/tech3-mechanical-2010-cylinder.png); MCQ 26 PV cycle
A-P-B-Q with pressures P and 3P and volumes V and 3V (/papers/me/tech3-mechanical-2010-pv-cycle.png). Labels are blurred
in the scan: '50 mm' is confirmed by option d (60 mm would give 3393 N, not an option); the '3P' and 'P' axis labels
are smudged but the corner letters and option values fit only 3P/P.
Repeats: none found against the live Mechanical Engineering stems (checked with t3check.py, exact and near).
Replaced by new MCQs of the same kind (marked new):
- 1 (composition of bronze: options are Cu + Fe/ steel/ Zn/ Ag; bronze is copper + tin, copper + zinc is brass - no
  right option) -> N1 (composition of brass);
- 2 (carbon in pig iron: options 0.5-1, 1-1.5, 2-3, 4.5-6%; textbooks give about 3.5-4.5% (up to about 5%) - no option
  fits) -> N2 (carbon range of cast iron);
- 14 (which is a synthetic composite: brass, high-carbon steel, nylon, stainless steel - none is a composite) -> N3
  (glass-fibre reinforced plastic);
- 19 (tensile stress acts 'perpendicular to a surface' and 'against the lengthening of an object' are both defensible)
  -> N4 (shear stress acts parallel to the surface);
- 28 (stem says the volume is REDUCED from V1 to V2, but the figure and options are for an expansion (V2 > V1); for a
  compression the work done by the gas is negative and the intended key 'maximum in the isobaric process' fails) ->
  N5 (the same comparison for an expansion, without the figure).
MCQ 24 had five options: (e) 0.09 kg (wrong) is dropped; the key (b) 0.002 kg is kept.
MCQs checked and kept: 5, 6, 7, 9, 11, 12, 13 (Heizer and Render, Operations Management - an assembly line is a
repetitive process; a flow diagram shows movement of material or people; service productivity: separation,
self-service, automation, scheduling; process control; AGVs only move material; environmentally sound products can still
be profitable); 15 (regulator with a flow-tube flow meter for the shielding-gas cylinder; MAGS = metal active gas
shielded welding); 17 (square, Acme (trapezoidal), ISO metric V); 20 (side-and-face cutter: disc cutter with teeth on the
periphery and sides, keyed arbor bore); 21 (F = 1.2 x π/4 x 50² = 2356.19 N); 24 (wax 18 g, displaced water 20 g, nails
2 g); 25 (v2 = 0.5 m/s, p2 = 2 x 10^4 + 1875 ≈ 2.2 x 10^4 Pa); 26 (clockwise cycle, net work by the gas +4PV, so work
done on the gas -4PV); 29 (I ∝ A², 1.5² = 2.25, increase 125%).
Fixes (typing): MCQ 4 'a electrical' -> 'an electrical'; MCQ 15 'fig. 1' -> 'the figure'; MCQ 17 'course' -> 'coarse'
(options a, c); MCQ 18 'MIGS' -> 'MIG'; MCQ 16 '........ are products' -> 'Which of the following are products'; MCQ 30 'Due point' -> 'Dew point'; short answer 4 'three example' ->
'three examples'.
Out of date (corrected and kept as a scenario): Case 2 says 'ten thousand Megawatt of hydro power energy by 2010'; the
Government's target (set with India in 2008) was 10 000 MW by 2020, so the case says 2020 and is set as the 2010 plan.
The target was not met (sources: Dialogue Earth, 'Why Bhutan failed its hydropower goal',
https://dialogue.earth/en/energy/bhutan-failed-hydropower-goal-and-geopolitics-of-energy/ ; Scientific American, 'Can Big
Dams Prove Sustainable?', https://www.scientificamerican.com/article/can-big-dams-prove-sustainable/).
FLAGGED for a mechanical engineer: MCQ 5 (Heizer's 'repetitive process' is the textbook key; 'product focused' is close
in other books); MCQ 15 (the term 'MAGS machine' is the paper's); Case 1 (Bhutan building-material industries and
policies given in general terms); Case 2 (energy figures given in general terms).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1"
GROUP_TAG = "mech2010"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "mechanical-engineering"
ADDS_TO_PAPER = True  # 2025 is the latest Mechanical Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Mechanical Engineering"

IMG = "/papers/me/tech3-mechanical-2010-"
_M = [
    (3, "Water is available at 10 m height. What is the pressure available? (g = 9.81 m/s²)", ["9.81 N/m²", "98.1 N/m²", "9810 N/m²", "98100 N/m²"]),
    (4, "The power consumed by an electrical device is 1000 W at 250 V. What is the resistance of the device?", ["60 Ω", "250000 Ω", "4 Ω", "62.5 Ω"]),
    (5, "An assembly line is an example of a", ["Product-focused process", "Customised process", "Repetitive process", "Specialised process"]),
    (6, "A drawing of the movement of material or people is a", ["Process chart", "Service blueprint", "Process map", "Flow diagram"]),
    (7, "Strategies for improving productivity in services are", ["High interaction, mass customisation, service factory and just-in-time", "Lean production, strategy-driven investments, automation and process focus", "Separation, self-service, automation and scheduling", "Reduce inventory, reduce waste, reduce inspection and just-in-time"]),
    (8, "Which one of the following is the purpose of lubrication?", ["To reduce friction", "To reduce wear", "To prevent corrosion", "All the above"]),
    (9, "The use of information technology to monitor and control a physical process is known as", ["Process control", "Computer-aided design", "Information numeric control", "Numeric control"]),
    (10, "'Automatic placement and withdrawal of parts and products into and from designated places in a warehouse' describes", ["AGV", "CAD/CAM", "CIM", "ASRS"]),
    (11, "Which one of the following technologies is used only for material handling, not actual production or assembly?", ["Robots", "CNC", "CAD", "AGVs"]),
    (12, "Making environmentally sound products through efficient processes", ["is known as lean manufacturing", "can still be profitable", "is unprofitable, as long as recyclable materials prices are soft", "is easier for repetitive processes than for product-focused processes"]),
    (13, "Examples of the impact of technology on services include", ["Supermarket scanners", "Debit cards", "Electronic hotel key/ lock systems", "All of the above"]),
    (15, "Identify the type of equipment shown in the figure.", ["Wire feed of MAGS machine", "Regulator and flow meter of MAGS machine", "Gun of MAGS machine", "Power supply of MAGS machine"], "regulator"),
    (16, "Which of the following are products made from polyvinyl chloride (PVC)?", ["Electrical insulation and wiring harnesses", "Connecting rods", "Bolt cutter", "Bicycle frame"]),
    (17, "Identify the types of screw threads shown in the figure, (A), (B) and (C) (p = pitch).", ["Super coarse; fine; coarse", "Square; ACME; ISO metric", "Coarse; fine; super coarse", "ACME; ISO metric; square"], "threads"),
    (18, "What is the main function of the inert gas used in MIG welding?", ["Makes cleaning of the weld easy", "Keeps contaminants out and prevents oxidation in the weld", "Reduces heat and stress in the weld", "Reduces grain growth"]),
    (20, "Identify the type of milling cutter shown in the figure.", ["Slot drill", "End mill", "Side-and-face cutter", "Shell end mill"], "milling-cutter"),
    (21, "What force is produced by the piston shown in the figure if the air pressure is 1.2 N/mm²? (Hint: 1 N/mm² = 1 MPa)", ["2738.49 N", "5632.87 N", "3265.91 N", "2356.19 N"], "cylinder"),
    (22, "In any hydropower plant, the energy conversion takes place in a sequence of", ["Mechanical energy - kinetic energy - potential energy - electrical energy", "Potential energy - mechanical energy - electrical energy - kinetic energy", "Potential energy - kinetic energy - mechanical energy - electrical energy", "Electrical energy - potential energy - mechanical energy - kinetic energy"]),
    (23, "Octane number refers to the quality of which fuel?", ["Diesel fuel", "Kerosene fuel", "Coal fuel", "Petrol/ gasoline fuel"]),
    (24, "A sphere of wax (density 900 kg/m³) has a volume of 20 cm³. Iron nails are pierced into it so that it just gets submerged in water. If the volume of the iron nails is negligible compared to the volume of the sphere of wax, what is the mass of the iron nails in the sphere?", ["0.001 kg", "0.002 kg", "0.01 kg", "0.02 kg"]),
    (25, "Water is flowing steadily through two horizontal pipes of radii 3 cm and 6 cm connected in series. The speed of water in the first pipe is 2 m/s and the pressure of water in it is 2 x 10⁴ pascal. The pressure of water in the second pipe will be nearly", ["2 x 10⁴ pascal", "2.2 x 10⁴ pascal", "2.4 x 10⁴ pascal", "2.6 x 10⁴ pascal"]),
    (26, "In the cyclic process on an ideal gas shown in the PV diagram, what is the net work done on the gas during the cycle?", ["2PV", "4PV", "-2PV", "-4PV"], "pv-cycle"),
    (27, "A sample of gas (assumed to be ideal) is adiabatically compressed to have its volume reduced to 20% of its initial volume. If the internal energy of the gas is increased by 200 J, the work done on the gas must be", ["40 J", "100 J", "200 J", "400 J"]),
    (29, "When the amplitude of a wave is increased by 50%, its intensity will be increased by", ["50%", "100%", "125%", "150%"]),
    (30, "The ratio of the actual partial pressure of the water vapour in a space to the saturation pressure of pure water at the same temperature is", ["Humidity ratio", "Relative humidity", "Dew point temperature ratio", "Absolute humidity ratio"]),
]
import json as _json
MCQ = _json.dumps([dict({"n": m[0], "stem": m[1], "opts": m[2]}, **({"image": IMG + m[3] + ".png"} if len(m) > 3 else {})) for m in _M])
KEY = {
    3: ("d", "p = ρgh = 1000 x 9.81 x 10 = 98 100 N/m² (about 1 bar)."),
    4: ("d", "P = V²/R, so R = V²/P = 250²/1000 = 62.5 Ω."),
    5: ("c", "In Heizer and Render's four process strategies, the classic assembly line (modules assembled in sequence, e.g. cars, appliances) is the repetitive process; product focus is continuous high-volume, low-variety production such as steel, glass or paper."),
    6: ("d", "A flow diagram is a drawing used to analyse the movement of people or material; a process chart uses symbols to record the steps, a service blueprint maps a service and its customer interactions."),
    7: ("c", "Heizer and Render list separation, self-service, postponement, focus, modules, automation, scheduling and training as ways to improve service productivity."),
    8: ("d", "A lubricant separates surfaces to reduce friction and wear, and also carries away heat, keeps out dirt and protects against corrosion."),
    9: ("a", "Process control is the use of information technology (sensors, computers, controllers) to monitor and control a physical process, e.g. temperature or flow in a plant."),
    10: ("d", "An automated storage and retrieval system (ASRS) automatically places parts and products into, and takes them out of, designated places in a warehouse."),
    11: ("d", "Automated guided vehicles only move material (electronically guided carts); robots, CNC machines and CAD are used in production or design."),
    12: ("b", "Efficient, environmentally sound processes cut waste, energy and material costs, so green products can still be profitable."),
    13: ("d", "Scanners, debit cards and electronic hotel key systems are all examples of technology improving service operations."),
    15: ("b", "The figure shows a cylinder pressure regulator with a contents gauge and a graduated flow tube (flow meter) that sets the shielding-gas flow to the welding gun."),
    16: ("a", "PVC is a good, cheap electrical insulator used for cable insulation, wiring harnesses and conduit; connecting rods, bolt cutters and bicycle frames are metal parts."),
    17: ("b", "(A) has a rectangular profile - square thread; (B) a trapezoidal profile with flat crest and root - Acme thread (29°); (C) a V profile - ISO metric thread (60°)."),
    18: ("b", "The shielding gas in MIG welding protects the arc and molten pool from oxygen and nitrogen of the air, preventing oxidation and porosity."),
    20: ("c", "The figure shows a disc cutter with teeth on the periphery and sides and a keyed bore for an arbor - a side-and-face cutter; slot drills and end mills are shank cutters."),
    21: ("d", "F = p x A = 1.2 N/mm² x π/4 x 50² mm² = 1.2 x 1963.5 = 2356.19 N."),
    22: ("c", "Water stored at height (potential energy) flows through the penstock and gains velocity (kinetic energy), turns the turbine (mechanical energy) and the generator produces electrical energy."),
    23: ("d", "Octane number measures the anti-knock quality of petrol (spark-ignition fuel); diesel quality is given by the cetane number."),
    24: ("b", "Wax mass = 900 x 20 x 10^-6 = 0.018 kg; fully submerged it displaces 20 x 10^-6 m³ of water = 0.020 kg. Floating just submerged: total mass = 0.020 kg, so the nails weigh 0.002 kg."),
    25: ("b", "Continuity: v2 = v1 (r1/r2)² = 2 x 1/4 = 0.5 m/s. Bernoulli: p2 = p1 + ½ρ(v1² - v2²) = 2 x 10⁴ + 500 x (4 - 0.25) = 21 875 Pa ≈ 2.2 x 10⁴ Pa."),
    26: ("d", "The cycle A(V, 3P) - P(3V, 3P) - B(3V, P) - Q(V, P) - A is clockwise, so the net work done BY the gas is the enclosed area 2V x 2P = 4PV; the work done ON the gas is -4PV."),
    27: ("c", "Adiabatic: Q = 0, so by the first law ΔU = work done on the gas = 200 J."),
    29: ("c", "Intensity ∝ amplitude²: (1.5)² = 2.25 times the original, an increase of 125%."),
    30: ("b", "Relative humidity φ = pv/psat at the same temperature; the humidity ratio is the mass of vapour per kg of dry air."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T)
Q += [
    new_mcq(1, T, "Brass is an alloy of", ["Copper and zinc", "Copper and tin", "Copper and nickel", "Copper and aluminium"], "a",
            "Brass is copper with zinc (typically 10-40% Zn); bronze is copper with tin; copper-nickel is cupronickel; copper-aluminium is aluminium bronze."),
    new_mcq(2, T, "Cast iron is an iron-carbon alloy whose carbon content is generally in the range of", ["2 to 4.5%", "0.008 to 0.3%", "0.3 to 0.8%", "0.8 to 1.5%"], "a",
            "Iron with more than about 2% carbon is cast iron (commercially about 2-4.5%); steels contain up to about 2% carbon (most below 1.5%)."),
    new_mcq(3, T, "Which one of the following engineering materials is a synthetic composite?", ["Glass-fibre reinforced plastic (GFRP)", "Brass", "Nylon", "Stainless steel"], "a",
            "GFRP is a man-made composite - glass fibres (reinforcement) in a polymer matrix; brass and stainless steel are alloys, and nylon is a single polymer."),
    new_mcq(4, T, "Shear stress is the stress that acts", ["Parallel (tangential) to the surface on which it acts", "Perpendicular to the surface, pulling it apart", "Perpendicular to the surface, pushing it together", "Equally in all directions, as in a fluid at rest"], "a",
            "Shear stress τ = F/A acts tangentially to the area; tensile and compressive stresses are normal (perpendicular) stresses; equal all-round pressure is hydrostatic stress."),
    new_mcq(5, T, "An ideal gas expands from volume V1 to V2 by three different processes starting from the same state: isobaric, isothermal and adiabatic. The work done by the gas is", ["Maximum in the isobaric process", "Maximum in the isothermal process", "Maximum in the adiabatic process", "The same in all three processes"], "a",
            "On a p-V diagram from the same starting point, the isobaric line stays highest, the isothermal falls below it and the adiabatic (steeper) falls lowest; work = area under the curve, so isobaric > isothermal > adiabatic."),
    saq(1, T, "A water storage tank has a square hole of side 2 cm at its bottom. A plumber, unaware of the hole, admits water into the tank at a constant rate of √2 litre per second. Up to what height can water remain in the tank? (g = 10 m/s²)",
        [("Steady level when outflow through the hole equals inflow: a√(2gh) = Q (Torricelli's theorem, ideal orifice)", 1.5),
         ("a = 0.02 x 0.02 = 4 x 10^-4 m²; Q = √2 x 10^-3 m³/s", 1),
         ("√(2gh) = √2 x 10^-3/(4 x 10^-4) = 3.54 m/s, so 2gh = 12.5", 1),
         ("h = 12.5/20 = 0.625 m (62.5 cm)", 1.5)],
        """The level rises until the outflow through the hole equals the inflow; after that the height stays constant.
Velocity of efflux (Torricelli): v = √(2gh). Outflow Q = a v = a√(2gh).
Area of hole a = 2 cm x 2 cm = 4 cm² = 4 x 10^-4 m². Inflow Q = √2 litre/s = √2 x 10^-3 m³/s.
√(2gh) = Q/a = √2 x 10^-3 / 4 x 10^-4 = 3.536 m/s, so 2gh = 12.5 m²/s² and h = 12.5/(2 x 10) = 0.625 m.
The water can remain at a height of 62.5 cm (ideal orifice; with a discharge coefficient Cd < 1 the level would be higher)."""),
    saq(2, T, "A bubble rises from the bottom of a lake to the surface, and its radius doubles at the surface. The atmospheric pressure is equal to that of a column of water of height H. Show how you can calculate the depth 'h' of the lake using Boyle's law.",
        [("Pressure at the bottom p1 = ρg(H + h); at the surface p2 = ρgH (temperature assumed constant)", 1.5),
         ("Volumes: V2 = (4/3)π(2r)³ = 8 V1", 1),
         ("Boyle's law p1V1 = p2V2: ρg(H + h)V1 = ρgH x 8V1", 1.5),
         ("H + h = 8H, so h = 7H", 1)],
        """Assume the temperature of the air in the bubble stays constant (Boyle's law: pV = constant) and neglect surface tension.
At the bottom of the lake (depth h): pressure p1 = atmospheric + water column = ρgH + ρgh = ρg(H + h); volume V1 = (4/3)πr³.
At the surface: pressure p2 = ρgH; radius 2r, so volume V2 = (4/3)π(2r)³ = 8V1.
Boyle's law: p1V1 = p2V2 → ρg(H + h)V1 = ρgH x 8V1 → H + h = 8H → h = 7H.
So the lake is seven times the height of the water column equal to atmospheric pressure (about 7 x 10.3 = 72 m)."""),
    saq(3, T, "What is biofuel? Explain two types of biofuel that are used in modern vehicles.",
        [("Biofuel: liquid or gaseous fuel made from biomass (plants, crops, organic wastes, algae) - renewable, close to carbon-neutral", 1),
         ("Bioethanol: made by fermenting sugar/ starch (sugarcane, maize) or cellulose; blended with petrol (E10, E20, E85 in flex-fuel vehicles); high octane", 2),
         ("Biodiesel: fatty acid methyl esters made by transesterification of vegetable oils (jatropha, rapeseed, palm), animal fats or used cooking oil with methanol; used in diesel engines pure (B100) or blended (B5, B20); (biogas/ CNG-type biomethane also acceptable)", 2)],
        """A biofuel is a fuel produced from biomass - recently living organic matter such as crops, wood, agricultural and food wastes, animal fats or algae - rather than from fossil deposits. It is renewable and, because the CO2 released on burning was absorbed by the plants while growing, its net carbon emission is lower than that of petrol or diesel.
1. Bioethanol: ethyl alcohol made by fermenting the sugars in sugarcane, maize, wheat or (second generation) cellulose from crop residues, followed by distillation. It is blended with petrol - E10 or E20 in ordinary petrol cars, up to E85 or E100 in flexible-fuel vehicles. It has a high octane number and burns cleaner, but has a lower calorific value than petrol and can attack some rubber and plastic parts.
2. Biodiesel: fatty acid methyl esters produced by transesterification of vegetable oils (jatropha, rapeseed, soybean, palm), animal fats or used cooking oil with methanol and a catalyst (glycerine is the by-product). It is used in compression-ignition engines, pure (B100) or blended with diesel (B5, B20), with little or no engine modification; it lubricates well and reduces smoke, CO and hydrocarbons, but may thicken in cold weather.
(Biogas upgraded to biomethane, used like CNG, is another accepted example.)"""),
    saq(4, T, "Illustrate a simple line diagram of a hydraulic machine. List any five basic components of a simple hydraulic machine. Give three examples of hydraulics applications in modern industries.",
        [("Line diagram: reservoir - pump (driven by motor) - relief valve - direction control valve - actuator (cylinder/ ram) and return line to tank; or a hydraulic press with small plunger and large ram connected by a pipe (Pascal's law)", 1.5),
         ("Any five components: reservoir/ tank, pump, prime mover (motor/ engine), pressure relief valve, direction control valve, flow control valve, actuator (cylinder or hydraulic motor), pipes/ hoses, filter, hydraulic fluid (oil), accumulator, gauge", 2),
         ("Any three applications: hydraulic presses (forging, stamping), excavators/ cranes/ dump trucks, aircraft and vehicle brakes and power steering, injection moulding, lifts and jacks, machine tool feeds, hydropower turbine governors and gates", 1.5)],
        """Line diagram (described): an oil tank (reservoir) with a filter feeds a pump driven by an electric motor. From the pump the pressure line passes a pressure relief valve (returning excess oil to the tank) and goes to a 4/3 direction control valve. The valve sends oil to one side of a double-acting cylinder, whose piston and rod move the load, while oil from the other side returns through the valve to the tank. (Equally, a simple hydraulic press: a small plunger and a large ram connected by a pipe filled with oil, F/a = W/A by Pascal's law.)
Basic components (any five): (1) reservoir or tank; (2) pump (gear, vane or piston); (3) prime mover - electric motor or engine; (4) pressure relief valve; (5) direction control valve; (6) flow control valve; (7) actuator - hydraulic cylinder or hydraulic motor; (8) pipes and hoses; (9) filter; (10) hydraulic oil; (11) accumulator and pressure gauge.
Applications (any three): hydraulic presses for forging, stamping and moulding; earth-moving and construction machines such as excavators, loaders, cranes and tippers; vehicle and aircraft brakes, power steering and landing gear; lifts, jacks and dock levellers; machine-tool feeds and clamping; plastic injection moulding machines; turbine governors and gate operation in hydropower plants."""),
]

C1 = """Case 1
Lots of fuel wood is used in manufacturing red bricks, which are popularly used in construction in Bhutan. This leads to a burden on forest resources as well as the production of carbon dioxide, which is contributing to global warming. To discourage the use of such imported materials, whose production is hazardous to the environment, the Government of Bhutan would like to encourage the use of local, environmentally friendly materials in the booming construction industry."""
C2 = """Case 2
The Government of Bhutan is planning to produce ten thousand megawatts of hydropower by 2020. We are also aware of the harsh reality of the ever-receding Himalayan glaciers due to global warming. Most of the perennial rivers proposed to run these power plants in Bhutan originate from Himalayan glacial lakes. The unprecedented economic development that would come to Bhutan by exporting this huge amount of energy would be in grave danger if these rivers dry up.
You are a planner and manager."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. Suggest what construction materials you would like to produce in Bhutan to replace these red bricks without adversely affecting the environment.", 20,
       [("Suitable materials named and described: fly-ash or cement-sand (concrete) hollow/ solid blocks, compressed stabilised earth blocks (CSEB), autoclaved aerated concrete (AAC) blocks, stone masonry, rammed earth, timber/ bamboo panels, gypsum boards", 8),
        ("Why they suit Bhutan: local raw materials (sand, stone, soil, fly ash/ slag from industries, gypsum), no fuel wood - cold pressing or curing; lower CO2; good strength and insulation; traditional rammed earth/ stone fits Bhutanese architecture", 6),
        ("Production and quality: simple machines (hydraulic/ manual block presses, vibro-compactors), quality standards and testing (compressive strength, water absorption), use of hydro-electricity where energy is needed, waste reuse", 6)],
       """I would promote walling materials that need no firing with fuel wood and use local raw materials:
1. Cement-sand and concrete hollow or solid blocks made with vibro-compacting machines - sand and aggregate are available from river beds and quarries, and cement is made in Bhutan; hollow blocks are lighter, faster to lay and insulate better.
2. Fly-ash and slag blocks or bricks - using fly ash and slag from industries (ferro-alloy and steel plants, or imported fly ash) with lime or cement, cured by water or steam instead of being fired, which also uses industrial waste.
3. Compressed stabilised earth blocks (CSEB) - local soil mixed with 5-10% cement or lime and pressed in manual or hydraulic presses, cured for about four weeks; cheap and suited to rural areas.
4. Autoclaved aerated concrete (AAC) blocks - light, insulating and earthquake-friendly, for larger urban buildings (the autoclave can use electricity from hydropower).
5. Traditional materials improved: rammed earth and stone masonry, which suit Bhutanese architecture, and engineered timber or bamboo panels from sustainably managed forests; gypsum boards for partitions.
These materials avoid fuel wood, cut CO2 emissions and forest loss, reduce imports, and give strength, thermal insulation and earthquake resistance comparable to or better than red bricks. Quality would be ensured by standard specifications and testing of compressive strength, water absorption and dimensions, and electricity (clean hydropower) would be used wherever energy is needed for crushing, mixing or curing."""),
    it("2. How would you involve the local population in such industries in a way that helps reduce unemployment?", 15,
       [("Small and cottage units close to raw materials and villages; cooperatives/ community enterprises; labour-intensive simple machines", 5),
        ("Skills training (block making, masonry, quality testing, business skills) with TTIs/ CST; youth and women; apprenticeships", 5),
        ("Finance and support: soft loans (e.g. through BDBL/ priority-sector schemes), common facilities, raw material access, buy-back/ market linkage, entrepreneurship programmes", 5)],
       """1. Set up small and medium block-making units in each dzongkhag close to sand, soil and stone sources and to construction sites, using simple, labour-intensive machines (manual or small hydraulic presses, mixers, vibro-compactors) so that each unit employs many local people.
2. Organise local youth, women and farmers into cooperatives or community enterprises so that the income stays in the village, and allow off-season farm workers to join.
3. Train people: short courses with technical training institutes and engineering colleges in block making, mixing proportions, curing, quality testing, masonry with the new blocks, machine maintenance and basic business management; apprenticeships with established producers.
4. Support the units: soft loans and credit through banks and government enterprise schemes, common facility centres with testing equipment, help in getting quarry and sand permits, and simple product standards.
5. Link them to markets: government agencies, local governments and housing projects buy their products, which gives them a steady demand. Construction workers trained to build with the new materials also find jobs, so unemployment falls in both production and construction."""),
    it("3. How would you encourage the local builders to use the materials that you are proposing to produce locally?", 15,
       [("Awareness and demonstration: model/ demonstration buildings, test results (strength, insulation, cost), workshops for builders, engineers and owners", 5),
        ("Policy and standards: include the materials in building codes, schedules of rates and specifications; government buildings to use them first; green-building rules", 5),
        ("Economic incentives and supply: competitive price, tax/ duty relief, subsidies or levies on fuel-wood bricks, reliable supply and quality, training of masons, after-sales technical support", 5)],
       """1. Show that the materials work: build demonstration houses and public buildings with them, publish test results on strength, durability, thermal insulation and cost, and hold workshops and site visits for builders, engineers, architects and house owners.
2. Make them standard: include the blocks in the building code, standard specifications and the schedule of rates used for estimates, so that designers specify them and approvals are easy; require government and donor-funded buildings to use them first; add them to green-building guidelines.
3. Make them cheaper and easy to get: keep prices competitive through efficient production, give tax or duty relief and subsidies at the start, and discourage fuel-wood-fired bricks (for example by levies or by restricting imports) so that the local materials are more attractive; ensure a reliable supply with consistent quality.
4. Train masons and contractors in laying the new blocks (mortar, reinforcement, finishing) and give technical support on site.
5. Promote them as part of Bhutan's environmental conservation and carbon-neutral commitment and as 'Made in Bhutan' products that keep money and jobs in the country."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. As a planner and manager, what would you suggest to the Government to sustain future development if the glacier-fed rivers that run the hydropower plants dry up?", 25,
       [("Protect the water resources: watershed and forest conservation, glacier and glacial-lake monitoring, GLOF early warning, river flow and climate data, climate-resilient design of plants (reservoir storage, run-of-river with pondage, sediment management)", 7),
        ("Diversify the economy: tourism (high value), agriculture and organic products, IT and services, small and medium industries, mining and manufacturing using clean power - less dependence on hydropower export revenue", 7),
        ("Diversify the energy base and exports: solar, wind, small hydro, biomass; energy efficiency; regional power trade agreements", 6),
        ("Financial and human capital: save part of hydropower revenue in a wealth/ stabilisation fund, invest in education and skills, regional/ global climate action and adaptation funds", 5)],
       """Bhutan's plan in 2010 was to develop 10 000 MW of hydropower and export most of it; that income depends on rivers fed partly by glaciers that are receding. To sustain development I would suggest:
1. Protect and understand the water resource: keep the forest cover and conserve watersheds (which also feed rivers through monsoon rain and groundwater), monitor glaciers, glacial lakes and river flows, study climate scenarios before approving each project, and install glacial lake outburst flood (GLOF) early-warning systems. Design new plants for future flows - with storage reservoirs or pondage to save monsoon water for the dry season, and with sediment management.
2. Diversify the economy so that it does not depend on one export: develop high-value, low-volume tourism, organic and niche agriculture, agro-processing, IT and services, and clean manufacturing that uses electricity within the country (adding value to exports instead of exporting raw power).
3. Diversify the sources of energy and revenue: develop solar, wind, small and mini hydro and biomass, and sign regional power-trade agreements so that Bhutan can import as well as export.
4. Save and invest the hydropower income: put part of the revenue in a stabilisation or sovereign wealth fund, repay debt, and invest in education, health and skills so that people can earn in other sectors.
5. Act on climate: keep Bhutan carbon-neutral, take part in international climate negotiations and access adaptation funds, and cooperate with neighbouring countries on Himalayan river basin management."""),
    it("2. How would you ensure internal energy security for Bhutan if we are left without hydropower?", 25,
       [("Alternative renewable supply: solar PV (rooftop, ground-mounted, floating), wind (identified sites), small/ micro hydro on spring- and rain-fed streams, biomass and biogas, possibly geothermal; with storage (batteries, pumped storage)", 8),
        ("Demand side: energy efficiency (LED lighting, efficient motors, insulated buildings), efficient cook stoves, electric vehicles only with clean supply, energy audits in industries", 6),
        ("Grid and trade: strong national grid, cross-border import agreements (India, Nepal, Bangladesh), reserve capacity and fuel storage for emergencies", 5),
        ("Planning and institutions: energy policy and master plan, data, research, training of engineers, private investment and incentives, community energy schemes", 6)],
       """Energy security means having enough reliable and affordable energy for the country's own needs even if hydropower declines. My suggestions:
1. Develop other renewable sources: solar photovoltaic (rooftop on homes and offices, ground-mounted and floating plants), wind farms at identified windy sites, small and micro hydro on rain- and spring-fed streams, biomass (sustainable fuel wood, briquettes) and biogas from animal and kitchen wastes; study geothermal potential. Add energy storage - batteries and pumped storage - to make solar and wind supply firm.
2. Reduce and manage demand: energy-efficient lighting, appliances and motors; insulated, passive-solar buildings suited to the cold climate; efficient cook stoves and heaters; energy audits and standards for industries; time-of-day tariffs to flatten peaks.
3. Strengthen the grid and trade: a reliable national grid with interconnections so that power can be imported from neighbouring countries during shortages; keep reserve capacity and strategic stocks of petroleum fuels and LPG for emergencies.
4. Plan and build capacity: an integrated energy policy and master plan based on good data, training of engineers and technicians, research in renewable technologies, incentives for private and community investment, and decentralised village energy systems for remote areas.
5. Use energy wisely in transport: public transport and, where electricity supply is clean and secure, electric vehicles; otherwise efficient vehicles and fuel standards.
With a mix of sources, efficient use and regional cooperation, Bhutan's own needs - which are small compared with the export potential - can be met securely."""),
])
for q in Q:
    if q["key"].startswith("C1"):
        q["issues"] = ["Bhutan building-material industries, schemes and policies given in general terms: expert to confirm."]
    if q["key"].startswith("C2"):
        q["issues"] = ["Case printed '10 000 MW by 2010'; the official target was 10 000 MW by 2020 (Dialogue Earth, https://dialogue.earth/en/energy/bhutan-failed-hydropower-goal-and-geopolitics-of-energy/) and was not met: case kept as the 2010 plan. Energy figures given in general terms: expert to confirm."]

PATTERN = STANDARD
