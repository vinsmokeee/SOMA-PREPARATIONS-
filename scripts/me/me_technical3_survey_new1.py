"""ME Technical Paper III (Subject Specialisation Paper), Survey Engineering: NEW questions, batch 1.
Written by Claude (not from a real paper) to add fresh MCQs for specialisation `survey-engineering`. 166 Part I style MCQs,
fewest-covered topics first: levelling, contours, bearings and traverse computation, theodolite and tacheometry, taping,
setting out of circular, transition and vertical curves, areas and volumes, errors and weights, EDM and total station,
photogrammetry computations, remote sensing, GIS, projections and geodesy, astronomy, hydrographic and tunnel surveying.
All calculations were checked with python3. Web-checked (search summaries only; pages could not be opened): GPS orbit
altitude (GPS.gov), Landsat 8 OLI resolutions (USGS), UTM zone and scale factor (Penn State GEOG 862). No Bhutan-specific
facts are used. Every item is new, flagged for editors, and records no past-paper appearance (SOURCE year is None).
Answer keys: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, new_mcq = _c["RUBRIC"], _c["STANDARD"], _c["new_mcq"]

BATCH = "ME Paper III (Technical, Survey Engineering): new questions, batch 1"
GROUP_TAG = "surveynew1"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "survey-engineering"
MIN_WORDS = 0
ADDS_TO_PAPER = True  # the pattern was set by the 2025 batch; this batch only adds questions
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Survey Engineering"
T = TOPIC

_M = []
def M(s, ok, ds, e, src=None):
    _M.append((s, [ok] + ds, e, [src] if src else []))

# ---- levelling
M("A back sight of 1.325 m is taken on a benchmark of RL 100.000 m and a fore sight of 2.115 m on the next point. The RL of the next point is:", "99.210 m", ["100.790 m", "101.440 m", "98.560 m"], "RL = 100.000 + 1.325 - 2.115 = 99.210 m (height of instrument 101.325 m minus the fore sight).")
M("In the height of instrument method, the BM has RL 250.500 m and the back sight is 1.500 m. A fore sight of 0.750 m is then taken on a point. Its RL is:", "251.250 m", ["249.750 m", "252.750 m", "250.750 m"], "HI = 250.500 + 1.500 = 252.000 m; RL = HI - FS = 252.000 - 0.750 = 251.250 m.")
M("In the rise and fall method of levelling, the difference between a back sight of 1.800 m and the next fore sight of 1.200 m is recorded as:", "a rise of 0.600 m", ["a fall of 0.600 m", "a rise of 3.000 m", "a fall of 3.000 m"], "The staff reading got smaller, so the second point is higher: BS - FS = +0.600 m is a rise.")
M("In a level field book, the arithmetic check on the reduced levels is that:", "sum of back sights - sum of fore sights = last RL - first RL", ["sum of back sights + sum of fore sights = last RL + first RL", "sum of intermediate sights = sum of rises", "sum of rises = sum of falls"], "Only back and fore sights affect the net height change; intermediate sights are excluded from this check.")
M("A staff reading taken at a point between the first back sight and the last fore sight of one instrument setting (not a change point) is called:", "an intermediate sight", ["a fore sight", "a back sight", "a reduced sight"], "An intermediate sight is any reading other than the back sight and the fore sight of that setting.")
M("The point on which both a fore sight and then a back sight are taken, when the level instrument is moved to a new position, is called a:", "change point (turning point)", ["bench mark", "spot level", "datum point"], "The staff stays on the change point while the instrument is moved, linking the two setups.")
M("The combined curvature correction to a levelling reading for a sight length d (in km) is about 0.0785 d^2 metres. For d = 2 km the correction is:", "0.314 m", ["0.157 m", "0.628 m", "0.079 m"], "0.0785 x 2^2 = 0.314 m; it is subtracted from the staff reading (the staff reading is too large).")
M("The combined correction for earth curvature and refraction is about 0.0673 d^2 metres (d in km). For a sight of 1.5 km it is:", "0.151 m", ["0.0673 m", "0.101 m", "0.303 m"], "0.0673 x 1.5^2 = 0.0673 x 2.25 = 0.151 m.")
M("Compared with the effect of earth curvature, the effect of atmospheric refraction on a levelling sight is about:", "one seventh as large and opposite in sign", ["seven times as large and of the same sign", "equal in size and of the same sign", "one half as large and of the same sign"], "Refraction bends the ray down and reduces the curvature error by about 1/7, which is why the combined coefficient 0.0673 is 6/7 of 0.0785.")
M("A sensitive level tube (bubble tube) has:", "a large radius of curvature", ["a small radius of curvature", "a short bubble length with no markings", "a flat inner surface"], "The larger the radius, the more the bubble moves for the same small tilt, so the tube is more sensitive.")
M("In a two-peg test the instrument is placed midway between pegs A and B and readings are 1.520 m (A) and 1.480 m (B). The instrument is then set near A and reads 1.600 m on A and 1.590 m on B. The correct reading on B from the second setup is:", "1.560 m", ["1.590 m", "1.640 m", "1.600 m"], "From the midpoint the collimation error cancels, so A is 0.040 m lower than B. Near A the A reading is nearly error-free, so the true B reading = 1.600 - 0.040 = 1.560 m (collimation error 0.030 m).")
M("Contours with a vertical interval of 5 m are drawn for a uniform slope of 1 in 20. The horizontal distance between adjacent contours is:", "100 m", ["25 m", "4 m", "200 m"], "Horizontal equivalent = vertical interval / slope = 5 / (1/20) = 100 m.")
M("Two contours of different elevations can meet or cross each other on a map only in the case of:", "a vertical cliff or an overhanging cliff", ["a gentle uniform slope", "a flat plateau", "a river valley"], "At a vertical face several heights fall at the same plan position, so the lines coincide; at an overhang they can cross.")
M("On a contour map, contours that are very close together indicate:", "a steep slope", ["a gentle slope", "a flat area", "a lake"], "A small horizontal distance for a fixed vertical interval means a large gradient.")
M("Contours that bend (form V-shapes) with the point of the V directed towards higher ground represent:", "a valley", ["a ridge", "a saddle", "a summit"], "Contours cross a valley bending uphill, towards the source of the stream; across a ridge the bends point downhill.")
M("Point A has RL 112.0 m and point B has RL 124.0 m, 60 m apart on a uniform slope. By interpolation, the 120 m contour crosses AB at a distance from A of:", "40 m", ["30 m", "20 m", "48 m"], "Height to gain 8 m out of 12 m: 8/12 x 60 = 40 m.")
M("A road rises 3.6 m over a horizontal distance of 120 m. Its gradient is:", "3 % (1 in 33.3)", ["3.6 %", "30 %", "0.3 %"], "Gradient = 3.6/120 = 0.03 = 3 %.")

# ---- bearings, traverse
M("The fore bearing of a line is N 35 deg W. Its back bearing is:", "S 35 deg E", ["S 35 deg W", "N 35 deg E", "N 55 deg W"], "The back bearing has the opposite letters and the same angle: N 35 deg W becomes S 35 deg E (WCB 325 deg becomes 145 deg).")
M("A line has the quadrant bearing S 40 deg E. Its whole circle bearing is:", "140 deg", ["40 deg", "220 deg", "320 deg"], "In the south-east quadrant WCB = 180 deg - 40 deg = 140 deg.")
M("The sum of the interior angles of a closed traverse of six sides is:", "720 deg", ["540 deg", "900 deg", "1080 deg"], "(2n - 4) x 90 deg = 8 x 90 deg = 720 deg.")
M("The interior angles of a five-sided closed traverse add up to 539 deg 58' 30\". Assuming equal errors, the correction to apply to each angle is:", "+18\"", ["-18\"", "+90\"", "+1' 30\""], "Required sum is 540 deg; error is -1' 30\" = -90\", so +90\"/5 = +18\" to each angle.")
M("A traverse leg 150 m long has a whole circle bearing of 120 deg. Its departure (easting difference) is:", "+129.9 m", ["-75.0 m", "+75.0 m", "-129.9 m"], "Departure = 150 sin 120 deg = +129.9 m (latitude = 150 cos 120 deg = -75.0 m).")
M("In a closed traverse the sum of latitudes is +0.30 m and the sum of departures is -0.40 m. The linear closing error is:", "0.50 m", ["0.70 m", "0.10 m", "0.25 m"], "e = sqrt(0.30^2 + 0.40^2) = 0.50 m.")
M("A traverse has perimeter 1000 m and latitude closing error +0.30 m. By the Bowditch rule the latitude correction for a 200 m leg is:", "-0.06 m", ["+0.06 m", "-0.30 m", "-0.015 m"], "Correction = -(0.30) x 200/1000 = -0.06 m (opposite in sign to the error).")
M("The transit rule differs from the Bowditch rule in that the corrections are made proportional to:", "the latitude or departure of each line", ["the length of each line", "the bearing of each line", "the number of stations"], "Transit rule: correction to a latitude is proportional to the latitude (similarly for departures); it suits angles measured more accurately than lengths.")
M("In compass traversing, local attraction at a station is detected when:", "the fore and back bearings of a line do not differ by exactly 180 deg", ["the bearings of all lines are equal", "the needle points to true north", "the bubble does not centre"], "If both stations are free of attraction, FB - BB = 180 deg; any difference shows disturbance at one of them.")
M("The magnetic bearing of a line is 75 deg and the magnetic declination is 4 deg East. The true bearing is:", "79 deg", ["71 deg", "75 deg", "83 deg"], "True bearing = magnetic bearing + easterly declination = 79 deg.")
M("Lines drawn on a map through points of equal magnetic declination are called:", "isogonic lines", ["agonic lines", "isoclinic lines", "isohyets"], "Isogonic lines join equal declination; the agonic line is the special one of zero declination.")
M("A theodolite is called a 'transit' theodolite because:", "its telescope can be rotated completely about its horizontal axis in the vertical plane", ["it is easy to transport", "it has no vertical circle", "it measures only horizontal angles"], "Transiting (plunging) the telescope allows face change observations and back-sighting.")
M("The correct order of temporary adjustments of a theodolite at a station is:", "centring, levelling up, focusing the eyepiece and objective", ["levelling up, focusing, centring", "focusing, levelling, centring", "centring, focusing, levelling up and then sighting without parallax adjustment"], "The instrument is first set over the station mark, then levelled, then the telescope is focused to remove parallax.")
M("An angle is measured by repetition four times; the initial reading is 0 deg 00' 00\" and the final reading is 100 deg 00' 40\". The mean angle is:", "25 deg 00' 10\"", ["25 deg 00' 40\"", "100 deg 00' 40\"", "24 deg 59' 50\""], "100 deg 00' 40\" / 4 = 25 deg 00' 10\".")
M("A theodolite gives a zenith angle of 82 deg to a target. The corresponding angle of elevation is:", "8 deg", ["82 deg", "98 deg", "172 deg"], "Elevation = 90 deg - zenith angle = 8 deg.")
M("A theodolite 1.5 m above the ground is set 50 m horizontally from the foot of a tower. The angle of elevation to the top is 30 deg. The height of the tower is about:", "30.4 m", ["28.9 m", "86.6 m", "43.3 m"], "h = 50 tan 30 deg + 1.5 = 28.87 + 1.5 = 30.37 m (about 30.4 m).")

# ---- tacheometry, chain, plane table
M("In stadia tacheometry with a horizontal sight and a staff intercept of 1.35 m, using multiplying constant 100 and additive constant 0, the horizontal distance is:", "135 m", ["13.5 m", "1350 m", "1.35 m"], "D = K s = 100 x 1.35 = 135 m.")
M("A tacheometer with K = 100 and additive constant 0 reads a staff intercept of 2.00 m at a vertical angle of 10 deg. The horizontal distance D = K s cos^2(theta) is:", "193.97 m", ["200.00 m", "196.96 m", "197.0 m"], "cos 10 deg = 0.98481, squared = 0.96985; D = 200 x 0.96985 = 193.97 m.")
M("An anallactic lens in a tacheometer is provided to:", "make the additive constant zero", ["increase the magnification only", "remove collimation error", "measure vertical angles"], "The extra lens places the anallactic point at the vertical axis so D = K s directly.")
M("In tangential tacheometry the staff is sighted at two vertical angles, 5 deg and 3 deg, to vanes 2.00 m apart (both elevations). The horizontal distance is about:", "57.0 m", ["28.5 m", "40.0 m", "114.1 m"], "D = s / (tan 5 deg - tan 3 deg) = 2 / (0.08749 - 0.05241) = 57.0 m.")
M("In plane tabling, locating the table station by sighting to known points already plotted on the sheet is called:", "resection", ["radiation", "intersection", "traversing"], "In resection the position of the instrument station is found from sights to known points.")
M("In chain surveying, to be well conditioned a triangle should have no angle smaller than about:", "30 deg", ["10 deg", "5 deg", "60 deg"], "Angles of 30 deg to 120 deg give a good intersection and well-defined plotting.")
M("A 30 m tape is actually 30.006 m long. A distance recorded as 450.00 m with it is in truth:", "450.09 m", ["449.91 m", "450.006 m", "450.18 m"], "True length = 450 x 30.006/30 = 450.09 m; a long tape reads too short a number, so the correction is added.")
M("A slope distance of 100 m is measured between two points whose height difference is 4 m. The horizontal distance is about:", "99.92 m", ["100.08 m", "96.00 m", "99.84 m"], "Horizontal = sqrt(100^2 - 4^2) = 99.92 m (the approximate correction h^2/2L = 0.08 m).")

S_GPS = "Source: GPS.gov, Space Segment (MEO altitude about 20,200 km, two orbits a day) https://www.gps.gov/systems/gps/space (archived copy confirmed by search summary)"
S_LS = "Source: USGS, Landsat 8 / Landsat 8-9 OLI and TIRS products (30 m multispectral, 15 m panchromatic, 100 m thermal) https://www.usgs.gov/landsat-missions/landsat-8"
S_UTM = "Source: Penn State GEOG 862, Universal Transverse Mercator (6 deg zones, central scale factor 0.9996) https://courses.ems.psu.edu/geog862/node/1817 (search summary only)"

# ---- curves
M("A simple circular curve has radius 300 m and deflection angle 40 deg. Its length is:", "209.44 m", ["218.17 m", "109.19 m", "104.72 m"], "L = R x Delta (radians) = 300 x 0.69813 = 209.44 m.")
M("For the same curve (R = 300 m, deflection angle 40 deg) the tangent length is:", "109.19 m", ["104.72 m", "205.21 m", "218.38 m"], "T = R tan(Delta/2) = 300 tan 20 deg = 300 x 0.36397 = 109.19 m.")
M("For a simple curve with R = 300 m and deflection angle 40 deg, the long chord is:", "205.21 m", ["209.44 m", "109.19 m", "410.42 m"], "Long chord = 2R sin(Delta/2) = 600 x 0.34202 = 205.21 m.")
M("The external distance (apex distance) of a simple curve with R = 300 m and deflection angle 40 deg is:", "19.25 m", ["9.63 m", "39.5 m", "109.19 m"], "E = R (sec(Delta/2) - 1) = 300 x (1.06418 - 1) = 19.25 m.")
M("Using the 30 m arc definition, the degree of curve of a 300 m radius curve is about:", "5.73 deg", ["11.46 deg", "2.86 deg", "17.19 deg"], "D = 1718.87 / R = 1718.87/300 = 5.73 deg.")
M("The point of intersection of two straights is at chainage 1250.00 m and the tangent length is 109.19 m. The chainage of the beginning of the curve (point of curve) is:", "1140.81 m", ["1359.19 m", "1250.00 m", "1031.62 m"], "PC chainage = PI chainage - T = 1250.00 - 109.19 = 1140.81 m.")
M("If the curve length in the same problem is 209.44 m, the chainage of the end of the curve (point of tangency) is:", "1350.25 m", ["1359.19 m", "1459.44 m", "1140.81 m"], "PT = PC + L = 1140.81 + 209.44 = 1350.25 m (not PI + T, which would be the length measured along the tangents).")
M("In setting out a curve of radius 300 m by Rankine's deflection angle method, the deflection angle for a 20 m chord is about:", "1 deg 54' 36\"", ["3 deg 49' 11\"", "0 deg 57' 18\"", "1 deg 25' 57\""], "delta = (c/2R) radians = 20/600 = 0.03333 rad = 1.9099 deg = 1 deg 54' 36\".")
M("A perpendicular offset from the tangent at a distance of 30 m from the tangent point to a curve of radius 300 m is (exact formula):", "1.50 m", ["0.15 m", "3.00 m", "15.0 m"], "O = R - sqrt(R^2 - x^2) = 300 - sqrt(89100) = 300 - 298.50 = 1.50 m (approximately x^2/2R = 1.5 m).")
M("The main purpose of a transition (easement) curve between a straight and a circular curve is to:", "change curvature and superelevation gradually", ["increase the radius of the circular curve", "shorten the road", "avoid the need for a tangent"], "It lets the vehicle meet the curvature and the cross-fall build-up progressively, improving comfort and safety.")
M("The shift of a circular curve for a transition of length L = 60 m and radius R = 300 m (shift s = L^2 / 24R) is:", "0.50 m", ["1.50 m", "0.05 m", "5.00 m"], "s = 3600 / (24 x 300) = 0.50 m.")
M("The length of a transition curve from the rate of change of radial acceleration, L = V^3 / (C R), for V = 72 km/h, C = 0.5 m/s^3 and R = 400 m is:", "40 m", ["400 m", "20 m", "80 m"], "V = 20 m/s; L = 8000 / (0.5 x 400) = 40 m.")
M("A vertical curve joins a rising grade of +2 % to a falling grade of -3 %. It is a:", "summit (crest) curve", ["sag curve", "reverse curve", "compound curve"], "The grade changes from up to down, so the profile peaks, forming a summit curve.")
M("A parabolic vertical curve 200 m long joins grades of +2 % and -2 %. The elevation at the beginning (PVC) is 500.00 m. The elevation at the mid-point of the curve is:", "501.00 m", ["502.00 m", "500.00 m", "499.00 m"], "y = 500 + 0.02 x 100 - (0.04/(2 x 200)) x 100^2 = 500 + 2 - 1 = 501.00 m.")
M("Batter boards (profile boards) set a short distance outside a building excavation are used to:", "keep the lines and levels of the foundation after excavation begins", ["measure the volume of earthwork", "hold the level instrument", "mark the property boundary"], "They carry the string lines and levels so the pegs lost in excavation can be re-established.")
M("Which set of three lengths can be used to lay out a right angle on the ground by the chain and tape?", "5 m, 12 m and 13 m", ["4 m, 5 m and 7 m", "6 m, 7 m and 9 m", "3 m, 4 m and 6 m"], "5^2 + 12^2 = 25 + 144 = 169 = 13^2 (Pythagorean triple).")

# ---- areas and volumes
M("Offsets from a straight line at 10 m intervals are 2.0, 3.5, 4.0, 3.0 and 2.5 m. By the trapezoidal rule the area between the line and the boundary is:", "127.5 m^2", ["128.3 m^2", "255.0 m^2", "102.5 m^2"], "A = (10/2) [2.0 + 2.5 + 2 (3.5 + 4.0 + 3.0)] = 5 x 25.5 = 127.5 m^2.")
M("For the same offsets (2.0, 3.5, 4.0, 3.0, 2.5 m at 10 m intervals), Simpson's rule gives the area:", "128.3 m^2", ["127.5 m^2", "132.0 m^2", "96.3 m^2"], "A = (10/3) [2.0 + 2.5 + 4 (3.5 + 3.0) + 2 (4.0)] = (10/3) x 38.5 = 128.3 m^2.")
M("A plot has corner coordinates (0, 0), (20, 0), (30, 15) and (0, 15) in metres. Its area by the coordinate method is:", "375 m^2", ["450 m^2", "300 m^2", "750 m^2"], "The shoelace sum is 750, half is 375 m^2 (equal to a trapezium of parallel sides 20 and 30 m, height 15 m).")
M("The double meridian distance (DMD) method is used to compute:", "the area of a closed traverse", ["the volume of a cutting", "the bearing of a line", "the contour interval"], "DMD x latitude of each line gives double areas that are summed and halved.")
M("The areas of two end sections 12 m apart are 20 m^2 and 30 m^2 and the area of the mid-section is 26 m^2. By the prismoidal formula the volume is:", "308 m^3", ["300 m^3", "312 m^3", "156 m^3"], "V = (L/6)(A1 + 4Am + A2) = 2 x (20 + 104 + 30) = 308 m^3.")
M("For the same sections (20 m^2 and 30 m^2, 12 m apart), the end area formula gives a volume of:", "300 m^3", ["308 m^3", "250 m^3", "600 m^3"], "V = L (A1 + A2)/2 = 12 x 25 = 300 m^3; it differs a little from the prismoidal result (here 8 m^3 smaller) because the middle section is larger than the average of the ends.")
M("A level cutting has formation width 8 m, side slopes 1.5 horizontal to 1 vertical and a depth of 2 m. The cross-sectional area is:", "22 m^2", ["16 m^2", "28 m^2", "19 m^2"], "A = (b + n d) d = (8 + 1.5 x 2) x 2 = 22 m^2.")
M("The areas enclosed by contours of a reservoir at 5 m intervals are 1000 m^2, 800 m^2 and 500 m^2. By the trapezoidal formula the volume between the top and bottom contours is:", "7750 m^3", ["3875 m^3", "3500 m^3", "11500 m^3"], "V = (5/2) [1000 + 500 + 2 x 800] = 2.5 x 3100 = 7750 m^3.")
M("On a mass haul diagram, a maximum ordinate (peak) of the curve indicates a change from:", "cut to fill", ["fill to cut", "uphill to downhill", "borrow to waste"], "The ordinate is the cumulative volume of earth; it rises over cuts and falls over fills, so a peak marks the change from cut to fill.")
M("The most probable value of a quantity measured as 100.002 m (weight 1), 100.008 m (weight 2) and 100.005 m (weight 3) is:", "100.0055 m", ["100.0050 m", "100.0083 m", "100.0033 m"], "Weighted mean = 100 + (0.002 + 0.016 + 0.015)/6 = 100.0055 m.")

# ---- errors, EDM, total station
M("The standard error of the mean of 9 independent readings, each with a standard deviation of 0.006 m, is:", "0.002 m", ["0.006 m", "0.018 m", "0.0007 m"], "sigma_mean = sigma / sqrt(n) = 0.006 / 3 = 0.002 m.")
M("Two independently measured lengths of 40.00 m and 30.00 m each have a standard error of 0.02 m. The standard error of their sum is:", "0.028 m", ["0.040 m", "0.020 m", "0.014 m"], "sqrt(0.02^2 + 0.02^2) = 0.0283 m.")
M("A rectangle measures 50.00 m (standard error 0.02 m) by 20.00 m (standard error 0.01 m). The standard error of its area is:", "0.64 m^2", ["0.50 m^2", "0.90 m^2", "0.03 m^2"], "sigma_A = sqrt((20 x 0.02)^2 + (50 x 0.01)^2) = sqrt(0.16 + 0.25) = 0.64 m^2.")
M("Three observations of an angle are 40 deg 00' 10\", 40 deg 00' 14\" and 40 deg 00' 12\", all of equal weight. The most probable value is:", "40 deg 00' 12\"", ["40 deg 00' 14\"", "40 deg 00' 10\"", "40 deg 00' 36\""], "The arithmetic mean of equal-weight observations is (10 + 14 + 12)/3 = 12\".")
M("A network has 4 independent observations and 2 unknowns to be found. The redundancy (degrees of freedom) is:", "2", ["4", "6", "0"], "Redundancy = observations - unknowns = 4 - 2 = 2.")
M("The standard error of a levelled height difference is c sqrt(K), with c = 2 mm per sqrt(km). Over a line 9 km long the standard error is:", "6 mm", ["18 mm", "2 mm", "4.5 mm"], "2 x sqrt(9) = 6 mm.")
M("An EDM is specified as 3 mm + 2 ppm. For a measured distance of 1500 m the expected accuracy is:", "6 mm", ["3 mm", "5 mm", "9 mm"], "2 ppm of 1500 m = 3 mm; total 3 + 3 = 6 mm.")
M("A total station used in reflectorless mode usually measures distance by:", "a pulsed laser (time of flight)", ["a chain", "stadia hairs", "a magnetic needle"], "Short laser pulses are reflected from the surface and the travel time gives the distance.")
M("An error in the prism constant set in a total station produces:", "the same error in every distance measured", ["an error proportional to the distance", "an error only in angles", "no error"], "It is an additive (zero) error that does not depend on the length.")
M("The atmospheric (ppm) correction to EDM distances depends mainly on:", "air temperature and pressure", ["staff intercept", "magnetic declination", "level bubble sensitivity"], "These control the refractive index of air and so the speed of the signal.")
M("The minimum number of known points a total station needs for a free-station (resection) set-up using angles and distances is:", "2", ["1", "4", "5"], "Two known points give the four observations needed for the two coordinates and orientation, with a check.")
M("A total station at a point with HI 1.50 m sees a prism 1.80 m high on a target at horizontal distance 200 m, vertical angle +5 deg. The height of the target point above the instrument station is about:", "17.20 m", ["17.50 m", "16.80 m", "17.80 m"], "dH = 200 tan 5 deg + 1.50 - 1.80 = 17.498 - 0.30 = 17.20 m (curvature negligible).")
M("A slope distance of 250 m is measured at a zenith angle of 85 deg. The horizontal distance is:", "249.05 m", ["250.00 m", "21.79 m", "248.10 m"], "H = S sin z = 250 x 0.99619 = 249.05 m.")

# ---- photogrammetry
M("A vertical aerial photograph is taken with a camera of focal length 152 mm from 3040 m above flat ground. The photo scale is:", "1 : 20,000", ["1 : 2,000", "1 : 200,000", "1 : 15,200"], "Scale = f / H = 0.152 / 3040 = 1/20,000.")
M("An aerial camera of focal length 150 mm flies 3000 m above datum. Over terrain at 600 m above datum the photo scale is:", "1 : 16,000", ["1 : 20,000", "1 : 24,000", "1 : 4,000"], "Scale = f / (H - h) = 0.150 / 2400 = 1/16,000.")
M("A distance measures 8 cm on a vertical photograph of scale 1 : 15,000. The ground distance is:", "1200 m", ["120 m", "1875 m", "12,000 m"], "8 cm x 15,000 = 120,000 cm = 1200 m.")
M("A 23 cm x 23 cm photograph is taken at scale 1 : 10,000. The ground area covered by one photograph is:", "5.29 km^2", ["2.3 km^2", "52.9 km^2", "0.529 km^2"], "Ground side = 0.23 m x 10,000 = 2300 m; area = 2.3 x 2.3 = 5.29 km^2.")
M("The ground coverage of one photo along the flight line is 2 km and forward overlap is 60 %. The air base (distance between exposures) is:", "0.8 km", ["1.2 km", "0.4 km", "2.0 km"], "B = G (1 - overlap) = 2 x 0.4 = 0.8 km.")
M("A strip 9.6 km long is photographed with an air base of 0.8 km. The number of photographs needed along the strip, counting both ends, is:", "13", ["12", "14", "9"], "9.6 / 0.8 = 12 intervals, so 13 exposures are needed.")
M("On a vertical photograph a tall point lies 80 mm from the nadir. The object is 50 m high and the flying height above its base is 1000 m. The relief displacement is:", "4 mm", ["0.4 mm", "16 mm", "40 mm"], "d = r h / H = 80 x 50 / 1000 = 4 mm.")
M("A chimney top images 100 mm from the principal point with relief displacement 5 mm on a photo taken from 2000 m above its base. The chimney height is:", "100 m", ["10 m", "40 m", "250 m"], "h = d H / r = 5 x 2000 / 100 = 100 m.")
M("The absolute stereoscopic parallax of a point is found from the photo coordinates x = 62.5 mm on the left photo and x' = -28.3 mm on the right photo as:", "90.8 mm", ["34.2 mm", "-90.8 mm", "45.4 mm"], "p = x - x' = 62.5 - (-28.3) = 90.8 mm.")
M("The flying height above the ground is 1500 m. The parallax at the base of a mast is 90.0 mm and the top has 1.5 mm more parallax. The height of the mast is about:", "24.6 m", ["25.0 m", "16.7 m", "1.5 m"], "h = H dp / (p + dp) = 1500 x 1.5 / 91.5 = 24.6 m.")
M("A UAV camera has pixel size 4 micrometres and focal length 8 mm. Flying 100 m above the ground, the ground sample distance (GSD) is:", "5 cm", ["0.5 cm", "50 cm", "3.2 cm"], "GSD = pixel x H / f = 0.004 mm x 100 m / 8 mm = 0.05 m.")
M("To achieve a GSD of 3 cm with a camera of focal length 20 mm and pixel size 6 micrometres, the flying height above ground must be:", "100 m", ["10 m", "200 m", "360 m"], "H = GSD x f / pixel = 0.03 x 0.020 / 6e-6 = 100 m.")
M("A drone image is 4000 pixels wide and the GSD is 3 cm. The ground width covered by one image is:", "120 m", ["12 m", "1200 m", "133 m"], "4000 x 0.03 m = 120 m.")
M("For UAV mapping projects, the usual recommended forward overlap between consecutive images is about:", "75 to 80 %", ["10 to 20 %", "30 to 40 %", "100 %"], "High overlap gives enough matching points for dense image matching and 3D reconstruction.")
M("Camera calibration for a mapping camera gives:", "the principal distance, principal point position and lens distortion", ["only the flying height", "the ground control coordinates", "the sun elevation"], "These interior orientation values are needed to reconstruct the true ray directions.")
M("Interior orientation in photogrammetry relates:", "image (pixel or fiducial) coordinates to the camera's photo coordinate system", ["the camera to the ground coordinate system", "two photographs to each other", "the ground to the map sheet"], "It re-creates the geometry of the camera inside; exterior orientation links the camera to the ground.")
M("The exterior orientation of a photograph consists of:", "six parameters: three for position and three for attitude of the camera", ["three parameters for focal length", "only the flying height", "two parameters for the scale"], "X0, Y0, Z0 and omega, phi, kappa define where the camera was and how it was tilted.")
M("The collinearity condition in photogrammetry states that:", "the perspective centre, the image point and the object point lie on one straight line", ["all photographs are vertical", "two photographs have the same scale", "the object and its image are the same size"], "It is the basic equation behind orientation, resection and bundle adjustment.")
M("A 3-D similarity (conformal) transformation between two coordinate systems has how many parameters?", "7", ["3", "6", "9"], "Three translations, three rotations and one scale factor.")

# ---- remote sensing
M("The thermal infrared region used in remote sensing lies at wavelengths of about:", "8 to 14 micrometres", ["0.4 to 0.7 micrometres", "1 to 3 millimetres", "0.1 to 0.3 micrometres"], "Earth's emitted radiation peaks near 10 micrometres and the 8 to 14 micrometre atmospheric window is used for surface temperature.")
M("Reflectance in the near infrared (NIR) band is 0.50 and in the red band 0.10. The NDVI = (NIR - Red) / (NIR + Red) is:", "0.67", ["0.40", "5.0", "0.20"], "(0.50 - 0.10) / (0.50 + 0.10) = 0.40 / 0.60 = 0.67.")
M("Healthy green vegetation reflects strongly in the:", "near infrared", ["blue", "red", "thermal infrared only"], "Leaf cell structure scatters near infrared strongly while chlorophyll absorbs red and blue.")
M("Clear deep water looks very dark in near infrared imagery because:", "water absorbs almost all near infrared energy", ["water reflects all near infrared", "water emits visible light", "the atmosphere blocks it"], "Little reflected NIR reaches the sensor, which makes water bodies easy to map.")
M("Which of these is an active remote sensing system?", "Synthetic aperture radar (SAR)", ["Landsat OLI", "Sentinel-2 MSI", "A digital photograph taken by sunlight"], "SAR sends its own microwave pulses and records the echo; the others record reflected sunlight.")
M("Radar imaging can be used in cloudy and rainy weather because:", "microwaves pass through clouds", ["radar waves are visible light", "clouds reflect radar without loss", "radar needs sunlight"], "Long wavelengths are hardly scattered by cloud droplets, and the sensor supplies its own illumination.")
M("A hyperspectral sensor differs from a multispectral sensor because it records:", "many narrow, contiguous wavelength bands", ["only one very wide band", "only thermal data", "only radar echoes"], "Hyperspectral instruments sample the spectrum in tens to hundreds of narrow bands, giving a fine spectral signature of each pixel.")
M("The temporal resolution of a satellite is:", "the time interval between observations of the same area", ["the exposure time of the camera", "the age of the satellite", "the pixel size"], "It is the revisit period, important for monitoring change such as landslides or crop growth.")
M("A satellite image has a 10 m pixel. One square kilometre contains:", "10,000 pixels", ["1,000 pixels", "100 pixels", "100,000 pixels"], "1 km^2 = 1,000,000 m^2 and each pixel is 100 m^2, giving 10,000 pixels.")
M("The multispectral bands of the Landsat 8 OLI sensor have a pixel size of:", "30 m", ["10 m", "15 m", "100 m"], "OLI multispectral bands are 30 m; the panchromatic band is 15 m.", S_LS)
M("The panchromatic band (band 8) of Landsat 8 OLI has a pixel size of:", "15 m", ["30 m", "5 m", "60 m"], "Band 8 is sharpened to 15 m, which is used to pan-sharpen the 30 m bands.", S_LS)
M("In supervised image classification, the analyst must first:", "provide training samples for each class", ["delete the training data", "choose the number of clusters without any knowledge", "convert the image into a vector map"], "The classifier learns the spectral signature of each class from known areas.")
M("From a confusion matrix, 180 of 200 reference points were classified correctly. The overall accuracy is:", "90 %", ["80 %", "18 %", "20 %"], "Overall accuracy = correct / total = 180 / 200 = 0.90.")
M("Radiometric correction of satellite images is done to:", "remove sensor and atmospheric effects on the recorded values", ["move features to the correct map position", "change the pixel size", "colour the image"], "Geometric correction fixes position; radiometric correction fixes the brightness values.")
M("Pan-sharpening combines:", "a high-resolution panchromatic band with lower-resolution multispectral bands", ["two radar images", "a map and a table", "two DEMs of different dates"], "The result has the colour of the multispectral bands at the pixel size of the panchromatic band.")

# ---- GIS
M("In GIS, a buffer around a river is:", "a zone of a specified width on each side of the line", ["a copy of the river line", "the attribute table of the river", "the slope of the river bed"], "Buffers are used for example to define riparian protection zones.")
M("The topology rule 'polygons must not overlap and must not have gaps' is important to keep:", "cadastral parcel layers consistent", ["raster pixel values unique", "the projection correct", "GPS signals clean"], "A parcel layer should tile the area exactly, so parcels neither overlap nor leave gaps.")
M("In a GIS overlay, the 'intersect' operation produces:", "only the areas common to both input layers", ["all areas of both layers", "only the areas of the first layer", "a buffer around the second layer"], "Union keeps everything; intersect keeps the shared area with attributes of both.")
M("TIN, used for terrain modelling in GIS, stands for:", "Triangulated Irregular Network", ["Total Integrated Network", "Topographic Image Number", "Triangular Index Node"], "A TIN joins irregularly spaced elevation points into non-overlapping triangles.")
M("If the cell size of a raster is halved, the number of cells needed to cover the same area becomes:", "four times as many", ["twice as many", "half as many", "the same"], "Both rows and columns double, giving 2 x 2 = 4 times the cells and more storage.")
M("Slope can be computed in GIS from:", "a digital elevation model (DEM)", ["a table of owners", "a street name list", "a single point coordinate"], "Slope is the rate of change of elevation, taken from neighbouring DEM cells.")
M("The GIS operation that joins a table to a layer using a common field is called a:", "table (attribute) join", ["spatial buffer", "dissolve", "projection"], "Both must share a key field such as a parcel ID.")
M("A 'dissolve' operation in GIS:", "merges adjacent features with the same attribute value into one", ["deletes the attribute table", "changes the datum", "creates contour lines"], "For example, neighbouring parcels of the same land use become one polygon.")
M("Metadata in a GIS database describes:", "the source, accuracy, date and format of the data", ["only the colour of symbols", "only the file size", "the owner's phone number"], "It tells users whether data are fit for their purpose.")
M("A GIS layer stored in geographic coordinates (latitude, longitude) must be re-projected before measuring areas because:", "degrees are not equal units of length and area across the map", ["degrees are not numbers", "areas cannot be shown on screen", "the layer contains no features"], "A degree of longitude shrinks toward the poles, so planar area and distance need a projected system.")

# ---- geodesy, projections, astronomy
M("The semi-major axis of the WGS 84 ellipsoid is:", "6,378,137 m", ["6,356,752 m", "6,371,000 m", "6,400,000 m"], "6,378,137 m is the equatorial radius; 6,356,752 m is the semi-minor axis.")
M("One minute of latitude on the Earth's surface is about:", "1.85 km (one nautical mile)", ["111 km", "18.5 km", "185 m"], "One degree is about 111 km, so one minute is 111/60 = 1.85 km.")
M("The length of one degree of longitude at latitude 27 deg N is about:", "99 km", ["111 km", "50 km", "128 km"], "111.32 x cos 27 deg = 111.32 x 0.891 = 99.2 km.")
M("A point at longitude 90.5 deg E lies in which UTM zone?", "46", ["45", "47", "90"], "Zone = integer part of (longitude + 180)/6, plus 1 = integer part of 45.08, plus 1 = 46 (zone 46 spans 90 to 96 deg E).", S_UTM)
M("The scale factor on the central meridian of a UTM zone is:", "0.9996", ["1.0000", "0.9900", "1.0004"], "The cylinder is made secant, reducing scale in the centre and giving true scale about 180 km on each side.", S_UTM)
M("In a transverse Mercator grid, the grid convergence (angle between grid north and true north) is zero:", "on the central meridian", ["on the equator only", "at the poles", "at the edge of the zone"], "On the central meridian the grid line and the true meridian coincide.")
M("The relation between the flattening f, semi-major axis a and semi-minor axis b of an ellipsoid is:", "f = (a - b) / a", ["f = (a + b) / a", "f = a / b", "f = b - a"], "For GRS80 and WGS84 the flattening is about 1/298.257.")
M("The latitude of a place equals:", "the altitude of the celestial pole above the horizon", ["the longitude difference from Greenwich", "the declination of the Sun", "the zenith distance of the pole"], "An observer at latitude phi sees the celestial pole at altitude phi.")
M("The Sun's meridian altitude (to the south) is 62 deg and its declination is +10 deg. The observer's latitude (north) is:", "38 deg", ["62 deg", "42 deg", "82 deg"], "phi = 90 deg - altitude + declination = 90 - 62 + 10 = 38 deg.")
M("When Greenwich Mean Time is 06:00, the local mean time at longitude 90 deg E is:", "12:00", ["00:00", "09:00", "15:00"], "Each 15 deg of longitude is 1 hour: 90/15 = 6 h ahead, so 06:00 + 6 h = 12:00.")
M("A sounding of 12.5 m is read at a time when the tide gauge shows 1.2 m above chart datum. The depth reduced to chart datum is:", "11.3 m", ["13.7 m", "12.5 m", "10.1 m"], "Reduced depth = observed depth - height of tide = 12.5 - 1.2 = 11.3 m.")
M("An echo sounder records a round-trip time of 0.04 s. If the speed of sound in water is 1500 m/s, the depth is:", "30 m", ["60 m", "15 m", "600 m"], "Depth = v t / 2 = 1500 x 0.04 / 2 = 30 m.")
M("In a triangle ABC, angle A = 60 deg, B = 50 deg and the side AB = 100 m. The side BC (opposite A) is about:", "92.2 m", ["76.6 m", "100 m", "113.0 m"], "C = 70 deg; a = c sin A / sin C = 100 x 0.8660 / 0.9397 = 92.2 m.")
M("A vernier theodolite has main scale divisions of 20' and 60 vernier divisions equal to 59 main divisions. Its least count is:", "20\"", ["20'", "1'", "10\""], "Least count = 20' / 60 = 20\".")
M("A total station has an angular accuracy of 5\". The sideways error at 200 m caused by this angle error is about:", "4.8 mm", ["48 mm", "0.5 mm", "9.7 mm"], "Error = 200 m x 5\" / 206,265\" per radian = 0.00485 m.")
M("A permissible misclosure of 12 sqrt(K) mm (K in km) is used for a levelling line 4 km long. The allowed misclosure is:", "24 mm", ["48 mm", "12 mm", "6 mm"], "12 x sqrt(4) = 24 mm.")

# ---- GNSS and misc
M("The GPS satellites orbit at an altitude of about:", "20,200 km", ["800 km", "36,000 km", "2,000 km"], "GPS is in medium Earth orbit, about 20,200 km above the Earth, with two orbits per day.", S_GPS)
M("In a 'fixed' RTK solution, the receiver has:", "resolved the carrier-phase ambiguities as integers", ["lost all satellites", "used only code measurements", "averaged for 24 hours"], "A float solution has not yet fixed the integer ambiguities and is less accurate.")
M("Post-processed kinematic (PPK) surveying differs from RTK in that:", "the correction is applied after the survey, not in real time", ["no base station is used", "no satellites are needed", "only code ranges are used"], "Raw data from rover and base are processed later, so no live radio or internet link is needed.")
M("A GNSS baseline between two receivers is given as three components, which are:", "delta X, delta Y and delta Z in an earth-centred coordinate system", ["a bearing only", "only a height difference", "three angles of a triangle"], "Static baselines are vectors in the earth-centred, earth-fixed frame.")
M("A planimeter is an instrument used to:", "measure the area of a figure on a plan by tracing its outline", ["measure horizontal angles", "measure heights", "set out curves"], "The reading of the roller is converted to area using the instrument constant and the plan scale.")
M("A representative fraction of 1 : 25,000 means that a distance of 4 cm on the map equals on the ground:", "1 km", ["100 m", "10 km", "250 m"], "4 cm x 25,000 = 100,000 cm = 1 km.")
M("A map scale is '1 cm = 2 km'. Its representative fraction is:", "1 : 200,000", ["1 : 20,000", "1 : 2,000,000", "1 : 2,000"], "2 km = 200,000 cm, so 1 cm represents 200,000 cm.")
M("A 1 : 50,000 map sheet is divided equally into four sheets at 1 : 25,000. Each new sheet covers what share of the old sheet's area?", "one quarter", ["one half", "one eighth", "the whole sheet"], "Doubling the scale halves the width and height, so each new sheet covers 1/4 of the area.")
M("On the same map scale, a larger scale map generally needs:", "a smaller contour interval", ["a larger contour interval", "no contours", "contours drawn only at the edge"], "Large scale maps show more detail and need a finer vertical spacing.")
M("In plane table surveying the table is oriented at a new station by:", "back-sighting along the previous line", ["levelling the staff", "reading the compass bubble only", "measuring the chain offsets"], "Aligning the ray on the plotted line with the previous station restores the orientation.")
M("In a prismatic compass, the readings are taken through a prism and the graduations are:", "printed inverted so the image appears upright", ["in metres", "marked from 0 to 90 only", "absent"], "The ring is graduated 0 to 360 deg with figures inverted to read correctly through the prism.")
M("For the deformation monitoring of a dam, the reference points of the monitoring network should be placed:", "on stable ground outside the area of expected movement", ["on the dam crest only", "on the reservoir water", "only inside the dam body"], "Stable reference points are needed so that any movement of the object points can be detected.")
M("In tunnel surveying, the direction of a surface line is transferred down a vertical shaft using:", "two plumb wires hung in the shaft", ["a compass needle", "a tape on the surface", "the shadows of the Sun"], "The plumb lines define a vertical plane of known bearing; their distance apart gives the orientation underground.")
M("Which accuracy statement correctly describes precision?", "closeness of repeated measurements to each other", ["closeness of a measurement to the true value", "the number of decimal places on the screen", "the cost of the instrument"], "Accuracy refers to closeness to the true value; precision to repeatability.")
M("A steel tape hung between two supports without support in between sags. The sag correction to the measured length is always:", "negative (subtractive)", ["positive (additive)", "zero", "positive only on slopes"], "The tape hangs in a curve so the measured chord is longer than the horizontal distance between supports; the correction is subtracted.")
M("A 30 m steel tape standardised at 20 deg C is used at 35 deg C (coefficient of expansion 1.2 x 10^-5 per deg C). The temperature correction per tape length is:", "+0.0054 m", ["-0.0054 m", "+0.054 m", "+0.0018 m"], "Ct = 30 x 1.2e-5 x 15 = 0.0054 m; the tape is longer than nominal, so the correction is added.")
M("In the polar method of setting out a point with a total station, the instrument needs:", "a horizontal angle from a reference line and a horizontal distance", ["only the height of the point", "two heights", "the local magnetic declination"], "The point is located by the angle and distance from the instrument station.")
M("A gradient of 1 in 50 expressed as a percentage is:", "2 %", ["0.5 %", "5 %", "50 %"], "1/50 = 0.02 = 2 %.")
M("A land parcel measures 0.35 hectare. Its area in square metres is:", "3500 m^2", ["350 m^2", "35,000 m^2", "35 m^2"], "1 hectare = 10,000 m^2, so 0.35 ha = 3500 m^2.")
M("The paper of a plan has shrunk so that a true 10.0 cm line now measures 9.8 cm. An area measured on it as 100 cm^2 corresponds to a true (unshrunk) area on the sheet of about:", "104.1 cm^2", ["102.0 cm^2", "98.0 cm^2", "100.0 cm^2"], "Area factor = (10/9.8)^2 = 1.0412, so 100 x 1.0412 = 104.1 cm^2.")
M("A seven-parameter datum transformation between two geodetic systems is commonly known as:", "a Helmert (similarity) transformation", ["an affine map projection", "a Bowditch adjustment", "a polynomial contour fit"], "Three shifts, three rotations and a scale make up the Helmert transformation.")
M("A tilting level differs from a dumpy level in that:", "the telescope can be tilted a small amount about a horizontal axis by a tilting screw", ["it has no telescope", "it measures only angles", "it cannot be levelled"], "The line of sight is levelled with the tilting screw for each reading, instead of relying on the whole instrument being levelled.")
M("In levelling, parallax is removed by:", "focusing the eyepiece on the cross-hairs and then the objective on the staff", ["increasing the sight length", "tilting the staff", "turning the footscrews"], "When no apparent movement of the staff image against the cross-hairs remains, the parallax is eliminated.")
M("The principal point of a vertical aerial photograph is:", "the foot of the perpendicular from the lens centre onto the photo plane", ["the point directly below the aircraft on the ground", "the point on the horizon", "the top of the highest object"], "It is the optical centre of the image, usually marked by the fiducial marks.")
M("A theodolite reads a zenith angle of 85 deg 10' 20\" on face left and 274 deg 49' 50\" on face right. The corrected zenith angle is:", "85 deg 10' 15\"", ["85 deg 10' 20\"", "85 deg 10' 25\"", "85 deg 10' 05\""], "Index error i = (L + R - 360 deg)/2 = +5\"; corrected zenith = (L + 360 deg - R)/2 = 85 deg 10' 15\".")
M("At a point the ground RL is 105.20 m and the proposed formation level is 104.00 m. The earthwork at this point is:", "a cut of 1.20 m", ["a fill of 1.20 m", "a cut of 209.2 m", "a fill of 2.40 m"], "The ground is higher than the formation, so earth is cut away: 105.20 - 104.00 = 1.20 m.")


def _rot(i, o, l):
    k = (i * 3 + i // 4) % 4
    ok = o[0]; rest = o[1:]
    return rest[:k] + [ok] + rest[k:], "abcd"[k]


Q = []
for i, (s, o, e, iss) in enumerate(_M):
    o2, l2 = _rot(i, list(o), "a")
    Q.append(new_mcq(i + 1, T, s, o2, l2, e, issues=iss))

PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 5, "marks_each": 4, "answer_any": None},
    {"title": "Section B: Case studies (answer any TWO)", "type": "passage", "count": 3, "marks_each": 25, "answer_any": 2},
]
