"""ME Technical Paper III (Subject Specialisation Paper), Agriculture Engineering, BCSE 2021 - real paper (PDF sent by the founder,
30 Nov 2026; titled "Agricultural Engineering"). Same layout and marks as the 2025 paper (the latest): Part I 30 MCQ, Part II
4 short answers x 5, Section B Case I or Case II (50).
Repeats (recorded as 2021 appearances, not loaded and not padded): MCQ 10 (brake horse power at the crankshaft = 2025 MCQ 18),
13 (= 2025 MCQ 28), 15 (dynamometer = 2025 short answer 2b), 24 (= 2025 MCQ 29), 27 (= 2025 MCQ 17); short answer 2 parts
c) Transplanter and e) Combine harvester (= 2025 short answer 1 c and b); Case I Q4 (grain storage = 2025 Case II Q4).
Part I therefore loads 25 MCQs.
Re-layout: short answer 2 keeps three parts, re-marked 1/1/1 -> 2/1/2 (paddy thresher, brown rice, flour mill) so it still
totals 5; Case I (10 + 15 + 10 + 15 before the repeat was dropped) re-marked to Q1 15, Q2 20, Q3 15 = 50. Case II as printed
(30 + 20); its Q1 sub-parts a)-f) written as (i)-(vi) with marks 5/5/6/6/4/4.
Replaced by new MCQs (marked new): 2 (setting out right angles: the "rope method" is the 3-4-5 method with a rope - no single
EXCEPT answer), 6 (wind and solar pumps also need no electrical/petroleum power - two or three right answers), 7 (question
flawed: a cast-iron cover is not "an example" of a property), 8 (medium-carbon steel range differs between sources: 0.3-0.5
and 0.3-0.6/0.8%), 12 (premise wrong - antifreeze raises the boiling point), 14 (Bhutan arable-land figure cannot be
confirmed), 17 (air temperature and moisture both defensible), 18 (white smoke: no single right option), 22 (printed as
True/False only), 23 (Bhutan-specific dehusking moisture not confirmable), 30 (electric and chain-link fencing were both
promoted in Bhutan in those years).
Short answer 1 c) (method blacksmiths use to make a patang) replaced by a new part of the same kind (normalising): the
traditional Bhutanese practice could not be confirmed.
Fixed typos: MCQ 9 "black smith", 11 wording, 21 wording; short answer 3 kept f = 0.0056 (taken as the friction coefficient
in hf = 4fLV²/2gD); Case II Q2 "psychometric" -> "psychrometric"; Case I Q3 kg/cm².
No figures.
Expert check: Case I Q2 (traditional Bhutanese oil pressing described in general terms); Case II Q1 "interest 1% of the total
cost" read as 1% of the initial cost per year, repair cost treated as a variable (per-day) cost as the paper says.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Agriculture Engineering): BCSE 2021, batch 1"
GROUP_TAG = "agriengg2021"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "agriculture-engineering"
ADDS_TO_PAPER = True  # 2025 is the latest Agriculture Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2021 Main Examination, Technical Paper III, Agriculture Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Agriculture Engineering"

MCQ = r"""[
{
"n": 1,
"stem": "The inlet and exhaust valves in tractor and power tiller are operated by the action of the",
"opts": [
"Crankshaft",
"Camshaft",
"Valve shaft",
"Spring shaft"
]
},
{
"n": 2,
"stem": "Right angles are conveniently laid out using the following methods, EXCEPT",
"opts": [
"Three-four-five method",
"Chord Method",
"Semi-circle method",
"Rope method."
]
},
{
"n": 3,
"stem": "The full form of ROPS is",
"opts": [
"Rough Outer Protection Structure",
"Roll Over Protection Structure",
"Real Outer Protection System",
"Real Over Protection System"
]
},
{
"n": 4,
"stem": "The longest of the chain lines used in making a survey is generally regarded as",
"opts": [
"Tie line",
"Check line",
"Long line",
"Base line"
]
},
{
"n": 5,
"stem": "For land development with modern earth moving equipment, the cut-fill ratio should be",
"opts": [
"equal to 1",
"equal to 0",
"less than 1",
"greater than 1"
]
},
{
"n": 6,
"stem": "The equipment which can pump water to a higher elevation without the use of electrical or petroleum power is called",
"opts": [
"Hydro ram",
"Wind pump",
"Solar pump",
"Electrical pump"
]
},
{
"n": 7,
"stem": "Cast iron are used in many of the rice mills as a cover over the main parts in Bhutan and is an example of",
"opts": [
"Brittleness",
"Ductility",
"Malleability",
"Resilience"
]
},
{
"n": 8,
"stem": "All steel in construction of farm houses contains carbon. Medium-carbon steel has a carbon content of",
"opts": [
"less than 0.3%",
"range of 0.3% to 0.5%",
"range of 0.5% to 0.8%",
"range of 0.8% to 1.0%"
]
},
{
"n": 9,
"stem": "The process where Bhutanese black smith practice by heating the metal to red hot and cooling rapidly in water is called",
"opts": [
"Annealing",
"Normalising",
"Quenching",
"Tempering"
]
},
{
"n": 10,
"stem": "The horse power available at crankshaft and measured using a dynamometer is called",
"opts": [
"Crankshaft power",
"Brake horse power",
"Indicated horse power",
"Engine power"
]
},
{
"n": 11,
"stem": "Among two valves (inlet valve and exhaust valve), the size of the inlet valve is",
"opts": [
"bigger than the exhaust.",
"smaller than the exhaust.",
"the same as the exhaust.",
"None of the above."
]
},
{
"n": 12,
"stem": "We cannot use antifreeze in our tractor or car in Samtse Dzongkhag during summer for low engine performance since the water boiling point",
"opts": [
"remains the same.",
"increases.",
"decreases.",
"None of the above."
]
},
{
"n": 13,
"stem": "The critical design criteria for feasibility of farm machines in steep slopes of Bhutan is",
"opts": [
"machine quality.",
"tilt angle of the machine.",
"tilt angle of plough.",
"centre of gravity of the machine."
]
},
{
"n": 14,
"stem": "The total arable land in Bhutan is",
"opts": [
"8.83%",
"6.83%",
"4.83%",
"2.83%"
]
},
{
"n": 15,
"stem": "The engines need to be tested for its power and the commonly used equipment to do the test is",
"opts": [
"Dynamometer",
"Fuel flow meter",
"Power flow meter",
"Hydromometer"
]
},
{
"n": 16,
"stem": "Paddy is important as the rice is the main staple food for the Bhutanese. What is the primary factor affecting the safe storage of paddy?",
"opts": [
"Temperature and moisture content.",
"Temperature, moisture content and yield.",
"Temperature and grain quality.",
"Moisture content and rats."
]
},
{
"n": 17,
"stem": "Which of the following is the most important factor that will influence the quality of dried grains especially for paddy?",
"opts": [
"Air flow rate",
"Moisture content",
"Temperature",
"Place of drying"
]
},
{
"n": 18,
"stem": "If white smoke comes from farm machines while in operation, it may be because of",
"opts": [
"heavy load.",
"injection nozzle clogging.",
"piston rings worn out.",
"air cleaner clogged."
]
},
{
"n": 19,
"stem": "What is the main function of alternator in cars and tractors?",
"opts": [
"Start the machine.",
"Charge the battery.",
"Charge the dynamometer.",
"Provide alternate current."
]
},
{
"n": 20,
"stem": "Combine harvester has become popular in Bhutan especially for paddy farmers. The function of combine harvester is",
"opts": [
"harvesting and threshing.",
"harvesting.",
"threshing.",
"reaping and harvesting."
]
},
{
"n": 21,
"stem": "Find the peripheral velocity of the oil expeller shaft in m/sec, if the diameter of the shaft is 10 cm with its revolution 60 RPM.",
"opts": [
"4.0 m/sec",
"0.314 m/sec",
"3.14 m/sec",
"0.40m/sec"
]
},
{
"n": 22,
"stem": "In 2 stoke petrol engines, the engine oil and fuel are mixed.",
"opts": [
"True",
"False"
]
},
{
"n": 23,
"stem": "The recommended moisture content of the paddy for dehusking in Bhutanese condition to avoid cracks is",
"opts": [
"9-10 %",
"10-12%",
"13-15%",
"16-18%"
]
},
{
"n": 24,
"stem": "What is the recommended temperature of cooling tankers while transporting the milk?",
"opts": [
"1 degree Celsius",
"2 degree Celsius",
"3 degree Celsius",
"4 degree Celsius"
]
},
{
"n": 25,
"stem": "Which of the following is recommended to be used for holding low temperature for longer duration?",
"opts": [
"Liquid Oxygen",
"Liquid Nitrogen",
"Liquid Carbon dioxide",
"Liquid Sulphur"
]
},
{
"n": 26,
"stem": "The bearing designed to resist axial loads is called",
"opts": [
"Ball bearing",
"Thrust bearing",
"Journal bearing",
"Sleeve bearing"
]
},
{
"n": 27,
"stem": "Pasteurization may be defined as heating every particle of milk at least _______________ temperature and holding it at that temperature for 30 minutes.",
"opts": [
"100 degree Celsius",
"81 degree Celsius",
"71 degree Celsius",
"61 degree Celsius"
]
},
{
"n": 28,
"stem": "Lubricating oils are usually marked as SAE. What is the full form of SAE?",
"opts": [
"Society of Agriculture Engineers",
"Society of Automotive Engineers",
"Society of Agronomic Engineers",
"Society of Avionics Engineers"
]
},
{
"n": 29,
"stem": "The oil extraction method to extract maximum oil from the oil seeds is",
"opts": [
"Mechanical extraction",
"Solvent extraction",
"Impact extraction",
"Streaming extraction"
]
},
{
"n": 30,
"stem": "Which of the following is the most popular fencing in Bhutan for the past few years?",
"opts": [
"Bamboo fencing",
"Chain link fencing",
"Stone wall",
"Electric fencing"
]
}
]"""

KEY = {
    1: ("b", "The camshaft (driven from the crankshaft) opens the inlet and exhaust valves through tappets/push rods."),
    3: ("b", "ROPS = Roll Over Protective (Protection) Structure."), 4: ("d", "The base line is the longest and main chain line of a survey."),
    5: ("d", "Cut-fill ratio is kept above 1 (about 1.1-1.5) because filled soil settles and compacts."),
    9: ("c", "Heating to red hot and cooling rapidly in water is quenching (hardening)."),
    11: ("a", "The inlet valve is bigger, for better filling (volumetric efficiency) of the cylinder."),
    16: ("a", "Grain temperature and moisture content mainly decide safe storage (moulds, insects, respiration)."),
    19: ("b", "The alternator charges the battery and supplies the electrical load while the engine runs."),
    20: ("a", "A combine harvests (reaps) and threshes (and cleans) in one operation."),
    21: ("b", "v = πDN/60 = π × 0.10 × 60/60 = 0.314 m/s."),
    25: ("b", "Liquid nitrogen (−196 °C) is used for long-term low-temperature storage, e.g. semen and embryos."),
    26: ("b", "Thrust bearings carry axial loads."), 28: ("b", "SAE = Society of Automotive Engineers."),
    29: ("b", "Solvent extraction leaves only about 0.5-1% oil in the cake - the highest recovery."),
}
FIX = {
    9: {"stem": "The process Bhutanese blacksmiths practise of heating the metal to red hot and cooling it rapidly in water is called"},
    11: {"stem": "Of the two valves (inlet valve and exhaust valve), the size of the inlet valve is"},
    21: {"stem": "Find the peripheral velocity of the oil expeller shaft in m/s, if the diameter of the shaft is 10 cm and it runs at 60 rpm.",
         "opts": ["4.0 m/s", "0.314 m/s", "3.14 m/s", "0.40 m/s"]},
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "In chain surveying, a right angle can be set out with a tape by forming a triangle with sides in the ratio", ["2 : 3 : 4", "3 : 4 : 5", "4 : 5 : 6", "5 : 6 : 7"], "b", "3² + 4² = 5², so the angle opposite the longest side is 90°."),
    new_mcq(2, T, "A hydraulic ram pump lifts water using the principle of", ["centrifugal force", "water hammer", "capillary action", "siphoning"], "b", "The sudden closing of the waste valve creates a water-hammer pressure surge that drives part of the water up."),
    new_mcq(3, T, "The property of a material that allows it to be drawn into thin wires is", ["brittleness", "ductility", "malleability", "hardness"], "b", "Ductility = ability to be drawn into wires; malleability = ability to be hammered into sheets."),
    new_mcq(4, T, "Mild steel (low-carbon steel) contains about", ["0.05-0.25% carbon", "0.6-1.0% carbon", "1.0-1.5% carbon", "2-4% carbon"], "a", "Mild steel has up to about 0.25% carbon; cast iron has 2-4%."),
    new_mcq(5, T, "Antifreeze (ethylene glycol) is added to the radiator water of a tractor mainly to", ["lower the freezing point and raise the boiling point of the coolant", "increase engine power", "lubricate the pistons", "clean the fuel injectors"], "a", "Glycol lowers the freezing point and raises the boiling point; it also contains corrosion inhibitors."),
    new_mcq(6, T, "Land that can be ploughed and used for growing crops is called", ["arable land", "forest land", "pasture land", "wasteland"], "a", "Arable land is land under or suitable for crop cultivation."),
    new_mcq(7, T, "For safe storage, paddy should be dried to a moisture content (wet basis) of about", ["8%", "13-14%", "18-20%", "24-26%"], "b", "Paddy is stored safely at about 13-14% moisture; higher moisture causes moulds and heating."),
    new_mcq(8, T, "Blue smoke from the exhaust of a tractor engine usually indicates", ["burning of lubricating oil, e.g. through worn piston rings", "overloading of the engine", "a clogged air cleaner", "a correct air-fuel mixture"], "a", "Blue smoke = oil burning; black smoke = excess fuel (overload, clogged air cleaner)."),
    new_mcq(9, T, "A 2-stroke petrol engine of a power tiller or brush cutter is lubricated by", ["oil mixed with the petrol", "splash from an oil sump", "a pressure-feed oil pump", "grease packed in the crankcase"], "a", "Small 2-stroke petrol engines use petroil: lubricating oil mixed with the fuel."),
    new_mcq(10, T, "The machine that removes the husk from paddy to give brown rice is the", ["rubber roll huller (sheller)", "rice polisher", "grader", "destoner"], "a", "Rubber roll shellers dehusk paddy with little breakage; the polisher then removes the bran."),
    new_mcq(11, T, "An electric fence keeps wild animals away from crops by", ["giving short high-voltage pulses from an energiser that shock the animal", "passing a continuous high current that kills the animal", "making a loud noise", "giving off bright light at night"], "a", "The energiser sends brief high-voltage, low-current pulses: a painful but safe shock."),
    saq(1, T, """Answer the following questions on heat treatment:
