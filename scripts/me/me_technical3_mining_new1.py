"""ME Technical Paper III (Subject Specialisation Paper), Mining: NEW questions, batch 1.
Written by Claude (not from a real paper) to add fresh-mock questions for specialisation `mining`: 86 MCQs only, spread over
topics the existing mining questions cover least (geology and minerals, surveying and maps, rock mechanics and slopes,
underground methods, ventilation and mine gases, safety statistics, mineral processing, equipment productivity, mine
economics, reserve estimation, dewatering, acid mine drainage). Bhutan-specific rules were deliberately left out because
they could not be confirmed. Every item is marked new, flagged for editors, and records no past-paper appearance
(SOURCE year is None). All numerical answers were computed with python3. Facts checked with web search summaries
(full pages were not opened): methane explosive range and the damps (CDC / Wikipedia mine gas), plane-failure conditions
(UBC EOSC 433), ball-mill critical speed (Siemens paper and others), LTIFR (WorkSafe WA), acid mine drainage (Minnesota
DNR report). Everything is in Claude's own words. Answer keys: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, new_mcq = _c["RUBRIC"], _c["STANDARD"], _c["new_mcq"]

BATCH = "ME Paper III (Technical, Mining): new questions, batch 1"
GROUP_TAG = "miningnew1"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "mining"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Mining"
T = TOPIC

S_CH4 = "Source: CDC/NIOSH mine gas training documents https://stacks.cdc.gov/view/cdc/221183/cdc_221183_DS1.pdf ; Wikipedia, Mine gas https://en.wikipedia.org/wiki/Mine_gas (search summaries only)"
S_PLANE = "Source: UBC EOSC 433, Kinematic analysis of rock slopes https://www.eoas.ubc.ca/courses/eosc433/lecture-material/L4-KinematicAnalysis.pdf (search summary only)"
S_BALL = "Source: ball-mill critical speed Nc = 42.3/sqrt(D), D in metres, from several engineering pages (e.g. Siemens process paper https://assets.new.siemens.com/siemens/assets/api/uuid:5ea61b691b2c1b659661c10f68e404929b6c317f/the-engineering-and-process-effects.pdf); search summary only"
S_LTI = "Source: WorkSafe Western Australia, Mine safety performance 2023-24 (LTIFR = lost time injuries per million hours) https://www.worksafe.wa.gov.au/system/files/documents/2025-11/MS_PO_Safety-performance-2023-24_0.pdf"
S_AMD = "Source: Minnesota DNR/Legislative Reference Library report on acid generation from sulfide mine waste https://www.lrl.mn.gov/docs/2024/Other/241369.pdf (search summary only)"

# (stem, options [correct first], explanation, issues)
_M = [
# ---- geology and minerals
("The strike of an inclined rock bed is best described as:", ["the direction of a horizontal line drawn on the bedding plane", "the direction in which the bed dips most steeply", "the angle the bed makes with the horizontal", "the direction of the true north on the map"], "Strike is the compass direction of a horizontal line on the bed; dip direction is at right angles to it, and dip is the steepest angle below horizontal.", []),
("In a normal fault, the hanging wall has moved:", ["downward relative to the footwall", "upward relative to the footwall", "sideways only, with no vertical movement", "in the same direction and distance as the footwall"], "Normal faults form under tension; the block above the inclined fault plane (hanging wall) slides down. In a reverse fault it moves up.", []),
("Marble is formed by metamorphism of:", ["limestone", "sandstone", "granite", "shale"], "Heat and pressure recrystallise the calcite of limestone into marble; sandstone gives quartzite and shale gives slate.", []),
("Slate is a metamorphic rock derived mainly from:", ["shale or mudstone", "limestone", "quartz sandstone", "basalt"], "Low-grade metamorphism of clay-rich shale produces slate, which splits into thin sheets along cleavage.", []),
("The chief ore mineral of tin is:", ["cassiterite", "chalcopyrite", "galena", "sphalerite"], "Cassiterite (SnO2) is the main tin ore; chalcopyrite is a copper ore, galena lead and sphalerite zinc.", []),
("Chalcopyrite is an important ore of which metal?", ["copper", "tin", "zinc", "aluminium"], "Chalcopyrite (CuFeS2) is the most widespread copper ore mineral.", []),
("The streak (colour of the powder) of hematite is:", ["reddish brown", "black", "white", "bright green"], "Hematite can look steel-grey or black in lump form but always leaves a red-brown streak, which is used to tell it from magnetite (black streak).", []),
("Placer deposits are formed mainly by:", ["concentration of heavy, durable minerals by flowing water", "cooling of magma deep in the crust", "evaporation of sea water", "metamorphism of coal seams"], "Streams sort grains by density, leaving heavy minerals such as gold, cassiterite or magnetite in gravels.", []),
("A mineral that splits easily into thin flat sheets, like mica, shows:", ["perfect cleavage in one direction", "conchoidal fracture", "no cleavage", "cubic cleavage"], "Mica has one perfect cleavage direction, so it separates into thin sheets.", []),
("A coal sample has 5% moisture, 30% volatile matter and 12% ash. Its fixed carbon is:", ["53%", "47%", "58%", "65%"], "Fixed carbon = 100 - (5 + 30 + 12) = 53%.", []),
("Metallurgical coke is made from coking coal by:", ["heating it strongly in the absence of air", "burning it in excess air", "crushing and washing it only", "soaking it in oil"], "Carbonisation drives off the volatile matter and leaves a hard, porous carbon residue used in blast furnaces.", []),
("The gross calorific value of a coal sample is determined in a laboratory using a:", ["bomb calorimeter", "pycnometer", "Los Angeles abrasion machine", "Brinell tester"], "The sample is burnt in oxygen inside a sealed bomb and the heat released is measured.", []),
("An iron ore body has a density of 3.2 t/m3. Its tonnage factor (volume per tonne) is about:", ["0.31 m3/t", "3.2 m3/t", "0.69 m3/t", "1.6 m3/t"], "Tonnage factor = 1/density = 1/3.2 = 0.3125 m3 per tonne.", []),
# ---- surveying and maps
("Two points on a uniform slope are 200 m apart horizontally, and the contours show that the second is 30 m higher than the first. The gradient is:", ["15 percent", "6.7 percent", "30 percent", "1.5 percent"], "Gradient = rise/run = 30/200 = 0.15 = 15 percent (about 1 in 6.7).", []),
("Contour lines on a topographic map can meet or cross each other only where there is:", ["a vertical cliff or overhang", "a gentle slope", "a river bed", "a flat plateau"], "Contours represent different heights, so they merge only on a vertical face and cross only where the ground overhangs.", []),
("A theodolite is mainly used to measure:", ["horizontal and vertical angles", "only vertical heights by rod readings", "only the density of rock", "magnetic field intensity"], "A theodolite has horizontal and vertical graduated circles and is used for angular measurements in mine surveys.", []),
("With the dumpy level set up, the backsight on a bench mark of RL 100.000 m reads 1.525 m and the foresight on a new point reads 2.375 m. The RL of the new point is:", ["99.150 m", "100.850 m", "101.525 m", "96.100 m"], "HI = 100.000 + 1.525 = 101.525 m; RL = HI - foresight = 101.525 - 2.375 = 99.150 m.", []),
("The back bearing of a line whose forward bearing is 125 degrees is:", ["305 degrees", "55 degrees", "235 degrees", "125 degrees"], "Back bearing = forward bearing + 180 degrees when the forward bearing is below 180: 125 + 180 = 305 degrees.", []),
("The back bearing of a line whose forward bearing is 285 degrees is:", ["105 degrees", "75 degrees", "195 degrees", "465 degrees"], "When the forward bearing exceeds 180 degrees, subtract 180: 285 - 180 = 105 degrees.", []),
("A map has a representative fraction of 1:50 000. A road measures 4 cm on the map. Its ground length is:", ["2 km", "200 m", "20 km", "12.5 km"], "4 cm x 50 000 = 200 000 cm = 2000 m = 2 km.", []),
("Offsets from a base line to a quarry boundary, taken every 5 m, are 2, 4, 6, 4 and 2 m. Using the trapezoidal rule the area between the base line and boundary is:", ["80 m2", "90 m2", "100 m2", "72 m2"], "Area = 5 x [(2 + 2)/2 + 4 + 6 + 4] = 5 x 16 = 80 m2.", []),
("Two cross-sections of a pit ramp 30 m apart have areas 100 m2 and 140 m2. By the average end area method, the volume between them is:", ["3600 m3", "7200 m3", "2400 m3", "4200 m3"], "Volume = (100 + 140)/2 x 30 = 3600 m3.", []),
("A total station differs from an ordinary theodolite because it also:", ["measures distance electronically", "measures only gravity", "needs no tripod", "measures only vertical angles"], "A total station combines a theodolite with an electronic distance meter and records the data.", []),
# ---- drilling and blasting
("In a down-the-hole (DTH) drill, the percussive hammer is located:", ["just behind the bit at the bottom of the hole", "on the rig mast at the top", "in the compressor", "in the dust collector"], "The hammer follows the bit down the hole, so blows reach the rock without energy loss along long rods.", []),
("A drill makes a 12 m hole in 15 minutes of actual drilling. The penetration rate is:", ["48 m/h", "0.8 m/h", "180 m/h", "12 m/h"], "12 m in 0.25 h = 48 m per hour.", []),
("With a spacing to burden ratio of 1.25 and a burden of 3.0 m, the spacing is:", ["3.75 m", "2.4 m", "4.25 m", "1.25 m"], "Spacing = 1.25 x 3.0 = 3.75 m.", []),
("A bench has burden 3 m, spacing 3.6 m and height 10 m. If each hole carries 54 kg of explosive, the powder factor is:", ["0.50 kg/m3", "2.0 kg/m3", "0.18 kg/m3", "5.4 kg/m3"], "Volume per hole = 3 x 3.6 x 10 = 108 m3; 54/108 = 0.5 kg per m3.", []),
("Millisecond delay detonators are mainly used to:", ["limit the charge fired at one instant and so reduce vibration", "make the explosive more sensitive", "increase the air blast", "avoid the need for stemming"], "Firing holes in sequence keeps the maximum instantaneous charge small, which lowers ground vibration and improves fragmentation.", []),
("The explosive core of detonating cord is usually:", ["PETN", "ammonium nitrate prills", "black powder", "nitroglycerine gel"], "Detonating cord has a PETN core in a textile or plastic sheath and detonates at several thousand metres per second.", []),
("Twenty electric detonators of 2 ohm each are connected in series with 5 ohm of firing line. If each detonator needs 1.5 A, the minimum supply voltage is:", ["67.5 V", "45 V", "112.5 V", "3.4 V"], "Total resistance = 20 x 2 + 5 = 45 ohm; V = I R = 1.5 x 45 = 67.5 V.", []),
("An explosive with a strongly negative oxygen balance tends to produce:", ["large amounts of toxic carbon monoxide fumes", "only carbon dioxide and water", "excess oxygen", "no gas at all"], "With too little oxygen the fuel burns incompletely, so carbon monoxide (and sometimes nitric oxides) forms in the fumes.", []),
("The scaled distance in blast vibration control is calculated as distance divided by the:", ["square root of the charge per delay", "charge per delay squared", "hole diameter", "bench height"], "Scaled distance SD = D/sqrt(Q); for D = 100 m and Q = 25 kg it is 100/5 = 20.", []),
("The unit commonly used to express peak particle velocity from blasting is:", ["mm/s", "kg/m3", "dB(A)", "MPa"], "Peak particle velocity is a speed of ground motion and is reported in mm/s.", []),
("In tunnel blasting with a burn or wedge cut, the holes fired first are the:", ["cut holes", "contour (perimeter) holes", "lifters at the end", "stemming holes"], "Cut holes open a cavity in the face so later holes have a free face to break towards.", []),
("A tunnel round of 24 holes each 3.0 m deep achieves a pull of 90 percent. The advance per round is:", ["2.7 m", "3.0 m", "3.3 m", "0.9 m"], "Advance = 0.90 x 3.0 = 2.7 m.", []),
("The usual fuel carried in the core of safety fuse is:", ["black powder", "PETN", "TNT", "ammonium nitrate"], "Safety fuse has a black-powder core that burns at a steady rate to carry fire to a detonator.", []),
# ---- underground mining and rock mechanics
("In shrinkage stoping, the broken ore is:", ["left in the stope to serve as a working floor, then drawn off at the end", "removed completely after each blast", "replaced by waste fill at once", "left on the surface"], "Part of the swelled ore is drawn to make head room; the rest supports the walls and platform until the stope is finished.", []),
("Block caving is best suited to:", ["a massive, low-grade orebody in rock that cave and break readily", "a thin steeply dipping vein in very strong rock", "a shallow flat coal seam", "a small pocket of gemstones"], "Caving relies on undercutting a large block so that it fails under its own weight and is drawn through chutes.", []),
("The main function of rock bolts in a tunnel roof is to:", ["reinforce the rock mass by tying loose layers to stronger rock", "ventilate the tunnel", "drain water", "mark the survey line"], "Bolts clamp or suspend rock layers so that the rock mass carries load itself.", []),
("Room pillars 10 m square are left at 30 m centres in both directions. The extraction ratio is about:", ["89 percent", "67 percent", "33 percent", "11 percent"], "Pillar area ratio = (10/30)^2 = 0.111, so extraction = 1 - 0.111 = 0.889, about 89 percent.", []),
("By tributary area theory, a pillar at 300 m depth (unit weight 25 kN/m3) in a panel with extraction ratio 0.80 carries an average stress of:", ["37.5 MPa", "7.5 MPa", "9.4 MPa", "30 MPa"], "Cover stress = 25 x 300 = 7500 kPa = 7.5 MPa; pillar stress = 7.5/(1 - 0.80) = 37.5 MPa.", []),
("The vertical stress at 400 m depth in rock of unit weight 27 kN/m3 is about:", ["10.8 MPa", "1.08 MPa", "108 MPa", "67 MPa"], "sigma_v = unit weight x depth = 27 x 400 = 10 800 kPa = 10.8 MPa.", []),
("A 120 cm core run gives pieces of 25, 8, 15, 30, 12 and 6 cm. The RQD is about:", ["68 percent", "100 percent", "50 percent", "85 percent"], "Only pieces longer than 10 cm count: 25 + 15 + 30 + 12 = 82 cm; 82/120 = 68 percent.", []),
("Poisson's ratio of a rock is defined as the ratio of:", ["lateral strain to axial strain", "axial stress to lateral stress", "density to hardness", "shear strength to tensile strength"], "Poisson's ratio measures how much the rock expands sideways for a given axial shortening.", []),
("For plane failure of a rock slope, the sliding discontinuity must dip:", ["less steeply than the slope face but more steeply than its friction angle", "more steeply than the slope face", "less steeply than its friction angle", "in the opposite direction to the face"], "It must daylight in the face (dip below face angle) and be steeper than the friction angle so that sliding is possible.", [S_PLANE]),
("A dry, cohesionless infinite slope of 25 degrees on a plane with friction angle 35 degrees has a factor of safety of about:", ["1.5", "0.7", "3.0", "2.5"], "FS = tan(35)/tan(25) = 0.700/0.466 = 1.50.", []),
("Wedge failure of a rock slope involves sliding along:", ["the line where two discontinuity planes intersect", "a single horizontal bedding plane only", "the topsoil layer", "a curved circular surface in clay"], "Two intersecting planes form a wedge that slides along their line of intersection when it daylights.", []),
("Toppling failure is most typical of rock that is:", ["split into steeply dipping slabs or columns", "massive and unjointed", "flat-lying shale", "loose sand"], "Steeply dipping blocks rotate forward about their base like falling books.", []),
("Water in the joints of a rock slope reduces its stability mainly because it:", ["raises pore pressure and lowers effective normal stress", "increases the rock's unit weight to zero", "raises the friction angle", "adds cohesion"], "Higher water pressure reduces the effective normal force on the joint, so frictional resistance drops.", []),
("Horizontal drain holes drilled into a pit wall are used to:", ["lower water pressure behind the slope", "increase the slope angle", "store explosives", "measure vibration"], "They let groundwater drain out of the slope, which improves its stability.", []),
# ---- ventilation, gases, safety
("Methane (firedamp) in mine air is explosive when its concentration is roughly:", ["5 to 15 percent", "0.5 to 1.5 percent", "20 to 40 percent", "50 to 80 percent"], "Below about 5 percent there is too little fuel and above about 15 percent too little oxygen; some sources quote 4 to 16 percent.", [S_CH4]),
("In mining terminology, whitedamp is:", ["carbon monoxide", "methane", "oxygen-deficient air rich in carbon dioxide", "hydrogen sulphide only"], "Whitedamp is the poisonous carbon monoxide produced by fires and incomplete combustion.", [S_CH4]),
("Blackdamp (stythe) is dangerous mainly because it:", ["is low in oxygen and rich in carbon dioxide and nitrogen", "is highly explosive at 1 percent", "is a strong acid", "is radioactive"], "It does not burn; it causes suffocation by displacing oxygen.", [S_CH4]),
("A tunnel of cross-section 12 m2 has an average air velocity of 0.5 m/s. The airflow is:", ["6 m3/s", "24 m3/s", "2.4 m3/s", "12.5 m3/s"], "Q = A x v = 12 x 0.5 = 6 m3/s.", []),
("A dead-end drive far from the main airway is usually ventilated by:", ["auxiliary fan and duct", "natural diffusion only", "closing all doors", "a water curtain only"], "An auxiliary fan with a flexible duct carries fresh air to the face of a heading.", []),
("The lost time injury frequency rate (LTIFR) is based on lost time injuries per:", ["million hours worked", "thousand tonnes mined", "hundred workers per day", "kilometre of tunnel"], "LTIFR = (lost time injuries x 1 000 000) / hours worked.", [S_LTI]),
("A mine records 4 lost time injuries in 800 000 hours worked. Its LTIFR is:", ["5.0", "0.5", "50", "3.2"], "4 x 1 000 000 / 800 000 = 5.0.", [S_LTI]),
("In the hierarchy of hazard control, the most effective measure is:", ["eliminating the hazard", "issuing personal protective equipment", "giving warning signs", "training workers only"], "Elimination removes the hazard at source, ahead of substitution, engineering controls, administrative controls and PPE.", []),
("Spontaneous heating of stockpiled coal is caused by:", ["slow oxidation of the coal at ordinary temperature", "radioactivity", "freezing of moisture", "magnetic attraction"], "Oxidation releases heat; if the heat cannot escape, temperature rises until the coal may ignite.", []),
("Silicosis is caused by breathing dust containing:", ["fine crystalline silica", "limestone only", "water vapour", "sulphur dioxide"], "Respirable crystalline silica scars the lung tissue, a particular risk in drilling and crushing quartz-rich rock.", []),
("Acid mine drainage is mainly caused by the oxidation of:", ["pyrite and other sulphide minerals", "quartz", "limestone", "gypsum"], "Sulphide oxidation in the presence of air and water produces sulphuric acid and dissolved iron.", [S_AMD]),
# ---- mineral processing
("The first (primary) crushing of run-of-mine rock is commonly done in a:", ["jaw crusher", "ball mill", "flotation cell", "hydrocyclone"], "Jaw or gyratory crushers take large lumps; ball and rod mills are for fine grinding.", []),
("Rock fed to a crusher at 400 mm is crushed to a product of 50 mm. The reduction ratio is:", ["8", "0.125", "350", "20"], "Reduction ratio = feed size / product size = 400/50 = 8.", []),
("The critical speed of a ball mill of 3 m internal diameter is about (Nc = 42.3/sqrt(D), D in metres):", ["24.4 rpm", "14.1 rpm", "73.3 rpm", "126.9 rpm"], "Nc = 42.3/sqrt(3) = 42.3/1.732 = 24.4 rpm.", [S_BALL]),
("Froth flotation separates minerals mainly by differences in:", ["surface wettability", "colour", "magnetic permeability", "melting point"], "Collectors make wanted mineral surfaces water-repellent so that they attach to air bubbles and rise.", []),
("A plant treats 1000 t of ore at 2 percent metal and produces 100 t of concentrate at 15 percent. The recovery is:", ["75 percent", "15 percent", "133 percent", "7.5 percent"], "Metal in concentrate = 100 x 0.15 = 15 t; in feed = 1000 x 0.02 = 20 t; recovery = 15/20 = 75 percent.", []),
("A plant converts 5000 t of feed into 250 t of concentrate. The ratio of concentration is:", ["20", "0.05", "4750", "250"], "Ratio of concentration = feed mass / concentrate mass = 5000/250 = 20.", []),
("Jigs and shaking tables concentrate minerals mainly by differences in:", ["specific gravity", "electrical charge", "surface chemistry", "colour"], "They are gravity concentrators that stratify particles by density in flowing water.", []),
# ---- equipment productivity
("A hydraulic backhoe excavator is best suited to dig:", ["below the level of the machine tracks", "only at great height", "only on conveyor belts", "only under water"], "The backhoe bucket digs towards the machine from below its base level; a front shovel digs a face above its tracks.", []),
("A shovel with a 4 m3 bucket, fill factor 0.85, 25 s cycle and 50 working minutes per hour loads about:", ["408 m3/h (loose)", "490 m3/h", "144 m3/h", "816 m3/h"], "Cycles per hour = 3600/25 = 144; 144 x 4 x 0.85 = 489.6 m3/h; times 50/60 gives 408 m3/h.", []),
("A truck carries 40 t per trip, with a cycle time of 30 minutes and 50 working minutes per hour. Its hourly production is about:", ["66.7 t/h", "80 t/h", "40 t/h", "100 t/h"], "Trips per hour = 60/30 x 50/60 = 1.667; 1.667 x 40 = 66.7 t/h.", []),
("A haul road has a rolling resistance of 2.5 percent and an adverse (uphill) grade of 6 percent. The total resistance is:", ["8.5 percent", "3.5 percent", "15 percent", "6 percent"], "Total resistance = rolling resistance + grade resistance = 2.5 + 6 = 8.5 percent.", []),
("A machine is scheduled for 600 hours, of which 90 hours are lost to breakdowns. Its mechanical availability is:", ["85 percent", "15 percent", "90 percent", "60 percent"], "Availability = (600 - 90)/600 = 0.85.", []),
# ---- mine economics
("A project costs 1000 now and returns 400, 500 and 600 at the end of years 1, 2 and 3. At a 10 percent discount rate the NPV is about:", ["228", "500", "100", "1500"], "400/1.1 + 500/1.21 + 600/1.331 = 363.6 + 413.2 + 450.8 = 1227.6; minus 1000 = 227.6.", []),
("An equipment costs 50 million, has a salvage value of 5 million and a life of 10 years. Straight-line depreciation per year is:", ["4.5 million", "5.0 million", "5.5 million", "0.45 million"], "(50 - 5)/10 = 4.5 million per year.", []),
("Fixed cost is 6 million per year, selling price 800 per tonne and variable cost 500 per tonne. The break-even output is:", ["20 000 t", "7 500 t", "12 000 t", "46 000 t"], "Break-even = fixed cost / (price - variable cost) = 6 000 000/300 = 20 000 t.", []),
("Mining one tonne of ore gives 600 margin before stripping, and removing one tonne of waste costs 100. The break-even stripping ratio is:", ["6 : 1", "0.17 : 1", "700 : 1", "60 : 1"], "Break-even stripping ratio = 600/100 = 6 tonnes of waste per tonne of ore.", []),
("A deposit holds 15 Mt in place, 90 percent is recoverable, and production is 0.54 Mt per year. The mine life is:", ["25 years", "27.8 years", "30 years", "22.5 years"], "Recoverable = 15 x 0.9 = 13.5 Mt; 13.5/0.54 = 25 years.", []),
("100 t of ore at 4 percent metal is diluted with 10 t of waste carrying no metal. The diluted grade is about:", ["3.64 percent", "4.0 percent", "3.0 percent", "3.96 percent"], "Metal = 100 x 4 = 400 units; mass = 110 t; grade = 400/110 = 3.64 percent.", []),
("Raising the cut-off grade of a deposit generally:", ["decreases the ore tonnage and raises its average grade", "increases the ore tonnage and lowers its grade", "leaves both unchanged", "increases both tonnage and grade"], "Fewer blocks qualify as ore, but those that do are richer.", []),
# ---- reserve estimation and sampling
("A tabular ore body covers 20 000 m2, is 5 m thick and has a density of 2.7 t/m3. The tonnage is:", ["270 000 t", "100 000 t", "540 000 t", "27 000 t"], "Volume = 20 000 x 5 = 100 000 m3; tonnage = 100 000 x 2.7 = 270 000 t.", []),
("Drill holes intersect ore of 2 m at 3 percent, 3 m at 1 percent and 5 m at 2 percent. The thickness-weighted grade is:", ["1.9 percent", "2.0 percent", "2.5 percent", "1.0 percent"], "(2 x 3 + 3 x 1 + 5 x 2)/10 = 19/10 = 1.9 percent.", []),
("In the polygon (polygon of influence) method of reserve estimation, each drill hole is given:", ["an area bounded by perpendicular bisectors to neighbouring holes", "an equal share of a circle of fixed radius", "the grade of the richest hole", "no area at all"], "Each hole's value is assumed to apply to the polygon nearer to it than to any other hole.", []),
("Kriging is a technique used in mining to:", ["estimate grade at unsampled points with minimum estimation variance", "measure rock hardness", "calculate haul road gradients", "design blast delays"], "Kriging uses the spatial correlation (variogram) of samples to give weighted-average estimates and an estimation error.", []),
# ---- dewatering
("The power needed for a pump delivering 0.05 m3/s against 60 m head with an efficiency of 70 percent is about:", ["42 kW", "29 kW", "60 kW", "2.1 kW"], "P = 1000 x 9.81 x 0.05 x 60/0.7 = 42 043 W, about 42 kW.", []),
("The rational method gives a peak runoff of 0.6 (coefficient) x 80 mm/h x 5 ha with Q = C i A / 360 as:", ["0.67 m3/s", "2400 m3/s", "6.7 m3/s", "0.067 m3/s"], "Q = 0.6 x 80 x 5/360 = 0.667 m3/s (i in mm/h and A in ha).", []),
]
assert len(_M) == 86, len(_M)

def _rot(i, o):
    k = (i * 3 + i // 4) % 4
    ok = o[0]; rest = o[1:]
    return rest[:k] + [ok] + rest[k:], "abcd"[k]

Q = []
for i, (s, o, e, iss) in enumerate(_M):
    o2, l2 = _rot(i, list(o))
    Q.append(new_mcq(i + 1, T, s, o2, l2, e, issues=iss))

PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 5, "marks_each": 5, "answer_any": None},
    {"title": "Section B: Case study (answer either Option I or Option II)", "type": "passage", "count": 2, "marks_each": 45, "answer_any": 1},
]
