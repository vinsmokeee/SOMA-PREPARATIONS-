"""ME Technical Paper III (Subject Specialisation Paper), Agriculture Engineering, BCSE 2019 - real paper (PDF sent by the founder,
titled "Agricultural Engineering"; exam held 13 October 2019). Same Section A layout and marks as the 2025 paper (the latest): Part I
30 MCQ, Part II 4 short answers x 5, Section B Case I or Case II (50).
Repeats (recorded as 2019 appearances, not loaded and not padded; much of this paper was asked again in 2021 or 2025): MCQ 2 (longest
chain line), 3 (cut-fill ratio), 9 (quenching), 10 (brake horse power), 11 (inlet valve size), 13 (steep-slope design criterion),
16 (safe storage factor), 19 (alternator), 20 (combine harvester), 21 (peripheral velocity of the shaft), 24 (milk cooling
temperature), 25 (liquid nitrogen), 29 (oil extraction method); short answer 1 whole question (annealing and tempering = 2021;
part c, the blacksmith's patang method, was replaced in 2021 by normalising, so nothing is left); short answer 2 parts a, b, c, e (paddy thresher, brown rice, flour mill = 2021;
transplanter = 2025); short answer 4 part (mouldboard plough = 2021); Case I Q3 (oil expelling methods = 2021 Case I Q2), Case I Q4
(grain storage = 2021/2025); Case II Q2 (psychrometric chart = 2021 Case II Q2). Part I therefore loads 17 MCQs and Part II 3
short answers.
Replaced by new MCQs (marked new): 6 (discharge: pipe diameter 4 m, speed 2 m/min - none of the four options is correct) -> N1;
7 (a cast-iron cover is not "an example" of a property - flawed) -> N2; 8 (medium-carbon steel range differs between sources) -> N3;
12 (premise wrong: antifreeze raises the boiling point) -> N4; 15 (the three mandates of the Agriculture Machinery Centre -
Bhutan-specific, not confirmable) -> N5; 17 (quality of dried paddy - air flow, moisture and temperature all matter) -> N6;
18 (white smoke - no single right option) -> N7; 23 (recommended paddy moisture for dehusking in Bhutan - not confirmable) -> N8;
26 (permitted variation of engine power in the Bhutan standard - not confirmable) -> N9; 28 (department of the Agriculture
Machinery Centre - not confirmable) -> N10; 30 (most popular fencing - electric and chain-link both promoted) -> N11.
Re-layout: short answer 2 keeps only d) Reaper, now one 5-mark question; short answer 4 keeps four parts re-marked 1 / 1 / 1.5 / 1.5
(reversible plough, disc plough, tines, rotavator); the question of the paper is therefore three short answers (S2-S4).
Case I (10 + 10 + 15 + 15 as printed) loses Q3 and Q4 as repeats and is re-marked: gears 25 + terms 25 = 50. The terms question
printed its last two parts as "a) Landslide, b) Sub soiler": numbered (iv) and (v). Case II (30 + 20 as printed) loses the
psychrometric chart question (repeat): the cost calculation (6 parts a-f) is split into five questions of 10 (salvage value and
depreciation; fixed costs; variable costs; operation cost per day; rate with 15%) so the case totals 50.
Fixed typos: MCQ 1 "revolve" -> "revolved"; MCQ 5 reworded to the plain depreciation formula (the Farm Machinery Corporation
detail dropped); MCQ 14 wording.
Expert check: Case II interest "1% of the total cost" read as 1% of the initial cost per year (as in 2021), repair cost treated as a
per-day (variable) cost as the paper says; short answer 3 uses hf = 4fLV^2/2gD (f as the friction coefficient, as in 2021), giving
20.4 m; Case I Q1 reads "velocity ratio (driven to driver) of 8" as the driven wheel running 8 times faster (driver 192 teeth,
150 rpm) - the printed text repeats itself, so please confirm.
Similar topics kept as their own questions: MCQ 4 (hydraulic ram: the 2021 new MCQ asks the principle of the hydraulic ram pump),
short answer 3 (head loss in a pipe: 2021 asks the same type with other numbers), Case II Q1-Q5 (hire-rate calculation: the 2021
Case II uses other values: Nu 20 lakhs, wage Nu 1,000).
No figures.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Agriculture Engineering): BCSE 2019, batch 1"
GROUP_TAG = "agriengg2019"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "agriculture-engineering"
ADDS_TO_PAPER = True  # 2025 is the latest Agriculture Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Technical Paper III, Agricultural Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Agriculture Engineering"

MCQ = r"""[
{
"n": 1,
"stem": "An instrument whose telescope can be revolve in both horizontal and vertical directions to measure angles and distance is called",
"opts": [
"Telescope",
"Theodolite",
"Compass",
"Chain"
]
},
{
"n": 2,
"stem": "The longest of the chain lines used in making a survey in generally regarded as",
"opts": [
"Tie line",
"Check line",
"Long line",
"Base line"
]
},
{
"n": 3,
"stem": "For land development with modern earth moving equipment, the cut-fill ratio should be",
"opts": [
"equal to 1",
"equal to 0",
"less than 1",
"greater than 1"
]
},
{
"n": 4,
"stem": "The equipment which can pump water to a higher elevation using water at low height but without the use of electrical power is called",
"opts": [
"Hydro ram",
"Wind pump",
"Solar pump",
"Electrical pump"
]
},
{
"n": 5,
"stem": "What is the formula used by the Farm Machinery Corporation while calculating the value of depreciation for the machines?",
"opts": [
"(Machine Cost-Salvage value)/ life in years",
"Machine cost/ life in years",
"Salvage value/ life in years",
"(Machine cost + salvage value)/ life in years"
]
},
{
"n": 6,
"stem": "The velocity of the paper floating on the water in the pipe is 2 m/min. The diameter of the water pipe is 4 m. Find out the approximate discharge in cubic meter/sec.",
"opts": [
"9 cubic m/ sec",
"18/30 cubic m/sec",
"33/30 cubic m/sec",
"3 cubic m/sec"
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
"stem": "Medium carbon steel has a carbon content of",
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
"same as the exhaust.",
"None of the above."
]
},
{
"n": 12,
"stem": "We cannot use antifreeze in our car in Samdrupjongkhar during summer for low engine performance since the water boiling point",
"opts": [
"remains the same.",
"increases.",
"decreases.",
"None of the above."
]
},
{
"n": 13,
"stem": "Machines have not been feasible in Bhutan as many of the areas are of steep slopes. If machines are to be used in such areas, the critical design criteria for feasibility is",
"opts": [
"machine quality.",
"tilt angle of the machine.",
"tilt angle of plough.",
"centre of gravity of the machine."
]
},
{
"n": 14,
"stem": "What is the machine design criteria while designing any types of threshers for use by the Bhutanese farmers?",
"opts": [
"Peripheral velocity of the threshing drum.",
"The diameter of the threshing drum.",
"The length of the threshing drum.",
"The revolution of the threshing drum."
]
},
{
"n": 15,
"stem": "The three technical mandates of Agriculture Machinery Centre are technology generation, training on farm machines and",
"opts": [
"sell of farm machines.",
"repair of farm machines.",
"standards and testing of farm machines.",
"hiring of farm machines."
]
},
{
"n": 16,
"stem": "Storage of grains is an important area of intervention needed in Bhutan. What is the primary factor for safe storage?",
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
"stem": "Find the peripheral velocity of the rice mill shaft in m/sec, if the diameter of the shaft is 10 cm and the revolution of the shaft is 60 RPM.",
"opts": [
"4.0 m/sec",
"0.314 m/sec",
"3.14 m/sec",
"0.40m/sec"
]
},
{
"n": 22,
"stem": "The volume of one kg dry air and the water vapour present in the air is called",
"opts": [
"specific volume.",
"air volume.",
"atmospheric volume.",
"calorific volume."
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
"stem": "Power tiller are very important for farmers in Bhutan. The permissible variation of diesel engine power when tested at Paro based on Bhutan National standard is",
"opts": [
"up to 30%",
"up to 25%",
"up to 35%",
"up to 20%"
]
},
{
"n": 27,
"stem": "The cam shaft is provided with fuel cam, intake cam and also exhaust cam. The function of the fuel cam is to",
"opts": [
"release fuel.",
"actuate the injection pump.",
"mix air and fuel.",
"lubrication in the chamber."
]
},
{
"n": 28,
"stem": "Under which Department is the Agriculture Machinery Centre placed?",
"opts": [
"Department of Agricultural Engineering",
"Department of Agricultural Production",
"Department of Agriculture",
"Department of Agricultural Marketing"
]
},
{
"n": 29,
"stem": "What is the recommended oil extraction method to extract maximum oil from the oil seeds?",
"opts": [
"Mechanical extraction",
"Solvent extraction",
"Impact extraction",
"Streaming extraction"
]
},
{
"n": 30,
"stem": "The most popular fencing in Bhutan for the past few years is",
"opts": [
"Bamboo fencing",
"Chain link fencing",
"Stone wall",
"Electric fencing"
]
}
]"""

KEY = {
    1: ("b", "A theodolite has a telescope that turns about horizontal and vertical axes to measure horizontal and vertical angles (and distances by stadia)."),
    4: ("a", "A hydraulic ram (hydram) uses the water-hammer effect of falling water to lift a part of the water to a higher level with no electricity or fuel."),
    5: ("a", "Straight-line depreciation per year = (machine cost - salvage value) / life in years."),
    14: ("a", "Peripheral (tip) speed of the threshing drum is the main design parameter: it decides threshing efficiency and grain damage."),
    22: ("a", "Specific (humid) volume is the volume in m³ of the mixture of 1 kg dry air and its water vapour."),
    27: ("b", "The fuel cam on the camshaft pushes the plunger of the injection pump to deliver fuel at the right time."),
}
FIX = {
    1: {"stem": "An instrument whose telescope can be revolved in both horizontal and vertical directions to measure angles and distances is called a"},
    5: {"stem": "Which formula is used to calculate the yearly (straight-line) depreciation of a farm machine?"},
    14: {"stem": "Which is the main design criterion when designing any type of thresher for farmers?"},
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "Water flows through a pipe of cross-sectional area 0.05 m² at a velocity of 2 m/s. The discharge is", ["0.025 m³/s", "0.1 m³/s", "0.4 m³/s", "1.0 m³/s"], "b", "Q = A × V = 0.05 × 2 = 0.1 m³/s."),
    new_mcq(2, T, "Cast iron breaks suddenly under load without much bending or stretching. This property is called", ["brittleness", "ductility", "malleability", "resilience"], "a", "Brittle materials fracture with little plastic deformation; cast iron is hard but brittle."),
    new_mcq(3, T, "Which of the following steels has the highest carbon content?", ["Mild steel", "Medium carbon steel", "High carbon steel", "Wrought iron"], "c", "High carbon steel has about 0.6-1.5% carbon; mild steel and wrought iron have much less."),
    new_mcq(4, T, "The main function of the radiator in a liquid-cooled tractor engine is to", ["cool the hot coolant by passing air over it", "store the fuel", "filter the lubricating oil", "charge the battery"], "a", "Hot coolant flows through the radiator tubes and is cooled by the air drawn by the fan."),
    new_mcq(5, T, "In farm machinery costing, the costs that do not depend on how many hours the machine is used, such as depreciation, interest and shelter, are called", ["fixed costs", "variable costs", "operating costs", "repair costs"], "a", "Fixed (ownership) costs go on whether or not the machine is used; variable costs (fuel, repair, labour) depend on use."),
    new_mcq(6, T, "Drying paddy too fast at a high air temperature mainly causes", ["cracks in the grain, giving more broken rice in milling", "an increase in the yield of rice", "better germination of the seed", "a higher moisture content"], "a", "Quick drying sets up moisture gradients and stress, so the kernels develop fissures that break during milling."),
    new_mcq(7, T, "The fuel filter of a diesel engine is fitted mainly to", ["remove dirt and water from the fuel", "increase the compression ratio", "cool the fuel", "silence the exhaust"], "a", "Clean, water-free fuel protects the injection pump and nozzles from wear and blockage."),
    new_mcq(8, T, "The moisture content of grain on a wet basis is the weight of water divided by", ["the total weight of the wet grain", "the weight of the dry matter only", "the weight of the water plus 10%", "the volume of the grain"], "a", "Wet-basis moisture = water / (water + dry matter); dry-basis uses the dry matter only."),
    new_mcq(9, T, "A four-stroke engine needs how many revolutions of the crankshaft to complete one cycle?", ["One", "Two", "Three", "Four"], "b", "Four strokes (suction, compression, power, exhaust) take two crankshaft revolutions."),
    new_mcq(10, T, "A machine that places seed in rows at a uniform depth and spacing is called a", ["seed drill", "rotavator", "reaper", "thresher"], "a", "A seed drill meters and places seed in furrows at a set seed rate, depth and row spacing."),
    new_mcq(11, T, "The ends of wooden fence posts that go into the ground are usually treated with preservative or tar mainly to", ["prevent rotting by moisture and insects", "make them heavier", "make the fence electric", "paint them a bright colour"], "a", "Preservative protects the buried part from decay and termites, extending the life of the fence."),
    saq(2, T, "Explain the following agricultural term: Reaper. (5 marks)",
        [("What a reaper is: a machine that cuts standing crop", 1), ("Types: manual, walk-behind/ tractor-mounted, vertical conveyor reaper, reaper-binder, windrower", 1), ("Main parts and working: cutter bar, pickup/ conveyor, power drive, laid in a row or tied", 2), ("Advantages: saves labour and time, reduces harvest losses; limitations on steep slopes", 1)],
        """A reaper is a machine that cuts the standing crop (paddy, wheat, barley and similar) at the base and lays it in a row (windrow) or delivers it in a bundle, replacing the sickle.
Types: small walk-behind (power-tiller or self-propelled) reapers, tractor-mounted reapers, vertical conveyor reapers that lay the crop neatly, reaper-binders that also tie bundles, and windrowers.
Working: the crop is held by divider and guard fingers, cut by a reciprocating knife (cutter bar), moved sideways or backwards by conveyor belts or a star wheel and laid on the ground in a neat row to dry before it is threshed.
Advantages: it saves labour and time at harvest and reduces grain loss; a reaper can harvest one hectare in a few hours against many man-days by hand. Limitations: it needs level and reasonably large fields, so it is less suitable for small terraces and steep slopes."""),
    saq(3, T, "Find the head loss due to friction in metres in a pipe of 10 cm diameter and 500 m length when water flows through it with a velocity of 2 m/s. Take f = 0.005. (5 marks)",
        [("Darcy-Weisbach: hf = 4fLV²/(2gD)", 2), ("Substitution: 4 × 0.005 × 500 × 2² / (2 × 9.81 × 0.10)", 2), ("hf ≈ 20.4 m of water", 1)],
        """Darcy-Weisbach (with f the friction coefficient): hf = 4fLV²/(2gD)
= (4 × 0.005 × 500 × 2²) / (2 × 9.81 × 0.10)
= 40 / 1.962 ≈ 20.4 m of water.
(If f were the Darcy friction factor, hf = fLV²/2gD = 5.1 m; the small value 0.005 shows it is the coefficient used with 4f.)"""),
    saq(4, T, """Name the functions of the following ploughing and tillage implements, which are important for farmers in our country:
a) Reversible plough (1 mark)
b) Disc plough (1 mark)
c) Tines (1.5 marks)
d) Rotavator (1.5 marks)""",
        [("a) Turns the furrow slice to the same side on every pass (two sets of bottoms), no dead furrows, suits terraces and slopes", 1), ("b) Rotating concave steel discs cut, lift and turn the soil; works in hard, dry, stony or sticky soil", 1),
         ("c) Pointed teeth on cultivators/ harrows/ chisel ploughs that loosen and break the soil without inversion, remove weeds", 1.5), ("d) Power-driven rotating blades that chop and pulverise the soil in one pass; seedbed preparation, mixes residue", 1.5)],
        """a) Reversible plough: it has two sets of bottoms (left and right turning) that can be changed over at the end of each run, so the soil is always turned to the same side. There are no dead furrows or back furrows, which is very useful on terraces and sloping fields.