a) What is annealing? (2 marks)
b) What is tempering? (2 marks)
c) What is normalising? (1 mark)""",
        [("a) Heating to above the critical temperature, holding, then cooling slowly (in the furnace)", 1), ("a) Softens, relieves stresses, improves ductility and machinability, refines grain", 1),
         ("b) Reheating hardened (quenched) steel to below the critical temperature (about 150-650 °C) and cooling", 1), ("b) Reduces brittleness and stresses, gives toughness, keeps useful hardness", 1),
         ("c) Heating above the upper critical temperature and cooling in still air: fine, uniform grain, stronger than annealed", 1)],
        """a) Annealing: the steel is heated to above its critical temperature (about 30-50 °C above, e.g. 750-900 °C), held there, and then cooled very slowly, usually in the furnace. It softens the metal, relieves internal stresses, refines the grain and improves ductility and machinability.
b) Tempering: hardened (quenched) steel is reheated to a temperature below the lower critical temperature (about 150-650 °C), held and then cooled. It reduces the brittleness and internal stresses caused by quenching and gives toughness while keeping most of the hardness - as for cutting tools and blades.
c) Normalising: the steel is heated above the upper critical temperature and then cooled in still air. It gives a fine, uniform grain structure and is a little harder and stronger than annealed steel.""",
        issues=["Part c is new (marked new): the 2021 part asked which method Bhutanese blacksmiths use when making a patang; the traditional practice could not be confirmed."]),
    saq(2, T, """Explain the following agricultural processing terms:
a) Paddy thresher (2 marks)
b) Brown rice (1 mark)
c) Flour mill (2 marks)""",
        [("a) Machine that separates grain from the harvested crop (panicles/straw)", 1), ("a) Types: pedal/power thresher with drum (wire loop/ spike tooth), axial flow; cleaning by blower", 1),
         ("b) Rice after the husk is removed but bran layer kept (unpolished), more nutritious", 1),
         ("c) Machine that grinds grain (wheat, maize, buckwheat) into flour", 1), ("c) Types: stone/ water mill (traditional), plate/ burr mill, hammer mill, roller mill; sieving", 1)],
        """a) A paddy thresher is a machine that separates the grain from the harvested paddy panicles. Pedal-operated or power (engine/motor) threshers have a rotating drum with wire loops or spikes that strike the panicles; axial-flow threshers also separate the straw, and a blower cleans the grain.
b) Brown rice is rice from which only the husk has been removed; the bran layer and germ remain, so it is unpolished, light brown and more nutritious (fibre, vitamins, minerals) than white polished rice.
c) A flour mill grinds dry grain such as wheat, maize or buckwheat into flour. Types include traditional stone and water-driven mills, plate (burr) mills, hammer mills and roller mills; the ground product is sieved to the required fineness."""),
    saq(3, T, "Water flows through a pipe of 10 cm diameter and 65 m length with a velocity of 3 m/s. Find the head lost in friction, if the value of f is assumed to be 0.0056. (5 marks)",
        [("Darcy-Weisbach: hf = 4fLV²/(2gD)", 2), ("Substitution: 4 × 0.0056 × 65 × 3² / (2 × 9.81 × 0.10)", 2), ("hf ≈ 6.68 m of water", 1)],
        """Darcy-Weisbach (with f the friction coefficient): hf = 4fLV²/(2gD)