b) Disc plough: it uses large, rotating concave steel discs that cut, lift and turn the soil. It works well in hard, dry, sticky or stony soils and where there are roots and stumps, where a mouldboard plough would not penetrate or would choke.
c) Tines: the pointed, curved or straight teeth of cultivators, spring-tooth harrows and chisel ploughs. They loosen and break up the soil to a depth without turning it, open it for water and air, break the hard pan and uproot weeds.
d) Rotavator (rotary tiller): a power take-off or engine driven shaft with L-shaped blades that cuts, chops and pulverises the soil and mixes crop residue in a single pass, giving a fine seedbed quickly; useful for power tillers and tractors."""),
]
C1 = "CASE I (farm machinery, tillage and power transmission)"
C2 = """CASE II
A farmer in Bhutan wants to hire out his tractor and make an income. He paid Nu 10 lakhs for the tractor and its implement. The life span of the machine is 10 years. Take the salvage value as 10% of the initial cost, interest as 1% of the total cost and shelter as 0.5% of the initial cost. He wants to operate his tractor for 100 days in a year. The repair cost is 10% of the initial cost yearly, and the repair cost per day is found by dividing it by the total working days. The operator's wage is Nu 700 per day. The machine operates for 8 hours daily. It consumes 15 litres of fuel per day and the fuel costs Nu 60 per litre. The lubrication cost is 1% of the fuel cost. The total cost in a year is converted to a cost per day based on the total operating days."""
Q += case("agriengg2019", 1, T, C1, [
    ("Question 1: A motion is to be transmitted by two spur wheels on parallel shafts with a velocity ratio (driven to driver) of 8. The driven shaft has to rotate at 1,200 rpm and the gear wheel on it has 24 teeth. (i) How many teeth must the driver have? (ii) With what speed must the driver rotate? (iii) What is the spacing (centre distance) between the shafts, if the spur wheels have a module of 12.7 mm (12.7 mm of pitch circle diameter per tooth)?", 25,
     [("(i) Teeth ratio equals speed ratio: T₁ = 24 × 8 = 192 teeth", 8), ("(ii) N₁ = 1200/8 = 150 rpm", 7), ("(iii) D₁ = 192 × 12.7 = 2,438.4 mm; D₂ = 24 × 12.7 = 304.8 mm", 5), ("(iii) Centre distance = (D₁ + D₂)/2 = 1,371.6 mm", 5)],
     """Velocity ratio (driven to driver) = N₂/N₁ = T₁/T₂ = 8, where 1 is the driver and 2 the driven wheel.
(i) T₁ = 8 × T₂ = 8 × 24 = 192 teeth on the driver.
(ii) N₁ = N₂/8 = 1200/8 = 150 rpm.
(iii) Pitch circle diameter = module × number of teeth. D₁ = 12.7 × 192 = 2,438.4 mm; D₂ = 12.7 × 24 = 304.8 mm. Spacing between shafts = (D₁ + D₂)/2 = (2,438.4 + 304.8)/2 = 1,371.6 mm (about 1.37 m)."""),
    ("Question 2: Explain the following terms: (i) minimum tillage system; (ii) zero tillage; (iii) plough share; (iv) landslide (of a plough); (v) sub-soiler. [5 marks each]", 25,
     [("(i) Minimum tillage: fewest, shallowest operations needed for seedbed; saves cost, fuel, soil structure and moisture", 5), ("(ii) Zero tillage: seed placed directly in undisturbed soil (with residue) using a special drill; herbicide for weeds", 5),
      ("(iii) Plough share: the cutting part at the bottom of the plough that penetrates and cuts the furrow slice horizontally", 5), ("(iv) Landslide: flat plate at the plough bottom that presses against the furrow wall and takes the side thrust, keeps the plough steady", 5),
      ("(v) Sub-soiler: deep-working tine implement that breaks the hard pan below plough depth (45-60 cm) without inverting soil", 5)],
     """(i) Minimum tillage: the soil is tilled only as much as is needed to make a seedbed and get a crop established, by combining operations or using fewer and shallower passes. It saves fuel, time and cost, reduces erosion and moisture loss and protects soil structure.
(ii) Zero tillage: no primary or secondary tillage; seed (and fertiliser) is placed directly in a narrow slot in the undisturbed soil and the crop residue is left on the surface, using a zero-till drill. Weeds are controlled with herbicide or mulch. It saves cost, time and moisture and reduces erosion.
(iii) Plough share: the lowest, pointed cutting part of the plough bottom. It enters the soil and cuts the furrow slice horizontally from the soil below so the mouldboard can lift and turn it.
(iv) Landslide: the flat plate at the lower side of the plough bottom (on the land side) that slides against the vertical furrow wall; it takes the side thrust from the soil pressing on the mouldboard and keeps the plough running straight and steady.
(v) Sub-soiler: a heavy implement with one or more strong narrow tines that works at 40-60 cm depth. It breaks the hard pan or compacted layer below the normal ploughing depth without turning the soil, improving drainage, water storage and root penetration."""),
])
Q += case("agriengg2019", 2, T, C2, [
    ("Question 1: What should be the (i) salvage value; and (ii) yearly and daily depreciation cost?", 10,
     [("(i) Salvage value = 10% × 10,00,000 = Nu 1,00,000", 4), ("(ii) Depreciation = (10,00,000 - 1,00,000)/10 = Nu 90,000 per year", 3), ("(ii) Per day = 90,000/100 = Nu 900", 3)],
     """Initial cost P = Nu 10,00,000; life L = 10 years; 100 operating days a year.
(i) Salvage value S = 10% × 10,00,000 = Nu 1,00,000.
(ii) Straight-line depreciation = (P − S)/L = (10,00,000 − 1,00,000)/10 = Nu 90,000 per year = 90,000/100 = Nu 900 per day."""),
    ("Question 2: Find the fixed costs per year and per day.", 10,
     [("Depreciation Nu 90,000", 2), ("Interest 1% × 10,00,000 = Nu 10,000", 3), ("Shelter 0.5% × 10,00,000 = Nu 5,000", 3), ("Fixed cost = Nu 1,05,000 per year = Nu 1,050 per day", 2)],
     """Fixed costs are the costs of owning the tractor whether it is used or not.
Depreciation = Nu 90,000 per year. Interest = 1% × 10,00,000 = Nu 10,000 per year. Shelter = 0.5% × 10,00,000 = Nu 5,000 per year.
Total fixed cost = 90,000 + 10,000 + 5,000 = Nu 1,05,000 per year = 1,05,000/100 = Nu 1,050 per day."""),
    ("Question 3: Find the variable costs per day.", 10,
     [("Repair = 10% × 10,00,000/100 = Nu 1,000 per day", 3), ("Operator Nu 700 and fuel 15 × 60 = Nu 900", 4), ("Lubricant = 1% × 900 = Nu 9; total Nu 2,609 per day", 3)],
     """Variable costs depend on use: repair = 10% × 10,00,000 = Nu 1,00,000 a year, so Nu 1,000 per day; operator = Nu 700; fuel = 15 L × Nu 60 = Nu 900; lubricant = 1% × 900 = Nu 9.
Total variable cost = 1,000 + 700 + 900 + 9 = Nu 2,609 per day."""),
    ("Question 4: What is the operation cost per day (and per hour)?", 10,
     [("Operation cost = fixed + variable per day", 4), ("= 1,050 + 2,609 = Nu 3,659 per day", 4), ("Per hour (8 h) ≈ Nu 457", 2)],
     """Operation cost per day = fixed cost per day + variable cost per day = 1,050 + 2,609 = Nu 3,659 per day. For an 8-hour day this is 3,659/8 = Nu 457.4 per hour."""),
    ("Question 5: If you add 15% to the operation cost, what is the rate to be charged to farmers?", 10,
     [("15% margin = 0.15 × 3,659 = Nu 548.85", 4), ("Rate = 3,659 + 548.85 = Nu 4,207.85 per day", 4), ("About Nu 4,208 per day (about Nu 526 per hour)", 2)],
     """Add 15% to the operation cost: 3,659 × 1.15 = Nu 4,207.85, so the rate to charge is about Nu 4,208 per day, or Nu 4,207.85/8 ≈ Nu 526 per hour."""),
])
PATTERN = STANDARD