= (4 × 0.0056 × 65 × 3²) / (2 × 9.81 × 0.10)
= 13.104 / 1.962 ≈ 6.68 m of water.
(If f were the Darcy friction factor, hf = fLV²/2gD = 1.67 m; the small value 0.0056 shows it is the coefficient used with 4f.)"""),
    saq(4, T, """Name the functions of the following, which are important for the farmers in our country:
a) Primary tillage, with examples. (1.5 marks)
b) Secondary tillage, with examples. (1.5 marks)
c) Mouldboard plough. (2 marks)""",
        [("a) First, deep opening/ cutting and turning of the soil after harvest; buries residue, controls weeds", 1), ("a) Examples: mouldboard, disc or chisel plough, power tiller/ rotavator, country (wooden) plough", 0.5),
         ("b) Shallower working after ploughing: breaks clods, levels, firms seedbed, mixes manure, controls weeds", 1), ("b) Examples: harrows (disc, spike), cultivators, rotavator, leveller/ planker, puddler", 0.5),
         ("c) Cuts, lifts, breaks and inverts the furrow slice; buries weeds and residue", 1), ("c) Parts: share, mouldboard, landside, frog; used for primary tillage", 1)],
        """a) Primary tillage is the first, relatively deep working of the soil after the last harvest: it cuts, opens and turns or loosens the soil, buries crop residue and weeds and makes the soil ready for secondary tillage. Examples: mouldboard plough, disc plough, chisel plough, the traditional wooden (country) plough drawn by bullocks, and power tiller ploughing.
b) Secondary tillage is the lighter, shallower working after ploughing: it breaks clods, levels and firms the seedbed, mixes manure and fertiliser and controls weeds. Examples: disc and spike-tooth harrows, cultivators, rotavators, planker/leveller and puddlers for paddy.
c) The mouldboard plough is a primary tillage implement: its share cuts the furrow slice horizontally, the mouldboard lifts, breaks and turns (inverts) the slice, burying weeds and residue, while the landside resists the side thrust and the frog holds the parts together."""),
]
C1 = "CASE I (farm machinery, power and processing)"
C2 = """CASE II
A farmer in Bhutan wants to hire out his tractor and make an income. He paid Nu 20 lakhs for the tractor and its implements. The life span of the machine and the implements is 10 years. Take the salvage value as 10% of the initial cost, interest as 1% of the total cost, and shelter as 5% of the initial cost. He wants to operate his tractor for 100 days in a year. The repair cost is 10% of the initial cost yearly, and the repair cost per day is found by dividing it by the total working days. The wage for the operator is Nu 1,000 per day. The machine operates for 8 hours daily. It consumes 15 litres of fuel per day and the fuel costs Nu 80 per litre. The lubrication cost is 1% of the fuel cost. The total cost in a year is converted to a cost per day based on the total operating days."""
Q += case("agriengg2021", 1, T, C1, [
    ("Question 1: A shaft runs at 80 rpm and drives another shaft at 150 rpm through a belt drive. The diameter of the driving pulley is 600 mm. Determine the diameter of the driven pulley: (i) neglecting belt thickness; (ii) taking the belt thickness as 5 mm.", 15,
     [("(i) N₁D₁ = N₂D₂", 3), ("(i) D₂ = 600 × 80/150 = 320 mm", 4), ("(ii) N₁(D₁ + t) = N₂(D₂ + t)", 4), ("(ii) D₂ = 605 × 80/150 − 5 = 317.7 mm", 4)],
     """(i) Neglecting belt thickness, the belt speed is the same on both pulleys: N₁D₁ = N₂D₂, so D₂ = D₁N₁/N₂ = 600 × 80/150 = 320 mm.
(ii) With belt thickness t = 5 mm, the effective diameters are measured to the middle of the belt: N₁(D₁ + t) = N₂(D₂ + t), so D₂ + 5 = (600 + 5) × 80/150 = 322.67 mm, and D₂ = 317.7 mm (about 318 mm)."""),
    ("Question 2: Explain the different types of oil expelling methods, including the traditional method practised in Bhutan.", 20,
     [("Traditional/ manual: roasting/ heating seeds, pounding or grinding, pressing with a wooden lever/ beam or screw press; ghani (bullock-driven mortar and pestle)", 5),
      ("Mechanical expeller: continuous screw press, conditioning (cleaning, heating, moisture), 6-10% oil left in cake", 5),
      ("Hydraulic press: batch, cloth-wrapped seed meal pressed by hydraulic ram", 4),
      ("Solvent extraction (hexane) for maximum yield, about 0.5-1% oil left; refining, filtering; compare yield, cost, scale", 6)],
     """1. Traditional methods: in Bhutan, as in the region, oilseeds such as mustard are cleaned, roasted or steamed, crushed or pounded in a mortar or ground in a stone or water mill, and the warm paste is wrapped in cloth and pressed with a wooden lever (beam) or screw press, or squeezed by hand; the oil is then left to settle. In the Indian ghani, a bullock turns a pestle in a large wooden or stone mortar. These methods are simple and cheap but slow and leave much oil in the cake.
2. Mechanical (screw) expellers: seeds are cleaned, conditioned (heated, moisture adjusted) and fed into a horizontal screw turning in a barrel (cage); the pressure squeezes out the oil, which drains through the cage bars, and the cake leaves at the end. Continuous, widely used in small and medium mills; 6-10% oil left in the cake.
3. Hydraulic presses: batch pressing of conditioned meal wrapped in cloth or placed in cages by a hydraulic ram; used for small quantities and special oils.
4. Solvent extraction: flaked seed or expeller cake is washed with a solvent (usually hexane) that dissolves the oil; the solvent is then evaporated and recovered. It gives the maximum yield (only about 0.5-1% oil left) and is used in large plants, often after pre-pressing.
After extraction the oil is settled, filtered and, if needed, refined (degummed, neutralised, bleached, deodorised).""",
     ),
    ("Question 3: A four-cylinder gas engine has cylinders of 25 cm diameter and 50 cm stroke and runs at 154 revolutions per minute. The engine fires once per two revolutions and shows an indicated mean effective pressure of 7.5 kg/cm². Calculate: (i) IHP; (ii) BHP. Assume the mechanical efficiency of the engine is 86.4%. (IHP = PLAn/4500)", 15,
     [("A = π/4 × 25² = 490.9 cm²; L = 0.5 m; n = 154/2 = 77 power strokes per minute per cylinder", 4),
      ("(i) IHP per cylinder = 7.5 × 0.5 × 490.9 × 77/4500 = 31.5", 4), ("(i) IHP for four cylinders ≈ 126 hp", 3), ("(ii) BHP = 0.864 × 126 ≈ 108.9 hp", 4)],
     """A = π/4 × 25² = 490.9 cm²; L = 0.50 m; P = 7.5 kg/cm²; working strokes per cylinder n = 154/2 = 77 per minute.
(i) IHP per cylinder = PLAn/4500 = (7.5 × 0.5 × 490.9 × 77)/4500 = 141,738/4500 = 31.5 hp. For four cylinders, IHP = 4 × 31.5 = 126.0 hp.
(ii) BHP = mechanical efficiency × IHP = 0.864 × 126.0 = 108.9 hp."""),
])
Q += case("agriengg2021", 2, T, C2, [
    ("Question 1: What should be the: (i) depreciation cost [5 marks]; (ii) salvage value [5 marks]; (iii) fixed costs per year and per day [6 marks]; (iv) variable costs per day [6 marks]; (v) operation cost per day [4 marks]; (vi) the rate to be charged to farmers if you add 15% to the operation cost [4 marks]?", 30,
     [("(i) Depreciation = (20,00,000 − 2,00,000)/10 = Nu 1,80,000 per year (Nu 1,800 per day)", 5), ("(ii) Salvage value = 10% × 20,00,000 = Nu 2,00,000", 5),
      ("(iii) Fixed = depreciation 1,80,000 + interest 20,000 + shelter 1,00,000 = Nu 3,00,000/yr = Nu 3,000/day", 6),
      ("(iv) Variable/day = fuel 1,200 + lubricant 12 + operator 1,000 + repair 2,000 = Nu 4,212", 6),
      ("(v) Operation cost = 3,000 + 4,212 = Nu 7,212 per day", 4), ("(vi) Rate = 7,212 × 1.15 ≈ Nu 8,294 per day (about Nu 1,037 per hour)", 4)],
     """Initial cost P = Nu 20,00,000; life L = 10 years; 100 working days a year, 8 h a day.
(ii) Salvage value S = 10% × 20,00,000 = Nu 2,00,000.
(i) Depreciation (straight line) = (P − S)/L = (20,00,000 − 2,00,000)/10 = Nu 1,80,000 per year = Nu 1,800 per day.
(iii) Interest = 1% × 20,00,000 = Nu 20,000 per year; shelter = 5% × 20,00,000 = Nu 1,00,000 per year. Fixed costs = 1,80,000 + 20,000 + 1,00,000 = Nu 3,00,000 per year = Nu 3,000 per day.
(iv) Variable costs per day: fuel = 15 × 80 = Nu 1,200; lubricant = 1% × 1,200 = Nu 12; operator = Nu 1,000; repair = 10% × 20,00,000 / 100 = Nu 2,000. Total = Nu 4,212 per day.
(v) Operation (total) cost = 3,000 + 4,212 = Nu 7,212 per day (Nu 901.5 per hour).
(vi) With a 15% margin, the hire rate = 7,212 × 1.15 = Nu 8,293.80, about Nu 8,294 per day (about Nu 1,037 per hour)."""),
    ("Question 2: What is a psychrometric chart? What are its different parameters and their functions?", 20,
     [("Definition: graph of the thermodynamic properties of moist air at a given (atmospheric) pressure", 4),
      ("Dry-bulb, wet-bulb and dew-point temperatures - meaning and use", 5), ("Relative humidity and humidity ratio (specific humidity/ moisture content), vapour pressure", 5),
      ("Enthalpy and specific volume; uses: grain drying, storage, cold stores, greenhouses, air conditioning (heating, cooling, humidifying processes)", 6)],
     """A psychrometric chart is a graph of the thermodynamic properties of moist air (air and water vapour) at a given pressure, usually standard atmospheric pressure. If any two properties are known, all the others can be read from the chart.
Parameters: (1) Dry-bulb temperature - air temperature measured by an ordinary thermometer (horizontal axis). (2) Wet-bulb temperature - temperature of a thermometer with a wet wick; the difference from dry bulb shows how dry the air is (sloping lines). (3) Dew-point temperature - temperature at which the air becomes saturated and water condenses. (4) Relative humidity - ratio of actual vapour pressure to saturation vapour pressure (curved lines; 100% is the saturation curve). (5) Humidity ratio (specific humidity, kg water/kg dry air) - actual moisture content (vertical axis). (6) Enthalpy - heat content of the air per kg dry air, used to find heat needed in heating or cooling. (7) Specific volume - m³ per kg dry air, used to find air mass flow from fan volume. (8) Vapour pressure.
Functions/uses in agricultural engineering: designing grain and food dryers (how much moisture the drying air can pick up and the heat needed), safe storage conditions, cold stores and milk cooling, greenhouse and animal-house ventilation, and air conditioning - heating, cooling, humidifying and dehumidifying processes are shown as lines on the chart."""),
])
PATTERN = STANDARD
